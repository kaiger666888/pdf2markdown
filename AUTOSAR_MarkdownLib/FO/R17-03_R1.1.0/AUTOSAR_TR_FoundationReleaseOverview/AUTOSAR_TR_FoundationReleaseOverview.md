Updated according to Release 1.1.0

Initial release

1 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

**Document Title** Foundation Release Overview

**Release Life Cycle Status** R1.1.0 is in evolution, R1.1.0 supersedes R1.0.0

**Document Change History**

**Date Release Changed by Change Description**

Management

Management

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

2017-03-31 1.1.0 AUTOSAR Release

2016-11-30 1.0.0 AUTOSAR Release

**Document Identification No** 781

**Document Status** Final

**Part of Standard Release** 1.1.0

3 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

This document provides an overview of the complement of AUTOSAR specifications of the AUTOSAR standard "Foundation" comprising the Release 1.1.0 and its latest

AUTOSAR addresses with its standards a wide range of use cases in automotive software development. These use cases have different requirements and lead to

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of

other formal or semi-formal textual formats (e.g. ARXML, UML models, XML

Each AUTOSAR Standard has its own release schedule. At the time of release, AUTOSAR ensures that the dependencies are fulfilled when a standard depends on

**Cluster / Standard Abbreviation**

Classic Platform CP

Acceptance Tests for Classic Platform TC

Adaptive Platform AP

Foundation FO

<span id="page-2-0"></span>**1 Introduction**

<span id="page-2-3"></span>**1.2.1 Introduction**

<span id="page-2-4"></span>**1.2.2 Definition**

the following kinds:

 textual explanations textual specifications

test specification

source code

Schemata)

<span id="page-2-5"></span>**1.2.3 Overview on AUTOSAR's standards**

AUTOSAR delivers the following standards:

another.

Revision 0.

<span id="page-2-1"></span>**1.1 Scope of this document**

<span id="page-2-2"></span>**1.2 AUTOSAR standards**

different technical solutions.

Packaging its deliverables into different "standards"

allows AUTOSAR to scale with market needs

eases the access to AUTOSAR solutions for users

4 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

**Figure 1: Dependencies of AUTOSAR Standards**

The purpose of the Foundation standard is to enforce interoperability between the

Foundation contains common requirements and technical specifications (e.g.

The Classic Platform is AUTOSAR's solution for embedded systems with hard real-

The Adaptive Platform is AUTOSAR's solution for high-performance computing ECUs to build safety-related systems for use cases such as highly automated and

The standard Acceptance Tests for the Classic Platform provides a compilation of test cases to support acceptance testing for a wide range of features of

Each release of Classic, Adaptive Platform or Acceptance Tests relies on a dedicated version of Foundation. The specific dependency is documented in the

<span id="page-3-0"></span>**1.2.3.1 Foundation**

AUTOSAR platforms.

<span id="page-3-1"></span>**1.2.3.2 Classic Platform**

time and safety constraints.

<span id="page-3-2"></span>**1.2.3.3 Adaptive Platform**

autonomous driving.

protocols) shared between the AUTOSAR platforms.

<span id="page-3-3"></span>**1.2.3.4 Acceptance Tests for Classic Platform**

implementations of the Classic Platform.

<span id="page-3-4"></span>**1.2.4 Dependencies between Standards**

release overview of the respective standard.

5 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

<span id="page-4-0"></span>**1.3 Content of chapters**

This document is structured as follows:

Chapter [2](#page-5-0) provides a list of documentation references.

migrated from another standard like the Classic Platform.

Chapter [5](#page-9-0) contains remarks about known technical deficiencies.

Chapter [3](#page-6-0) provides a summary of changes e.g. in case a document has been

 Chapter [4](#page-8-0) contains the overview of specifications comprising the AUTOSAR Foundation Release 1.1.0 in its latest Revision 0. This chapter is structured according to the clusters being in use in AUTOSAR Foundation Release 1.1.0.

Chapter [6](#page-10-0) contains the detailed revision history of all released specifications

 Chapter [7.1](#page-13-1) provides a set of definitions aimed to increase the understanding of the content of this document and the AUTOSAR Foundation Release 1.1.0.

6 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Related documentation**

<span id="page-5-1"></span>1) AUTOSAR Specifications in general

2) Change Documentation

3) Glossary

7 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

**Glossary (UID 055, TR):** Major rework (introduction of additional terms from

**Main Requirements (UID 054, RS):** Introduction of additional main

This chapter contains a summary of changes which were implemented. This can

 Documents have been migrated from the Classic Platform R4.3.0 or Adaptive Platform to the Foundation New Documents have been created and are first

The purpose of the Foundation standard is to enforce interoperability between the

With the current Release, this goal has been pursued once more. Foundation contains common requirements and technical specifications (e.g. protocols) shared

With this release, the following specifications were moved from AUTOSAR Classic

<span id="page-6-0"></span>**3 Summary of changes** 

Regular maintenance of document

Documents went through a major rework

No Concepts have been introduced with FO R1.1.0.

Platform to the AUTOSAR Foundation standard:

The following specifications have been reworked:

AP and review of existing definitions; formal clean-up)

requirements following needs of the Adaptive Platform

Requirements on Methodology (UID 362, RS)

No new specifications have been introduced with FO R1.1.0

have the following sources:

time released.

<span id="page-6-1"></span>**3.1 Release 1.1.0**

AUTOSAR platforms.

<span id="page-6-2"></span>**3.1.1 Concepts**

<span id="page-6-3"></span>**3.1.2 Specifications**

<span id="page-6-4"></span>**3.1.2.1 New Specifications**

<span id="page-6-5"></span>**3.1.3 Migrated Specifications**

<span id="page-6-6"></span>**3.1.3.1 Obsolete Specifications**

<span id="page-6-7"></span>**3.1.3.2 Reworked specifications**

No specifications were set to "obsolete".

between the AUTOSAR platforms.

**Requirements on Diagnostic (UID 004, SRS):** Merge with requirements from

 **Requirements on Methodology (UID 362, RS):** The Requirements from the Classic Platform also applicable to the Adaptive Platform as well as new

serialization of extensible data structures" has been introduced - which SOME/IP serializers based on AUTOSAR Foundation R 1.0.0 (AUTOSAR

**SOME/IP Protocol Specification (UID 696, PRS):** The "support for

Adaptive Platform; restructuring

requirements for Adaptive Platform added.

Classic Platform R4.3.0) cannot process.

8 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

**changes**

standard CP

9 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Specification overview**

Release Documentation,

Methodology and Templates,

General,

Diagnostics,

Protocols.

clusters is shown below.

AUTOSAR Foundation Specification Hashes

**Cluster: Diagnostics**

**Cluster: Protocols**

Specification

Protocol

Logging and Tracing Protocol

Requirements on SOME/IP

Requirements on SOME/IP Service Discovery Protocol

SOME/IP Service Discovery Protocol Specification

Protocol Specification

Remote Event Communication

⌈ = Beginning of the requirement content

⌋ = End of the requirement content

**Cluster: General**

**Cluster: Release Documentation**

**Cluster: Methodology And Templates**

Main Requirements AUTOSAR\_RS\_Main

Glossary AUTOSAR\_TR\_Glossary

Requirements on Diagnostic AUTOSAR\_SRS\_Diagnostic

Project Objectives AUTOSAR\_RS\_ProjectObjectives

SOME/IP Protocol Specification AUTOSAR\_PRS\_SOMEIPProtocol

ocol

The published specifications are divided up into the following clusters:

Foundation Release Overview AUTOSAR\_TR\_FoundationReleaseOverview

These clusters are then further structured by subcategories to provide a better orientation to the specification users. The assignment of the specifications to those

**Long Name File Name Life cycle** 

Requirements on Methodology AUTOSAR\_RS\_Methodology Migrated from

AUTOSAR\_RS\_SOMEIPProtocol

All specifications contain requirements which are identified by special braces:

In addition, all XML files and schemas are considered as requirements.

AUTOSAR\_PRS\_LogAndTraceProtocol

AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR\_PRS\_RemoteEventCommunicationProt

AUTOSAR\_TR\_FoundationSpecificationHashes

10 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Remarks to known technical deficiencies**

the table of contents.

to a specific specification:

Classic Platform.

draft and might be subject to change.

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter called "Known Limitations" which is located after

There are the following technical deficiencies to be mentioned which are not related

 **Requirements on Methodology (UID 362, RS):** Requirements which are valid for the Classic Platform only will be added with the next release.

 **SOME/IP Protocol Specification (UID 696, PRS):** The "support for serialization of extensible data structures" has been introduced but not validated for compatibility with Classic Platform yet. Therefore this feature is

 **Requirements on Diagnostics (UID 004):** Requirements will be further aligned between Classic and Adaptive Platform with next release (e.g. further harmonization of more common terms). Additionally "Default Error Tracer" (DET) will not part of next foundation release, because it is only relevant for

11 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

Revision 0 of Release 1.1.0.has been released on the 31st of March 2017. The

<span id="page-10-0"></span>**6 Revision history**

following deliverables had major changes.

Glossary Added terms:

**Name Specification history entry**

- Audit

- Diversity

- Executable - External Port - Failure Mode - Fault Reaction Time - Fault Tolerant Time Interval - Freedom from Interference

- Host ECU - Host Port - Hypervisor - Independence - Independent Failures

- Internal Port

- Machine - Manifest - Master Switch - Microcontroller - Performance - Plausibility - Predictabiliy

- Recovery - Safe State - Safety Case

- Functional Cluster

- Functional Safety Concept - Functional Safety Requirement

- Link State Accumulation

- Proven In Use Argument

- Adaptability

- Adaptive Application

- Cascaded Switch - Cascading Failure - Classic Platform

- Common Cause Failure - Dependent Failures - Diagnostic Coverage

- Ethernet Switch Port Groups

- Adaptive Platform Foundation - Adaptive Platform Services - ASIL Decomposition

- AUTOSAR Adaptive Platform

- AUTOSAR Runtime for Adaptive Applications

<span id="page-10-1"></span>**6.1 Release 1.1.0**

12 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

- Implementation Conformance Class 1 (ICC1) - Implementation Conformance Class 2 (ICC2) - Implementation Conformance Class 3 (ICC3)

**Name Specification history entry**

- Safety Measure - Safety Mechanism - Service Discovery - Service Instance - Service Interface

- Service Proxy - Service Skeleton - Slave Switch - Software package - Software Unit - Systematic Fault - Uplink Port - Virtualization Removed terms: - Accreditation Body - Accreditation

- First party

- Availability

- Fault Tolerance

- FlexRay L-PDU-Identifier - FlexRay L-SDU-Identifier

- FlexRay Slot Multiplexing - Graceful Degradation

- Link Time Configuration

- Protocol Data Unit

- Protocol Control Information

- FlexRay Bus - FlexRay Cycle

- FlexRay Matrix

- Fail-degraded

- Partitioning

- Error - Fail-safe - Fail-silent - Failure Rate - Failure

- Fault

- Acceptance Test Suite - Electronic Control Unit

- Interrupt Logic - Partial Model - Surveillance - Third party Changed terms:

- Service Oriented Communication

- Attestation Conformance Declaration - Conformance Test Agency (CTA)

- Automotive Safety Integrity Levels

- Implementation Conformance Statement

Glossary - Safety Goal

13 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

- Risk - Safety

Project Objectives - Editorial changes

Log and Trace

Remote Event Communication Protocol Specification

Requirements on

Requirements on Methodology

Requirements on SOME/IP Protocol

Requirements on SOME/IP Service Discovery Protocol

SOME/IP Protocol

SOME/IP Service Discovery Protocol

Specification

Specification

Diagnostic

Protocol Specification

- Post-build Time Configuration - Pre-Compile Time Configuration

- Added requirement for the header format (Big-endian)

- Added service oriented communication requirements

- Editorial review for AP and CP application

- Merge and alignment with AP requirements

apply to Adaptive Platform as well

- Rules relating to Options are reordered

- Migration of document to standard "Foundation" –

- New requirements for Adaptive Platform added

Arguments with Identifier and optional members

- Only those requirements from Classic Platform incorporated which

- Added requirement for Serialization of Structured Datatypes and

- Serialization of Structured Datatypes and Arguments with Identifier

- Configuration Parameters SD\_PORT and SD\_MULTICAST\_IP are

- Introduced RS Communication Management requirements

- Probability of Failure

- Service Data Unit

- Editorial changes

- Editorial changes

and optional members

added and defined

- Restructured chapter 4 - Removed reference to HIS

- Redundancy

Main Requirements - Introduced RS Methodology requirements

14 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

Item 2) is complementary to Item 1) in that for every specification a unique identifier is provided upon which Revision a) a specification was either 1st time added to/removed from a Release or b) a specification was modified as being part of one and the same Release, as long the latter is valid and therefore subject to Standard

As far as not explained in this chapter, a collection of AUTOSAR definitions is

AUTOSAR applies a two-digit numbering scheme Rx.y to identify Releases. Its primary purpose is to identify a Release as a major (upgrade, can contain nonbackward-compatible extensions) or as minor (update, backward compatible extensions) Release. Referring to previous Releases (e.g. R2.0), incrementing the first digit "x" does identify a Release as major, whereas incrementing "y" will mark a

The Revision Number was first time introduced with Release 2.1 and extends the Release Numbering scheme as explained in section [7.1.1.](#page-13-2) Combined with the

1) Precisely identify the actual content (set of specifications) of a given

2) As depicted in every specification, precisely identify a given specification (with its unique name and three-digit version ID) as being part of the

Item 1) addresses the fact that the set of specifications comprising a Release (in the meaning of a baseline) is rarely established once at a certain point in time ("Big Bang"), but rather evolves and/or varies over a certain timeframe. The maximum duration, which is limited by the timeframe, a Release is declared as "valid"

Hence with Item 1), a major prerequisite will be put in place to enable the Standard Maintenance as planned by the AUTOSAR Partnership. In general, the primary objective is to avoid the provision of an additional – previously not planned – Release in case only one or a few specifications were to be modified as part of the Standard Maintenance. Conversely, without the application of a Revision Number, if the AUTOSAR partnership wants to avoid the provision of (an) additional intermediate Release(s), one would have to defer the introduction of any changes until the next planned Release – even in case of changes urgently needed by the applicants of the

<span id="page-13-0"></span>**7 Appendix**

<span id="page-13-1"></span>**7.1 Definitions**

<span id="page-13-2"></span>**7.1.1 Release number**

Release as only minor by nature.

Release Number, the Revision Number shall:

by the AUTOSAR Partnership (see section [7.1.3\)](#page-14-0).

<span id="page-13-3"></span>**7.1.2 Revision number**

Release.

Release.

AUTOSAR Standard.

Maintenance.

provided in [1\).](#page-5-1)

15 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -

Hence with item 2), the combination of Release and Revision Number in a specification can be interpreted either as a) "specification was (1st time) added to the Release x.y Rev n" or b) as "specification was modified as part of Release x.y

Conversely, the Revision number will only change for specifications subject to addition or modification of a valid Release (baseline). After their 1st time addition to the Release (baseline), it will not change for specifications which are not modified.

In the light of the above provided background, as an additional remark, the Revision Number will only be applied for each specification's Release version, i.e. it will not be

1. Development: Between start of life cycle and the initial release (e.g. R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new contents is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g.

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e.

**Specification items:** After the specification item ID the life cycle state follows in curly

**Valid**: This indicates that the related entity is a valid part of the document. This

 **Draft:** This indicates that the related entity is introduced newly but still experimental. This information is published but is subject to be changed

**Obsolete:** This indicates that the related entity is obsolete and will be

Each major release goes through four consecutive steps within its lifecycle:

updates of the list of known issues until end of life cycle.

<span id="page-14-1"></span>**7.1.4 Specification item and requirement life cycle states**

without backward compatibility management.

If there is no life cycle state information stated then the state is Valid.

The following diagram shows where which changes are documented.

**Requirements:** The requirement attribute "type" holds the life cycle state of the requirement. The values and meanings are the same as of the specification Items.

Rev m", with m > n.

applied to working versions.

R3.2.2) is provided

is the default.

brackets. The allowed values are possible:

removed with the next release.

<span id="page-14-2"></span>**7.1.5 History information in AUTOSAR**

<span id="page-14-0"></span>**7.1.3 Release life cycle of a major release**

and/or revisions (e.g. R4.0.2, R4.1.1)

16 of 16 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview - AUTOSAR confidential -