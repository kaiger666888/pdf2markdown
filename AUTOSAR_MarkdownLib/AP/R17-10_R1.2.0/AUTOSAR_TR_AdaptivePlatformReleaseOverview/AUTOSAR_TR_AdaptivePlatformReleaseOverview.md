1 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Release Life Cycle Status** Initial Release

2017-10-27 17-10 AUTOSAR Release

**Document Identification No** 782

**Document Status** Final

**Part of Standard Release** 17-10

Overview

**Document Change History**

Initial release

**Date Release Changed by Change Description**

Management

3 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

This document provides an overview on the AUTOSAR standard "Adaptive Platform"

This release of the Adaptive Platform depends on the standard "Foundation" in

These dependencies are refined in the trace information of the requirements in the

Chapter [2](#page-3-0) provides an introduction to the Adaptive Platform and its

 Chapter [4](#page-7-0) contains the overview of specifications comprising the Release 17- 10. This chapter is structured according to the clusters of AUTOSAR Release

Chapter [5](#page-10-0) provides a summary of changes since the previous release of the

 Chapter [7](#page-15-0) contains the detailed release history of all released specifications. Chapter [8](#page-18-0) provides a set of definitions aimed to increase the understanding of

contains the project objectives and the common requirements from which the

defines protocols implemented by Adaptive Platform and

features of the Adaptive Platform are derived.

Chapter [3](#page-6-0) provides a list of documentation references.

Chapter [6](#page-12-0) contains remarks about known technical deficiencies.

the content of this document and the Release 17-10.

<span id="page-2-0"></span>**1 Introduction**

release "17-10".

Release 1.2.0, which

respective specifications.

17-10.

<span id="page-2-3"></span>**1.3 Content of chapters**

Adaptive Platform.

This document is structured as follows:

standardization approach.

<span id="page-2-1"></span>**1.1 Scope of this document**

<span id="page-2-2"></span>**1.2 Dependencies to other standards**

4 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Figure 1: Lifecycle model of AUTOSAR standards and its application to Classic Platform**

<span id="page-3-0"></span>**2 Introduction to the Adaptive Platform**

speed on-board and off-board communication.

approach of the Classic Platform:

Release strategy

<span id="page-3-1"></span>**2.1 Release strategy**

but is the default state.

**Major Release**

Non-backward compatible extensions Backward compatible extensions Bug fixes

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high

The Adaptive Platform will be in "Development" mode until October 2018 according to AUTOSAR's lifecycle model for its standards (see figures 1 and 2). During this time, AUTOSAR will release a new version of the Adaptive Platform in a 6-month cycle. The lifecycle state "Development" implies that users of the Adaptive Platform have no guarantee on backward compatibility. Consequently, all requirements have the lifecycle status *draft*. For items in specifications this attribute is not explicitly set

According to current planning the October 2018 release will end the first major development lifecycle. This release will no longer contain any draft specifications. Additionally this release will be fully synchronized with Classic Platform R4.4.0.

Development Evolution Maintenance Issue Notice

**Revisions**

Maturity level

Bug fixes LoKI\*

**Issue Notice**

*\*Loki = List of known issues*

t

The Adaptive Platform differs in a number of aspects from the standardization

Parallel validation of specification via software implementation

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

implementation has undergone only informal reviews with no strict quality assurance.

The Demonstrator comes with traceability back to the specifications and explanatory

<span id="page-4-0"></span>**2.2 Parallel validation of specification via implementation**

For the first two releases 17-03 and 17-10, the Demonstrator software

documents or the so-called Functional Cluster Design specifications.

AUTOSAR plans to increase the quality assurance significantly to ensure the maintainability and extensibility of the Demonstrator software implementation.

The Adaptive Platform source code for 17-10 is frozen but still needs clearance regarding obeying the licenses of the Open Source Software being part of the Adaptive Platform source code. The Adaptive Platform software implementation is anticipated to be released latest end of November 2017. The source code baseline will undergo an Open Source Software license scanning and may be subject to

**Rel. 2017-03**

**Rel. 2017-10**

AUTOSAR partners

change due to potential findings.

**Recommended for pilot projects only due to branch from development phase**

**Rel. 2018-03**

discussion to the AUTOSAR development community.

The following must be considered for the draft specifications:

partners to contribute in the development of the features.

Development Evolution …

5 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 17-10

t

*development*

<< yocto recipe >>

*variant*

<< yocto recipe >>

Tests Generators

6 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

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

7 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Related documentation**

[1] AUTOSAR Specifications in general

[2] Change Documentation

[3] Glossary

**changes**

Initial release X

Initial release X

Initial release

**Draft** 

**Specification**

8 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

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

Platform

Platform

Platform

Shortnames

Specification

Guidelines for the use of the C++14 language in critical and

Design guidelines for using

technologies on Adaptive

System Tests of Adaptive

Methodology for Adaptive

Requirements on Manifest

Specification of Platform Types for Adaptive Platform

**Cluster: Methodology and Manifests**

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

These clusters are further structured into subcategories to provide better guidance to the specification users. The assignment of specifications to clusters is shown below.

> AUTOSAR\_TR\_Adaptive PlatformReleaseOverview

AUTOSAR\_TR\_Adaptive PlatformSpecificationHashes

AUTOSAR\_EXP\_Platform

AUTOSAR\_RS\_General

AUTOSAR\_SWS\_General

AUTOSAR\_EXP\_Parallel ProcessingGuidelines

AUTOSAR\_TR\_Adaptive PlatformSystemTests

AUTOSAR\_TR\_Functional

AUTOSAR\_TR\_Adaptive

AUTOSAR\_RS\_Manifest

AUTOSAR\_SWS\_Adaptive

ClusterShortnames

Methodology

Specification

Specification

PlatformTypes

Model

Specification of Manifest AUTOSAR\_TPS\_Manifest

Meta Model AUTOSAR\_MMOD\_Meta

AUTOSAR\_RS\_CPP14Guide

**changes**

**Long Name File Name Life cycle** 

Supplement

AUTOSAR\_RS\_

AUTOSAR\_SWS\_

SystemInterface

SystemInterface

Management

Management

LogAndTrace

Explanation of ara::com API AUTOSAR\_EXP\_ARACom

Requirements on Persistency AUTOSAR\_RS\_Persistency Specification of Persistency AUTOSAR\_SWS\_Persistency

API

Schema

AUTOSAR\_MMOD\_XML

AUTOSAR\_TR\_XMLSchema

CommunicationManagement

CommunicationManagement

AUTOSAR\_SWS\_Operating

AUTOSAR\_RS\_Execution

AUTOSAR\_SWS\_Execution

AUTOSAR\_SWS\_Adaptive

AUTOSAR\_RS\_Adaptive NetworkManagement

AUTOSAR\_RS\_Security

AUTOSAR\_SWS\_Adaptive

AUTOSAR\_SWS\_Adaptive

AUTOSAR\_RS\_UpdateAnd

AUTOSAR\_SWS\_UpdateAnd

Management

Diagnostics

CryptoInterface

ConfigManagement

ConfigManagement

AUTOSAR\_SWS\_REST Initial release

AUTOSAR\_RS\_TimeSync Initial release

AUTOSAR\_SWS\_TimeSync Initial release

AUTOSAR\_RS\_Crypto Initial release X

AUTOSAR\_RS\_Operating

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

Specification of Log and Trace

Requirements on Network Management for Adaptive

Specification of RESTful

Synchronization for Adaptive

Synchronization for Adaptive

Requirements on Security Management for Adaptive

**Cluster: Adaptive Services** Specification of Diagnostics

for Adaptive Platform

Requirements on Cryptography

Specification of Crypto

Interface for Adaptive Platform

Requirements on Update and Configuration Management

Specification of Update and Configuration Management

Requirement on Time

Specification of Time

Communication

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

Schema

9 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 17-10

Initial release X

Initial release X

Initial release X

**Draft** 

**Specification**

**changes**

**Long Name File Name Life cycle** 

In addition, all XML files and schemas are considered as requirements.

AUTOSAR\_PRS\_UDPNet workManagementProtocol

All specifications contain requirements which are identified by special braces:

**Cluster: Protocols**

Protocol Specification

UDP Network Management

⌈ = Beginning of the requirement content

⌋ = End of the requirement content

10 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 17-10

Initial release X

**Draft** 

**Specification**

11 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

specification is released as Technical Report in this release since it is an initial specification. With further specification depth the specification type will change

This chapter contains a summary of changes which were implemented since the

In AUTOSAR R17-10 the Adaptive Platform integrates essential new concepts with respect to Network Management, Time Synchronization, Security concepts and

Additionally newly defined System Tests to test the AUTOSAR Adaptive Platform

Further improvements have been applied to all the specifications that are part of

In addition to the above listed new specifications which were introduced via Concepts, the following documents and templates were added to the R17-10:

UDPNetworkManagement Protocol Specification (UID 856, PRS)

 Requirement on Time Synchronization for Adaptive Platform (UID 879, RS) Specification of Time Synchronization for Adaptive Platform (UID 880, SWS) Requirements on Security Management for Adaptive Platform (UID 881, RS)

 Specification of Crypto Interface for Adaptive Platform (UDI 883, SWS) Requirements on Update and Configuration Management (UID 887, RS) Specification of Update and Configuration Management (UID 888, SWS)

System Tests of Adaptive Platform (UID 890, TR): The System Test

New Documents have been created and are first time released.

<span id="page-10-0"></span>**5 Summary of changes** 

Regular maintenance of document.

Update and Configuration Management.

Demonstrator are part of the release.

Documents went through a major rework.

No Concepts have been introduced with AP R17-10.

Requirements on Cryptography (UID 889, RS)

previous Release.

<span id="page-10-1"></span>**5.1 Release 17-10**

R17-03.

<span id="page-10-2"></span>**5.1.1 Concepts**

<span id="page-10-3"></span>**5.1.2 Specifications**

<span id="page-10-4"></span>**5.1.2.1 New Specifications**

in upcoming releases.

12 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-11-0"></span>**5.1.2.2 Obsolete Specifications**

No specifications were set to "obsolete".

The following specification is cancelled in this release:

<span id="page-11-1"></span>**5.1.2.3 Cancelled Specifications**

<span id="page-11-2"></span>**5.1.3 Release Documentation**

The following specification is set to status "obsolete" in this release:

Requirements on Log and Trace for Adaptive Platform (UID 864, RS)

There were no major changes regarding the Release Documentation.

13 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Remarks to known technical deficiencies**

<span id="page-12-1"></span>**6.1 Known technical deficiencies per document**

**Name Known Limitations**

the table of contents.

specification: None

**Document Long** 

Specification of Communication Management

Specification of

Specification of Operating System

Interface

Execution Management

Guidelines for the use of the C++14 language in critical and safetyrelated systems

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter called "Known Limitations" which is located after

There are the following technical deficiencies which are not related to a particular

guidelines not completed

o Standard libs o Parallel computing

No support of SubscriptionState

7.7 and 7.8 of specification).

ECU/VM reset needs more clarification.

 E2E only for periodic communication No support of optional method arguments

o Security

not fully specified in this release:

not fully specified in this release: RS\_OSI\_00201 RS\_OSI\_00202 RS\_OSI\_00203 RS\_OSI\_00204

No explicit rules for

Analysis and traceability to HIC, CERT, JSF and CPP Core

No error handling in case of Local Buffer Overruns

The following functionality is mentioned within the specification but is

evolve in future releases of the Adaptive Platform. Resource limitation and deterministic execution will be

 Appendix A details requirements from Execution Management Requirement Specification that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how Execution Management will

expanded with more properties and formal requirements (see

Error handling and timeout is not finished and will be expanded.

The following functionality is mentioned within the specification but is

OBD ISO 15031 and WWH OBD ISO 27145 is not supported by

DM interfaces supports Software Cluster/Diagnostic Server

Security Access: "Delay on boot" mechanism is not supported

o Details for combined events are not specified.

o Variant handling at runtime for events/DTCs is not

o User controlled warning indicator bit is not supported.

o Event displacement is not supported. The DM stores for

o Interface to read the number of event memory entries is

o Internal configuration parameters and DM values as

storage in Persistency. As a result with the methods offered by Persistency it is not possible to store Non-POD-types without a

instances but are not specified in detail DM does not support DoIP edge node DM does not support all payload types DM does not support all UDS services

each DTC related data.

extended data are not supported.

There is no possibility to model AUTOSAR data types for

serialization algorithm implemented in the application The interpretation of deployment related information in the AUTOSAR model is not yet covered in detail in this

Only fundamental description of software update by means of

communication. The content of this specification, on the other hand, applies for the configuration of a not-yet standardized API

Interaction between an Application and Platform Modules is still

Platform defines a low-level API for REST- based

 Diagnostics use cases are not described Key management use cases are not described

**Document Long** 

Specification of Diagnostics for Adaptive Platform

Specification of LogAndTrace for Adaptive Platform

Specification of Persistency

Methodology for Adaptive Platform

**Name Known Limitations**

the DM

Event memory:

none

specification.

SoftwareClusters Roles are not modeled Specification of Manifest The Specification of RESTful Communication for Adaptive

under discussion

supported.

not supported.

14 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

on top of the ara::rest API

 Management of application life cycle during update process isn't addressed in this release. Currently it is the responsibility of the

information is required to perform validations are not considered

document. This is to showcase where such information will be stored for implementers, however the form or content of this

 One instance of UdpNm is associated with only one NM-Cluster in one network. One NM-Cluster can have only one instance of

 Meta-data, configuration data or manifests contained inside a Software Package is mentioned in many places in this

Adaptive Application triggering the update process The UCM receives a locally available software package for processing. The software package is downloaded by another application, i.e. there is no ara::com interface for transferring

Validation requirements, IE what to validate and what

meta-data are not considered in this release A rollback to a stable version of the platform is not yet

UdpNm is only applicable for TCP/IP based systems.

 Interfaces are only specified to the point to make semantics clear, no full C++ semantics yet (e.g. exceptions are missing)

 For the Time Synchronization, it is necessary that at least there is one Time Base Resource in the system, otherwise no functionality can be provided to the Adaptive Application

There is currently no API available to access secure counter

The following functionality is required but not worked out

 The approach taken with the guidelines is to specify the recommended design pattern to embrace various existing

 Test cases for communication management end execution management are not specifically evaluated yet in system test

primitives that an implementation may provide

o Asynchronous interface o Memory management

parallelization technologies

implementation

The Time Synchronization module is bound to Adaptive

considered in this specification.

No metamodel configuration exists

UdpNm in one node

Platform Systems

currently:

software packages directly to the UCM No security aspects are considered yet

in this release

**Document Long** 

Specification of Update and Configuration Management

UDPNetworkManage

Specification of RESTful

Specification of Time Synchronization for Adaptive Platform

Specification of Crypto Interface for Adaptive

Design guidelines for

processing technologies on Adaptive Platform

using parallel

System Tests of Adaptive Platform

Platform

ment Protocol Specification

Communication

**Name Known Limitations**

15 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

16 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-15-0"></span>**7 Release history**

Release 17-10 was originally released on the 27th of October 2017.

Initial release

Minor fixes

Minor fixes

C++ Core Guideline

Changelog (C.1)

Design of service oriented

Design of signal oriented

 Deployment by means of SoftwareCluster

Introduction of Fields

Queuing of events

Initial release

- REST

Minor changes and bugfixes

Added requirements for

- Security and Safety

Minor changes, document clean up

- Signal-based communication

Initial release

Added RESTful Communication

Addition of new Functional Clusters

Updated traceability for HIC, CERT,

communication between CP and AP

communication between CP and AP

 Introduction of E2E protected communication Introduction of RESTful communication

- Software Component System Design

 Partially included MISRA review of the 2017-03 release Changes and fixes for existing rules, more details in the

Removed concept of TransportLayerIndependentInstanceId

 Added explanation of TLV Minor changes and bugfixes

**Name Specification history entry**

<span id="page-15-1"></span>**7.1 Release 17-10**

Design guidelines for

processing technologies on Adaptive Platform

Explanation of Adaptive

Explanation of ara::com

General Requirements specific to Adaptive

General Specification of

Guidelines for the use of the C++14 language in critical and safetyrelated systems

using parallel

Platform Design

Functional Cluster

Adaptive Platform

Methodology for Adaptive Platform

Requirement on Time Synchronization for Adaptive Platform

Requirements on Communication Management

Requirements on Cryptography

Requirements on Execution Management

Requirements on Manifest Specification

Shortnames

Platform

API

**Name Specification history entry**

Initial release

Initial release

Initial release

Introduction of Fields

Introduction of TLV

 General API rework TP Plug-in interface

SecurityAccess

No content changes

execution

Specification of Manifest Optional elements in Service Interfaces

Initial release

Minor changes and bugfixes

Additional UDS services like

 State Management elaboration, introduction of Function Groups

 Interaction with web services Secure Communication

 Signal-to-Service translation Support for E2E communication Platform Health Management Uploadable Software Package

Minor changes, document clean up

Introduction of AUTOSAR model

Rework of FileProxy/Stream API

 Security added Redundancy added

Minor changes, document clean up

 Requirements on Secure Storage Requirements on Safe Storage

Introduction of E2E protected communication

Introduction of SoftwareCluster in APIs

Resource limitation and deterministic

Recovery actions for Platform Health Management

Support for interaction with crypto and persistency

Improved specification of SOME/IP functional behavior

Requirements on Network Management for Adaptive Platform

Requirements on Operating System

Requirements on Persistency

Requirements on Security Management for Adaptive Platform

Requirements on Update and Configuration Management

Specification of Communication Management

Specification of

Specification of

Specification of Operating System

Specification of Persistency

Interface

Platform

Platform

Platform

Specification of Crypto Interface for Adaptive

Diagnostics for Adaptive

Execution Management

Specification of Log and Trace for Adaptive

Interface

17 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Initial release

Initial release

Initial release

Initial release

Initial release

Initial release

Specification of Platform Types for Adaptive

Specification of RESTful

Specification of Time Synchronization for Adaptive Platform

Specification of Update and Configuration Management

Management Protocol

Platform

Communication

System Tests of Adaptive Platform

UDP Network

Specification

18 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

19 of 19 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify Releases.

**Specification items:** The life cycle state is after the specification item ID surrounded

**Valid**: This indicates that the related entity is a valid part of the document. This

 **Draft:** This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without

**Obsolete:** This indicates that the related entity is obsolete and will be

**Requirements:** The requirement attribute "type" indicates the life cycle state of the

<span id="page-18-3"></span>**8.1.2 Specification item and requirement life cycle states**

If there is no life cycle state information stated then the state is Valid.

requirement. The states are the same as the specification item states.

<span id="page-18-0"></span>**8 Appendix**

<span id="page-18-1"></span>**8.1 Definitions**

<span id="page-18-2"></span>**8.1.1 Release number**

 yy = year mm = month

See [3] for AUTOSAR definitions.

by curly brackets. The states are:

backward compatibility guarantee.

removed in the next release.

is the default.