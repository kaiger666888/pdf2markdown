for Classic and Adaptive Platform

• No content changes

• Editorial changes

• No content changes

Final to published

• No content changes

• No content changes

"Foundation" finalized

Platform only added

• Changed Document Status from

• scope of some requirements extended (from CP to CP+AP)

• Migration of the Classic Platform

• Enhanced quality of requirements • New requirement added which applies to both platforms • New requirement for Classic

requirements document to standard

**Document Title** Requirements on Methodology

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

**Document Identification No** 362

requirements and requirements

• – Migration of document to standard

Classic Platform incorporated which apply to Adaptive Platform as well • New requirements for Adaptive

• Only those requirements from

• Enhanced formal quality of

tracing

2 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

"Foundation" –

Platform added

2017-10-27 1.2.0

2017-03-31 1.1.0

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Methodology Requirements](#page-11-0) 12

[2.1 General Requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.1 Main Requirements](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12 [\[RS\\_METH\\_00006\] The methodology shall explain how to build an](#page-11-3)

[\[RS\\_METH\\_00041\] The methodology shall support top-down and](#page-11-4)

[\[RS\\_METH\\_00016\] The methodology shall support building a sys-](#page-12-0)

[\[RS\\_METH\\_00200\] The methodology shall support building a sys-](#page-12-1)

[\[RS\\_METH\\_00208\] The methodology shall support the data ex-](#page-13-0)

[\[RS\\_METH\\_00032\] The methodology shall support different ab-](#page-13-2)

[\[RS\\_METH\\_00020\] The methodology shall support round-trip en-](#page-14-0)

[\[RS\\_METH\\_00077\] The methodology shall support different views](#page-14-1)

[\[RS\\_METH\\_00078\] The methodology shall explain the typical us-](#page-15-0)

[\[RS\\_METH\\_00079\] The methodology shall explain the typical us-](#page-15-1)

[2.1.2 Programming Language](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [\[RS\\_METH\\_00015\] The methodology shall be independent of pro-](#page-16-1)

[2.1.3 Activities](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [\[RS\\_METH\\_00066\] The methodology shall allow activities that ref-](#page-16-3)

[\[RS\\_METH\\_00042\] The methodology shall incorporate the usage](#page-17-0)

[2.1.4 Process Requirements](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [\[RS\\_METH\\_00056\] The AUTOSAR methodology shall not be](#page-17-2)

[\[RS\\_METH\\_00069\] It shall be possible to add precise and human](#page-18-0)

[2.1.5 Variant Handling Requirements](#page-18-1) . . . . . . . . . . . . . . . . . 19

4 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

[\[RS\\_METH\\_00018\] The methodology shall be modular](#page-13-1) . . . . . . 14

[AUTOSAR system](#page-11-3) . . . . . . . . . . . . . . . . . . . 12

[bottom-up approaches](#page-11-4) . . . . . . . . . . . . . . . . . 12

[tem of both AUTOSAR and Non-AUTOSAR](#page-12-0) ECUs . . 13

[tem consisting of several AUTOSAR platforms](#page-12-1) . . . 13

[change between different stakeholders](#page-13-0) . . . . . . . . 14

[straction levels](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14

[gineering](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15

[on the SW-C structure by](#page-14-1) OEMs and suppliers . . . . 15

[age of different views on the system of the](#page-15-0) OEM . . . 16

[age of different views on the system of the supplier](#page-15-1) . 16

[gramming languages](#page-16-1) . . . . . . . . . . . . . . . . . . 17

[erence tools](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . 17

[of industry standard tools](#page-17-0) . . . . . . . . . . . . . . . 18

[bound to a particular life-cycle model](#page-17-2) . . . . . . . . . 18

[readable documentation to each work product](#page-18-0) . . . . 19

[1.1 Document Conventions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Abbreviations](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Requirements Tracing](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

[of parameters with different binding time.](#page-18-2) . . . . . . . 19

[solving variant](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20

[for values of variant selectors](#page-19-2) . . . . . . . . . . . . . 20

[cept](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[concept of implicit communication behavior](#page-20-3) . . . . . 21

[description and handling of Data Exchange Points](#page-21-0) . 22

[plates to a distributed development process](#page-21-1) . . . . . 22

[the services of a system](#page-22-2) . . . . . . . . . . . . . . . . 23

[ure the instances of services of a system](#page-22-3) . . . . . . 23

[an Adaptive Application](#page-23-0) . . . . . . . . . . . . . . . . 24

[usage of the Manifest Specification](#page-23-1) . . . . . . . . . . 24

[Platform Software for the Adaptive Platform](#page-24-0) . . . . . 25

[ure a machine for the Adaptive Platform](#page-24-1) . . . . . . . 25

[software on the Adaptive Platform](#page-24-2) . . . . . . . . . . 25

[\[RS\\_METH\\_00062\] The methodology shall support configuration](#page-18-2)

[\[RS\\_METH\\_00075\] The methodology shall specify the tasks of re-](#page-19-1)

[\[RS\\_METH\\_00076\] The methodology shall specify a work product](#page-19-2)

[\[RS\\_METH\\_00080\] The AUTOSAR methodology shall support the](#page-20-3)

[\[RS\\_METH\\_00083\] The AUTOSAR methodology shall explain the](#page-21-0)

[\[RS\\_METH\\_00084\] The AUTOSAR methodology shall relate tem-](#page-21-1)

[\[RS\\_METH\\_00206\] The methodology shall explain how to config-](#page-22-3)

[\[RS\\_METH\\_00202\] The methodology shall explain how to develop](#page-23-0)

[\[RS\\_METH\\_00203\] The methodology shall explain the high-level](#page-23-1)

[\[RS\\_METH\\_00207\] The methodology shall explain how to develop](#page-24-0)

[\[RS\\_METH\\_00204\] The methodology shall describe how to config-](#page-24-1)

[\[RS\\_METH\\_00205\] The methodology shall describe how to deploy](#page-24-2)

[3 Change History](#page-26-0) 27

5 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

[3.1 Change History FO 21-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.1.1 Added Traceables in R21-11](#page-26-2) . . . . . . . . . . . . . . . . . . 27 [3.1.2 Changed Traceables in R21-11](#page-26-3) . . . . . . . . . . . . . . . . . 27 [3.1.3 Deleted Traceables in R21-11](#page-26-4) . . . . . . . . . . . . . . . . . 27 [3.2 Change History FO 20-11](#page-26-5) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.2.1 Added Requirements in R20-11](#page-26-6) . . . . . . . . . . . . . . . . 27 [3.2.2 Changed Requirements in R20-11](#page-26-7) . . . . . . . . . . . . . . . 27 [3.2.3 Deleted Requirements in R20-11](#page-26-8) . . . . . . . . . . . . . . . . 27 [3.3 Change History FO 19-11](#page-26-9) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.3.1 Added Requirements in R19-11](#page-26-10) . . . . . . . . . . . . . . . . 27 [3.3.2 Changed Requirements in R19-11](#page-27-0) . . . . . . . . . . . . . . . 28

[2.3 Requirements for the Adaptive Platform](#page-22-0) . . . . . . . . . . . . . . . . . 23 [2.3.1 Main Requirements](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23 [\[RS\\_METH\\_00201\] The methodology shall explain how to design](#page-22-2)

[2.2 Requirements for the Classic Platform](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [2.2.1 General Requirements](#page-20-1) . . . . . . . . . . . . . . . . . . . . . 21 [\[RS\\_METH\\_00033\] The methodology should support the](#page-20-2) VFB con-

[\[RS\\_METH\\_00074\] The methodology shall specify binding times](#page-19-0) . 20

[3.3.3 Deleted Requirements in R19-11](#page-27-1) . . . . . . . . . . . . . . . . 28 [3.4 Change History FO 1.5.1](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.4.1 Added Requirements in 1.5.1](#page-27-3) . . . . . . . . . . . . . . . . . . 28 [3.4.2 Changed Requirements in 1.5.1](#page-27-4) . . . . . . . . . . . . . . . . 28 [3.4.3 Deleted Requirements in 1.5.1](#page-27-5) . . . . . . . . . . . . . . . . . 28 [3.5 Change History FO 1.5.0](#page-27-6) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.5.1 Added Requirements in FO 1.5.0](#page-27-7) . . . . . . . . . . . . . . . . 28 [3.5.2 Changed Requirements in FO 1.5.0](#page-27-8) . . . . . . . . . . . . . . 28 [3.5.3 Deleted Requirements in FO 1.5.0](#page-28-0) . . . . . . . . . . . . . . . 29 [3.6 Change History FO 1.4.0](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.6.1 Added Requirements in FO 1.4.0](#page-28-2) . . . . . . . . . . . . . . . . 29 [3.6.2 Changed Requirements in FO 1.4.0](#page-28-3) . . . . . . . . . . . . . . 29 [3.6.3 Deleted Requirements in FO 1.4.0](#page-28-4) . . . . . . . . . . . . . . . 29 [3.7 Change History FO 1.3.0](#page-28-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.7.1 Added Requirements in FO 1.3.0](#page-28-6) . . . . . . . . . . . . . . . . 29 [3.7.2 Changed Requirements in FO 1.3.0](#page-28-7) . . . . . . . . . . . . . . 29 [3.7.3 Deleted Requirements in FO 1.3.0](#page-29-0) . . . . . . . . . . . . . . . 30 [3.8 Change History FO 1.2.0](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.8.1 Added Requirements in FO 1.2.0](#page-30-1) . . . . . . . . . . . . . . . . 31 [3.8.2 Changed Requirements in FO 1.2.0](#page-30-2) . . . . . . . . . . . . . . 31 [3.8.3 Deleted Requirements in FO 1.2.0](#page-31-0) . . . . . . . . . . . . . . . 32 [3.9 Change History FO 1.1.0](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.9.1 Added Requirements in FO 1.1.0](#page-31-2) . . . . . . . . . . . . . . . . 32 [3.9.2 Changed Requirements in FO 1.1.0](#page-31-3) . . . . . . . . . . . . . . 32 [3.9.3 Deleted Requirements in FO 1.1.0](#page-31-4) . . . . . . . . . . . . . . . 32

6 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

**References**

<span id="page-6-1"></span>[2] Glossary

<span id="page-6-0"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-6-2"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

7 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

This document defines the requirements needed to specify the AUTOSAR methodol-

The document is structured into several sections with general requirements for the AUTOSAR methodology, see section [2.1,](#page-11-1) as well as dedicated requirements for the

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The following table contains a list of abbreviations used in the scope of this document

Foundation The AUTOSAR Foundation contains the standard artifacts that

Machine A Machine is a single instantiation of an AP stack (and is not

5

8 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-7-5"></span>are cross platform, see also [\[2\]](#page-6-1).

(in CP context often used as synonym for a single instantiation

along with the spelled-out meaning of each of the abbreviations.

AUTOSAR Automotive Open System Architecture

of a CP stack)

applicable for CP)

<span id="page-7-9"></span>SIL Safety Integrity Level (IEC61508 definition)

<span id="page-7-8"></span>OEM Original Equipment Manufacturer

Electronic Control Unit

<span id="page-7-4"></span>AP AUTOSAR Adaptive Platform

<span id="page-7-3"></span>CP AUTOSAR Classic Platform

FO see [Foundation](#page-7-5)

<span id="page-7-10"></span>RTE Runtime Environment

<span id="page-7-6"></span>SWC Software Component

Classic Platform ([CP](#page-7-3)) in section [2.2](#page-20-0) and Adaptive Platform ([AP](#page-7-4)) in section [2.3.](#page-22-0)

<span id="page-7-0"></span>**1 Introduction**

<span id="page-7-1"></span>**1.1 Document Conventions**

ogy.

([\[1\]](#page-6-0)).

<span id="page-7-7"></span>ECU

Traceability ([\[1\]](#page-6-0)).

<span id="page-7-2"></span>**1.2 Abbreviations**

*Abbreviation Meaning*

4

**Table 1.1: Abbreviations used in the scope of this Document**

9 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Abbreviation Meaning*

<span id="page-8-0"></span>VFB Virtual Functional Bus

The following table references the requirements specified in [\[3\]](#page-6-2) and links to the fulfill-

**Requirement Description Satisfied by**

interface for communication between Applications

component model for Application Software

communication mechanisms for applications

reallocation of AUTOSAR Application Software

software systems deployed to Adaptive and / or

interoperability with non-AUTOSAR software

predefinition of typical roles and activities

support work-share in large inter and intra

to support work-share in large inter- and intra-company development groups

<span id="page-9-9"></span>**[RS\_Main\_00330]** No description [\[RS\\_METH\\_00032\]](#page-13-2)

10 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-9-10"></span>**[RS\_Main\_00220]** No description [\[RS\\_METH\\_00015\]](#page-16-1)

<span id="page-9-12"></span>**[RS\_Main\_00290]** No description [\[RS\\_METH\\_00069\]](#page-18-0)

high performance computing platforms

<span id="page-9-17"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a software platform for

<span id="page-9-6"></span>**[RS\_Main\_00030]** AUTOSAR shall support development processes for safety related systems

<span id="page-9-14"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-9-13"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means to describe a

<span id="page-9-7"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an abstraction from

<span id="page-9-8"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-9-5"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-9-4"></span>**[RS\_Main\_00161]** AUTOSAR shall provide a unified way to describe

<span id="page-9-1"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data exchange formats to

company development groups

<span id="page-9-15"></span>**[RS\_Main\_00301]** AUTOSAR shall specify profiles for data exchange

<span id="page-9-2"></span>**[RS\_Main\_00310]** AUTOSAR shall support hierarchical Application Software design methods

<span id="page-9-16"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats to specify system

development

Classic platforms

<span id="page-9-11"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall provide a

<span id="page-9-3"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

hardware

<span id="page-9-0"></span>**1.3 Requirements Tracing**

ments of these.

Adaptive Platform AUTOSAR FO R21-11

[\[RS\\_METH\\_00204\]](#page-24-1) [\[RS\\_METH\\_00207\]](#page-24-0)

[\[RS\\_METH\\_00018\]](#page-13-1) [\[RS\\_METH\\_00069\]](#page-18-0)

[\[RS\\_METH\\_00033\]](#page-20-2) [\[RS\\_METH\\_00201\]](#page-22-2)

[\[RS\\_METH\\_00062\]](#page-18-2) [\[RS\\_METH\\_00080\]](#page-20-3) [\[RS\\_METH\\_00202\]](#page-23-0)

[\[RS\\_METH\\_00032\]](#page-13-2) [\[RS\\_METH\\_00033\]](#page-20-2)

[\[RS\\_METH\\_00032\]](#page-13-2) [\[RS\\_METH\\_00033\]](#page-20-2)

[\[RS\\_METH\\_00033\]](#page-20-2) [\[RS\\_METH\\_00078\]](#page-15-0) [\[RS\\_METH\\_00079\]](#page-15-1) [\[RS\\_METH\\_00201\]](#page-22-2) [\[RS\\_METH\\_00202\]](#page-23-0) [\[RS\\_METH\\_00205\]](#page-24-2) [\[RS\\_METH\\_00208\]](#page-13-0)

[\[RS\\_METH\\_00200\]](#page-12-1)

[\[RS\\_METH\\_00016\]](#page-12-0) [\[RS\\_METH\\_00018\]](#page-13-1)

[\[RS\\_METH\\_00042\]](#page-17-0) [\[RS\\_METH\\_00066\]](#page-16-3)

[\[RS\\_METH\\_00006\]](#page-11-3) [\[RS\\_METH\\_00018\]](#page-13-1) [\[RS\\_METH\\_00020\]](#page-14-0) [\[RS\\_METH\\_00033\]](#page-20-2) [\[RS\\_METH\\_00069\]](#page-18-0) [\[RS\\_METH\\_00077\]](#page-14-1) [\[RS\\_METH\\_00078\]](#page-15-0) [\[RS\\_METH\\_00079\]](#page-15-1) [\[RS\\_METH\\_00080\]](#page-20-3) [\[RS\\_METH\\_00208\]](#page-13-0)

[\[RS\\_METH\\_00083\]](#page-21-0) [\[RS\\_METH\\_00084\]](#page-21-1)

[\[RS\\_METH\\_00041\]](#page-11-4)

[\[RS\\_METH\\_00206\]](#page-22-3)

<span id="page-10-0"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall be analyzable and

<span id="page-10-1"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

<span id="page-10-5"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-10-2"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the stages of a software

architecture

support according methods to demonstrate the achievement of safety related properties

<span id="page-10-3"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management [\[RS\\_METH\\_00062\]](#page-18-2)

<span id="page-10-4"></span>**[RS\_Main\_00505]** No description [\[RS\\_METH\\_00206\]](#page-22-3)

system development in a formal model description

11 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

Adaptive Platform AUTOSAR FO R21-11

[\[RS\\_METH\\_00041\]](#page-11-4)

[\[RS\\_METH\\_00074\]](#page-19-0) [\[RS\\_METH\\_00075\]](#page-19-1) [\[RS\\_METH\\_00076\]](#page-19-2)

[\[RS\\_METH\\_00032\]](#page-13-2) [\[RS\\_METH\\_00033\]](#page-20-2)

[\[RS\\_METH\\_00203\]](#page-23-1) [\[RS\\_METH\\_00204\]](#page-24-1) [\[RS\\_METH\\_00205\]](#page-24-2)

[\[RS\\_METH\\_00056\]](#page-17-2)

<span id="page-11-0"></span>**2 Methodology Requirements**

<span id="page-11-1"></span>**2.1 General Requirements**

<span id="page-11-2"></span>**2.1.1 Main Requirements**

forms.

**system** d

*Description:*

*Use Case:*

*Supporting Material:*

**proaches** d

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00300\)](#page-9-1)*

–

This chapter provides the definition of the requirements.

This sections specifies the general requirements, which are mainly valid for both plat-

<span id="page-11-3"></span>**[RS\_METH\_00006] The methodology shall explain how to build an AUTOSAR**

organization efficiently apply AUTOSAR.

*Rationale:* A strong methodology is necessary to effectively manage building a large

<span id="page-11-4"></span>**[RS\_METH\_00041] The methodology shall support top-down and bottom-up ap-**

12 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

classic and adaptive platforms.

build an AUTOSAR system include: • [SWC](#page-7-6) implementation

> • [ECU](#page-7-7) integration • System integration

system.

The methodology shall explain how to build an AUTOSAR system using the activities and work products. It should be like a user manual to help an

In particular, the methodology shall explain how to build a system consisting of

An engineer would like to complete an activity and would like to know what inputs are needed, guidance should be used, etc. Typical use cases involved to

The methodology shall support both top-down and bottom-up approaches. In the top-down approach, all constraints on the application software and their

In the bottom-up approach, all constraints coming from the hardware [\(](#page-7-7)

If in a given vehicle architecture, a new [ECU](#page-7-7) is added or an existing [ECU](#page-7-7) is replaced with a new one, all the new or modified resources from the [ECU](#page-7-7) need

[ECU](#page-7-7)s/sensors/actuators) should be taken into account.

*Rationale:* To improve the integration phases, and to master the complexity in embedded

to be included into the system configuration during integration.

<span id="page-12-0"></span>**[RS\_METH\_00016] The methodology shall support building a system of both**

*Description:* The methodology shall support building a system of AUTOSAR compliant [ECU](#page-7-7)<sup>s</sup>

<span id="page-12-1"></span>**[RS\_METH\_00200] The methodology shall support building a system consisting**

*Use Case:* The communication description between machines (or [ECU](#page-7-7)s) based on classic

13 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Description:* The methodology shall support building a system consisting of several

*Rationale:* The design of a complete vehicle system shall be supported.

and adaptive AUTOSAR platforms.

*Use Case:* Legacy [ECU](#page-7-7)s and LIN slaves need to interoperate with AUTOSAR [ECU](#page-7-7)s.

and non-AUTOSAR compliant [ECU](#page-7-7)s. *Rationale:* The design of a complete vehicle system shall be supported.

distribution on [ECU](#page-7-7)s shall be considered.

real time distributed systems

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Dependencies:* –

c*[\(RS\\_Main\\_00190\)](#page-9-3)*

*Dependencies:* –

c*[\(RS\\_Main\\_00161\)](#page-9-4)*

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

–

c*[\(RS\\_Main\\_00310,](#page-9-2) [RS\\_Main\\_00350\)](#page-10-0)*

**AUTOSAR and Non-AUTOSAR [ECU](#page-7-7)s** d

–

**of several AUTOSAR platforms** d

–

AUTOSAR platforms.

<span id="page-13-0"></span>**[RS\_METH\_00208] The methodology shall support the data exchange between**

*Use Case:* An [OEM](#page-7-8) provides a software interface description and network communication

and network communication.

<span id="page-13-1"></span>**[RS\_METH\_00018] The methodology shall be modular** d

integrating with legacy tools and processes.

to allow migration of current processes.

from the beginning of the methodology.

to comply with CMMI processes and/or [SIL](#page-7-9)-3.

their current processes.

c*[\(RS\\_Main\\_00190,](#page-9-3) [RS\\_Main\\_00300,](#page-9-1) [RS\\_Main\\_00030\)](#page-9-6)*

[ECU](#page-7-7) level.

–

*Rationale:* Usage of AUTOSAR templates in the development process

AUTOSAR shall define an exchange format for data exchange between different stakeholders during the development of AUTOSAR-based vehicles. The exchange format shall cover the description of software, network topology

description and delivers it to a supplier for the development and integration.

Utilize process components. Subprocesses shall be complete and testable on their own to allow the usage of certain portions of the methodology while still

It is easier to manage modifications, encapsulates ripple effect due to changes

It should be possible to start from an intermediate activity and not necessarily

A modular methodology facilitates organizations to migrate from or merge with

A modular methodology allows organizations to insert intermediate activities such as quality gates, or other inspections, as well as collect metrics necessary

An organization is planning to introduce an AUTOSAR [ECU](#page-7-7) into their existing architecture, but is not planning to use the System Template and their

respective activities and work products. Rather they plan to begin directly at the

It is easier to understand and verify all portions of the methodology.

It is easier to utilize both legacy and AUTOSAR activities.

<span id="page-13-2"></span>**[RS\_METH\_00032] The methodology shall support different abstraction levels** d

14 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

**different stakeholders** d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Dependencies:* –

*AppliesTo:* CP, AP

–

c*[\(RS\\_Main\\_00300,](#page-9-1) [RS\\_Main\\_00150\)](#page-9-5)*

The methodology shall support different views for the development of an AUTOSAR system. This corresponds to the typical domains and parties, which

AUTOSAR is using several abstraction levels to describe the information exchanged between the different players. In an early phase for instance only the "Virtual Functional Bus" is used, whereas in later development phases we

handle real implementations of the [SWC](#page-7-6) deployed to several [ECU](#page-7-7)s.

are involved in the system development.

c*[\(RS\\_Main\\_00130,](#page-9-7) [RS\\_Main\\_00140,](#page-9-8) [RS\\_Main\\_00330,](#page-9-9) [RS\\_Main\\_00400\)](#page-10-1)*

<span id="page-14-0"></span>**[RS\_METH\_00020] The methodology shall support round-trip engineering** d

contradicting changes are made in the iteration).

*Description:* The methodology shall support round-trip engineering. This implies that several

<span id="page-14-1"></span>**[RS\_METH\_00077] The methodology shall support different views on the SW-C**

5

15 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

where the [OEM](#page-7-8) and the supplier have different views on the SW-C structure.

*Description:* The methodology shall support the interaction between [OEM](#page-7-8) and supplier,

*Rationale:* Possibility for the supplier to adapt SW-C structure.

iteration loops might be necessary in order to finalize a task or work product.

Automotive systems are typically developed in several sample phases (A, B, C, etc). A single Software Component is updated in a AUTOSAR System. The updated [ECU](#page-7-7) Extract still matches the existing [ECU](#page-7-7) Configuration (as long as no

real time distributed systems.

*Rationale:* To improve the integration phases and to master the complexity in embedded

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00300\)](#page-9-1)*

*Dependencies:* –

–

**structure by [OEM](#page-7-8)s and suppliers** d

*Use Case:*

*Supporting Material:*

–

*Rationale:* Meet AUTOSAR Quality requirements.

4

<span id="page-15-0"></span>**[RS\_METH\_00078] The methodology shall explain the typical usage of different**

<span id="page-15-1"></span>**[RS\_METH\_00079] The methodology shall explain the typical usage of different**

*Description:* The methodology shall support use cases of the supplier where the supplier

5

16 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Rationale:* Methodology consistency in the software system development approach

has different views on the system.

*Description:* The methodology shall support use cases of the [OEM](#page-7-8), where the [OEM](#page-7-8) has

*Rationale:* Methodology consistency in the software system development approach

topological view using appropriate mappings.

different views on the system.

The [OEM](#page-7-8) hands over the initial System Extract to the supplier as a formal requirements specification. The supplier extends and refactors this System

In the next development cycle the [OEM](#page-7-8) hands over an updated System Extract to the supplier. Thereafter the supplier has to update his System Extract structure based on the updates made by the [OEM](#page-7-8). The amount of changes on the supplier side shall be limited to the changes caused by [OEM](#page-7-8) updates.

An [OEM](#page-7-8) might structure the AUTOSAR software components from a functional

point of view. However, for the concrete vehicle development project a topological view of structure of SW-Cs is needed. For better handling during the life-cycle, the SW-Cs from the functional decomposition are mapped to the

*Use Case:*

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00300\)](#page-9-1)*

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Dependencies:* –

–

c*[\(RS\\_Main\\_00300,](#page-9-1) [RS\\_Main\\_00150\)](#page-9-5)*

**views on the system of the supplier** d

*Use Case:*

*Supporting Material:*

Extract.

–

**views on the system of the [OEM](#page-7-8)** d

4

descriptions representing different releases.

therefore needs to map the system descriptions.

The supplier needs to map different views of the system, e.g.

map the requirement-views of the [OEM](#page-7-8)s to his solution view.

<span id="page-16-1"></span>**[RS\_METH\_00015] The methodology shall be independent of programming lan-**

The methodology shall be independent of programming languages by providing

programming language, these sections shall be explicitly noted and be modular such that the overall methodology can be tailored to accommodate other

By appropriately structuring the methodology to support existing and emerging programming languages, the methodology can be consistently and successfully

generic solutions. For portions that are necessarily dependent on the

An [ECU](#page-7-7) built for a particular microcontroller is explicitly optimized for programming language ABC. The methodology explains when and how to specify and to select the implementation of the software components

compatible with the required programming language.

<span id="page-16-3"></span>**[RS\_METH\_00066] The methodology shall allow activities that reference tools** d

17 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

a) the supplier already has an existing software architecture. Via software sharing some of the components are substituted by the ones delivered by the

c) The supplier develops one [ECU](#page-7-7) for different [OEM](#page-7-8)s and therefore needs to

b) The supplier needs to formally describe changes between system

d) The supplier realizes the [OEM](#page-7-8)s definition for one [ECU](#page-7-7) by 2 [ECU](#page-7-7)s and

*Use Case:*

*Supporting Material:*

**guages** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00220\)](#page-9-10)*

<span id="page-16-2"></span>**2.1.3 Activities**

–

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

[OEM](#page-7-8).

–

c*[\(RS\\_Main\\_00300,](#page-9-1) [RS\\_Main\\_00150\)](#page-9-5)*

programming languages.

applied across an entire vehicle.

<span id="page-16-0"></span>**2.1.2 Programming Language**

*Description:* Activities may reference tools that help to complete the activity. The

interoperability of AUTOSAR tools.

tool and a compiler.

tools already exist.

*Use Case:* Compilers are industry standard tools.

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00250\)](#page-9-11)*

**standard tools** d

*Dependencies:* –

c*[\(RS\\_Main\\_00250\)](#page-9-11)*

**lar life-cycle model** d

*Description:*

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

–

<span id="page-17-1"></span>**2.1.4 Process Requirements**

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

–

activity.

methodology shall describe these types of tools and when they are used.

By defining which tools are needed, the performers of the activity can ensure that all tools have been sourced and installed prior to the beginning of the

As well, the implementers of tools that are AUTOSAR specific, have a clear understanding of what activities their tool should support and know what the input and output work products are available. This will help to ensure

*Use Case:* For the Classic Platform, the activity "Generate [RTE](#page-7-10)" requires an [RTE](#page-7-10) generator

<span id="page-17-0"></span>**[RS\_METH\_00042] The methodology shall incorporate the usage of industry**

*Rationale:* AUTOSAR should not require the use of particular tools when industry standard

<span id="page-17-2"></span>**[RS\_METH\_00056] The AUTOSAR methodology shall not be bound to a particu-**

5

18 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

development process they are executed.

The AUTOSAR methodology shall not be bound to a particular life-cycle model. Activities must be independent with respect to the time and phase of the

*Description:* Where industry standard tools, such as compilers and linkers exist, the

methodology shall incorporate them.

4

<span id="page-18-0"></span>**[RS\_METH\_00069] It shall be possible to add precise and human readable docu-**

<span id="page-18-2"></span>**[RS\_METH\_00062] The methodology shall support configuration of parameters**

*Rationale:* The configuration of parameters can be performed in different process steps at

5

19 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Description:* The AUTOSAR methodology shall allow system development with variant

generated prior to the creation of test cases.

work product or uniquely referred.

safety standards.

c*[\(RS\\_Main\\_00030,](#page-9-6) [RS\\_Main\\_00290,](#page-9-12) [RS\\_Main\\_00300\)](#page-9-1)*

handling support.

different times.

explanation.

–

<span id="page-18-1"></span>**2.1.5 Variant Handling Requirements**

**with different binding time.** d

*Dependencies:* –

Unified Process.

Connection to company specific life-cycle model: The methodology shall enable the use of different life-cycle models such as e.g. V-Model, Rational

If e.g. extreme programming is used, the test cases are created prior to the implementation. For most other development processes, the implementation is

The methodology shall allow that precise and human readable documentation be added to each work product. This documentation shall be either part of the

This is necessary in order to document design decisions or restrictions, which cannot obviously be deduced from the formal content, e.g. from names. Such documentation will increase the traceability which is demanded by quality or

Choosing a redundancy mechanism, e.g. in the configuration for a NVRAM data block, may be related to a safety requirement. This may need verbal

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00507\)](#page-10-2)*

–

**mentation to each work product** d

4

*Description:* The AUTOSAR Methodology shall specify particular points in the workflow on

*Use Case:* During the development of an AUTOSAR System and [ECU](#page-7-7), specific variants

<span id="page-19-1"></span>**[RS\_METH\_00075] The methodology shall specify the tasks of resolving variant**

<span id="page-19-2"></span>**[RS\_METH\_00076] The methodology shall specify a work product for values of**

20 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Description:* The AUTOSAR Methodology shall specify particular tasks/activities in which

need to be created, and eventual chosen, e.g pre-compile, or post-build.

If two software components provide the same interface in different variants of the system, a task is needed to select the one provider to resolve that system

<span id="page-19-0"></span>**[RS\_METH\_00074] The methodology shall specify binding times** d

which variation can be resolved.

*Rationale:* Need for a stable reference on Binding times.

variation will be resolved. *Rationale:* Need for clarification of methodology of variants.

[OEM](#page-7-8) configuration of (post-build) data after a release from a Tier 1 supplier. Handling information related to different configuration items (units for version

*Use Case:*

*Supporting Material:*

*AppliesTo:* CP, AP

*Dependencies:* –

c*[\(RS\\_Main\\_00360\)](#page-10-3)*

*Dependencies:* –

c*[\(RS\\_Main\\_00360\)](#page-10-3)*

**variant selectors** d

*AppliesTo:* CP, AP

*Use Case:*

*Supporting Material:*

*Supporting Material:*

d

*AppliesTo:* CP, AP

control).

–

c*[\(RS\\_Main\\_00080,](#page-9-13) [RS\\_Main\\_00360\)](#page-10-3)*

–

variant.

–

*Description:* AUTOSAR Methodology shall specify particular work products to maintain the

*Use Case:* The possible variants are known up front: they are created at a certain time and

owned as a work product, and finally consumed when the variant is selected.

The Virtual Functional Bus concept allows early checks between SW-C with a complete abstraction of the hardware. The methodology should include this

In AUTOSAR, an application is modeled as a composition of interconnected components. The [VFB](#page-8-0) is the communication mechanism that allows these

Even if all the resources used by these components are not available yet during the development (HW/Network) some basic checks can be done and early

problems can be solved that will ease the integration phase later.

c*[\(RS\\_Main\\_00140,](#page-9-8) [RS\\_Main\\_00060,](#page-9-14) [RS\\_Main\\_00130,](#page-9-7) [RS\\_Main\\_00150,](#page-9-5) [RS\\_Main\\_-](#page-9-1)*

<span id="page-20-3"></span>**[RS\_METH\_00080] The AUTOSAR methodology shall support the concept of im-**

21 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Rationale:* This makes it clear where the values for variant selectors are stored and

<span id="page-20-2"></span>**[RS\_METH\_00033] The methodology should support the [VFB](#page-8-0) concept** d

*Rationale:* To improve the integration phases and the concurrent development.

values of variant selectors.

<span id="page-20-0"></span>**2.2 Requirements for the Classic Platform**

components to interact.

maintained.

*Dependencies:* –

c*[\(RS\\_Main\\_00360\)](#page-10-3)*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3)

*[00300,](#page-9-1) [RS\\_Main\\_00400\)](#page-10-1)*

–

**plicit communication behavior** d

*AppliesTo:* CP, AP

–

<span id="page-20-1"></span>**2.2.1 General Requirements**

concept.

The AUTOSAR methodology shall support the exchange of information to configure the Implicit Communication Behavior of the [RTE](#page-7-10) according to the

The information can be defined first time at the design of an Atomic Software Component but can be added as well if compositions are created. The design of an Atomic Software Component with respect to implicit communication behavior may be guided by blueprints of the Implicit Communication Behavior

requirements of the Software Components.

[RS\_SWCT\_03065], [RS\_STDT\_00034]

*Rationale:* Define Implicit Communication Behavior requirements in a top down design

<span id="page-21-0"></span>**[RS\_METH\_00083] The AUTOSAR methodology shall explain the description and**

The methodology shall explain workflows for the development and the use of Data Exchange Points. E.g., it shall describe which artifacts are provided by AUTOSAR that support the development of profiles of Data Exchange Points that can be used to analyze potential tool interoperability issues or to configure

• AUTOSAR specifies the contents of artifacts for different steps in the

• A contract is established between producing and consuming AUTOSAR tools with respect to exchanged artifacts. The producing tool assures its adherence to a an agreed profile and the consuming tool specifies its

validation engines of AUTOSAR tools according to the described data

descriptions.

approach

c*[\(RS\\_Main\\_00080,](#page-9-13) [RS\\_Main\\_00300\)](#page-9-1)*

**handling of Data Exchange Points** d

*Rationale:* Tool interoperability *Dependencies:* [\[RS\\_METH\\_00084\]](#page-21-1)

–

**tributed development process** d

exchange point.

methodology.

expectations using this profile.

<span id="page-21-1"></span>**[RS\_METH\_00084] The AUTOSAR methodology shall relate templates to a dis-**

22 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3)

c*[\(RS\\_Main\\_00301\)](#page-9-15)*

*Dependencies:* – *Use Case:* – *AppliesTo:* [CP](#page-7-3)

The AUTOSAR templates specify the language for describing an

product in a distributed development process.

*Use Case:* A ([VFB](#page-8-0)) system description shall only contain relevant information for the

This section specifies requirements, which are valid for the Adaptive Platform only.

<span id="page-22-2"></span>**[RS\_METH\_00201] The methodology shall explain how to design the services of**

*Rationale:* Consistent description of the information that is exchanged between

*Use Case:* Specify a service interface, which consists of three events and one method.

<span id="page-22-3"></span>**[RS\_METH\_00206] The methodology shall explain how to configure the in-**

23 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

consist of methods, events and fields, which need to be specified.

The methodology shall explain how to describe services for service-oriented communication used in an Adaptive AUTOSAR system. The service interfaces

*Rationale:* Exchange of AUTOSAR artifacts in distributed development

<span id="page-22-0"></span>**2.3 Requirements for the Adaptive Platform**

applications.

–

c*[\(RS\\_Main\\_00150,](#page-9-5) [RS\\_Main\\_00060\)](#page-9-14)*

**stances of services of a system** d

AUTOSAR-based software or system. The methodology shall support the specification of a subset of the templates, which is used for a specific work

development of SW-Cs without the deployment to an [ECU](#page-7-7) network yet.

*Description:*

*Supporting Material:*

**a system** d

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [AP](#page-7-4)

*AppliesTo:* [CP](#page-7-3)

c*[\(RS\\_Main\\_00301\)](#page-9-15)*

<span id="page-22-1"></span>**2.3.1 Main Requirements**

*Dependencies:* [\[RS\\_METH\\_00083\]](#page-21-0)

The methodology shall explain the necessary steps for the deployment of services. This starts with the configuration of the deployment of service interfaces for the chosen network binding. The methodology shall further describe how service instances are defined and configured for a specific

*Description:*

*Supporting Material:*

**Application** d

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*AppliesTo:* [AP](#page-7-4)

**Manifest Specification** d

*AppliesTo:* [AP](#page-7-4)

*Dependencies:* –

*AppliesTo:* [AP](#page-7-4)

machine.

–

c*[\(RS\\_Main\\_00505,](#page-10-4) [RS\\_Main\\_00320\)](#page-9-16)*

–

c*[\(RS\\_Main\\_00080,](#page-9-13) [RS\\_Main\\_00150\)](#page-9-5)*

*Dependencies:* [\[RS\\_METH\\_00208\]](#page-13-0)

executable.

*Rationale:* Complete description of service instances within a system.

implementing the Adaptive Application.

application developer.

use the service interfaces.

*Use Case:* Define if service instances are required or provided as well as their search or offer criteria for service-oriented communication.

<span id="page-23-0"></span>**[RS\_METH\_00202] The methodology shall explain how to develop an Adaptive**

*Rationale:* Clear navigation with a description of possible development approaches for the

*Use Case:* Design a model of the software component with all necessary ports in order to

<span id="page-23-1"></span>**[RS\_METH\_00203] The methodology shall explain the high-level usage of the**

how the manifest will be used for configuration purposes.

*Use Case:* The Execution Manifest is used for describing all process related aspects of an

5

24 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

integrate applications onto the Adaptive Platform.

*Rationale:* Methodology consistency using the Manifest Specification

The manifest contains all necessary information that is needed in order to

The methodology shall explain how this information will be collected, for the machine, the service instances as well as for the application itself, and later on

An Adaptive Application is developed based on the service interfaces. The methodology shall describe the necessary activities for first designing and then

4

<span id="page-24-0"></span>**[RS\_METH\_00207] The methodology shall explain how to develop Platform Soft-**

<span id="page-24-1"></span>**[RS\_METH\_00204] The methodology shall describe how to configure a machine**

the machine so that software can be deployed on it.

*Rationale:* Deployment or updating of software without adapting machine configuration.

*Use Case:* Configuration of all ports and IP addresses on the machine for service-oriented

<span id="page-24-2"></span>**[RS\_METH\_00205] The methodology shall describe how to deploy software on**

package and how it is deployed on the Adaptive Platform. 5

25 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

A SW package is the smallest unit for deployment onto an Adaptive AUTOSAR Platform instance. The methodology shall describe the content of a SW

The methodology shall describe the different steps for defining and configuring

These steps shall be independent of other development steps in order to ensure that software can be easily uploaded later without a new configuration

*Description:* The methodology shall explain how to develop the functional clusters for an

*Use Case:* Development of the Execution and Communication Management of an

*Supporting Material:*

c*[\(RS\\_Main\\_00503\)](#page-10-5)*

*Dependencies:* –

*AppliesTo:* [AP](#page-7-4)

c*[\(RS\\_Main\\_00002\)](#page-9-17)*

**for the Adaptive Platform** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* – *AppliesTo:* [AP](#page-7-4)

–

**ware for the Adaptive Platform** d

–

Adaptive Platform. *Rationale:* Efficient development of Adaptive Platform.

Adaptive Platform.

of the machine.

communication.

–

c*[\(RS\\_Main\\_00503,](#page-10-5) [RS\\_Main\\_00002\)](#page-9-17)*

**the Adaptive Platform** d

4

26 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Rationale:* Complete description of application development workflow until software is

deployed.

–

c*[\(RS\\_Main\\_00503,](#page-10-5) [RS\\_Main\\_00150\)](#page-9-5)*

*Use Case:* Downloading and deploying a software update.

*Dependencies:* – *AppliesTo:* [AP](#page-7-4)

*Supporting Material:*

<span id="page-26-0"></span>**3 Change History**

none

none

none

none

none

none

none

<span id="page-26-1"></span>**3.1 Change History FO 21-11**

<span id="page-26-2"></span>**3.1.1 Added Traceables in R21-11**

<span id="page-26-3"></span>**3.1.2 Changed Traceables in R21-11**

<span id="page-26-4"></span>**3.1.3 Deleted Traceables in R21-11**

<span id="page-26-5"></span>**3.2 Change History FO 20-11**

<span id="page-26-6"></span>**3.2.1 Added Requirements in R20-11**

<span id="page-26-7"></span>**3.2.2 Changed Requirements in R20-11**

<span id="page-26-8"></span>**3.2.3 Deleted Requirements in R20-11**

<span id="page-26-9"></span>**3.3 Change History FO 19-11**

<span id="page-26-10"></span>**3.3.1 Added Requirements in R19-11**

27 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

The methodology shall support configuration of parameters with different

<span id="page-27-0"></span>**3.3.2 Changed Requirements in R19-11**

<span id="page-27-1"></span>**3.3.3 Deleted Requirements in R19-11**

<span id="page-27-2"></span>**3.4 Change History FO 1.5.1**

<span id="page-27-3"></span>**3.4.1 Added Requirements in 1.5.1**

<span id="page-27-4"></span>**3.4.2 Changed Requirements in 1.5.1**

<span id="page-27-5"></span>**3.4.3 Deleted Requirements in 1.5.1**

<span id="page-27-6"></span>**3.5 Change History FO 1.5.0**

<span id="page-27-7"></span>**3.5.1 Added Requirements in FO 1.5.0**

<span id="page-27-8"></span>**3.5.2 Changed Requirements in FO 1.5.0**

binding time.

[\[RS\\_METH\\_00074\]](#page-19-0) The methodology shall specify binding times

[\[RS\\_METH\\_00075\]](#page-19-1) The methodology shall specify the tasks of resolving variant

5

28 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

**Number Heading**

[\[RS\\_METH\\_00062\]](#page-18-2)

none

none

none

none

none

none

4

[\[RS\\_METH\\_00076\]](#page-19-2) The methodology shall specify a work product for values of variant selectors

**Table 3.1: Changed Requirements in 1.5.0**

[\[RS\\_METH\\_00200\]](#page-12-1) The methodology shall support building a system consisting of several

[\[RS\\_METH\\_00208\]](#page-13-0) The methodology shall explain the high-level usage of the AUTOSAR tem-

**Table 3.2: Added Requirements in FO 1.3.0**

29 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

The methodology shall explain the high-level usage of the Manifest Specifi-

The methodology shall support the data exchange between different stake-

**Number Heading**

cation

holders

<span id="page-28-0"></span>**3.5.3 Deleted Requirements in FO 1.5.0**

<span id="page-28-1"></span>**3.6 Change History FO 1.4.0**

<span id="page-28-2"></span>**3.6.1 Added Requirements in FO 1.4.0**

<span id="page-28-3"></span>**3.6.2 Changed Requirements in FO 1.4.0**

<span id="page-28-4"></span>**3.6.3 Deleted Requirements in FO 1.4.0**

<span id="page-28-5"></span>**3.7 Change History FO 1.3.0**

**Id Heading**

<span id="page-28-6"></span>**3.7.1 Added Requirements in FO 1.3.0**

plates

<span id="page-28-7"></span>**3.7.2 Changed Requirements in FO 1.3.0**

AUTOSAR platforms

[\[RS\\_METH\\_00203\]](#page-23-1)

[\[RS\\_METH\\_00208\]](#page-13-0)

none

N/A

N/A

N/A

**Id Heading**

[\[RS\\_METH\\_00006\]](#page-11-3) The methodology shall explain how to build an AUTOSAR system [\[RS\\_METH\\_00041\]](#page-11-4) The methodology shall support top-down and bottom-up approaches

[\[RS\\_METH\\_00032\]](#page-13-2) The methodology shall support different levels of abstractions

[\[RS\\_METH\\_00020\]](#page-14-0) The methodology shall support round-trip engineering

AUTOSAR ECUs

OEMs and suppliers

system of the OEM

model

tion

form

<span id="page-29-0"></span>**3.7.3 Deleted Requirements in FO 1.3.0**

**Id Heading**

Platform

a system

dardized

plate

[RS\_METH\_00021] Methodology shall define Activities [RS\_METH\_00043] Activities shall have a purpose

Adaptive Platform

work product

ment process

system of the supplier

[\[RS\\_METH\\_00033\]](#page-20-2) The methodology should support the VFB concept

[\[RS\\_METH\\_00066\]](#page-16-3) The methodology shall allow activities that reference tools

[\[RS\\_METH\\_00016\]](#page-12-0) The methodology shall support building a system of both AUTOSAR and Non-

[\[RS\\_METH\\_00077\]](#page-14-1) The methodology shall support different views on the SW-C structure by

[\[RS\\_METH\\_00078\]](#page-15-0) The methodology shall explain the typical usage of different views on the

[\[RS\\_METH\\_00079\]](#page-15-1) The methodology shall explain the typical usage of different views on the

[\[RS\\_METH\\_00069\]](#page-18-0) It shall be possible to add precise and human readable documentation to each

[\[RS\\_METH\\_00084\]](#page-21-1) The AUTOSAR methodology shall relate templates to a distributed develop-

[\[RS\\_METH\\_00204\]](#page-24-1) The methodology shall describe how to configure a machine for the Adaptive

[\[RS\\_METH\\_00205\]](#page-24-2) The methodology shall describe how to deploy software on the Adaptive Plat-

[\[RS\\_METH\\_00206\]](#page-22-3) The methodology shall explain how to configure the instances of services of

[\[RS\\_METH\\_00207\]](#page-24-0) The methodology shall explain how to develop Platform Software for the

**Table 3.3: Changed Requirements in FO 1.3.0**

[RS\_METH\_00017] Methodology shall clearly define what is standardized and what is not stan-

[RS\_METH\_00002] Methodology shall explain the typical usage of SW-C template

[RS\_METH\_00038] Methodology shall support the C programming language

[RS\_METH\_00003] Methodology shall explain the typical usage of BSW Module Template [RS\_METH\_00004] Methodology shall explain the typical usage of the ECU Configuration tem-

[RS\_METH\_00005] Methodology shall explain the typical usage of the System Template [RS\_METH\_00081] Methodology shall explain the typical usage of Safety Extensions

[RS\_METH\_00082] Methodology shall explain the typical usage of Diagnostic Extract Template

30 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

[\[RS\\_METH\\_00042\]](#page-17-0) The methodology shall incorporate the usage of industry standard tools [\[RS\\_METH\\_00056\]](#page-17-2) The AUTOSAR methodology shall not be bound to a particular life-cycle

[\[RS\\_METH\\_00015\]](#page-16-1) The methodology shall be independent of programming languages

[\[RS\\_METH\\_00201\]](#page-22-2) The methodology shall explain how to design the services of a system [\[RS\\_METH\\_00202\]](#page-23-0) The methodology shall explain how to develop an Adaptive Application [\[RS\\_METH\\_00203\]](#page-23-1) The methodology shall explain the high-level usage of the Manifest Specifica-

[RS\_METH\_00046] Activities shall have input work products [RS\_METH\_00047] Activities shall have output work products

[RS\_METH\_00025] Methodology shall define Work products [RS\_METH\_00050] Work products shall have a description

[RS\_METH\_00051] Work products shall have a reference(s) to metaclass(es) in the Autosar Meta-

[RS\_METH\_00054] Work Products shall not have circular references with other work products

[RS\_METH\_00010] Methodology should define rules to translate methodology model into a doc-

[RS\_METH\_00067] Methodology document shall include hyperlinks between Activities, Roles,

**Table 3.4: Deleted Requirements in FO 1.3.0**

[RS\_METH\_00057] AUTOSAR methodology shall support traceability to external artifacts

Work Products, and Guidance

[\[RS\\_METH\\_00006\]](#page-11-3) Methodology shall explain how Autosar system is built [\[RS\\_METH\\_00041\]](#page-11-4) Methodology shall support Bottom/Up Approach

[\[RS\\_METH\\_00032\]](#page-13-2) The methodology shall respect the different levels of abstractions

[\[RS\\_METH\\_00015\]](#page-16-1) Methodology shall be independent of programming language [\[RS\\_METH\\_00066\]](#page-16-3) Methodology shall support activities that reference tools

[\[RS\\_METH\\_00042\]](#page-17-0) Methodology shall incorporate the usage of industry standard tools [\[RS\\_METH\\_00056\]](#page-17-2) AUTOSAR methodology shall not be bound to a particular lifecycle model

[\[RS\\_METH\\_00077\]](#page-14-1) Methodology shall explain the typical interaction between OEMs and suppli-

[\[RS\\_METH\\_00078\]](#page-15-0) Methodology shall explain the typical usage of different views on the system

[\[RS\\_METH\\_00079\]](#page-15-1) Methodology shall explain the typical usage of different views on the system

[\[RS\\_METH\\_00084\]](#page-21-1) AUTOSAR methodology shall relate templates to a distributed development

**Table 3.5: Changed Requirements in FO 1.2.0**

31 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

[RS\_METH\_00052] It must be possible to avoid duplication of data in Work Products

[RS\_METH\_00061] Methodology shall describe the change of existing work products [RS\_METH\_00027] Methodology shall define unambiguous guidance terminology

[RS\_METH\_00048] Activities shall include roles

model

[RS\_METH\_00028] Methodology shall define Roles [RS\_METH\_00064] Roles shall have a description [RS\_METH\_00009] Methodology should be modeled

ument

<span id="page-30-0"></span>**3.8 Change History FO 1.2.0**

N/A

<span id="page-30-1"></span>**3.8.1 Added Requirements in FO 1.2.0**

<span id="page-30-2"></span>**3.8.2 Changed Requirements in FO 1.2.0**

[\[RS\\_METH\\_00018\]](#page-13-1) Methodology shall be modular

ers

[\[RS\\_METH\\_00020\]](#page-14-0) Methodology shall support iterations

of the OEM

process

of the Supplier

**Id Heading**

<span id="page-31-0"></span>**3.8.3 Deleted Requirements in FO 1.2.0**

<span id="page-31-1"></span>**3.9 Change History FO 1.1.0**

**Id Heading**

<span id="page-31-2"></span>**3.9.1 Added Requirements in FO 1.1.0**

form

system

Platform

<span id="page-31-3"></span>**3.9.2 Changed Requirements in FO 1.1.0**

<span id="page-31-4"></span>**3.9.3 Deleted Requirements in FO 1.1.0**

[\[RS\\_METH\\_00201\]](#page-22-2) Methodology shall explain how to design the services of a system [\[RS\\_METH\\_00202\]](#page-23-0) Methodology shall explain how to develop an Adaptive Application

[\[RS\\_METH\\_00203\]](#page-23-1) Methodology shall explain the high-level usage of the Manifest Specification [\[RS\\_METH\\_00204\]](#page-24-1) Methodology shall describe how to configure a machine for the Adaptive Plat-

[\[RS\\_METH\\_00205\]](#page-24-2) Methodology shall describe how to deploy software on the Adaptive Platform [\[RS\\_METH\\_00206\]](#page-22-3) Methodology shall explain how to configure the instances of services of a

[\[RS\\_METH\\_00207\]](#page-24-0) Methodology shall explain how to develop Platform Software for the Adaptive

**Table 3.6: Added Requirements in FO 1.1.0**

32 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

N/A

N/A

N/A