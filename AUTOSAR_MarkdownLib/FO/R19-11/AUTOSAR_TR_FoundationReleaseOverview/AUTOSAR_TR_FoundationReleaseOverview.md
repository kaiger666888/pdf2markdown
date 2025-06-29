Release Life Cycle Status: R19-11 is in Evolution, R19-11 supersedes R1.5

**Document Title** Foundation Release Overview

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R19-11

2019-11-28 R19-11

1 of 21

**Document Identification No** 781

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 21

writing from the publisher.

**Table of Contents**

3 of 21

[1 Introduction](#page-4-0) 5

[1.1 Scope of this document](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 AUTOSAR standards](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Introduction](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.2 Definition](#page-4-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.3 Overview on AUTOSAR's standards](#page-4-5) . . . . . . . . . . . . . . 5 [1.2.3.1 Adaptive Platform](#page-5-0) . . . . . . . . . . . . . . . . . . . . 6 [1.2.3.2 Classic Platform](#page-5-1) . . . . . . . . . . . . . . . . . . . . 6 [1.2.3.3 Foundation](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.4 Dependencies between Standards](#page-5-3) . . . . . . . . . . . . . . . 6 [1.3 Release Numbering and Life Cycle](#page-6-0) . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Platform release number](#page-6-1) . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Internal release number](#page-6-2) . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Release life cycle of a major release](#page-6-3) . . . . . . . . . . . . . . 7 [1.3.4 Life cycle states of specification items and requirements](#page-7-0) . . . 8

[1.3.5 Overview of AUTOSAR schema versions and corresponding](#page-8-0)

[1.3.6 Overview of AUTOSAR schema versions and corresponding](#page-8-1)

[1.4 Content of chapters](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[2.1 Release R19-11](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.1.1 Concepts](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.1.1.1 Introduced Concepts](#page-9-3) . . . . . . . . . . . . . . . . . . 10 [2.1.1.2 Impact of Concepts](#page-10-0) . . . . . . . . . . . . . . . . . . . 11 [2.1.2 Specifications](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.2.1 New Specifications](#page-12-1) . . . . . . . . . . . . . . . . . . . 13 [2.1.2.2 Migrated Specifications](#page-12-2) . . . . . . . . . . . . . . . . 13 [2.1.2.3 Obsolete Specifications](#page-12-3) . . . . . . . . . . . . . . . . 13 [2.1.2.4 Removed Specifications](#page-12-4) . . . . . . . . . . . . . . . . 13 [2.1.2.5 Reworked Specifications](#page-13-0) . . . . . . . . . . . . . . . . 14 [2.1.2.6 Moved specification parts](#page-13-1) . . . . . . . . . . . . . . . 14 [2.1.3 Release Documentation](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14 [2.2 History information in AUTOSAR](#page-13-3) . . . . . . . . . . . . . . . . . . . . . 14

[2 Summary of changes](#page-9-0) 10

[3 Specification overview](#page-15-0) 16

[4 Remarks to known technical deficiencies](#page-17-0) 18

[5 Release history](#page-18-0) 19

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

[5.1 Release R19-11](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[internal AUTOSAR releases](#page-8-0) . . . . . . . . . . . . . . . . . . 9

[valid AUTOSAR releases](#page-8-1) . . . . . . . . . . . . . . . . . . . . 9

**References**

4 of 21

<span id="page-3-0"></span>[1] Adaptive Platform Release Overview

<span id="page-3-1"></span>[2] Classic Platform Release Overview

AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

AUTOSAR\_TR\_ClassicPlatformReleaseOverview

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

<span id="page-4-0"></span>**1 Introduction**

R19-11.

<span id="page-4-1"></span>**1.1 Scope of this document**

<span id="page-4-2"></span>**1.2 AUTOSAR standards**

Packaging its deliverables into different "standards"

• allows AUTOSAR to scale with market needs.

• eases the access to AUTOSAR solutions for users and

<span id="page-4-3"></span>**1.2.1 Introduction**

technical solutions.

<span id="page-4-4"></span>**1.2.2 Definition**

following kinds:

• textual explanations

• textual specifications

<span id="page-4-5"></span>**1.2.3 Overview on AUTOSAR's standards**

AUTOSAR delivers the following standards:

• test specifications

• source code

Schemata)

5 of 21

This document provides an overview of the AUTOSAR standard Foundation Release

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g. ARXML, UML models, XML

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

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

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

dation. The specific dependency is documented in chapter [1.3.6.](#page-8-1)

Adaptive Platform AP Classic Platform CP Foundation FO

<span id="page-5-0"></span>**1.2.3.1 Adaptive Platform**

<span id="page-5-1"></span>**1.2.3.2 Classic Platform**

and safety constraints.

<span id="page-5-2"></span>**1.2.3.3 Foundation**

AUTOSAR platforms.

6 of 21

cols) shared between the AUTOSAR platforms.

<span id="page-5-3"></span>**1.2.4 Dependencies between Standards**

tonomous driving.

<span id="page-6-0"></span>**1.3 Release Numbering and Life Cycle**

(e.g. usage in BSW modules in Classic Platform).

<span id="page-6-3"></span>**1.3.3 Release life cycle of a major release**

based on the internal release numbering scheme):

and/or revisions (e.g. R4.0.2, R4.1.1)

dates of the list of known issues until end of life cycle.

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g. R19-11

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release numbers can be found in chapter [1.3.5.](#page-8-0) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g. R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g. R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e. up-

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g. R1.5.0).

<span id="page-6-1"></span>**1.3.1 Platform release number**

for the November 2019 release.

<span id="page-6-2"></span>**1.3.2 Internal release number**

pose is to identify a release as

incompatibly.

7 of 21

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

Backward compatible extensions

<span id="page-7-0"></span>**1.3.4 Life cycle states of specification items and requirements**

of the following releases without further notice.

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

• {Valid}: This indicates that the related entity is a valid part of the document. This is the default and also applies if no dedicated life cycle status is annotated for the

• {Draft}: This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward

• {Obsolete}: This indicates that the related entity is subject to be removed in one

The life cycle state of a requirement is found in the attribute "type". The states are the

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Non-backward compatible extensions Backward compatible extensions Bug fixes

rounded by curly brackets. The states are:

related entity.

8 of 21

compatibility guarantee.

same as the specification item states.

**release number**

AUTOSAR FO R19-11

(LoKI)

**STOP**

<span id="page-8-0"></span>**1.3.5 Overview of AUTOSAR schema versions and corresponding internal**

According to the release life cycle of AUTOSAR the release R19-11 is a minor release.

<span id="page-8-1"></span>**1.3.6 Overview of AUTOSAR schema versions and corresponding valid**

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

• Chapter [1](#page-4-0) provides an introduction to AUTOSAR's release strategy and its stan-

• Chapter [2](#page-9-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-15-0) contains the overview of specifications comprising the AUTOSAR Foundation Release R19-11. This chapter is structured according to the clus-

• Chapter [5](#page-18-0) contains the detailed revision history of all released specifications.

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version AUTOSAR release

ters being in use in AUTOSAR Foundation Release R19-11.

• Chapter [4](#page-17-0) contains remarks about known technical deficiencies.

AUTOSAR\_00048 R19-11

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0

releases are mentioned for the sake of completeness.

**AUTOSAR releases**

**AUTOSAR releases**

<span id="page-8-2"></span>**1.4 Content of chapters**

dardization approach.

Foundation.

9 of 21

This document is structured as follows:

<span id="page-9-0"></span>**2 Summary of changes**

vious release R1.5.1.

<span id="page-9-2"></span>**2.1.1 Concepts**

<span id="page-9-3"></span>**2.1.1.1 Introduced Concepts**

**2.1.1.1.1 DoIPExtension**

<span id="page-9-4"></span>**2.1.1.1.2 IPsec Protocol**

10 of 21

<span id="page-9-1"></span>**2.1 Release R19-11**

This chapter contains a summary of changes which were implemented since the pre-

The purpose of the Foundation standard is to enforce interoperability between the AUTOSAR platforms and therefore contains common requirements and technical spec-

With the current release, this goal has been pursued once more. Especially in the technical fields of communication security, diagnostics and translation between signaland service-based communication progress has been made to strengthen the interop-

The concept extends the DoIP specification with the possibility to allow diagnostic communication between DoIP nodes and internal testers located within the vehicle network.

The concept provides the ability to configure authenticated and/or encrypted communication between ECUs based on the the IETF IPsec standards. Since it works on the IP network layer 3, it can be used transparently. Applications need not be changed or

The first concept part of "Abstract Platform System Description (VFB++)" is released

The concept introduces a model of a software platform independent system description (VFB-level communications, requirement annotation, requirement tracing) on an

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

ifications (e.g. protocols) shared between the AUTOSAR platforms.

The following concepts in [2.1.1.1.2](#page-9-4) - [2.1.1.1.4](#page-10-1) have been introduced.

erability between Classic and Adaptive Platform.

even aware that their communication is secured.

**2.1.1.1.3 Abstract Platform System Description (VFB++)**

as draft. The concept will be further elaborated and extended in 2020.

abstract platform level using the AUTOSAR methodology and meta-model. The abstract platform description should allow an OEM to model the vehicle communications matrix without specifying deployment platform specifics which may be deferred to a later methodology design stage. Using AUTOSAR traceability, it shall be possible to

The principal use cases are targeting AUTOSAR deployments in Classic or Adaptive AUTOSAR. However, deployments to "other" automotive or non-automotive domains

For End-to-End support (safety) for signal service translation both directions, signalservice-translation and service-signal-translation are covered. This includes use cases where both sides of communication use the same E2E profile as well as uses cases where different E2E profiles are in place. While performing signal service translation the E2E status of the received payload is checked and forwarded to the targeted re-

The general description of this concept can be found in the Release Overviews of the

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Requirements on Diagnostics Foundation

Specification of Diagnostics Adaptive Platform

Classic Platform

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Please note that some of the specifications are marked by special text formatting:

Specification of Diagnostic over IP

Specification of ECU Configuration

5

— AUTOSAR CONFIDENTIAL —

*Basic Software UML Model*

bi-directionally trace between abstract platform and concrete level models.

ceiving communication part together with the translated payload.

Concept Name Specification Long Name Standard

System Template

Parameters (XML)

should also be possible.

<span id="page-10-1"></span>**2.1.1.1.4 Signal Service Translation**

Adaptive Platform [\[1\]](#page-3-0) and Classic Platform [\[2\]](#page-3-1).

<span id="page-10-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

DoIPExtension

11 of 21

actually impacted specifications.

Classic Platform

Adaptive Platform

Foundation

Classic Platform

Adaptive Platform

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

4

Requirements on AUTOSAR Features

Requirements on Ethernet Support in

Specification of TCP/IP Stack

Requirements on IPsec Protocol Foundation

Specification of Manifest Adaptive Platform

Specification of Abstract Platform Adaptive Platform Glossary Foundation

Concept Name Specification Long Name Standard

IPsecProtocol

(VFB++)

Socket Network Binding for ARA:com

Signal Service Translation

12 of 21

Specification of Manifest

System Template

Main Requirements

Specification of Manifest Specification of Communication

Requirements on Communication

Explanation of Adaptive Platform

Explanation of Foundation Diagram

General Specification on Transformers

Explanation of ara::com API Explanation of Sensor Interfaces

E2E Protocol Specification Main Requirements

*Basic Software UML Model* Specification of SW-C End-to-End Communication Protection Library Specification of Module E2E

Specification of RTE Software Software Component Template

Specification of COM Based

Layered Software Architecture Requirements on System Template

Requirements on Manifest

Specification of Manifest

Specification of SOME/IP Transformer

General Specification on Transformers

5

— AUTOSAR CONFIDENTIAL —

AUTOSAR

Glossary

Abstract Platform System Description Foundation

Management

Management

Design

Source

Glossary

Transformer

Transformer

Specification

System Template

4

**Table 2.1: Impact of Concepts**

Requirements on Communication

Specification of Communication

• List of known Issues of Secure Hardware Extensions (UID 971, TR)

With this release, the following specifications were moved from Adaptive Platform to

With this release, the following specifications were moved from Classic Platform to the

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

The following specification is set to status "obsolete" in this release:

The following specification is set to status "removed" in this release:

• Requirements on E2E Communication Protection (UID 651, SRS) to Require-

Concept Name Specification Long Name Standard

Management

Management

<span id="page-12-0"></span>**2.1.2 Specifications**

<span id="page-12-1"></span>**2.1.2.1 New Specifications**

<span id="page-12-2"></span>**2.1.2.2 Migrated Specifications**

ments on E2E (UID 847, RS)

<span id="page-12-3"></span>**2.1.2.3 Obsolete Specifications**

<span id="page-12-4"></span>**2.1.2.4 Removed Specifications**

the Foundation standard:

Foundation standard:

• none

• none

• none

13 of 21

• Secure Hardware Extensions (UID 948, TR)

• Requirements on IPsec Protocol (UID 970, RS)

<span id="page-13-0"></span>**2.1.2.5 Reworked Specifications**

<span id="page-13-1"></span>**2.1.2.6 Moved specification parts**

<span id="page-13-2"></span>**2.1.3 Release Documentation**

11.

14 of 21

<span id="page-13-3"></span>**2.2 History information in AUTOSAR**

**2.1.2.6.1 Specification parts moved to RS E2E**

• Target: Requirements on E2E (UID 847, RS)

SRS\_E2E Requirement ID RS\_E2E Requirment ID SRS\_E2E\_08540 RS\_E2E\_08540 SRS\_E2E\_08538 RS\_E2E\_08538 SRS\_E2E\_08528 RS\_E2E\_08528 SRS\_E2E\_08527 RS\_E2E\_08527 SRS\_E2E\_08529 RS\_E2E\_08529 SRS\_E2E\_08530 RS\_E2E\_08530 SRS\_E2E\_08531 RS\_E2E\_08531 SRS\_E2E\_08533 RS\_E2E\_08533 SRS\_E2E\_08534 RS\_E2E\_08534 SRS\_E2E\_08536 RS\_E2E\_08536 SRS\_E2E\_08537 RS\_E2E\_08537 SRS\_E2E\_08539 RS\_E2E\_08539

There were no major changes regarding the Release Documentation.

The following diagram shows the location of documentation of changes.

The Change Documentation will be available for Adaptive Platform starting with R20-

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

• none

The following documents have been changed fundamentally in R19-11

The following specification parts have been moved to other documents in R19-11.

• Source: Requirements on E2E Communication Protection (UID 651, SRS)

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

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

15 of 21

**Document**

<span id="page-15-0"></span>**3 Specification overview**

• Release Documentation

• Methodology and Templates

• Communication Management

• General

• Diagnostics

• Protocols

• Crypto

**Release Documentation**

Hashes

**General**

Source

**Diagnostics**

Management

Components

**Protocols**

16 of 21

• Health Monitoring

AUTOSAR Foundation Specification

Explanation of Foundation Diagram

**Methodology and Templates**

**Communication Management** Requirements on AUTOSAR Network

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

The published specifications are divided into the clusters

The assignment of the specifications to these clusters is shown below.

Overview

Source

TraceProfile

Protocol Requirements on IPsec Protocol AUTOSAR\_RS\_IPsecProtocol Initial release

Foundation Release Overview AUTOSAR\_TR\_FoundationRelease

Glossary AUTOSAR\_TR\_Glossary Main Requirements AUTOSAR\_RS\_Main

Project Objectives AUTOSAR\_RS\_ProjectObjectives

Requirements on Methodology AUTOSAR\_RS\_Methodology

Requirements on Diagnostics AUTOSAR\_RS\_Diagnostics

Requirements on E2E AUTOSAR\_RS\_E2E

Requirements on Log and Trace AUTOSAR\_RS\_LogAndTrace

E2E Protocol Specification AUTOSAR\_PRS\_E2EProtocol Log and Trace Protocol Specification AUTOSAR\_PRS\_LogAndTrace

Long Name File Name Life cycle changes

AUTOSAR\_TR\_Foundation SpecificationHashes

AUTOSAR\_EXP\_FoundationDiagram

AUTOSAR\_RS\_NetworkManagement

5

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

AUTOSAR\_RS\_FoundationDebug

Initial release

Initial release

4

AUTOSAR\_RS\_SOMEIPService

AUTOSAR\_PRS\_SOMEIPService

AUTOSAR\_PRS\_TimeSyncProtocol

AUTOSAR\_TR\_ListOfKnownIssues SecureHardwareExtensions

**Table 3.1: Specification Overview**

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

AUTOSAR\_RS\_TimeSync

AUTOSAR\_PRS\_Network ManagementProtocol

Long Name File Name Life cycle changes

DiscoveryProtocol

DiscoveryProtocol

Requirements on SOME/IP Protocol AUTOSAR\_RS\_SOMEIPProtocol

SOME/IP Protocol Specification AUTOSAR\_PRS\_SOMEIPProtocol

Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring Specification of Health Monitoring AUTOSAR\_SWS\_HealthMonitoring

Secure Hardware Extensions AUTOSAR\_TR\_SecureHardware

Extensions

Requirements on SOME/IP Service

SOME/IP Service Discovery Protocol

Specification of the AUTOSAR Network

Discovery Protocol

Specification

Specification

**Crypto**

17 of 21

Requirements on Time Synchronization

Management Protocol

**Health Monitoring**

Time Synchronization Protocol

List of known Issues of Secure Hardware Extensions

<span id="page-17-0"></span>**4 Remarks to known technical deficiencies**

tents.

18 of 21

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

There are no additional technical deficiencies to be mentioned in this release.

<span id="page-18-0"></span>**5 Release history**

<span id="page-18-1"></span>**5.1 Release R19-11**

Release R19-11 was originally released on 28 November 2019.

Name Specification history entry

E2E Protocol Specification • Introduction of Constraints for Client-Server

Foundation Release Overview • Release Life Cycle Status: R19-11 is in Evolution,

Glossary • Removed FlexRay specific terms

Log and Trace Protocol Specification • Added Proposal Usage of LogLevels

Main Requirements • Added requirement from concept VFB++

Requirements on AUTOSAR Network Management • Editorial changes/clarifications

Requirements on Debugging, Tracing and Profiling support

of AUTOSAR Components

19 of 21

Project Objectives • Update of project objectives to reflect AUTOSAR

5

— AUTOSAR CONFIDENTIAL —

List of known Issues of Secure Hardware Extensions • Initial release.

Communication.

E2E-Statemachine.

R19-11 supersedes R1.5

**–** Secure channel **–** Abstract Platform **–** Raw Data Stream

**–** Signal Service Translation

• Changed Document Status from Final to published

• This is a republication of "Errata and amendments to SHE v1.1, rev439" from 2009-10-16 applicable to AUTOSAR\_TR\_SecureHardwareExtensions

• Added Recommendation to transmit IDs of arbitrary

• Changed Document Status from Final to published

• Added requirement from concept Signal Service

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

P02 and P22.

• Added new terms:

length

• Editorial changes

Translation

• Editorial changes

objectives discussed in SC

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

• Added E2E\_PXXForward functionality to provide a mechanism for replicating received E2E Errors. • Incorporated new configuration options for switching

• Fixed interoperability issues between P01 and P11,

• Changed Document Status from Final to published.

between valid and invalid state of

• New requirements for CP and AP

• Requirements moved from CP SRS E2E

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

**–** Serialization of fixed length array data **–** Support for Data Accumulation feature

• Introduce implementsLegacyStringSerialization tag

• Changed Document Status from Final to published

**–** Startup Behavior (random value) **–** Service Versioning in VLAN **–** Load Balancing option behavior

• Introduce retry max counter for subscription of

• Changed Document Status from Final to published

**–** Support for unit64 / sint64 **–** Error-Codes for E2E-Protection

**–** Contradicting requirements

implementsSOMEIPStringHandling)

**–** Re-boot Detection

• Contradicting requirements improved

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

• Clarify

(as successor of

• Editorial Changes

Eventgroup

• Editorial changes

5

— AUTOSAR CONFIDENTIAL —

4

Requirements on E2E • Functional requirements: information added

Name Specification history entry

Requirements on Health Monitoring • Editorial changes

Requirements on Methodology • No content changes

Requirements on SOME/IP Protocol • No content changes

Requirements on SOME/IP Service Discovery Protocol • Editorial changes

Secure Hardware Extensions • Initial release SOME/IP Protocol Specification • Added

SOME/IP Service Discovery Protocol Specification • Clarify:

20 of 21

Requirements on Time Synchronization • Added Time Validation use case

Requirements on IPsec Protocol • Initial release Requirements on Log and Trace • No content changes

Requirements on Diagnostics • Renamed to RS Diagnostics

• Deleted parameter "number of instances" from HealthChannel and SupervisedEntity

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Removed SWS\_HM\_00071

• No content changes

4

Time Synchronization Protocol Specification • Clarified SGW value handling for missing Sub-TLVs

**Table 5.1: Release History**

— AUTOSAR CONFIDENTIAL —

Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Specification of Health Monitoring • Clarifications in specification of supervisions

Name Specification history entry

Specification of the AUTOSAR Network Management

Protocol

21 of 21