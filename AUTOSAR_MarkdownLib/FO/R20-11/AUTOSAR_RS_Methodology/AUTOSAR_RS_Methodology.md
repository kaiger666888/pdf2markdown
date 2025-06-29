**Document Title** Requirements on Methodology

**Document Change History**

• Editorial changes

• No content changes

Final to published

• No content changes

• No content changes

"Foundation" finalized

Platform only added

tracing

1 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

• Enhanced formal quality of

• Changed Document Status from

• scope of some requirements extended (from CP to CP+AP)

• Migration of the Classic Platform

• Enhanced quality of requirements • New requirement added which applies to both platforms • New requirement for Classic

requirements and requirements

requirements document to standard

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

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

**Document Identification No** 362

• – Migration of document to standard

Classic Platform incorporated which apply to Adaptive Platform as well • New requirements for Adaptive

• Only those requirements from

"Foundation" –

Platform added

2 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

2017-03-31 1.1.0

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

**Table of Contents**

[1 Introduction](#page-7-0) 8

[2 Methodology Requirements](#page-11-0) 12

[2.1 General Requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.1 Main Requirements](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12 [\[RS\\_METH\\_00006\] The methodology shall explain how to build an](#page-11-3)

[\[RS\\_METH\\_00041\] The methodology shall support top-down and](#page-11-4)

[\[RS\\_METH\\_00016\] The methodology shall support building a sys-](#page-12-0)

[\[RS\\_METH\\_00200\] The methodology shall support building a sys-](#page-12-1)

[\[RS\\_METH\\_00208\] The methodology shall support the data ex-](#page-13-0)

[\[RS\\_METH\\_00032\] The methodology shall support different ab-](#page-14-0)

[\[RS\\_METH\\_00020\] The methodology shall support round-trip en-](#page-14-1)

[\[RS\\_METH\\_00077\] The methodology shall support different views](#page-15-0)

[\[RS\\_METH\\_00078\] The methodology shall explain the typical us-](#page-15-1)

[\[RS\\_METH\\_00079\] The methodology shall explain the typical us-](#page-16-0)

[2.1.2 Programming Language](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 [\[RS\\_METH\\_00015\] The methodology shall be independent of pro-](#page-16-2)

[2.1.3 Activities](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [\[RS\\_METH\\_00066\] The methodology shall allow activities that ref-](#page-17-1)

[\[RS\\_METH\\_00042\] The methodology shall incorporate the usage](#page-17-2)

[2.1.4 Process Requirements](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [\[RS\\_METH\\_00056\] The AUTOSAR methodology shall not be](#page-18-1)

[\[RS\\_METH\\_00069\] It shall be possible to add precise and human](#page-18-2)

[2.1.5 Variant Handling Requirements](#page-19-0) . . . . . . . . . . . . . . . . . 20

4 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

[\[RS\\_METH\\_00018\] The methodology shall be modular](#page-13-1) . . . . . . 14

[AUTOSAR system](#page-11-3) . . . . . . . . . . . . . . . . . . . 12

[bottom-up approaches](#page-11-4) . . . . . . . . . . . . . . . . . 12

[tem of both AUTOSAR and Non-AUTOSAR](#page-12-0) ECUs . . 13

[tem consisting of several AUTOSAR platforms](#page-12-1) . . . 13

[change between different stakeholders](#page-13-0) . . . . . . . . 14

[straction levels](#page-14-0) . . . . . . . . . . . . . . . . . . . . . 15

[gineering](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15

[on the SW-C structure by](#page-15-0) OEMs and suppliers . . . . 16

[age of different views on the system of the](#page-15-1) OEM . . . 16

[age of different views on the system of the supplier](#page-16-0) . 17

[gramming languages](#page-16-2) . . . . . . . . . . . . . . . . . . 17

[erence tools](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18

[of industry standard tools](#page-17-2) . . . . . . . . . . . . . . . 18

[bound to a particular life-cycle model](#page-18-1) . . . . . . . . . 19

[readable documentation to each work product](#page-18-2) . . . . 19

[1.1 Document Conventions](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Abbreviations](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Requirements Tracing](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[\[RS\\_METH\\_00062\] The methodology shall support configuration](#page-19-1)

[\[RS\\_METH\\_00075\] The methodology shall specify the tasks of re-](#page-20-0)

[\[RS\\_METH\\_00076\] The methodology shall specify a work product](#page-20-1)

[\[RS\\_METH\\_00080\] The AUTOSAR methodology shall support the](#page-21-3)

[\[RS\\_METH\\_00083\] The AUTOSAR methodology shall explain the](#page-22-0)

[\[RS\\_METH\\_00084\] The AUTOSAR methodology shall relate tem-](#page-22-1)

[\[RS\\_METH\\_00206\] The methodology shall explain how to config-](#page-23-2)

[\[RS\\_METH\\_00202\] The methodology shall explain how to develop](#page-23-3)

[\[RS\\_METH\\_00203\] The methodology shall explain the high-level](#page-24-0)

[\[RS\\_METH\\_00207\] The methodology shall explain how to develop](#page-24-1)

[\[RS\\_METH\\_00204\] The methodology shall describe how to config-](#page-25-0)

[\[RS\\_METH\\_00205\] The methodology shall describe how to deploy](#page-25-1)

[3 Change History](#page-26-0) 27

5 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

[3.1 Change History FO 20-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.1.1 Added Requirements in R20-11](#page-26-2) . . . . . . . . . . . . . . . . 27 [3.1.2 Changed Requirements in R20-11](#page-26-3) . . . . . . . . . . . . . . . 27 [3.1.3 Deleted Requirements in R20-11](#page-26-4) . . . . . . . . . . . . . . . . 27 [3.2 Change History FO 19-11](#page-26-5) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.2.1 Added Requirements in R19-11](#page-26-6) . . . . . . . . . . . . . . . . 27 [3.2.2 Changed Requirements in R19-11](#page-26-7) . . . . . . . . . . . . . . . 27 [3.2.3 Deleted Requirements in R19-11](#page-26-8) . . . . . . . . . . . . . . . . 27 [3.3 Change History FO 1.5.1](#page-26-9) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [3.3.1 Added Requirements in 1.5.1](#page-26-10) . . . . . . . . . . . . . . . . . . 27 [3.3.2 Changed Requirements in 1.5.1](#page-27-0) . . . . . . . . . . . . . . . . 28

[2.3 Requirements for the Adaptive Platform](#page-22-2) . . . . . . . . . . . . . . . . . 23 [2.3.1 Main Requirements](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [\[RS\\_METH\\_00201\] The methodology shall explain how to design](#page-23-1)

[2.2 Requirements for the Classic Platform](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [2.2.1 General Requirements](#page-21-1) . . . . . . . . . . . . . . . . . . . . . 22 [\[RS\\_METH\\_00033\] The methodology should support the](#page-21-2) VFB con-

[\[RS\\_METH\\_00074\] The methodology shall specify binding times](#page-19-2) . 20

[of parameters with different binding time.](#page-19-1) . . . . . . . 20

[solving variant](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21

[for values of variant selectors](#page-20-1) . . . . . . . . . . . . . 21

[cept](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[concept of implicit communication behavior](#page-21-3) . . . . . 22

[description and handling of Data Exchange Points](#page-22-0) . 23

[plates to a distributed development process](#page-22-1) . . . . . 23

[the services of a system](#page-23-1) . . . . . . . . . . . . . . . . 24

[ure the instances of services of a system](#page-23-2) . . . . . . 24

[an Adaptive Application](#page-23-3) . . . . . . . . . . . . . . . . 24

[usage of the Manifest Specification](#page-24-0) . . . . . . . . . . 25

[Platform Software for the Adaptive Platform](#page-24-1) . . . . . 25

[ure a machine for the Adaptive Platform](#page-25-0) . . . . . . . 26

[software on the Adaptive Platform](#page-25-1) . . . . . . . . . . 26

[3.3.3 Deleted Requirements in 1.5.1](#page-27-1) . . . . . . . . . . . . . . . . . 28 [3.4 Change History FO 1.5.0](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.4.1 Added Requirements in FO 1.5.0](#page-27-3) . . . . . . . . . . . . . . . . 28 [3.4.2 Changed Requirements in FO 1.5.0](#page-27-4) . . . . . . . . . . . . . . 28 [3.4.3 Deleted Requirements in FO 1.5.0](#page-27-5) . . . . . . . . . . . . . . . 28 [3.5 Change History FO 1.4.0](#page-27-6) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.5.1 Added Requirements in FO 1.4.0](#page-27-7) . . . . . . . . . . . . . . . . 28 [3.5.2 Changed Requirements in FO 1.4.0](#page-28-0) . . . . . . . . . . . . . . 29 [3.5.3 Deleted Requirements in FO 1.4.0](#page-28-1) . . . . . . . . . . . . . . . 29 [3.6 Change History FO 1.3.0](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [3.6.1 Added Requirements in FO 1.3.0](#page-28-3) . . . . . . . . . . . . . . . . 29 [3.6.2 Changed Requirements in FO 1.3.0](#page-28-4) . . . . . . . . . . . . . . 29 [3.6.3 Deleted Requirements in FO 1.3.0](#page-29-0) . . . . . . . . . . . . . . . 30 [3.7 Change History FO 1.2.0](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.7.1 Added Requirements in FO 1.2.0](#page-30-1) . . . . . . . . . . . . . . . . 31 [3.7.2 Changed Requirements in FO 1.2.0](#page-30-2) . . . . . . . . . . . . . . 31 [3.7.3 Deleted Requirements in FO 1.2.0](#page-30-3) . . . . . . . . . . . . . . . 31 [3.8 Change History FO 1.1.0](#page-30-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [3.8.1 Added Requirements in FO 1.1.0](#page-30-5) . . . . . . . . . . . . . . . . 31 [3.8.2 Changed Requirements in FO 1.1.0](#page-31-0) . . . . . . . . . . . . . . 32 [3.8.3 Deleted Requirements in FO 1.1.0](#page-31-1) . . . . . . . . . . . . . . . 32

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

<span id="page-7-8"></span>SIL Safety Integrity Level (IEC61508 definition)

<span id="page-7-7"></span>OEM Original Equipment Manufacturer

Electronic Control Unit

<span id="page-7-4"></span>AP AUTOSAR Adaptive Platform

<span id="page-7-3"></span>CP AUTOSAR Classic Platform

FO see [Foundation](#page-7-5)

<span id="page-7-9"></span>RTE Runtime Environment

Classic Platform ([CP](#page-7-3)) in section [2.2](#page-21-0) and Adaptive Platform ([AP](#page-7-4)) in section [2.3.](#page-22-2)

<span id="page-7-0"></span>**1 Introduction**

<span id="page-7-1"></span>**1.1 Document Conventions**

ogy.

([\[1\]](#page-6-0)).

<span id="page-7-6"></span>ECU

Traceability ([\[1\]](#page-6-0)).

<span id="page-7-2"></span>**1.2 Abbreviations**

*Abbreviation Meaning*

4

**Table 1.1: Abbreviations used in the scope of this Document**

9 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Abbreviation Meaning*

<span id="page-8-1"></span><span id="page-8-0"></span>SWC Software Component VFB Virtual Functional Bus

<span id="page-9-0"></span>**1.3 Requirements Tracing**

ments of these.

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

<span id="page-9-9"></span>**[RS\_Main\_00330]** No description [\[RS\\_METH\\_00032\]](#page-14-0)

10 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-9-10"></span>**[RS\_Main\_00220]** No description [\[RS\\_METH\\_00015\]](#page-16-2)

<span id="page-9-12"></span>**[RS\_Main\_00290]** No description [\[RS\\_METH\\_00069\]](#page-18-2)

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

AUTOSAR FO R20-11

[\[RS\\_METH\\_00204\]](#page-25-0) [\[RS\\_METH\\_00207\]](#page-24-1)

[\[RS\\_METH\\_00018\]](#page-13-1) [\[RS\\_METH\\_00069\]](#page-18-2)

[\[RS\\_METH\\_00033\]](#page-21-2) [\[RS\\_METH\\_00201\]](#page-23-1)

[\[RS\\_METH\\_00062\]](#page-19-1) [\[RS\\_METH\\_00080\]](#page-21-3) [\[RS\\_METH\\_00202\]](#page-23-3)

[\[RS\\_METH\\_00032\]](#page-14-0) [\[RS\\_METH\\_00033\]](#page-21-2)

[\[RS\\_METH\\_00032\]](#page-14-0) [\[RS\\_METH\\_00033\]](#page-21-2)

[\[RS\\_METH\\_00033\]](#page-21-2) [\[RS\\_METH\\_00078\]](#page-15-1) [\[RS\\_METH\\_00079\]](#page-16-0) [\[RS\\_METH\\_00201\]](#page-23-1) [\[RS\\_METH\\_00202\]](#page-23-3) [\[RS\\_METH\\_00205\]](#page-25-1) [\[RS\\_METH\\_00208\]](#page-13-0)

[\[RS\\_METH\\_00200\]](#page-12-1)

[\[RS\\_METH\\_00016\]](#page-12-0) [\[RS\\_METH\\_00018\]](#page-13-1)

[\[RS\\_METH\\_00042\]](#page-17-2) [\[RS\\_METH\\_00066\]](#page-17-1)

[\[RS\\_METH\\_00006\]](#page-11-3) [\[RS\\_METH\\_00018\]](#page-13-1) [\[RS\\_METH\\_00020\]](#page-14-1) [\[RS\\_METH\\_00033\]](#page-21-2) [\[RS\\_METH\\_00069\]](#page-18-2) [\[RS\\_METH\\_00077\]](#page-15-0) [\[RS\\_METH\\_00078\]](#page-15-1) [\[RS\\_METH\\_00079\]](#page-16-0) [\[RS\\_METH\\_00080\]](#page-21-3) [\[RS\\_METH\\_00208\]](#page-13-0)

[\[RS\\_METH\\_00083\]](#page-22-0) [\[RS\\_METH\\_00084\]](#page-22-1)

[\[RS\\_METH\\_00041\]](#page-11-4)

[\[RS\\_METH\\_00206\]](#page-23-2)

<span id="page-10-0"></span>**[RS\_Main\_00350]** AUTOSAR specifications shall be analyzable and

<span id="page-10-1"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

<span id="page-10-5"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of communication and application software at runtime.

<span id="page-10-2"></span>**[RS\_Main\_00507]** AUTOSAR shall reflect the stages of a software

architecture

support according methods to demonstrate the achievement of safety related properties

<span id="page-10-3"></span>**[RS\_Main\_00360]** AUTOSAR shall support variant management [\[RS\\_METH\\_00062\]](#page-19-1)

<span id="page-10-4"></span>**[RS\_Main\_00505]** No description [\[RS\\_METH\\_00206\]](#page-23-2)

system development in a formal model description

11 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

AUTOSAR FO R20-11

[\[RS\\_METH\\_00041\]](#page-11-4)

[\[RS\\_METH\\_00074\]](#page-19-2) [\[RS\\_METH\\_00075\]](#page-20-0) [\[RS\\_METH\\_00076\]](#page-20-1)

[\[RS\\_METH\\_00032\]](#page-14-0) [\[RS\\_METH\\_00033\]](#page-21-2)

[\[RS\\_METH\\_00203\]](#page-24-0) [\[RS\\_METH\\_00204\]](#page-25-0) [\[RS\\_METH\\_00205\]](#page-25-1)

[\[RS\\_METH\\_00056\]](#page-18-1)

<span id="page-11-0"></span>**2 Methodology Requirements**

<span id="page-11-1"></span>**2.1 General Requirements**

<span id="page-11-2"></span>**2.1.1 Main Requirements**

*Type:* valid

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00300\)](#page-9-1)*

–

forms.

**system** d

*Description:*

*Use Case:*

*Supporting Material:*

**proaches** d

This chapter provides the definition of the requirements.

This sections specifies the general requirements, which are mainly valid for both plat-

<span id="page-11-3"></span>**[RS\_METH\_00006] The methodology shall explain how to build an AUTOSAR**

organization efficiently apply AUTOSAR.

*Rationale:* A strong methodology is necessary to effectively manage building a large

<span id="page-11-4"></span>**[RS\_METH\_00041] The methodology shall support top-down and bottom-up ap-**

12 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

classic and adaptive platforms.

build an AUTOSAR system include: • [SWC](#page-8-0) implementation

> • [ECU](#page-7-6) integration • System integration

system.

The methodology shall explain how to build an AUTOSAR system using the activities and work products. It should be like a user manual to help an

In particular, the methodology shall explain how to build a system consisting of

An engineer would like to complete an activity and would like to know what inputs are needed, guidance should be used, etc. Typical use cases involved to

The methodology shall support both top-down and bottom-up approaches. In the top-down approach, all constraints on the application software and their

In the bottom-up approach, all constraints coming from the hardware [\(](#page-7-6)

If in a given vehicle architecture, a new [ECU](#page-7-6) is added or an existing [ECU](#page-7-6) is replaced with a new one, all the new or modified resources from the [ECU](#page-7-6) need

[ECU](#page-7-6)s/sensors/actuators) should be taken into account.

*Rationale:* To improve the integration phases, and to master the complexity in embedded

to be included into the system configuration during integration.

<span id="page-12-0"></span>**[RS\_METH\_00016] The methodology shall support building a system of both**

*Description:* The methodology shall support building a system of AUTOSAR compliant [ECU](#page-7-6)<sup>s</sup>

<span id="page-12-1"></span>**[RS\_METH\_00200] The methodology shall support building a system consisting**

5

13 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Description:* The methodology shall support building a system consisting of several

*Rationale:* The design of a complete vehicle system shall be supported.

*Use Case:* Legacy [ECU](#page-7-6)s and LIN slaves need to interoperate with AUTOSAR [ECU](#page-7-6)s.

and non-AUTOSAR compliant [ECU](#page-7-6)s. *Rationale:* The design of a complete vehicle system shall be supported.

distribution on [ECU](#page-7-6)s shall be considered.

real time distributed systems

*Type:* valid

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00190\)](#page-9-3)*

*Type:* valid

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

–

c*[\(RS\\_Main\\_00310,](#page-9-2) [RS\\_Main\\_00350\)](#page-10-0)*

**AUTOSAR and Non-AUTOSAR [ECU](#page-7-6)s** d

–

**of several AUTOSAR platforms** d

AUTOSAR platforms.

*Description:*

*Use Case:*

*Supporting Material:*

4 *Use Case:* The communication description between machines (or [ECU](#page-7-6)s) based on classic

<span id="page-13-0"></span>**[RS\_METH\_00208] The methodology shall support the data exchange between**

*Use Case:* An [OEM](#page-7-7) provides a software interface description and network communication

AUTOSAR shall define an exchange format for data exchange between different stakeholders during the development of AUTOSAR-based vehicles. The exchange format shall cover the description of software, network topology

description and delivers it to a supplier for the development and integration.

Utilize process components. Subprocesses shall be complete and testable on their own to allow the usage of certain portions of the methodology while still

It is easier to manage modifications, encapsulates ripple effect due to changes

It should be possible to start from an intermediate activity and not necessarily

A modular methodology facilitates organizations to migrate from or merge with

5

It is easier to understand and verify all portions of the methodology.

It is easier to utilize both legacy and AUTOSAR activities.

5

14 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

and adaptive AUTOSAR platforms.

and network communication.

<span id="page-13-1"></span>**[RS\_METH\_00018] The methodology shall be modular** d

integrating with legacy tools and processes.

to allow migration of current processes.

from the beginning of the methodology.

their current processes.

*Rationale:* Usage of AUTOSAR templates in the development process

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

**different stakeholders** d

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

–

c*[\(RS\\_Main\\_00300,](#page-9-1) [RS\\_Main\\_00150\)](#page-9-5)*

c*[\(RS\\_Main\\_00161\)](#page-9-4)*

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

4

<span id="page-14-0"></span>**[RS\_METH\_00032] The methodology shall support different abstraction levels** d

*Rationale:* To improve the integration phases and to master the complexity in embedded

are involved in the system development.

c*[\(RS\\_Main\\_00130,](#page-9-7) [RS\\_Main\\_00140,](#page-9-8) [RS\\_Main\\_00330,](#page-9-9) [RS\\_Main\\_00400\)](#page-10-1)*

<span id="page-14-1"></span>**[RS\_METH\_00020] The methodology shall support round-trip engineering** d

*Description:* The methodology shall support round-trip engineering. This implies that several

5

15 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

iteration loops might be necessary in order to finalize a task or work product.

real time distributed systems.

The methodology shall support different views for the development of an AUTOSAR system. This corresponds to the typical domains and parties, which

AUTOSAR is using several abstraction levels to describe the information exchanged between the different players. In an early phase for instance only the "Virtual Functional Bus" is used, whereas in later development phases we

handle real implementations of the [SWC](#page-8-0) deployed to several [ECU](#page-7-6)s.

to comply with CMMI processes and/or [SIL](#page-7-8)-3.

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Type:* valid

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Type:* valid

*Dependencies:* –

–

*Rationale:* Meet AUTOSAR Quality requirements.

[ECU](#page-7-6) level.

c*[\(RS\\_Main\\_00190,](#page-9-3) [RS\\_Main\\_00300,](#page-9-1) [RS\\_Main\\_00030\)](#page-9-6)*

–

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

4 A modular methodology allows organizations to insert intermediate activities such as quality gates, or other inspections, as well as collect metrics necessary

An organization is planning to introduce an AUTOSAR [ECU](#page-7-6) into their existing architecture, but is not planning to use the System Template and their

respective activities and work products. Rather they plan to begin directly at the

4

<span id="page-15-0"></span>**[RS\_METH\_00077] The methodology shall support different views on the SW-C**

<span id="page-15-1"></span>**[RS\_METH\_00078] The methodology shall explain the typical usage of different**

*Description:* The methodology shall support use cases of the [OEM](#page-7-7), where the [OEM](#page-7-7) has

*Rationale:* Methodology consistency in the software system development approach

5

16 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

different views on the system.

where the [OEM](#page-7-7) and the supplier have different views on the SW-C structure.

The [OEM](#page-7-7) hands over the initial System Extract to the supplier as a formal requirements specification. The supplier extends and refactors this System

In the next development cycle the [OEM](#page-7-7) hands over an updated System Extract to the supplier. Thereafter the supplier has to update his System Extract structure based on the updates made by the [OEM](#page-7-7). The amount of changes on the supplier side shall be limited to the changes caused by [OEM](#page-7-7) updates.

*Description:* The methodology shall support the interaction between [OEM](#page-7-7) and supplier,

*Rationale:* Possibility for the supplier to adapt SW-C structure.

contradicting changes are made in the iteration).

Automotive systems are typically developed in several sample phases (A, B, C, etc). A single Software Component is updated in a AUTOSAR System. The updated [ECU](#page-7-6) Extract still matches the existing [ECU](#page-7-6) Configuration (as long as no

*Use Case:*

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00300\)](#page-9-1)*

*Type:* valid

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00300\)](#page-9-1)*

*Type:* valid

*Dependencies:* –

*Use Case:*

*Supporting Material:*

–

**structure by [OEM](#page-7-7)s and suppliers** d

Extract.

–

**views on the system of the [OEM](#page-7-7)** d

4

<span id="page-16-0"></span>**[RS\_METH\_00079] The methodology shall explain the typical usage of different**

*Description:* The methodology shall support use cases of the supplier where the supplier

The supplier needs to map different views of the system, e.g.

map the requirement-views of the [OEM](#page-7-7)s to his solution view.

<span id="page-16-2"></span>**[RS\_METH\_00015] The methodology shall be independent of programming lan-**

17 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

a) the supplier already has an existing software architecture. Via software sharing some of the components are substituted by the ones delivered by the

c) The supplier develops one [ECU](#page-7-6) for different [OEM](#page-7-7)s and therefore needs to

b) The supplier needs to formally describe changes between system

d) The supplier realizes the [OEM](#page-7-7)s definition for one [ECU](#page-7-6) by 2 [ECU](#page-7-6)s and

*Rationale:* Methodology consistency in the software system development approach

descriptions representing different releases.

therefore needs to map the system descriptions.

has different views on the system.

topological view using appropriate mappings.

An [OEM](#page-7-7) might structure the AUTOSAR software components from a functional

point of view. However, for the concrete vehicle development project a topological view of structure of SW-Cs is needed. For better handling during the life-cycle, the SW-Cs from the functional decomposition are mapped to the

*Use Case:*

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Type:* valid

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

*Use Case:*

*Supporting Material:*

**guages** d

–

c*[\(RS\\_Main\\_00300,](#page-9-1) [RS\\_Main\\_00150\)](#page-9-5)*

**views on the system of the supplier** d

[OEM](#page-7-7).

–

c*[\(RS\\_Main\\_00300,](#page-9-1) [RS\\_Main\\_00150\)](#page-9-5)*

<span id="page-16-1"></span>**2.1.2 Programming Language**

The methodology shall be independent of programming languages by providing

programming language, these sections shall be explicitly noted and be modular such that the overall methodology can be tailored to accommodate other

By appropriately structuring the methodology to support existing and emerging programming languages, the methodology can be consistently and successfully

generic solutions. For portions that are necessarily dependent on the

An [ECU](#page-7-6) built for a particular microcontroller is explicitly optimized for programming language ABC. The methodology explains when and how to specify and to select the implementation of the software components

compatible with the required programming language.

<span id="page-17-1"></span>**[RS\_METH\_00066] The methodology shall allow activities that reference tools** d

*Use Case:* For the Classic Platform, the activity "Generate [RTE](#page-7-9)" requires an [RTE](#page-7-9) generator

<span id="page-17-2"></span>**[RS\_METH\_00042] The methodology shall incorporate the usage of industry**

18 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

methodology shall describe these types of tools and when they are used.

By defining which tools are needed, the performers of the activity can ensure that all tools have been sourced and installed prior to the beginning of the

As well, the implementers of tools that are AUTOSAR specific, have a clear understanding of what activities their tool should support and know what the input and output work products are available. This will help to ensure

*Description:* Activities may reference tools that help to complete the activity. The

interoperability of AUTOSAR tools.

tool and a compiler.

*Type:* valid

programming languages.

applied across an entire vehicle.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00220\)](#page-9-10)*

<span id="page-17-0"></span>**2.1.3 Activities**

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00250\)](#page-9-11)*

**standard tools** d

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

–

*Type:* valid

–

activity.

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00250\)](#page-9-11)*

**lar life-cycle model** d

*Type:* valid

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

c*[\(RS\\_Main\\_00507\)](#page-10-2)*

*Type:* valid

–

**mentation to each work product** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

–

<span id="page-18-0"></span>**2.1.4 Process Requirements**

*Description:* Where industry standard tools, such as compilers and linkers exist, the

*Rationale:* AUTOSAR should not require the use of particular tools when industry standard

<span id="page-18-1"></span>**[RS\_METH\_00056] The AUTOSAR methodology shall not be bound to a particu-**

development process they are executed.

generated prior to the creation of test cases.

work product or uniquely referred.

<span id="page-18-2"></span>**[RS\_METH\_00069] It shall be possible to add precise and human readable docu-**

5

19 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

The AUTOSAR methodology shall not be bound to a particular life-cycle model. Activities must be independent with respect to the time and phase of the

Connection to company specific life-cycle model: The methodology shall enable the use of different life-cycle models such as e.g. V-Model, Rational

If e.g. extreme programming is used, the test cases are created prior to the implementation. For most other development processes, the implementation is

The methodology shall allow that precise and human readable documentation be added to each work product. This documentation shall be either part of the

methodology shall incorporate them.

tools already exist.

*Use Case:* Compilers are industry standard tools.

Unified Process.

4

<span id="page-19-1"></span>**[RS\_METH\_00062] The methodology shall support configuration of parameters**

*Description:* The AUTOSAR methodology shall allow system development with variant

<span id="page-19-2"></span>**[RS\_METH\_00074] The methodology shall specify binding times** d

which variation can be resolved.

*Rationale:* Need for a stable reference on Binding times.

*Description:* The AUTOSAR Methodology shall specify particular points in the workflow on

5

20 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Rationale:* The configuration of parameters can be performed in different process steps at

[OEM](#page-7-7) configuration of (post-build) data after a release from a Tier 1 supplier. Handling information related to different configuration items (units for version

safety standards.

c*[\(RS\\_Main\\_00030,](#page-9-6) [RS\\_Main\\_00290,](#page-9-12) [RS\\_Main\\_00300\)](#page-9-1)*

handling support.

different times.

control).

–

c*[\(RS\\_Main\\_00080,](#page-9-13) [RS\\_Main\\_00360\)](#page-10-3)*

explanation.

–

<span id="page-19-0"></span>**2.1.5 Variant Handling Requirements**

**with different binding time.** d

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP, AP

*Type:* valid

*Dependencies:* –

*Use Case:*

*Supporting Material:*

This is necessary in order to document design decisions or restrictions, which cannot obviously be deduced from the formal content, e.g. from names. Such documentation will increase the traceability which is demanded by quality or

Choosing a redundancy mechanism, e.g. in the configuration for a NVRAM data block, may be related to a safety requirement. This may need verbal

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3),[AP](#page-7-4)

4

<span id="page-20-0"></span>**[RS\_METH\_00075] The methodology shall specify the tasks of resolving variant**

*Description:* The AUTOSAR Methodology shall specify particular tasks/activities in which

<span id="page-20-1"></span>**[RS\_METH\_00076] The methodology shall specify a work product for values of**

*Description:* AUTOSAR Methodology shall specify particular work products to maintain the

*Use Case:* The possible variants are known up front: they are created at a certain time and

21 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

owned as a work product, and finally consumed when the variant is selected.

*Rationale:* This makes it clear where the values for variant selectors are stored and

variation will be resolved. *Rationale:* Need for clarification of methodology of variants.

values of variant selectors.

maintained.

variant.

–

need to be created, and eventual chosen, e.g pre-compile, or post-build.

If two software components provide the same interface in different variants of the system, a task is needed to select the one provider to resolve that system

*Use Case:* During the development of an AUTOSAR System and [ECU](#page-7-6), specific variants

*AppliesTo:* CP, AP

–

*Supporting Material:*

d

c*[\(RS\\_Main\\_00360\)](#page-10-3)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00360\)](#page-10-3)*

**variant selectors** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00360\)](#page-10-3)*

*Supporting Material:*

*AppliesTo:* CP, AP

–

*AppliesTo:* CP, AP

*Use Case:*

*Supporting Material:*

<span id="page-21-0"></span>**2.2 Requirements for the Classic Platform**

components to interact.

<span id="page-21-2"></span>**[RS\_METH\_00033] The methodology should support the [VFB](#page-8-1) concept** d

*Rationale:* To improve the integration phases and the concurrent development.

The Virtual Functional Bus concept allows early checks between SW-C with a complete abstraction of the hardware. The methodology should include this

In AUTOSAR, an application is modeled as a composition of interconnected components. The [VFB](#page-8-1) is the communication mechanism that allows these

Even if all the resources used by these components are not available yet during the development (HW/Network) some basic checks can be done and early

problems can be solved that will ease the integration phase later.

c*[\(RS\\_Main\\_00140,](#page-9-8) [RS\\_Main\\_00060,](#page-9-14) [RS\\_Main\\_00130,](#page-9-7) [RS\\_Main\\_00150,](#page-9-5) [RS\\_Main\\_-](#page-9-1)*

<span id="page-21-3"></span>**[RS\_METH\_00080] The AUTOSAR methodology shall support the concept of im-**

*Rationale:* Define Implicit Communication Behavior requirements in a top down design

22 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

requirements of the Software Components.

[RS\_SWCT\_03065], [RS\_STDT\_00034]

The AUTOSAR methodology shall support the exchange of information to configure the Implicit Communication Behavior of the [RTE](#page-7-9) according to the

The information can be defined first time at the design of an Atomic Software Component but can be added as well if compositions are created. The design of an Atomic Software Component with respect to implicit communication behavior may be guided by blueprints of the Implicit Communication Behavior

<span id="page-21-1"></span>**2.2.1 General Requirements**

concept.

*Type:* valid

*Dependencies:* –

*AppliesTo:* [CP](#page-7-3)

*[00300,](#page-9-1) [RS\\_Main\\_00400\)](#page-10-1)*

*Type:* valid

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* – *AppliesTo:* [CP](#page-7-3)

–

**plicit communication behavior** d

descriptions.

approach

c*[\(RS\\_Main\\_00080,](#page-9-13) [RS\\_Main\\_00300\)](#page-9-1)*

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-22-0"></span>**[RS\_METH\_00083] The AUTOSAR methodology shall explain the description and**

The methodology shall explain workflows for the development and the use of Data Exchange Points. E.g., it shall describe which artifacts are provided by AUTOSAR that support the development of profiles of Data Exchange Points that can be used to analyze potential tool interoperability issues or to configure

• AUTOSAR specifies the contents of artifacts for different steps in the

• A contract is established between producing and consuming AUTOSAR tools with respect to exchanged artifacts. The producing tool assures its adherence to a an agreed profile and the consuming tool specifies its

validation engines of AUTOSAR tools according to the described data

**handling of Data Exchange Points** d

*Rationale:* Tool interoperability *Dependencies:* [\[RS\\_METH\\_00084\]](#page-22-1)

–

**tributed development process** d

*Dependencies:* [\[RS\\_METH\\_00083\]](#page-22-0)

exchange point.

methodology.

expectations using this profile.

product in a distributed development process.

*Use Case:* A ([VFB](#page-8-1)) system description shall only contain relevant information for the

This section specifies requirements, which are valid for the Adaptive Platform only.

23 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Rationale:* Exchange of AUTOSAR artifacts in distributed development

<span id="page-22-2"></span>**2.3 Requirements for the Adaptive Platform**

<span id="page-22-1"></span>**[RS\_METH\_00084] The AUTOSAR methodology shall relate templates to a dis-**

The AUTOSAR templates specify the language for describing an

AUTOSAR-based software or system. The methodology shall support the specification of a subset of the templates, which is used for a specific work

development of SW-Cs without the deployment to an [ECU](#page-7-6) network yet.

*Type:* valid

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* [CP](#page-7-3)

c*[\(RS\\_Main\\_00301\)](#page-9-15)*

*Type:* valid

*AppliesTo:* [CP](#page-7-3)

c*[\(RS\\_Main\\_00301\)](#page-9-15)*

<span id="page-23-0"></span>**2.3.1 Main Requirements**

*Type:* valid

*Dependencies:* –

*AppliesTo:* [AP](#page-7-4)

*Type:* valid

*Dependencies:* –

*AppliesTo:* [AP](#page-7-4)

applications.

–

c*[\(RS\\_Main\\_00150,](#page-9-5) [RS\\_Main\\_00060\)](#page-9-14)*

**stances of services of a system** d

machine.

–

c*[\(RS\\_Main\\_00505,](#page-10-4) [RS\\_Main\\_00320\)](#page-9-16)*

*Rationale:* Complete description of service instances within a system.

**a system** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**Application** d

*Type:* valid

<span id="page-23-1"></span>**[RS\_METH\_00201] The methodology shall explain how to design the services of**

The methodology shall explain how to describe services for service-oriented communication used in an Adaptive AUTOSAR system. The service interfaces

consist of methods, events and fields, which need to be specified.

*Rationale:* Consistent description of the information that is exchanged between

*Use Case:* Specify a service interface, which consists of three events and one method.

<span id="page-23-2"></span>**[RS\_METH\_00206] The methodology shall explain how to configure the in-**

*Use Case:* Define if service instances are required or provided as well as their search or offer criteria for service-oriented communication.

<span id="page-23-3"></span>**[RS\_METH\_00202] The methodology shall explain how to develop an Adaptive**

5

24 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

The methodology shall explain the necessary steps for the deployment of services. This starts with the configuration of the deployment of service interfaces for the chosen network binding. The methodology shall further describe how service instances are defined and configured for a specific

4

*Rationale:* Clear navigation with a description of possible development approaches for the

*Use Case:* Design a model of the software component with all necessary ports in order to

<span id="page-24-0"></span>**[RS\_METH\_00203] The methodology shall explain the high-level usage of the**

integrate applications onto the Adaptive Platform.

*Rationale:* Methodology consistency using the Manifest Specification

how the manifest will be used for configuration purposes.

*Use Case:* The Execution Manifest is used for describing all process related aspects of an

<span id="page-24-1"></span>**[RS\_METH\_00207] The methodology shall explain how to develop Platform Soft-**

*Description:* The methodology shall explain how to develop the functional clusters for an

*Use Case:* Development of the Execution and Communication Management of an

5

25 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

The manifest contains all necessary information that is needed in order to

The methodology shall explain how this information will be collected, for the machine, the service instances as well as for the application itself, and later on

implementing the Adaptive Application.

application developer.

use the service interfaces.

An Adaptive Application is developed based on the service interfaces. The methodology shall describe the necessary activities for first designing and then

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* [AP](#page-7-4)

**Manifest Specification** d

*Type:* valid

*AppliesTo:* [AP](#page-7-4)

c*[\(RS\\_Main\\_00503\)](#page-10-5)*

*Type:* valid

*Dependencies:* –

–

c*[\(RS\\_Main\\_00080,](#page-9-13) [RS\\_Main\\_00150\)](#page-9-5)*

*Dependencies:* [\[RS\\_METH\\_00208\]](#page-13-0)

–

**ware for the Adaptive Platform** d

executable.

Adaptive Platform. *Rationale:* Efficient development of Adaptive Platform.

Adaptive Platform.

4

<span id="page-25-0"></span>**[RS\_METH\_00204] The methodology shall describe how to configure a machine**

the machine so that software can be deployed on it.

*Rationale:* Deployment or updating of software without adapting machine configuration.

*Use Case:* Configuration of all ports and IP addresses on the machine for service-oriented

<span id="page-25-1"></span>**[RS\_METH\_00205] The methodology shall describe how to deploy software on**

package and how it is deployed on the Adaptive Platform.

26 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

*Rationale:* Complete description of application development workflow until software is

A SW package is the smallest unit for deployment onto an Adaptive AUTOSAR Platform instance. The methodology shall describe the content of a SW

The methodology shall describe the different steps for defining and configuring

These steps shall be independent of other development steps in order to ensure that software can be easily uploaded later without a new configuration

*AppliesTo:* [AP](#page-7-4)

c*[\(RS\\_Main\\_00002\)](#page-9-17)*

**for the Adaptive Platform** d

*Type:* valid

*Dependencies:* – *AppliesTo:* [AP](#page-7-4)

–

of the machine.

communication.

–

c*[\(RS\\_Main\\_00503,](#page-10-5) [RS\\_Main\\_00002\)](#page-9-17)*

deployed.

–

c*[\(RS\\_Main\\_00503,](#page-10-5) [RS\\_Main\\_00150\)](#page-9-5)*

*Use Case:* Downloading and deploying a software update.

**the Adaptive Platform** d

*Type:* valid

*Dependencies:* – *AppliesTo:* [AP](#page-7-4)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-26-0"></span>**3 Change History**

none

none

none

none

none

none

none

<span id="page-26-1"></span>**3.1 Change History FO 20-11**

<span id="page-26-2"></span>**3.1.1 Added Requirements in R20-11**

<span id="page-26-3"></span>**3.1.2 Changed Requirements in R20-11**

<span id="page-26-4"></span>**3.1.3 Deleted Requirements in R20-11**

<span id="page-26-5"></span>**3.2 Change History FO 19-11**

<span id="page-26-6"></span>**3.2.1 Added Requirements in R19-11**

<span id="page-26-7"></span>**3.2.2 Changed Requirements in R19-11**

<span id="page-26-8"></span>**3.2.3 Deleted Requirements in R19-11**

<span id="page-26-9"></span>**3.3 Change History FO 1.5.1**

<span id="page-26-10"></span>**3.3.1 Added Requirements in 1.5.1**

27 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

The methodology shall support configuration of parameters with different

The methodology shall explain the high-level usage of the Manifest Specifi-

The methodology shall support the data exchange between different stake-

<span id="page-27-0"></span>**3.3.2 Changed Requirements in 1.5.1**

<span id="page-27-1"></span>**3.3.3 Deleted Requirements in 1.5.1**

<span id="page-27-2"></span>**3.4 Change History FO 1.5.0**

<span id="page-27-3"></span>**3.4.1 Added Requirements in FO 1.5.0**

<span id="page-27-4"></span>**3.4.2 Changed Requirements in FO 1.5.0**

binding time.

cation

holders

<span id="page-27-5"></span>**3.4.3 Deleted Requirements in FO 1.5.0**

<span id="page-27-6"></span>**3.5 Change History FO 1.4.0**

<span id="page-27-7"></span>**3.5.1 Added Requirements in FO 1.4.0**

[\[RS\\_METH\\_00074\]](#page-19-2) The methodology shall specify binding times

[\[RS\\_METH\\_00075\]](#page-20-0) The methodology shall specify the tasks of resolving variant

[\[RS\\_METH\\_00076\]](#page-20-1) The methodology shall specify a work product for values of variant selectors

**Table 3.1: Changed Requirements in 1.5.0**

28 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

**Number Heading**

[\[RS\\_METH\\_00062\]](#page-19-1)

[\[RS\\_METH\\_00203\]](#page-24-0)

[\[RS\\_METH\\_00208\]](#page-13-0)

none

N/A

none

none

none

<span id="page-28-0"></span>**3.5.2 Changed Requirements in FO 1.4.0**

<span id="page-28-1"></span>**3.5.3 Deleted Requirements in FO 1.4.0**

<span id="page-28-2"></span>**3.6 Change History FO 1.3.0**

**Id Heading**

**Id Heading**

<span id="page-28-3"></span>**3.6.1 Added Requirements in FO 1.3.0**

plates

<span id="page-28-4"></span>**3.6.2 Changed Requirements in FO 1.3.0**

AUTOSAR platforms

AUTOSAR ECUs

OEMs and suppliers

system of the OEM

model

work product

ment process

system of the supplier

[\[RS\\_METH\\_00033\]](#page-21-2) The methodology should support the VFB concept

[\[RS\\_METH\\_00066\]](#page-17-1) The methodology shall allow activities that reference tools

[\[RS\\_METH\\_00200\]](#page-12-1) The methodology shall support building a system consisting of several

[\[RS\\_METH\\_00208\]](#page-13-0) The methodology shall explain the high-level usage of the AUTOSAR tem-

**Table 3.2: Added Requirements in FO 1.3.0**

[\[RS\\_METH\\_00016\]](#page-12-0) The methodology shall support building a system of both AUTOSAR and Non-

[\[RS\\_METH\\_00077\]](#page-15-0) The methodology shall support different views on the SW-C structure by

[\[RS\\_METH\\_00078\]](#page-15-1) The methodology shall explain the typical usage of different views on the

[\[RS\\_METH\\_00079\]](#page-16-0) The methodology shall explain the typical usage of different views on the

[\[RS\\_METH\\_00069\]](#page-18-2) It shall be possible to add precise and human readable documentation to each

[\[RS\\_METH\\_00084\]](#page-22-1) The AUTOSAR methodology shall relate templates to a distributed develop-

29 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

[\[RS\\_METH\\_00042\]](#page-17-2) The methodology shall incorporate the usage of industry standard tools [\[RS\\_METH\\_00056\]](#page-18-1) The AUTOSAR methodology shall not be bound to a particular life-cycle

[\[RS\\_METH\\_00015\]](#page-16-2) The methodology shall be independent of programming languages

[\[RS\\_METH\\_00201\]](#page-23-1) The methodology shall explain how to design the services of a system [\[RS\\_METH\\_00202\]](#page-23-3) The methodology shall explain how to develop an Adaptive Application

[\[RS\\_METH\\_00006\]](#page-11-3) The methodology shall explain how to build an AUTOSAR system [\[RS\\_METH\\_00041\]](#page-11-4) The methodology shall support top-down and bottom-up approaches

[\[RS\\_METH\\_00032\]](#page-14-0) The methodology shall support different levels of abstractions

[\[RS\\_METH\\_00020\]](#page-14-1) The methodology shall support round-trip engineering

N/A

N/A

[\[RS\\_METH\\_00203\]](#page-24-0) The methodology shall explain the high-level usage of the Manifest Specifica-

[\[RS\\_METH\\_00204\]](#page-25-0) The methodology shall describe how to configure a machine for the Adaptive

[\[RS\\_METH\\_00205\]](#page-25-1) The methodology shall describe how to deploy software on the Adaptive Plat-

[\[RS\\_METH\\_00206\]](#page-23-2) The methodology shall explain how to configure the instances of services of

[\[RS\\_METH\\_00207\]](#page-24-1) The methodology shall explain how to develop Platform Software for the

**Table 3.3: Changed Requirements in FO 1.3.0**

RS\_METH\_00017 Methodology shall clearly define what is standardized and what is not stan-

RS\_METH\_00002 Methodology shall explain the typical usage of SW-C template

RS\_METH\_00038 Methodology shall support the C programming language

RS\_METH\_00003 Methodology shall explain the typical usage of BSW Module Template RS\_METH\_00004 Methodology shall explain the typical usage of the ECU Configuration tem-

RS\_METH\_00005 Methodology shall explain the typical usage of the System Template RS\_METH\_00081 Methodology shall explain the typical usage of Safety Extensions

RS\_METH\_00082 Methodology shall explain the typical usage of Diagnostic Extract Template

RS\_METH\_00051 Work products shall have a reference(s) to metaclass(es) in the Autosar Meta-

RS\_METH\_00054 Work Products shall not have circular references with other work products

RS\_METH\_00010 Methodology should define rules to translate methodology model into a doc-

RS\_METH\_00067 Methodology document shall include hyperlinks between Activities, Roles,

**Table 3.4: Deleted Requirements in FO 1.3.0**

30 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

RS\_METH\_00057 AUTOSAR methodology shall support traceability to external artifacts

Work Products, and Guidance

RS\_METH\_00052 It must be possible to avoid duplication of data in Work Products

RS\_METH\_00061 Methodology shall describe the change of existing work products RS\_METH\_00027 Methodology shall define unambiguous guidance terminology

tion

form

<span id="page-29-0"></span>**3.6.3 Deleted Requirements in FO 1.3.0**

**Id Heading**

Platform

a system

dardized

plate

RS\_METH\_00021 Methodology shall define Activities RS\_METH\_00043 Activities shall have a purpose

RS\_METH\_00048 Activities shall include roles

model

RS\_METH\_00028 Methodology shall define Roles RS\_METH\_00064 Roles shall have a description RS\_METH\_00009 Methodology should be modeled

ument

RS\_METH\_00046 Activities shall have input work products RS\_METH\_00047 Activities shall have output work products

RS\_METH\_00025 Methodology shall define Work products RS\_METH\_00050 Work products shall have a description

Adaptive Platform

<span id="page-30-0"></span>**3.7 Change History FO 1.2.0**

N/A

N/A

<span id="page-30-1"></span>**3.7.1 Added Requirements in FO 1.2.0**

<span id="page-30-2"></span>**3.7.2 Changed Requirements in FO 1.2.0**

[\[RS\\_METH\\_00018\]](#page-13-1) Methodology shall be modular

ers

[\[RS\\_METH\\_00020\]](#page-14-1) Methodology shall support iterations

of the OEM

process

<span id="page-30-3"></span>**3.7.3 Deleted Requirements in FO 1.2.0**

<span id="page-30-4"></span>**3.8 Change History FO 1.1.0**

**Id Heading**

<span id="page-30-5"></span>**3.8.1 Added Requirements in FO 1.1.0**

form

system

Platform

of the Supplier

[\[RS\\_METH\\_00006\]](#page-11-3) Methodology shall explain how Autosar system is built [\[RS\\_METH\\_00041\]](#page-11-4) Methodology shall support Bottom/Up Approach

[\[RS\\_METH\\_00032\]](#page-14-0) The methodology shall respect the different levels of abstractions

[\[RS\\_METH\\_00015\]](#page-16-2) Methodology shall be independent of programming language [\[RS\\_METH\\_00066\]](#page-17-1) Methodology shall support activities that reference tools

[\[RS\\_METH\\_00042\]](#page-17-2) Methodology shall incorporate the usage of industry standard tools [\[RS\\_METH\\_00056\]](#page-18-1) AUTOSAR methodology shall not be bound to a particular lifecycle model

[\[RS\\_METH\\_00201\]](#page-23-1) Methodology shall explain how to design the services of a system [\[RS\\_METH\\_00202\]](#page-23-3) Methodology shall explain how to develop an Adaptive Application

[\[RS\\_METH\\_00203\]](#page-24-0) Methodology shall explain the high-level usage of the Manifest Specification [\[RS\\_METH\\_00204\]](#page-25-0) Methodology shall describe how to configure a machine for the Adaptive Plat-

[\[RS\\_METH\\_00205\]](#page-25-1) Methodology shall describe how to deploy software on the Adaptive Platform [\[RS\\_METH\\_00206\]](#page-23-2) Methodology shall explain how to configure the instances of services of a

[\[RS\\_METH\\_00207\]](#page-24-1) Methodology shall explain how to develop Platform Software for the Adaptive

31 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

[\[RS\\_METH\\_00077\]](#page-15-0) Methodology shall explain the typical interaction between OEMs and suppli-

[\[RS\\_METH\\_00078\]](#page-15-1) Methodology shall explain the typical usage of different views on the system

[\[RS\\_METH\\_00079\]](#page-16-0) Methodology shall explain the typical usage of different views on the system

[\[RS\\_METH\\_00084\]](#page-22-1) AUTOSAR methodology shall relate templates to a distributed development

**Table 3.5: Changed Requirements in FO 1.2.0**

**Id Heading**

**Table 3.6: Added Requirements in FO 1.1.0**

32 of 32 Document ID 362: AUTOSAR\_RS\_Methodology

<span id="page-31-0"></span>**3.8.2 Changed Requirements in FO 1.1.0**

<span id="page-31-1"></span>**3.8.3 Deleted Requirements in FO 1.1.0**

N/A

N/A