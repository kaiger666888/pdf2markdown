1 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Release Life Cycle Status** Initial Release

2018-03-29 18-03 AUTOSAR Release

**Document Identification No** 782

**Document Status** Final

**Part of Standard Release** 18-03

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

 Chapter [4](#page-7-0) contains the overview of specifications comprising the Release 18- 03. This chapter is structured according to the clusters of AUTOSAR Release

Chapter [5](#page-10-0) provides a summary of changes since the previous release of the

 Chapter [7](#page-16-0) contains the detailed release history of all released specifications. Chapter [8](#page-19-0) provides a set of definitions aimed to increase the understanding of

contains the project objectives and the common requirements from which the

defines protocols implemented by Adaptive Platform and

features of the Adaptive Platform are derived.

Chapter [3](#page-6-0) provides a list of documentation references.

Chapter [6](#page-12-0) contains remarks about known technical deficiencies.

the content of this document and the Release 18-03.

<span id="page-2-0"></span>**1 Introduction**

Release 18-03.

Release 1.4.0, which

respective specifications.

18-03.

<span id="page-2-3"></span>**1.3 Content of chapters**

Adaptive Platform.

This document is structured as follows:

standardization approach.

<span id="page-2-1"></span>**1.1 Scope of this document**

<span id="page-2-2"></span>**1.2 Dependencies to other standards**

4 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Figure 1: Lifecycle model of AUTOSAR standards and its application to Classic Platform**

<span id="page-3-0"></span>**2 Introduction to the Adaptive Platform**

speed on-board and off-board communication.

is not explicitly set but is the default state.

approach of the Classic Platform:

Release strategy

<span id="page-3-1"></span>**2.1 Release strategy**

**Major Release**

Non-backward compatible extensions Backward compatible extensions Bug fixes

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high

The Adaptive Platform differs in a number of aspects from the standardization

The Adaptive Platform will be in lifecycle state "Development" until October 2018 according to AUTOSAR's lifecycle model for its standards (see figures 1 and 2). During this time, AUTOSAR will release a new version of the Adaptive Platform in a 6-month cycle. The lifecycle state "Development" implies that users of the Adaptive

requirements have the lifecycle status *draft*. For items in specifications this attribute

**Revisions**

Maturity level

Bug fixes LoKI\*

**Issue Notice**

*\*Loki = List of known issues*

t

According to current planning the October 2018 release will end the first major development lifecycle. This release will no longer contain any draft specifications. Additionally this release will be fully synchronized with Classic Platform R4.4.0.

Development Evolution Maintenance Issue Notice

Parallel validation of specification via software implementation

Platform have no guarantee on backward compatibility. Consequently, all

Specification of functional clusters instead of modules

**Minor Releases**

Backward compatible extensions Bug fixes

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2**

Maturity level

…

**Rel. 2018-10**

**Figure 2: Application of AUTOSAR lifecycle to Adaptive Platform**

Apart from the regular specifications that have been elaborated in intensive expert discussion, according to current planning, the releases until March 2018 may comprise draft specifications to indicate the intended scope and direction of

1. Minimal or less quality measures are being applied during development 2. No indication of quality / stability due to a lack of discussions between the

As new features will be added with each release, AUTOSAR encourages the

The Adaptive Platform is validated through an AUTOSAR-internal implementation: the Adaptive Platform Demonstrator. This Demonstrator is available to all the partners and can be a reference to understand the underlying concepts of the

Adaptive Platform. The Demonstrator provides an implementation example based on the specification rather than a reference implementation. All further development based on the Demonstrator will become the responsibility of the respective partner (for legal constraints see the dedicated paragraphs in the Development Agreement).

For the first releases until 18-03, the Demonstrator software implementation has undergone only informal reviews with no strict quality assurance. AUTOSAR plans to

The Demonstrator comes with traceability back to the specifications and explanatory

increase the quality assurance significantly to ensure the maintainability and

The Adaptive Platform source code for 18-03 is meant to be a validation of the released specifications and will therefore be released later than the specifications. The Adaptive Platform software implementation is anticipated to be released latest end of April 2018. The source code baseline will undergo an Open Source Software

license scanning and may be subject to change due to potential findings.

documents or the so-called Functional Cluster Design specifications.

<span id="page-4-0"></span>**2.2 Parallel validation of specification via implementation**

**Rel. 2017-03**

**Rel. 2017-10**

AUTOSAR partners

**Recommended for pilot projects only due to branch from development phase**

**Rel. 2018-03**

discussion to the AUTOSAR development community.

The following must be considered for the draft specifications:

partners to contribute in the development of the features.

extensibility of the Demonstrator software implementation.

Development Evolution …

5 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 18-03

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

[2] Change Documentation

[3] Glossary

**changes**

Initial release

Initial release

**Draft** 

**Specification**

X

8 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-7-0"></span>**4 Specification overview**

Release Documentation

 Adaptive Foundation Adaptive Services

**Cluster: Release Documentation** Adaptive Platform Release

AUTOSAR Adaptive Platform

Specification Hashes

Explanation of Adaptive

General Requirements specific to Adaptive Platform

General Specification of

safety-related systems

parallel processing

Functional Cluster

Explanation of Safety

for Adaptive Platform

Specification of Core Types

Methodology for Adaptive

Requirements on Manifest

**Cluster: Methodology and Manifests**

Platform

Platform

Shortnames

Overview

Platform

Specification

Guidelines for the use of the C++14 language in critical and

Design guidelines for using

technologies on Adaptive

System Tests of Adaptive

**Cluster: General**

Platform Design

Adaptive Platform

Methodology and Manifests

General

Protocols

Overview

The published specifications are divided into the following clusters:

**Long Name File Name Life cycle** 

Design

lines

iew

Specification of Manifest AUTOSAR\_TPS\_Manifest

reTypes

Methodology

Specification

Specification

These clusters are further structured into subcategories to provide better guidance to the specification users. The assignment of specifications to clusters is shown below.

> AUTOSAR\_TR\_Adaptive PlatformReleaseOverview

AUTOSAR\_TR\_Adaptive PlatformSpecificationHashes

AUTOSAR\_EXP\_Platform

AUTOSAR\_RS\_General

AUTOSAR\_SWS\_General

AUTOSAR\_EXP\_Parallel ProcessingGuidelines

AUTOSAR\_TR\_Adaptive PlatformSystemTests

AUTOSAR\_TR\_Functional

AUTOSAR\_EXP\_SafetyOverv

AUTOSAR\_SWS\_AdaptiveCo

AUTOSAR\_TR\_Adaptive

AUTOSAR\_RS\_Manifest

ClusterShortnames

AUTOSAR\_RS\_CPP14Guide

**changes**

Initial release

Initial release

**Long Name File Name Life cycle** 

PlatformTypes

Model

Schema

Supplement

AUTOSAR\_RS\_

AUTOSAR\_SWS\_

SystemInterface

SystemInterface

Management

Management

LogAndTrace

Management

Management

Explanation of ara::com API AUTOSAR\_EXP\_ARACom

Requirements on Persistency AUTOSAR\_RS\_Persistency Specification of Persistency AUTOSAR\_SWS\_Persistency

API

Meta Model AUTOSAR\_MMOD\_Meta

AUTOSAR\_SWS\_Adaptive

AUTOSAR\_MMOD\_XML

AUTOSAR\_TR\_XMLSchema

CommunicationManagement

CommunicationManagement

AUTOSAR\_SWS\_Operating

AUTOSAR\_RS\_Execution

AUTOSAR\_SWS\_Execution

AUTOSAR\_SWS\_Adaptive

AUTOSAR\_RS\_Health

AUTOSAR\_SWS\_Health

AUTOSAR\_RS\_Adaptive NetworkManagement

AUTOSAR\_SWS\_REST

AUTOSAR\_RS\_TimeSync

AUTOSAR\_SWS\_TimeSync

AUTOSAR\_RS\_Security

Management

Diagnostics

AUTOSAR\_RS\_Operating

Specification of Platform Types for Adaptive Platform

Meta Model-generated XML

Supplementary material of the AUTOSAR XML Schema

**Cluster: Adaptive Foundation**

Communication Management

Communication Management

Requirements on Operating

Specification of Operating

Requirements on Execution

Specification of Execution

for Adaptive Platform

Requirements on Health Management for Adaptive

Specification of Health Management for Adaptive

Requirements on Network Management for Adaptive

Specification of RESTful

Synchronization for Adaptive

Synchronization for Adaptive

Requirements on Security Management for Adaptive

**Cluster: Adaptive Services** Specification of Diagnostics

for Adaptive Platform

Requirement on Time

Specification of Time

Communication

Specification of Log and Trace

Requirements on

Specification of

System Interface

System Interface

Management

Management

Platform

Platform

Platform

Platform

Platform

Platform

Schema

9 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR\_SWS\_Adaptive

AUTOSAR AP Release 18-03

**Draft** 

**Specification**

**changes**

Initial release

Initial release

Initial release

AUTOSAR\_RS\_Crypto X

**Long Name File Name Life cycle** 

CryptoInterface

ConfigManagement

ConfigManagement

AccessManagement

AccessManagement

All specifications contain requirements which are identified by special braces:

In addition, all XML files and schemas are considered as requirements.

AUTOSAR\_SWS\_Adaptive

AUTOSAR\_RS\_UpdateAnd

AUTOSAR\_SWS\_UpdateAnd

AUTOSAR\_SWS\_Adaptive NetworkManagement

AUTOSAR\_RS\_IdentityAnd

AUTOSAR\_SWS\_IdentityAnd

AUTOSAR\_PRS\_UDPNet workManagementProtocol

Specification of Crypto

Requirements on Cryptography

Platform

Interface for Adaptive Platform

Requirements on Update and Configuration Management

Specification of Update and Configuration Management

Specification for Network Management for Adaptive

Access Management

Access Management

Protocol Specification

**Cluster: Protocols**

Requirements on Identity and

Specification of Identity and

UDP Network Management

⌈ = Beginning of the requirement content

⌋ = End of the requirement content

10 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 18-03

**Draft** 

**Specification**

X

X

11 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Specification for Network Management for Adaptive Platform (UID 898,

 Requirements on Health Management for Adaptive Platform (UID 852, RS) Specification of Health Management for Adaptive Platform (UID 851, SWS)

 Requirements on Identity and Access Management (UID 899, RS) Specification of Identity and Access Management (UID 900, SWS) Specification of Core Types for Adaptive Platform (UID 903, SWS)

This chapter contains a summary of changes which were implemented since the

New Documents have been created and are released for the first time.

In AUTOSAR R18-03 the Adaptive Platform integrates essential new concepts with respect to Network Management, Time Synchronization, Security concepts and

Additionally newly defined System Tests to test the AUTOSAR Adaptive Platform

Further improvements have been applied to all the specifications that are part of

<span id="page-10-0"></span>**5 Summary of changes** 

Regular maintenance of document.

Update and Configuration Management.

Demonstrator are part of the release.

Documents went through a major rework.

No Concepts have been introduced with AP R18-03.

The following documents and templates were added to the R18-03:

The following specification is set to status "obsolete" in this release:

Explanation of Safety Overview (UID 895, EXP)

previous release.

<span id="page-10-1"></span>**5.1 Release 18-03**

R18-03.

<span id="page-10-2"></span>**5.1.1 Concepts**

<span id="page-10-3"></span>**5.1.2 Specifications**

<span id="page-10-4"></span>**5.1.2.1 New Specifications**

SWS)

<span id="page-10-5"></span>**5.1.2.2 Obsolete Specifications**

No specifications were set to "obsolete".

<span id="page-11-0"></span>**5.1.2.3 Cancelled Specifications**

<span id="page-11-1"></span>**5.1.3 Release Documentation**

No specifications were canceled.

The following specification is cancelled in this release:

There were no major changes regarding the Release Documentation.

12 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

13 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Remarks to known technical deficiencies**

<span id="page-12-1"></span>**6.1 Known technical deficiencies per document**

**Name Known Limitations**

the table of contents.

specification: None

**Document Long** 

System Tests of Adaptive Platform

Explanation of Safety

Methodology for Adaptive Platform

Overview

Guidelines for the use of the C++14 language in critical and safetyrelated systems

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter called "Known Limitations" which is located after

There are the following technical deficiencies which are not related to a particular

Rule sets for parallel computing and security not provided, yet

Test cases do not cover all acceptance criteria which are listed

There are multiple ways to corrupt E2E messages. System test

Chapter 5 Functional Safety Concept only drafted and will be

The following chapters are not provided, yet and will be part of

Changes can be expected for Section "Define and Configure

The sections related to the deployment of Software Packages

services is under construction and for documentation only

Not finally analyzed and therefore only partially covered:

Test setup figure is not exactly the same as test case

Traceability to ISO 26262 not provided, yet

o C++ standard libraries o C++ core guidelines

description is just one example

Acceptance Criteria ID is not consecutive

o Technical Safety Concept o Safety Requirements

updated/reworked for the upcoming release

o Validation of Safety requirements

in this document

upcoming releases:

Service Instances"

are still under discussion. Specification of Manifest The description of the meta-model functionality for crypto

description

 Currently it is not specified what happens if local buffers are full because the application accesses data slower than they are

 The E2E communication protection works only for events which are polled and which are transmitted at least once per fault

EndToEndTransformationComSpecProps are not supported.

o The Specification does not support the existence of

The definition on sender side of which wire type should be used

Deterministic Execution Resource Limitation are not complete

Error handling within Execution Management will be expanded

The following functionality within the state management is not

o Application authentication and authorization

Rationales partially missing, use cases need to be updated,

Approach to partially use generated code will eventually be

 Only a single PHM instance is currently supported. Multiple PHM instances and daisy-chaining of multiple instances is

currently no definition of behavior for interaction with these

The interpretation of deployment related information in the

AUTOSAR model is not yet covered in detail

Transistions between Supervised Entities are not supported by

E2E-protection of methods is not supported, yet

optional method arguments.

Requirements RS\_OSI\_00201, RS\_OSI\_00202,

processing based on POSIX APIs

o ECU/VM reset interface

Daisy chaining is currently not supported

o Container Support

modified in future releases

currently not supported

o Application integrity management

RS\_OSI\_00204 not supported

in a future release

specification

specified yet:

partially.

clusters

the manifest, yet

for Complex Data Types is implementation defined.

There is currently no API to provide periodic time-based

with respect to properties and formal requirements

The State Management chapter will be moved to an own

received over the network.

tolerant time interval

TLV:

**Document Long** 

Specification of Communication Management

Specification of Operating System

Specification of

Execution Management

Requirements on Health

Specification of Health Management for Adaptive Platform

Management for Adaptive Platform

Specification of Persistency

Interface

**Name Known Limitations**

14 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

The interfaces are only specified to the point to make semantics

limited due to the fact that errors are not reported in the context

Time Gateway functionality is currently not in scope of the Time

 Errors, which occurred during Global Time establishment and which are not caused by the module are out of the scope of this

 In the case where the TSP is based on Ethernet, the protocol to be used should be PTP, as defined in Classic Platform. Nevertheless, any assumptions regarding or related to the usage or the existence of static networks should be avoided by

OBD ISO 15031 and WWH OBD ISO 27145 is not supported by

Software Cluster/Diagnostic Server instances are supported by

Several UDS services are only supported with the interface

Sub-functions of UDS services are implemented according to

 Security Access: "Delay on boot" mechanism is not supported Event Memory: Variant handling at runtime for events/DTCs is

The UDS mirror event memory is not supported by the DM

Event Memory: User controlled warning indicator bit is not

 Event Memory: Details for combined events are not specified Event Memory: Event displacement is not supported. The DM

Event Memory: Interface to read the number of event memory

Event Memory: Internal configuration parameters and DM

values as extended data are not supported

The OBD/WWH OBD is not supported by the DM

DM interfaces but are not specified in detail DoIP edge node is not supported by the DM Not all DoIP payload types supported by the DM Not all UDS services implemented by the DM

The error handling for RESTful communication is currently

The Time Synchronization module is bound to Adaptive

Synchronization module for the Adaptive Platform

**Document Long** 

Communication

Specification of

Platform

Diagnostics for Adaptive

Specification of RESTful

Specification of Time Synchronization for Adaptive Platform

**Name Known Limitations**

clear

module

any means.

GenericUDSService

ISO 14229-1

not supported

supported

the DM

of a request transmission

Platform Systems

15 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

stores for each DTC related data

entries is not supported

There is currently no API available to access secure counter

 Currently there is only a synchronous API specification and asynchronous behaviormust be implemented by the client

std::shared\_ptr or std::future). Currently this has to be

 Both Crypto APIs don't provide complete support of the X.509 functionality yet. But the Direct Crypto API provides a skeleton of the future X.509 interface that should be extended and

Communication and dependency management over several

The Adaptive Network Management currently only supports

The Adaptive Network Management cannot be configured as

The Adaptive Network Management does not support passive

depending on the final solution for the planned State Manager

Modelling part for mapping the logical networks to the BitVector

Applications to PEPs is still under discussion. Requirements and specification details regarding Application ID / Application Instance ID and providing application identity in general may be

affected by this discussion and may change accordingly. No complete description of IAM API parameters since the content of the parameters is still under discussion

 One NM instance of UdpNm is associated with only one NM-Cluster in one network. One NM-Cluster can have only one

UdpNm is only applicable for TCP/IP based systems

The API's described in this specification will be reworked

The topic of providing identity information of Adaptive

 The Adaptive Network Management does not support coordinated shutdown using the information in CBV

 Configuration to separate different update types such as security or safety critical updates is not supported

managing memory and access to memory (e.g. shared state for

An asynchronous interface requires a specification for

 Client application needs to trigger the update process Client application needs to download the data to target and

primitives that an implementation may provide

addressed by the client

completed in the next release

the master network coordinator

and therefore shall be considered draft

positions is not available in the manifest

mode and passive startup

provide the data to UCM

ECU is not supported

UdpNM

**Document Long** 

Platform

Specification of Crypto Interface for Adaptive

Specification of Update and Configuration Management

Specification for Network Management for Adaptive Platform

Specification of Identity

and Access Management

UDP Network

Specification

Management Protocol

**Name Known Limitations**

16 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

instance of UdpNm in one node.

17 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-16-0"></span>**7 Release history**

Release 18-03 was originally released on the 29th of March 2018.

Minor changes

Core types.

Initial release

clusters").

Added roles

Minor changes

Core Guideline

 Added Fire&Forget Methods Minor changes and bugfixes

now to ISO/IEC 14882

Addition of new Functional Clusters

Description of RS\_AP\_00115 revised

Improvements of already existing rules

Covered smart pointers usage

Added diagnostic mapping

Minor changes and bugfixes

 E2E Protection of Methods REST Network Binding Minor changes and bugfixes

Automatic Reconnection of Proxies

 Existing requirements are corrected Additional requirements are added

Update of logical view of AP architecture.

 Addition of Update and Configuration Management, State Management, Time Synchronization, Adaptive Network

Text entry for Supporting Material for RS\_AP\_00111

 Description and supporting material changed for SWS\_AP\_00001 and SWS\_AP\_00002

Split of machine design and machine configuration

Review of section on deployment of Software Packages

Text entry for Supporting Material for RS\_AP\_00114 only refers

 Description of RS\_AP\_00116, RS\_AP\_00117, RS\_AP\_00118, RS\_AP\_00120, RS\_AP\_00121, RS\_AP\_00124, RS\_AP\_00125 revised (in general "all ara libraries" changed to "all functional

New rules resulting from the analysis of JSF, HIC, CERT, C++

Reworked checked/unchecked exception definitions and rules

Management, Identity Access Management, Cryptography, and

**Name Specification history entry**

<span id="page-16-1"></span>**7.1 Release 18-03**

Design guidelines for

processing technologies on Adaptive Platform

Explanation of Adaptive

Explanation of ara::com

Explanation of Safety

General Requirements specific to Adaptive

General Specification of

Guidelines for the use of the C++14 language in critical and safetyrelated systems

Adaptive Platform

Methodology for Adaptive Platform

Requirement on Time Synchronization for Adaptive Platform

Requirements on Communication Management

Requirements on Cryptography

Requirements on Execution Management

Functional Cluster

using parallel

Platform Design

API

Overview

Platform

Shortnames

**Name Specification history entry**

Initial release

Initial release

Added requirements for

DDS

Time Synchronization

RS\_OSI\_00205. Added: [RS\_OSI\_00103].

Configuration of logging and tracing

 Added requirement on configuration Removed requirement on authorization

 Requirements on Software Updates Requirements on Data Transfer Requirements on Version Reporting

Access Management (899)

Requirements on Validation

DDS Network Binding

E2E Protected Methods

Datatype Namespaces changed

 Automatic Reconnection of Proxies Minor changes and bugfixes

Modeled API, chapter 7 is updated

Chapter 7.1. Software Cluster added

Chapter 8. API specification, complete rework

for all services separated

 Deterministic Execution Resource Limitation State Management

Fault Tolerance elaboration

Initial release

Initial release

Removed: RS\_OSI\_00101, RS\_OSI\_00200 and

Moved the Identity and Access chapter into RS Identity and

Crypto API introduced at previous release is renamed to

Added specification of additional Direct Crypto API (chapter 9)

Chapter 7.2. Diagnostic Service Management, common parts

Chapter 7.3. Event Management, several additions and rework

Configuration of function groups

Minor changes and bugfixes

Requirements on Health

Management for Adaptive Platform

Requirements on Identity and Access

Requirements on Manifest Specification

Requirements on Network Management for Adaptive Platform

Requirements on Operating System

Requirements on Persistency

Requirements on Security Management for Adaptive Platform

Requirements on Update and Configuration Management

Specification for Adaptive Network Management for Adaptive Platform

Specification of Communication Management

Platform

Platform

Platform

Specification of

Specification of

Specification of Core Types for Adaptive

Specification of Crypto Interface for Adaptive

Diagnostics for Adaptive

Execution Management

Interface

Management

18 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Specification of Manifest Time Synchronization

Initial release

Initial release

DDS Deployment

Editorial changes

Adapted Event API

Minor changes

 Refactoring and editorial changes Log and Trace extensions added

Installation/update of persistent data

 Added HTTP/JSON network binding Added support for payload compression

Added support for binary data

Minor changes and bugfixes

Test case for Security is added

Test case for E2E is added

No content changes

Data types supported by KeyValueStorage API

Minor extensions on API (e.g. helper functions)

Test case for RESTful communication is added

API related sections moved from chapter 7 to chapter 8

Test case for Update and configuration management is added

Class design changed to ensure type safety

 Extended and updated service interface Introduction of Software Package Introduction to securing update process

Specification of Health Management for Adaptive Platform

Specification of Identity

Specification of Log and Trace for Adaptive

Specification of Platform Types for Adaptive

Specification of RESTful

Specification of Time Synchronization for Adaptive Platform

Specification of Update and Configuration Management

Management Protocol

System Tests of Adaptive Platform

UDP Network

Specification

and Access Management

Platform

Interface

Platform

Specification of Operating System

Specification of Persistency

communication

19 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

20 of 20 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-19-0"></span>**8 Appendix**

<span id="page-19-1"></span>**8.1 Definitions**

<span id="page-19-2"></span>**8.1.1 Release number**

 yy = year mm = month

See [3] for AUTOSAR definitions.

by curly brackets. The states are:

backward compatibility guarantee.

removed in the next release.

is the default.

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases.

**Specification items:** The life cycle state is after the specification item ID surrounded

**Valid**: This indicates that the related entity is a valid part of the document. This

 **Draft:** This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without

**Obsolete:** This indicates that the related entity is obsolete and will be

**Requirements:** The requirement attribute "type" indicates the life cycle state of the

<span id="page-19-3"></span>**8.1.2 Specification item and requirement life cycle states**

If there is no life cycle state information stated then the state is Valid.

requirement. The states are the same as the specification item states.