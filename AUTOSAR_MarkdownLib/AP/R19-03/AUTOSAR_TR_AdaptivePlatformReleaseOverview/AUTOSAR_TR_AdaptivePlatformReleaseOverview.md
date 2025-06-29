Updated according to R19-03

Initial release

1 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Document Identification No** 782

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03 AUTOSAR Release

2018-10-31 18-10 AUTOSAR Release

Overview

**Release Life Cycle Status** R19-03 is in Development, R19-03 supersedes

**Document Change History**

R18-10

**Date Release Changed by Change Description**

Management

Management

8 Appendix [...........................................................................................................](#page-36-0) 37

8.1 Definitions [..................................................................................................](#page-36-1) 37 8.1.1 [Release number..................................................................................](#page-36-2) 37 8.1.2 [Specification item and requirement life cycle states............................](#page-36-3) 37

3 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

4 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

This document provides an overview on the AUTOSAR standard Adaptive Platform

This release of the Adaptive Platform depends on the standard Foundation in

These dependencies are refined in the trace information of the requirements in the

Chapter [2](#page-4-0) provides an introduction to the Adaptive Platform and its

Chapter [6](#page-17-0) contains remarks about known technical deficiencies.

the content of this document and the Release 19-03.

 Chapter [4](#page-8-0) contains the overview of specifications comprising the Release 19-03. This chapter is structured according to the clusters of AUTOSAR

Chapter [5](#page-14-0) provides a summary of changes since the previous release of the

 Chapter [7](#page-29-0) contains the detailed release history of all released specifications. Chapter [8](#page-36-0) provides a set of definitions aimed to increase the understanding of

Chapter [3](#page-7-0) provides a list of documentation references.

contains the project objectives and the common requirements from which the

defines protocols implemented by Adaptive Platform and

features of the Adaptive Platform are derived.

<span id="page-3-0"></span>**1 Introduction**

Release 19-03.

Release 1.5.1, which

respective specifications.

<span id="page-3-3"></span>**1.3 Content of chapters**

Release 19-03.

Adaptive Platform.

This document is structured as follows:

standardization approach.

<span id="page-3-1"></span>**1.1 Scope of this document**

<span id="page-3-2"></span>**1.2 Dependencies to other standards**

5 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Figure 1: Lifecycle model of AUTOSAR standards and its application to Classic Platform**

<span id="page-4-0"></span>**2 Introduction to the Adaptive Platform**

speed on-board and off-board communication.

approach of the Classic Platform:

Release strategy

<span id="page-4-1"></span>**2.1 Release strategy**

and not on additional features.

**Major Release**

Non-backward compatible extensions Backward compatible extensions Bug fixes

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high

The Adaptive Platform differs in a number of aspects from the standardization

Parallel validation of specification via software implementation

The Adaptive Platform will be in lifecycle state "Development" according to

AUTOSAR's lifecycle model for its standards (see figures 1 and 2) until it will reach a certain maturity level. Until November 2019, AUTOSAR will release a new version of the Adaptive Platform in a 6-month cycle. The lifecycle state "Development" implies that users of the Adaptive Platform have no guarantee on backward compatibility.

Thus the focus of the release is on stabilization of the existing features from R18-10

**Revisions**

Maturity level

Bug fixes LoKI\*

**Issue Notice**

*\*Loki = List of known issues*

t

According to the release scheme of AUTOSAR the release R19-03 is a Revision.

Development Evolution Maintenance Issue Notice

Specification of functional clusters instead of modules

Consequently, all requirements have the lifecycle status *draft*.

The release R19-03 is considered to be a stabilization release.

**Minor Releases**

Backward compatible extensions Bug fixes

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2**

6 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Figure 2: Application of AUTOSAR lifecycle to Adaptive Platform (Release numbers only exemplary)** 

**Rel. 2018-10**

Maturity level

…

Development Evolution …

Apart from the regular specifications that have been elaborated in intensive expert

1. Minimal or less quality measures are being applied during development 2. No indication of quality / stability due to a lack of discussions between the

implementation: the Adaptive Platform Demonstrator. This Demonstrator is available

further development based on the Demonstrator will become the responsibility of the

For the current releases, the Demonstrator software implementation has undergone only informal reviews with no strict quality assurance. AUTOSAR is increasing the quality assurance significantly to ensure the maintainability and extensibility of the

The Demonstrator comes with traceability up to the specifications and explanatory

implementation against the AUTOSAR requirements. These tests are also part of the

documents or the so-called Functional Cluster Design specifications. Additionally AUTOSAR develops System Tests to test the demonstrator

<span id="page-5-0"></span>**2.2 Parallel validation of specification via implementation**

The Adaptive Platform is partially validated through an AUTOSAR-internal

to all the partners and can provide further details to understand the underlying concepts of the Adaptive Platform. The Demonstrator provides an implementation example based on the specification rather than a reference implementation. All

respective partner. For legal constraints see the dedicated paragraphs in the

discussion, according to current planning, the releases may comprise draft specifications to indicate the intended scope and direction of discussion to the

The following must be considered for the draft specifications:

**Rel. 2018-03**

AUTOSAR development community.

**Rel. 2017-10**

**Recommended for pilot projects only due to branch from development phase**

**Rel. 2017-03**

AUTOSAR partners

Development Agreement.

release.

Demonstrator software implementation.

AUTOSAR AP Release 19-03

t

*development*

<< yocto recipe >>

*variant*

<< yocto recipe >>

Tests Generators

7 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Adaptive Platform Demonstrator SDE

**Figure 3: Overview of the AUTOSAR Adaptive Platform Demonstrator**

Based on the development history of the Classic Platform, AUTOSAR has decided to specify functional clusters instead of a specific software architecture to provide the implementers with options to find efficient solutions for the standardized features.

Adaptive Platform Demonstrator Base

…

*production*

AR components

Diagnostics

 Communication Management

…

*variant*

<span id="page-6-0"></span>**2.3 Specification depth**

Adaptive Platform Demonstrator AUTOSAR code

System tests

Integration tests

8 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

[1] AUTOSAR Specifications in general

[2] Glossary

**changes**

Initial release

**Draft** 

**Specification**

9 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Specification overview**

Release Documentation

 Adaptive Foundation Adaptive Services

Methodology and Manifests

⌈ = Beginning of the requirement content

⌋ = End of the requirement content

The published specifications are divided into the following clusters:

All specifications contain requirements which are identified by special braces:

AUTOSAR\_TR\_Adaptive PlatformReleaseOverview

AUTOSAR\_TR\_Adaptive PlatformSpecificationHashes

AUTOSAR\_EXP\_IPsecImpl

AUTOSAR\_RS\_TimeSynch

AUTOSAR\_RS\_Communic

AUTOSAR\_RS\_Cryptograp

AUTOSAR\_RS\_Execution

AUTOSAR\_RS\_IdentityAnd

AUTOSAR\_RS\_OperatingS

AUTOSAR\_RS\_Persistenc

AUTOSAR\_RS\_PlatformHe

AccessManagement

ementationGuidelines

ationManagement

Management

ystemInterface

althManagement

In addition, all XML files and schemas are considered as requirements.

**Long Name File Name Life cycle** 

The assignment of specifications to clusters is shown below.

Explanation of ara::com API AUTOSAR\_EXP\_ARACom

API

hy

y

ronization

<span id="page-8-1"></span>**4.1 Release 18-10**

General

**Release Documentation** Adaptive Platform Release

Specification Hashes

**Adaptive Foundation**

Explanation of IPsec

Requirement on Time Synchronization for Adaptive Platform

Requirements on Communication Management

Requirements on Cryptography

Management

System Interface

Requirements on

Persistency

Implementation Guidelines

Requirements on Execution

Requirements on Operating

Requirements on Platform Health Management for

Requirements on Identity and Access Management

AUTOSAR Adaptive Platform

Overview

**changes**

Initial release

Initial release

Initial release

**Long Name File Name Life cycle** 

nagement

aphy

race

Specification of Persistency AUTOSAR\_SWS\_Persisten cy

AUTOSAR\_RS\_SecurityMa

AUTOSAR\_SWS\_Commun

AUTOSAR\_SWS\_Cryptogr

AUTOSAR\_SWS\_Executio

AUTOSAR\_SWS\_IdentityA ndAccessManagement

AUTOSAR\_SWS\_LogAndT

AUTOSAR\_SWS\_Operatin

AUTOSAR\_SWS\_Platform

AUTOSAR\_SWS\_REST

AUTOSAR\_SWS\_TimeSyn

AUTOSAR\_EXP\_SensorInt

AUTOSAR\_RS\_StateMana

AUTOSAR\_RS\_UpdateAnd

AUTOSAR\_SWS\_Network

AUTOSAR\_SWS\_StateMa

AUTOSAR\_SWS\_UpdateA ndConfigManagement

ConfigManagement

Management

nagement

icationManagement

nManagement

gSystemInterface

HealthManagement

chronization

erfaces

gement

Specification of Diagnostics AUTOSAR\_SWS\_Diagnosti cs

Meta Model AUTOSAR\_MMOD\_MetaM

Adaptive Platform

Specification of Communication Management

Specification of

Platform

Platform

Trace

Management

Requirements on Security Management for Adaptive

Cryptography for Adaptive

Specification of Execution

Specification of Identity and

Access Management

System Interface

Adaptive Platform

**Adaptive Services** Explanation of Sensor

and Configuration Management

Interfaces

Management

Management

Management

communication

Specification of Log and

Specification of Operating

Specification of Platform Health Management for

Specification of RESTful

Specification of Time Synchronization for Adaptive Platform

Requirements of State

Requirements on Update

Specification for Network

Specification of State

Specification of Update and Configuration Management

**Methodology and Manifests**

10 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 19-03

**Draft** 

**Specification**

X

**changes**

Initial release

Initial release

**Long Name File Name Life cycle** 

ethodology

ecification

pecification

PlatformTypes

maSupplement

AUTOSAR\_MMOD\_XMLSc

AUTOSAR\_TR\_AdaptiveM

AUTOSAR\_RS\_ManifestSp

AUTOSAR\_SWS\_Adaptive

AUTOSAR\_TR\_XMLSche

AUTOSAR\_MOD\_Adaptive PlatformGeneralBlueprints

AUTOSAR\_EXP\_ParallelPr

AUTOSAR\_EXP\_PlatformD

AUTOSAR\_EXP\_SafetyOv

AUTOSAR\_TR\_Functional

AUTOSAR\_RS\_General

AUTOSAR\_SWS\_General

AUTOSAR\_RS\_CPP14Gui

AUTOSAR\_EXP\_Adaptive PlatformInterfacesGuideline

AUTOSAR\_SWS\_CoreTyp

AUTOSAR\_TR\_AdaptivePl

atformSystemTests

ClusterShortnames

ocessingGuidelines

esign

erview

delines

s

es

odel

hema

Specification of Manifest AUTOSAR\_TPS\_ManifestS

Meta Model-generated XML

Methodology for Adaptive

Requirements on Manifest

Specification of Platform Types for Adaptive Platform

Supplementary material of

Collection of blueprints for

Design guidelines for using

technologies on Adaptive

Explanation of Adaptive

Explanation of Safety

General Requirements specific to Adaptive

General Specification of

Guidelines for the use of the C++14 language in critical and safety-related

Specification of Core Types

System Tests of Adaptive

Functional Cluster

Adaptive Platform

Guidelines for using Adaptive Platform

for Adaptive Platform

the AUTOSAR XML

AUTOSAR Adaptive Platform models

parallel processing

Platform Design

Schema

Platform

Schema

**General**

Platform

Overview

Platform

systems

interfaces

Platform

Shortnames

Specification

11 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 19-03

**Draft** 

**Specification**

**cycle changes** **Draft** 

**Specification**

<span id="page-11-0"></span>**4.2 Release 19-03**

General

**Release Documentation** Adaptive Platform Release

Specification Hashes

**Adaptive Foundation**

Explanation of IPsec Implementation Guidelines

Requirement on Time

Requirements on

Requirements on Cryptography

Access Management

System Interface

Adaptive Platform

Specification of

for Adaptive Platform

Platform

Management

Synchronization for Adaptive

Communication Management

Requirements on Execution

Requirements on Identity and

Requirements on Operating

Requirements on Platform Health Management for

Requirements on Security Management for Adaptive

Communication Management

Specification of Cryptography

AUTOSAR Adaptive Platform

Overview

Platform

 Release Documentation Adaptive Foundation Adaptive Services

 Methodology and Templates Methodology and Manifests

The published specifications are divided into the following clusters:

The assignment of specifications to clusters is shown below.

Explanation of ara::com API AUTOSAR\_EXP\_ARAComAPI

**Long Name File Name Life** 

ReleaseOverview

SpecificationHashes

AUTOSAR\_EXP\_IPsec ImplementationGuidelines

AUTOSAR\_RS\_Time Synchronization

Management

Management

Management

Management

Interface

Requirements on Persistency AUTOSAR\_RS\_Persistency

nt

AUTOSAR\_TR\_AdaptivePlatform

AUTOSAR\_TR\_AdaptivePlatform

AUTOSAR\_RS\_Communication

AUTOSAR\_RS\_Cryptography

AUTOSAR\_RS\_Execution

AUTOSAR\_RS\_IdentityAnd

AUTOSAR\_RS\_OperatingSystem

AUTOSAR\_RS\_PlatformHealth

AUTOSAR\_RS\_SecurityManageme

AUTOSAR\_SWS\_Communication

AUTOSAR\_SWS\_Cryptography X

AccessManagement

12 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**cycle changes**

**Long Name File Name Life** 

Management

Interface

Health

Management

Synchronization

Management

Management

Management

Supplement

GeneralBlueprints

Specification of Diagnostics AUTOSAR\_SWS\_Diagnostics

Meta Model AUTOSAR\_MMOD\_MetaModel

Schema AUTOSAR\_MMOD\_XMLSchema

gy

on Specification of Manifest AUTOSAR\_TPS\_ManifestSpecificat ion

Types

Specification of Log and Trace AUTOSAR\_SWS\_LogAndTrace

Specification of Persistency AUTOSAR\_SWS\_Persistency

AccessManagement

AUTOSAR\_SWS\_Execution

AUTOSAR\_SWS\_IdentityAnd

AUTOSAR\_SWS\_Platform

AUTOSAR\_SWS\_REST

AUTOSAR\_SWS\_Time

AUTOSAR\_SWS\_OperatingSystem

AUTOSAR\_EXP\_SensorInterfaces

AUTOSAR\_RS\_StateManagement

AUTOSAR\_RS\_UpdateAndConfig

AUTOSAR\_SWS\_Network

AUTOSAR\_SWS\_State

ConfigManagement

AUTOSAR\_SWS\_UpdateAnd

AUTOSAR\_TR\_XMLSchema

AUTOSAR\_MOD\_AdaptivePlatform

AUTOSAR\_TR\_AdaptiveMethodolo

AUTOSAR\_RS\_ManifestSpecificati

AUTOSAR\_SWS\_AdaptivePlatform

Specification of Execution

Specification of Identity and

Specification of Operating

Specification of Platform Health Management for

Specification of RESTful

Synchronization for Adaptive

Requirements on Update and Configuration Management

Specification for Network

Specification of Update and Configuration Management

**Methodology and Templates**

Meta Model-generated XML

Supplementary material of the AUTOSAR XML Schema

**Methodology and Manifests** Collection of blueprints for AUTOSAR Adaptive Platform

Methodology for Adaptive

Requirements on Manifest

Specification of Platform Types for Adaptive Platform

Specification of State

Specification of Time

**Adaptive Services** Explanation of Sensor

Requirements of State

Access Management

System Interface

Adaptive Platform

communication

Platform

Interfaces

Management

Management

Management

models

Platform

Specification

Management

13 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 19-03

**Draft** 

**Specification**

**cycle changes**

**Long Name File Name Life** 

gGuidelines

Shortnames

AUTOSAR\_EXP\_ParallelProcessin

AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_EXP\_SafetyOverview

AUTOSAR\_TR\_FunctionalCluster

AUTOSAR\_EXP\_AdaptivePlatform

AUTOSAR\_TR\_AdaptivePlatform

AUTOSAR\_SWS\_CoreTypes

AUTOSAR\_RS\_CPP14Guidelines obsolete

AUTOSAR\_RS\_General

AUTOSAR\_SWS\_General

InterfacesGuidelines

All specifications contain requirements which are identified by special braces:

SystemTests

In addition, all XML files and schemas are considered as requirements.

**General**

Platform

Overview

Shortnames

Design guidelines for using

technologies on Adaptive

Explanation of Adaptive

Explanation of Safety

General Requirements specific to Adaptive Platform

General Specification of

safety-related systems

Platform interfaces

Platform

for Adaptive Platform

Guidelines for the use of the C++14 language in critical and

Guidelines for using Adaptive

Specification of Core Types

System Tests of Adaptive

⌈ = Beginning of the requirement content

⌋ = End of the requirement content

Functional Cluster

Adaptive Platform

parallel processing

Platform Design

14 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 19-03

**Draft** 

**Specification**

15 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

The concept adds support for improved forward and backward compatibility during evolution of interfaces on SOME/IP protocol-level. Moreover, the concept integrates support for optional struct members on protocol-level and application-level (RTE and

This chapter contains a summary of changes which were implemented since the

New Documents have been created and are released for the first time.

In AUTOSAR R18-10 the Adaptive Platform has been elaborated further to

Additionally the System Tests have been reworked to test the Adaptive Platform Demonstrator against the Requirements Specifications of the AUTOSAR Adaptive

Further improvements have been applied to all the specifications that are part of

The concept "Formal Model Query and Blueprint Derivation Mechanisms" is released

The concept completes the extension of AUTOSAR Classic (CP) and Adaptive platforms (AP) with the AUTOSAR Model Query Language (ARMQL). This new language enables a highly efficient collaboration of AUTOSAR user due to resolving variation points in CP and AP by the same mechanism. It is published in textual form, not bound to a specific tool and significant better understandable as the existing

The following concepts in 5.1.1.1 – 5.1.1.2 have been introduced.

<span id="page-14-3"></span>**5.1.1.1 Formal Model Query and Blueprint Derivation Mechanisms**

<span id="page-14-4"></span>**5.1.1.2 Extended Serialization for Data Structures in SOME/IP with tag/length/value encoding (TLV)**

The concept TLV is released as draft and will be validated in 2019.

<span id="page-14-0"></span>**5 Summary of changes** 

harmonize with the Classic Platform.

as draft and will be validated in 2019.

Regular maintenance of document.

Documents went through a major rework.

previous release.

<span id="page-14-1"></span>**5.1 Release 18-10**

Platform.

R18-10.

<span id="page-14-2"></span>**5.1.1 Concepts**

Formula Language.

ara::com).

16 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-15-0"></span>**5.1.2 Specifications**

<span id="page-15-1"></span>**5.1.2.1 New Specifications**

MOD)

the Foundation standard:

<span id="page-15-2"></span>**5.1.2.2 Migrated Specifications**

<span id="page-15-3"></span>**5.1.2.3 Obsolete Specifications**

<span id="page-15-4"></span>**5.1.2.4 Cancelled Specifications**

<span id="page-15-5"></span>**5.1.3 Release Documentation**

No specifications were canceled.

No specifications were set to "obsolete".

The following specification is canceled in this release:

The following documents and templates were added to the R18-10:

 Specification of State Management (UID 908, SWS) Requirements of State Management (UID 909, RS) Explanation of Sensor Interfaces (UID 913, EXP)

The following specification is set to status "obsolete" in this release:

There were no major changes regarding the Release Documentation.

 Guidelines for using Adaptive Platform interfaces (UID 929, EXP) Explanation of IPsec Implementation Guidelines (UID 930, EXP)

With this release, the following specifications were moved from Adaptive Platform to

 Requirements on Adaptive Network Management (UID 898, RS), merged with the new document Requirements on Network Management (UID 927, RS)

Collection of blueprints for AUTOSAR Adaptive Platform models (UID 931,

<span id="page-16-0"></span>**5.2 Release 19-03**

Platform.

R19-03.

Crypto Driver".

<span id="page-16-1"></span>**5.2.1 Concepts**

<span id="page-16-2"></span>**5.2.2 Specifications**

<span id="page-16-3"></span>**5.2.2.1 New Specifications**

<span id="page-16-4"></span>**5.2.2.2 Migrated Specifications**

<span id="page-16-5"></span>**5.2.2.3 Obsolete Specifications**

<span id="page-16-6"></span>**5.2.2.4 Cancelled Specifications**

No specifications were canceled.

<span id="page-16-7"></span>**5.2.3 Release Documentation**

17 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Additionally the System Tests have been reworked to test the Adaptive Platform Demonstrator against the Requirements Specifications of the AUTOSAR Adaptive

"SWS\_CRYPT\_XXXXX" due to an overlap with the Classic Platform "Specification of

Further improvements have been applied to all the specifications that are part of

For the "Specification of Cryptography for Adaptive Platform" the prefix for

specification items has changed from "SWS\_CRYPTO\_XXXXX" to

No Concepts have been introduced with AP R19-03.

No new specifications have been introduced with AP R19-03.

The following specification is set to status "obsolete" in this release:

document will no longer be maintained by AUTOSAR.

There were no major changes regarding the Release Documentation.

 Guidelines for the use of the C++14 language in critical and safety-related systems (UID 839, RS). The work has been handed over to MISRA and the

No specifications have been migrated with AP R19-03.

18 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-17-0"></span>**6 Remarks to known technical deficiencies**

respective specification in a chapter called "Known Limitations".

Section 2.4.5

Packages)

<span id="page-17-2"></span>**6.1.1 Known technical deficiencies per document**

**Name Known Limitations**

specification: None

**Document Long** 

Methodology for Adaptive Platform

Specification of Communication Management

<span id="page-17-1"></span>**6.1 Release 18-10**

The technical deficiencies per specification are – if applicable – mentioned inside the

There are the following technical deficiencies which are not related to a particular

The following sections are still under discussion:

Section 2.4.6 (Create Software Packages)

Section 2.4.7 (Management and provision of Software

 Local Buffer Overruns: Currently it is not specified what happens if local buffers are full because the application

tolerant time interval. This means, it requires:

non-detected failure modes.

the existence of optional method arguments

standard and shall not be changed.

The values of some E2E parameters are defined by the

Optional method arguments: The Specification does not support

Some limitations apply for optional arguments introduced with

accesses data slower than they are received over the network. The Signal to Service mapping in this specification does not

 The E2E communication protection works only for events which are polled and which are transmitted at least once per fault

o Periodic invocation of the method Update in a polling

o Periodic or mixed-periodic invocation of the method

o In case Update or Send are not invoked periodically, then some communication failure modes are not detected (loss, delay and possibly also repetition). In this case, if E2E is used, then additional measures need to be taken at application level to address those

(Set up an initial Machine),

contain behavior specification.

mode

Send

the TLV serialization

 The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs",

 The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as "implementation-

 Chapter 7 ("Functional Specification") describes some behavior informally that should rather be given as specification items.

The entire Crypto API is provisional and likely to be fully revised

Support for Fault Tolerance (reacting to, and coping with errors

but lacks a precise scope definition of this term.

The content was not updated for the current release.

Support for Resource Limitation is not complete

Support for establishment of a Trusted Platform

The topic of providing identity information of Adaptive

Requirements and specification details regarding Application

 The content of section 11, on the other hand, applies for the configuration of a not-yet standardized API on top of the

Does not allow node detection - Repeat Message State

Does not support coordinated shutdown using information from

o User data cannot be accessed from applications in a

standardized way – the service interface was moved as NM now interacts with SM instead of applications. User

Cannot be configured as master network coordinator

Does not support passive mode or passive startup

Mapping of logical networks to BitVector positions (in the

data has to be clarified for next release.

ID / Application Instance ID and providing application identity in general may be affected by this discussion and may change

It is probable that shared\_ptr will change in an upcoming

**Document Long** 

Specification of Core Types for Adaptive

Platform

Specification of Cryptography for Adaptive Platform

Specification of Diagnostics

Specification of

and Access Management

Execution Management

Specification of Identity

Specification of Network

Management

**Name Known Limitations**

defined".

release.

in the upcoming releases.

in EM itself) is not complete

Applications to PEPs is still

Specification of Manifest The AUTOSAR SWS REST defines a low-level API for RESTbased communication.

under discussion.

accordingly.

ara::rest API.

CBV

New:

([RS\_EM\_00014]) is not specified

There is no API specification available yet

Only supports UdpNM at the moment

requests but handles incoming requests

message) not available in the manifest

19 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

There is currently no (sufficient) API providing periodic time-

Authorized access to APIs is not supported [RS\_OSI\_00205,

specification. In addition, the concept of a roll-back after an

The configuration of encryption for Persistency is not defined in

 Daisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health channel information to an entity external to PHM or another PHM instance) is currently not supported in this

Supervision Modes is not fully supported in this document

 An API to inform Supervised Entities about the Supervision states is available only in polling mode. No API using

Interface with the Diagnostic Manager is not specified in this

The error handling for RESTful communication is currently

Section 7.3 on Component States are partially discussed and

The RequestRestart and Communication Control for Diagnostic

 For the TS, it is necessary that at least there is one TBR in the system, otherwise no functionality can be provided to the

 API design is not fully compliant to Adaptive Platform Design Rules which request the usage of UpperCamelCase.

reasons is a proposal only and subject to change.

The Time Synchronization module is bound to Adaptive

The interfaces are only specified to the point to make semantics

limited due to the fact that errors are not reported in the context

Platform Health Management configuration related to

notification mode is available in this release.

 The interpretation of deployment related information in the AUTOSAR model is not yet covered in detail in this

based processing to fulfill [RS\_OSI\_00102].

RS\_OSI\_00208].

document release.

of a request transmission

not finished yet.

Platform Systems.

Adaptive Applications

release.

release.

clear

update is not yet supported.

Specification of Manifest.

**Document Long** 

Specification of Operating System

Specification of Persistency

Specification of Platform Health Management for

Specification of RESTful

Specification of State

Specification of Time Synchronization for Adaptive Platform

communication

Management

Adaptive Platform

Interface

**Name Known Limitations**

20 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Test cases may not cover whole RS as specified against test

 Test setup figure may not exactly reflect the test configuration Test cases may not be fully covered by corresponding system

 System test cases are just examples, since there could be many ways to define and implement use case scenarios DIAG does not have any RS traceability, as it is intended to

LT does not have any RS traceability. Traceability will be added

The Time Synchronization (TS) module is bound to Adaptive

 For the TS, it is necessary that there is at least one Time Base Resource (TBR) in the system, otherwise no functionality can be provided to the Adaptive Applications (i.e. the Adaptive

 API design is not fully compliant to Adaptive Platform Design Rules which requests the usage of UpperCamelCase. The current concept on TimeSync is not in line with the port

Applications would not get any handle for TBR).

The topic on InstanceSpecifier is not yet finalized.

A detailed API will be added in a future release.

 For other Functional Clusters, implementation on Policy Enforcement Points are envisaged for the next release

Further changes to be expected in R19-11.

**Document Long** 

<span id="page-20-0"></span>**6.2 Release 19-03**

**Document Long** 

Specification of Time Synchronization for Adaptive Platform

Specification of Identity

and Access Management

System Tests of Adaptive Platform

**Name Known Limitations**

<span id="page-20-1"></span>**6.2.1 Known technical deficiencies per document**

**Name Known Limitations**

cases

test implementations

reuse WP-T results

in next release

Platform Systems

prototype approach.

Currently limited to ara::com

(R19-11).

21 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Chapter 7 Functional specification is not reworked for the

C++ Diagnostic API Interfaces

the DM.

experimentally introduced diagnostic interfaces of chapter 8.5

OBD ISO 15031 and WWH OBD ISO 27145 is not supported by

Software Cluster/Diagnostic Server instances are supported by

The following UDS services are not implemented by the DM:

Sub-functions of UDS services are implemented according to

 The UDS mirror event memory is not supported by the DM. As a result of this, the DM does not support the UDS service.

(reportMirrorMemoryDTCByStatusMask)

(reportMirrorMemoryDTCExtDataRecordBy-

The OBD/WWH OBD is not supported by the DM. As a result of

(reportDTCStoredDataByRecordNumber)

(reportEmissionsOBDDTCByStatusMask)

(reportWWHOBDDTCWithPermanentStatus) Event Memory: Variant handling at runtime for events/DTCs is

 Event Memory: Details for combined events are not specified. Event Memory: Event displacement is not supported. The DM

Event Memory: Interface to read the number of event memory

(reportWWHOBDDTCByMaskRecord)

(reportNumberOfMirrorMemoryDTCByStatus-Mask)

(reportNumberOfEmissionsOBDDTCByStatus-Mask)

DM interfaces but are not specified in detail. DoIP edge node is not supported by the DM.

> o 0x23 ReadMemoryByAddress o 0x24 ReadScalingDataByIdentifier o 0x2A ReadDataByPeriodicIdentifier o 0x2C DynamicallyDefineDataIdentifier o 0x2F InputOutputControlByIdentifier

o 0x38 RequestFileTransfer o 0x3D WriteMemoryByAddress o 0x83 AccessTimingParameter o 0x84 SecuredDataTransmission

ISO 14229-1 unless explicitly stated.

o 0x19 with subfunction 0x0F

o 0x19 with subfunction 0x10

o 0x19 with subfunction 0x11

o 0x19 with subfunction 0x05

o 0x19 with subfunction 0x12

o 0x19 with subfunction 0x13

o 0x19 with subfunction 0x42

o 0x19 with subfunction 0x55

this, the DM does not support the UDS service.

o 0x87 LinkControl

DTCNumber)

**Document Long** 

Specification of Diagnostics

**Name Known Limitations**

22 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

entries is not supported.

stores for each DTC related data.

not supported.

Event Memory: Internal configuration parameters and DM

The current version of this document is missing some functionality that

 Secure Counter: There is currently no API available to access secure counter primitives that an implementation may provide.

The following functional domains and descriptions are still missing in the

 Asynchronous interfaces: Currently there is only a synchronous API specification and asynchronous behavior (if required) should be implemented on the consumer application level. It can be done via utilization of dedicated execution threads for

X.509 certificates support: Crypto API doesn't provide complete

on the client (ECU) side yet. Current version of Crypto API specifies only minimal subset of interfaces responsible for basic X.509 functionality and related on utilization of cryptographic

and parsing of only basic attributes of X.509 certificates and certification requests. An extension of the API specification by additional interfaces dedicated for complete support of X.509 extensions is planned for the next release of this specification. Note: Generally current specification of the X.509 Provider API

management concept suitable for real-time applications. Up to

extended for X.509 Provider too. Application of any memory management mechanisms specific for support of asynchronous calls (like std::future) is in scope a developer responsibility.

is preliminary and subject for extensions and changes. Memory management: In the current version of the specification Crypto Provider supports the safety-aligned memory

specification of the X.509 certificates management

algorithms. Current API supports extraction

the next release this concept will be

 Persistent Storage of failed attempts to change security level : After each increment of the attempt counter, it shall be persisted to survive accidental or intended resets. Here the option to select the persistent storage is mandatory in Adaptive

values as extended data are not supported.

is available in the AUTOSAR Classic Platform:

current version of Crypto API specification:

long-time operations.

**Document Long** 

Specification of Cryptography for Adaptive Platform

**Name Known Limitations**

Autosar.

23 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

 Formats of cryptographic objects: Current version of Crypto API has minimal support of well-known cryptographic formats encoding/decoding: support of only DER and PEM encoding for X.509 certificates and certificate signing requests is required from any implementation of Crypto API. For other cryptographic objects an implementation can support only "raw" formats. Following extension of the Crypto API by unified interfaces for encoding/decoding of complex objects to standard formats is

planned for the next release of this specification.

Logical Key Slot identification.

completely "flattened" API design).

[RS\_EM\_00014] – Trusted Platform.

but not otherwise considered in this release: [RS\_EM\_00050] – System-wide coordination [RS\_EM\_00051] – External trigger conditions [RS\_EM\_00111] – Identification of Processes

but not otherwise considered in this release:

Autosar AP release.

document.

document.

[RS\_OSI\_00204] [RS\_OSI\_00208]

 Key slots modeling: Now Crypto API defines some structures that should be produced as a result of the key slots modeling process. But the whole concept of the key slots modeling is not finished yet. Therefore Key Storage API can be updated slightly for next release in order to extend support of the

Functional specification: Detailed functional specification

ara::core::InstanceSpecifier type as one of mechanisms for the

(chapter 7) is not available yet and will be elaborated for next

 Depth of inheritance: The performance of the inheritance tree design applied for the Crypto Provider interfaces is still subject to further investigation. Therefore a redesign of APIs defined in namespace ara::crypto::cryp may be executed for next Autosar release, in order to achieve a very limited inheritance depth (or

The following requirements are described within this document

 The functionality described above is subject to modification and will be considered for inclusion in a future release of this

The following requirements are described within this document

 The functionality described above is subject to modification and will be considered for inclusion in a future release of this

**Document Long** 

Requirements on

Requirements on Operating System

Interface

Execution Management

**Name Known Limitations**

24 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

The current version of this document is missing some

demonstrator code:

Specification.

o offset

the Tag-Length-Value

o dataIdMode o counterOffset o crcOffset

o dataIdNibbleOffset

network.

contain behavior specification.

functionality which is not standardized and specified within the SWS Communication Management document but described in

o Local Buffer Overruns: Currently it is not specified what happens if local buffers are full because the application accesses data slower than they are received over the

o Periodic invocation of the method GetNewSamples (see

o Periodic or mixed-periodic invocation of the method Send (see [SWS\_CM\_00162] and [SWS\_CM\_90437])

 In case GetNewSamples or Send are not invoked periodically, then some communication failure modes are not detected (loss, delay and possibly also repetition). In this case, if E2E is used, then additional measures need to be taken at application level

 The values of the following E2E parameters are defined by the standard and shall not be changed. See E2E Protocol

 EndToEndTransformationComSpecProps are not supported. The following limitations regarding optionality introduced with

> o Optional method arguments: The Specification does not support the existence of optional method arguments.

 serialization principle described in SOME/IP Protocol Specification and Specification of Manifest apply:

Explanation of ara::com API [1] and implemented in the

The Signal to Service mapping in this specification does not

[SWS\_CM\_00701]) in a polling mode

tolerant time interval. This means, it requires:

to address those non-detected failure modes.

 The E2E communication protection works only for events which are polled and which are transmitted at least once per fault

**Document Long** 

Specification of Communication Management

**Name Known Limitations**

25 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

The following functionality is mentioned within this document

requirements in the next release. The following functionality is not specified in this release:

o Section 7.7 Resource Limitation and Section 7.8 Fault Tolerance – these sections have been expanded in this release but are not complete. In particular the contents will be expanded with more properties and formal

o Support of a Trusted Platform ([RS\_EM\_00014]). Section 6.1 details requirements from Execution Management Requirement Specification [1] that are not elaborated within this

specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how Execution Management will evolve in future releases of the AUTOSAR Adaptive Platform. The functionality described above is subject to modification and will be considered for inclusion in a future release of this

 The provided Logging framework API is designed to be independent from the underlying Logging back-end implementation and as such doesn't impose limitations.

but is not fully specified in this release:

listed within Appendix A.

Specification of Manifest.

RS\_PHM\_00109)

(RS\_HM\_09237)

release.

will be defined in a future release.

The following functionality is mentioned within this document

o The currently known limitations are the requirements in Requirements on Operating System Interface which are

o There is currently no sufficient API providing periodic time-based processing to fulfill [RS\_OSI\_00102]. This

The configuration of encryption for Persistency is not defined in

 [SWS\_PHM\_00110] Daisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health channel information to an entity external to PHM or another PHM instance) is currently not supported in this document release. (RS\_PHM\_00108,

 [SWS\_PHM\_00111] Platform Health Management configuration related to Supervision Modes is not fully supported in this document release. (RS\_PHM\_00104, RS\_HM\_09253) [SWS\_PHM\_00112] An API to inform Supervised Entities about the Supervision states is available only in polling mode. No API

using notification mode is available in this release.

Interface with the Diagnostic Manager is not specified in this

but is not fully specified in this release:

document.

**Document Long** 

Execution Management

Specification of Log and

Specification of Operating System

Specification of Persistency

Specification of Platform Health Management for Adaptive Platform

Trace

Interface

Specification of

**Name Known Limitations**

26 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

 The interfaces are only specified to the point to make semantics clear. To be precise this document does not yet fully specify the qualification C++ functions noexcept, overloading of functions to provide move semantics for optimization purposes nor does it claim to be const-correct. Move semantics in particular are specified where required for semantic correctness only. Also only HTTP network binding aspects of the AUTOSAR meta model are currently supported by the SWS\_REST. No modeling of the Rest-ServiceInterface internal structure is possible with the current SWS\_REST. The error handling for RESTful

communication is currently limited due to the fact that errors are

detection (Repeat Message State) but only handles incoming

The Adaptive Network Management cannot be configured as

 Passive start-up would mean that a node has started (i.e. goes to Normal mode), but the network has been woken up by

 Modeling part for mapping the logical networks to the BitVector positions as defined in chapter 7.3 is not available in the

 Update and access of User Data was removed as the service interface to Applications has been removed. State Management will control the network request/release and it must be clarified

if user data changes/indications shall be done via State

The following functionality is mentioned within this document

o Section 7.2 This document will show the basic principles of the intended functionality of State Management. To enable State Management to be portable, in future versions of this document standardized fields and values shall be introduced. o Section 7.3 Communication Control for Diagnostic reasons this is not yet discussed with Adaptive

o Section 7.3 RequestRestart for Diagnostic reasons this is discussed with Adaptive Diagnostics, but some

interface details are not yet finalized.

Management or directly by applications.

but is not (fully) specified in this release:

not reported in the context of a request transmission.

The Adaptive Network Management does not allow node

 The Adaptive Network Management does not support coordinated shutdown using the information in CBV. The Adaptive Network Management does not support passive

The Adaptive Network Management currently only supports

**Document Long** 

communication

Specification of RESTful

Specification of Network

Specification of State

Management

Management

**Name Known Limitations**

UdpNM.

requests.

another node.

manifest.

the master network coordinator.

mode and passive startup.

27 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Diagnostics.

UCM is not responsible to initiate the update process. UCM

on demand. It is also in the responsibility of the user to communicate with other AUTOSAR Adaptive Platforms or AUTOSAR Classic Platforms within the vehicle. Therefore management of software dependencies between different physical or virtual ECU software platforms is currently out of UCM's scope but will be managed by the UCM Master which

The UCM receives a locally available software package for

UCM by using the provided ara::com interface.

processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. UCM does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages have to be transferred to

 The UCM update process is designed to cover updates on use case with single AUTOSAR Adaptive Platform. UCM can

 The UCM is not responsible for enforcing authentication and access control to the provided interfaces. The document

protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged between UCM and its user.

The specification of Promise misses the specializations for

 The specification of class Result uses an insufficient conditional noexcept classifier that does not consider the properties of the

 The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs",

 The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as "implementation-

 Chapter 7 ("Functional Specification") describes some behavior informally that should rather be given as specification items.

but lacks a precise scope definition of this term.

The specification lacks comparison operators for class

<void> and <T&> that std::promise defines.

update Adaptive Applications, the AUTOSAR Adaptive Platform itself, including all functional clusters and the underlying OS. Distinction between different types of updates, such as safety critical updates vs infotainment updates, isn't addressed in this release. Currently such distinction shall be included into vendor

currently does not provide any mechanism for the confidentiality

will be introduced in the next release.

specific meta-data.

ErrorCode.

<E> type.

defined".

realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a safe state before executing a software update procedure

**Document Long** 

Specification of Update and Configuration Management

Specification of Core Types for Adaptive

Platform

**Name Known Limitations**

28 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Test cases may not cover whole RS specifications as specified

 Test setup figure may not exactly reflect the test configuration Test cases may not be fully covered by corresponding system

 System test cases are just examples, since there could be many ways to define and implement use case scenarios DIAG does not have any RS traceability, as it is intended to

LT does not have any RS traceability. Traceability will be added

In the E2E test case, the common parts of the E2E profiles are

based communication. The content of section 11, on the other hand, applies for the configuration of a not-yet standardized API

 The sections related to the deployment of Software Packages, i.e., Section 2.4.5 (Set up an initial Machine), Section 2.4.6 (Create Software Packages) and Section 2.4.7 (Management and provision of Software Packages), are still under discussion.

**Document Long** 

System Tests of Adaptive Platform

Methodology for Adaptive Platform

**Name Known Limitations**

against test cases

test implementations

reuse WP-T results

Specification of Manifest The AUTOSAR SWS REST defines a low-level API for REST-

on top of the ara::rest API.

in next release

checked

29 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

30 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-29-0"></span>**7 Release history**

Release R18-10 was originally released on the 31st of October 2018.

Minor changes

Initial release

Initial release

Rework chapters 1-5

[RS\_AP\_00118]

Guideline

release

Changelog (D.3)

Changes to reflect the latest SWS contents

 Proxy and skeleton instances are not copyable Changed certain data types to ara::core namespace.

Restructuring of document inspired by ISO 26262

More details to clause 1 Scope of document given

chapter 4.2 Non-functional requirements

[RS\_AP\_00124], [RS\_AP\_00125]

Add functional safety requirements table

 Restructured chapter structure Adapt FindService signatures Added sample code for event usage Restructured chapter structure

Added InstanceIdentifier and InstanceSpecifier explanation

Adapted to new error handling based on ara::core::ErrorCode

 Renaming of Identity and Access Management, Operating System Interface, Update and Configuration Management

Former chapter 4.3 on Design requirements putted below

 Following requirements have been revised: [RS\_AP\_00111], [RS\_AP\_00113], [RS\_AP\_00114], [RS\_AP\_00115], [RS\_AP\_00122], [RS\_AP\_00120], [RS\_AP\_00121],

Following requirements have been deleted: [RS\_AP\_00117],

 Following requirements have been added: [RS\_AP\_00127], [RS\_AP\_00128], [RS\_AP\_00129], [RS\_AP\_00130], [RS\_AP\_00131], [RS\_AP\_00132], [RS\_AP\_00134]

New rules resulting from continued analysis of the C++ Core

Finished addressing MISRA review comments of the 2017-03

Improvements of already existing rules, more details in the

SWS\_AP\_00003 removed since there is no demand in

RS\_AP\_00003 which requires it anymore

Added traceability for ISO 26262 (B.6)

Marked the specification as obsolete

**Name Specification history entry**

<span id="page-29-1"></span>**7.1 Release 18-10**

Design guidelines for using

Explanation of Adaptive

Explanation of ara::com

Explanation of Automated

Driving Interfaces

Overview

Platform

systems

Explanation of Ipsec Implementation Guidelines

Explanation of Safety

Functional Cluster Shortnames

General Requirements specific to Adaptive

General Specification of Adaptive Platform

Guidelines for the use of the C++14 language in critical and safety-related

parallel processing technologies on Adaptive

Platform Design

Platform

API

**Name Specification history entry**

Initial release

Editorial changes

Editorial changes

RS\_EM\_00111. Added: [RS\_EM\_00014]

 Restructured document Added resource handling

 Requirement on Security Requirement on History

 Introduced Adaptive Core types Introduced exception-less API Refined DDS network binding Minor changes and bugfixes

Added UCM related requirements

Initial release

Minor changes and bugfixes

Minor changes and bugfixes

Updated: [RS\_CRYPTO\_02006]

 Functional Description of Capabilities Functional Description of Access

 Control for Inter-Platform Communication Requirement for Superset Manifests

please refer to the ChangeDocumentation in AUTOSAR\_RS\_ManifestSpecification

 Removed: RS\_OSI\_00102 and RS\_OSI\_00105 Added: [RS\_OSI\_00207], [RS\_OSI\_00208].

minor corrections / clarifications / editorial changes

Chapter 2.3 'Protected Runtime Environment' revised

Requirements on Operating System updates

 Renamed Application Manifest to Execution Manifest Moved references from spec.item body to foot notes

Removed: [RS\_CRYPTO\_02303] and [RS\_CRYPTO\_02402]

Removed: RS\_EM\_00003, RS\_EM\_00004, RS\_EM\_00110 and

Minor corrections / clarifications / editorial changes; For details

Guidelines for using Adaptive Platform

Methodology for Adaptive

Requirement on Time Synchronization for Adaptive Platform

Requirements of State

Management

Requirements on Communication Management

Requirements on Cryptography

Requirements on Execution Management

Specification

Interface

Platform

Specification of Communication Management

Requirements on Operating System

Requirements on Persistency

Requirements on Identity and Access Management

Requirements on Manifest

Requirements on Platform Health Management for Adaptive Platform

Requirements on Security Management for Adaptive

Requirements on Update and Configuration Management

interfaces

Platform

31 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Add chapter 2 with acronyms

Add chapter 7

chapter 8

approach

framework

No changes

Interfaces)

 Add chapter 4 with limitations of the current specifications Add chapter 5 with dependencies to other modules

Add classes representing the approach to error handling to

Adapt classes Future and Promise to the error handling

Add global functions for initialization and shutdown of the

 Diagnostic Protocol replaced by Diagnostic Conversations ResponseOnEvent, CommunicationControl, EcuReset added

Chapter 8 split into chapter 8 (C++ API) and chapter 9 (Service

Add more types and functions from the C++ standard

Add class InstanceSpecifier to chapter 8

Chapter 7 overall rework and updates

 Refinement of Deterministic Execution Updated Process lifecycle to clarify Process and Execution States

Updated Application Recovery Actions

Removed API specification for general rework

Support for optional elements in structures

Updated interaction with State Management

Rework configuration of adaptive platform modules

 Removed APIs and Services (interaction is done via SM) Temporary removed user data access to applications

Introduction of ara::core types and switch to exceptionless API

Improvements and harmonization of KeyValueStorage and

Described the interfaces with functional clusters execution

Reworked functional specification

 Changed initialization APIs Improved references Log file definition Specification of Manifest Finish introduction of CppImplementationDataType

> Add Resource Control Added Shared object support

> > FileProxy API

Minor editorial fixes

Initial release

 Rework of redundancy approach Support for resource limitation

management and state management

Rework to CppImplementationDataTypes

Updated APIs to use ara::core types

Specification of Core Types for Adaptive

Platform

Specification of

Specification of Diagnostics

Management

and

Trace

Platform

Cryptography for Adaptive

Specification of Execution

Specification of Identity

Specification of Log and

Specification of Network

Specification of Operating

Specification of Platform Health Management for Adaptive Platform

Specification of Platform Types for Adaptive

Specification of RESTful

Specification of State

Management

System Interface

Specification of Persistency

Platform

communication

Management

Access Management

32 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Release R19-03 was originally released on the 29

**Name Specification history entry**

Minor changes and bugfixes

Updated interaction other functional clusters like PER and

Added ISO 9646 framework and mapping on system test

th of March 2019.

Changes to reflect the latest SWS contents. Chapter 17.4 C++

Changed explanation of Event reception due to new ara::com

Clause 4 revised to reflect the updated design on State

Added more test cases for CM, REST, EMO, and UCM

Introduction of vehicle package distribution

Added RS traceability for test cases

Updated according to R19-03

coding guidelines deleted.

Editorial changes

EMO/SM

architecture

Minor changes

API

No changes

 No content changes minor layout changes

No content changes

No content changes

No content changes

No content changes

Management

No content changes

Added the obsolete statement

Specification of Time Synchronization for Adaptive Platform

Specification of Update and Configuration Management

System Tests of Adaptive

<span id="page-32-0"></span>**7.2 Release 19-03**

Adaptive Platform Release Overview

using parallel

Platform Design

API

Overview

Interfaces

Platform

interfaces

Shortnames

Design guidelines for

processing technologies on Adaptive Platform

Explanation of Adaptive

Explanation of ara::com

Explanation of IPsec Implementation Guidelines

Explanation of Safety

Explanation of Sensor

General Requirements specific to Adaptive

General Specification of

Guidelines for the use of the C++14 language in critical and safetyrelated systems

Functional Cluster

Adaptive Platform

Guidelines for using Adaptive Platform

Methodology for Adaptive Platform

Platform

33 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

No content changes

No content changes

Editorial changes and rephrasing

Updated: RS\_EM\_00008 and RS\_EM\_00010

[RS\_CRYPTO\_02001] [RS\_CRYPTO\_02002] [RS\_CRYPTO\_02003] [RS\_CRYPTO\_02004] [RS\_CRYPTO\_02005] [RS\_CRYPTO\_02007] [RS\_CRYPTO\_02009] [RS\_CRYPTO\_02109] [RS\_CRYPTO\_02116] [RS\_CRYPTO\_02202] [RS\_CRYPTO\_02206])

Introduction of Grant concept

editorial changes

 Added: use case for [RS\_OSI\_00201] and [RS\_OSI\_00202]

Updated introduction

Spelling fixes

 Information on wear leveling Finalization was removed

removed references to RS\_Main\_00330

Unnecessary requirement [RS SEC 05006] removed

 Introduced Service Interface for interaction via SM Introduced possibility to group PNCs/Channels/VLANs

Updated requirements due to reworked intended design

Improved requirements description and rationale (Updated :

Requirement on Time Synchronization for Adaptive Platform

Requirements of State

Management

Requirements on Communication Management

Requirements on Cryptography

Requirements on Execution Management

Requirements on Identity and Access

Requirements on Manifest Specification

Requirements on Operating System

Requirements on Persistency

Requirements on Platform Health Management for Adaptive Platform

Requirements on Security Management for Adaptive Platform

Requirements on Update and Configuration Management

Specification for Network Management

Management

Interface

34 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Minor explanation improvements

Predictable Resource Allocation for Samples

 Usage of Future::Get/Wait with an unreliable transport Removed exceptions on reception of malformed messages Changes to Identity and Access Management to incorporate

Add specification of the template specialization Result<void, E>

Direct" prefix of Crypto API is removed, because now it is single

 Crypto API is converted for usage of basic ara::core types Crypto API is converted for support of the "Exception-less"

Document structure modified to reflect current template

Changed APIs (Logstream, Logmanager, Logging)

Support for Identity and Access Management

Improved naming of classes/methods/functions

Support for parallel execution in multiple threads

Modified the interface with the Execution Manager

minor corrections / clarifications / editorial changes

Cleaned up usage of ara::core concepts

Reworked chapter 7 to incorporate new concept of Grants

Overhaul of Software Cluster and introduction of Software

Clarified that PSE51 following POSIX-1003.1-2003 is the

Modified the API for Supervised Entity and Health Channel

 RequestState and ReleaseRequest are now deprecated State Managements internal states can now be influenced by

"Trigger" and are distributed by "Notifier" fields

Functional description detached from actual API

 Document quality improvement and fixing bugs Introduced ara::diag interfaces in draft state

Refinement of State Management semantics

**Name Specification history entry**

Grant design

approach

Specification of Manifest Introduction of Diagnostic Port Interfaces

Package

Minor changes and bugfixes

All bugs found after R18-03 are fixed

Incorporation of several bug tickets

Refactoring and editorial changes

Network Management Configuration

currently-targeted version. Minor changes in tracing, clean up

Reworked installation/update

No content changes

Removed components

Specification of Communication Management

Specification of Core Types for Adaptive

Platform

Specification of Cryptography for Adaptive Platform

Specification of Diagnostics

Specification of

Specification of Operating System

Specification of Persistency

Adaptive Platform

communication

Management

Specification of Platform Health Management for

Specification of Platform Types for Adaptive

Specification of RESTful

Specification of State

Specification of Time Synchronization for Adaptive Platform

Interface

Platform

and Access Management

Trace

Execution Management

Specification of Identity

Specification of Log and

35 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Improved resource discovery

 Updating Package Management state machine New requirements for robustness against reset

 Improving specification item atomicity Fixing errors in chapter Service Interfaces

Changed format for RS traceability items

Added more test cases for CM, EMO, and DIAG

Added new section and test cases for Time Synchronization

Updated according to R19-03

**Name Specification history entry**

Specification of Update and Configuration Management

Supplementary material of the AUTOSAR XML

Schema

System Tests of Adaptive Platform

36 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

37 of 37 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases.

**The life cycle state of a specification item** is found after the specification item ID

 **Valid**: This indicates that the related entity is a valid part of the document. **Draft:** This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward compatibility guarantee. This is the default for Adaptive Platform. **Obsolete:** This indicates that the related entity is obsolete and will be

**Requirements:** The requirement attribute "type" indicates the life cycle state of the

<span id="page-36-3"></span>**8.1.2 Specification item and requirement life cycle states**

If there is no life cycle state information stated then the state is Draft.

requirement. The states are the same as the specification item states.

surrounded by curly brackets. The states are:

removed in the next release.

<span id="page-36-0"></span>**8 Appendix**

<span id="page-36-1"></span>**8.1 Definitions**

<span id="page-36-2"></span>**8.1.1 Release number**

 yy = year mm = month