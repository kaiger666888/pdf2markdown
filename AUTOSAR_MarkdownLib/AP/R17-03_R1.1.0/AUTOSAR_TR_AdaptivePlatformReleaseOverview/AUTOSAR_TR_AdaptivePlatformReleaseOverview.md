1 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Release Life Cycle Status** Initial Release

2017-03-31 17-03 AUTOSAR Release

**Document Identification No** 782

**Document Status** Final

**Part of Standard Release** 17-03

Overview

**Document Change History**

Initial release

**Date Release Changed by Change Description**

Management

3 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

This document provides an overview on the AUTOSAR standard "Adaptive Platform"

This release of the Adaptive Platform depends on the standard "Foundation" in

These dependencies are refined in the trace information of the requirements in the

Chapter [2](#page-3-0) provides an introduction to the Adaptive Platform and its

Chapter [4](#page-7-0) provides a summary of changes since the previous release of the

 Chapter [5](#page-8-0) contains the overview of specifications comprising the Release 17- 03. This chapter is structured according to the clusters of AUTOSAR Release

 Chapter [7](#page-12-0) contains the detailed release history of all released specifications. Chapter [8](#page-13-0) provides a set of definitions aimed to increase the understanding of

contains the project objectives and the main requirements from which the

defines protocols implemented by Adaptive Platform and

features of the Adaptive Platform are derived.

Chapter [3](#page-6-0) provides a list of documentation references.

Chapter [6](#page-10-0) contains remarks about known technical deficiencies.

the content of this document and the Release 17-03.

<span id="page-2-0"></span>**1 Introduction**

release "17-03".

Release 1.1.0, which

respective specifications.

<span id="page-2-3"></span>**1.3 Content of chapters**

Adaptive Platform

17-03.

This document is structured as follows:

standardization approach.

<span id="page-2-1"></span>**1.1 Scope of this document**

<span id="page-2-2"></span>**1.2 Dependencies to other standards**

4 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-3-0"></span>**2 Introduction to the Adaptive Platform**

well as high speed on-board and off-board communication.

approach of the Classic Platform:

Release strategy

<span id="page-3-1"></span>**2.1 Release strategy**

but is the default state.

**Major Release**

Non-backward compatible extensions Backward compatible extensions Bug fixes

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated and autonomous driving as

The Adaptive Platform will be in "Development" mode until October 2018 according to AUTOSAR's lifecycle model for its standards (see figures 1 and 2). During this time, AUTOSAR will release a new version of the Adaptive Platform in a 6-month cycle. The lifecycle state "Development" implies that users of the Adaptive Platform have no guarantee on backward compatibility. Consequently, all requirements have the lifecycle status *draft*. For items in specifications this attribute is not explicitly set

According to current planning the October 2018 release will end the first major development lifecycle. This release will no longer contain any draft specifications. Additionally this release will be fully synchronized with Classic Platform R4.4.0.

Development Evolution Maintenance Issue Notice

**Figure 1: Lifecycle model of AUTOSAR standards and its application to Classic Platform**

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

Apart from the regular specifications that have been elaborated in intensive expert discussion, according to current planning, the releases until March 2018 may comprise draft specifications to indicate the intended scope and direction of

1. Minimal or less quality measures are being applied during development 2. No indication of quality / stability due to a lack of discussions between the

As new features will be added with each release, AUTOSAR encourages the

The Adaptive Platform is validated through an AUTOSAR-internal implementation: the Adaptive Platform Demonstrator. This Demonstrator is available to all the partners and can be a reference to understand the underlying concepts of the

Adaptive Platform. All further development based on the Demonstrator will become the responsibility of the respective partner (for legal constraints see the dedicated

undergone only informal reviews with no strict quality assurance. AUTOSAR plans to

The Demonstrator comes with traceability back to the specifications and explanatory

Platform source code. We anticipate the Adaptive Platform software implementation being released latest end of April 2017. The frozen source code will undergo an

Open Source Scanning and may be subject to change due to potential findings of the

The Adaptive Platform source code is frozen but still needs clearance regarding obeying the licenses of the Open Source Software being part of the Adaptive

<span id="page-4-0"></span>**2.2 Parallel validation of specification via implementation**

For the first release 17-03, the Demonstrator software implementation has

increase the quality assurance significantly to ensure the maintainability and

documents or the so-called Functional Cluster Design specifications.

**Rel. 2017-03**

**Rel. 2017-10**

AUTOSAR partners

**Recommended for pilot projects only due to branch from development phase**

**Rel. 2018-03**

**Figure 2: Application of AUTOSAR lifecycle to Adaptive Platform**

discussion to the AUTOSAR development community.

The following must be considered for the draft specifications:

partners to contribute in the development of the features.

extensibility of the Demonstrator software implementation.

paragraphs in the Development Agreement).

Open Source Scanning.

Development Evolution …

5 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 17-03

t

6 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

Adaptive Platform Demonstrator SDE

**Figure 3: Overview of the AUTOSAR Adaptive Platform Demonstrator**

Based on the development history of the Classic Platform, AUTOSAR has decided to specify functional clusters instead of a specific software architecture to provide the implementers with options to find efficient solutions for the standardized features.

*development*

<< yocto recipe >>

*variant*

<< yocto recipe >>

Tests Generators

Adaptive Platform

*production*

AR components Communication Management Diagnostics …

*variant*

<span id="page-5-0"></span>**2.3 Specification depth**

Demonstrator Base

Adaptive Platform Demonstrator AUTOSAR code

> System tests Integration tests

…

7 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Related documentation**

[1] AUTOSAR Specifications in general

[2] Change Documentation

[3] Glossary

8 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

This chapter contains a summary of changes which were implemented since the

*This is the introductory release of all documents in the Adaptive Platform standard.*

<span id="page-7-0"></span>**4 Summary of changes** 

previous Release.

**changes**

Initial release

Initial release

Initial release

Initial release

Initial release

Initial release

Initial release

Initial release

Initial release

Initial release

Initial release x

Initial release x

**Draft** 

**Specification**

9 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-8-0"></span>**5 Specification overview**

Release Documentation

 Adaptive Foundation Adaptive Services

**Cluster: Release Documentation**

Adaptive Platform Release

Specification Hashes

**Cluster: General**

Adaptive Platform

AUTOSAR Adaptive Platform

Platform Design for Adaptive

Guidelines for the use of the C++14 language in critical and

Requirements on Manifest

Requirements on Manifest

Methodology for Adaptive

Meta Model-generated XML

Supplementary material of the AUTOSAR XML Schema

**Cluster: Adaptive Foundation** Requirements on Communication

Specification of Communication

Requirements on Operating

Specification of Operating

Specifications

Specifications

Platform

Schema

Management

Management

System Interface

System Interface

safety-related systems

General Requirements specific to

General Specification of Adaptive

**Cluster: Methodology and Manifests**

Overview

Platform

Platform

Methodology and Manifests

General

The published specifications are divided into the following clusters:

**Long Name File Name Life cycle** 

s

ation

cation

ology

plement

Meta Model AUTOSAR\_MMOD\_MetaModel Initial release

Management

nManagement

mInterface

emInterface

Requirements on Execution AUTOSAR\_RS\_ExecutionManag Initial release

rShortnames

Functional Cluster Shortnames AUTOSAR\_TR\_FunctionalCluste

mReleaseOverview

mSpecificationHashes

These clusters are further structured into subcategories to provide better guidance to the specification users. The assignment of specifications to clusters is shown below.

AUTOSAR\_TR\_AdaptivePlatfor

AUTOSAR\_TR\_AdaptivePlatfor

AUTOSAR\_RS\_CPP14Guideline

AUTOSAR\_RS\_ManifestSpecific

AUTOSAR\_TPS\_ManifestSpecifi

AUTOSAR\_TR\_AdaptiveMethod

AUTOSAR\_TR\_XMLSchemaSup

AUTOSAR\_RS\_Communication

AUTOSAR\_SWS\_Communicatio

AUTOSAR\_RS\_OperatingSyste

AUTOSAR\_SWS\_OperatingSyst

AUTOSAR\_EXP\_PlatformDesign Initial release

AUTOSAR\_RS\_General Initial release

AUTOSAR\_SWS\_General Initial release

AUTOSAR\_MMOD\_XMLSchema Initial release

**changes**

Initial release

AUTOSAR\_RS\_AdaptiveE2E Initial release x

**Long Name File Name Life cycle** 

agement

og

ndTrace

Trace

ostics

Explanation of ara::com API AUTOSAR\_EXP\_ARAComAPI Initial release

AUTOSAR\_SWS\_ExecutionMan

AUTOSAR\_RS\_AdaptiveWatchd

AUTOSAR\_SWS\_AdaptiveLogA

AUTOSAR\_RS\_AdaptiveLogAnd

AUTOSAR\_SWS\_AdaptiveDiagn

All specifications contain requirements which are identified by special braces:

In addition, all XML files and schemas are considered as requirements.

Requirements on Persistency AUTOSAR\_RS\_Persistency Initial release x Specification of Persistency AUTOSAR\_SWS\_Persistency Initial release x

Manager ement

Specification of Execution

Requirements on E2E for

Requirements on Watchdog for

Specification of LogAndTrace for

Requirements on Log and Trace

⌈ = Beginning of the requirement content

⌋ = End of the requirement content

**Cluster: Adaptive Services** Specification of Diagnostics for

Management

Adaptive Platform

Adaptive Platform

Adaptive Platform

for Adaptive Platform

Adaptive Platform

10 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR AP Release 17-03

Initial release x

Initial release x

Initial release x

Initial release x

**Draft** 

**Specification**

11 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

supported (RS\_OSI\_00204)

<span id="page-10-0"></span>**6 Remarks to known technical deficiencies**

rules

**Name Technical Deficiencies**

the table of contents.

**Document Long** 

Specification of Communication Management

Specification of

Specification of

Specification of LogAndTrace for Adaptive Platform

Specification of Operating System

Platform

Interface

Diagnostics for Adaptive

Execution Management

Guidelines for the use of the C++14 language in critical and safetyrelated systems

specification:

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter called "Known Limitations" which is located after

There are the following technical deficiencies which are not related to a particular

The rule set for parallel computing is not provided

The traceability to ISO 26262 is not provided

 Attributes (SOME/IP Fields) ApplicationErrors of methods

 LocalBufferOverrun SubscriptionState

considered fulfilled.

memory features not supported

(RS\_OSI\_00201, RS\_OSI\_00202)

The following features are not yet supported:

ExtendedApplicationErrors of methods as exceptions

Application authentication and integrity validation

need further elaboration (RS\_EM\_00008)

Resource management, e.g. budgets (RS\_EM\_00005,

Interaction with the system as a whole (system wide

Diagnostics Manager Model lacks specification depth

Budgets (resource management) is not described

Core binding is not supported (RS\_OSI\_00203)

Application core binding is only minimally described and will

coordination, external triggers of applications and support – wrappers - for configuring cyclic events) are not fully considered. There is some support, e.g. machine state

Some Diagnostic Services, DoIP messages and common fault

 The provided C++ API is designed to be independent from the underlying Logging protocol back-end implementation

Access control (authenticated access to OS objects) is not

management and POSIX support for cyclic events but not such that RS\_EM\_00050/RS\_EM\_00051/RS\_EM\_00052 can be fully

(RS\_EM\_00003, RS\_EM\_00004)

RS\_EM\_00006, RS\_EM\_00007)

software or safety-related software) is not provided

 The rule set for C++ standard libraries is only initial (incomplete) The rule set for security (as long as it is not common to critical

The traceability to JSF, ISO CPP contains some non-analyzed

Specification is currently very close to a particular

more abstract form in upcoming releases

between multiple applications in read

No Diagnostics use case is described in

No roles and detailed task modelling is included in

TR\_AdaptiveMethodology

TR\_AdaptiveMethodology

Adaptive Platform R17-03 does not cover Network Management. Two approaches (UDP- / SOME/IP-based) are under discussion. These will be evaluated for the next

be fixed with next CP release.

implementation, users can expect that the level of abstraction

APIs are not modeled and are expected to be formulated in a

 The persistency API is not able to handle concurrent access to one persistent storage location. Data can only be shared

only mode where no applications writes to that persistent

 RS\_Methodology in FO only refers to TR\_AdaptiveMethodology (in AP), not to TR\_Methodology (in CP). References to CP will

**Document Long** 

Specification of Persistency

Methodology for Adaptive Platform

release 17-10.

**Name Technical Deficiencies**

will increase

storage location.

12 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

13 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

<span id="page-12-0"></span>**7 Release history**

Release 17-03 was originally released on the 31th of March 2017.

*This is the introductory release of all documents in the Adaptive Platform standard.*

<span id="page-12-1"></span>**7.1 Release 17-03**

14 of 14 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify Releases.

**Specification items:** The life cycle state is after the specification item ID surrounded

**Valid**: This indicates that the related entity is a valid part of the document. This

 **Draft:** This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without

**Obsolete:** This indicates that the related entity is obsolete and will be

**Requirements:** The requirement attribute "type" indicates the life cycle state of the

<span id="page-13-3"></span>**8.1.2 Specification item and requirement life cycle states**

If there is no life cycle state information stated then the state is Valid.

requirement. The states are the same as the specification item states.

<span id="page-13-0"></span>**8 Appendix**

<span id="page-13-1"></span>**8.1 Definitions**

<span id="page-13-2"></span>**8.1.1 Release number**

 yy = year mm = month

See [3] for AUTOSAR definitions.

by curly brackets. The states are:

backward compatibility guarantee.

removed in the next release.

is the default.