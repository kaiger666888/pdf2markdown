Release Life Cycle Status: R19-11 is in Evolution, R19-11 supersedes R19-03

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

1 of 34

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 782

Overview

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 34

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.1 Scope of this document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 AUTOSAR standards](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Introduction](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Definition](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.3 Overview on AUTOSAR's standards](#page-5-5) . . . . . . . . . . . . . . 6 [1.2.3.1 Adaptive Platform](#page-6-0) . . . . . . . . . . . . . . . . . . . . 7 [1.2.3.2 Classic Platform](#page-6-1) . . . . . . . . . . . . . . . . . . . . 7 [1.2.3.3 Foundation](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2.4 Dependencies between Standards](#page-6-3) . . . . . . . . . . . . . . . 7 [1.2.5 Dependencies to other standards](#page-7-0) . . . . . . . . . . . . . . . 8 [1.3 Release Numbering and Life Cycle](#page-7-1) . . . . . . . . . . . . . . . . . . . . 8 [1.3.1 Platform release number](#page-7-2) . . . . . . . . . . . . . . . . . . . . 8 [1.3.2 Internal release number](#page-7-3) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3 Release life cycle of a major release](#page-8-0) . . . . . . . . . . . . . . 9 [1.3.4 Life cycle states of specification items and requirements](#page-8-1) . . . 9

[1.3.5 Overview of AUTOSAR schema versions and corresponding](#page-9-0)

[1.3.6 Overview of AUTOSAR schema versions and corresponding](#page-9-1)

[1.4 Introduction to the Adaptive Platform](#page-10-0) . . . . . . . . . . . . . . . . . . . 11 [1.4.1 Release strategy](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.4.2 Parallel validation of specification via implementation](#page-10-2) . . . . 11 [1.4.3 Specification depth](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12 [1.5 Content of chapters](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2 Summary of changes](#page-13-0) 14

[3 Specification overview](#page-20-0) 21

[4 Remarks to known technical deficiencies](#page-23-0) 24

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

[2.1 Release R19-11](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.1.1 Concepts](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.1.1.1 Introduced Concepts](#page-13-3) . . . . . . . . . . . . . . . . . . 14 [2.1.1.2 Impact of Concepts](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [2.1.2 Specifications](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.1.2.1 New Specifications](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [2.1.2.2 Migrated Specifications](#page-17-2) . . . . . . . . . . . . . . . . 18 [2.1.2.3 Obsolete Specifications](#page-18-0) . . . . . . . . . . . . . . . . 19 [2.1.2.4 Removed Specifications](#page-18-1) . . . . . . . . . . . . . . . . 19 [2.1.2.5 Reworked Specifications](#page-18-2) . . . . . . . . . . . . . . . . 19 [2.1.2.6 Mapping Specifications](#page-18-3) . . . . . . . . . . . . . . . . 19 [2.1.3 Release Documentation](#page-18-4) . . . . . . . . . . . . . . . . . . . . . 19 [2.2 History information in AUTOSAR](#page-18-5) . . . . . . . . . . . . . . . . . . . . . 19

[internal AUTOSAR releases](#page-9-0) . . . . . . . . . . . . . . . . . . 10

[valid AUTOSAR releases](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

3 of 34

[5 Release history](#page-29-0) 30

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

4 of 34

[5.1 Release R19-11](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

**References**

<span id="page-4-0"></span>[1] Explanation of ara::com API

AUTOSAR\_EXP\_ARAComAPI

<span id="page-4-2"></span>[3] SOME/IP Protocol Specification

AUTOSAR\_RS\_TimeSync

AUTOSAR\_SWS\_REST

5 of 34

<span id="page-4-5"></span>[6] Specification of Crypto Interface

AUTOSAR\_SWS\_CryptoInterface

<span id="page-4-6"></span>[7] Specification of RESTful communication

<span id="page-4-3"></span>[4] Specification of Manifest

AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-4-1"></span>[2] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-4-4"></span>[5] Requirements on Time Synchronization for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

<span id="page-5-0"></span>**1 Introduction**

release R19-11.

<span id="page-5-3"></span>**1.2.1 Introduction**

technical solutions.

<span id="page-5-4"></span>**1.2.2 Definition**

following kinds:

• textual explanations

• textual specifications

<span id="page-5-5"></span>**1.2.3 Overview on AUTOSAR's standards**

AUTOSAR delivers the following standards:

• test specifications

• source code

Schemata)

6 of 34

<span id="page-5-1"></span>**1.1 Scope of this document**

<span id="page-5-2"></span>**1.2 AUTOSAR standards**

Packaging its deliverables into different "standards"

• allows AUTOSAR to scale with market needs.

• eases the access to AUTOSAR solutions for users and

This document provides an overview of the AUTOSAR standard Adaptive Platform

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g. ARXML, UML models, XML

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

At the time of release, AUTOSAR ensures that dependencies are fulfilled.

Standard Abbreviation

The Adaptive Platform is AUTOSAR's solution for high-performance computing ECUs to build safety-related systems for use cases such as highly automated and au-

The Classic Platform is AUTOSAR's solution for embedded systems with hard real-time

The purpose of the Foundation standard is to enforce interoperability between the

Foundation contains common requirements and technical specifications (e.g. proto-

Each release of Classic and Adaptive Platform relies on a dedicated version of Foun-

**Classic Platform Adaptive Platform**

**Foundation**

**Figure 1.1: Dependencies of AUTOSAR Standards**

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

dation. The specific dependency is documented in chapter [1.3.6.](#page-9-1)

Adaptive Platform AP Classic Platform CP Foundation FO

<span id="page-6-0"></span>**1.2.3.1 Adaptive Platform**

<span id="page-6-1"></span>**1.2.3.2 Classic Platform**

and safety constraints.

<span id="page-6-2"></span>**1.2.3.3 Foundation**

AUTOSAR platforms.

7 of 34

cols) shared between the AUTOSAR platforms.

<span id="page-6-3"></span>**1.2.4 Dependencies between Standards**

tonomous driving.

<span id="page-7-0"></span>**1.2.5 Dependencies to other standards**

and the Classic Platform

<span id="page-7-2"></span>**1.3.1 Platform release number**

for the November 2019 release.

<span id="page-7-3"></span>**1.3.2 Internal release number**

pose is to identify a release as

incompatibly.

8 of 34

respective specifications.

• defines protocols implemented by Adaptive Platform

features of the Adaptive Platform are derived

<span id="page-7-1"></span>**1.3 Release Numbering and Life Cycle**

(e.g. usage in BSW modules in Classic Platform).

R19-11, which

This release of the Adaptive Platform depends on the standard Foundation in release

• contains the project objectives and the common requirements from which the

• contains common specification parts which apply to both, the Adaptive Platform

These dependencies are refined in the trace information of the requirements in the

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g. R19-11

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release numbers can be found in chapter [1.3.5.](#page-9-0) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g. R1.5.0).

<span id="page-8-0"></span>**1.3.3 Release life cycle of a major release**

based on the internal release numbering scheme):

and/or revisions (e.g. R4.0.2, R4.1.1)

Non-backward compatible extensions Backward compatible extensions Bug fixes

rounded by curly brackets. The states are:

related entity.

9 of 34

compatibility guarantee.

**release number**

dates of the list of known issues until end of life cycle.

Backward compatible extensions

<span id="page-8-1"></span>**1.3.4 Life cycle states of specification items and requirements**

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

• {Valid}: This indicates that the related entity is a valid part of the document. This is the default and also applies if no dedicated life cycle status is annotated for the

• {Draft}: This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g. R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g. R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e. up-

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

AUTOSAR AP R19-11

(LoKI)

**STOP**

• {Obsolete}: This indicates that the related entity is subject to be removed in one

The life cycle state of a requirement is found in the attribute "type". The states are the

<span id="page-9-0"></span>**1.3.5 Overview of AUTOSAR schema versions and corresponding internal**

According to the release life cycle of AUTOSAR the release R19-11 is a minor release.

<span id="page-9-1"></span>**1.3.6 Overview of AUTOSAR schema versions and corresponding valid**

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version AUTOSAR release

AUTOSAR\_00048 R19-11

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0

releases are mentioned for the sake of completeness.

of the following releases without further notice.

same as the specification item states.

**AUTOSAR releases**

**AUTOSAR releases**

10 of 34

<span id="page-10-0"></span>**1.4 Introduction to the Adaptive Platform**

on-board and off-board communication.

proach of the Classic Platform:

<span id="page-10-1"></span>**1.4.1 Release strategy**

Development Agreement.

ments. These tests are also part of the release.

validation aspect.

11 of 34

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high speed

The Adaptive Platform differs in a number of aspects from the standardization ap-

The Adaptive Platform changes its life cycle state to "Evolution" according to AUTOSAR's life cycle model for its standards (as depicted in chapter [1.3.3\)](#page-8-0). Starting with R19-11, AUTOSAR will release the Adaptive Platform together with the Classic Platform and Foundation in a yearly cycle. The life cycle state "Evolution" implies that users of the Adaptive Platform have a guarantee on backward compatibility for certain parts of the specifications. The differentiation is handled by the life cycle state of the

The Adaptive Platform is planned to be partially validated through an AUTOSARinternal implementation: the Adaptive Platform Demonstrator. This Demonstrator is available to all the partners and can provide further details to understand the underlying concepts of the Adaptive Platform. The Adaptive Platform Demonstrator is an exemplary implementation of the Adaptive Platform specifications. All further usage based on the Demonstrator (e.g. in series development) will become the responsibility of the respective partner. For legal constraints see the dedicated paragraphs in the

For the current releases, the Demonstrator software implementation has undergone only informal reviews with no strict quality assurance. AUTOSAR is increasing the

The Demonstrator comes with traceability up to the specifications to document the

Additionally AUTOSAR develops System Test specifications and implementation to support the test of the demonstrator implementation against the AUTOSAR require-

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

quality assurance significantly to ensure the quality criteria given by the project.

• Parallel validation of specification via software implementation

• Specification of functional clusters instead of modules

requirements and specification items according to chapter [1.3.4.](#page-8-1)

<span id="page-10-2"></span>**1.4.2 Parallel validation of specification via implementation**

The main purpose of the demonstrator - the validation of the specifications with an underlying process and well-defined quality criteria - will be started in the upcoming

**Figure 1.3: Overview of the AUTOSAR Adaptive Platform Demonstrator**

Based on the development history of the Classic Platform, AUTOSAR has decided to specify functional clusters instead of a specific software architecture to provide the implementers with options to find efficient solutions for the standardized features.

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy, the Adaptive

• Chapter [2](#page-13-0) provides a summary of changes since the previous release of the

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

release R20-11.

<span id="page-11-0"></span>**1.4.3 Specification depth**

<span id="page-11-1"></span>**1.5 Content of chapters**

Adaptive Platform.

12 of 34

This document is structured as follows:

Platform and its standardization approach.

• Chapter [3](#page-20-0) contains the overview of specifications comprising the release R19-11. This chapter is structured according to the clusters of AUTOSAR release R19-11.

• Chapter [5](#page-29-0) contains the detailed release history of all released specifications.

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Chapter [4](#page-23-0) contains remarks about known technical deficiencies.

13 of 34

<span id="page-13-0"></span>**2 Summary of changes**

ing the interaction between the two platforms.

enable an overall description of vehicle functionality (VFB++).

loaded from <https://www.w3.org/2001/03/xml.xsd>.

The following concepts in [2.1.1.1.1](#page-13-4) - [2.1.1.1.8](#page-15-1) have been introduced.

vious release R19-03.

<span id="page-13-2"></span>**2.1.1 Concepts**

14 of 34

<span id="page-13-3"></span>**2.1.1.1 Introduced Concepts**

<span id="page-13-4"></span>**2.1.1.1.1 IPsec Protocol**

even aware that their communication is secured.

**2.1.1.1.2 ServiceVersioningARAcom**

support version backwards-compatibility.

<span id="page-13-1"></span>**2.1 Release R19-11**

This chapter contains a summary of changes which were implemented since the pre-

Release R19-11 is the first Adaptive Platform release to introduce topics with the AUTOSAR concept development process. Several concepts affecting solely the Adaptive Platform have been introduced thereby adding functionality to the platform (Socket API, Recovery Action via Application, UCM Master, Service Versioning ara::com).

Additionally some concepts target both the Classic and Adaptive Platform, strengthen-

Those concepts are related to security (IPSec Protocol), communication (Signal Service Translation) and diagnostics (DoIP Extension) and abstract from the platforms to

The AUTOSAR XML Schema requires the xml namespace definition file xml.xsd as xsd:import. This file is not released with the AUTOSAR specifications but can be down-

The concept provides the ability to configure authenticated and/or encrypted communication between ECUs based on the the IETF IPsec standards. Since it works on the IP network layer 3, it can be used transparently. Applications need not be changed or

Support of contract service versioning. The service discovery can be configured to

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**2.1.1.1.3 Signal Service Translation**

**–** Signal-to-service translation

**–** Service-to-signal translation

**2.1.1.1.4 DoIP Extension**

should also be possible.

15 of 34

**–** To be implemented on Classic or Adaptive

**–** Support for end-to-end safety and security

**2.1.1.1.5 Abstract Platform System Description (VFB++)**

as draft. The concept will be further elaborated and extended in 2020.

bi-directionally trace between abstract platform and concrete level models.

The goal of this concept is to make Adaptive Machines interact with Classic ECUs. Adaptive Platform restricts communication to Service-oriented communication, whereas a major part of the vehicle's ECUs still uses Signal-based communication.

• A translation of these two communication approaches has to be performed:

To support end-to-end safety (E2E) for signal service translation both directions signal-to-service-translation and service-to-signal-translation - are covered. This includes use cases where both sides of communication use the same E2E profile as well as uses cases where different E2E profiles are in place. While performing signal-toservice translation the E2E status of the received payload is checked and forwarded to

The concept extends the DoIP specification with the possibility to allow diagnostic communication between DoIP nodes and internal testers located within the vehicle network.

The first concept part of "Abstract Platform System Description (VFB++)" is released

The concept introduces a model of a software-platform-independent system description (VFB-level communications, requirement annotation, requirement tracing) on an abstract platform level using the AUTOSAR methodology and meta-model. The abstract platform description should allow an OEM to model the vehicle communications matrix without specifying deployment platform specifics which may be deferred to a later methodology design stage. Using AUTOSAR traceability, it shall be possible to

The principal use cases are targeting AUTOSAR deployments in Classic or Adaptive AUTOSAR. However, deployments to "other" automotive or non-automotive domains

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

the targeted receiving communication part together with the translated payload.

**2.1.1.1.6 Socket Network Binding for ARA:com**

**2.1.1.1.7 Recovery Action via Application**

implemented in this handler.

<span id="page-15-1"></span>**2.1.1.1.8 UCM Master**

cations, driver interaction).

<span id="page-15-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

16 of 34

actually impacted specifications.

2020.

client.

"Socket Network Binding for ARA:com" is released as draft and will be validated in

The concept provides a static communication API (Raw Data Stream) that enables adaptive applications to read and write raw binary data streams to/from an external unit over Ethernet. The RawDataStreams API is provided as an alternative to SOME/IP, but without serialization. The main use case for the R19-11 release, is to transfer raw data from external sensors in ADAS applications, where the adaptive application acts as a

The concept will be further developed in the future releases, providing a more general approach with support for both client and server side of a Raw Data Stream connection.

The concept adds a new recovery action to Platform Health Management. This action notifies applications directly by call of a handler method. Recovery handling can be

This module enables the management and synchronization of "update campaigns" involving multiple ECUs/machines across a vehicle. This provides better means to update specific OEM applications (OTA client, vehicle safety manager, diagnostic appli-

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Please note that some of the specifications are marked by special text formatting:

Classic Platform

Classic Platform

Adaptive Platform

Foundation

Classic Platform

Adaptive Platform

Concept Name Specification Long Name Standard

IPsecProtocol

ServiceVersioningARAcom

Signal Service Translation

17 of 34

AUTOSAR

System Template

System Template

Parameters

Management

Management

Specification

Source

Glossary

Transformer

Transformer

Specification

Management

Management

DoIPExtension Requirements on Diagnostics Foundation

System Template

Requirements on IPsec Protocol Foundation

Specification of Manifest Adaptive Platform

Requirements on AUTOSAR Features

Requirements on Ethernet Support in

Specification of TCP/IP Stack

Specification of Service Discovery

Specification of ECU Configuration

Requirements on Communication

Specification of Communication

Explanation of Foundation Diagram

General Specification on Transformers

Specification of Manifest

Requirements on Manifest

E2E Protocol Specification Main Requirements

*Basic Software UML Model* Specification of SW-C End-to-End Communication Protection Library Specification of Module E2E

Specification of RTE Software Software Component Template

Specification of COM Based

Layered Software Architecture Requirements on System Template

Requirements on Manifest

Specification of Manifest

Requirements on Communication

Specification of Communication

5

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of SOME/IP Transformer

General Specification on Transformers

Classic Platform

Adaptive Platform

Adaptive Platform

Adaptive Platform

Adaptive Platform

4

Specification of Diagnostic over IP

Specification of ECU Configuration

**Specification of Abstract Platform** Adaptive Platform Glossary Foundation

*Basic Software UML Model*

Specification of Diagnostics Specification of Manifest

Concept Name Specification Long Name Standard

Glossary

(VFB++)

Socket Network Binding for ARA:com

Recovery Action via Application

<span id="page-17-0"></span>**2.1.2 Specifications**

<span id="page-17-1"></span>**2.1.2.1 New Specifications**

<span id="page-17-2"></span>**2.1.2.2 Migrated Specifications**

form to the AUTOSAR Foundation standard:

UCM Master

18 of 34

Abstract Platform System Description Foundation

Management

Management

Design

Design

The following new specifications were introduced via concepts:

• Specification of Abstract Platform (UID 947, TPS)

System Template

Parameters (XML)

Main Requirements

Specification of Manifest Specification of Communication

Requirements on Communication

Explanation of Adaptive Platform

Specification of Platform Health Management for Adaptive Platform

Requirements on Update and Configuration Management Specification of Update and Configuration Management Manifest Specification

Explanation of Adaptive Platform

**Table 2.1: Impact of Concepts**

With this release, the following specifications were moved from AUTOSAR Classic Plat-

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Manifest

Explanation of ara::com API Explanation of Sensor Interfaces

• none

<span id="page-18-0"></span>**2.1.2.3 Obsolete Specifications**

tems (UID 839, RS)

used by AUTOSAR.

<span id="page-18-1"></span>**2.1.2.4 Removed Specifications**

<span id="page-18-2"></span>**2.1.2.5 Reworked Specifications**

<span id="page-18-3"></span>**2.1.2.6 Mapping Specifications**

<span id="page-18-4"></span>**2.1.3 Release Documentation**

• none

• none

11.

19 of 34

The following specification is set to status "obsolete" in this release:

The following specification is set to status "removed" in this release:

The following documents have been changed fundamentally in R19-11

There were no major changes regarding the Release Documentation.

The following diagram shows the location of documentation of changes.

The Change Documentation will be available for Adaptive Platform starting with R20-

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

The following documents have been mapped in R19-11

<span id="page-18-5"></span>**2.2 History information in AUTOSAR**

• Guidelines for the use of the C++14 language in critical and safety-related sys-

This specification will be released by MISRA in their future release but will still be

• Requirement on Time Synchronization for Adaptive Platform (UID 879, RS)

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

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

20 of 34

**Document**

<span id="page-20-0"></span>**3 Specification overview**

• Release Documentation

• Adaptive Foundation

• Adaptive Services

**Release Documentation**

AUTOSAR Adaptive Platform Specification Hashes

Design guidelines for using parallel processing technologies on Adaptive

Explanation of Adaptive Platform

General Requirements specific to

General Specification of Adaptive

Guidelines for the use of the C++14 language in critical and safety-related

Guidelines for using Adaptive Platform

**Methodology and Manifests** Collection of blueprints for AUTOSAR

Adaptive Platform models

Requirements on Manifest

Specification

21 of 34

Adaptive Platform

**General**

Platform

Design

Platform

systems

interfaces

• Methodology and Manifests

• General

The published specifications are divided into the clusters

Adaptive Platform Release Overview AUTOSAR\_TR\_AdaptivePlatform

Explanation of Safety Overview AUTOSAR\_EXP\_SafetyOverview Functional Cluster Shortnames AUTOSAR\_TR\_FunctionalCluster

System Tests of Adaptive Platform AUTOSAR\_TR\_AdaptivePlatform

Meta Model AUTOSAR\_MMOD\_MetaModel Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema Methodology for Adaptive Platform AUTOSAR\_TR\_AdaptiveMethodology

Specification of Abstract Platform AUTOSAR\_TPS\_AbstractPlatform

The assignment of the specifications to these clusters is shown below.

Long Name File Name Life cycle changes

ReleaseOverview

Guidelines

Shortnames

AUTOSAR\_RS\_General

AUTOSAR\_SWS\_General

InterfacesGuidelines

GeneralBlueprints

SystemTests

Specification

AUTOSAR\_EXP\_AdaptivePlatform

AUTOSAR\_MOD\_AdaptivePlatform

AUTOSAR\_RS\_ManifestSpecification

5

— AUTOSAR CONFIDENTIAL —

AUTOSAR\_RS\_CPP14Guidelines obsolete (R19-03 version)

Initial release

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

SpecificationHashes

AUTOSAR\_TR\_AdaptivePlatform

AUTOSAR\_EXP\_ParallelProcessing

AUTOSAR\_EXP\_PlatformDesign

4

AUTOSAR\_SWS\_AdaptivePlatform

AUTOSAR\_TR\_XMLSchema

AUTOSAR\_SWS\_CoreTypes

AUTOSAR\_EXP\_IPsecImplementation

AUTOSAR\_RS\_Communication

AUTOSAR\_RS\_IdentityAndAccess

AUTOSAR\_RS\_OperatingSystem

AUTOSAR\_RS\_PlatformHealth

AUTOSAR\_RS\_SecurityManagement

AUTOSAR\_SWS\_Cryptography R19-03 version

AUTOSAR\_SWS\_Communication

AUTOSAR\_SWS\_Execution

AUTOSAR\_SWS\_IdentityAndAccess

AUTOSAR\_SWS\_OperatingSystem

AUTOSAR\_SWS\_PlatformHealth

AUTOSAR\_RS\_UpdateAndConfig

5

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

AUTOSAR\_SWS\_REST

AUTOSAR\_SWS\_Time Synchronization

AUTOSAR\_RS\_Execution

Long Name File Name Life cycle changes

Specification of Manifest AUTOSAR\_TPS\_ManifestSpecification

Explanation of ara::com API AUTOSAR\_EXP\_ARAComAPI

Requirements on Persistency AUTOSAR\_RS\_Persistency

Specification of Diagnostics AUTOSAR\_SWS\_Diagnostics

Specification of Log and Trace AUTOSAR\_SWS\_LogAndTrace

Specification of Persistency AUTOSAR\_SWS\_Persistency

Explanation of Sensor Interfaces AUTOSAR\_EXP\_SensorInterfaces Requirements of State Management AUTOSAR\_RS\_StateManagement

Types

Supplement

Guidelines

Management Requirements on Cryptography AUTOSAR\_RS\_Cryptography R19-03 version

Management

Management

Management

Management

Management

Management

Management

Management

Interface

Interface

Specification of Platform Types for

Supplementary material of the AUTOSAR XML Schema

Specification of Core Types for

Explanation of IPsec Implementation

Requirements on Identity and Access

Requirements on Operating System

Requirements on Platform Health Management for Adaptive Platform

Specification of Communication

Specification of Cryptography for

Specification of Identity and Access

Specification of Operating System

Specification of Platform Health Management for Adaptive Platform

Requirements on Update and Configuration Management

Specification of Time Synchronization

Specification of RESTful communication

for Adaptive Platform

**Adaptive Services**

22 of 34

Requirements on Security Management for Adaptive Platform

Specification of Execution

Requirements on Communication

Requirements on Execution

Adaptive Platform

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

AUTOSAR\_SWS\_UpdateAndConfig

**Table 3.1: Specification Overview**

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Long Name File Name Life cycle changes

Management

Management

Specification for Network Management AUTOSAR\_SWS\_Network

Specification of Update and Configuration Management

23 of 34

Specification of State Management AUTOSAR\_SWS\_StateManagement

<span id="page-23-0"></span>**4 Remarks to known technical deficiencies**

• **Specification of Operating System Interface (UID 719, SWS)**

• **Specification of Communication Management (UID 717, SWS)**

The following technical deficiencies are to be mentioned:

demonstrator code:

arguments.

ments in the next release.

mentations

24 of 34

in the upcoming release

tents.

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

There is currently no sufficient API providing periodic time-based processing to

The current version of this document is missing some functionality which is not standardized and specified within the SWS Communication Management document but described in Explanation of ara::com API [\[1\]](#page-4-0) and implemented in the

**–** Local Buffer Overruns: Currently it is not specified what happens if local buffers are full because the application accesses data slower than they are received over the network. The limitations regarding E2E protection and the

**–** The optionality introduced with the Tag-Length-Value serialization principle described in [\[3\]](#page-4-2) and [\[4\]](#page-4-3) does not support the existence of optional method

The sections "Resource Limitation" and "Fault Tolerance" are not complete. In particular the contents will be expanded with more properties and formal require-

**–** Test cases might not cover the whole RS as specified against test cases

scope than represented by test cases in corresponding sections

**–** Diagnostics traceability is obsolete as SRS is changed to RS

**–** Test Setup and configurations are exemplary only and may cover broader

**–** Test cases might not be fully covered by corresponding system test imple-

**–** System test cases are just examples, since there could be many ways to

**–** Log and Trace does not have any RS traceability. Traceability will be added

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**–** In the E2E test case, the common parts of the E2E profiles are checked

— AUTOSAR CONFIDENTIAL —

fulfill requirement RS\_OSI\_00102. This will be defined in a future release.

detectable failure modes are described in chapter 7.3.1 of [\[2\]](#page-4-1).

• **Specification of Execution Management (UID 721, SWS)**

• **System Tests of Adaptive Platform (UID 890, TR)**

define and implement use case scenarios

**–** Time Base (TB) of Time Synchronization has five TB types. (Synchronized Master TB, Offset Master TB, Synchronized Slave TB, Offset Slave TB, Pure Local TB.) [\[5\]](#page-4-4) describes multiple TB types as scope, but system test cases

**–** In Cryptography test cases STS\_CRYPTO\_00002 and STS\_CRYPTO\_00004, public and private keys are used only by the test application to simplify the test case (i.e. not corresponding to practical

**–** Even if the behavior is different, same application and/or service numbers

The released version of [\[6\]](#page-4-5) is identical to the released version in R19-03. The

Additionally the current version of this document is missing some functionality

**–** Secure Counter: There is currently no API available to access secure

The following functional domains and descriptions are still missing in the current

**–** Asynchronous interfaces: Currently there is only a synchronous API specification and asynchronous behavior (if required) should be implemented on the consumer application level. It can be done via utilization of dedicated

**–** X.509 certificates support: Crypto API doesn't provide complete specification of the X.509 certificates management on the client (ECU) side yet. Current version of Crypto API specifies only minimal subset of interfaces responsible for basic X.509 functionality and related on utilization of cryptographic algorithms. Current API supports extraction and parsing of only basic attributes of X.509 certificates and certification requests. An extension of the API specification by additional interfaces dedicated for complete support of X.509 extensions is planned for the next release of this specification. Note: Generally current specification of the X.509 Provider API is

**–** Memory management: In the current version of the specification Crypto Provider supports the safety-aligned memory management concept suitable for real-time applications. Up to the next release this concept will be extended for X.509 Provider too. Application of any memory management mechanisms specific for support of asynchronous calls (like std::future) is in

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

— AUTOSAR CONFIDENTIAL —

The configuration of encryption for Persistency is not defined in [\[4\]](#page-4-3).

counter primitives that an implementation may provide.

specification of the API will undergo a rework for the upcoming release.

may not cover whole TB types.

are used across different test cases

• **Specification of Persistency (UID 858, SWS)**

• **Specification of Crypto Interface (UID 883 ,SWS)**

that is available in the AUTOSAR Classic Platform:

execution threads for long-time operations.

preliminary and subject for extensions and changes.

scope a developer responsibility.

25 of 34

use of asymmetric keys)

version of Crypto API specification:

**–** Formats of cryptographic objects: Current version of Crypto API has minimal support of well-known cryptographic formats encoding/decoding: support of only DER and PEM encoding for X.509 certificates and certificate signing requests is required from any implementation of Crypto API. For other cryptographic objects an implementation can support only "raw" formats. Following extension of the Crypto API by unified interfaces for encoding/decoding of complex objects to standard formats is planned for the next release of this

**–** Key slots modeling: Now Crypto API defines some structures that should be produced as a result of the key slots modeling process. But the whole concept of the key slots modeling is not finished yet. Therefore Key Storage API can be updated slightly for next release in order to extend support of the ara::core::InstanceSpecifier type as one of mechanisms for the Logical Key

**–** Functional specification: Detailed functional specification (chapter 7) is not

**–** Depth of inheritance: The performance of the inheritance tree design applied for the Crypto Provider interfaces is still subject to further investigation. Therefore a redesign of APIs defined in namespace ara::crypto::cryp may be executed for next Autosar release, in order to achieve a very limited in-

**–** The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise

**–** The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only de-

**–** Chapter 7 describes some behavior informally that should rather be given

**–** For other Functional Clusters, implementation on Policy Enforcement Points

The provided Logging framework API is designed to be independent from the

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

— AUTOSAR CONFIDENTIAL —

available yet and will be elaborated for next Autosar AP release.

heritance depth (or completely "flattened" API design).

• **Specification of Core Types for Adaptive Platform (UID 903, SWS)**

• **Specification of Identity and Access Management (UID 900, SWS)**

**–** A detailed API will be added probably in Release R19-11.

are envisaged for the next release (R19-11).

• **Specification of Log and Trace (UID 853, SWS)**

specification.

Slot identification.

scope definition of this term.

as specification items.

**–** Currently limited to ara::com

26 of 34

scribes it as "implementation-defined".

underlying Logging back-end implementation and as such doesn't impose limita-

**–** The Adaptive Network Management is actually only supporting UdpNM.

**–** The Adaptive Network Management does not allow node detection (Repeat

**–** The Adaptive Network Management cannot be configured as the master

**–** The Adaptive Network Management does not support coordinated shutdown

**–** The Adaptive Network Management does not support passive mode and passive start-up. Passive start-up would mean that a node has started (i.e. goes to Normal mode), but the network has been woken up by another node.

**–** Modeling part for mapping the logical networks to the BitVector positions is

**–** Update and access of User Data was removed as the service interface to Applications has been removed. State Management will control the network request/release and it must be clarified if user data changes/indications shall

The following functionality is mentioned within this document but is not fully spec-

**–** There is currently no sufficient API providing periodic time-based processing

**–** Daisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health channel information to an entity external to PHM or another PHM instance)

**–** Platform Health Management configuration related to Supervision Modes is

**–** An API to inform Supervised Entities about the Supervision states is available only in polling mode. No API using notification mode is available in this

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**–** Interface with the Diagnostic Manager is not specified in this release.

— AUTOSAR CONFIDENTIAL —

to fulfill RS\_OSI\_00102. This will be defined in a future release.

• **Specification of Platform Health Management for Adaptive Platform (UID**

be done via State Management or directly by applications.

• **Specification of Operating System Interface (UID 719, SWS)**

is currently not supported in this document release.

not fully supported in this document release.

• **Specification for Network Management (UID 898, SWS)**

network coordinator.

using the information in CBV.

not available in the manifest.

ified in this release:

**851, SWS)**

release.

27 of 34

Message State) but only handles incoming requests.

tions.

• **Specification of RESTful communication (UID 876, SWS)**

• **Specification of State Management (UID 908, SWS)**

Platform will evolve in future releases.

request transmission.

specified in this release:

pected in R19-11.

28 of 34

Adaptive Diagnostics.

the usage of UpperCamelCase.

The interfaces are only specified to the point to make semantics clear. To be precise this document does not yet fully specify the qualification C++ functions noexcept, overloading of functions to provide move semantics for optimization purposes nor does it claim to be const-correct. Move semantics in particular are specified where required for semantic correctness only. Also only HTTP network binding aspects of the AUTOSAR meta model are currently supported by the SWS\_REST. No modeling of the RestServiceInterface internal structure is possible with the current SWS\_REST. The error handling for RESTful communication is currently limited due to the fact that errors are not reported in the context of a

This section lists known limitations of State Management and their relation to this release of the AUTOSAR Adaptive Platform with the intent to provide an indication how State Management within the context of the AUTOSAR Adaptive

The following functionality is mentioned within this document but is not (fully)

**–** This document will show the basic principles of the intended functionality of State Management. To enable State Management to be portable, in future versions of this document standardized fields and values shall be introduced.

**–** Communication Control for Diagnostic reasons this is not yet discussed with

**–** RequestRestart for Diagnostic reasons this is discussed with Adaptive Diag-

• **Specification of Time Synchronization for Adaptive Platform (UID 880, SWS)** The Time Synchronization module is bound to Adaptive Platform Systems.

For the TS, it is necessary that at least there is one TBR in the system, otherwise no functionality can be provided to the Adaptive Applications (i.e. the Adaptive

The current concept on TimeSync is not in line with the port prototype approach. The topic on InstanceSpecifier is not yet finalized. Further changes to be ex-

API design is not fully compliant to Adaptive Platform Design Rules which request

**–** Time Gateway: Time Gateway functionality is currently not in scope of the

**–** Out of Scope: Errors, which occurred during Global Time establishment and which are not caused by the module itself (i.e. loss of PTP global time is

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**–** Configuration: Please refer to the corresponding model elements.

— AUTOSAR CONFIDENTIAL —

Time Synchronization module for the Adaptive Platform.

nostics, but some interface details are not yet finalized.

Applications should not get any handle for Time Base Resources).

not an issue of the TS but of the TSP modules) are out of the scope of this

• **Specification of Update and Configuration Management (UID 888, SWS)**

UCM is not responsible to initiate the update process. UCM realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a safe state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other AUTOSAR Adaptive Platforms or AUTOSAR Classic Platforms within the vehicle. Therefore management of software dependencies between different physical or virtual ECU software platforms is currently out of UCM's scope but will be managed by the UCM Master which will be introduced in the next release.

The UCM receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e.UCM does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages have to be transferred to UCM by using the provided

The UCM update process is designed to cover updates on use case with single AUTOSAR Adaptive Platform. UCM can update Adaptive Applications, the AUTOSAR Adaptive Platform itself, including all functional clusters and the underlying OS. Distinction between different types of updates, such as safety critical updates vs infotainment updates, isn't addressed in this release. Currently such

The UCM is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters

The UCM do not support update of ECUs not supporting ARA::COM or UDS with

This UCM Master specification release scope is limited to update, install or remove of Adaptive platform Software Clusters. It is planned to specify any modification of Classic platform (being FOTA or non FOTA compatible) and non-Autosar

The AUTOSAR SWS REST [\[7\]](#page-4-6) defines a low-level API for REST-based communication. The content of section 12, on the other hand, applies for the configuration

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

distinction shall be included into vendor specific meta-data.

exchanged between UCM and its user.

platform from release 20-11.

29 of 34

aligned diagnostic flash sequence support.

• **Specification of Manifest (UID 713, TPS)**

of a not-yet standardized API on top of the ara::rest API.

module.

ara::com interface.

R19-11 supersedes R19-03

• Changed Document Status from Final to published

• Updates in Execution Management, Communication Management, Security, Diagnostics, Persistency, State Management, Network Management, Update and Configuration Management, Platform Health Management, Core Types chapters updated due to

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published.

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• No content changes

changes in SWS

Get/SetHandler

chapter 4

Service removed

chapters added

• remove machine state

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• editorial changes

• Added the obsolete statement

• Various minor updates for clarification

• Spelling updates in chapters 3 and 5

<span id="page-29-0"></span>**5 Release history**

<span id="page-29-1"></span>**5.1 Release R19-11**

on Adaptive Platform

Design guidelines for using parallel processing technologies

Release R19-11 was originally released on 28 November 2019.

Name Specification history entry

Adaptive Platform Release Overview • Release Life Cycle Status: R19-11 is in Evolution,

Explanation of Adaptive Platform Design • Updated the architecture logical view

Explanation of ara::com API • Added access to current field value from

Explanation of Sensor Interfaces • Added reference to Communication Management in

Functional Cluster Shortnames • Functional cluster shortname s2s for Signal to

Guidelines for using Adaptive Platform interfaces • Persistency and Platform Health Management

5

— AUTOSAR CONFIDENTIAL —

Methodology for Adaptive Platform • disentangle service interface handling

General Requirements specific to Adaptive Platform • More design guidelines added

General Specification of Adaptive Platform • No content changes.

Guidelines for the use of the C++14 language in critical and

safety-related systems

30 of 34

Explanation of IPsec Implementation Guidelines • No content changes

Explanation of Safety Overview • No content changes

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Improved requirements description and rationale

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published.

**–** Signal-To-Service Translation • Changed Document Status from Final to published

**–** Service Versioning

• Initialization/De-initialization

• No content changes.

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**–** RS\_CRYPTO\_02001 **–** RS\_CRYPTO\_02002 **–** RS\_CRYPTO\_02003 **–** RS\_CRYPTO\_02004 **–** RS\_CRYPTO\_02005 **–** RS\_CRYPTO\_02007 **–** RS\_CRYPTO\_02009 **–** RS\_CRYPTO\_02109 **–** RS\_CRYPTO\_02116 **–** RS\_CRYPTO\_02202 **–** RS\_CRYPTO\_02206)

**–** Signal2Service Translation **–** Service Versioning **–** Raw Data Streaming

4

• Introduced

• Communication

(Updated:

• editorial changes

• Additional E2E support

Requirements on Communication Management • Added new chapter Requirements Guidelines

Requirements on Cryptography • Editorial changes and rephrasing

Requirements on Execution Management • Updated: RS\_EM\_00009 and RS\_EM\_00103

5

— AUTOSAR CONFIDENTIAL —

Requirements on Identity and Access Management • No content changes

Requirements on Manifest Specification • Added requirements for

Requirements on Operating System Interface • Updated document structure

Requirements on Persistency • Statistic data

Requirements on Platform Health Management for Adaptive

Platform

31 of 34

Name Specification history entry Requirements of State Management • No content changes

• Reworded secure channel requirements RS\_SEC\_04001, RS\_SEC\_04003 and

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

**–** Signal2Service TranslationBinding

**–** Support for Invalid Values **–** Additional E2E support **–** Service Versioning

**–** Raw Data Streaming Interface

• Changed Document Status from Final to published

• Add specifications of BasicString and Byte, and add overloads and template specializations for ErrorCode, Result, Future, and Promise • Add bits about validity of InstanceSpecifier arguments, and rework the specification of its

• Rework ErrorCode to get rid of "User Message" and make "SupportDataType" implementation-defined • Replace PosixErrorDomain with CoreErrorDomain • Rename FutureErrorDomain accessor function • Changed Document Status from Final to published

• Crypto API is converted for usage of basic ara::core

• Detalization of Crypto API specification is extended

• Changed Document Status from Final to published

RS\_SEC\_04003

• Several quality improvments • Improved linking to Manifest

• Minor changes and bugfixes

construction mechanism

now it is single

types

• All bugs found after R18-03 are fixed

"Exception-less" approach

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Crypto API is converted for support of the

• Incorporated Quality Scope Review Findings • Partly removed obsolete requirements • Removed obsolete service interfaces

4

Requirements on Update and Configuration Management • Added UCM Master concept requirements

Specification for Network Management • Added Functional Cluster life cycle chapter

Specification of Core Types for Adaptive Platform • Rework error handling definitions

Specification of Cryptography for Adaptive Platform • "Direct" prefix of Crypto API is removed, because

Specification of Diagnostics • Document quality improvement and fixing bugs

5

— AUTOSAR CONFIDENTIAL —

Name Specification history entry

Specification of Abstract Platform • Initial release Specification of Communication Management • Introduced

Requirements on Security Management for Adaptive

Platform

32 of 34

4

Specification of Execution Management • Further refinement of State Management API and

semantics

• Introduced support for trusted platform • Added support for non-reporting Processes • Execution Management API uses Core types • Changed Document Status from Final to published

• Changed Document Status from Final to published.

remoteClientState() to chapter 8.2 Function

• Added Functional Cluster shutdown behavior. Added Funtional Cluster initialization via

• Removed TSYNC related spec items from chapter

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Clarified that Operating System must allow calling

• Changed Document Status from Final to published.

• Improved compliance with general AUTOSAR

• Improved naming and consistency of classes /

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published.

• Changed Document Status from Final to published

definitions (logging.h)

ara::core::Initialize()

• Refactoring and editorial changes

• Support for Raw Data Streams • Support for Vehicle Package • Support for Service Versioning

getenv() from C++ constructors. • Document template upgrade.

• Introduced storage statistics

methods / functions /constants

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Added recovery action via application • Usage of ara::core types in PHM APIs • Set data types to uint32\_t by default • Editorial rework of chapters 7 and 8

concepts

7.4

Name Specification history entry

Specification of Identity and Access Management • No content changes.

Specification of Log and Trace • Removed Class LogManager. Moved

Specification of Manifest • Overhaul of Signal-to-Service Translation

Specification of Persistency • Introduced reset and restore of storages

Specification of Platform Types for Adaptive Platform • No content changes.

Specification of RESTful communication • No content changes

Specification of Platform Health Management for Adaptive

Platform

33 of 34

Specification of Operating System Interface • Added description of startup and shutdown of OSI.

5

— AUTOSAR CONFIDENTIAL —

• RequestState and ReleaseRequest kept deprecated • Changed Document Status from Final to published

• Software Package state machine updated for

• Changed Document Status from Final to published

• Added new sections and test cases for Security Management, NetworkManagement and

• Added more test cases for CM, EMO, TS, and E2E • Changed Document Status from Final to published

4

StateClient

RS TimeSync specification

processing while streaming • Reviewed UCM State Machine • Added new security analysis appendix

• Add Time Validation

etc.)

Cryptography

Specification of State Management • Interface with ExecutionManagement changed to

Specification of Time Synchronization for Adaptive Platform • Requirements traceability changed to Foundation

System Tests of Adaptive Platform • Changed format for Actors (App, Events, Services

**Table 5.1: Release History**

— AUTOSAR CONFIDENTIAL —

Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Update and Configuration Management • Introduced UCM Master concept

Name Specification history entry

34 of 34