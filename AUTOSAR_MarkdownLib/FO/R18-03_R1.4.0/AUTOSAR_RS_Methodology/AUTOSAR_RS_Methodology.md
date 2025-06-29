**Document Title** Requirements on Methodology

**Document Change History**

• No content changes

"Foundation" finalized

Platform only added

tracing

— AUTOSAR CONFIDENTIAL —

"Foundation" –

Platform added

• Enhanced formal quality of

• Migration of the Classic Platform

• Enhanced quality of requirements • New requirement added which applies to both platforms • New requirement for Classic

requirements and requirements

• – Migration of document to standard

Classic Platform incorporated which apply to Adaptive Platform as well • New requirements for Adaptive

Document ID 362: AUTOSAR\_RS\_Methodology

• Only those requirements from

requirements document to standard

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 362

**Document Status** Final

**Part of Standard Release** 1.4.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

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

2 of 26

writing from the publisher.

**Table of Contents**

3 of 26

[1 Introduction](#page-6-0) 7

[2 Methodology Requirements](#page-9-0) 10

[2.1 General Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.1.1 Main Requirements](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . 10 [\[RS\\_METH\\_00006\] The methodology shall explain how to build an](#page-9-3)

[\[RS\\_METH\\_00041\] The methodology shall support top-down and](#page-9-4)

[\[RS\\_METH\\_00016\] The methodology shall support building a sys-](#page-10-0)

[\[RS\\_METH\\_00200\] The methodology shall support building a sys-](#page-10-1)

[\[RS\\_METH\\_00032\] The methodology shall support different levels](#page-11-0)

[\[RS\\_METH\\_00020\] The methodology shall support round-trip en-](#page-11-1)

[\[RS\\_METH\\_00077\] The methodology shall support different views](#page-12-0)

[\[RS\\_METH\\_00078\] The methodology shall explain the typical us-](#page-12-1)

[\[RS\\_METH\\_00079\] The methodology shall explain the typical us-](#page-12-2)

[2.1.2 Programming Language](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [\[RS\\_METH\\_00015\] The methodology shall be independent of pro-](#page-13-1)

[2.1.3 Activities](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [\[RS\\_METH\\_00066\] The methodology shall allow activities that ref-](#page-13-3)

[\[RS\\_METH\\_00042\] The methodology shall incorporate the usage](#page-14-0)

[2.1.4 Process Requirements](#page-14-1) . . . . . . . . . . . . . . . . . . . . . 15 [\[RS\\_METH\\_00056\] The AUTOSAR methodology shall not be](#page-14-2)

[\[RS\\_METH\\_00069\] It shall be possible to add precise and human](#page-15-0)

[2.2 Requirements for the Classic Platform](#page-15-1) . . . . . . . . . . . . . . . . . . 16 [2.2.1 General Requirements](#page-15-2) . . . . . . . . . . . . . . . . . . . . . 16 [\[RS\\_METH\\_00033\] The methodology should support the VFB con-](#page-15-3)

— AUTOSAR CONFIDENTIAL —

[\[RS\\_METH\\_00018\] The methodology shall be modular](#page-10-2) . . . . . . 11

[AUTOSAR system](#page-9-3) . . . . . . . . . . . . . . . . . . . 10

[bottom-up approaches](#page-9-4) . . . . . . . . . . . . . . . . . 10

[tem of both AUTOSAR and Non-AUTOSAR ECUs](#page-10-0) . 11

[tem consisting of several AUTOSAR platforms](#page-10-1) . . . 11

[of abstractions](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12

[gineering](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12

[on the SW-C structure by OEMs and suppliers](#page-12-0) . . . 13

[age of different views on the system of the OEM](#page-12-1) . . 13

[age of different views on the system of the supplier](#page-12-2) . 13

[gramming languages](#page-13-1) . . . . . . . . . . . . . . . . . . 14

[erence tools](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . 14

[of industry standard tools](#page-14-0) . . . . . . . . . . . . . . . 15

[bound to a particular life-cycle model](#page-14-2) . . . . . . . . . 15

[readable documentation to each work product](#page-15-0) . . . . 16

[cept](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

Document ID 362: AUTOSAR\_RS\_Methodology

[1.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Abbreviations](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Requirements Tracing](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[\[RS\\_METH\\_00208\] The methodology shall explain the high-level](#page-15-4)

[\[RS\\_METH\\_00080\] The AUTOSAR methodology shall support the](#page-16-0)

[\[RS\\_METH\\_00083\] The AUTOSAR methodology shall explain the](#page-16-1)

[\[RS\\_METH\\_00084\] The AUTOSAR methodology shall relate tem-](#page-17-0)

[2.2.2 Variant Handling Requirements](#page-17-1) . . . . . . . . . . . . . . . . . 18 [\[RS\\_METH\\_00062\] The methodology shall support configuration](#page-17-2)

[\[RS\\_METH\\_00075\] The methodology shall specify the tasks of re-](#page-18-1)

[\[RS\\_METH\\_00076\] The methodology shall specify a work product](#page-18-2)

[\[RS\\_METH\\_00206\] The methodology shall explain how to config-](#page-19-3)

[\[RS\\_METH\\_00202\] The methodology shall explain how to develop](#page-19-4)

[\[RS\\_METH\\_00203\] The methodology shall explain the high-level](#page-20-0)

[\[RS\\_METH\\_00207\] The methodology shall explain how to develop](#page-20-1)

[\[RS\\_METH\\_00204\] The methodology shall describe how to config-](#page-20-2)

[\[RS\\_METH\\_00205\] The methodology shall describe how to deploy](#page-21-0)

[3 Change History](#page-22-0) 23

— AUTOSAR CONFIDENTIAL —

4 of 26

[3.1 Change History FO 1.4.0](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.1.1 Added Requirements in FO 1.4.0](#page-22-2) . . . . . . . . . . . . . . . . 23 [3.1.2 Changed Requirements in FO 1.4.0](#page-22-3) . . . . . . . . . . . . . . 23 [3.1.3 Deleted Requirements in FO 1.4.0](#page-22-4) . . . . . . . . . . . . . . . 23 [3.2 Change History FO 1.3.0](#page-22-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [3.2.1 Added Requirements in FO 1.3.0](#page-22-6) . . . . . . . . . . . . . . . . 23 [3.2.2 Changed Requirements in FO 1.3.0](#page-22-7) . . . . . . . . . . . . . . 23 [3.2.3 Deleted Requirements in FO 1.3.0](#page-23-0) . . . . . . . . . . . . . . . 24 [3.3 Change History FO 1.2.0](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.3.1 Added Requirements in FO 1.2.0](#page-24-1) . . . . . . . . . . . . . . . . 25 [3.3.2 Changed Requirements in FO 1.2.0](#page-24-2) . . . . . . . . . . . . . . 25 [3.3.3 Deleted Requirements in FO 1.2.0](#page-24-3) . . . . . . . . . . . . . . . 25

[2.3 Requirements for the Adaptive Platform](#page-19-0) . . . . . . . . . . . . . . . . . 20 [2.3.1 Main Requirements](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [\[RS\\_METH\\_00201\] The methodology shall explain how to design](#page-19-2)

[\[RS\\_METH\\_00074\] The methodology shall specify binding times](#page-18-0) . 19

[usage of the AUTOSAR templates](#page-15-4) . . . . . . . . . . 16

[concept of implicit communication behavior](#page-16-0) . . . . . 17

[description and handling of Data Exchange Points](#page-16-1) . 17

[plates to a distributed development process](#page-17-0) . . . . . 18

[of parameters with different binding time.](#page-17-2) . . . . . . . 18

[solving variant](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19

[for values of variant selectors](#page-18-2) . . . . . . . . . . . . . 19

[the services of a system](#page-19-2) . . . . . . . . . . . . . . . . 20

[ure the instances of services of a system](#page-19-3) . . . . . . 20

[an Adaptive Application](#page-19-4) . . . . . . . . . . . . . . . . 21

[usage of the Manifest Specification](#page-20-0) . . . . . . . . . . 21

[Platform Software for the Adaptive Platform](#page-20-1) . . . . . 21

[ure a machine for the Adaptive Platform](#page-20-2) . . . . . . . 21

[software on the Adaptive Platform](#page-21-0) . . . . . . . . . . 22

Document ID 362: AUTOSAR\_RS\_Methodology

[3.4 Change History FO 1.1.0](#page-24-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [3.4.1 Added Requirements in FO 1.1.0](#page-24-5) . . . . . . . . . . . . . . . . 25 [3.4.2 Changed Requirements in FO 1.1.0](#page-25-0) . . . . . . . . . . . . . . 26 [3.4.3 Deleted Requirements in FO 1.1.0](#page-25-1) . . . . . . . . . . . . . . . 26

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

**Bibliography**

6 of 26

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-5-0"></span>[1] Standardization Template

AUTOSAR\_RS\_Main

<span id="page-5-1"></span>[2] Main Requirements

AUTOSAR\_TPS\_StandardizationTemplate

This document defines the requirements needed to specify the AUTOSAR methodol-

The document is structured into several sections with general requirements for the AUTOSAR methodology, see section [2.1,](#page-9-1) as well as dedicated requirements for the

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-6-0"></span>**1 Introduction**

Adaptive Platform in section [2.3.](#page-19-0)

<span id="page-6-1"></span>**1.1 Document Conventions**

**Abbreviation Description** AP Adaptive Platform

CP Classic Platform ECU Electronic Control Unit

RTE Runtime Environment

SWC Software Component VFB Virtual Functional Bus

AUTOSAR Automotive Open System Architecture

SIL Safety Integrity Level (IEC61508 definition)

OEM Original Equipment Manufacture

ogy.

([\[1\]](#page-5-0)).

7 of 26

Traceability ([\[1\]](#page-5-0)).

<span id="page-6-2"></span>**1.2 Abbreviations**

> [\[RS\\_METH\\_00204\]](#page-20-2) [\[RS\\_METH\\_00207\]](#page-20-1)

> [\[RS\\_METH\\_00018\]](#page-10-2) [\[RS\\_METH\\_00069\]](#page-15-0)

> [\[RS\\_METH\\_00033\]](#page-15-3) [\[RS\\_METH\\_00201\]](#page-19-2)

> [\[RS\\_METH\\_00062\]](#page-17-2) [\[RS\\_METH\\_00080\]](#page-16-0) [\[RS\\_METH\\_00202\]](#page-19-4)

> [\[RS\\_METH\\_00032\]](#page-11-0) [\[RS\\_METH\\_00033\]](#page-15-3)

> [\[RS\\_METH\\_00032\]](#page-11-0) [\[RS\\_METH\\_00033\]](#page-15-3)

> [\[RS\\_METH\\_00033\]](#page-15-3) [\[RS\\_METH\\_00078\]](#page-12-1) [\[RS\\_METH\\_00079\]](#page-12-2) [\[RS\\_METH\\_00201\]](#page-19-2) [\[RS\\_METH\\_00202\]](#page-19-4) [\[RS\\_METH\\_00205\]](#page-21-0) [\[RS\\_METH\\_00208\]](#page-15-4)

> [\[RS\\_METH\\_00200\]](#page-10-1)

[\[RS\\_METH\\_00016\]](#page-10-0) [\[RS\\_METH\\_00018\]](#page-10-2)

[\[RS\\_METH\\_00015\]](#page-13-1)

[\[RS\\_METH\\_00042\]](#page-14-0) [\[RS\\_METH\\_00066\]](#page-13-3)

[\[RS\\_METH\\_00006\]](#page-9-3) [\[RS\\_METH\\_00018\]](#page-10-2) [\[RS\\_METH\\_00020\]](#page-11-1) [\[RS\\_METH\\_00033\]](#page-15-3) [\[RS\\_METH\\_00069\]](#page-15-0) [\[RS\\_METH\\_00077\]](#page-12-0) [\[RS\\_METH\\_00078\]](#page-12-1) [\[RS\\_METH\\_00079\]](#page-12-2) [\[RS\\_METH\\_00080\]](#page-16-0) [\[RS\\_METH\\_00208\]](#page-15-4)

[\[RS\\_METH\\_00083\]](#page-16-1) [\[RS\\_METH\\_00084\]](#page-17-0)

[\[RS\\_METH\\_00041\]](#page-9-4)

[\[RS\\_METH\\_00206\]](#page-19-3)

Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-7-0"></span>**1.3 Requirements Tracing**

ments of these.

The following table references the requirements specified in [\[2\]](#page-5-1) and links to the fulfill-

**Requirement Description Satisfied by**

interface for communication between Applications

component model for Application Software

communication mechanisms for applications

reallocation of AUTOSAR Application Software

software systems deployed to Adaptive and / or

interoperability with non-AUTOSAR software

predefinition of typical roles and activities.

support work-share in large inter and intra

to support work-share in large inter- and intra-company development groups

<span id="page-7-8"></span>**[RS\_Main\_00330]** No description [\[RS\\_METH\\_00032\]](#page-11-0)

— AUTOSAR CONFIDENTIAL —

<span id="page-7-12"></span>**[RS\_Main\_00290]** No description [\[RS\\_METH\\_00069\]](#page-15-0)

high performance computing platforms

<span id="page-7-17"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

<span id="page-7-5"></span>**[RS\_Main\_00030]** AUTOSAR shall support development processes for safety related systems

<span id="page-7-13"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-7-14"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to describe a

<span id="page-7-6"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an abstraction from

<span id="page-7-7"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-7-9"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-7-4"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a unified way to describe

<span id="page-7-10"></span>**[RS\_Main\_00220]** The functional interfaces of AUTOSAR shall be specified in standard C

<span id="page-7-1"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

<span id="page-7-15"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles for data exchange

<span id="page-7-2"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

<span id="page-7-16"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to specify system

development

8 of 26

Classic platforms.

<span id="page-7-11"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall provide a

<span id="page-7-3"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

hardware

[\[RS\\_METH\\_00041\]](#page-9-4)

[\[RS\\_METH\\_00074\]](#page-18-0) [\[RS\\_METH\\_00075\]](#page-18-1) [\[RS\\_METH\\_00076\]](#page-18-2)

[\[RS\\_METH\\_00032\]](#page-11-0) [\[RS\\_METH\\_00033\]](#page-15-3)

[\[RS\\_METH\\_00203\]](#page-20-0) [\[RS\\_METH\\_00204\]](#page-20-2) [\[RS\\_METH\\_00205\]](#page-21-0)

[\[RS\\_METH\\_00056\]](#page-14-2)

<span id="page-8-0"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall be analyzable and

<span id="page-8-1"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

<span id="page-8-5"></span>**[RS\_Main\_00503]** AUTOSAR shall provide a Software Platform that

<span id="page-8-2"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the stages of a software

architecture

9 of 26

after production

support according methods to demonstrate the achievement of safety related properties.

supports adaptation of communication topology

<span id="page-8-4"></span>**[RS\_Main\_00505]** No description [\[RS\\_METH\\_00206\]](#page-19-3)

system development in a formal model description

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-8-3"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management [\[RS\\_METH\\_00062\]](#page-17-2)

<span id="page-9-0"></span>**2 Methodology Requirements**

<span id="page-9-1"></span>**2.1 General Requirements**

system.

<span id="page-9-2"></span>**2.1.1 Main Requirements**

*Type:* valid

*Dependencies:* –

*Applies to:* CP,AP

*Material:* –

c*[\(RS\\_Main\\_00300\)](#page-7-1)*

*Type:* valid

*Dependencies:* –

forms.

**system** d

*Description:*

*Use Case:*

*Supporting*

**proaches** d

*Description:*

10 of 26

This chapter provides the definition of the requirements.

This sections specifies the general requirements, which are mainly valid for both plat-

<span id="page-9-3"></span>**[RS\_METH\_00006] The methodology shall explain how to build an AUTOSAR**

*Rationale:* A strong methodology is necessary to effectively manage building a large

<span id="page-9-4"></span>**[RS\_METH\_00041] The methodology shall support top-down and bottom-up ap-**

*Rationale:* To improve the integration phases, and to master the complexity in embedded

— AUTOSAR CONFIDENTIAL —

The methodology shall support the top-down and bottom-up approach. In the top-down approach, all constraints on the application software and their distribution on ECUs shall be considered. In the bottom-up approach, all constraints coming from the hardware (ECUs/sensors/actuators) should be

Document ID 362: AUTOSAR\_RS\_Methodology

build an AUTOSAR system include: • SWC implementation

> • ECU integration • System integration

taken into account.

RT distributed systems

The methodology shall explain how to build an AUTOSAR system using the activities and work products. It should be like a user manual to help an organization efficiently apply AUTOSAR. In particular, the methodology shall explain how to build a system consisting of classic and adaptive platforms.

An engineer would like to complete an activity and would like to know what inputs are needed, guidance should be used, etc. Typical use cases involved to

If in a given vehicle architecture, a new ECU is added or an existing ECU is replaced with a new one, all the new or modified resources from the ECU need

to be included into the system configuration during integration.

<span id="page-10-0"></span>**[RS\_METH\_00016] The methodology shall support building a system of both**

*Description:* The methodology shall support building a system of AUTOSAR compliant

*Use Case:* Legacy ECUs and LIN slaves need to interoperate with AUTOSAR ECUs.

<span id="page-10-1"></span>**[RS\_METH\_00200] The methodology shall support building a system consisting**

*Use Case:* The communication description between machines (or ECUs) based on classic

— AUTOSAR CONFIDENTIAL —

Utilize process components. Subprocesses shall be complete and testable on their own to allow the usage of certain portions of the methodology while still

Document ID 362: AUTOSAR\_RS\_Methodology

*Description:* The methodology shall support building a system consisting of several

*Rationale:* The design of a complete vehicle system shall be supported.

integrating with legacy tools and processes.

and adaptive AUTOSAR platforms.

<span id="page-10-2"></span>**[RS\_METH\_00018] The methodology shall be modular** d

ECUs and non-AUTOSAR compliant ECUs. *Rationale:* The design of a complete vehicle system shall be supported.

*Use Case:*

*Supporting*

*Applies to:* CP,AP

c*[\(RS\\_Main\\_00310,](#page-7-2) [RS\\_Main\\_00350\)](#page-8-0)*

**AUTOSAR and Non-AUTOSAR ECUs** d

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00190\)](#page-7-3)*

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00161\)](#page-7-4)*

*Type:* valid

*Supporting*

*Description:*

11 of 26

*Applies to:* CP,AP

*Supporting*

*Applies to:* CP,AP

**of several AUTOSAR platforms** d

AUTOSAR platforms.

It is easier to understand and verify all portions of the methodology.

It is easier to utilize both legacy and AUTOSAR activities.

to allow migration of current processes.

from the beginning of the methodology.

to comply with CMMI processes and/or SIL-3.

are involved in the system development.

c*[\(RS\\_Main\\_00130,](#page-7-6) [RS\\_Main\\_00140,](#page-7-7) [RS\\_Main\\_00330,](#page-7-8) [RS\\_Main\\_00400\)](#page-8-1)*

<span id="page-11-1"></span>**[RS\_METH\_00020] The methodology shall support round-trip engineering** d

contradicting changes are made in the iteration).

*Description:* The methodology shall support round-trip engineering. This implies that several

— AUTOSAR CONFIDENTIAL —

iteration loops might be necessary in order to finalize a task or work product.

Automotive systems are typically developed in several sample phases (A, B, C,

A single Software Component is updated in a AUTOSAR System. The updated ECU Extract still matches the existing ECU Configuration (as long as no

Document ID 362: AUTOSAR\_RS\_Methodology

their current processes.

c*[\(RS\\_Main\\_00190,](#page-7-3) [RS\\_Main\\_00300,](#page-7-1) [RS\\_Main\\_00030\)](#page-7-5)*

RT distributed systems.

*Rationale:* Meet AUTOSAR Quality requirements.

etc).

ECU level.

It is easier to manage modifications, encapsulates ripple effect due to changes

It should be possible to start from an intermediate activity and not necessarily

A modular methodology facilitates organizations to migrate from or merge with

A modular methodology allows organizations to insert intermediate activities such as quality gates, or other inspections, as well as collect metrics necessary

An organization is planning to introduce an AUTOSAR ECU into their existing

respective activities and work products. Rather they plan to begin directly at the

architecture, but is not planning to use the System Template and their

The methodology shall support different views for the development of an AUTOSAR system. This corresponds to the typical domains and parties, which

AUTOSAR is using several abstraction levels to describe the information exchanged between the different players. In an early phase for instance only the "Virtual Functional Bus" is used, whereas in later development phases we

handle real implementations of the SWC deployed to several ECUs.

<span id="page-11-0"></span>**[RS\_METH\_00032] The methodology shall support different levels of abstrac-**

*Rationale:* To improve the integration phases and to master the complexity in embedded

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

**tions** d

*Dependencies:* –

*Applies to:* CP,AP

*Material:* –

*Type:* valid

*Dependencies:* –

*Applies to:* CP,AP

*Material:* –

*Type:* valid

*Dependencies:* –

*Use Case:*

<span id="page-12-0"></span>**[RS\_METH\_00077] The methodology shall support different views on the SW-C**

<span id="page-12-1"></span>**[RS\_METH\_00078] The methodology shall explain the typical usage of different**

*Description:* The methodology shall support use cases of the OEM, where the OEM has

<span id="page-12-2"></span>**[RS\_METH\_00079] The methodology shall explain the typical usage of different**

*Description:* The methodology shall support use cases of the supplier where the supplier

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

*Rationale:* Methodology consistency in the software system development approach

has different views on the system.

*Rationale:* Methodology consistency in the software system development approach

topological view using appropriate mappings.

where the OEM and the supplier have different views on the SW-C structure.

The OEM hands over the initial System Extract to the supplier as a formal requirements specification. The supplier extends and refactors this System Extract. In the next development cycle the OEM hands over an updated System Extract to the supplier. Thereafter the supplier has to update his System Extract structure based on the updates made by the OEM. The amount of changes on the supplier side shall be limited to the changes caused by OEM updates.

An OEM might structure the AUTOSAR software components from a functional

point of view. However, for the concrete vehicle development project a topological view of structure of SW-Cs is needed. For better handling during the life-cycle, the SW-Cs from the functional decomposition are mapped to the

*Description:* The methodology shall support the interaction between OEM and supplier,

*Rationale:* Possibility for the supplier to adapt SW-C structure.

different views on the system.

*Applies to:* CP,AP

**structure by OEMs and suppliers** d

*Material:* –

c*[\(RS\\_Main\\_00300\)](#page-7-1)*

*Type:* valid

*Dependencies:* –

*Applies to:* CP,AP

**views on the system of the OEM** d

*Material:* –

c*[\(RS\\_Main\\_00300\)](#page-7-1)*

*Type:* valid

*Dependencies:* –

*Applies to:* CP,AP

c*[\(RS\\_Main\\_00300,](#page-7-1) [RS\\_Main\\_00150\)](#page-7-9)*

**views on the system of the supplier** d

*Material:* –

*Type:* valid

*Dependencies:* –

13 of 26

*Use Case:*

*Supporting*

*Use Case:*

*Supporting*

*Supporting*

The supplier needs to map different views of the system, e.g. a) the supplier already has an existing software architecture. Via software sharing some of the components are substituted by the ones delivered by the OEM. b) The supplier needs to formally describe changes between system descriptions representing different releases. c) The supplier develops one ECU for different OEMs and therefore needs to map the requirement-views of the OEMs to his solution view. d) The supplier realizes the OEMs definition for one ECU by 2 ECUs and

therefore needs to map the system descriptions.

<span id="page-13-1"></span>**[RS\_METH\_00015] The methodology shall be independent of programming lan-**

The methodology shall be independent of programming languages by providing

programming language, these sections shall be explicitly noted and be modular such that the overall methodology can be tailored to accommodate other

By appropriately structuring the methodology to support existing and emerging programming languages, the methodology can be consistently and successfully

generic solutions. For portions that are necessarily dependent on the

An ECU built for a particular microcontroller is explicitly optimized for programming language ABC. The methodology explains when and how to specify and to select the implementation of the software components

compatible with the required programming language.

<span id="page-13-3"></span>**[RS\_METH\_00066] The methodology shall allow activities that reference tools** d

— AUTOSAR CONFIDENTIAL —

methodology shall describe these types of tools and when they are used.

Document ID 362: AUTOSAR\_RS\_Methodology

*Description:* Activities may reference tools that help to complete the activity. The

*Use Case:*

*Supporting*

**guages** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Dependencies:* –

*Applies to:* CP,AP

*Material:* –

c*[\(RS\\_Main\\_00220\)](#page-7-10)*

<span id="page-13-2"></span>**2.1.3 Activities**

14 of 26

*Type:* valid

*Applies to:* CP,AP

c*[\(RS\\_Main\\_00300,](#page-7-1) [RS\\_Main\\_00150\)](#page-7-9)*

programming languages.

applied across an entire vehicle.

<span id="page-13-0"></span>**2.1.2 Programming Language**

*Material:* –

*Type:* valid

By defining which tools are needed, the performers of the activity can ensure that all tools have been sourced and installed prior to the beginning of the

As well, the implementers of tools that are AUTOSAR specific, have a clear understanding of what activities their tool should support and know what the input and output work products are available. This will help to ensure

*Rationale:*

*Supporting*

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00250\)](#page-7-11)*

**standard tools** d

*Type:* valid

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00250\)](#page-7-11)*

**lar life-cycle model** d

*Type:* valid

*Dependencies:* –

*Material:* –

*Applies to:* CP,AP

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

15 of 26

*Supporting*

*Applies to:* CP,AP

<span id="page-14-1"></span>**2.1.4 Process Requirements**

*Applies to:* CP,AP

activity.

interoperability of AUTOSAR tools.

generator tool and a compiler.

*Use Case:* For the Classic Platform, the activity "Generate RTE" requires an RTE

<span id="page-14-0"></span>**[RS\_METH\_00042] The methodology shall incorporate the usage of industry**

*Rationale:* AUTOSAR should not require the use of particular tools when industry standard

<span id="page-14-2"></span>**[RS\_METH\_00056] The AUTOSAR methodology shall not be bound to a particu-**

— AUTOSAR CONFIDENTIAL —

development process they are executed.

generated prior to the creation of test cases.

The AUTOSAR methodology shall not be bound to a particular life-cycle model. Activities must be independent with respect to the time and phase of the

Connection to company specific life-cycle model: The methodology shall enable the use of different life-cycle models such as e.g. V-Model, Rational

If e.g. extreme programming is used, the test cases are created prior to the implementation. For most other development processes, the implementation is

Document ID 362: AUTOSAR\_RS\_Methodology

*Description:* Where industry standard tools, such as compilers and linkers exist, the

methodology shall incorporate them.

tools already exist.

*Use Case:* Compilers are industry standard tools.

Unified Process.

<span id="page-15-0"></span>**[RS\_METH\_00069] It shall be possible to add precise and human readable docu-**

work product or uniquely referred.

safety standards.

c*[\(RS\\_Main\\_00030,](#page-7-5) [RS\\_Main\\_00290,](#page-7-12) [RS\\_Main\\_00300\)](#page-7-1)*

<span id="page-15-1"></span>**2.2 Requirements for the Classic Platform**

<span id="page-15-3"></span>**[RS\_METH\_00033] The methodology should support the VFB concept** d

*Rationale:* To improve the integration phases and the concurrent development.

c*[\(RS\\_Main\\_00140,](#page-7-7) [RS\\_Main\\_00060,](#page-7-13) [RS\\_Main\\_00130,](#page-7-6) [RS\\_Main\\_00150,](#page-7-9)*

<span id="page-15-4"></span>**[RS\_METH\_00208] The methodology shall explain the high-level usage of the**

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

explanation.

The methodology shall allow that precise and human readable documentation be added to each work product. This documentation shall be either part of the

This is necessary in order to document design decisions or restrictions, which cannot obviously be deduced from the formal content, e.g. from names. Such documentation will increase the traceability which is demanded by quality or

Choosing a redundancy mechanism, e.g. in the configuration for a NVRAM data block, may be related to a safety requirement. This may need verbal

The Virtual Functional Bus concept allows early checks between SW-C with a complete abstraction of the hardware. The methodology should include this

In AUTOSAR, an application is modeled as a composition of interconnected components. The VFB is the communication mechanism that allows these components to interact. Even if all the resources used by these components are not available yet during the development (HW/Network) some basic checks can be done and early problems can be solved that will ease the integration

c*[\(RS\\_Main\\_00507\)](#page-8-2)*

*Type:* valid

*Dependencies:* –

*Material:* –

*Applies to:* CP,AP

<span id="page-15-2"></span>**2.2.1 General Requirements**

concept.

phase later.

*[RS\\_Main\\_00300,](#page-7-1) [RS\\_Main\\_00400\)](#page-8-1)*

*Type:* valid

*Dependencies:* –

*Applies to:* CP

*Material:* –

**AUTOSAR templates** d

*Description:*

*Use Case:*

*Supporting*

16 of 26

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

**mentation to each work product** d

The AUTOSAR templates include numerous features for the system design, the software component, the ECU configuration etc. The methodology shall clearly describe the activities to use/modify these and which activities require them to

Usage of the SW-C template: An existing software component is implemented and is to be integrated into a suppliers ECU. A description of the component is

Usage of the BSW module template: An existing BSW module is implemented and is to be integrated into an ECU. A description of the BSW Module is

The ECU configuration template is used to describe the configuration when

The Safety Extensions allow a standardized exchange of safety information and provide the basis for consistent management among different vendors and

The Diagnostic Extract Template that represents a standardized exchange format on diagnostic functionality allows the decentralized configuration of

The AUTOSAR methodology shall support the exchange of information to configure the Implicit Communication Behavior of the RTE according to the requirements of the Software Components. The information can be defined first time at the design of an Atomic Software Component but can be added as well if compositions are created. The design of an Atomic Software Component with respect to implicit communication behavior may be guided by blueprints of the

needed in order to correctly integrate that component into the ECU. Usage of the system template: OEM as integrator is fixing the ECUs, the topology and the list of the SW-C for one vehicle for the suppliers.

needed in order to correctly integrate that module into the ECU.

<span id="page-16-0"></span>**[RS\_METH\_00080] The AUTOSAR methodology shall support the concept of im-**

Implicit Communication Behavior descriptions.

*Rationale:* Define Implicit Communication Behavior requirements in a top down design

<span id="page-16-1"></span>**[RS\_METH\_00083] The AUTOSAR methodology shall explain the description and**

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

be completed before commencing. *Rationale:* Usage of AUTOSAR templates in the development process

integrating a BSW module into an ECU.

tools as required by ISO 26262.

diagnostic aspects.

*Type:* valid

*Dependencies:* –

*Applies to:* CP

*Material:* –

*Type:* valid

*Dependencies:* – *Use Case:* – *Applies to:* CP

*Type:* valid

c*[\(RS\\_Main\\_00300,](#page-7-1) [RS\\_Main\\_00150\)](#page-7-9)*

approach

c*[\(RS\\_Main\\_00080,](#page-7-14) [RS\\_Main\\_00300\)](#page-7-1)*

**handling of Data Exchange Points** d

*Material:* [RS\_SWCT\_03065], [RS\_STDT\_00034]

**plicit communication behavior** d

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Supporting*

The methodology shall explain workflows for the development and the use of Data Exchange Points. E.g., it shall describe which artifacts are provided by AUTOSAR that support the development of profiles of Data Exchange Points that can be used to analyze potential tool interoperability issues or to configure

• AUTOSAR specifies the contents of artifacts for different steps in the

• A contract is established between producing and consuming AUTOSAR tools with respect to exchanged artifacts. The producing tool assures its adherence to a an agreed profile and the consuming tool specifies its

validation engines of AUTOSAR tools according to the described data

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Supporting Material:*

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00301\)](#page-7-15)*

*Type:* valid

*Applies to:* CP

c*[\(RS\\_Main\\_00301\)](#page-7-15)*

**tributed development process** d

*Dependencies:* [\[RS\\_METH\\_00083\]](#page-16-1)

<span id="page-17-1"></span>**2.2.2 Variant Handling Requirements**

**with different binding time.** d

*Type:* valid

18 of 26

exchange point.

methodology.

expectations using this profile.

product in a distributed development process. *Rationale:* Exchange of AUTOSAR artifacts in distributed development

*Use Case:* A (VFB) system description shall only contain relevant information for the

<span id="page-17-2"></span>**[RS\_METH\_00062] The methodology shall support configuration of parameters**

*Description:* The AUTOSAR methodology shall support system development with different

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

*Rationale:* Configuration of parameters can be performed in different process steps:

combinations of configuration classes.

pre-compile, link time, and post-build.

<span id="page-17-0"></span>**[RS\_METH\_00084] The AUTOSAR methodology shall relate templates to a dis-**

The AUTOSAR templates specify the language for describing an

AUTOSAR-based software or system. The methodology shall support the specification of a subset of the templates, which is used for a specific work

development of SW-Cs without the deployment to an ECU network yet.

*Rationale:* Tool interoperability *Dependencies:* [\[RS\\_METH\\_00084\]](#page-17-0)

OEM configuration of post-build data after a release from a Tier1 supplier. Handling information related to different configuration classes as separate

configuration items (units for version control).

<span id="page-18-0"></span>**[RS\_METH\_00074] The methodology shall specify binding times** d

which variation can be resolved.

*Rationale:* Need for a stable reference on Binding times.

variation will be resolved. *Rationale:* Need for clarification of methodology of variants.

values of variant selectors.

maintained.

variant.

*Description:* The AUTOSAR Methodology shall specify particular points in the workflow on

*Use Case:* During the development of an AUTOSAR System and ECU, specific variants

<span id="page-18-1"></span>**[RS\_METH\_00075] The methodology shall specify the tasks of resolving variant**

*Description:* The AUTOSAR Methodology shall specify particular tasks/activities in which

<span id="page-18-2"></span>**[RS\_METH\_00076] The methodology shall specify a work product for values of**

*Description:* AUTOSAR Methodology shall specify particular work products to maintain the

*Use Case:* The possible variants are known up front: they are created at a certain time and

— AUTOSAR CONFIDENTIAL —

owned as a work product, and finally consumed when the variant is selected.

Document ID 362: AUTOSAR\_RS\_Methodology

*Rationale:* This makes it clear where the values for variant selectors are stored and

need to be created, and eventual chosen, e.g pre-compile, or post-build.

If two software components provide the same interface in different variants of the system, a task is needed to select the one provider to resolve that system

*Dependencies:* –

*Applies to:* CP

*Material:* –

*Type:* valid

*Dependencies:* –

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00360\)](#page-8-3)*

*Type:* valid

*Dependencies:* –

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00360\)](#page-8-3)*

**variant selectors** d

*Type:* valid

*Dependencies:* –

19 of 26

*Use Case:*

*Supporting*

*Supporting*

d

c*[\(RS\\_Main\\_00080,](#page-7-14) [RS\\_Main\\_00360\)](#page-8-3)*

*Use Case:*

*Supporting*

*Applies to:* CP

*Material:* –

c*[\(RS\\_Main\\_00360\)](#page-8-3)*

<span id="page-19-1"></span>**2.3.1 Main Requirements**

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

<span id="page-19-0"></span>**2.3 Requirements for the Adaptive Platform**

applications.

c*[\(RS\\_Main\\_00150,](#page-7-9) [RS\\_Main\\_00060\)](#page-7-13)*

**stances of services of a system** d

machine.

<span id="page-19-4"></span>c*[\(RS\\_Main\\_00505,](#page-8-4) [RS\\_Main\\_00320\)](#page-7-16)*

This section specifies requirements, which are valid for the Adaptive Platform only.

<span id="page-19-2"></span>**[RS\_METH\_00201] The methodology shall explain how to design the services of**

The methodology shall explain how to describe services for service-oriented communication used in an Adaptive AUTOSAR system. The service interfaces

consist of methods, events and fields, which need to be specified.

*Rationale:* Consistent description of the information that is exchanged between

*Rationale:* Complete description of service instances within a system.

*Use Case:* Specify a service interface, which consists of three events and one method.

<span id="page-19-3"></span>**[RS\_METH\_00206] The methodology shall explain how to configure the in-**

*Use Case:* Define if service instances are required or provided as well as their search or offer criteria for service-oriented communication.

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

The methodology shall explain the necessary steps for the deployment of services. This starts with the configuration of the deployment of service interfaces for the chosen network binding. The methodology shall further describe how service instances are defined and configured for a specific

*Supporting*

**a system** d

*Description:*

*Supporting*

*Description:*

*Supporting*

**[RS\_METH\_00202] The methodology shall explain how to develop an Adaptive**

*Rationale:* Clear navigation with a description of possible development approaches for the

*Use Case:* Design a model of the software component with all necessary ports in order to

<span id="page-20-0"></span>**[RS\_METH\_00203] The methodology shall explain the high-level usage of the**

*Use Case:* The Application Manifest is used for describing all process related aspects of

<span id="page-20-1"></span>**[RS\_METH\_00207] The methodology shall explain how to develop Platform Soft-**

*Description:* The methodology shall explain how to develop the functional clusters for an

<span id="page-20-2"></span>**[RS\_METH\_00204] The methodology shall describe how to configure a machine**

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

*Use Case:* Development of the Execution and Communication Management of an

The manifest contains all necessary information that is needed in order to integrate applications onto the Adaptive Platform. The methodology shall explain how this information will be collected, for the machine, the service instances as well as for the application itself, and later on how the manifest will

implementing the Adaptive Application.

application developer.

use the service interfaces.

be used for configuration purposes. *Rationale:* Methodology consistency using the Manifest Specification

an executable.

Adaptive Platform. *Rationale:* Efficient development of Adaptive Platform.

Adaptive Platform.

An Adaptive Application is developed based on the service interfaces. The methodology shall describe the necessary activities for first designing and then

**Application** d

*Description:*

*Supporting*

*Description:*

*Supporting*

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

**Manifest Specification** d

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00503\)](#page-8-5)*

*Type:* valid

*Dependencies:* –

*Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00002\)](#page-7-17)*

**for the Adaptive Platform** d

*Supporting*

21 of 26

**ware for the Adaptive Platform** d

c*[\(RS\\_Main\\_00080,](#page-7-14) [RS\\_Main\\_00150\)](#page-7-9)*

The methodology shall describe the different steps for defining and configuring

independent of other development steps in order to ensure that software can be

A SW package is the smallest unit for deployment onto an Adaptive AUTOSAR Platform instance. The methodology shall describe the content of a SW

the machine so that software can be deployed on it. This step shall be

easily uploaded later without a new configuration of the machine.

*Rationale:* Deployment or updating of software without adapting machine configuration.

*Use Case:* Configuration of all ports and IP addresses on the machine for service-oriented

<span id="page-21-0"></span>**[RS\_METH\_00205] The methodology shall describe how to deploy software on**

package and how it is deployed on the Adaptive Platform. *Rationale:* Complete description of application development workflow until software is

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

*Type:* valid

*Dependencies:* – *Applies to:* AP

*Material:* –

**the Adaptive Platform** d

*Type:* valid

*Dependencies:* – *Applies to:* AP

*Material:* –

communication.

c*[\(RS\\_Main\\_00503,](#page-8-5) [RS\\_Main\\_00002\)](#page-7-17)*

deployed.

c*[\(RS\\_Main\\_00503,](#page-8-5) [RS\\_Main\\_00150\)](#page-7-9)*

*Use Case:* Downloading and deploying a software update.

*Description:*

*Supporting*

*Description:*

*Supporting*

<span id="page-22-0"></span>**3 Change History**

N/A

N/A

N/A

23 of 26

<span id="page-22-1"></span>**3.1 Change History FO 1.4.0**

<span id="page-22-2"></span>**3.1.1 Added Requirements in FO 1.4.0**

<span id="page-22-3"></span>**3.1.2 Changed Requirements in FO 1.4.0**

<span id="page-22-4"></span>**3.1.3 Deleted Requirements in FO 1.4.0**

<span id="page-22-5"></span>**3.2 Change History FO 1.3.0**

**Id Heading**

**Id Heading**

<span id="page-22-6"></span>**3.2.1 Added Requirements in FO 1.3.0**

plates

<span id="page-22-7"></span>**3.2.2 Changed Requirements in FO 1.3.0**

AUTOSAR platforms

AUTOSAR ECUs

OEMs and suppliers

system of the OEM

system of the supplier

[\[RS\\_METH\\_00066\]](#page-13-3) The methodology shall allow activities that reference tools

[\[RS\\_METH\\_00200\]](#page-10-1) The methodology shall support building a system consisting of several

[\[RS\\_METH\\_00208\]](#page-15-4) The methodology shall explain the high-level usage of the AUTOSAR tem-

**Table 3.1: Added Requirements in FO 1.3.0**

[\[RS\\_METH\\_00016\]](#page-10-0) The methodology shall support building a system of both AUTOSAR and Non-

[\[RS\\_METH\\_00077\]](#page-12-0) The methodology shall support different views on the SW-C structure by

[\[RS\\_METH\\_00078\]](#page-12-1) The methodology shall explain the typical usage of different views on the

[\[RS\\_METH\\_00079\]](#page-12-2) The methodology shall explain the typical usage of different views on the

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

[\[RS\\_METH\\_00006\]](#page-9-3) The methodology shall explain how to build an AUTOSAR system [\[RS\\_METH\\_00041\]](#page-9-4) The methodology shall support top-down and bottom-up approaches

[\[RS\\_METH\\_00032\]](#page-11-0) The methodology shall support different levels of abstractions

[\[RS\\_METH\\_00020\]](#page-11-1) The methodology shall support round-trip engineering

[\[RS\\_METH\\_00042\]](#page-14-0) The methodology shall incorporate the usage of industry standard tools [\[RS\\_METH\\_00056\]](#page-14-2) The AUTOSAR methodology shall not be bound to a particular life-cycle

[\[RS\\_METH\\_00015\]](#page-13-1) The methodology shall be independent of programming languages

[\[RS\\_METH\\_00201\]](#page-19-2) The methodology shall explain how to design the services of a system [\[RS\\_METH\\_00202\]](#page-19-4) The methodology shall explain how to develop an Adaptive Application [\[RS\\_METH\\_00203\]](#page-20-0) The methodology shall explain the high-level usage of the Manifest Specifica-

[\[RS\\_METH\\_00069\]](#page-15-0) It shall be possible to add precise and human readable documentation to each

[\[RS\\_METH\\_00084\]](#page-17-0) The AUTOSAR methodology shall relate templates to a distributed develop-

[\[RS\\_METH\\_00204\]](#page-20-2) The methodology shall describe how to configure a machine for the Adaptive

[\[RS\\_METH\\_00205\]](#page-21-0) The methodology shall describe how to deploy software on the Adaptive Plat-

[\[RS\\_METH\\_00206\]](#page-19-3) The methodology shall explain how to configure the instances of services of

[\[RS\\_METH\\_00207\]](#page-20-1) The methodology shall explain how to develop Platform Software for the

**Table 3.2: Changed Requirements in FO 1.3.0**

RS\_METH\_00017 Methodology shall clearly define what is standardized and what is not stan-

RS\_METH\_00002 Methodology shall explain the typical usage of SW-C template

RS\_METH\_00038 Methodology shall support the C programming language

RS\_METH\_00003 Methodology shall explain the typical usage of BSW Module Template RS\_METH\_00004 Methodology shall explain the typical usage of the ECU Configuration tem-

RS\_METH\_00005 Methodology shall explain the typical usage of the System Template RS\_METH\_00081 Methodology shall explain the typical usage of Safety Extensions

RS\_METH\_00082 Methodology shall explain the typical usage of Diagnostic Extract Template

RS\_METH\_00051 Work products shall have a reference(s) to metaclass(es) in the Autosar Meta-

RS\_METH\_00054 Work Products shall not have circular references with other work products

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

RS\_METH\_00052 It must be possible to avoid duplication of data in Work Products

RS\_METH\_00061 Methodology shall describe the change of existing work products RS\_METH\_00027 Methodology shall define unambiguous guidance terminology

model

tion

form

<span id="page-23-0"></span>**3.2.3 Deleted Requirements in FO 1.3.0**

**Id Heading**

Platform

a system

dardized

plate

RS\_METH\_00021 Methodology shall define Activities RS\_METH\_00043 Activities shall have a purpose

RS\_METH\_00048 Activities shall include roles

model

RS\_METH\_00028 Methodology shall define Roles RS\_METH\_00064 Roles shall have a description RS\_METH\_00009 Methodology should be modeled

24 of 26

RS\_METH\_00046 Activities shall have input work products RS\_METH\_00047 Activities shall have output work products

RS\_METH\_00025 Methodology shall define Work products RS\_METH\_00050 Work products shall have a description

Adaptive Platform

work product

ment process

[\[RS\\_METH\\_00033\]](#page-15-3) The methodology should support the VFB concept

RS\_METH\_00010 Methodology should define rules to translate methodology model into a doc-

RS\_METH\_00067 Methodology document shall include hyperlinks between Activities, Roles,

**Table 3.3: Deleted Requirements in FO 1.3.0**

RS\_METH\_00057 AUTOSAR methodology shall support traceability to external artifacts

Work Products, and Guidance

[\[RS\\_METH\\_00006\]](#page-9-3) Methodology shall explain how Autosar system is built [\[RS\\_METH\\_00041\]](#page-9-4) Methodology shall support Bottom/Up Approach

[\[RS\\_METH\\_00032\]](#page-11-0) The methodology shall respect the different levels of abstractions

[\[RS\\_METH\\_00015\]](#page-13-1) Methodology shall be independent of programming language [\[RS\\_METH\\_00066\]](#page-13-3) Methodology shall support activities that reference tools

[\[RS\\_METH\\_00042\]](#page-14-0) Methodology shall incorporate the usage of industry standard tools [\[RS\\_METH\\_00056\]](#page-14-2) AUTOSAR methodology shall not be bound to a particular lifecycle model

[\[RS\\_METH\\_00077\]](#page-12-0) Methodology shall explain the typical interaction between OEMs and suppli-

[\[RS\\_METH\\_00078\]](#page-12-1) Methodology shall explain the typical usage of different views on the system

[\[RS\\_METH\\_00079\]](#page-12-2) Methodology shall explain the typical usage of different views on the system

[\[RS\\_METH\\_00084\]](#page-17-0) AUTOSAR methodology shall relate templates to a distributed development

**Table 3.4: Changed Requirements in FO 1.2.0**

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology

ument

<span id="page-24-0"></span>**3.3 Change History FO 1.2.0**

N/A

N/A

25 of 26

<span id="page-24-1"></span>**3.3.1 Added Requirements in FO 1.2.0**

<span id="page-24-2"></span>**3.3.2 Changed Requirements in FO 1.2.0**

[\[RS\\_METH\\_00018\]](#page-10-2) Methodology shall be modular

ers

[\[RS\\_METH\\_00020\]](#page-11-1) Methodology shall support iterations

of the OEM

process

<span id="page-24-3"></span>**3.3.3 Deleted Requirements in FO 1.2.0**

<span id="page-24-4"></span>**3.4 Change History FO 1.1.0**

**Id Heading**

<span id="page-24-5"></span>**3.4.1 Added Requirements in FO 1.1.0**

of the Supplier

**Id Heading**

[\[RS\\_METH\\_00201\]](#page-19-2) Methodology shall explain how to design the services of a system [\[RS\\_METH\\_00202\]](#page-19-4) Methodology shall explain how to develop an Adaptive Application

form

system

Platform

<span id="page-25-0"></span>**3.4.2 Changed Requirements in FO 1.1.0**

<span id="page-25-1"></span>**3.4.3 Deleted Requirements in FO 1.1.0**

N/A

N/A

26 of 26

[\[RS\\_METH\\_00203\]](#page-20-0) Methodology shall explain the high-level usage of the Manifest Specification [\[RS\\_METH\\_00204\]](#page-20-2) Methodology shall describe how to configure a machine for the Adaptive Plat-

[\[RS\\_METH\\_00205\]](#page-21-0) Methodology shall describe how to deploy software on the Adaptive Platform [\[RS\\_METH\\_00206\]](#page-19-3) Methodology shall explain how to configure the instances of services of a

[\[RS\\_METH\\_00207\]](#page-20-1) Methodology shall explain how to develop Platform Software for the Adaptive

**Table 3.5: Added Requirements in FO 1.1.0**

— AUTOSAR CONFIDENTIAL —

Document ID 362: AUTOSAR\_RS\_Methodology