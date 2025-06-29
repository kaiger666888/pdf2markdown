1 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Release Life Cycle Status** Initial Release

2018-10-31 18-10 AUTOSAR Release

**Document Identification No** 782

**Document Status** Final

**Part of Standard Release** 18-10

Overview

**Document Change History**

Initial release

**Date Release Changed by Change Description**

Management

3 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

This document provides an overview on the AUTOSAR standard Adaptive Platform

This release of the Adaptive Platform depends on the standard Foundation in

These dependencies are refined in the trace information of the requirements in the

Chapter [2](#page-3-0) provides an introduction to the Adaptive Platform and its

Chapter [6](#page-12-0) contains remarks about known technical deficiencies.

the content of this document and the Release 18-10.

 Chapter [4](#page-7-0) contains the overview of specifications comprising the Release 18-10. This chapter is structured according to the clusters of AUTOSAR

Chapter [5](#page-10-0) provides a summary of changes since the previous release of the

 Chapter [7](#page-16-0) contains the detailed release history of all released specifications. Chapter [8](#page-19-0) provides a set of definitions aimed to increase the understanding of

Chapter [3](#page-6-0) provides a list of documentation references.

contains the project objectives and the common requirements from which the

defines protocols implemented by Adaptive Platform and

features of the Adaptive Platform are derived.

<span id="page-2-0"></span>**1 Introduction**

Release 18-10.

Release 1.5.0, which

respective specifications.

<span id="page-2-3"></span>**1.3 Content of chapters**

Release 18-10.

Adaptive Platform.

This document is structured as follows:

standardization approach.

<span id="page-2-1"></span>**1.1 Scope of this document**

<span id="page-2-2"></span>**1.2 Dependencies to other standards**

4 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Figure 1: Lifecycle model of AUTOSAR standards and its application to Classic Platform**

<span id="page-3-0"></span>**2 Introduction to the Adaptive Platform**

speed on-board and off-board communication.

approach of the Classic Platform:

Release strategy

<span id="page-3-1"></span>**2.1 Release strategy**

**Major Release**

Non-backward compatible extensions Backward compatible extensions Bug fixes

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high

The Adaptive Platform differs in a number of aspects from the standardization

Parallel validation of specification via software implementation

The Adaptive Platform will be in lifecycle state "Development" according to

Consequently, all requirements have the lifecycle status *draft*. For items in

focus of this release lies in the synchronization with the Classic Platform.

This release is a joint release with the Classic Platform R4.4.0 and thus the major

Development Evolution Maintenance Issue Notice

**Revisions**

Maturity level

Bug fixes LoKI\*

**Issue Notice**

*\*Loki = List of known issues*

t

specifications this attribute is not explicitly set but is the default state.

**Minor Releases**

Backward compatible extensions Bug fixes

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2**

AUTOSAR's lifecycle model for its standards (see figures 1 and 2) until it will reach a certain maturity level. Until October 2019, AUTOSAR will release a new version of the Adaptive Platform in a 6-month cycle. The lifecycle state "Development" implies that users of the Adaptive Platform have no guarantee on backward compatibility.

Specification of functional clusters instead of modules

5 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

released specifications and will therefore be released shortly after the specifications.

**Figure 2: Application of AUTOSAR lifecycle to Adaptive Platform (Release numbers only exemplary)** 

**Rel. 2018-10**

Maturity level

…

Development Evolution …

Apart from the regular specifications that have been elaborated in intensive expert

1. Minimal or less quality measures are being applied during development 2. No indication of quality / stability due to a lack of discussions between the

As new features will be added with each release, AUTOSAR encourages the

The Adaptive Platform is validated through an AUTOSAR-internal implementation: the Adaptive Platform Demonstrator. This Demonstrator is available to all the partners and can be a reference to understand the underlying concepts of the

Adaptive Platform. The Demonstrator provides an implementation example based on the specification rather than a reference implementation. All further development based on the Demonstrator will become the responsibility of the respective partner. For legal constraints see the dedicated paragraphs in the Development Agreement.

For the current releases, the Demonstrator software implementation has undergone only informal reviews with no strict quality assurance. AUTOSAR is increasing the quality assurance significantly to ensure the maintainability and extensibility of the

The Demonstrator comes with traceability back to the specifications and explanatory

implementation against the AUTOSAR requirements. These tests are also part of the

The Adaptive Platform source code for 18-10 is meant to be a validation of the

documents or the so-called Functional Cluster Design specifications. Additionally AUTOSAR develops System Tests to test the demonstrator

<span id="page-4-0"></span>**2.2 Parallel validation of specification via implementation**

discussion, according to current planning, the releases may comprise draft specifications to indicate the intended scope and direction of discussion to the

The following must be considered for the draft specifications:

**Rel. 2018-03**

partners to contribute in the development of the features.

AUTOSAR development community.

**Rel. 2017-10**

**Recommended for pilot projects only due to branch from development phase**

**Rel. 2017-03**

AUTOSAR partners

Demonstrator software implementation.

release.

AUTOSAR AP Release 18-10

t

*development*

<< yocto recipe >>

*variant*

<< yocto recipe >>

Tests Generators

6 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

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

<span id="page-5-0"></span>**2.3 Specification depth**

Adaptive Platform Demonstrator AUTOSAR code

System tests

Integration tests

7 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Related documentation**

[1] AUTOSAR Specifications in general

[2] Glossary

**changes**

Initial release

**Draft** 

**Specification**

8 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-7-0"></span>**4 Specification overview**

Release Documentation

 Adaptive Foundation Adaptive Services

Methodology and Manifests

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

Adaptive Platform

Specification of Communication Management

Persistency

Platform

Implementation Guidelines

Requirements on Execution

Requirements on Operating

Requirements on Platform Health Management for

Requirements on Security Management for Adaptive

Requirements on Identity and Access Management

AUTOSAR Adaptive Platform

Overview

The published specifications are divided into the following clusters:

The assignment of specifications to clusters is shown below.

Explanation of ara::com API AUTOSAR\_EXP\_ARACom

API

hy

y

ronization

**Long Name File Name Life cycle** 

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

AUTOSAR\_RS\_SecurityMa

AUTOSAR\_SWS\_Commun

icationManagement

AccessManagement

ementationGuidelines

ationManagement

Management

ystemInterface

althManagement

nagement

**changes**

Initial release

Initial release

Initial release

**Long Name File Name Life cycle** 

nManagement

gSystemInterface

HealthManagement

chronization

erfaces

gement

Specification of Diagnostics AUTOSAR\_SWS\_Diagnosti cs

Meta Model AUTOSAR\_MMOD\_MetaM

odel

hema

ethodology

ecification

aphy

race

Specification of Persistency AUTOSAR\_SWS\_Persisten cy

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

AUTOSAR\_MMOD\_XMLSc

AUTOSAR\_TR\_AdaptiveM

AUTOSAR\_RS\_ManifestSp

ConfigManagement

Management

nagement

Specification of

Platform

Trace

Management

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

Schema

Platform

Specification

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

Meta Model-generated XML

Methodology for Adaptive

Requirements on Manifest

**Methodology and Manifests**

9 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 18-10

**Draft** 

**Specification**

X

**changes**

Initial release

Initial release

**Long Name File Name Life cycle** 

pecification

PlatformTypes

maSupplement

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

All specifications contain requirements which are identified by special braces:

In addition, all XML files and schemas are considered as requirements.

ClusterShortnames

ocessingGuidelines

esign

erview

delines

s

es

Specification of Manifest AUTOSAR\_TPS\_ManifestS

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

⌈ = Beginning of the requirement content

⌋ = End of the requirement content

Functional Cluster

Adaptive Platform

Guidelines for using Adaptive Platform

for Adaptive Platform

the AUTOSAR XML

AUTOSAR Adaptive Platform models

parallel processing

Platform Design

Schema

**General**

Platform

Overview

Platform

systems

interfaces

Platform

Shortnames

10 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 18-10

**Draft** 

**Specification**

11 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

The concept adds support for improved forward and backward compatibility during evolution of interfaces on SOME/IP protocol-level. Moreover, the concept integrates support for optional struct members on protocol-level and application-level (RTE and

This chapter contains a summary of changes which were implemented since the

New Documents have been created and are released for the first time.

In AUTOSAR R18-10 the Adaptive Platform has been elaborated further to

Additionally the System Tests have been reworked to test the Adaptive Platform Demonstrator against the Requirements Specifications of the AUTOSAR Adaptive

Further improvements have been applied to all the specifications that are part of

The concept "Formal Model Query and Blueprint Derivation Mechanisms" is released

The concept completes the extension of AUTOSAR Classic (CP) and Adaptive platforms (AP) with the AUTOSAR Model Query Language (ARMQL). This new language enables a highly efficient collaboration of AUTOSAR user due to resolving variation points in CP and AP by the same mechanism. It is published in textual form, not bound to a specific tool and significant better understandable as the existing

The following concepts in 5.1.1.1 – 5.1.1.2 have been introduced.

<span id="page-10-3"></span>**5.1.1.1 Formal Model Query and Blueprint Derivation Mechanisms**

<span id="page-10-4"></span>**5.1.1.2 Extended Serialization for Data Structures in SOME/IP with tag/length/value encoding (TLV)**

The concept TLV is released as draft and will be validated in 2019.

<span id="page-10-0"></span>**5 Summary of changes** 

harmonize with the Classic Platform.

as draft and will be validated in 2019.

Regular maintenance of document.

Documents went through a major rework.

previous release.

<span id="page-10-1"></span>**5.1 Release 18-10**

Platform.

R18-10.

<span id="page-10-2"></span>**5.1.1 Concepts**

Formula Language.

ara::com).

12 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-11-0"></span>**5.1.2 Specifications**

<span id="page-11-1"></span>**5.1.2.1 New Specifications**

MOD)

the Foundation standard:

<span id="page-11-2"></span>**5.1.2.2 Migrated Specifications**

<span id="page-11-3"></span>**5.1.2.3 Obsolete Specifications**

<span id="page-11-4"></span>**5.1.2.4 Cancelled Specifications**

<span id="page-11-5"></span>**5.1.3 Release Documentation**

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

13 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Remarks to known technical deficiencies**

respective specification in a chapter called "Known Limitations".

<span id="page-12-1"></span>**6.1 Known technical deficiencies per document**

Section 2.4.5

Packages)

**Name Known Limitations**

specification: None

**Document Long** 

Methodology for Adaptive Platform

Specification of Communication Management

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

under discussion.

Specification of Manifest The AUTOSAR SWS REST [5] defines a low-level API for

REST-based communication.

Only supports UdpNM at the moment

requests but handles incoming requests

message) not available in the manifest

accordingly.

ara::rest API.

CBV

New:

([RS\_EM\_00014]) is not specified

There is no API specification available yet

14 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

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

[2].

release.

release.

clear

update is not yet supported.

**Document Long** 

Specification of Operating System

Specification of Persistency

Specification of Platform Health Management for Adaptive Platform

Specification of RESTful

Specification of State

Specification of Time Synchronization for Adaptive Platform

communication

Management

Interface

**Name Known Limitations**

15 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Test cases may not cover whole RS as specified against test

 Test setup figure may not exactly reflect the test configuration Test cases may not be fully covered by corresponding system

 System test cases are just examples, since there could be many ways to define and implement use case scenarios DIAG does not have any RS traceability, as it is intended to

LT does not have any RS traceability. Traceability will be added

**Document Long** 

System Tests of Adaptive Platform

**Name Known Limitations**

cases

test implementations

reuse WP-T results

in next release

16 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

17 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-16-0"></span>**7 Release history**

Release 18-10 was originally released on the 31st of October 2018.

Minor changes

Initial release

Initial release

Rework chapters 1-5

[RS\_AP\_00118]

Guideline

Changelog (D.3)

release

Initial release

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

<span id="page-16-1"></span>**7.1 Release 18-10**

Design guidelines for using

Explanation of Adaptive

Explanation of ara::com

Explanation of Automated

Driving Interfaces

Overview

Platform

systems

interfaces

Explanation of Ipsec Implementation Guidelines

Explanation of Safety

Functional Cluster Shortnames

General Requirements specific to Adaptive

General Specification of Adaptive Platform

Guidelines for the use of the C++14 language in critical and safety-related

Guidelines for using Adaptive Platform

parallel processing technologies on Adaptive

Platform Design

Platform

API

 Renamed Application Manifest to Execution Manifest Moved references from spec.item body to foot notes

Removed: [RS\_CRYPTO\_02303] and [RS\_CRYPTO\_02402]

Removed: RS\_EM\_00003, RS\_EM\_00004, RS\_EM\_00110 and

Minor corrections / clarifications / editorial changes; For details

**Name Specification history entry**

Editorial changes

Editorial changes

RS\_EM\_00111. Added: [RS\_EM\_00014]

 Restructured document Added resource handling

 Requirement on Security Requirement on History

 Introduced Adaptive Core types Introduced exception-less API Refined DDS network binding Minor changes and bugfixes

Add chapter 2 with acronyms

Add chapter 7

chapter 8

approach

framework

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

 Add chapter 4 with limitations of the current specifications Add chapter 5 with dependencies to other modules

Add classes representing the approach to error handling to

Adapt classes Future and Promise to the error handling

Add global functions for initialization and shutdown of the

Add more types and functions from the C++ standard

Requirements on Operating System updates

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

Platform

Specification of Communication Management

Specification of Core Types for Adaptive

Requirements on Operating System

Requirements on Persistency

Requirements on Identity and Access Management

Requirements on Manifest

Requirements on Platform Health Management for Adaptive Platform

Requirements on Security Management for Adaptive

Requirements on Update and Configuration Management

Platform

18 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Add class InstanceSpecifier to chapter 8

 Diagnostic Protocol replaced by Diagnostic Conversations ResponseOnEvent, CommunicationControl, EcuReset added

Chapter 8 split into chapter 8 (C++ API) and chapter 9 (Service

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

Updated interaction other functional clusters like PER and

Added ISO 9646 framework and mapping on system test

Added more test cases for CM, REST, EMO, and UCM

Reworked functional specification

 Changed initialization APIs Improved references Log file definition Specification of Manifest Finish introduction of CppImplementationDataType

> Add Resource Control Added Shared object support

> > FileProxy API

Minor editorial fixes

Editorial changes

Minor changes and bugfixes

Initial release

EMO/SM

architecture

 Rework of redundancy approach Support for resource limitation

management and state management

Rework to CppImplementationDataTypes

Introduction of vehicle package distribution

Added RS traceability for test cases

Updated APIs to use ara::core types

**Name Specification history entry**

No changes

Interfaces)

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

Specification of Time Synchronization for Adaptive Platform

Specification of Update and Configuration Management

System Tests of Adaptive

Management

System Interface

Specification of Persistency

Platform

Platform

communication

Management

Access Management

19 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

20 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-19-0"></span>**8 Appendix**

<span id="page-19-1"></span>**8.1 Definitions**

<span id="page-19-2"></span>**8.1.1 Release number**

 yy = year mm = month

See [3] for AUTOSAR definitions.

by curly brackets. The states are:

removed in the next release.

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases.

**Specification items:** The life cycle state is after the specification item ID surrounded

 **Valid**: This indicates that the related entity is a valid part of the document. **Draft:** This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward compatibility guarantee. This is the default for Adaptive Platform. **Obsolete:** This indicates that the related entity is obsolete and will be

**Requirements:** The requirement attribute "type" indicates the life cycle state of the

<span id="page-19-3"></span>**8.1.2 Specification item and requirement life cycle states**

If there is no life cycle state information stated then the state is Draft.

requirement. The states are the same as the specification item states.