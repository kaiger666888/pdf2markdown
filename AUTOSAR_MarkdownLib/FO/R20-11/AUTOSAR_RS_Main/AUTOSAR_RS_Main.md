Requirement from concept Signal Service Translation set to valid Extended support for deployment and reallocation of AUTOSAR Application Software to AP and CP

Added requirement from concept

 Added requirement from concept Signal Service Translation Changed Document Status from

Restructuring of RS\_Main by

Platform Level candidates

splitting into functional and nonfunctional requirements, separating

 New requirements from concepts TLS (Draft), Bus Mirroring, ARTI

Improvement of requirements for

topics like Security and

Communication

Editorial Changes

Final to published

No content changes

VFB++

(Draft)

1 of 54 Document ID 54: AUTOSAR\_RS\_Main

**Document Title** Main Requirements

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R20-11

**Document Identification No** 54

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2019-03-29 1.5.1 AUTOSAR

2018-10-31 1.5.0 AUTOSAR

 Improvement of definition of selected requirements

communication protocol

New requirement for logging

Alignment of requirement

Introduced RS Methodology

 Introduced RS Communication Management requirements Editorial review for AP and CP

communication requirements

--Migration of document to standard

Support of intelligent transportation

Support of profile data exchange

Support of crypto interfaces

 New requirement for Secure Onboard Communication New requirement for naming schemes and conventions

Update of tracing information

 Differentiation of AP requirements Improvement of readability and focus scope of requirements

abstraction levels

Editorial review

requirements

application

"Foundation"--

systems

points

Added service oriented

main requirement Merge of overlapping

requirements

Corrections

Removal of information hiding as

2 of 54 Document ID 54: AUTOSAR\_RS\_Main

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2018-03-29 1.4.0 AUTOSAR

2017-12-08 1.3.0 AUTOSAR

2017-10-27 1.2.0 AUTOSAR

2017-03-31 1.1.0 AUTOSAR

2016-11-30 1.0.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

3 of 54 Document ID 54: AUTOSAR\_RS\_Main

**Document Change History**

Editorial changes

Template

incorporated Acceptance tests multicore support safety requirements

Cleanup outdated glossary

The following features are

Changed [RS\_Main\_00270]

Legal disclaimer revised

Legal disclaimer revised

extended

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Small layout adaptations made

Changed [Main90] and [Main 370]

 Updated format of requirements according to the Standardization

Update tracing to Project Objectives

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

Removed section "2.1 Recipients"

[RS\_Main\_00360], [Main370],

 Changed [RS\_Main\_00010], [Main50], [RS\_Main\_00080], [Main90], [RS\_Main\_00130], [RS\_Main\_00230], [Main240]

Changed [RS\_Main\_00160],

 Rationale and Use Case added Changed [RS\_Main\_00300],

Headline and Short description

Update of section 3.3 according to

Update of section 3.1.1

[RS\_Main\_00060], [RS\_Main\_00300], [RS\_Main\_00310], [RS\_Main\_00320], [RS\_Main\_00330], [RS\_Main\_00340], [RS\_Main\_00350],

[Main380] Use Case added Changed [Main20] Rationale extended

Rationale added

[RS\_Main\_00280]

[RS\_Main\_00310]

written in active

changes of 3.1.1

Initial release

Changed [RS\_Main\_00011],

4 of 54 Document ID 54: AUTOSAR\_RS\_Main

**Document Change History**

**Date Release Changed by Change Description**

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

5 of 54 Document ID 54: AUTOSAR\_RS\_Main

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

6 of 54 Document ID 54: AUTOSAR\_RS\_Main

4.2.7 [\[RS\\_Main\\_00127\] AUTOSAR shall provide generic test cases](#page-22-0) 23 4.2.8 [\[RS\\_Main\\_00160\] AUTOSAR shall provide means to describe interfaces](#page-22-1) 

1 Scope of the document [..................................................................................](#page-9-0) 10 2 [How to read this document.............................................................................](#page-10-0) 11 2.1 Conventions used [..................................................................................](#page-10-1) 11 2.2 [Acronyms and Abbreviations.................................................................](#page-11-0) 12 3 Requirements Tracing [....................................................................................](#page-12-0) 13 4 [Requirements Specification............................................................................](#page-14-0) 15 4.1 [Functional Requirements.......................................................................](#page-14-1) 15

[embedded real-time systems](#page-14-2) 15

[interface for communication between Applications](#page-14-3) 15

[vehicle VFB communications independent of platform](#page-15-0) 16

[communication mechanisms for applications](#page-15-1) 16

[gateways](#page-16-0) 17

[runtime, for production and services purposes](#page-16-1) 17

[communication protocols](#page-16-2) 17

[mode management on Application, ECU and System level](#page-17-0) 18

[communication](#page-18-0) 19

[signal-based and service-oriented communication](#page-18-2) 19

[related systems](#page-19-2) 20

[systems](#page-20-0) 21

[support the development of highly available systems](#page-20-1) 21

[safety related systems](#page-21-0) 22

[component model for Application Software](#page-21-1) 22

[application level \(RTE\) and bus level](#page-21-2) 22

[of the entire system](#page-22-1) 23

4.1.9 [\[RS\\_Main\\_00491\] AUTOSAR shall provide means for logging](#page-17-1) 18

4.1.11 [\[RS\\_Main\\_01001\] AUTOSAR shall support intra ECU communication](#page-18-1) 19

4.1.13 [\[RS\\_Main\\_00700\] AUTOSAR shall be compliant with ISO 14229-2](#page-19-0) 20 4.2 [Non-Functional Requirements...............................................................](#page-19-1) 20

4.1.1 [\[RS\\_Main\\_00001\] AUTOSAR shall provide a software platform for](#page-14-2) 

4.1.2 [\[RS\\_Main\\_00060\] AUTOSAR shall provide a standardized software](#page-14-3) 

4.1.4 [\[RS\\_Main\\_00140\] AUTOSAR shall provide network independent](#page-15-1) 

4.1.3 [\[RS\\_Main\\_00653\] AUTOSAR shall provide an abstract description of the](#page-15-0) 

4.1.5 [\[RS\\_Main\\_00230\] AUTOSAR shall support network topologies including](#page-16-0) 

4.1.6 [\[RS\\_Main\\_00260\] AUTOSAR shall provide diagnostics means during](#page-16-1) 

4.1.7 [\[RS\\_Main\\_00280\] AUTOSAR shall support standardized automotive](#page-16-2) 

4.1.8 [\[RS\\_Main\\_00460\] AUTOSAR shall standardize methods to organize](#page-17-0) 

4.1.12 [\[RS\\_Main\\_00652\] AUTOSAR shall support the translation between](#page-18-2) 

4.2.1 [\[RS\\_Main\\_00010\] AUTOSAR shall support the development of safety](#page-19-2) 

4.2.2 [\[RS\\_Main\\_00011\] AUTOSAR shall support the development of reliable](#page-20-0) 

4.2.4 [\[RS\\_Main\\_00030\] AUTOSAR shall support development processes for](#page-21-0) 

[interoperability of AUTOSAR implementations \(ICC1 level\) on](#page-21-2) 

4.2.3 [\[RS\\_Main\\_00012\] AUTOSAR shall provide a software platform to](#page-20-1) 

4.2.5 [\[RS\\_Main\\_00080\] AUTOSAR shall provide means to describe a](#page-21-1) 

4.2.6 [\[RS\\_Main\\_00120\] AUTOSAR shall provide means to assure](#page-21-2) 

4.1.10 [\[RS\\_Main\\_00510\] AUTOSAR shall support secure onboard](#page-18-0) 

**Table of Content**

7 of 54 Document ID 54: AUTOSAR\_RS\_Main

4.3.12 [\[RS\\_Main\\_00261\] AUTOSAR shall provide means for calibration](#page-33-2) 34

4.2.9 [\[RS\\_Main\\_00161\] AUTOSAR shall provide a unified way to describe](#page-23-0) 

4.2.10 [\[RS\\_Main\\_00190\] AUTOSAR shall support standardized interoperability](#page-23-1) 

4.2.11 [\[RS\\_Main\\_00200\] AUTOSAR specifications shall allow resource efficient](#page-23-2) 

4.2.12 [\[RS\\_Main\\_00250\] AUTOSAR methodology shall provide a predefinition](#page-24-0) 

4.2.13 [\[RS\\_Main\\_00300\] AUTOSAR shall provide data exchange formats to](#page-24-1)  [support work-share in large inter and intra company development](#page-24-1) 

4.2.14 [\[RS\\_Main\\_00320\] AUTOSAR shall provide formats to specify system](#page-25-0) 

4.2.16 [\[RS\\_Main\\_00350\] AUTOSAR specifications shall be analyzable and](#page-25-2) 

4.2.20 [\[RS\\_Main\\_00507\] AUTOSAR shall reflect the stages of a software](#page-27-1) 

4.2.21 [\[RS\\_Main\\_00514\] AUTOSAR shall support the development of secure](#page-28-0) 

4.3.1 [\[RS\\_Main\\_00002\] AUTOSAR shall provide a software platform for high](#page-28-2) 

4.3.2 [\[RS\\_Main\\_00400\] AUTOSAR shall provide a layered software](#page-29-0) 

4.3.3 [\[RS\\_Main\\_00150\] AUTOSAR shall support the deployment and](#page-29-1) 

4.3.4 [\[RS\\_Main\\_00410\] AUTOSAR shall provide specifications for routines](#page-30-0)  [commonly used by Application Software to support sharing and](#page-30-0) 

4.3.7 [\[RS\\_Main\\_00420\] AUTOSAR shall use established software standards](#page-31-0) 

4.3.8 [\[RS\\_Main\\_00440\] AUTOSAR shall standardize access to non-volatile](#page-32-0) 

4.3.9 [\[RS\\_Main\\_00445\] AUTOSAR shall standardize access to crypto-specific](#page-32-1) 

4.3.10 [\[RS\\_Main\\_00170\] AUTOSAR shall provide secure access to ECU data](#page-33-0) 

4.3.11 [\[RS\\_Main\\_00650\] AUTOSAR shall support up -](#page-33-1) and download of data

4.3.13 [\[RS\\_Main\\_00026\] AUTOSAR shall](#page-35-0) support high speed and high

[support according methods to demonstrate the achievement of safety](#page-25-2) 

4.2.17 [RS\_Main\_00360] [AUTOSAR shall support variant management](#page-26-0) 27 4.2.18 [\[RS\\_Main\\_00480\] AUTOSAR shall support the test of implementations](#page-26-1) 27 4.2.19 [\[RS\\_Main\\_00500\] AUTOSAR shall provide naming conventions](#page-27-0) 28

4.2.15 [\[RS\\_Main\\_00340\] AUTOSAR shall support the continuous timing](#page-25-1) 

[software systems deployed to Adaptive and / or Classic platforms](#page-23-0) 24

[with non-AUTOSAR software](#page-23-1) 24

[implementations](#page-23-2) 24

[of typical roles and activities](#page-24-0) 25

[groups](#page-24-1) 25

[development](#page-25-0) 26

[requirement analysis](#page-25-1) 26

[related properties](#page-25-2) 26

[system development in a formal model description](#page-27-1) 28

[systems](#page-28-0) 29 4.3 [Platform Level Candidates.....................................................................](#page-28-1) 29

[performance computing platforms](#page-28-2) 29

[architecture](#page-29-0) 30

[reallocation of AUTOSAR Application Software](#page-29-1) 30

[optimization](#page-30-0) 31

[and consolidate de-facto standards for basic software functionality](#page-31-0) 32

[memory](#page-32-0) 33

[HW and SW](#page-32-1) 33

[and services](#page-33-0) 34

[and software](#page-33-1) 34

[bandwidth communication between executed SW](#page-35-0) 36

4.3.5 [\[RS\\_Main\\_00501\] AUTOSAR shall support redundancy concepts](#page-30-1) 31 4.3.6 [\[RS\\_Main\\_00511\] AUTOSAR shall support virtualization](#page-30-2) 31

8 of 54 Document ID 54: AUTOSAR\_RS\_Main

4.3.14 [\[RS\\_Main\\_01002\] AUTOSAR shall support service-oriented](#page-35-1) 

4.3.16 [\[RS\\_Main\\_01025\] AUTOSAR shall support debugging of software on](#page-36-0) 

4.3.17 [\[RS\\_Main\\_01026\] AUTOSAR shall support tracing and profiling on the](#page-36-1) 

4.3.19 [\[RS\\_Main\\_00503\] AUTOSAR shall support change of communication](#page-38-1) 

4.3.20 [\[RS\\_Main\\_01004\] AUTOSAR shall support standards for wireless off-](#page-38-2)

4.3.21 [\[RS\\_Main\\_01008\] AUTOSAR shall provide secure communication with](#page-39-0) 

4.3.22 [\[RS\\_Main\\_01005\] AUTOSAR shall establish communication paths](#page-39-1) 

4.3.23 [\[RS\\_Main\\_01007\] AUTOSAR communication shall assure quality of](#page-39-2) 

4.3.24 [\[RS\\_Main\\_00049\] AUTOSAR shall provide an Execution Management](#page-40-0) 

4.3.25 [\[RS\\_Main\\_00050\] AUTOSAR shall provide an Execution Framework](#page-40-1) 

4.3.26 [\[RS\\_Main\\_00106\] AUTOSAR shall provide the possibility to extend the](#page-41-0) 

4.3.28 [\[RS\\_Main\\_00430\] AUTOSAR shall support established automotive](#page-42-1) 

4.3.30 [RS\_Main\_00450] [AUTOSAR shall standardize access to general](#page-43-0) 

4.3.32 [\[RS\\_Main\\_00180\] AUTOSAR shall provide mechanisms to protect](#page-45-0) 

4.3.34 [\[RS\\_Main\\_00310\] AUTOSAR shall](#page-46-0) support hierarchical Application

4.3.31 [\[RS\\_Main\\_00651\] AUTOSAR shall support mirroring of CAN, LIN, and](#page-44-0) 

4.3.33 [\[RS\\_Main\\_00301\] AUTOSAR shall specify profiles for data exchange to](#page-45-1)  [support work-share in large inter-](#page-45-1) and intra-company development

4.3.35 [\[RS\\_Main\\_00270\] AUTOSAR shall provide mitigation strategies towards](#page-46-1) 

4.3.36 [\[RS\\_Main\\_00121\] Acceptance tests shall minimize test effort and test](#page-47-0) 

4.3.37 [\[RS\\_Main\\_00122\] Acceptance tests shall test interoperability of BSW](#page-48-0) 

4.3.38 [\[RS\\_Main\\_00123\] Acceptance tests shall test interoperability of BSW](#page-48-1) 

4.3.18 [\[RS\\_Main\\_00513\] AUTOSAR shall support language bindings for](#page-38-0) 

4.3.15 [\[RS\\_Main\\_01003\] AUTOSAR shall support data-oriented](#page-35-2) 

[communication](#page-35-1) 36

[communication](#page-35-2) 36

[the target and onboard](#page-36-0) 37

[target and onboard](#page-36-1) 37

[different programming languages](#page-38-0) 39

[and application software at runtime.](#page-38-1)⌈ 39

[board communication](#page-38-2) 39

[off-board entities](#page-39-0) 40

[dynamically](#page-39-1) 40

[service on communication](#page-39-2) 40

[for running multiple applications](#page-40-0) 41

[software with new SWCs without recompiling the platform foundation](#page-41-0) 42

[communication standards](#page-42-1) 43

[purpose I/O](#page-43-0) 44

[FlexRay to CAN, FlexRay, Ethernet, or proprietary networks](#page-44-0) 45

[intellectual property in a shared development process](#page-45-0) 46

[groups](#page-45-1) 46

[Software design methods](#page-46-0) 47

[new releases](#page-46-1) 47

[costs](#page-47-0) 48

[implementations of one AUTOSAR release in one vehicle network](#page-48-0) 49

[implementations in vehicle networks](#page-48-1) 49

[towards applications to implement concurrent application internal control](#page-40-1)  [flows](#page-40-1) 41

4.3.27 [\[RS\\_Main\\_00100\] AUTOSAR shall provide standardized Basic Software](#page-42-0) 43

4.3.29 [\[RS\\_Main\\_00435\] AUTOSAR shall support automotive microcontrollers](#page-42-2) 43

9 of 54 Document ID 54: AUTOSAR\_RS\_Main

4.3.39 [\[RS\\_Main\\_00124\] Acceptance tests shall test interoperability of BSW](#page-49-0) 

4.3.41 [\[RS\\_Main\\_00128\] Acceptance tests shall cover a commonly agreed](#page-50-0) 

4.3.44 [\[RS\\_Main\\_00285\] AUTOSAR shall support protocols for Intelligent](#page-51-2) 

4.3.40 [\[RS\\_Main\\_00125\] Acceptance tests shall provide means to measure the](#page-49-1) 

[implementations to applications](#page-49-0) 50

[BSW implementation maturity](#page-49-1) 50

[subset of AUTOSAR requirements](#page-50-0) 51

[Transportation Systems](#page-51-2) 52

4.3.42 [\[RS\\_Main\\_00490\] AUTOSAR processes shall be compliant to ISO26262](#page-51-0) 52 4.3.43 [\[RS\\_Main\\_00512\] AUTOSAR shall support time synchronization](#page-51-1) 52

5 References [.....................................................................................................](#page-53-0) 54

10 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-9-0"></span>**1 Scope of the document**

its link to the AUTOSAR objectives.

have to be evaluated after FO 1.5.0..

development partnership.

requirements.

Each partner has committed to the overall project objectives (PO) of AUTOSAR. The objectives are listed in the AUTOSAR Standard Info Pack V3.3 or in subsequent documents. AUTOSAR Standard Info Pack is an official communication paper of

These objectives are not directly usable and have to be refined in order to generate

The goal of this document is to define the main requirements of AUTOSAR including

The term AUTOSAR is used as a synonym of the development partnership and the

As of FO R1.5.0 the requirement specification is following a preliminary structure for the future introduction of the RS\_Platform document. Requirements on RS\_Main level are included in chapters [4.1](#page-14-1) [Functional Requirements](#page-14-1) and [4.2](#page-19-1) [Non-Functional](#page-19-1)  [Requirements.](#page-19-1) Platform Level requirements in chapter [4.3](#page-28-1) [Platform Level Candidates](#page-28-1)

the specific technical requirements. For this purpose, the AUTOSAR Main Requirements are established as a fundamental base to derive these specific

technical product AUTomotive Open System ARchitecture.

11 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-10-0"></span>**2 How to read this document**

**2.1 Conventions used**

modifies the force of these words.

of the specification.

choosing a different course.

behavior described with this label.

indicate requirements.

Force IETF.

<span id="page-10-1"></span>to this unique ID rather than chapter or page numbers!

Each requirement has its unique identifier starting with the prefix "RS\_Main\_" (for "Main Requirement"). For any review annotations, remarks or questions, please refer

The following verbal forms for the expression of obligation shall be used to

Note that the requirement level of the document in which they are used

is an absolute requirement of the specification.

product while another vendor may omit the same item.

(except, of course, for the feature the option provides.)

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in

this document are to be interpreted as follows, based on Internet Engineering Task

 **MUST**: This word, or the adjective "LEGALLY REQUIRED", means that the definition is an absolute requirement of the specification due to legal issues. **MUST NOT**: This phrase, or the phrase "MUST NOT", means that the definition is an absolute prohibition of the specification due to legal issues. **SHALL**: This phrase, or the adjective "REQUIRED", means that the definition

**SHALL NOT**: This phrase means that the definition is an absolute prohibition

 **SHOULD**: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 **SHOULD NOT**: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed efore implementing any

 **MAY**: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option

12 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-11-0"></span>**2.2 Acronyms and Abbreviations**

All acronyms and abbreviations used throughout this document are included in the official AUTOSAR glossary [Glossary]. For respective explanation please see there.

13 of 54 Document ID 54: AUTOSAR\_RS\_Main

The following table references the requirements specified in **[\[RS\\_ProjectObjectives\]](#page-53-1)**

RS\_Main\_01005

RS\_Main\_00653

RS\_Main\_00060, RS\_Main\_00100, RS\_Main\_00120, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00130, RS\_Main\_00140, RS\_Main\_00150, RS\_Main\_00270, RS\_Main\_00310, RS\_Main\_00400, RS\_Main\_00410, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00450, RS\_Main\_00460, RS\_Main\_00480, RS\_Main\_00507, RS\_Main\_00513, RS\_Main\_00652, RS\_Main\_01001, RS\_Main\_01002, RS\_Main\_01003

RS\_Main\_00060, RS\_Main\_00121, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00130, RS\_Main\_00140, RS\_Main\_00200, RS\_Main\_00230, RS\_Main\_00310, RS\_Main\_00360, RS\_Main\_00400, RS\_Main\_00511, RS\_Main\_00653, RS\_Main\_01001,

RS\_Main\_00001, RS\_Main\_00002, RS\_Main\_00190, RS\_Main\_00280, RS\_Main\_00285, RS\_Main\_00410,

RS\_Main\_00001, RS\_Main\_00002, RS\_Main\_00049, RS\_Main\_00050, RS\_Main\_00080, RS\_Main\_00106, RS\_Main\_00120, RS\_Main\_00170, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00280, RS\_Main\_00285, RS\_Main\_00320, RS\_Main\_00410, RS\_Main\_00430, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00450, RS\_Main\_00460, RS\_Main\_00510, RS\_Main\_00513, RS\_Main\_00650, RS\_Main\_00653, RS\_Main\_00700,

RS\_Main\_00010, RS\_Main\_00011, RS\_Main\_00012, RS\_Main\_00030, RS\_Main\_00170, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00280, RS\_Main\_00285, RS\_Main\_00340, RS\_Main\_00350, RS\_Main\_00435, RS\_Main\_00480, RS\_Main\_00490, RS\_Main\_00491, RS\_Main\_00501, RS\_Main\_00503, RS\_Main\_00510, RS\_Main\_00512, RS\_Main\_00514, RS\_Main\_00650, RS\_Main\_00651, RS\_Main\_00700, RS\_Main\_01007

RS\_Main\_00060, RS\_Main\_00080, RS\_Main\_00100, RS\_Main\_00106, RS\_Main\_00120, RS\_Main\_00121, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00125, RS\_Main\_00127, RS\_Main\_00128, RS\_Main\_00160, RS\_Main\_00161, RS\_Main\_00180, RS\_Main\_00250, RS\_Main\_00300, RS\_Main\_00301, RS\_Main\_00310, RS\_Main\_00320, RS\_Main\_00400, RS\_Main\_00420, RS\_Main\_00480, RS\_Main\_00500, RS\_Main\_00651, RS\_Main\_01025, RS\_Main\_01026

RS\_Main\_00011, RS\_Main\_00012, RS\_Main\_00026, RS\_Main\_00030, RS\_Main\_00170, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00280, RS\_Main\_00285, RS\_Main\_00350, RS\_Main\_00420, RS\_Main\_00430, RS\_Main\_00435, RS\_Main\_00490, RS\_Main\_00507, RS\_Main\_00512, RS\_Main\_00652, RS\_Main\_00700

RS\_Main\_01004, RS\_Main\_01008

**Requirement Description Satisfied by**

<span id="page-12-0"></span>**3 Requirements Tracing**

and links to the fulfilments of these.

RS\_PO\_00001 AUTOSAR shall support

software.

RS\_PO\_00002 AUTOSAR shall support

RS\_PO\_00003 AUTOSAR shall be

RS\_PO\_00004 AUTOSAR shall define

RS\_PO\_00005 AUTOSAR shall support

RS\_PO\_00007 AUTOSAR shall enable

RS\_PO\_00009 AUTOSAR shall support

applicable international automotive standards and state-of-the-art technologies.

RS\_PO\_00010 - RS\_Main\_00285

the collaboration between partners.

the development of dependable systems.

the portability of

the scalability to different architectures and hardware variants.

domain agnostic.

an open architecture for automotive software.

14 of 54 Document ID 54: AUTOSAR\_RS\_Main

15 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-14-0"></span>**4 Requirements Specification** 

**embedded real-time systems**

**4.1.1 [RS\_Main\_00001] AUTOSAR shall provide a software platform for** 

*Rationale:* Real time systems are divided into hard and soft real time

**4.1.2 [RS\_Main\_00060] AUTOSAR shall provide a standardized software** 

*Description:* As the interface definition for applications is a prerequisite for

reuse of software AUTOSAR shall provide such a

AUTOSAR Application Software of one AUTOSAR Platform shall be identical, independent whether the Application Software is located on the same or on another ECU.

characteristics. This abstraction shall only be accessible to

**interface for communication between Applications**

standardized interface.

*Rationale:* From an application point of view the interface to other

*Use Case:* Application Software development independent from the underlying communication system.

[RS\_Main\_00130] AUTOSAR shall provide an abstraction from hardware

*Description:* AUTOSAR shall provide an abstraction from hardware

answer in a given time in a dedicated average.

AUTOSAR Classic Platform, which targets the domain of

systems. Hard real time systems always have to deliver the correct result in the given time whereas from soft real time systems it is demanded that they compute the correct

*Description:* AUTOSAR shall provide a software platform called

real-time systems.

*Use Case:* Drive and brake by wire systems

<span id="page-14-2"></span><span id="page-14-1"></span>**4.1 Functional Requirements**

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

*Dependencies:* -- *Supporting Material:* --

<span id="page-14-3"></span>⌋(RS\_PO\_00003, RS\_PO\_00004)

⌈

⌈

the software modules directly interacting with the hardware.

underlying hardware in order to be reused (e.g. on other

ECU with hardware B without changing the Application

vehicle VFB, independent of Classic, Adaptive of Non-

whilst allowing deferral of platform (Classic, Adaptive,

Software independent from the implemented communication

a prerequisite to support the reallocation of Application Software across ECUs that belong to the same Platform

communication to ECU B with FlexRay communication.

Requirement decomposition and traceability

Functional derivation and traceability

**4.1.4 [RS\_Main\_00140] AUTOSAR shall provide network independent** 

*Description:* AUTOSAR shall support the development of Application

*Rationale:* Independency from the underlying communication protocol is

*Use Case:* Reallocation of Application Software from ECU A with CAN

*Dependencies:* RS\_Main\_00080, RS\_Main\_00161, RS\_Main\_00507

*Rationale:* Application Software has to be independent from the

*Use Case:* Relocate application from one ECU with hardware A to a

**4.1.3 [RS\_Main\_00653] AUTOSAR shall provide an abstract description of the vehicle VFB communications independent of platform**

*Description:* AUTOSAR shall provide a means to abstractly model the

*Rationale:* To enable pure design of vehicle VFB communications –

AUTOSAR platforms.

Offboard) selection

**communication mechanisms for applications**

*Use Case:* Separation of views on the system

<span id="page-15-1"></span>⌋(RS\_PO\_00002, RS\_PO\_00003, RS\_PO\_00004)

protocol.

type.

hardware platforms)

Software.

*Applies to:* CP, FO

<span id="page-15-0"></span>⌋(RS\_PO\_00001, RS\_PO\_00002)

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Applies to:* CP, AP, FO

*Supporting Material:* Draft

*Type:* Valid

*Applies to:* CP, AP, FO

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

16 of 54 Document ID 54: AUTOSAR\_RS\_Main

17 of 54 Document ID 54: AUTOSAR\_RS\_Main

and offboard systems outside of the vehicle.

<span id="page-16-0"></span>⌋(RS\_PO\_00001, RS\_PO\_00002)

*Type:* Valid

*Applies to:* CP, AP

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

<span id="page-16-1"></span>⌋(RS\_PO\_00002)

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**including gateways**

**4.1.5 [RS\_Main\_00230] AUTOSAR shall support network topologies** 

*Description:* AUTOSAR shall support E/E architecture with different in-

*Rationale:* ECUs communicate via different communication systems. *Use Case:* Support of today's network topologies of E/E-architectures in

**4.1.6 [RS\_Main\_00260] AUTOSAR shall provide diagnostics means during** 

ISO14229) and communication protocols (UDS) to allow

vehicle network technologies. Interconnection of these networks via gateways, bridges, or repeaters shall be

platforms defined by AUTOSAR and platforms defined by

partners which are placed both in ECUs inside the vehicle

They are running different software platforms, defined by

*Description:* AUTOSAR shall support diagnostic standards (OBD and

*Use Case:* Perform diagnosis of Application Software or ECUs during

**4.1.7 [RS\_Main\_00280] AUTOSAR shall support standardized automotive** 

*Description*: AUTOSAR shall support the communication between

*Rationale:* Automotive networks consist of multiple communication

diagnostic access to the ECUs. *Rationale:* Standardized diagnostic access is required for field service

**runtime, for production and services purposes**

supported.

series production.

and admission.

other parties.

<span id="page-16-2"></span>⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

**communication protocols**

maintenance of the car.

18 of 54 Document ID 54: AUTOSAR\_RS\_Main

AUTOSAR or other parties.

Software as a product Smartphone integration

Highly Automated Driving

Communication with traffic light

**4.1.8 [RS\_Main\_00460] AUTOSAR shall standardize methods to organize mode management on Application, ECU and System level**

or react on modes of the ECU or vehicle. *Rationale:* The behavior of Application Software highly depends on the

management mechanisms for Application Software to control

or store application-internal information at runtime. This shall be possible without knowing anything about the ECU internal

the current status or current variable values of an application

provide information of the current state of an application's

overall mode of the ECU. Therefore the method of mode management has to be standardized to achieve the same behavior if Application Software is allocated on another ECU.

*Description:* AUTOSAR shall provide a method to configure mode

*Use Case:* Degradation of application functionality in certain power

**4.1.9 [RS\_Main\_00491] AUTOSAR shall provide means for logging**

memory usage/addressing.

might be needed.

state machine.

*Description:* AUTOSAR shall provide a unified way to monitor, distribute

*Rationale:* For development purpose additional meta information about

*Use Case:* Provide current values of application-internal variables,

modes.

Car-2-X communication, vehicle data storage

App interaction

<span id="page-17-0"></span>⌋(RS\_PO\_00003,RS\_PO\_00004,RS\_PO\_00005,RS\_PO\_00009)

*Use Case:* Heterogeneuos Architecture

*Applies to:* AP, CP

*Type:* Valid

*Applies to:* AP, CP

<span id="page-17-1"></span>⌋(RS\_PO\_00001, RS\_PO\_00004)

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* --

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

⌈

19 of 54 Document ID 54: AUTOSAR\_RS\_Main

based and service-oriented communication.

oriented communication, the rest of the vehicle however still

**4.1.12 [RS\_Main\_00652] AUTOSAR shall support the translation between** 

*Description:* AUTOSAR shall support the translation between signal-

*Rationale:* Adaptive Platform restricts communication to Service-

**signal-based and service-oriented communication**

*Supporting Material:* --

**communication**

*Type:* Valid

*Applies to:* AP, CP

<span id="page-18-1"></span>⌋(RS\_PO\_00004, RS\_PO\_00005)

*Type:* Valid

*Applies to:* CP, AP

<span id="page-18-2"></span>⌋(RS\_PO\_00002, RS\_PO\_00001)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

**4.1.10 [RS\_Main\_00510] AUTOSAR shall support secure onboard** 

inter ECU communication.

or eavesdropping.

*Rationale:* Dependable systems rely on authentic and trustworthy

*Description:* AUTOSAR shall provide means to check data authenticity,

Confidentiality ensures privacy of data. *Use Case:* Protection of on-board communication against manipulation

**4.1.11 [RS\_Main\_01001] AUTOSAR shall support intra ECU communication**

*Description:* AUTOSAR communication shall support intra ECU

SWC within the same ECU. *Use Case:* Several SWCs send signals to each other to exchange

*Rationale:* A SWC should be able to communicate with each another

communication.

algorithm data.

data integrity, optionally confidentiality and data freshness in

exchange of information between ECUs. Protecting and assuring data authenticity, data integrity and data freshness in inter ECU communication allows for the development of secure and safe systems by using the AUTOSAR platform.

<span id="page-18-0"></span>⌋(RS\_PO\_00005)

⌈

⌈

uses Signal-based communication means - therefore a translation of these two approaches has to be performed.

Data which is produced on an Adaptive Machine is

*Use Case:* Data which is produced on a Can ECU using signals is consumed at an Aadaptive Machine.

consumed on a FlexRay ECU.

**4.1.13 [RS\_Main\_00700] AUTOSAR shall be compliant with ISO 14229-2**

*Description:* AUTOSAR shall be compliant to the UDS session layer as

*Rationale:* The diagnostic in AUTOSAR shall be the central service handler for UDS diagnostics

defined in ISO 14229-2.

*Use Case:* Interaction with UDS compliant tester.

⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

<span id="page-19-2"></span><span id="page-19-1"></span>**4.2 Non-Functional Requirements**

**related systems**

*Type:* Valid

*Dependencies:* RS\_Main\_01002, RS\_Main\_01003

*Applies to:* CP, AP, FO

<span id="page-19-0"></span>⌋(RS\_PO\_00001, RS\_PO\_00009)

*Supporting Material:* --

*Type:* Draft

*Dependencies:* -- *Supporting Material:* --

*Applies to:* CP, AP, FO

⌈

⌈

20 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Rationale:* Facilitate the development of safety related systems by using

ensured on system level.

**4.2.1 [RS\_Main\_00010] AUTOSAR shall support the development of safety** 

*Description:* AUTOSAR Platforms shall support commonly used safety

mechanisms. This includes but is not limited to:

Safe inter ECU communication

 Mechanisms to ensure freedom of interference for Adaptive Applications, Functional Cluster, Software

Components and Basic Software Modules

 Measures to implement fail operational systems Templates to support the configuration and documentation of safety relevant aspects However, it cannot ensure safety for systems. This is to be

AUTOSAR platforms. Platforms designed for the support of safety related systems are needed for safety related ECUs like digital engine control units and electronic power steering

OEM provides safety or security related software for

order to support the development of reliable systems.

probability that platform services will operate satisfactorily at

a given point in time. It excludes both preventive and corrective maintenance downtime. Availability is limited to normal runtime behavior (excluding e.g. software update)

systems.

safety.

*Applies to:* CP, AP

*Dependencies:* -- *Supporting Material:* --

**systems**

*Type:* Valid

*Applies to:* CP, AP

<span id="page-20-1"></span>⌋(RS\_PO\_00005, RS\_PO\_00009)

*Type:* Valid

*Applies to:* AP, CP

⌋(RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

<span id="page-20-0"></span>⌋(RS\_PO\_00005)

⌈

⌈

*Use Case:* Driver temporarily/partially passes responsibility for driving

High availability, fail-operational systems

**4.2.2 [RS\_Main\_00011] AUTOSAR shall support the development of reliable** 

*Description:* AUTOSAR shall provide mechanisms for error handling in

*Rationale:* Reliability is one of the important characteristics to achieve

**4.2.3 [RS\_Main\_00012] AUTOSAR shall provide a software platform to** 

**support the development of highly available systems**

*Description:* Availability of the Adaptive Platform is defined as the

*Rationale:* Facilitate the development of highly available systems by

*Use Case:* Highly available systems are required for automated driving

using AUTOSAR platforms.

applications.

*Use Case:* Reduction of repair time of a vehicle in field service.

task to vehicle (ADAS/HAD)

installation onto vehicle

21 of 54 Document ID 54: AUTOSAR\_RS\_Main

22 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-21-0"></span>**4.2.4 [RS\_Main\_00030] AUTOSAR shall support development processes for** 

*Description:* To develop safety related automotive systems all processes

*Rationale:* Automotive software is in many cases safety related.

*Use Case:* Development of brake assist, highly automated driving

**4.2.5 [RS\_Main\_00080] AUTOSAR shall provide means to describe a** 

*Description:* AUTOSAR shall provide a formal description of Application

*Rationale:* Software reuse is one of the major aims of AUTOSAR.

**4.2.6 [RS\_Main\_00120] AUTOSAR shall provide means to assure** 

*Description:* AUTOSAR shall provide specified test cases and the

AUTOSAR basic software.

**interoperability of AUTOSAR implementations (ICC1 level) on** 

**component model for Application Software**

*Use Case:* Momentum control in different ECUs.

**application level (RTE) and bus level**

applied need to follow the corresponding requirements given

processes for safety related systems by providing according

in ISO26262. AUTOSAR shall support development

exchange formats (e.g. for requirements tracing) and

Therefore dedicated development processes have to be followed. AUTOSAR shall support the users to apply these

Software for the Adaptive Platform as well as the Classic Platform. This description together with source code and/or object code forms an AUTOSAR Application Software.

essential test methodology to ensure interoperability on application (RTE side) and bus level for BSW on ICC1 level (Black Box Test). These specified test cases and its related methodology shall be developed to test implementations of

**safety related systems** 

concepts.

standards

*Type:* Valid

*Applies to:* AP, CP, FO

<span id="page-21-1"></span>*Supporting Material:* ISO26262 ⌋(RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* --

*Type:* Valid

*Applies to:* AP, CP, FO

<span id="page-21-2"></span>⌋(RS\_PO\_00004, RS\_PO\_00007)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

23 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Rationale:* Principle: "divide and conquer" which is a key success factor in the development of large systems. *Use Case:* Development of large interconnected software systems with

*Rationale:* Acceptance tests are strongly needed to provide evidence

*Use Case:* Integration of the infrastructure SW into a specific ECU, bring

ECU infrastructure without difficulties.

Example from real world:

specification details change

**4.2.7 [RS\_Main\_00127] AUTOSAR shall provide generic test cases**

*Use Case:* Testability should be independent from the partners

**4.2.8 [RS\_Main\_00160] AUTOSAR shall provide means to describe** 

*Description:* Well-defined interfaces are the key for exchangeability,

Application Software.

reusability and the basis for the freedom of interference. Decomposition on interface level is essential for an appropriate clustering and partitioning in the AUTOSAR

implementation.

**interfaces of the entire system**

*Description:* As test cases are executed on implementation level they limit a possible generic verification by partners. *Rationale:* AUTOSAR test cases should create an implementation space that is includes a possible solution.

ICC3).

<span id="page-22-0"></span>⌋(RS\_PO\_00001, RS\_PO\_00004, RS\_PO\_00007)

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

*Type:* Valid

<span id="page-22-1"></span>⌋(RS\_PO\_00007)

⌈

that a product complies with the AUTOSAR specification i.e. to ensure a certain behavior of the regarded elements at the

it into the E/E-architecture without backlashes on the system.

Integration of BSW stack (ICC1 level) to applications and the

Support test of any ICC implementations (from ICC1 to

Reuse of the same test specification even when the ICC3

interfaces to application and communication busses.

a high degree of reuse, such as driving assistance systems.

**4.2.9 [RS\_Main\_00161] AUTOSAR shall provide a unified way to describe software systems deployed to Adaptive and / or Classic platforms**

*Description:* A comprehensive software model shall capture all elements

*Rationale:* The allocation of software to platforms shall be a subsequent

*Use Case:* Development of large software systems being deployed on

to platforms and ECUs.

**4.2.10 [RS\_Main\_00190] AUTOSAR shall support standardized** 

*Description:* Reuse of existing legacy software shall be supported by

*Rationale:* Independent of the target the code has to be compatible to legacy implementation on protocol level.

*Use Case:* Reuse of existing driver software for a new ECU that is developed according to AUTOSAR.

AUTOSAR. Integration of legacy software in an ECU

Communication with non-AUTOSAR software systems.

compliant to AUTOSAR shall be supported.

**interoperability with non-AUTOSAR software**

mixed platforms.

of a distributed software system. The definition of

step after the overall definition of funcationality.

functionality shall be independent from the final assignment

*Applies to:* AP, CP

*Type:* Valid

*Applies to:* CP, AP, FO

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* CP, AP, FO

**efficient implementations**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

<span id="page-23-2"></span>⌋(RS\_PO\_00003)

<span id="page-23-1"></span>⌋(RS\_PO\_00007)

*Dependencies:* -- *Supporting Material:* --

<span id="page-23-0"></span>⌋(RS\_PO\_00007)

⌈

⌈

⌈

24 of 54 Document ID 54: AUTOSAR\_RS\_Main

**4.2.11 [RS\_Main\_00200] AUTOSAR specifications shall allow resource** 

25 of 54 Document ID 54: AUTOSAR\_RS\_Main

concepts for information exchange are required.

*Description:* AUTOSAR specifications shall allow efficient

ROM, Flash

 Computing Power Bus bandwith

*Rationale:* Limited resources like flash, RAM, computing power

*Use Case:* Integration of the AUTOSAR platform and a single

**4.2.12 [RS\_Main\_00250] AUTOSAR methodology shall provide a** 

*Description:* The definition and description of roles and activities in the

*Rationale:* As AUTOSAR enables work-share on different positions and

*Use Case:* Share activities like AUTOSAR configuration and Application

**4.2.13 [RS\_Main\_00300] AUTOSAR shall provide data exchange formats to support work-share in large inter and intra company development** 

*Description:* AUTOSAR shall support the work-share in large

*Use Case:* Data sharing between OEM and 1st Tier supplier.

*Rationale:* A typical AUTOSAR system is expected to carry a huge number of signals per vehicle.

**predefinition of typical roles and activities**

and activities.

software architect.

characterize automotive microcontrollers.

application in a typical 16-bit automotive microcontroller.

design methodology should support a work-share model.

activities it shall provide a common understanding of roles

Software partitioning between software integrator and

development projects via well-defined exchange formats.

To develop vehicle descriptions a good organization of workshare is needed. To support such organizations, well defined

RAM

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP, FO

*Dependencies:* -- *Supporting Material:* --

**groups**

*Type:* Valid

*Applies to:* AP, CP, FO

<span id="page-24-1"></span>⌋(RS\_PO\_00007)

<span id="page-24-0"></span>⌋(RS\_PO\_00002)

⌈

⌈

implementations with respect to

26 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Description:* To achieve safety-related properties an adequate software

**4.2.16 [RS\_Main\_00350] AUTOSAR specifications shall be analyzable and** 

**support according methods to demonstrate the achievement of safety** 

**4.2.14 [RS\_Main\_00320] AUTOSAR shall provide formats to specify system** 

*Description:* In AUTOSAR it shall be possible to describe all requirements

such an environment on an ECU. *Rationale:* The AUTOSAR format will include system, ECU and SW

*Use Case:* OEM designs an Application Software and a Supplier will

**4.2.15 [RS\_Main\_00340] AUTOSAR shall support the continuous timing** 

*Description:* AUTOSAR shall support observation, assessment and

*Use Case:* Real time control of today's gasoline injection system.

*Rationale:* Application Software has specific timing requirements which

development cycle.

process.

of Application Software to their platform environment. This enables the integrator to provide the Application Software in

integrate these AUTOSAR Software Applications on an ECU.

specification and is necessary for the ECU integration

methodology of timing requirements throughout the

reliable and comparable information towards timing.

have to follow the common methodology in order to provide

architectural design and implementation matching the safety

*Dependencies:* -- *Supporting Material:* --

**development**

*Applies to:* AP, CP, FO

<span id="page-25-1"></span>⌋(RS\_PO\_00004, RS\_PO\_00007)

*Type:* Valid

*Applies to:* AP, CP

**related properties**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-25-2"></span>⌋(RS\_PO\_00005)

**requirement analysis**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

<span id="page-25-0"></span>⌋(RS\_PO\_00007)

⌈

⌈

requirements is required and has to be demonstrated. Such demonstration can be done by safety analyses, therefore. AUTOSAR specifications shall be analyzable accordingly. Corresponding analysis methods shall be applicable to the

confirmation that design and implementation are adequately

required to check compatibility of Application Software in

possible to reach many different variants for one vehicle platform. This also affects the AUTOSAR Application

development artifacts specified by AUTOSAR.

*Rationale:* In the context of the safety-related developments a

**4.2.17 [RS\_Main\_00360] AUTOSAR shall support variant management**

*Description:* Variant management is introduced on vehicle level and is

*Rationale:* In today's automotive development and production it is

*Use Case:* Integration of Application Software on different ECUs and/or

**4.2.18 [RS\_Main\_00480] AUTOSAR shall support the test of implementations**

development, software maturity and software safety

*Description:* AUTOSAR shall support the testability of compliant implementations and tools. *Rationale:* Testing of implementations is required by software

Software implementations.

standards.

⌋(RS\_PO\_00001, RS\_PO\_00005, RS\_PO\_00007)

Software variants.

E/E-architectures.

different vehicle versions and release states.

safe is required.

*Use Case:* --

*Dependencies:* --

*Type:* Valid

*Applies to:* AP, CP, FO

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP, TC

*Supporting Material:* ISO26262

*Dependencies:* --

<span id="page-26-1"></span>⌋(RS\_PO\_00002)

⌈

⌈

*Applies to:* AP, CP, FO

<span id="page-26-0"></span>*Supporting Material:* ISO26262 ⌋(RS\_PO\_00005, RS\_PO\_00009)

27 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Use Case:* Tool interoperability tests and/or test of of AUTOSAR Basic

28 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-27-0"></span>**4.2.19 [RS\_Main\_00500] AUTOSAR shall provide naming conventions**

*Description:* AUTOSAR shall define naming conventions for internal and

Development of AUTOSAR specifications.

**4.2.20 [RS\_Main\_00507] AUTOSAR shall reflect the stages of a software** 

*Description:* AUTOSAR shall reflect the stages of a software development

*Rationale:* During the development of a vehicle, software system at

*Use Case:* OEM provides safety or security related software for installation onto vehicle

Methodology and exchange formats

process and define templates how information at these stages can be exchanged between the different parties. As blueprint for such development processes AUTOSAR shall consider existing standards like ISO26262 and Automotive

different process steps information is exchanged between the various partners. AUTOSAR shall refine the formats and state criteria for completeness of the exchanged information

OEM provides additional QM software for installation onto

Developer performs agile development of vehicle functions

to capture general requirements on the progress of

**system development in a formal model description**

*Rationale:* Naming conventions shall be defined in specification

*Use Case:* Work-share models between OEM and supplier.

cooperation

SPICE.

development.

vehicle

*Applies to:* AP, CP, FO

⌋( RS\_PO\_00001,RS\_PO\_00009)

*Dependencies:* -- *Supporting Material:* --

external symbols created and used by the standard.

documents to achieve a standardized and consistent

documentation. This is good documentary practice, helps for better understanding, reduces ambiguities and improves

⌈

⌈

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-27-1"></span>⌋(RS\_PO\_00007)

29 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-28-0"></span>**4.2.21 [RS\_Main\_00514] AUTOSAR shall support the development of secure** 

defining security mechanisms and properties.

Manage initialization, derivation and distribution of

**4.3.1 [RS\_Main\_00002] AUTOSAR shall provide a software platform for high** 

*Description:* AUTOSAR shall provide a software platform called

management etc.

computing power and memory.

*Use Case:* Development of applications for automated driving and advanced driving assistance systems

*Rationale:* Advanced automotive applications require a huge amount of

Store security related events for on-board and off-board

AUTOSAR Adaptive Platform, which targets the domain of automotive applications with high demands regarding

ressources (computing power and memory). To develop efficiently such systems a software platform with different characteristics as required for RS\_Main\_00001 is required e.g. different scheduling strategies, dynamic memory

AUTOSAR include authenticity, confidentiality, integrity and

*Description:* AUTOSAR shall specify an automotive security approach

*Use Case:* Protect after sales feature activation and data usage via appropriate security mechanisms.

*Rationale:* The security properties which shall be supported by

non-repudiation.

forensic analysis.

**performance computing platforms**

cryptographic material.

**systems**

*Type:* Valid

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* AP, FO

⌋(RS\_PO\_00003, RS\_PO\_00004)

*Dependencies:* -- *Supporting Material:* --

<span id="page-28-2"></span>**4.3 Platform Level Candidates**

*Dependencies:* -- *Supporting Material:* --

<span id="page-28-1"></span>⌋(RS\_PO\_00005)

⌈

30 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-29-0"></span>**4.3.2 [RS\_Main\_00400] AUTOSAR shall provide a layered software** 

*Description:* AUTOSAR shall provide a software architecture, which

Environment and Basic Software.

*Use Case:* Relocation of yaw rate control from one ECU to another.

**4.3.3 [RS\_Main\_00150] AUTOSAR shall support the deployment and** 

*Description:* AUTOSAR shall develop means to enable reallocation of

software stack (AP)

*Rationale:* Enable the reallocation of Application Software to different

*Use Case:* OEM provides safety or security related software for installation onto vehicle

another at development-time

onto vehicle

functions

**reallocation of AUTOSAR Application Software**

CP)

*Rationale:* The Runtime Environment defines a standardized

Components.

<span id="page-29-1"></span>⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

time:

ECUs.

*Applies to:* AP, CP (with limitation)

*Supporting Material:* --

⌋(RS\_PO\_00001)

*Dependencies:* RS\_Main\_00140, RS\_Main\_00141

distinguishes between Application Software, a Runtime

AUTOSAR Application Software at the following points in

Life-time: Time after start of production (AP, CP)

Design-time: During development of the ECUs (AP,

Run-time: Time between start-up and shut-down of the

OEM provides additional QM software for installation

Developer performs agile development of vehicle

Reallocation of yaw rate control from one ECU to

Update of (single) Adaptive Application or update of

Optimization of overall system architecture.

specific configurations over the air

programming interface for the Application Software. This enables the reallocation and reuse of Software

**architecture** 

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌈

31 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Description:* AUTOSAR shall support virtualization in a way that it can be

hosted and executed as a guest operating system in a

<span id="page-30-0"></span>**4.3.4 [RS\_Main\_00410] AUTOSAR shall provide specifications for routines commonly used by Application Software to support sharing and** 

Software by providing standardized libraries with commonly

components or functionalities of a system with the intention of increasing reliability of the system. AUTOSAR shall support the freedom of interference according to ISO26262.

Use of optimized routines by Applications integrated in

*Description:* AUTOSAR shall support the development of Application

*Use Case:* Relocation of SW component from ECU A to ECU B with a

**4.3.5 [RS\_Main\_00501] AUTOSAR shall support redundancy concepts**

*Description:* In engineering, redundancy is the duplication of critical

*Rationale:* Use-Cases like highly automated driving require a high

*Use Case:* Driver temporarily/partially passes responsibility for driving

[http://en.wikipedia.org/wiki/Active\\_redundancy](http://en.wikipedia.org/wiki/Active_redundancy)

system reliability.

*Supporting Material:* [http://en.wikipedia.org/wiki/Redundancy\\_\(engineering\)](http://en.wikipedia.org/wiki/Redundancy_(engineering))

**4.3.6 [RS\_Main\_00511] AUTOSAR shall support virtualization**

virtualized environment.

*Rationale:* It shall be possible to run AUTOSAR on top of existing

task to vehicle.

used functions.

different ECUs.

<span id="page-30-1"></span>⌋(RS\_PO\_00001, RS\_PO\_00003, RS\_PO\_00004)

*Rationale:* Share routines between different Applications.

different microcontroller.

**optimization**

*Type:* Valid

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* AP, CP *Dependencies:* ISO26262

*Type:* Valid

<span id="page-30-2"></span>⌋(RS\_PO\_00005)

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

32 of 54 Document ID 54: AUTOSAR\_RS\_Main

hypervisor solutions.

control functionality

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP

⌋(RS\_PO\_00007,RS\_PO\_00009)

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

<span id="page-31-0"></span>⌋(RS\_PO\_00002)

⌈

*Use Case:* Development of ECUs which contain infotainment as well as

**4.3.7 [RS\_Main\_00420] AUTOSAR shall use established software standards and consolidate de-facto standards for basic software functionality**

*Description:* The different solutions for basic software functionalities shall

that they meet the given requirements.

order to ease reuse of existing software.

*Rationale:* Historically, OEMs and the major Tier1 suppliers have

*Use Case:* Operating System in AUTOSAR ECUs. Partial Networking. Network Management.

POSIX

be consolidated to a single standard. Whenever possible AUTOSAR shall make use of existing standards provided

created proprietary standard core solutions, with partly

different functionality. To achieve a common standard, which is accepted and used by all of the participating partners these solutions shall be consolidated by AUTOSAR. If an agreed common solution supported by OEMs and Tier 1 already exists, this solution shall be adopted by AUTOSAR in

33 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-32-0"></span>**4.3.8 [RS\_Main\_00440] AUTOSAR shall standardize access to non-volatile** 

volatile memory. AUTOSAR shall support read and write

security related Hardware and define Software to access

store data in a secure memory for protection against

*Description:* An important software functionality is the access to non-

access to non-volatile memory.

after a restart.

*Use Case:* Storage of error codes

*Rationale:* Application Software needs to store data, which is available

**4.3.9 [RS\_Main\_00445] AUTOSAR shall standardize access to crypto-**

*Description:* The AUTOSAR platforms shall support access to crypto and

*Rationale:* Software Components need to encrypt, authenticate and

**memory**

*Type:* Valid

*Applies to:* AP, CP

<span id="page-32-1"></span>⌋(RS\_PO\_00001, RS\_PO\_00004)

*Type:* Valid

*Use Case:* Security *Applies to:* AP, CP

⌋(RS\_PO\_00001, RS\_PO\_00004)

*Dependencies:* -- *Supporting Material:* --

**specific HW and SW**

those.

malicious entities.

*Dependencies:* -- *Supporting Material:* --

⌈

34 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-33-0"></span>**4.3.10 [RS\_Main\_00170] AUTOSAR shall provide secure access to ECU data** 

services by secure authentication of external ECU users. For

this mechanisms access control decisions need to be

environment that is not standardized by AUTOSAR (e.g. bootloader) matches the same security requirements.

data and software. For all kind of data exchange between offand onboard artifacts mechanisms and methods shall be defined. These mechanisms and methods shall support common protocols used for data-transfer. Partial updates of the software shall be supported. Independent access control

data calibration. The calibration data shall be accessable by

software updates using standardized mechanisms.

*Description:* AUTOSAR shall provide secured access to ECU data and

*Rationale:* Secure access and authentication mechanisms are required for prevention of unauthorized access.

**4.3.11 [RS\_Main\_00650] AUTOSAR shall support up - and download of data** 

*Description:* AUTOSAR shall support standardized up- and download of

rules and policies apply.

*Rationale:* Up- and download of data and software is required for

*Use Case:* Download of dedicated Software Components in ECU.

**4.3.12 [RS\_Main\_00261] AUTOSAR shall provide means for calibration**

*Description:* AUTOSAR shall provide a unified way for off- and onboard

Applications.

*Dependencies:* To fulfill this requirement it is also necessary that the

enforced.

*Use Case:* Secure V2X connection

<span id="page-33-1"></span>⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

**and services**

*Type:* Valid

*Applies to:* AP, CP

**and software**

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

<span id="page-33-2"></span>⌋(RS\_PO\_00004, RS\_PO\_00005)

*Supporting Material:* --

⌈

⌈

35 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Rationale:* Use of calibration data for production and field service. *Use Case:* Measurement and logging of customer data in product use

*Applies to:* AP, CP

⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* -- *Supporting Material:* --

36 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Rationale:* Transfer data to applications on other ECUs or on the same

<span id="page-35-0"></span>**4.3.13 [RS\_Main\_00026] AUTOSAR shall support high speed and high** 

*Rationale:* Requirements for communication speed and bandwidth have

*Use Case:* High-bandwidth data like image or sensor data is exchanged

bandwidth communication between executed SW.

between components within automotive networks.

grown at a rapid pace in the past and continue to grow at an

between applications independently of the location of the

between applications. This means that applications are able to send data to all applications configured to receive the

**bandwidth communication between executed SW**

*Description:* The middleware shall support high speed and high

**4.3.14 [RS\_Main\_01002] AUTOSAR shall support service-oriented** 

*Description:* AUTOSAR shall support service-oriented communication

*Rationale:* Reuseability of services and dynamic configuration of

*Use Case:* A parking assistant application wants to use camera and

communication paths.

**4.3.15 [RS\_Main\_01003] AUTOSAR shall support data-oriented** 

*Description:* AUTOSAR shall support data-oriented communication

*Use Case:* Send current vehicle speed over CAN bus to various

unbroken rate.

applications.

radar services.

respective data.

ECU.

*Dependencies:* RS\_Main\_00150, RS\_Main\_00140

⌈

⌈

⌈

*Type:* Valid

*Applies to:* CP, AP

**communication**

*Type:* Valid

*Applies to:* AP

*Supporting Material:* --

**communication**

*Type:* Valid

<span id="page-35-2"></span>⌋(RS\_PO\_00001)

*Dependencies:* -- *Supporting Material:* --

<span id="page-35-1"></span>⌋(RS\_PO\_00009)

37 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Use Case:* Run-time tracing the software, profiling, timing measurement.

*Rationale:* Tracing and timing analysis tools need internal information to

applications.

*Dependencies:* RS\_Main\_00150, RS\_Main\_00140

**4.3.16 [RS\_Main\_01025] AUTOSAR shall support debugging of software on** 

method and interface to enable debugging the software of AUTOSAR systems with awareness of the AUTOSAR architecture. Each part of the AUTOSAR software shall provide methods of obtaining internal state information to be

implementing this requirement shall provide the necessary state information that can be used by internal and external

method and interface to enable tracing and profiling the software of AUTOSAR systems with awareness of the

AUTOSAR architecture. Each part of the AUTOSAR software shall provide methods of obtaining event information to be

visualize and inspect the run-time behavior of the software. Components and modules implementing this requirement shall provide the necessary details and hooks that can be

*Description:* Each AUTOSAR module shall provide a standardized

*Rationale:* Debugging tools need internal information to visualize the

**4.3.17 [RS\_Main\_01026] AUTOSAR shall support tracing and profiling on the** 

*Description:* Each AUTOSAR module shall provide a standardized

used by trace analysis tools.

used by tools.

state of the software. Components and modules

used by debuggers.

tools. *Use Case:* Debugging the software.

*Applies to:* CP, AP

**the target and onboard**

*Supporting Material:* --

*Type:* Draft

*Applies to:* CP, AP

**target and onboard**

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Applies to:* CP, AP

*Dependencies:* --

<span id="page-36-1"></span>⌋(RS\_PO\_00007)

⌈

<span id="page-36-0"></span>⌋(RS\_PO\_00001)

38 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Supporting Material:* --

⌋(RS\_PO\_00007)

39 of 54 Document ID 54: AUTOSAR\_RS\_Main

AUTOSAR communication needs to support off-board

*Description:* AUTOSAR communication shall support standards for wireless off-board communication. *Rationale:* To be compatible with off-board service providers, the

**4.3.20 [RS\_Main\_01004] AUTOSAR shall support standards for wireless off-**

<span id="page-38-0"></span>**4.3.18 [RS\_Main\_00513] AUTOSAR shall support language bindings for** 

implementation of Application Software in different

project different programming languages might be appropriate. AUTOSAR shall support a variety of

Implementation of safety relevant functionality in C

Applications and adaptations of the communication topology after development and production at life-time of the system

AUTOSAR shall provide a technical possibility which

provides these Software changes at runtime.

**4.3.19 [RS\_Main\_00503] AUTOSAR shall support change of communication** 

*Description:* Advanced systems require dynamic allocation of AUTOSAR

*Rationale:* Advanced driving assistance functions have to be updated (e.g. after development or production). *Use Case:* Update of Application Software or update of configuration

*Description:* The AUTOSAR Adaptive Platform shall support the

*Rationale:* Depending on the context and domain of a development

programming languages.

programming languages. *Use Case:* Implementation of complex algorithms in C++

**and application software at runtime.**⌈

over the air

**different programming languages**

⌈

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

**board communication**

<span id="page-38-2"></span>⌋(RS\_PO\_00005)

⌈

<span id="page-38-1"></span>⌋(RS\_PO\_00001, RS\_PO\_00004)

40 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Description:* AUTOSAR communication shall assure quality of service on

**4.3.23 [RS\_Main\_01007] AUTOSAR communication shall assure quality of** 

communication standards.

instances or vehicle backend

*Description:* AUTOSAR communication shall provide secure

prevent misuse.

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

**off-board entities**

*Type:* Valid

*Applies to:* AP, CP

**dynamically**

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

**service on communication**

communication

<span id="page-39-2"></span>⌋(RS\_PO\_00002)

*Dependencies:* -- *Supporting Material:* --

<span id="page-39-1"></span>⌋(RS\_PO\_00004)

<span id="page-39-0"></span>⌋(RS\_PO\_00004)

⌈

⌈

⌈

*Use Case:* Services for automotive applications can be provided in cloud

**4.3.21 [RS\_Main\_01008] AUTOSAR shall provide secure communication with** 

communication with off-board entities. *Rationale:* Data should be securely transferred between the vehicle and

*Use Case:* Purchasing applications or unlocking functionality through the headunit HMI should be safe and secure.

**4.3.22 [RS\_Main\_01005] AUTOSAR shall establish communication paths** 

*Description:* AUTOSAR communication shall establish communication

*Rationale:* The deployment of services can depend on many factors,

*Use Case:* A service is selected based on availability of sensor data.

paths dynamically.

after release in the field.

off-board entities to protect data integrity, privacy and

changing several times during the development process or

41 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Rationale:* Some applications are sensitive to delays in signal reception.

*Use Case:* An algorithm in the ESP needs data from the wheel sensors

with low-latency and guaranteed reception.

**4.3.24 [RS\_Main\_00049] AUTOSAR shall provide an Execution Management** 

*Description:* The middleware shall provide an execution framework for

*Rationale:* SWCs can be started and stopped based on application

*Use Case:* The execution management starts all required SWCs at

**4.3.25 [RS\_Main\_00050] AUTOSAR shall provide an Execution Framework towards applications to implement concurrent application internal** 

*Description:* AUTOSAR shall provide an Execution Framework towards

*Rationale:* The execution framework must manage numerous running

*Use Case:* The execution framework starts several SWCs in an ordered

applications to implement concurrent application internal

SWCs and handle their independent control flows.

signals for proper operation.

**for running multiple applications**

adaptive SWCs.

system initialization.

control flows.

manner.

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

**control flows**

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00004)

<span id="page-40-1"></span>⌋(RS\_PO\_00004)

<span id="page-40-0"></span>⌋(RS\_PO\_00005)

⌈

⌈

Other applications may need guaranteed reception of certain

logic. To support this, the execution management should be able to facilitate lifecycle operations for numerous SWCs.

42 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-41-0"></span>**4.3.26 [RS\_Main\_00106] AUTOSAR shall provide the possibility to extend the software with new SWCs without recompiling the platform foundation**

without recompiling the platform foundation

be able to be compiled independently without the need to

*Description:* It shall be possible to extend AUTOSAR with new SWCs

*Rationale:* To prevent unnecessary build time, individual SWCs should

recompile all other system software. *Use Case:* A new SWC is introduced to an ECU implementation at a

later point in time during the SW project.

⌈

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00004, RS\_PO\_00007)

43 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-42-0"></span>**4.3.27 [RS\_Main\_00100] AUTOSAR shall provide standardized Basic** 

*Description:* AUTOSAR shall provide a complete functional specification

*Rationale:* To support reallocation of Software Components it is

applications on multiple ECUs. *Use Case:* Application Software shall be useable on multiple

implementations of the Basic Software.

**4.3.28 [RS\_Main\_00430] AUTOSAR shall support established automotive** 

*Rationale:* Automotive ECUs communicate over different standardized

*Use Case:* Implementation of distributed functionality e. g. driving

*Description:* AUTOSAR ECUs shall support common established

description.

of the Basic Software including interfaces and behavioral

identical services provided by the Basic Software. The Basic Software is a necessary stable foundation for implementing

communication systems. This includes at least but is not

communication systems. These shall be supported by

necessary that the Software Components can rely on

**Software**

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

<span id="page-42-2"></span>⌋(RS\_PO\_00004,RS\_PO\_00009)

**microcontrollers**

<span id="page-42-1"></span>⌋(RS\_PO\_00001, RS\_PO\_00007)

**communication standards**

restricted to:

AUTOSAR.

assistance systems

**4.3.29 [RS\_Main\_00435] AUTOSAR shall support automotive** 

CAN, LIN, FlexRay, Ethernet

⌈

⌈

44 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

<span id="page-43-0"></span>⌋(RS\_PO\_00005, RS\_PO\_00009)

**purpose I/O**

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00001, RS\_PO\_00004)

⌈

*Description:* AUTOSAR shall support hardware features of commonly used automotive microcontrollers.

> microcontrollers, which have to pass automotive qualification procedures. The AUTOSAR shall support the integrated features of these microcontrollers. These include, but are not

Bus controllers for CAN, LIN, FlexRay, Ethernet

*Rationale:* Automotive ECUs use dedicated, highly integrated

Analog/Digital converter Pulse-width modulation

*Use Case:* Development of typical automotive control units

[UC\_AD1.4] Highly Automated Driving

**4.3.30 [RS\_Main\_00450] AUTOSAR shall standardize access to general** 

*Description:* The AUTOSAR Basic Software shall support access to

*Rationale:* Software Components need to access application specific hardware (sensor and actuators)

general purpose I/O.

*Use Case:* Temperature sensor for engine control.

Multiprocessor architectures Many core architectures Memory protection units

limited to: Digital I/O

Flash

Microprocessors

45 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-44-0"></span>**4.3.31 [RS\_Main\_00651] AUTOSAR shall support mirroring of CAN, LIN, and FlexRay to CAN, FlexRay, Ethernet, or proprietary networks**

*Description:* AUTOSAR shall support direct forwarding of CAN, LIN, and FlexRay frames

LIN/CAN/CAN-FD -> CAN-FD

communication using an external tester. *Use Case:* Debugging of internal networks without direct access from an analysis tool.

 LIN/CAN/CAN-FD/FlexRay -> FlexRay LIN/CAN/CAN-FD/FlexRay -> Ethernet LIN/CAN/CAN-FD/FlexRay -> CDD *Rationale:* It is not always possible or sometimes just too complicated to connect an

LIN/CAN -> CAN

application. The following forwardings shall be supported:

from multiple source buses to a destination CAN or FlexRay bus, to Ethernet, or to a proprietary network (CDD). The destination can be a diagnostic connector (CAN(-FD) or Ethernet/DoIP), an intermediate bus, or a CDD that represents a special bus or a bus controlled by a non-AUTOSAR

analysis tool directly to an internal network. Forwarding of internal

communication to a diagnostic connector allows for observation of internal

⌈

*Type:* Draft

*Applies to:* CP *Dependencies:* --

⌋(RS\_PO\_00005, RS\_PO\_00007)

*Supporting Material:* Concept 634 "Bus Mirroring"

46 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Rationale:* Smooth exchange of data between different stakeholders by

all stakeholders. Early identification of possible data exchange problems.

<span id="page-45-0"></span>**4.3.32 [RS\_Main\_00180] AUTOSAR shall provide mechanisms to protect** 

exchange of software (especially source code) between the

AUTOSAR shall ensure a smooth integration process that at the same time protects intellectual property of the companies

Thus, AUTOSAR shall provide mechanisms to safeguard

2) Integration of BSW modules of different suppliers.

**intellectual property in a shared development process**

*Description:* Integration of software of different suppliers requires

*Rationale:* Integration of third party solutions requires dealing with intellectual property issues. *Use Case:* 1) SW sale of split-screen software for navigation.

**4.3.33 [RS\_Main\_00301] AUTOSAR shall specify profiles for data exchange** 

*Description:* AUTOSAR shall support the work-share in large

data exchange points.

*Use Case:* Data sharing between OEM and 1st Tier supplier.

*Dependencies:* RS\_Main\_00300, RS\_Main\_00250, RS\_Main\_00251

**to support work-share in large inter- and intra-company development** 

development projects via the definition of common data exchange points and profiles which provide guidance with respect to completeness and correctness of data at these

improved tool interoperability. Avoid iterations due to

incomplete data. Clear definition of a data exchange point for

different parties involved.

software.

involved.

⌈

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* -- *Supporting Material:* --

**groups**

*Type:* Valid

*Applies to:* AP, CP, FO

*Supporting Material:* --

⌋(RS\_PO\_00007)

<span id="page-45-1"></span>⌋(RS\_PO\_00007)

47 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-46-0"></span>**4.3.34 [RS\_Main\_00310] AUTOSAR shall support hierarchical Application**

*Description:* AUTOSAR shall provide means to structure Application

*Rationale:* Objective is to allow each actor in the development chain to focus on the required level and tasks. *Use Case:* Software development of an engine management system

**4.3.35 [RS\_Main\_00270] AUTOSAR shall provide mitigation strategies** 

*Description:* Migration from AUTOSAR release n to release n+1 shall be

*Rationale:* Compatibility ensures a long time usage of the AUTOSAR

*Use Case:* Integration of ECU's using infrastructure software of the

be adapted to interoperate.

hierarchical level.

Software in a hierarchical way, so that only links to outside Software need to be treated / adapted / changed in the next

can only be achieved by using hierarchical strategies.

supported. AUTOSAR shall provide migration strategies, how Software Components and ECUs of different release have to

latest AUTOSAR release in a network built from ECU's using

**Software design methods**

*Type:* Valid

*Applies to:* AP, CP, FO

<span id="page-46-1"></span>⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

standard.

a former release.

**towards new releases**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00001)

⌈

48 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-47-0"></span>**4.3.36 [RS\_Main\_00121] Acceptance tests shall minimize test effort and test** 

*Description:* In order to avoid redundant test cycles and ease the reuse of

*Rationale:* Users of acceptance tests will typically use these tests for

release tests at OEMs or Tier1s.

tests in place.

tests).

provided)

*Use Case:* BSW handover into Development process

test results for users of AUTOSAR standard, acceptance tests

checking that a BSW implementation is mature enough to enter the user's ECU software development process. Within this development process, there are usually more in-depth release

The acceptance tests are thus not required to test the BSW in full depth and with full coverage and can therefore not replace

Standard test ease the reuse of test results because they are commonly understood by different market partners (who use the test results / who implement the tests and who execute the

Selection of the standard tests needed for an application (where test results are required) / documentation of the standard test supported by a BSW implementation (where test results will be

shall focus on reduction of test effort and test costs. Test concept shall address explicitly efficiency.

**costs**

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

⌋(RS\_PO\_00007, RS\_PO\_00002)

49 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-48-0"></span>**4.3.37 [RS\_Main\_00122] Acceptance tests shall test interoperability of BSW implementations of one AUTOSAR release in one vehicle network**

*Rationale:* Sourcing and differences in lifecycles of ECUs require flexibility in the choice of BSW implementations *Use Case:* Heterogenic vehicle networks of ECUs with different BSW

**4.3.38 [RS\_Main\_00123] Acceptance tests shall test interoperability of BSW** 

implementations in vehicle networks.

*Use Case:* heterogenic vehicle networks of ECUs from different suppliers

RS\_Main\_00260, RS\_Main\_00160, RS\_Main\_00360,

implementations of the same AUTOSAR release

implementations of one AUTOSAR release in one vehicle

*Description:* Acceptance tests shall ensure interoperability of BSW

*Tested Items:* RS\_Main\_00230, RS\_Main\_00430, RS\_Main\_00260, RS\_Main\_00160, RS\_Main\_00360

*Description:* Acceptance tests shall test interoperability of BSW

*Rationale:* BSW is supplied from various sources and suppliers

*Tested Items:* RS\_Main\_00210, RS\_Main\_00230, RS\_Main\_00430,

network

<span id="page-48-1"></span>⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

**implementations in vehicle networks**

and gateways

RS\_Main\_00270

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* --

50 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-49-0"></span>**4.3.39 [RS\_Main\_00124] Acceptance tests shall test interoperability of BSW** 

*Rationale:* Application development must be independent from the different

with its interfaces and the BSW services.

*Use Case:* Strategic, abstract and generic application development

*Tested Items:* RS\_Main\_00400, RS\_Main\_00150, RS\_Main\_00060,

**4.3.40 [RS\_Main\_00125] Acceptance tests shall provide means to measure** 

*Description:* Acceptance tests shall provide a reference to measure maturity.

*Use Case:* Reuse of standard tests during the qualification process of BSW

the verification in the software implementation.

*Rationale:* An existing test specification provides verification for

BSW implementations

RS\_Main\_00320

implementation.

<span id="page-49-1"></span>⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

**the BSW implementation maturity**

BSW implementations. The application interfaces are the RTE

Support for different development cycles for applications and

RS\_Main\_00410, RS\_Main\_00440, RS\_Main\_00460, RS\_Main\_00260, RS\_Main\_00160, RS\_Main\_00080,

requirements that are available with the AUTOSAR software standard. A common set of test cases as a reference enables

*Description:* Acceptance tests shall test interoperability of BSW implementations to applications.

**implementations to applications**

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

⌋(RS\_PO\_00007)

51 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-50-0"></span>**4.3.41 [RS\_Main\_00128] Acceptance tests shall cover a commonly agreed** 

*Description:* Acceptance tests shall cover a commonly agreed subset of

perspective, the user decides to accept the BSW for further

features or test cases with the highest market needs

The configurability of AUTOSAR requires focusing on the most

AUTOSAR requirements.

usage in projects.

used features.

*Rationale:* By definition acceptance tests are designed from user

*Use Case:* Specification and implementation effort focussed on the

**subset of AUTOSAR requirements**

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

⌋(RS\_PO\_00007)

52 of 54 Document ID 54: AUTOSAR\_RS\_Main

transport protocols and facility protocols for Vehicle-2-X

<span id="page-51-0"></span>**4.3.42 [RS\_Main\_00490] AUTOSAR processes shall be compliant to** 

*Rationale:* AUTOSAR shall support the development of systems according to the highest ASIL.

highly automated driving

*Use Case:* Development of safety related automotive systems, e.g. to

<span id="page-51-1"></span>**4.3.43 [RS\_Main\_00512] AUTOSAR shall support time synchronization**

automotive communication busses. *Rationale:* A synchronized time between the ECUs in a vehicle is

*Use Case:* Time synchronized applications, vehicle-wide synchronized

**4.3.44 [RS\_Main\_00285] AUTOSAR shall support protocols for Intelligent** 

*Description:* AUTOSAR communication shall support geo-networking,

applications as defined by ETSI

*Description:* The AUTOSAR platforms shall support a time

logging and sensor fusion

necessary.

processes.

*Description:* To develop safety related automotive systems all processes

applied need to follow the corresponding requirements given in ISO26262.Accordingly the applicable process related requirements of ISO26262 have to be fulfilled by AUTOSAR

achieve high availability and fail-operational systems for

synchronization of ECUs with multiple timebases over

**ISO26262**

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Applies to:* AP, CP, FO

<span id="page-51-2"></span>⌋(RS\_PO\_00005, RS\_PO\_00009)

*Type:* Valid

**Transportation Systems**

*Dependencies:* -- *Supporting Material:* --

*Supporting Material:* ISO26262 ⌋(RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* --

⌈

⌈

53 of 54 Document ID 54: AUTOSAR\_RS\_Main

*Rationale:* Geo-networking (GN) and the basic transport protocol (BTP) are essential components of a V2X stack.

awareness messages.

highly congested areas *Use Case:* Examples e.g. enhance traffic flow by provision of

*Supporting Material:* EN 302 636, EN 302 636, ETSI TS 102 636-3

⌋(RS\_PO\_00003,RS\_PO\_00004,RS\_PO\_00005,RS\_PO\_00009, RS\_PO\_00010)

applications

*Applies to:* CP, AP

*Dependencies:* --

The facilities (FAC) implement the functionality for reception and transmission of standardized V2X messages. V2X facilities also build the interface for vehicle specific applications. For the European market they especially

support decoding, encoding and management of cooperative

All protocols are accompanied by standardized mechanisms to secure privacy and maintain availability of the service in

infrastructure messages (traffic lights ahead, …) to software

components, implementation of standardized sending

54 of 54 Document ID 54: AUTOSAR\_RS\_Main

<span id="page-53-0"></span>**5 References**

**[Glossary]** Glossary,

AUTOSAR\_TR\_Glossary.pdf

**[TPS\_STDT]** Standardization Template,

AUTOSAR\_RS\_ProjectObjectives.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-53-1"></span>**[RS\_ProjectObjectives]** Project Objectives

**[ISO 26262]** Road vehicles — Functional safety — Part 1 to 9