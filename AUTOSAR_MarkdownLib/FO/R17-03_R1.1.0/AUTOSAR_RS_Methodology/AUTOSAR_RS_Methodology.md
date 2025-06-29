• – Migration of document to standard

Classic Platform incorporated which apply to Adaptive Platform as well • New requirements for Adaptive

Document ID 362: AUTOSAR\_RS\_Methodology

• Only those requirements from

"Foundation" –

Platform added

**Document Title** Requirements on Methodology

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 362

**Document Status** Final

**Part of Standard Release** 1.1.0

2017-03-31 1.1.0

1 of 18

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 18

writing from the publisher.

**Table of Contents**

3 of 18

[1 Introduction](#page-5-0) 6

[2 Methodology Requirements](#page-8-0) 9

[2.1 General Requirements](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.1.1 Main Requirements](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . 9 [\[RS\\_METH\\_00006\] Methodology shall explain how Autosar system](#page-8-3)

> [\[RS\\_METH\\_00041\] Methodology shall support Bottom/Up Approach](#page-8-4) 9 [\[RS\\_METH\\_00018\] Methodology shall be modular](#page-9-0) . . . . . . . . . 10

> [\[RS\\_METH\\_00020\] Methodology shall support iterations](#page-10-0) . . . . . . 11

[\[RS\\_METH\\_00032\] The methodology shall respect the different](#page-9-1)

[\[RS\\_METH\\_00077\] Methodology shall explain the typical interac-](#page-10-1)

[\[RS\\_METH\\_00078\] Methodology shall explain the typical usage of](#page-10-2)

[\[RS\\_METH\\_00079\] Methodology shall explain the typical usage of](#page-11-0)

[\[RS\\_METH\\_00084\] AUTOSAR methodology shall relate templates](#page-11-1)

[2.1.2 Programming Language](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [\[RS\\_METH\\_00015\] Methodology shall be independent of program-](#page-12-1)

[2.1.3 Activities](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [\[RS\\_METH\\_00066\] Methodology shall support activities that refer-](#page-12-3)

[\[RS\\_METH\\_00042\] Methodology shall incorporate the usage of in-](#page-12-4)

[2.1.4 Process Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [\[RS\\_METH\\_00056\] AUTOSAR methodology shall not be bound to](#page-13-1)

[\[RS\\_METH\\_00206\] Methodology shall explain how to configure the](#page-14-2)

[\[RS\\_METH\\_00202\] Methodology shall explain how to develop an](#page-14-3)

— AUTOSAR CONFIDENTIAL —

[2.2 Requirements for the Adaptive Platform](#page-13-2) . . . . . . . . . . . . . . . . . 14 [2.2.1 Main Requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15 [\[RS\\_METH\\_00201\] Methodology shall explain how to design the](#page-14-1)

[is built](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[levels of abstractions](#page-9-1) . . . . . . . . . . . . . . . . . . 10

[tion between OEMs and suppliers](#page-10-1) . . . . . . . . . . 11

[different views on the system of the OEM](#page-10-2) . . . . . . 11

[different views on the system of the Supplier](#page-11-0) . . . . 12

[to a distributed development process](#page-11-1) . . . . . . . . . 12

[ming language](#page-12-1) . . . . . . . . . . . . . . . . . . . . . 13

[ence tools](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . 13

[dustry standard tools](#page-12-4) . . . . . . . . . . . . . . . . . . 14

[a particular lifecycle model](#page-13-1) . . . . . . . . . . . . . . 14

[services of a system](#page-14-1) . . . . . . . . . . . . . . . . . . 15

[instances of services of a system](#page-14-2) . . . . . . . . . . . 15

[Adaptive Application](#page-14-3) . . . . . . . . . . . . . . . . . . 15

Document ID 362: AUTOSAR\_RS\_Methodology

[1.1 Limitations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Document Conventions](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Abbreviations](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.4 Requirements Tracing](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[\[RS\\_METH\\_00203\] Methodology shall explain the high-level usage](#page-15-0)

[\[RS\\_METH\\_00207\] Methodology shall explain how to develop Plat-](#page-15-1)

[\[RS\\_METH\\_00204\] Methodology shall describe how to configure a](#page-15-2)

[\[RS\\_METH\\_00205\] Methodology shall describe how to deploy soft-](#page-16-0)

[3 Change History](#page-17-0) 18

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

4 of 18

[3.1 Change History FO 1.1.0](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.1.1 Added Requirements in FO 1.1.0](#page-17-2) . . . . . . . . . . . . . . . . 18 [3.1.2 Changed Requirements in FO 1.1.0](#page-17-3) . . . . . . . . . . . . . . 18 [3.1.3 Deleted Requirements in FO 1.1.0](#page-17-4) . . . . . . . . . . . . . . . 18

[of the Manifest Specification](#page-15-0) . . . . . . . . . . . . . . 16

[form Software for the Adaptive Platform](#page-15-1) . . . . . . . 16

[machine for the Adaptive Platform](#page-15-2) . . . . . . . . . . 16

[ware on the Adaptive Platform](#page-16-0) . . . . . . . . . . . . 17

**Bibliography**

<span id="page-4-0"></span>[1] Requirements on Methodology AUTOSAR\_RS\_Methodology

AUTOSAR\_TPS\_StandardizationTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-4-1"></span>[2] Standardization Template

AUTOSAR\_RS\_Main

<span id="page-4-2"></span>[3] Main Requirements

5 of 18

This document defines the requirements needed to specify the AUTOSAR methodol-

The document is structured into several sections with general requirements for the AUTOSAR methodology, see section [2.1,](#page-8-1) as well as dedicated requirements for the

The general requirements in section [2.1,](#page-8-1) which are valid for the Classic Platform as well as for the Adaptive Platform, were taken over from the Classic Platform document [\[1\]](#page-4-0). This implies that currently some requirements are redundant to those in the respective Classic Platform document [\[1\]](#page-4-0). Those requirements have not been been adapted in their content and they remain valid for the Classic Platform as well. For the next Classic

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

Platform release all requirements will be merged into this document.

<span id="page-5-0"></span>**1 Introduction**

<span id="page-5-1"></span>**1.1 Limitations**

Adaptive Platform in section [2.2.](#page-13-2)

<span id="page-5-2"></span>**1.2 Document Conventions**

**Abbreviation Description** AP Adaptive Platform

CP Classic Platform ECU Electronic Control Unit

RTE Runtime Environment

SWC Software Component VFB Virtual Functional Bus

AUTOSAR Automotive Open System Architecture

SIL Safety Integrity Level (IEC61508 definition)

OEM Original Equipment Manufacture

ogy.

([\[2\]](#page-4-1)).

6 of 18

Traceability ([\[2\]](#page-4-1)).

<span id="page-5-3"></span>**1.3 Abbreviations**

> [\[RS\\_METH\\_00204\]](#page-15-2) [\[RS\\_METH\\_00207\]](#page-15-1)

> [\[RS\\_METH\\_00018\]](#page-9-0)

[\[RS\\_METH\\_00201\]](#page-14-1)

[\[RS\\_METH\\_00202\]](#page-14-3)

[\[RS\\_METH\\_00032\]](#page-9-1)

[\[RS\\_METH\\_00032\]](#page-9-1)

[\[RS\\_METH\\_00078\]](#page-10-2) [\[RS\\_METH\\_00079\]](#page-11-0) [\[RS\\_METH\\_00201\]](#page-14-1) [\[RS\\_METH\\_00202\]](#page-14-3) [\[RS\\_METH\\_00205\]](#page-16-0)

[\[RS\\_METH\\_00018\]](#page-9-0)

[\[RS\\_METH\\_00015\]](#page-12-1)

[\[RS\\_METH\\_00042\]](#page-12-4) [\[RS\\_METH\\_00066\]](#page-12-3)

[\[RS\\_METH\\_00006\]](#page-8-3) [\[RS\\_METH\\_00018\]](#page-9-0) [\[RS\\_METH\\_00020\]](#page-10-0) [\[RS\\_METH\\_00077\]](#page-10-1) [\[RS\\_METH\\_00078\]](#page-10-2) [\[RS\\_METH\\_00079\]](#page-11-0)

[\[RS\\_METH\\_00084\]](#page-11-1)

[\[RS\\_METH\\_00041\]](#page-8-4)

[\[RS\\_METH\\_00206\]](#page-14-2)

[\[RS\\_METH\\_00032\]](#page-9-1)

[\[RS\\_METH\\_00041\]](#page-8-4)

[\[RS\\_METH\\_00032\]](#page-9-1)

[\[RS\\_METH\\_00203\]](#page-15-0) [\[RS\\_METH\\_00204\]](#page-15-2) [\[RS\\_METH\\_00205\]](#page-16-0)

Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-6-0"></span>**1.4 Requirements Tracing**

ments of these.

The following table references the requirements specified in [\[3\]](#page-4-2) and links to the fulfill-

**Requirement Description Satisfied by**

interface for communication between Applications

component model for Application Software

communication mechanisms for applications

non-AUTOSAR software on the same ECU

predefinition of typical roles and activities in

support work-share in large inter and intra

to support work-share in large inter- and intra-company development groups

aspects necessary to integrate Application

support according methods to demonstrate the achievement of safety related properties.

supports adaptation of communication topology

— AUTOSAR CONFIDENTIAL —

reallocation of AUTOSAR Application Software

high performance computing platforms

<span id="page-6-18"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

<span id="page-6-5"></span>**[RS\_Main\_00030]** AUTOSAR shall support development processes for safety related systems

<span id="page-6-14"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-6-16"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to describe a

<span id="page-6-6"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an abstraction from

<span id="page-6-7"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-6-10"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-6-4"></span>**[RS\_Main\_00190]** AUTOSAR shall support interoperability with

<span id="page-6-13"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall provide a

work-share model

<span id="page-6-12"></span>**[RS\_Main\_00220]** The functional interfaces of AUTOSAR shall be specified in standard C

<span id="page-6-1"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

<span id="page-6-11"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles for data exchange

<span id="page-6-2"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

<span id="page-6-3"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall be analyzable and

<span id="page-6-17"></span>**[RS\_Main\_00503]** AUTOSAR shall provide a Software Platform that

<span id="page-6-15"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to specify all

Software on an ECU

<span id="page-6-9"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

architecture

7 of 18

after production

<span id="page-6-8"></span>**[RS\_Main\_00330]** AUTOSAR shall support the principle of information hiding

hardware

[\[RS\\_METH\\_00206\]](#page-14-2)

[\[RS\\_METH\\_00056\]](#page-13-1)

<span id="page-7-1"></span>**[RS\_Main\_00505]** AUTOSAR support the interaction of onboard

<span id="page-7-0"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the stages of a software

8 of 18

application software with offboard systems.

system development in a formal model description

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-8-0"></span>**2 Methodology Requirements**

<span id="page-8-1"></span>**2.1 General Requirements**

<span id="page-8-2"></span>**2.1.1 Main Requirements**

system.

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00300\)](#page-6-1)*

*Type:* valid

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting*

*Description:*

9 of 18

This chapter provides the definition of the requirements.

This sections specifies the general requirements, which are valid for both platforms. These requirements were taken over from the CP document [\[1\]](#page-4-0) and were not changed in their content. Therefore, often the rationale or the use cases are related to the

Classic Platform only. This will be adapted for the next Classic Platform release.

<span id="page-8-3"></span>**[RS\_METH\_00006] Methodology shall explain how Autosar system is built** d

*Rationale:* A strong methodology is necessary to effectively manage building a large

organization efficiently apply Autosar.

an Autosar system include:

• ECU integration • System integration

should be taken in account

RT distributed systems

• SWC implementation

<span id="page-8-4"></span>**[RS\_METH\_00041] Methodology shall support Bottom/Up Approach** d

*Rationale:* To improve the integration phases, and to master the complexity in embedded

— AUTOSAR CONFIDENTIAL —

Methodology shall explain how Autosar system is built using the templates and activities supported by guidance. It should be like a user manual to help an

Engineer would like to complete an activity and would like to know what inputs are needed, Guidance should be used, etc. Typical use cases involved to build

Methodology shall support the Bottom/Up (B/U) Approach. In this approach, all constraints coming from the Hardware in the B/U (ECUs/Sensors/Actuators)

Document ID 362: AUTOSAR\_RS\_Methodology

If in a given vehicle architecture, a new ECU is added or an existing ECU is replaced with a new one, all the new or modified resources from the ECU need

Utilize process components. Sub processes shall be complete and testable on their own to allow usage of certain portions of the Methodology while still

Easier to manage modifications, encapsulates ripple effect due to changes to

It should be possible to start from an intermediate activity and not necessarily

A modular Methodology facilitates organizations to migrate from or merge with

A modular Methodology allows organizations to insert intermediate activities such as quality gates, or other inspections, as well as collect metrics necessary

An organization is planning to introduce an Autosar ECU into their existing architecture, but is not planning to use the System Template and their

<span id="page-9-1"></span>**[RS\_METH\_00032] The methodology shall respect the different levels of abstrac-**

*Description:* The methodology shall respect the Software Component, the System, and the

*Rationale:* To improve the integration phases and to master the complexity in embedded

— AUTOSAR CONFIDENTIAL —

AUTOSAR is using several abstractions levels to describe the information exchanged between the different players. In an early phase the "Virtual

Virtual world should be described and supported by the methodology.

Functional Bus" is used in other phases we are working with the implementation of the SWC in several ECUs. The exchange between the "real" world and the

Document ID 362: AUTOSAR\_RS\_Methodology

respective activities and work products. Rather they plan to begin directly at the

to be included into the system configuration during integration.

Easier to understand and verify all portions of the Methodology.

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

**tions** d

*Dependencies:* –

*Applies to:* AP

*Material:* –

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Use Case:*

10 of 18

*Applies to:* AP

*Material:* –

*Type:* valid

c*[\(RS\\_Main\\_00310,](#page-6-2) [RS\\_Main\\_00350\)](#page-6-3)*

<span id="page-9-0"></span>**[RS\_METH\_00018] Methodology shall be modular** d

their current processes.

c*[\(RS\\_Main\\_00190,](#page-6-4) [RS\\_Main\\_00300,](#page-6-1) [RS\\_Main\\_00030\)](#page-6-5)*

ECU levels of Abstractions.

RT distributed systems.

ECU level.

integrating with legacy tools and processes.

Easier to utilize both legacy and Autosar activities.

allow migration of current processes.

from the beginning of the methodology.

to comply with CMMI processes and/or SIL-3.

*Supporting*

*Use Case:*

*Supporting*

*Material:* –

*Type:* valid

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00300\)](#page-6-1)*

**OEMs and suppliers** d

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00300\)](#page-6-1)*

**on the system of the OEM** d

*Type:* valid

*Use Case:*

*Supporting*

11 of 18

c*[\(RS\\_Main\\_00130,](#page-6-6) [RS\\_Main\\_00140,](#page-6-7) [RS\\_Main\\_00330,](#page-6-8) [RS\\_Main\\_00400\)](#page-6-9)*

*Rationale:* Meet Autosar Quality requirements. Redoing work is error-prone. Support

*Dependencies:* [RS\_METH\_00062] < Methodology shall support configuration of parameters

Small iteration loops inside ECU Configuration Activity.

contradicting changes are made in the iteration).

<span id="page-10-1"></span>**[RS\_METH\_00077] Methodology shall explain the typical interaction between**

*Description:* Methodology shall support use cases of interaction between OEM and supplier,

<span id="page-10-2"></span>**[RS\_METH\_00078] Methodology shall explain the typical usage of different views**

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

where the OEM and the supplier have different views on the SW-C structure.

The OEM hands over the initial System Extract to the supplier as a formal requirements specification. The supplier extends and refactors this System Extract. In the next development cycle the OEM hands over an updated System Extract to the supplier. Thereafter the supplier has to update his System Extract structure based on the updates made by the OEM. The amount of changes on the supplier side shall be minimized to the changes caused by OEM updates.

Large iteration loops from System Design impacting ECU Configuration. Automotive systems are typically developed in several sample phases (A, B, C,

ECU Extract still matches the existing ECU Configuration (as long as no

A Single Software Component is updated in a AUTOSAR System. The updated

<span id="page-10-0"></span>**[RS\_METH\_00020] Methodology shall support iterations** d

*Description:* Need to support both small and large iteration loops.

with different binding time > in [\[1\]](#page-4-0)

*Rationale:* Methodology consistency using the System Templates

round trip engineering.

etc).

*Description:* Methodology shall support use cases of the OEM, where the OEM has different

<span id="page-11-0"></span>**[RS\_METH\_00079] Methodology shall explain the typical usage of different views**

*Description:* Methodology shall support use cases of the supplier where the supplier has

therefore needs to map the system descriptions.

product in a distributed development process. *Rationale:* Exchange of AUTOSAR artifacts in distributed development

*Use Case:* A (VFB) system description shall only contain relevant information for

<span id="page-11-1"></span>**[RS\_METH\_00084] AUTOSAR methodology shall relate templates to a distributed**

The AUTOSAR templates specify the language for describing an

development of SW-Cs without deployment to an ECU network yet.

Document ID 362: AUTOSAR\_RS\_Methodology

— AUTOSAR CONFIDENTIAL —

AUTOSAR-based software or system. The methodology shall support the specification of a subset of the templates, which is used for a specific work

An OEM might structure the AUTOSAR software components from a functional

The supplier needs to map different views of the system, e.g. a) the supplier already has an existing software architecture. Via software sharing some of the components are substituted by the ones delivered by the OEM. b) The supplier needs to formally describe changes between system descriptions representing different releases. c) The supplier develops one ECU for different OEMs and therefore needs to map the requirement-views of the OEMs to his solution view. d) The supplier realizes the OEMs definition for one ECU by 2 ECUs and

point of view. However, for the concrete vehicle development project a topological view of structure of SW-Cs is needed. For better handling during the lifecycle, the SW-Cs from the functional decomposition are mapped to the

views on the system.

*Dependencies:* –

*Applies to:* AP

*Material:* –

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

**development process** d

*Type:* valid

*Applies to:* AP

c*[\(RS\\_Main\\_00300,](#page-6-1) [RS\\_Main\\_00150\)](#page-6-10)*

*Dependencies:* [RS\_METH\_00083]

*Use Case:*

*Supporting*

*Description:*

*Supporting Material:*

12 of 18

c*[\(RS\\_Main\\_00300,](#page-6-1) [RS\\_Main\\_00150\)](#page-6-10)*

**on the system of the Supplier** d

*Use Case:*

*Supporting*

*Rationale:* Methodology consistency using the System Templates

different views on the system. *Rationale:* Methodology consistency using the System Templates

topological view using appropriate mappings.

c*[\(RS\\_Main\\_00301\)](#page-6-11)*

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Dependencies:* –

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00220\)](#page-6-12)*

<span id="page-12-2"></span>**2.1.3 Activities**

*Rationale:*

*Supporting*

13 of 18

*Type:* valid

*Applies to:* AP

*Material:* –

<span id="page-12-4"></span>c*[\(RS\\_Main\\_00250\)](#page-6-13)*

*Dependencies:* RS\_METH\_00021 in [\[1\]](#page-4-0)

d

<span id="page-12-0"></span>**2.1.2 Programming Language**

programming languages.

applied across an entire vehicle.

compatible with that programming language.

<span id="page-12-3"></span>**[RS\_METH\_00066] Methodology shall support activities that reference tools** d

*Description:* Activities may reference tools that help to complete the activity. The

interoperability of Autosar Tools.

<span id="page-12-1"></span>**[RS\_METH\_00015] Methodology shall be independent of programming language**

The methodology shall be independent of programming language by providing

By appropriately structuring the methodology to support existing and emerging programming languages, the Methodology can be consistently and successfully

An ECU is built on a microcontroller optimized for programming language ABC.

implementation of the software components deployed to that node that are

methodology shall describe these types of tools and when they are used.

input and output work products are available. This will help ensure

*Use Case:* The activity "Generate RTE" requires an RTE generator Tool and a compiler.

— AUTOSAR CONFIDENTIAL —

By defining which tools are needed, the performers of the activity can ensure all the tools have been sourced and installed prior to beginning the activity. As well, the implementers of tools that are Autosar specific, have a clear understanding of what activities their tool should support and know what the

Document ID 362: AUTOSAR\_RS\_Methodology

generic solutions. For portions that are necessarily dependent on the programming language, these sections shall be explicitly noted and modular such that the overall methodology can be tailored to accommodate other

The Methodology explains when and how to specify and select the

**[RS\_METH\_00042] Methodology shall incorporate the usage of industry stan-**

*Description:* Where industry standard tools, such as compilers and linkers exist, the

*Rationale:* AUTOSAR should not require the use of tools when industry standard tools

<span id="page-13-1"></span>**[RS\_METH\_00056] AUTOSAR methodology shall not be bound to a particular**

development process they are executed.

generated prior to the creation of test cases.

This section specifies requirements, which are valid for the Adaptive Platform only.

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-13-2"></span>**2.2 Requirements for the Adaptive Platform**

AUTOSAR methodology shall not be bound to a particular lifecycle model. Activities must be independent with respect to the time and phase of the

Connection to company specific lifecycle model: The methodology shall enable the use of different lifecycle models such as e.g. V-Model, Rational Unified

If e.g. extreme programming is used, the test cases are created prior to the implementation. For most other development processes, the implementation is

Methodology shall incorporate them.

already exist.

*Use Case:* Compilers are industry standard tools.

**dard tools** d

*Supporting*

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00250\)](#page-6-13)*

**lifecycle model** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

14 of 18

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00507\)](#page-7-0)*

<span id="page-13-0"></span>**2.1.4 Process Requirements**

Process.

<span id="page-14-0"></span>**2.2.1 Main Requirements**

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

**services of a system** d

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

*Type:* valid

*Dependencies:* –

*Applies to:* AP

applications.

c*[\(RS\\_Main\\_00150,](#page-6-10) [RS\\_Main\\_00060\)](#page-6-14)*

machine.

c*[\(RS\\_Main\\_00505,](#page-7-1) [RS\\_Main\\_00320\)](#page-6-15)*

*Rationale:* Complete description of service instances within a system.

implementing the Adaptive Application.

application developer.

use the service interfaces.

**system** d

*Description:*

*Supporting*

*Description:*

*Supporting*

**cation** d

15 of 18

*Description:*

<span id="page-14-1"></span>**[RS\_METH\_00201] Methodology shall explain how to design the services of a**

The methodology shall explain how to describe services for service-oriented communication used in an Adaptive AUTOSAR system. The service interfaces

consist of methods, events and fields, which need to be specified.

*Rationale:* Consistent description of the information that is exchanged between

*Use Case:* Specify a service interface, which consists of three events and one method.

<span id="page-14-2"></span>**[RS\_METH\_00206] Methodology shall explain how to configure the instances of**

*Use Case:* Define if service instances are required or provided as well as their search or offer criteria for service-oriented communication.

<span id="page-14-3"></span>**[RS\_METH\_00202] Methodology shall explain how to develop an Adaptive Appli-**

*Rationale:* Clear navigation with a description of possible development approaches for the

*Use Case:* Design a model of the software component with all necessary ports in order to

— AUTOSAR CONFIDENTIAL —

An Adaptive Application is developed based on the service interfaces. The methodology shall describe the necessary activities for first designing and then

Document ID 362: AUTOSAR\_RS\_Methodology

The methodology shall explain the necessary steps for the deployment of services. This starts with the configuration of the deployment of service interfaces for the chosen network binding. The methodology shall further describe how service instances are defined and configured for a specific

*Supporting*

*Material:* –

**fest Specification** d

*Dependencies:* –

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00503\)](#page-6-17)*

**for the Adaptive Platform** d

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00002\)](#page-6-18)*

**the Adaptive Platform** d

*Type:* valid

*Dependencies:* – *Applies to:* AP

*Supporting*

*Description:*

16 of 18

*Description:*

*Supporting*

*Type:* valid

c*[\(RS\\_Main\\_00080,](#page-6-16) [RS\\_Main\\_00150\)](#page-6-10)*

configuration purposes.

Adaptive Platform. *Rationale:* Efficient development of Adaptive Platform.

Adaptive Platform.

*Rationale:* Methodology consistency using the Manifest Specification

related aspects of an executable instance.

<span id="page-15-0"></span>**[RS\_METH\_00203] Methodology shall explain the high-level usage of the Mani-**

*Use Case:* The Application Manifest is used for describing all deployment and execution

<span id="page-15-1"></span>**[RS\_METH\_00207] Methodology shall explain how to develop Platform Software**

*Description:* The methodology shall explain how to develop the functional clusters for an

<span id="page-15-2"></span>**[RS\_METH\_00204] Methodology shall describe how to configure a machine for**

The methodology shall describe the different steps for defining and configuring

independent of other development steps in order to ensure that software can be

Document ID 362: AUTOSAR\_RS\_Methodology

the machine so that software can be deployed on it. This step shall be

easily uploaded later without a new configuration of the machine.

*Rationale:* Deployment or updating of software without adapting machine configuration.

— AUTOSAR CONFIDENTIAL —

*Use Case:* Development of the Execution and Communication Management of an

The manifest contains all necessary information that is needed in order to deploy applications onto the Adaptive Platform. The methodology shall explain how this information will be collected, for the machine, the service instances as well as for the application itself, and later on how the manifest will be used for

*Use Case:* Configuration of all ports and IP addresses on the machine for service-oriented

<span id="page-16-0"></span>**[RS\_METH\_00205] Methodology shall describe how to deploy software on the**

package and how it is deployed on the Adaptive Platform. *Rationale:* Complete description of application development workflow until software is

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

A SW package is the smallest unit for deployment onto an Adaptive AUTOSAR Platform instance. The methodology shall describe the content of a SW

communication.

c*[\(RS\\_Main\\_00503,](#page-6-17) [RS\\_Main\\_00002\)](#page-6-18)*

deployed.

c*[\(RS\\_Main\\_00503,](#page-6-17) [RS\\_Main\\_00150\)](#page-6-10)*

*Use Case:* Downloading and deploying a software update.

*Supporting*

*Description:*

*Supporting*

17 of 18

*Material:* –

**Adaptive Platform** d

*Dependencies:* – *Applies to:* AP

*Material:* –

*Type:* valid

<span id="page-17-0"></span>**3 Change History**

**Id Heading**

N/A

N/A

18 of 18

<span id="page-17-1"></span>**3.1 Change History FO 1.1.0**

<span id="page-17-2"></span>**3.1.1 Added Requirements in FO 1.1.0**

form

system

Platform

<span id="page-17-3"></span>**3.1.2 Changed Requirements in FO 1.1.0**

<span id="page-17-4"></span>**3.1.3 Deleted Requirements in FO 1.1.0**

[\[RS\\_METH\\_00201\]](#page-14-1) Methodology shall explain how to design the services of a system [\[RS\\_METH\\_00202\]](#page-14-3) Methodology shall explain how to develop an Adaptive Application

[\[RS\\_METH\\_00203\]](#page-15-0) Methodology shall explain the high-level usage of the Manifest Specification [\[RS\\_METH\\_00204\]](#page-15-2) Methodology shall describe how to configure a machine for the Adaptive Plat-

[\[RS\\_METH\\_00205\]](#page-16-0) Methodology shall describe how to deploy software on the Adaptive Platform [\[RS\\_METH\\_00206\]](#page-14-2) Methodology shall explain how to configure the instances of services of a

[\[RS\\_METH\\_00207\]](#page-15-1) Methodology shall explain how to develop Platform Software for the Adaptive

**Table 3.1: Added Requirements in FO 1.1.0**

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology