Release Life Cycle Status: R20-11 is in Evolution, R20-11 supersedes R19-11

**Document Title** Foundation Release Overview

**Document Change History**

1 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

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

[1 Introduction](#page-4-0) 5

[1.1 Scope of this document](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Terminology and Licenses](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Terminology statement](#page-4-3) . . . . . . . . . . . . . . . . . . . . . 5 [1.2.2 Usage of W3C XML schema](#page-4-4) . . . . . . . . . . . . . . . . . . 5 [1.3 AUTOSAR Standards](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Introduction](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.2 Definition](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.3 Overview on AUTOSAR's Standards](#page-6-0) . . . . . . . . . . . . . . 7 [1.3.3.1 Adaptive Platform](#page-6-1) . . . . . . . . . . . . . . . . . . . . 7 [1.3.3.2 Classic Platform](#page-6-2) . . . . . . . . . . . . . . . . . . . . 7 [1.3.3.3 Foundation](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.4 Dependencies between Standards](#page-6-4) . . . . . . . . . . . . . . . 7 [1.4 Release Numbering and Life Cycle](#page-7-0) . . . . . . . . . . . . . . . . . . . . 8 [1.4.1 Platform release number](#page-7-1) . . . . . . . . . . . . . . . . . . . . 8 [1.4.2 Internal release number](#page-7-2) . . . . . . . . . . . . . . . . . . . . . 8 [1.4.3 Release life cycle of a major release](#page-7-3) . . . . . . . . . . . . . . 8 [1.4.4 Life cycle states of specification items and requirements](#page-8-0) . . . 9

[1.4.5 Overview of AUTOSAR schema versions and corresponding](#page-9-0)

[1.4.6 Overview of AUTOSAR schema versions and corresponding](#page-9-1)

[1.5 Content of chapters](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 Release R20-11](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.1.1 Concepts](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.1.1.1 Introduced Concepts](#page-10-3) . . . . . . . . . . . . . . . . . . 11 [2.1.1.2 Impact of Concepts](#page-12-0) . . . . . . . . . . . . . . . . . . . 13 [2.1.1.3 Validated Concepts](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [2.1.2 Specifications](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.1.2.1 New Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . 17 [2.1.2.2 Renamed Specifications](#page-16-2) . . . . . . . . . . . . . . . . 17 [2.1.2.3 Migrated Specifications](#page-16-3) . . . . . . . . . . . . . . . . 17 [2.1.2.4 Obsolete Specifications](#page-16-4) . . . . . . . . . . . . . . . . 17 [2.1.2.5 Removed Specifications](#page-16-5) . . . . . . . . . . . . . . . . 17 [2.1.2.6 Reworked Specifications](#page-17-0) . . . . . . . . . . . . . . . . 18 [2.1.2.7 Moved Specification parts](#page-17-1) . . . . . . . . . . . . . . . 18 [2.1.3 Release Documentation](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18 [2.2 History information in AUTOSAR](#page-17-3) . . . . . . . . . . . . . . . . . . . . . 18

[2 Summary of changes](#page-10-0) 11

[3 Specification overview](#page-18-0) 19

[4 Remarks to known technical deficiencies](#page-21-0) 22

3 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

[internal AUTOSAR releases](#page-9-0) . . . . . . . . . . . . . . . . . . 10

[valid AUTOSAR releases](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10

[4.1 Recommended Methods and Practices for Timing Analysis and Design](#page-21-1)

[within the AUTOSAR Development Process \(UID 645, TR\)](#page-21-1) . . . . . . . 22

[4.2 E2E Protocol Specification \(UID 849, PRS\)](#page-21-2) . . . . . . . . . . . . . . . 22 [4.3 Specification of Intrusion Detection System Protocol \(UID 981, PRS\)](#page-22-0) . 23 [4.4 Specification of Health Monitoring \(UID 850, ASWS\)](#page-22-1) . . . . . . . . . . 23

[5 Release history](#page-23-0) 24

4 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

[5.1 Release R20-11](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

<span id="page-4-0"></span>**1 Introduction**

R20-11.

parallel.

License

<span id="page-4-1"></span>**1.1 Scope of this document**

<span id="page-4-2"></span>**1.2 Terminology and Licenses**

<span id="page-4-3"></span>**1.2.1 Terminology statement**

<span id="page-4-4"></span>**1.2.2 Usage of W3C XML schema**

(MIT, ERCIM, Keio, Beihang)."

This document provides an overview of the AUTOSAR standard Foundation Release

AUTOSAR has identified a use of previously common terminology that can be considered oppressive or racist, such as master/slave and black/white list, or in other contexts such as gender or age as harmful connotations. AUTOSAR is currently planning a discussion with all the working groups to replace these terms starting in R21-11. AUTOSAR is committed to provide all specification documents without these terminology in the coming and future releases. Nevertheless, it may take several releases before the terms are completely replaced, as AUTOSAR has to continue its operations and thousands of pages of existing specifications have to be reviewed and updated in

The AUTOSAR XML Schema requires the XML namespace definition file xml.xsd.

[Consortium/Legal/2015/copyright-software-and-document](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document).

understood, and will comply with the following terms and conditions.

There are several occurrences of the "xml.xsd" file within this release. For all occurrences the W3C license applies which can be found on [https://www.w3.org/](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document)

By obtaining and/or copying this work, you (the licensee) agree that you have read,

Permission to copy, modify, and distribute this work, with or without modification, for any purpose and without fee or royalty is hereby granted, provided that you include the

The full text of this NOTICE in a location viewable to users of the redistributed or derivative work. Any pre-existing intellectual property disclaimers, notices, or terms and conditions. If none exist, the W3C Software and Document Short Notice should be included. Notice of any changes or modifications, through a copyright statement on the new code or document such as "This software or document includes material copied from or derived from [title and URI of the W3C document]. Copyright c [YEAR] W3C <sup>R</sup>

5 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g. ARXML, UML models, XML

6 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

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

<span id="page-6-0"></span>**1.3.3 Overview on AUTOSAR's Standards**

The Adaptive Platform is AUTOSAR's solution for high-performance computing ECUs to build safety-related systems for use cases such as highly automated and au-

The Classic Platform is AUTOSAR's solution for embedded systems with hard real-time

The purpose of the Foundation standard is to enforce interoperability between the

Foundation contains the generic artifacts that are common for AP and CP to ensure

Each release of Classic and Adaptive Platform relies on a dedicated version of Foun-

7 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

AUTOSAR delivers the following standards:

Standard Abbreviation

Adaptive Platform AP Classic Platform CP Foundation FO

<span id="page-6-1"></span>**1.3.3.1 Adaptive Platform**

<span id="page-6-2"></span>**1.3.3.2 Classic Platform**

and safety constraints.

<span id="page-6-3"></span>**1.3.3.3 Foundation**

AUTOSAR platforms.

compatibility between

• Classic- and Adaptive Platform

<span id="page-6-4"></span>**1.3.4 Dependencies between Standards**

• Non-AUTOSAR platforms to AUTOSAR platforms

dation. The specific dependency is documented in chapter [1.4.6.](#page-9-1)

tonomous driving.

**Foundation**

**Figure 1.1: Dependencies of AUTOSAR Standards**

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g. R20-11

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release numbers can be found in chapter [1.4.5.](#page-9-0) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

Each major release goes through four consecutive steps within its life cycle (examples

8 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g. R1.5.0).

<span id="page-7-0"></span>**1.4 Release Numbering and Life Cycle**

(e.g. usage in BSW modules in Classic Platform).

<span id="page-7-3"></span>**1.4.3 Release life cycle of a major release**

based on the internal release numbering scheme):

<span id="page-7-1"></span>**1.4.1 Platform release number**

for the November 2020 release.

<span id="page-7-2"></span>**1.4.2 Internal release number**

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

<span id="page-8-0"></span>**1.4.4 Life cycle states of specification items and requirements**

of the following releases without further notice.

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

• {Valid}: This indicates that the related entity is a valid part of the document. This is the default and also applies if no dedicated life cycle status is annotated for the

• {Draft}: This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward

• {Obsolete}: This indicates that the related entity is subject to be removed in one

The life cycle state of a requirement is found in the attribute "type". The states are the

9 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g. R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e. up-

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

AUTOSAR FO R20-11

(LoKI)

**STOP**

<span id="page-9-0"></span>**1.4.5 Overview of AUTOSAR schema versions and corresponding internal**

According to the release life cycle of AUTOSAR the release R20-11 is a minor release.

<span id="page-9-1"></span>**1.4.6 Overview of AUTOSAR schema versions and corresponding valid**

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

• Chapter [1](#page-4-0) provides an introduction to AUTOSAR's release strategy and its stan-

• Chapter [2](#page-10-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-18-0) contains the overview of specifications comprising the AUTOSAR Foundation Release R20-11. This chapter is structured according to the clus-

• Chapter [5](#page-23-0) contains the detailed revision history of all released specifications.

10 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

ters being in use in AUTOSAR Foundation Release R20-11.

• Chapter [4](#page-21-0) contains remarks about known technical deficiencies.

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0

**AUTOSAR releases**

**AUTOSAR releases**

releases are mentioned for the sake of completeness.

Schema Version AUTOSAR release

AUTOSAR\_00048 R19-11 AUTOSAR\_00049 R20-11

<span id="page-9-2"></span>**1.5 Content of chapters**

dardization approach.

Foundation.

This document is structured as follows:

<span id="page-10-0"></span>**2 Summary of changes**

previous release R19-11.

<span id="page-10-1"></span>**2.1 Release R20-11**

<span id="page-10-2"></span>**2.1.1 Concepts**

<span id="page-10-3"></span>**2.1.1.1 Introduced Concepts**

application or diagnostic.

<span id="page-10-4"></span>**2.1.1.1.1 Vehicle Network State Management**

**2.1.1.1.2 Intrusion Detection System Manager**

allows to model properties of the IDS on system level.

This chapter contains a summary of changes which have been implemented since the

The purpose of the Foundation standard is to enforce interoperability between the AUTOSAR platforms and therefore contains common requirements and technical spec-

With the current release, this goal has been pursued once more. Especially in the technical fields of security, safety and health management progress has been made to

The concept extends the existing PNC coordination algorithm which is based on static routings by the possibility to learn additional routings dynamically. This learning is implemented as a special phase within the PNC algorithm and can be triggered by

The concept "Intrusion Detection System Manager" specifies a framework for an AUTOSAR based Intrusion Detection System (IDS). This includes the BSW components "Intrusion Detection System Manager (IdsM)" and "Adaptive Intrusion Detection System Manager (Adaptive IdsM)". Furthermore extensions of basic software modules are specified to enable reporting of security events to the IdsM. A protocol specification for transmitting qualified security events over the vehicle network was released. The security extract template specified by concept "Intrusion Detection System Manager"

11 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

ifications (e.g. protocols) shared between the AUTOSAR platforms.

strengthen the interoperability between Classic and Adaptive Platform.

The following concepts in [2.1.1.1.1](#page-10-4) - [2.1.1.1.7](#page-11-0) have been introduced.

**2.1.1.1.3 System Health Management**

**2.1.1.1.4 Ethernet Wakeup On Dataline**

**2.1.1.1.5 Classic Platform Flexibility**

oped, integrated, tested, and programmed.

specifications of functional clusters towards RS Safety.

<span id="page-11-0"></span>**2.1.1.1.7 Rework of PNC related ComM and NM handling**

"Health of Service".

behaviour.

**2.1.1.1.6 RS Safety**

System Health Monitor uses health information from PHM instances or WdgM instances to build an overall Health Indicator. The estimated Health Indicator can then be used by Adaptive SM or Classic BswM to trigger according platform specific recovery actions, or by other dependent System Health Monitors for their own Health Indicators. Additionally, the Health Indicator can be attached to existing services as some kind of

The concept extends the Ethernet communication stack to use OA TC10 compliant Ethernet hardware (PHY) in combination with existing communication features, e.g. partial network. OA TC10 compliant PHY's provide the possibility to wake up and sleep on dataline and to forward a received wake up to neighbouring PHY's. This support a Ethernet switched network, where a wake up could be propagate across the whole network. The essential properties is to trigger a wake up on the network upon an active communication request (e.g. a PNC request), to trigger a sleep if a communication channel shutdown and to configure a PHY properly regarding the wake up forwarding

The concept of Classic Platform Flexibility aims to split today's monolithic AUTOSAR Classic Platform binary into several software clusters that can be independently devel-

The concept of "RS Safety" aims to provide safety requirements for the AUTOSAR Adaptive Platform within a requirement specification (RS) document: RS Safety. Providing safety requirements in this form allows the derivation and detailing of safety requirements from RS Main in a generic fashion: as Functional Safety Requirements (FSRs), and targeting the platform and the respective functional clusters as Technical Safety Requirements (TSRs). The TSRs can then be traced to from the requirement

Concept part 1 extends the network management protocol for partial network functionality to ensure a synchronized PNC shutdown across the partial network topology from the top-level PNC coordinator down to the subordinated PNC nodes. The es-

12 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

sential property is a synchronized PNC shutdown even if one or multiple intermediate PNC coordinators are involved. This should avoid abnormalities in the network, e.g. timeout failure of expected data reception on application level or unexpected restart of

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Classic Platform

Adaptive Platform

Classic Platform

5

13 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle Glossary Foundation

communication channels of a PNC gateway.

actually impacted specifications.

System Template Specification of Ethernet Transceiver Driver Specification of Ethernet

Specification of Ethernet

Specification of Ethernet State Manager

Specification of Ethernet

Driver

Switch Driver

Interface Specification of Communication Manager

Specification of Communication Manager Specification of Basic Software Mode Manager Requirements on Mode

Management

Management

Requirements on Ethernet Support in AUTOSAR

Guide to Mode Management

Specification of Network

Specification of Network Management Interface

Specification of UDP Network Management

<span id="page-12-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

Ethernet Wakeup On

Vehicle Network State

Manager

Dataline

AUTOSAR FO R20-11

draft

draft

4

Classic Platform

Foundation

Foundation

Foundation

Adaptive Platform

5

14 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Foundation draft

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of FlexRay Network Management Specification of Communication Manager Specification of CAN Network Management System Template

Requirements on Network

Requirements on Mode

Requirements on AUTOSAR Network Management

Specification of AUTOSAR Run-Time Interface Unified Timing and Tracing Classic Platform

> Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development

**Explanation of System Health Monitoring**

Requirements on Health

Specification of Health

**Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic Platform** Requirements on Log and

Requirements on IPsec

Requirements on Health

Requirements on Update and Configuration Management Requirements on Persistency

Requirements on Operating

Requirements on Execution

System Interface

Management

Specification of the AUTOSAR Network Management Protocol

Management

Vehicle Network State

Manager

Approach

RS Safety

SystemHealthManagement

Management

Process

Glossary

Monitoring

Monitoring

Trace

Protocol

Monitoring

AUTOSAR FO R20-11

draft

draft

draft

Adaptive Platform draft

4

Foundation

Classic Platform

Foundation

Classic Platform

5

15 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Concept Name Specification Long Name Standard Concept Lifecycle

RS Safety Requirements on

Classic Platform Flexibility

Intrusion Detection System

Manager

Communication Management

Main Requirements Requirements on Timing

**Specification of Software Cluster Connection**

List of Basic Software

Specification of Timing

Basic Software Module Description Template Specification of RTE

Specification of Operating

**Requirements on Software Cluster Connection**

Requirements on Runtime

Requirements on System

**Specification of Intrusion Detection System Protocol**

**Requirements on Security Extract Template**

**Security Extract Template**

Requirements on Diagnostic

Requirements on AUTOSAR

Specification of Socket

Glossary

Extensions

**module**

Modules

Extensions System Template Software Component

Template

Software

System

**module**

Environment

Layered Software Architecture

**Explanation of CP Software Cluster Design And Integration Guideline**

**Requirements on Intrusion Detection**

**System**

Glossary

Features

Adaptor

Extract Template

Template

AUTOSAR FO R20-11

draft

partially validated

4

Classic Platform

Adaptive Platform

**Table 2.1: Impact of Concepts**

16 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Concept Name Specification Long Name Standard Concept Lifecycle

Layered Software Architecture Specification of Key

Specification of Secure Onboard Communication General Requirements on Basic Software Modules General Specification of Basic Software Modules Specification of CAN Driver Specification of CAN

Specification of Diagnostic Communication Manager Specification of Diagnostic

Specification of Ethernet

Specification of NVRAM

Specification of TCP/IP

List of Basic Software

Requirements on Manifest

**Specification of Intrusion Detection System Manager for Adaptive**

Cryptography for Adaptive

Specification of Manifest

Diagnostic Extract Template Software Component

**Specification of Intrusion Detection System Manager**

Manager

Intrusion Detection System

Manager

Interface

Interface

Manager

Template

Modules

**Platform** Specification of Communication Management Specification of

Platform

The following concepts have been validated:

• AUTOSAR Run Time Interface (ARTI)

<span id="page-15-0"></span>**2.1.1.3 Validated Concepts**

Specification

Stack

Event Manager

AUTOSAR FO R20-11

partially validated

• DoIP Extension

<span id="page-16-0"></span>**2.1.2 Specifications**

<span id="page-16-1"></span>**2.1.2.1 New Specifications**

<span id="page-16-2"></span>**2.1.2.2 Renamed Specifications**

<span id="page-16-3"></span>**2.1.2.3 Migrated Specifications**

<span id="page-16-4"></span>**2.1.2.4 Obsolete Specifications**

<span id="page-16-5"></span>**2.1.2.5 Removed Specifications**

• Specification of Abstract Platform (UID 947, TPS)

AUTOSAR Development Process (UID 645, TR)

to the Foundation standard:

the Foundation standard:

• none

• none

• Specification of Secure Onboard Communication Protocol (UID 969, PRS)

• Specification of Health Monitoring (UID 850, SWS) has been renamed to Specification of Health Monitoring (UID 850, ASWS), i.e. document type was changed

With this release, the following specification has been moved from Adaptive Platform

With this release, the following specification has been moved from Classic Platform to

The following specifications have been set to status "obsolete" in this release:

The following specifications have been set to status "removed" in this release:

17 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

• Recommended Methods and Practices for Timing Analysis and Design within the

• Signal Service Translation

<span id="page-17-0"></span>**2.1.2.6 Reworked Specifications**

<span id="page-17-1"></span>**2.1.2.7 Moved Specification parts**

<span id="page-17-2"></span>**2.1.3 Release Documentation**

• none

• none

11.

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

**Document**

The following documents have been changed fundamentally in R20-11

There are no major changes in the Release Documentation.

The following diagram shows the location of documentation of changes.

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

18 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

The Change Documentation will be available for Adaptive Platform starting with R20-

<span id="page-17-3"></span>**2.2 History information in AUTOSAR**

**Release Overview**

**Document external history**

**Number of entries**

**Change Documentation**

The following specification parts have been moved to other documents in R20-11

<span id="page-18-0"></span>**3 Specification overview**

• Release Documentation

• Methodology and Templates

• Communication Management

• General

• Diagnostics

• Protocols

• Crypto

• Safety

• Security

**Release Documentation**

Hashes

**General**

Source

Format

Files

M1 models

• Health Monitoring

• System Services

AUTOSAR Foundation Specification

Explanation of Foundation Diagram

**Methodology and Templates**

AUTOSAR Feature Model Exchange

AUTOSAR Feature Model Exchange

AUTOSAR Miscellaneous Support

Collection of blueprints for AUTOSAR

Format Requirements

The published specifications are divided into the clusters

The assignment of the specifications to these clusters is shown below.

Overview

Foundation Release Overview AUTOSAR\_TR\_FoundationRelease

Glossary AUTOSAR\_TR\_Glossary Main Requirements AUTOSAR\_RS\_Main

ARXML Serialization Rules AUTOSAR\_TPS\_

Predefined Names in AUTOSAR AUTOSAR\_TR\_PredefinedNames Project Objectives AUTOSAR\_RS\_ProjectObjectives

Long Name File Name Life cycle changes

AUTOSAR\_EXP\_ FoundationDiagramSource

AUTOSAR\_TR\_Foundation SpecificationHashes

ARXMLSerializationRules

FeatureModelExchangeFormat

FeatureModelExchangeFormat

AUTOSAR\_MOD\_MiscSupport

AUTOSAR\_MOD\_GeneralBlueprints

5

19 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

AUTOSAR\_TPS\_

AUTOSAR\_RS\_

Initial release

Initial release

4

AUTOSAR\_TR\_InteroperabilityOfAu-

Long Name File Name Life cycle changes

GenericStructureTemplate

tosarToolsSupplement

AUTOSAR\_RS\_ SecurityExtractTemplate

AUTOSAR\_RS\_ StandardizationTemplate

SecurityExtractTemplate

StandardizationTemplate

AUTOSAR\_TR\_ XMLSchemaSupplement

AUTOSAR\_RS\_

LogAndTraceProtocol

SOMEIPServiceDiscoveryProtocol

SOMEIPServiceDiscoveryProtocol 5

20 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

AUTOSAR\_RS\_TimeSync

AUTOSAR\_RS\_

AUTOSAR\_PRS\_

AbstractPlatformSpecification

XMLSchemaProductionRules

FoundationDebugTraceProfile

AUTOSAR\_MOD\_GeneralDefinitions

AUTOSAR\_RS\_NetworkManagement

AUTOSAR\_TR\_ AutosarModelConstraints

Collection of constraints on AUTOSAR

Interoperability of Autosar Tools

Requirements on Security Extract

Requirements on Standardization

Standardized M1 Models used for the

Definition of AUTOSAR

**Diagnostics**

Management

Components

**Protocols**

Supplementary material of the AUTOSAR XML Schema

**Communication Management** Requirements on AUTOSAR Network

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

Requirements on SOME/IP Service

SOME/IP Service Discovery Protocol

Discovery Protocol

Specification

Requirements on Time Synchronization

Generic Structure Template AUTOSAR\_TPS\_

Security Extract Template AUTOSAR\_TPS\_

Specification of Abstract Platform AUTOSAR\_TPS\_

Standardization Template AUTOSAR\_TPS\_

XML Schema Production Rules AUTOSAR\_TPS\_

Requirements on E2E AUTOSAR\_RS\_E2E

Log and Trace Protocol Specification AUTOSAR\_PRS\_

Requirements on Log and Trace AUTOSAR\_RS\_LogAndTrace

E2E Protocol Specification AUTOSAR\_PRS\_E2EProtocol

Requirements on IPsec Protocol AUTOSAR\_RS\_IPsecProtocol Requirements on SOME/IP Protocol AUTOSAR\_RS\_SOMEIPProtocol

SOME/IP Protocol Specification AUTOSAR\_PRS\_SOMEIPProtocol

Requirements on Diagnostics AUTOSAR\_RS\_Diagnostics

Meta Model AUTOSAR\_MMOD\_MetaModel Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema Requirements on Methodology AUTOSAR\_RS\_Methodology

Requirements on Timing Extensions AUTOSAR\_RS\_TimingExtensions

M1 models

Supplement

Template

Template

Initial release

Initial release

Initial release

4

AUTOSAR\_PRS\_SecOcProtocol Initial release

AUTOSAR\_RS\_Safety Initial release

Long Name File Name Life cycle changes

AUTOSAR\_PRS\_ IntrusionDetectionSystem

AUTOSAR\_PRS\_

AUTOSAR\_EXP\_ SystemHealthMonitoring

Extensions

AUTOSAR\_RS\_ IntrusionDetectionSystem

AUTOSAR\_TR\_TimingAnalysis

**Table 3.1: Specification Overview**

21 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring Specification of Health Monitoring AUTOSAR\_ASWS\_HealthMonitoring

Secure Hardware Extensions AUTOSAR\_TR\_SecureHardware

NetworkManagementProtocol

AUTOSAR\_PRS\_TimeSyncProtocol

AUTOSAR\_TR\_ListOfKnownIssues SecureHardwareExtensions

Specification of Intrusion Detection

Specification of Secure Onboard Communication Protocol

Time Synchronization Protocol

Explanation of System Health

List of known Issues of Secure Hardware Extensions

Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR

Requirements on Intrusion Detection

Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development Process

Specification of the AUTOSAR Network

System Protocol

Specification

Monitoring

**Crypto**

**Safety**

**Security**

System

Classic Platform

**System Services**

Management Protocol

**Health Monitoring**

Type

TR [4.1](#page-21-1)

<span id="page-21-0"></span>**4 Remarks to known technical deficiencies**

reference will bring you to the respective document:

645 Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development Process

<span id="page-21-2"></span>**4.2 E2E Protocol Specification (UID 849, PRS)**

tents.

Document UID

**645, TR)**

AUTOSAR release.

error handling.

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document

**Table 4.1: Overview of known technical deficiencies**

<span id="page-21-1"></span>**4.1 Recommended Methods and Practices for Timing Analysis**

Note that Appendix A Timing Reference Platform was part of concept "Unified Timing and Tracing Approach". As concept "Unified Timing and Tracing Approach" was not validated for the AUTOSAR release R20-11, this content is added as draft to the current

E2E communication protection is limited to periodic or semi-periodic data communication paradigm, where the receiver (subscriber) has an expectancy on the regular reception of data and in case of communication loss/timeout or error, it performs an

Data communication is called sender/receiver in Classic Platform, and it is called event communication in Adaptive Platform. Note that the word event is a bit confusing as a periodic communication is required. This means, not all protection methods are supported for client-server (methods) as well as non-periodic data communication.

22 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

**and Design within the AUTOSAR Development Process (UID**

849 E2E Protocol Specification PRS [4.2](#page-21-2) 850 Specification of Health Monitoring ASWS [4.4](#page-22-1) 981 Specification of Intrusion Detection System Protocol PRS [4.3](#page-22-0)

AUTOSAR FO R20-11

Section Reference

<span id="page-22-0"></span>**4.3 Specification of Intrusion Detection System Protocol (UID 981,**

There is no limit defined for the context data size. The recommendation is to set the

• The logic for determination of Health Indicator values is not standardized

• Concrete mappings for abstract interfaces to Classic or Adaptive Platform inter-

23 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

<span id="page-22-1"></span>**4.4 Specification of Health Monitoring (UID 850, ASWS)**

**PRS)**

limit for a complete individual QSEv to 16 kByte.

as a part of AUTOSAR.

faces are not provided in R20-11.

• Correction of requirement assignment to CP and AP

• Extended support for deployment and reallocation of AUTOSAR Application Software to AP and CP

• minor corrections / clarifications / editorial changes

• Fix wording of some requirements to comply with

• Added requirement for supporting Adaptive Platform • Added requirement for supporting Classic Platform

• Revised the structure of the document to comply with the specifications for AUTOSAR requirements

• changed Document Status from Final to published

• Migration of document to standard FO

• Migration of document to standard FO

Translation set to valid

• E2E protection alive counter • E2E protection sequence counter

• Wake-up and sleep on dataline

• Intrusion Detection System • Onboard Security Event

• Vehicle State Manager • Health Indicator • System Health Monitor

• Foundation

4.1.2.3

requirements

Foundation (FO)

Software Custer

specifications

• editorial changes

common wording rules

• Editorial Changes

<span id="page-23-0"></span>**5 Release history**

<span id="page-23-1"></span>**5.1 Release R20-11**

Name Specification history entry

Glossary • Added new terms:

Generic Structure Template • Extend Splitable

Requirements on Methodology • Editorial changes

Standardization Template • introduce advisory markup

Project Objectives • No content changes

Requirements on Standardization Template • Migration of document to standard FO

5

24 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Requirements on Diagnostics • New requirements for CP and AP

Main Requirements • Requirement from concept Signal Service

XML Schema Production Rules • allow additional property configuration, see section

Requirements on Log and Trace • Update "Applies to" information for some

Requirements on Timing Extensions • Migration of document to standard AUTOSAR

• Modified abbreviations for MetaModel and

• Migration of document to standard "Foundation" • Added description of Timing Reference Platform

• Fixed discrepancies between SWS and PRS

between verbose and non-verbose mode • Improved definition of "first" DLT arguments

• Fixed contradicting message counter requirements

• Restricted alignment of variable length arrays to 8,

4

ATR

XmlSchema

(TRP) in appendix A.

• Editorial changes

• Editorial Changes

• Editorial changes

• New profiles 08,44,4m,7m • Extension of E2E State Machine

• Remove arbitration rules and actions • Remove HealthChannel supervision • Add SystemHealthMonitoring

RS\_PlatformHealthManagement

• New configuration parameters

• Remove spec item numbers from API chapter

• Add requirements for SystemHealthMonitoring

• Minor updates and improvements

• Clarified usage of length field

16, 32, 64, 128 or 256 Bits

R20-11 supersedes R19-11

• Reworked Use Case diagrams

Predefined Names in AUTOSAR • Added abbreviations for DEXT, SECXT, ATS and

SOME/IP Protocol Specification • Removed Draft Status from TLV Requirements

Foundation Release Overview • Release Life Cycle Status: R20-11 is in Evolution,

Log and Trace Protocol Specification • Restructured document for better differentiation

Name Specification history entry

ARXML Serialization Rules • no content changes

Requirements on SOME/IP Protocol • No content changes Requirements on SOME/IP Service Discovery Protocol • Editorial changes

Requirements on E2E • No content changes E2E Protocol Specification • E2E for methods.

SOME/IP Service Discovery Protocol Specification • Contradicting requirements improved

Specification of Health Monitoring • Change document type from SWS to ASWS

Requirements on Health Monitoring • Move AP specific requirements to

Time Synchronization Protocol Specification • Added Sequence Counter handling

5

25 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development Process

AUTOSAR Feature Model Exchange Format Requirements • Document moved to Foundation AUTOSAR Feature Model Exchange Format • Document moved to Foundation

• TLV information access handling

• Use Cases added

• Initial release

documents

• Removed all SWS constraints

standards CP, AP, FO

• Split document into 3 documents, reflecting the

NetworkManagement

• Rate Correction, Sync- TB and -TG updates • figures, abreviations and wording correction

• Changed document status from draft to valid

• Added Partial Network Learning (PNL) bit in CBV • Added PN Shutdown Request Bit (PNSR) bit in CBV

• Restructuring and further conceptual detailing • Addition of several Appendix examples

• Changed Document Status from Final to published

• Synchronized PNC shutdown added

• Moved Use Cases chapter to FO RS

4

Requirements on Time Synchronization • Moved certain contents from other SWS Documents

Specification of Abstract Platform • Migration of document to standard Foundation

Collection of constraints on AUTOSAR M1 models • Updated constraints according to changes in TPS

**Table 5.1: Release History**

26 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Name Specification history entry

Requirements on AUTOSAR Network Management • Dynamic PNC Mapping added

Specification of Secure Hardware Extensions • No content changes Specification of Secure Onboard Communication Protocol • Initial release Requirements on IPsec Protocol • No content changes

List of known Issues of Secure Hardware Extensions • No content changes Requirements on Intrusion Detection System • Initial release Requirements on Security Extract Template • Initial release Security Extract Template • Initial release Specification of Intrusion Detection System Protocol • Initial release

Explanation of System Health Monitoring • Initial release

Requirements on Debugging, Tracing and Profiling support

Specification of the AUTOSAR Network Management

Safety Requirements for AUTOSAR Adaptive Platform and

AUTOSAR Classic Platform

of AUTOSAR Components

Protocol