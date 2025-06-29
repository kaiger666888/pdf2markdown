• Introduced IEEE 1722 related features handling of streams and tunneling legacy communication (CAN and LIN)

and Methodology extension for modelling of TSN related features

• Introduced Secure SOME/IP-ACL

• OBSOLETE requirements and traces to OSOLETE requirements removed

• Added definition of explicity backward compability for AUTOSAR extensions

• Requirements reworked with experts

• Requirements rephrased according

• Requirements checked according requirements quality criteria

• [RS\_Main\_00513] removed

• [\[RS\\_Main\\_00129\]](#page-30-0) added

• CANXL support added

• Firewall support added

sentence pattern

• [\[RS\\_Main\\_00700\]](#page-16-0) added

**Document Title** Main Requirements

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

**Document Identification No** 54

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

• Requirement from concept Signal Service Translation set to valid

Software to AP and CP

• Editorial Changes

Service Translation

• No content changes

published

candidates

requirements

requirement

• Corrections

5

2 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

protocol requirements

• New requirement for logging

• Extended support for deployment and reallocation of AUTOSAR Application

• Added requirement from concept VFB++

• Added requirement from concept Signal

• Changed Document Status from Final to

• Restructuring of RS Main by splitting into

requirements, separating Platform Level

• New requirements from concepts TLS (Draft), Bus Mirroring, ARTI (Draft)

• Improvement of requirements for topics like Security and Communication

• Improvement of definition of selected

• Removal of information hiding as main

• Merge of overlapping communication

functional and non-functional

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

• Alignment of requirement abstraction

• Improvement of readability and focus

• Differentiation of AP requirements

scope of requirements

• Introduced RS Methodology

• Introduced RS Communication Management requirements

• Editorial review for AP and CP

• Added service oriented communication

• Migration of document to standard

• Support of intelligent transportation

• Support of crypto interfaces

• Update of tracing information

• Cleanup outdated glossary

• Updated format of requirements according to the Standardization

• Update tracing to Project Objectives

• Support of profile data exchange points

• New requirement for Secure Onboard

• New requirement for naming schemes

• Editorial review

requirements

application

requirements

"Foundation"

Communication

and conventions

• Editorial changes

Template

5

3 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

systems

4

levels

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

2014-03-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

• The following features are incorporated

• Acceptance tests

• multicore support

Administration • Changed [\[RS\\_Main\\_00270\]](#page-12-0)

• safety requirements

[RS\_Main\_00370]

• Legal disclaimer revised

• Legal disclaimer revised

• Changed [RS\_Main\_00090] and

• Document meta information extended

• Small layout adaptations made

• "Revision Information" added

• Changed [\[RS\\_Main\\_00011\]](#page-12-1) ,

• Changed [RS\_Main\_00020]

• Changed [\[RS\\_Main\\_00010\]](#page-12-4),

• Changed [RS\_Main\_00160],

[RS\_Main\_00050], [\[RS\\_Main\\_00080\]](#page-12-5), [RS\_Main\_00090], [\[RS\\_Main\\_00130\]](#page-12-6), [\[RS\\_Main\\_00230\]](#page-15-0), [RS\_Main\_00240]

5

• Removed section "2.1 Recipients"

[\[RS\\_Main\\_00060\]](#page-12-2), [RS\_Main\_00300], [RS\_Main\_00310], [RS\_Main\_00320], [RS\_Main\_00330], [RS\_Main\_00340], [\[RS\\_Main\\_00350\]](#page-20-0), [\[RS\\_Main\\_00360\]](#page-12-3), [RS\_Main\_00370], [RS\_Main\_00380]

• "Advice for users" revised

• Legal disclaimer revised

• Update of section 3.1.1

• Use Case added

• Rationale extended

• Rationale added

5

4 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

[\[RS\\_Main\\_00280\]](#page-12-7)

4

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-07-24 2.1.6 AUTOSAR

2007-01-24 2.1.5 AUTOSAR

2005-05-16 2.0 AUTOSAR

4

• Headline and Short description written in

• Update of section 3.3 according to

• Rationale and Use Case added

• Changed [RS\_Main\_00300],

[RS\_Main\_00310]

changes of 3.1.1

active

4

Administration • Initial release

5 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of the document](#page-9-0) 10

[2 How to read this document](#page-10-0) 11

[3 Requirements Tracing](#page-12-8) 13

[4 Requirements Specification](#page-14-0) 15

[5 Platform Level Candidates](#page-21-0) 22

[management on Application, ECU and System level](#page-12-18) . . . . . . . . . . . 22

[and bus level](#page-12-19) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[typical roles and activities](#page-12-20) . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[work-share in large inter and intra company development groups](#page-12-21) . . . . 23

[\[RS\\_Main\\_00460\] AUTOSAR shall standardize methods to organize mode](#page-12-18)

[\[RS\\_Main\\_00120\] AUTOSAR shall provide means to assure interoperability](#page-12-19)

[\[RS\\_Main\\_00250\] AUTOSAR methodology shall provide a predefinition of](#page-12-20)

[\[RS\\_Main\\_00300\] AUTOSAR shall provide data exchange formats to support](#page-12-21)

7 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

[of AUTOSAR implementations \(ICC1 level\) on application level \(RTE\)](#page-12-19)

[\[RS\\_Main\\_00001\] Real-Time System Software Platform](#page-12-9) . . . . . . . . . . . . . 15 [\[RS\\_Main\\_00060\] Standardized Application Communication Interface](#page-12-2) . . . . . 15 [\[RS\\_Main\\_00130\] Hardware Abstraction Layer](#page-12-6) . . . . . . . . . . . . . . . . . . 15 [\[RS\\_Main\\_00653\] Means for Functional Modeling](#page-12-10) . . . . . . . . . . . . . . . . 15 [\[RS\\_Main\\_00230\] Network Technology Support](#page-15-0) . . . . . . . . . . . . . . . . . 16 [\[RS\\_Main\\_00260\] Runtime Diagnostics Means](#page-12-11) . . . . . . . . . . . . . . . . . . 16 [\[RS\\_Main\\_00280\] Standardized Automotive Communication Protocols](#page-12-7) . . . . . 16 [\[RS\\_Main\\_00491\] Function Monitoring](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16 [\[RS\\_Main\\_00510\] Secure Onboard Communication](#page-12-12) . . . . . . . . . . . . . . . 17 [\[RS\\_Main\\_01001\] Intra ECU Communication Support](#page-12-13) . . . . . . . . . . . . . . 17 [\[RS\\_Main\\_00700\] UDS Compliance](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [\[RS\\_Main\\_00010\] Safety Mechanisms](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . 18 [\[RS\\_Main\\_00030\] Safety Related Process Support](#page-12-14) . . . . . . . . . . . . . . . . 18 [\[RS\\_Main\\_00011\] Mechanisms for Reliable Systems](#page-12-1) . . . . . . . . . . . . . . . 18 [\[RS\\_Main\\_00012\] Highly Available Systems Support](#page-12-15) . . . . . . . . . . . . . . . 19 [\[RS\\_Main\\_00080\] Formal Description Language](#page-12-5) . . . . . . . . . . . . . . . . . 19 [\[RS\\_Main\\_00190\] Non-AUTOSAR Software Integration](#page-18-0) . . . . . . . . . . . . . 19 [\[RS\\_Main\\_00200\] Resource Efficiency](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [\[RS\\_Main\\_00507\] Development Collaboration Support](#page-12-16) . . . . . . . . . . . . . . 20 [\[RS\\_Main\\_00514\] System Security Support](#page-12-17) . . . . . . . . . . . . . . . . . . . . 20 [\[RS\\_Main\\_00180\] Intellectual Property Protection](#page-20-1) . . . . . . . . . . . . . . . . 21 [\[RS\\_Main\\_00270\] Backward Compatibility](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 21 [\[RS\\_Main\\_00350\] Documented Software Architecture](#page-20-0) . . . . . . . . . . . . . . 21 [\[RS\\_Main\\_00360\] Variant Management Support](#page-12-3) . . . . . . . . . . . . . . . . . 21

[2.1 Conventions used](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2 Acronyms and Abbreviations](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[\[RS\\_Main\\_00320\] AUTOSAR shall provide formats to specify system devel-](#page-22-0)

[\[RS\\_Main\\_00340\] AUTOSAR shall support the continuous timing requirement](#page-23-0)

[\[RS\\_Main\\_00002\] AUTOSAR shall provide a software platform for high per-](#page-23-2)

[\[RS\\_Main\\_00150\] AUTOSAR shall support the deployment and reallocation](#page-24-1)

[\[RS\\_Main\\_00410\] AUTOSAR shall provide specifications for routines com-](#page-24-2)

[\[RS\\_Main\\_00420\] AUTOSAR shall use established software standards and](#page-25-2)

[\[RS\\_Main\\_00445\] AUTOSAR shall standardize access to crypto-specific HW](#page-26-1)

[\[RS\\_Main\\_00170\] AUTOSAR shall provide secure access to ECU data and](#page-26-2)

[\[RS\\_Main\\_00650\] AUTOSAR shall support up - and download of data and](#page-27-0)

[\[RS\\_Main\\_00026\] AUTOSAR shall support high speed and high bandwidth](#page-27-2)

[\[RS\\_Main\\_01025\] AUTOSAR shall support debugging of software on the tar-](#page-28-1)

[\[RS\\_Main\\_01026\] AUTOSAR shall support tracing and profiling on the target](#page-28-2)

[\[RS\\_Main\\_00503\] AUTOSAR shall support change of communication and ap-](#page-29-0)

[\[RS\\_Main\\_01004\] AUTOSAR shall support standards for wireless off-board](#page-29-1)

[\[RS\\_Main\\_01008\] AUTOSAR shall provide secure communication with off-](#page-29-2)

[\[RS\\_Main\\_01007\] AUTOSAR communication shall assure quality of service](#page-30-1)

[\[RS\\_Main\\_00129\] AUTOSAR shall tolerate unexpected communication ele-](#page-30-0)

[\[RS\\_Main\\_00049\] AUTOSAR shall provide an Execution Management for](#page-31-0)

8 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

[opment](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[analysis](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[formance computing platforms](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . 24

[of AUTOSAR Application Software](#page-24-1) . . . . . . . . . . . . . . . . . . . . . 25

[monly used by Application Software to support sharing and optimization](#page-24-2) 25

[consolidate de-facto standards for basic software functionality](#page-25-2) . . . . . . 26

[and SW](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[services](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[software](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[communication between executed SW](#page-27-2) . . . . . . . . . . . . . . . . . . . 28

[get and onboard](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[and onboard](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[plication software at runtime.](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30

[communication](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[board entities](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[on communication](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[ments.](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[running multiple applications](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32

[\[RS\\_Main\\_01005\] AUTOSAR shall establish communication paths dynamically](#page-29-3) 30

[\[RS\\_Main\\_00131\] Communication filtering mechanisms](#page-30-2) . . . . . . . . . . . . . 31

[\[RS\\_Main\\_00261\] AUTOSAR shall provide means for calibration](#page-27-1) . . . . . . . . 28

[\[RS\\_Main\\_01002\] AUTOSAR shall support service-oriented communication](#page-27-3) . . 28 [\[RS\\_Main\\_01003\] AUTOSAR shall support data-oriented communication](#page-28-0) . . . 29

[\[RS\\_Main\\_00500\] AUTOSAR shall provide naming conventions](#page-23-1) . . . . . . . . . 24

[\[RS\\_Main\\_00400\] AUTOSAR shall provide a layered software architecture](#page-24-0) . . 25

[\[RS\\_Main\\_00501\] AUTOSAR shall support redundancy concepts](#page-25-0) . . . . . . . . 26 [\[RS\\_Main\\_00511\] AUTOSAR shall support virtualization](#page-25-1) . . . . . . . . . . . . . 26

[\[RS\\_Main\\_00440\] AUTOSAR shall standardize access to non-volatile memory](#page-26-0) 27

[\[RS\\_Main\\_00050\] AUTOSAR shall provide an Execution Framework towards](#page-31-1)

[\[RS\\_Main\\_00106\] AUTOSAR shall provide the possibility to extend the soft-](#page-31-2)

[\[RS\\_Main\\_00430\] AUTOSAR shall support established automotive commu-](#page-32-0)

[\[RS\\_Main\\_00651\] AUTOSAR shall support mirroring of CAN, LIN, and](#page-33-1)

[\[RS\\_Main\\_00301\] AUTOSAR shall specify profiles for data exchange to sup-](#page-33-2)

[\[RS\\_Main\\_00310\] AUTOSAR shall support hierarchical Application Software](#page-34-0)

[\[RS\\_Main\\_00122\] Acceptance tests shall test interoperability of BSW imple-](#page-35-0)

[\[RS\\_Main\\_00123\] Acceptance tests shall test interoperability of BSW imple-](#page-35-1)

[\[RS\\_Main\\_00124\] Acceptance tests shall test interoperability of BSW imple-](#page-35-2)

[\[RS\\_Main\\_00125\] Acceptance tests shall provide means to measure the](#page-36-0)

[\[RS\\_Main\\_00128\] Acceptance tests shall cover a commonly agreed subset](#page-36-1)

[\[RS\\_Main\\_00285\] AUTOSAR shall support protocols for Intelligent Trans-](#page-37-0)

[applications to implement concurrent application internal control flows](#page-31-1) . 32

[ware with new SWCs without recompiling the platform foundation](#page-31-2) . . . . 32

[nication standards](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[FlexRay to CAN, FlexRay, Ethernet, or proprietary networks](#page-33-1) . . . . . . . 34

[port work-share in large inter- and intra-company development groups](#page-33-2) . 34

[design methods](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[mentations of one AUTOSAR release in one vehicle network](#page-35-0) . . . . . . . 36

[mentations in vehicle networks](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . 36

[mentations to applications](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[BSW implementation maturity](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37

[of AUTOSAR requirements](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . 37

[portation Systems](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[lease R23-11](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [A.1.1 Added Requirements in R23-11](#page-39-2) . . . . . . . . . . . . . . . . . 40 [A.1.2 Changed Requirements in R23-11](#page-39-3) . . . . . . . . . . . . . . . . 40 [A.1.3 Deleted Requirements in R23-11](#page-40-0) . . . . . . . . . . . . . . . . . 41

[\[RS\\_Main\\_00490\] AUTOSAR processes shall be compliant to ISO26262](#page-36-2) . . . 37 [\[RS\\_Main\\_00512\] AUTOSAR shall support time synchronization](#page-36-3) . . . . . . . . 37

[\[RS\\_Main\\_00286\] Time Sensitive Communication Support](#page-37-1) . . . . . . . . . . . 38

[6 References](#page-38-0) 39

[A Change history of AUTOSAR traceable items](#page-39-0) 40

9 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-39-1)

[\[RS\\_Main\\_00121\] Acceptance tests shall minimize test effort and test costs](#page-34-1) . . 35

[\[RS\\_Main\\_00100\] AUTOSAR shall provide standardized Basic Software](#page-31-3) . . . . 32

[\[RS\\_Main\\_00435\] AUTOSAR shall support automotive microcontrollers](#page-32-1) . . . . 33 [\[RS\\_Main\\_00450\] AUTOSAR shall standardize access to general purpose I/O](#page-33-0) 34

> hardware abstraction layer

intellectual property protection

highly available systems support

runtime diagnostics means

security mechanisms

means for secure onboard communication

<span id="page-9-0"></span>**1 Scope of the document**

them from the AUTOSAR objectives.

application communication interface

> development collaboration support

> > function monitoring

variant management support

system security support

documented software architecture

formal description language

The goal of this document is to define the main requirements of AUTOSAR by deriving

means for functional network

safety mechanisms

safety related process support

strategies reliability

<span id="page-9-1"></span>mechanisms

**Figure 1.1: Requirements Scope**

10 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

migration

AUTOSAR

intra ECU communication support

The scope of the requirements in this document is illustrated in figure [1.1.](#page-9-1)

security properties

software platform

<span id="page-10-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

document are to be interpreted as follows.

<span id="page-10-1"></span>**2.1 Conventions used**

force of these words.

the specification.

different course.

this label.

Each requirement has its unique identifier starting with the prefix "RS\_Main\_" (for "Main Requirement"). For any review annotations, remarks or questions, please refer to this

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

11 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

tation, which does not include the option (except, of course, for the feature the option

All acronyms and abbreviations used throughout this document are included in the

12 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

official AUTOSAR Glossary [\[1\]](#page-38-1). For respective explanation please see there.

provides.)

<span id="page-11-0"></span>**2.2 Acronyms and Abbreviations**

<span id="page-12-8"></span>**3 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-12-15"></span><span id="page-12-1"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_Main\\_00501\]](#page-25-0) **[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_Main\\_00026\]](#page-27-2)

Communication Interface

<span id="page-12-5"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_Main\\_00310\]](#page-34-0)

assure interoperability of AUTOSAR implementations (ICC1 level) on application level (RTE) and bus level

a predefinition of typical roles and

<span id="page-12-11"></span><span id="page-12-0"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_Main\\_00261\]](#page-27-1) **[RS\_Main\_00270]** Backward Compatibility [\[RS\\_Main\\_00129\]](#page-30-0)

Communication Protocols

exchange formats to support work-share in large inter and intra company development groups

<span id="page-12-3"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_Main\\_00261\]](#page-27-1)

<span id="page-12-16"></span>**[RS\_Main\_00507]** Development Collaboration Support [\[RS\\_Main\\_00150\]](#page-24-1)

<span id="page-12-17"></span><span id="page-12-10"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_Main\\_00170\]](#page-26-2) **[RS\_Main\_00653]** Means for Functional Modeling [\[RS\\_Main\\_00650\]](#page-27-0) **[RS\_Main\_01001]** Intra ECU Communication Support [\[RS\\_Main\\_00410\]](#page-24-2)

portability of software.

to organize mode management on Application, ECU and System level

<span id="page-12-12"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_Main\\_00170\]](#page-26-2) [\[RS\\_Main\\_00445\]](#page-26-1)

5

13 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

and links to the fulfilments of these.

<span id="page-12-2"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-12-19"></span>**[RS\_Main\_00120]** AUTOSAR shall provide means to

<span id="page-12-20"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall provide

activities

<span id="page-12-7"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-12-21"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

<span id="page-12-22"></span><span id="page-12-13"></span>**[RS\_PO\_00001]** AUTOSAR shall support the

<span id="page-12-18"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

The following table references the requirements specified in [RS\_ProjectObjectives]

[\[RS\\_Main\\_00131\]](#page-30-2) [\[RS\\_Main\\_00435\]](#page-32-1) [\[RS\\_Main\\_00460\]](#page-12-18) [\[RS\\_Main\\_01007\]](#page-30-1)

[\[RS\\_Main\\_00049\]](#page-31-0) [\[RS\\_Main\\_00050\]](#page-31-1) [\[RS\\_Main\\_00100\]](#page-31-3) [\[RS\\_Main\\_00301\]](#page-33-2) [\[RS\\_Main\\_00310\]](#page-34-0) [\[RS\\_Main\\_00400\]](#page-24-0) [\[RS\\_Main\\_00410\]](#page-24-2) [\[RS\\_Main\\_00420\]](#page-25-2) [\[RS\\_Main\\_00503\]](#page-29-0) [\[RS\\_Main\\_01002\]](#page-27-3) [\[RS\\_Main\\_01003\]](#page-28-0) [\[RS\\_Main\\_01005\]](#page-29-3) [\[RS\\_Main\\_01025\]](#page-28-1) [\[RS\\_Main\\_01026\]](#page-28-2)

[\[RS\\_Main\\_00121\]](#page-34-1) [\[RS\\_Main\\_00122\]](#page-35-0) [\[RS\\_Main\\_00123\]](#page-35-1) [\[RS\\_Main\\_00124\]](#page-35-2) [\[RS\\_Main\\_00125\]](#page-36-0) [\[RS\\_Main\\_00128\]](#page-36-1)

[\[RS\\_Main\\_00440\]](#page-26-0) [\[RS\\_Main\\_00450\]](#page-33-0)

[\[RS\\_Main\\_00026\]](#page-27-2) [\[RS\\_Main\\_00410\]](#page-24-2) [\[RS\\_Main\\_00430\]](#page-32-0) [\[RS\\_Main\\_00650\]](#page-27-0) [\[RS\\_Main\\_01004\]](#page-29-1) [\[RS\\_Main\\_01008\]](#page-29-2)

[\[RS\\_Main\\_00106\]](#page-31-2) [\[RS\\_Main\\_00301\]](#page-33-2)

[\[RS\\_Main\\_00050\]](#page-31-1) [\[RS\\_Main\\_00150\]](#page-24-1)

[\[RS\\_Main\\_00060\]](#page-12-2) [\[RS\\_Main\\_00100\]](#page-31-3) [\[RS\\_Main\\_00120\]](#page-12-19) [\[RS\\_Main\\_00130\]](#page-12-6) [\[RS\\_Main\\_00270\]](#page-12-0) [\[RS\\_Main\\_00507\]](#page-12-16)

[\[RS\\_Main\\_00511\]](#page-25-1)

[\[RS\\_Main\\_00301\]](#page-33-2)

[\[RS\\_Main\\_00310\]](#page-34-0)

[\[RS\\_Main\\_01001\]](#page-12-13)

<span id="page-12-9"></span>**[RS\_Main\_00001]** Real-Time System Software Platform [\[RS\\_Main\\_00002\]](#page-23-2) [\[RS\\_Main\\_00106\]](#page-31-2)

<span id="page-12-4"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_Main\\_00170\]](#page-26-2) [\[RS\\_Main\\_00501\]](#page-25-0)

<span id="page-12-14"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_Main\\_00170\]](#page-26-2) [\[RS\\_Main\\_00490\]](#page-36-2)

<span id="page-12-6"></span>**[RS\_Main\_00130]** Hardware Abstraction Layer [\[RS\\_Main\\_00100\]](#page-31-3) [\[RS\\_Main\\_00310\]](#page-34-0)

4

[\[RS\\_Main\\_00060\]](#page-12-2) [\[RS\\_Main\\_00130\]](#page-12-6) [\[RS\\_Main\\_00200\]](#page-19-0) [\[RS\\_Main\\_00230\]](#page-15-0) [\[RS\\_Main\\_00270\]](#page-12-0) [\[RS\\_Main\\_00360\]](#page-12-3) [\[RS\\_Main\\_00653\]](#page-12-10) [\[RS\\_Main\\_01001\]](#page-12-13)

[\[RS\\_Main\\_00280\]](#page-12-7) [\[RS\\_Main\\_00285\]](#page-37-0)

[\[RS\\_Main\\_00001\]](#page-12-9) [\[RS\\_Main\\_00080\]](#page-12-5) [\[RS\\_Main\\_00120\]](#page-12-19) [\[RS\\_Main\\_00190\]](#page-18-0) [\[RS\\_Main\\_00260\]](#page-12-11) [\[RS\\_Main\\_00280\]](#page-12-7) [\[RS\\_Main\\_00285\]](#page-37-0) [\[RS\\_Main\\_00320\]](#page-22-0)

[\[RS\\_Main\\_00010\]](#page-12-4) [\[RS\\_Main\\_00011\]](#page-12-1) [\[RS\\_Main\\_00012\]](#page-12-15) [\[RS\\_Main\\_00030\]](#page-12-14) [\[RS\\_Main\\_00260\]](#page-12-11) [\[RS\\_Main\\_00280\]](#page-12-7) [\[RS\\_Main\\_00285\]](#page-37-0) [\[RS\\_Main\\_00286\]](#page-37-1) [\[RS\\_Main\\_00340\]](#page-23-0) [\[RS\\_Main\\_00350\]](#page-20-0) [\[RS\\_Main\\_00510\]](#page-12-12) [\[RS\\_Main\\_00512\]](#page-36-3) [\[RS\\_Main\\_00514\]](#page-12-17) [\[RS\\_Main\\_00700\]](#page-16-0)

[\[RS\\_Main\\_00030\]](#page-12-14) [\[RS\\_Main\\_00060\]](#page-12-2) [\[RS\\_Main\\_00080\]](#page-12-5) [\[RS\\_Main\\_00100\]](#page-31-3) [\[RS\\_Main\\_00120\]](#page-12-19) [\[RS\\_Main\\_00180\]](#page-20-1) [\[RS\\_Main\\_00250\]](#page-12-20) [\[RS\\_Main\\_00300\]](#page-12-21) [\[RS\\_Main\\_00320\]](#page-22-0) [\[RS\\_Main\\_00500\]](#page-23-1)

[\[RS\\_Main\\_00011\]](#page-12-1) [\[RS\\_Main\\_00012\]](#page-12-15) [\[RS\\_Main\\_00030\]](#page-12-14) [\[RS\\_Main\\_00260\]](#page-12-11) [\[RS\\_Main\\_00280\]](#page-12-7) [\[RS\\_Main\\_00285\]](#page-37-0) [\[RS\\_Main\\_00286\]](#page-37-1) [\[RS\\_Main\\_00350\]](#page-20-0) [\[RS\\_Main\\_00491\]](#page-15-1) [\[RS\\_Main\\_00507\]](#page-12-16) [\[RS\\_Main\\_00512\]](#page-36-3) [\[RS\\_Main\\_00700\]](#page-16-0)

[\[RS\\_Main\\_00653\]](#page-12-10)

[\[RS\\_Main\\_00653\]](#page-12-10)

[\[RS\\_Main\\_00285\]](#page-37-0)

**Table 3.1: RequirementsTracing**

14 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

**Requirement Description Satisfied by**

and hardware variants.

scalability to different architectures

architecture for automotive software.

development of dependable systems.

collaboration between partners.

international automotive standards and state-of-the-art technologies.

exchange with non AUTOSAR

<span id="page-13-0"></span>**[RS\_PO\_00003]** AUTOSAR shall be domain agnostic. [\[RS\\_Main\\_00001\]](#page-12-9) [\[RS\\_Main\\_00190\]](#page-18-0)

<span id="page-13-2"></span>**[RS\_PO\_00002]** AUTOSAR shall support the

<span id="page-13-1"></span>**[RS\_PO\_00004]** AUTOSAR shall define an open

<span id="page-13-4"></span>**[RS\_PO\_00005]** AUTOSAR shall support the

<span id="page-13-3"></span>**[RS\_PO\_00007]** AUTOSAR shall enable the

<span id="page-13-5"></span>**[RS\_PO\_00009]** AUTOSAR shall support applicable

<span id="page-13-6"></span>**[RS\_PO\_00010]** AUTOSAR shall support data

systems.

<span id="page-14-0"></span>**4 Requirements Specification**

systems.

c*[\(RS\\_PO\\_00003,](#page-13-0) [RS\\_PO\\_00004\)](#page-13-1)*

c*[\(RS\\_PO\\_00001,](#page-12-22) [RS\\_PO\\_00002\)](#page-13-2)*

*Description:*

*Description:*

*Description:*

*Description:*

**[RS\_Main\_00001] Real-Time System Software Platform** d

Additional Information:

c*[\(RS\\_PO\\_00001,](#page-12-22) [RS\\_PO\\_00002,](#page-13-2) [RS\\_PO\\_00007\)](#page-13-3)*

**[RS\_Main\_00130] Hardware Abstraction Layer** d

AUTOSAR shall provide a software platform.

answer in a given time in a dedicated average.

**[RS\_Main\_00060] Standardized Application Communication Interface** d

are located on the same or on different ECUs.

*Rationale:* A standardized interface definition for applications is a prerequisite for the reuse of software and hardware independent deployment.

AUTOSAR shall provide a hardware abstraction layer.

*Rationale:* Application software has to be independent from the underlying hardware in order to be reused (e.g. on other hardware platforms).

AUTOSAR shall provide means for functional modeling.

5

15 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* To enable design of vehicles without the need to preselect a dedicated

**[RS\_Main\_00653]**{DRAFT} **Means for Functional Modeling** d

and Non-AUTOSAR platforms.

hardware for software that is not part of the abstraction layer.

AUTOSAR shall provide an application communication interface.

The AUTOSAR application communication interface shall allow AUTOSAR applications to use the same interface definition independently of whether they

The AUTOSAR hardware abstraction layer shall standardize access to the

The AUTOSAR means for functional modeling shall be the same for AUTOSAR

technology beforehand (AUTOSAR platforms, Non-AUTOSAR platforms)

The AUTOSAR software platform shall be applicable for the domain of real-time

Real time systems are divided into hard and soft real time systems. Hard real time systems always have to deliver the correct result in the given time whereas from soft real time systems it is demanded that they compute the correct

4

*Rationale:* Current in-vehicle E/E-architectures use multiple networks with different

AUTOSAR shall provide runtime diagnostics means.

standards (OBD, ISO14229) and protocols (UDS).

**[RS\_Main\_00280] Standardized Automotive Communication Protocols** d

c*[\(RS\\_PO\\_00003,](#page-13-0) [RS\\_PO\\_00004,](#page-13-1) [RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00009\)](#page-13-5)*

AUTOSAR shall provide function monitoring.

storage of application-internal information at runtime.

about the ECU internal memory usage/addressing.

5

16 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* Standardized diagnostics access is required for field service, approval and

The AUTOSAR runtime diagnostics means shall support the following

AUTOSAR shall support standardized automotive communication protocols.

AUTOSAR shall support the communication between platforms defined by AUTOSAR and platforms defined by other parties (e.g. running other operating

Automotive networks consist of ECUs running different software platforms (including offboard systems) beside the software platforms defined by

The AUTOSAR function monitoring shall include logging, distribution and

The AUTOSAR function monitoring shall be usable without knowing anything

AUTOSAR shall support E/E architectures that use more than one in vehicle

AUTOSAR shall support interconnection of networks via gateways, bridges and

*Dependencies:* [\[RS\\_Main\\_00080\]](#page-12-5), [\[RS\\_Main\\_00507\]](#page-12-16)

c*[\(RS\\_PO\\_00002,](#page-13-2) [RS\\_PO\\_00003,](#page-13-0) [RS\\_PO\\_00004\)](#page-13-1)*

<span id="page-15-0"></span>**[RS\_Main\_00230] Network Technology Support** d

network technology.

network technologies.

**[RS\_Main\_00260] Runtime Diagnostics Means** d

production.

systems).

AUTOSAR.

<span id="page-15-1"></span>**[RS\_Main\_00491] Function Monitoring** d

c*[\(RS\\_PO\\_00004,](#page-13-1) [RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00009\)](#page-13-5)*

repeaters.

*Description:*

c*[\(RS\\_PO\\_00002\)](#page-13-2)*

*Description:*

*Description:*

*Rationale:*

*Description:*

4

AUTOSAR shall provide means for secure onboard communication.

AUTOSAR shall provide intra ECU communication support.

*Rationale:* Software modules send signals to each other to exchange algorithm data.

*Description:* AUTOSAR shall be compliant with the ISO 14229-2 standard for Unified

17 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* UDS-compliant test equipment is currently in widespread use.

The AUTOSAR intra ECU communication support shall enable software modules on the same ECU to communicate with each other with standardized

The AUTOSAR means for secure onboard communication shall include at least

*Rationale:* Standardized function monitoring is required by development to be able to inspect and understand the system behavior at runtime.

**[RS\_Main\_00510] Secure Onboard Communication** d

means to check

• data authenticity, • data integrity,

• optionally confidentiality, • optionally data freshness.

**[RS\_Main\_01001] Intra ECU Communication Support** d

means.

<span id="page-16-0"></span>**[RS\_Main\_00700]**{DRAFT} **UDS Compliance** d

Diagnostic Services (UDS).

c*[\(RS\\_PO\\_00002,](#page-13-2) [RS\\_PO\\_00001\)](#page-12-22)*

c*[\(RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00009\)](#page-13-5)*

c*[\(RS\\_PO\\_00009\)](#page-13-5)*

*Description:*

c*[\(RS\\_PO\\_00005\)](#page-13-4)*

*Description:*

**[RS\_Main\_00010] Safety Mechanisms** d

communication.

operational systems.

power steering systems.

**[RS\_Main\_00030] Safety Related Process Support** d

standards.

ISO26262

c*[\(RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00009\)](#page-13-5)*

c*[\(RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00007,](#page-13-3) [RS\\_PO\\_00009\)](#page-13-5)*

**[RS\_Main\_00011] Mechanisms for Reliable Systems** d

*Description:* AUTOSAR shall provide mechanisms for reliable systems.

*Rationale:* Reliability is one of the important characteristics to achieve safety.

18 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall provide safety mechanisms.

between safety relevant software modules.

implement safety by using the templates.

AUTOSAR shall provide system safety support.

The AUTOSAR safety mechanisms shall ensure freedom from interferences

The AUTOSAR safety mechanisms shall ensure safe inter and intra ECU

The AUTOSAR safety mechanisms shall support the implementation of fail

The AUTOSAR safety mechanisms shall include a methodology how to

Facilitate the development of safety related systems by using AUTOSAR

platforms. Platforms designed for the support of safety related systems are

needed for safety related ECUs like digital engine control units and electronic

The AUTOSAR system safety support shall include at least exchange formats

for safety process relevant information in the development process.

The AUTOSAR system safety support shall enable users to apply safety

configuration and documentation of safety relevant aspects.

The AUTOSAR safety mechanisms shall include a methodology to support the

*Description:*

*Rationale:*

c*[\(RS\\_PO\\_00005\)](#page-13-4)*

*Description:*

*Supporting Material:*

**[RS\_Main\_00012] Highly Available Systems Support** d

Additional Information:

**[RS\_Main\_00080] Formal Description Language** d

AUTOSAR software.

Software allocability and reusability.

and/or AUTOSAR platforms.

<span id="page-18-0"></span>**[RS\_Main\_00190] Non-AUTOSAR Software Integration** d

AUTOSAR versions.

*Description:* AUTOSAR shall support AUTOSAR users to integrate non

platforms.

c*[\(RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00009\)](#page-13-5)*

c*[\(RS\\_PO\\_00004,](#page-13-1) [RS\\_PO\\_00007\)](#page-13-3)*

c*[\(RS\\_PO\\_00003,](#page-13-0) [RS\\_PO\\_00004\)](#page-13-1)*

AUTOSAR shall provide highly available systems support.

available systems support shall ensure availability.

operate. It excludes functions like software updates.

AUTOSAR shall provide a formal description language.

AUTOSAR-compliant software into AUTOSAR software.

19 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* Users want to reuse proprietary software or software based on former

When system malfunction occurs during normal runtime then AUTOSAR highly

Normal runtime: The runtime when system's main function is intended to

Facilitate the development of highly available systems by using AUTOSAR

Highly available systems are required for automated driving applications.

The AUTOSAR formal description language shall allow users to describe

The AUTOSAR formal description language allows users to define application models that abstract from communication configuration, mapping to ECUs

*Description:*

*Rationale:*

*Description:*

*Rationale:*

<span id="page-19-0"></span>**[RS\_Main\_00200] Resource Efficiency** d

• RAM

• ROM, Flash

computers.

• Computing power • Bus bandwith.

**[RS\_Main\_00507] Development Collaboration Support** d

Automotive SPICE

**[RS\_Main\_00514] System Security Support** d

• authenticity, • confidentiality,

• non-repudiation.

• integrity,

c*[\(RS\\_PO\\_00001,](#page-12-22) [RS\\_PO\\_00009\)](#page-13-5)*

exchange formats and methodology.

AUTOSAR shall provide system security support.

The AUTOSAR security properties shall at least include

20 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall al-

low AUTOSAR users to implement AUTOSAR software efficiently with respect to

*Rationale:* Limited resources like flash, RAM, computing power characterize automotive

AUTOSAR shall provide development collaboration support.

The AUTOSAR development collaboration support shall include processes,

During the development of a vehicle, software system at different process steps

information is exchanged between the various partners working independently.

The AUTOSAR system security support shall provide security mechanisms.

The AUTOSAR system security support shall provide security properties.

*Description:*

c*[\(RS\\_PO\\_00002\)](#page-13-2)*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c*[\(RS\\_PO\\_00005\)](#page-13-4)*

<span id="page-20-1"></span>**[RS\_Main\_00180] Intellectual Property Protection** d

intellectual property issues.

on the AUTOSAR standard.

<span id="page-20-0"></span>**[RS\_Main\_00350] Documented Software Architecture** d

**[RS\_Main\_00270] Backward Compatibility** d

AUTOSAR shall provide intellectual property protection.

*Rationale:* Integration of software solutions from different partners requires dealing with

AUTOSAR shall provide Backward Compatibility means.

*Rationale:* Backward compatibility means ensuring a long term usability of devices based

AUTOSAR shall provide a documented software architecture.

perform a safety analysis according to ISO26262.

and implementation are safe is required.

*Rationale:* In the context of the safety-related developments a confirmation that design

AUTOSAR shall provide variant management support.

*Rationale:* Integration of ECUs in one or different E/E-architectures requires variant

21 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

The AUTOSAR documented software architecture shall enable users to

The AUTOSAR variant management support shall enable users to ensure the compatibility of application software across vehicle variants and vehicle

property of development artifacts exchanged between parties.

The AUTOSAR intellectual property protection shall secure the intellectual

The AUTOSAR Backward Compatibility means shall enable users to assess

how to migrate from AUTOSAR release n to AUTOSAR release n+1.

*Description:*

*AppliesTo:* FO

*AppliesTo:* FO

c*[\(RS\\_PO\\_00001,](#page-12-22) [RS\\_PO\\_00002\)](#page-13-2)*

c*[\(RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00009\)](#page-13-5)*

ISO26262

**[RS\_Main\_00360] Variant Management Support** d

software releases.

management.

c*[\(RS\\_PO\\_00007\)](#page-13-3)*

*Description:*

*Description:*

*Supporting Material:*

*Description:*

c*[\(RS\\_PO\\_00002\)](#page-13-2)*

<span id="page-21-0"></span>**5 Platform Level Candidates**

or vehicle.

basic software.

Example from real world:

infrastructure without difficulties.

busses.

change

c*[\(RS\\_PO\\_00001,](#page-12-22) [RS\\_PO\\_00004,](#page-13-1) [RS\\_PO\\_00007\)](#page-13-3)*

*Description:*

*Rationale:*

d

*AppliesTo:* FO

c*[\(RS\\_Main\\_00001\)](#page-12-9)*

*Description:*

*Rationale:*

*Use Case:*

**agement on Application, ECU and System level** d

**[RS\_Main\_00460] AUTOSAR shall standardize methods to organize mode man-**

**[RS\_Main\_00120] AUTOSAR shall provide means to assure interoperability of AUTOSAR implementations (ICC1 level) on application level (RTE) and bus level**

AUTOSAR shall provide specified test cases and the essential test

methodology to ensure interoperability on application (RTE side) and bus level for BSW on ICC1 level (Black Box Test). These specified test cases and its related methodology shall be developed to test implementations of AUTOSAR

Acceptance tests are strongly needed to provide evidence that a product complies with the AUTOSAR specification i.e. to ensure a certain behavior of the regarded elements at the interfaces to application and communication

Integration of the infrastructure SW into a specific ECU, bring it into the

Integration of BSW stack (ICC1 level) to applications and the ECU

Reuse of the same test specification even when the ICC3 specification details

Support test of any ICC implementations (from ICC1 to ICC3).

22 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

E/E-architecture without backlashes on the system.

*Use Case:* Degradation of application functionality in certain power modes.

AUTOSAR shall provide a method to configure mode management

mechanisms for Application Software to control or react on modes of the ECU

The behavior of Application Software highly depends on the overall mode of the ECU. Therefore the method of mode management has to be standardized to achieve the same behavior if Application Software is allocated on another ECU.

**[RS\_Main\_00250] AUTOSAR methodology shall provide a predefinition of typical**

*Description:* The definition and description of roles and activities in the design methodology

*Rationale:* As AUTOSAR enables work-share on different positions and activities it shall provide a common understanding of roles and activities.

partitioning between software integrator and software architect.

**[RS\_Main\_00300] AUTOSAR shall provide data exchange formats to support**

<span id="page-22-0"></span>**[RS\_Main\_00320] AUTOSAR shall provide formats to specify system develop-**

the Application Software in such an environment on an ECU.

23 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* The AUTOSAR format will include system, ECU and SW specification and is

*Use Case:* OEM designs an Application Software and a Supplier will integrate these AUTOSAR Software Applications on an ECU.

necessary for the ECU integration process.

A typical AUTOSAR system is expected to carry a huge number of signals per

To develop vehicle descriptions a good organization of work-share is needed. To support such organizations, well defined concepts for information exchange

In AUTOSAR it shall be possible to describe all requirements of Application Software to their platform environment. This enables the integrator to provide

*Description:* AUTOSAR shall support the work-share in large development projects via

*Use Case:* Share activities like AUTOSAR configuration and Application Software

**work-share in large inter and intra company development groups** d

well-defined exchange formats.

*Use Case:* Data sharing between OEM and 1st Tier supplier.

vehicle.

are required.

should support a work-share model.

**roles and activities** d

*AppliesTo:* FO

c*[\(RS\\_PO\\_00007\)](#page-13-3)*

*Rationale:*

*AppliesTo:* FO

c*[\(RS\\_PO\\_00007\)](#page-13-3)*

**ment** d

*Description:*

*AppliesTo:* FO

c*[\(RS\\_PO\\_00004,](#page-13-1) [RS\\_PO\\_00007\)](#page-13-3)*

<span id="page-23-0"></span>**[RS\_Main\_00340] AUTOSAR shall support the continuous timing requirement**

*Description:* AUTOSAR shall support observation, assessment and methodology of timing

*Description:* AUTOSAR shall define naming conventions for internal and external symbols

<span id="page-23-2"></span>**[RS\_Main\_00002] AUTOSAR shall provide a software platform for high perfor-**

demands regarding computing power and memory.

*Use Case:* Development of applications for automated driving and advanced driving

24 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall provide a software platform called AUTOSAR Adaptive Platform, which targets the domain of automotive applications with high

Advanced automotive applications require a huge amount of ressources (computing power and memory). To develop efficiently such systems a

software platform with different characteristics as required for RS\_Main\_00001 is required e.g. different scheduling strategies, dynamic memory management

Work-share models between OEM and supplier.

Development of AUTOSAR specifications.

Application Software has specific timing requirements which have to follow the common methodology in order to provide reliable and comparable information

Naming conventions shall be defined in specification documents to achieve a standardized and consistent documentation. This is good documentary practice, helps for better understanding, reduces ambiguities and improves

requirements throughout the development cycle.

towards timing.

cooperation

*Use Case:* Real time control of today's gasoline injection system.

<span id="page-23-1"></span>**[RS\_Main\_00500] AUTOSAR shall provide naming conventions** d

created and used by the standard.

**analysis** d

*Rationale:*

*Rationale:*

*Use Case:*

c*[\(RS\\_PO\\_00007\)](#page-13-3)*

*Description:*

*Rationale:*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00001\)](#page-12-9)*

**mance computing platforms** d

etc.

assistance systems

*AppliesTo:* FO

*AppliesTo:* FO

c*[\(RS\\_PO\\_00005\)](#page-13-4)*

<span id="page-24-0"></span>**[RS\_Main\_00400] AUTOSAR shall provide a layered software architecture** d

the Application Software.

*Use Case:* Relocation of yaw rate control from one ECU to another.

Software at the following points in time:

• Life-time: Time after start of production *Rationale:* Enable the reallocation of Application Software to different ECUs.

• Optimization of overall system architecture.

**used by Application Software to support sharing and optimization** d

Share routines between different Applications.

development-time

over the air

c*[\(RS\\_Main\\_00460,](#page-12-18) [RS\\_Main\\_00507\)](#page-12-16)*

• Design-time: During development of the ECUs

*Rationale:*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

*Description:*

*Use Case:*

*Rationale:*

*AppliesTo:* AP

*Dependencies:* RS\_Main\_00141

**AUTOSAR Application Software** d

*Description:* AUTOSAR shall provide a software architecture, which distinguishes between

Application Software, a Runtime Environment and Basic Software.

This enables the reallocation and reuse of Software Components.

<span id="page-24-1"></span>**[RS\_Main\_00150] AUTOSAR shall support the deployment and reallocation of**

The Runtime Environment defines a standardized programming interface for

AUTOSAR shall develop means to enable reallocation of AUTOSAR Application

• Run-time: Time between start-up and shut-down of the software stack

• OEM provides safety or security related software for installation onto vehicle

• Update of (single) Adaptive Application or update of specific configurations

• OEM provides additional QM software for installation onto vehicle

• Developer performs agile development of vehicle functions • Reallocation of yaw rate control from one ECU to another at

<span id="page-24-2"></span>**[RS\_Main\_00410] AUTOSAR shall provide specifications for routines commonly**

*Description:* AUTOSAR shall support the development of Application Software by providing standardized libraries with commonly used functions.

5

25 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

Use of optimized routines by Applications integrated in different ECUs.

4

In engineering, redundancy is the duplication of critical components or functionalities of a system with the intention of increasing reliability of the system. AUTOSAR shall support the freedom of interference according to

*Use Case:* Relocation of SW component from ECU A to ECU B with a different

*Rationale:* Use-Cases like highly automated driving require a high system reliability.

*Use Case:* Driver temporarily/partially passes responsibility for driving task to vehicle.

http://en.wikipedia.org/wiki/Redundancy\_(engineering)

*Description:* AUTOSAR shall support virtualization in a way that it can be hosted and

*Use Case:* Development of ECUs which contain infotainment as well as control

*Rationale:* It shall be possible to run AUTOSAR on top of existing hypervisor solutions.

<span id="page-25-2"></span>**[RS\_Main\_00420] AUTOSAR shall use established software standards and con-**

standards provided that they meet the given requirements.

AUTOSAR in order to ease reuse of existing software.

5

26 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

The different solutions for basic software functionalities shall be consolidated to a single standard. Whenever possible AUTOSAR shall make use of existing

Historically, OEMs and the major Tier1 suppliers have created proprietary standard core solutions, with partly different functionality. To achieve a common standard, which is accepted and used by all of the participating partners these solutions shall be consolidated by AUTOSAR. If an agreed common solution supported by OEMs and Tier 1 already exists, this solution shall be adopted by

executed as a guest operating system in a virtualized environment.

http://en.wikipedia.org/wiki/Active\_redundancy

<span id="page-25-1"></span>**[RS\_Main\_00511] AUTOSAR shall support virtualization** d

**solidate de-facto standards for basic software functionality** d

<span id="page-25-0"></span>**[RS\_Main\_00501] AUTOSAR shall support redundancy concepts** d

microcontroller.

ISO26262.

c*[\(RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00280,](#page-12-7) [RS\\_Main\\_01001\)](#page-12-13)*

*AppliesTo:* FO

*Description:*

*Supporting Material:*

*AppliesTo:* FO

*AppliesTo:* FO

c*[\(RS\\_Main\\_00130\)](#page-12-6)*

*Description:*

*Rationale:*

*AppliesTo:* FO

*Dependencies:* ISO26262

c*[\(RS\\_Main\\_00010,](#page-12-4) [RS\\_Main\\_00011\)](#page-12-1)*

functionality

4

<span id="page-26-0"></span>**[RS\_Main\_00440] AUTOSAR shall standardize access to non-volatile memory** d

*Description:* AUTOSAR shall standardize access to non-volatile memory for code and data

<span id="page-26-1"></span>**[RS\_Main\_00445] AUTOSAR shall standardize access to crypto-specific HW and**

*Description:* The AUTOSAR platforms shall support access to crypto and security related

*Rationale:* Software Components need to encrypt, authenticate and store data in a secure

<span id="page-26-2"></span>**[RS\_Main\_00170] AUTOSAR shall provide secure access to ECU data and ser-**

*Rationale:* Secure access and authentication mechanisms are required for prevention of

27 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

c*[\(RS\\_Main\\_00510,](#page-12-12) [RS\\_Main\\_00010,](#page-12-4) [RS\\_Main\\_00030,](#page-12-14) [RS\\_Main\\_00514\)](#page-12-17)*

AUTOSAR shall provide secured access to ECU data and services by secure authentication of external ECU users. For this mechanisms access control

To fulfill this requirement it is also necessary that the environment that is not standardized by AUTOSAR (e.g. bootloader) matches the same security

Hardware and define Software to access those.

memory for protection against malicious entities.

decisions need to be enforced.

unauthorized access.

requirements.

*Use Case:* Secure V2X connection

Since the current AUTOSAR memory stack only targets non-volatile data memory access, adding the statement clarifies that the memory stack shall also

Operating System in AUTOSAR ECUs.

be capable of accessing code memory.

*Use Case:* NV data storage, software update (OTA, flash bootloader)

Partial Networking. Network Management.

POSIX

memory.

*Use Case:*

*Rationale:*

**SW** d

**vices** d

*Description:*

*Dependencies:*

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

*AppliesTo:* AP, CP

c*[\(RS\\_Main\\_00130\)](#page-12-6)*

*AppliesTo:* FO *Use Case:* Security

c*[\(RS\\_Main\\_00510\)](#page-12-12)*

*AppliesTo:* AP, CP

<span id="page-27-0"></span>**[RS\_Main\_00650] AUTOSAR shall support up - and download of data and soft-**

be supported. Independent access control rules and policies apply.

*Rationale:* Up- and download of data and software is required for software updates using

*Description:* AUTOSAR shall provide a unified way for off- and onboard data calibration. The calibration data shall be accessable by Applications.

<span id="page-27-2"></span>**[RS\_Main\_00026] AUTOSAR shall support high speed and high bandwidth com-**

*Description:* The middleware shall support high speed and high bandwidth communication

*Rationale:* Requirements for communication speed and bandwidth have grown at a rapid pace in the past and continue to grow at an unbroken rate.

*Use Case:* High-bandwidth data like image or sensor data is exchanged between

independently of the location of the applications.

<span id="page-27-3"></span>**[RS\_Main\_01002] AUTOSAR shall support service-oriented communication** d

*Description:* AUTOSAR shall support service-oriented communication between applications

28 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* Reuseability of services and dynamic configuration of communication paths.

*Use Case:* A parking assistant application wants to use camera and radar services.

components within automotive networks.

standardized mechanisms.

*Use Case:* Download of dedicated Software Components in ECU.

*Rationale:* Use of calibration data for production and field service.

between executed SW.

*Use Case:* Measurement and logging of customer data in product use

<span id="page-27-1"></span>**[RS\_Main\_00261] AUTOSAR shall provide means for calibration** d

AUTOSAR shall support standardized up- and download of data and software. For all kind of data exchange between off- and onboard artifacts mechanisms and methods shall be defined. These mechanisms and methods shall support common protocols used for data-transfer. Partial updates of the software shall

**ware** d

*Description:*

*AppliesTo:* AP

*AppliesTo:* FO

*AppliesTo:* FO

*AppliesTo:* AP

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

c*[\(RS\\_Main\\_00653,](#page-12-10) [RS\\_Main\\_00280\)](#page-12-7)*

c*[\(RS\\_Main\\_00260,](#page-12-11) [RS\\_Main\\_00360\)](#page-12-3)*

**munication between executed SW** d

c*[\(RS\\_Main\\_00280,](#page-12-7) [RS\\_Main\\_00012\)](#page-12-15)*

*Dependencies:* RS\_Main\_00150

<span id="page-28-0"></span>**[RS\_Main\_01003] AUTOSAR shall support data-oriented communication** d

configured to receive the respective data. *Rationale:* Transfer data to applications on other ECUs or on the same ECU.

*Use Case:* Send current vehicle speed over CAN bus to various applications.

<span id="page-28-1"></span>**[RS\_Main\_01025]**{DRAFT} **AUTOSAR shall support debugging of software on the**

<span id="page-28-2"></span>**[RS\_Main\_01026]**{DRAFT} **AUTOSAR shall support tracing and profiling on the**

29 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall provide a standardized method and interface to enable debugging the software of AUTOSAR systems with awareness of the AUTOSAR architecture. If a module provides methods of obtaining internal state information to be used by debuggers then it shall use this standardized

Debugging tools need internal information to visualize the state of the software. Components and modules implementing this requirement shall provide the necessary state information that can be used by internal and external tools.

AUTOSAR shall provide a standardized method and interface to enable tracing

and profiling the software of AUTOSAR systems with awareness of the AUTOSAR architecture. If a module provides methods of obtaining internal event information to be used by trace analysis tools, then it shall use this

Tracing and timing analysis tools need internal information to visualize and inspect the run-time behavior of the software. Components and modules implementing this requirement shall provide the necessary details and hooks

AUTOSAR shall support data-oriented communication between applications.

This means that applications are able to send data to all applications

*Description:*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

*Description:*

*Rationale:*

**target and onboard** d

*AppliesTo:* FO

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

*Description:*

*Rationale:*

**target and onboard** d

*AppliesTo:* FO

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

*Dependencies:* RS\_Main\_00150

method.

*Use Case:* Debugging the software.

standardized method.

that can be used by tools.

*Use Case:* Run-time tracing the software, profiling, timing measurement.

<span id="page-29-0"></span>**[RS\_Main\_00503] AUTOSAR shall support change of communication and appli-**

provides these Software changes at runtime.

development or production).

communication.

vehicle backend

entities.

should be safe and secure.

*Use Case:* A service is selected based on availability of sensor data.

*Rationale:* Advanced driving assistance functions have to be updated (e.g. after

*Use Case:* Update of Application Software or update of configuration over the air

<span id="page-29-1"></span>**[RS\_Main\_01004] AUTOSAR shall support standards for wireless off-board com-**

communication needs to support off-board communication standards.

*Description:* AUTOSAR communication shall support standards for wireless off-board

*Use Case:* Services for automotive applications can be provided in cloud instances or

<span id="page-29-2"></span>**[RS\_Main\_01008] AUTOSAR shall provide secure communication with off-board**

*Description:* AUTOSAR communication shall provide secure communication with off-board

*Rationale:* Data should be securely transferred between the vehicle and off-board entities to protect data integrity, privacy and prevent misuse.

*Use Case:* Purchasing applications or unlocking functionality through the headunit HMI

<span id="page-29-3"></span>**[RS\_Main\_01005] AUTOSAR shall establish communication paths dynamically** d

30 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

times during the development process or after release in the field.

*Description:* AUTOSAR communication shall establish communication paths dynamically. *Rationale:* The deployment of services can depend on many factors, changing several

*Rationale:* To be compatible with off-board service providers, the AUTOSAR

Advanced systems require dynamic allocation of AUTOSAR Applications and adaptations of the communication topology after development and production at life-time of the system AUTOSAR shall provide a technical possibility which

**cation software at runtime.** d

*Description:*

*AppliesTo:* AP

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

*AppliesTo:* AP

c*[\(RS\\_Main\\_00280\)](#page-12-7)*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00280\)](#page-12-7)*

*AppliesTo:* AP

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

**entities** d

**munication** d

<span id="page-30-1"></span>**[RS\_Main\_01007] AUTOSAR communication shall assure quality of service on**

Some applications are sensitive to delays in signal reception. Other applications may need guaranteed reception of certain signals for proper

*Description:* AUTOSAR communication shall assure quality of service on communication

*Use Case:* An algorithm in the ESP needs data from the wheel sensors with low-latency

<span id="page-30-0"></span>**[RS\_Main\_00129]**{DRAFT} **AUTOSAR shall tolerate unexpected communication**

*Use Case:* A component can stay unchanged despite that the network it is connected to

*Use Case:* To mitigate potential attackers from taking control of vehicular functions and

31 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

If unanticipated elements of a communication (e.g. new data elements of a serialized data package) are received, AUTOSAR tolerant communication mechanisms shall not invalidate the communication behaviour for anticipated

This allows the extension of existing subsystems or the creation of new subsystems without requiring modifications to unrelated subsystems with

AUTOSAR shall support communication filtering mechanisms. The AUTOSAR communication filtering mechanisms shall be configurable by the means of the

With an increasing risk of remote attacks performed on cars, numerous regulations are now driving the implementation of communication filtering mechanisms in automobiles like UN R155, MIIT ICV, China Gateway GB/T.

**communication** d

*AppliesTo:* AP

c*[\(RS\\_Main\\_00001\)](#page-12-9)*

operation.

and guaranteed reception.

communication elements.

has been modified.

shared communication elements.

<span id="page-30-2"></span>**[RS\_Main\_00131] Communication filtering mechanisms** d

AUTOSAR formal description language.

protect against denial-of-service attacks

*Rationale:*

**elements.** d

*Description:*

*Rationale:*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00270\)](#page-12-0)*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00001\)](#page-12-9)*

*Description:*

*Rationale:*

<span id="page-31-0"></span>**[RS\_Main\_00049] AUTOSAR shall provide an Execution Management for running**

SWCs can be started and stopped based on application logic. To support this, the execution management should be able to facilitate lifecycle operations for

*Description:* The middleware shall provide an execution framework for adaptive SWCs.

*Use Case:* The execution management starts all required SWCs at system initialization.

<span id="page-31-1"></span>**[RS\_Main\_00050] AUTOSAR shall provide an Execution Framework towards ap-**

<span id="page-31-2"></span>**[RS\_Main\_00106] AUTOSAR shall provide the possibility to extend the software**

*Description:* It shall be possible to extend AUTOSAR with new SWCs without recompiling

*Use Case:* A new SWC is introduced to an ECU implementation at a later point in time

<span id="page-31-3"></span>**[RS\_Main\_00100] AUTOSAR shall provide standardized Basic Software** d

*Description:* AUTOSAR shall provide a complete functional specification of the Basic Software including interfaces and behavioral description.

implementing applications on multiple ECUs.

To prevent unnecessary build time, individual SWCs should be able to be compiled independently without the need to recompile all other system

To support reallocation of Software Components it is necessary that the Software Components can rely on identical services provided by the Basic

Software. The Basic Software is a necessary stable foundation for

5

32 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

**plications to implement concurrent application internal control flows** d

their control flows independently.

**with new SWCs without recompiling the platform foundation** d

the platform foundation

during the SW project.

software.

c*[\(RS\\_Main\\_00001,](#page-12-9) [RS\\_Main\\_00300\)](#page-12-21)*

*Description:* AUTOSAR shall provide an Execution Framework towards applications to implement concurrent application internal control flows. *Rationale:* If the execution framework manages numerous running SWCs it will handle

*Use Case:* The execution framework starts several SWCs in an ordered manner.

**multiple applications** d

*AppliesTo:* AP

c*[\(RS\\_Main\\_00060\)](#page-12-2)*

*AppliesTo:* AP

*Rationale:*

*Rationale:*

*AppliesTo:* CP

*AppliesTo:* AP

c*[\(RS\\_Main\\_00460,](#page-12-18) [RS\\_Main\\_00060\)](#page-12-2)*

numerous SWCs.

*Rationale:*

4 *Use Case:* Application Software shall be useable on multiple implementations of the Basic

<span id="page-32-0"></span>**[RS\_Main\_00430] AUTOSAR shall support established automotive communica-**

*Rationale:* Automotive ECUs communicate over different standardized communication systems. These shall be supported by AUTOSAR.

*Use Case:* Implementation of distributed functionality e. g. driving assistance systems

<span id="page-32-1"></span>**[RS\_Main\_00435] AUTOSAR shall support automotive microcontrollers** d

Bus controllers for CAN, LIN, FlexRay, Ethernet

Development of typical automotive control units

33 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

[UC\_AD1.4] Highly Automated Driving

*Description:* AUTOSAR shall support hardware features of commonly used automotive

AUTOSAR ECUs shall support common established communication systems.

Automotive ECUs use dedicated, highly integrated microcontrollers, which have to pass automotive qualification procedures. The AUTOSAR shall support the integrated features of these microcontrollers. These include, but are not limited

c*[\(RS\\_PO\\_00001,](#page-12-22) [RS\\_PO\\_00007,](#page-13-3) [RS\\_Main\\_00130,](#page-12-6) [RS\\_Main\\_00060\)](#page-12-2)*

This includes at least but is not restricted to:

Software.

CAN,

LIN,

FlexRay,

Ethernet

microcontrollers.

to:

Digital I/O

Flash

Microprocessors

Analog/Digital converter Pulse-width modulation

Multiprocessor architectures Many core architectures Memory protection units

**tion standards** d

*Description:*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00280\)](#page-12-7)*

*Rationale:*

*Use Case:*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00001\)](#page-12-9)*

<span id="page-33-0"></span>**[RS\_Main\_00450] AUTOSAR shall standardize access to general purpose I/O** d

*Description:* The AUTOSAR Basic Software shall support access to general purpose I/O. *Rationale:* Software Components need to access application specific hardware (sensor

<span id="page-33-1"></span>**[RS\_Main\_00651]**{DRAFT} **AUTOSAR shall support mirroring of CAN, LIN, and**

AUTOSAR shall support direct forwarding of CAN, LIN, and FlexRay frames from multiple source buses to a destination CAN or FlexRay bus, to Ethernet, or to a proprietary network (CDD). The destination can be a diagnostic connector (CAN, CAN-FD, CAN XL or Ethernet/DoIP), an intermediate bus, or a CDD that represents a special bus or a bus controlled by a non-AUTOSAR application.

It is not always possible or sometimes just too complicated to connect an analysis tool directly to an internal network. Forwarding of internal

communication to a diagnostic connector allows for observation of internal

AUTOSAR shall support the work-share in large development projects via the definition of common data exchange points and profiles which provide guidance with respect to completeness and correctness of data at these data exchange

and actuators)

*Use Case:* Temperature sensor for engine control.

• LIN/CAN -> CAN

**FlexRay to CAN, FlexRay, Ethernet, or proprietary networks** d

• LIN/CAN/CAN-FD -> CAN-FD

• LIN/CAN/CAN-FD/FlexRay -> CAN XL • LIN/CAN/CAN-FD/FlexRay -> FlexRay • LIN/CAN/CAN-FD/FlexRay -> Ethernet • LIN/CAN/CAN-FD/FlexRay -> CDD

communication using an external tester.

**work-share in large inter- and intra-company development groups** d

Concept 634 "Bus Mirroring"

points.

*Use Case:* Debugging of internal networks without direct access from an analysis tool.

<span id="page-33-2"></span>**[RS\_Main\_00301] AUTOSAR shall specify profiles for data exchange to support**

5

34 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

The following forwardings shall be supported:

*AppliesTo:* CP

c*[\(RS\\_Main\\_00130\)](#page-12-6)*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c*()*

*AppliesTo:* CP

4

data exchange point for all stakeholders. Early identification

<span id="page-34-0"></span>**[RS\_Main\_00310] AUTOSAR shall support hierarchical Application Software de-**

adapted / changed in the next hierarchical level.

c*[\(RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00130,](#page-12-6) [RS\\_Main\\_00080,](#page-12-5) [RS\\_Main\\_00300\)](#page-12-21)*

Test concept shall address explicitly efficiency.

implement the tests and who execute the tests).

5

35 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* Objective is to allow each actor in the development chain to focus on the

*Use Case:* Software development of an engine management system can only be achieved

<span id="page-34-1"></span>**[RS\_Main\_00121] Acceptance tests shall minimize test effort and test costs** d

AUTOSAR shall provide means to structure Application Software in a hierarchical way, so that only links to outside Software need to be treated /

In order to avoid redundant test cycles and ease the reuse of test results for users of AUTOSAR standard, acceptance tests shall focus on reduction of test

Users of acceptance tests will typically use these tests for checking that a BSW

development process. Within this development process, there are usually more

The acceptance tests are thus not required to test the BSW in full depth and with full coverage and can therefore not replace release tests at OEMs or

Standard test ease the reuse of test results because they are commonly understood by different market partners (who use the test results / who

implementation is mature enough to enter the user's ECU software

of possible data exchange problems.

*Dependencies:* RS\_Main\_00300, RS\_Main\_00250, RS\_Main\_00251 *Use Case:* Data sharing between OEM and 1st Tier supplier.

c*[\(RS\\_Main\\_00060,](#page-12-2) [RS\\_Main\\_00300,](#page-12-21) [RS\\_Main\\_00250\)](#page-12-20)*

required level and tasks.

effort and test costs.

Tier1s.

by using hierarchical strategies.

in-depth release tests in place.

Smooth exchange of data between different stakeholders by improved tool interoperability. Avoid iterations due to incomplete data. Clear definition of a

*Rationale:*

*AppliesTo:* FO

**sign methods** d

*AppliesTo:* FO

*Description:*

*Description:*

*Rationale:*

4

<span id="page-35-0"></span>**[RS\_Main\_00122] Acceptance tests shall test interoperability of BSW implemen-**

*Description:* Acceptance tests shall ensure interoperability of BSW implementations of one

*Rationale:* Sourcing and differences in lifecycles of ECUs require flexibility in the choice of

*Use Case:* Heterogenic vehicle networks of ECUs with different BSW implementations of

<span id="page-35-1"></span>**[RS\_Main\_00123] Acceptance tests shall test interoperability of BSW implemen-**

*Description:* Acceptance tests shall test interoperability of BSW implementations in vehicle

*Use Case:* heterogenic vehicle networks of ECUs from different suppliers and gateways

<span id="page-35-2"></span>**[RS\_Main\_00124] Acceptance tests shall test interoperability of BSW implemen-**

implementations. The used application interfaces have to behave the same.

Support for different development cycles for applications and BSW

*Description:* Acceptance tests shall test interoperability of BSW implementations to

*Rationale:* Application development has to be independent from the different BSW

Strategic, abstract and generic application development

36 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

implementation (where test results will be provided)

required) / documentation of the standard test supported by a BSW

Selection of the standard tests needed for an application (where test results are

BSW handover into Development process

AUTOSAR release in one vehicle network

**tations of one AUTOSAR release in one vehicle network** d

BSW implementations

the same AUTOSAR release

*Rationale:* BSW is supplied from various sources and suppliers

*Use Case:*

c*[\(RS\\_Main\\_00120\)](#page-12-19)*

c*[\(RS\\_Main\\_00120\)](#page-12-19)*

c*[\(RS\\_Main\\_00120\)](#page-12-19)*

*Use Case:*

c*[\(RS\\_Main\\_00120\)](#page-12-19)*

**tations to applications** d

**tations in vehicle networks** d

networks.

applications.

implementations

<span id="page-36-0"></span>**[RS\_Main\_00125] Acceptance tests shall provide means to measure the BSW**

<span id="page-36-1"></span>**[RS\_Main\_00128] Acceptance tests shall cover a commonly agreed subset of**

*Description:* Acceptance tests shall cover a commonly agreed subset of AUTOSAR

<span id="page-36-2"></span>**[RS\_Main\_00490] AUTOSAR processes shall be compliant to ISO26262** d

decides to accept the BSW for further usage in projects.

*Use Case:* Specification and implementation effort focussed on the features or test cases

*Rationale:* AUTOSAR shall support the development of systems according to the highest

availability and fail-operational systems for highly automated driving

*Use Case:* Development of safety related automotive systems, e.g. to achieve high

*Description:* The AUTOSAR platforms shall support a time synchronization of ECUs with multiple timebases over automotive communication busses.

5

37 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

<span id="page-36-3"></span>**[RS\_Main\_00512] AUTOSAR shall support time synchronization** d

*Rationale:* A synchronized time between the ECUs in a vehicle is necessary.

An existing test specification provides verification for requirements that are available with the AUTOSAR software standard. A common set of test cases as

By definition acceptance tests are designed from user perspective, the user

The configurability of AUTOSAR requires focusing on the most used features.

To develop safety related automotive systems all processes applied need to follow the corresponding requirements given in ISO26262.Accordingly the applicable process related requirements of ISO26262 have to be fulfilled by

a reference enables the verification in the software implementation.

*Description:* Acceptance tests shall provide a reference to measure maturity.

*Use Case:* Reuse of standard tests during the qualification process of BSW

implementation.

requirements.

with the highest market needs

AUTOSAR processes.

ASIL.

ISO26262

**implementation maturity** d

*Rationale:*

*Rationale:*

c*[\(RS\\_Main\\_00120\)](#page-12-19)*

*AppliesTo:* FO

c*[\(RS\\_Main\\_00030\)](#page-12-14)*

*AppliesTo:* FO

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00120\)](#page-12-19)*

**AUTOSAR requirements** d

4 *Use Case:* Time synchronized applications, vehicle-wide synchronized logging and sensor

<span id="page-37-0"></span>**[RS\_Main\_00285] AUTOSAR shall support protocols for Intelligent Transporta-**

*Description:* AUTOSAR communication shall support geo-networking, transport protocols

components of a V2X stack.

standardized sending applications

*Description:* AUTOSAR shall support time sensitive communication.

*Use Case:* Sensor fusion, Audio/Video applications

EN 302 636, EN 302 636, ETSI TS 102 636-3

<span id="page-37-1"></span>**[RS\_Main\_00286]**{DRAFT} **Time Sensitive Communication Support** d

*Rationale:* Guaranteed network robustness and low latency for time critical traffic.

c*[\(RS\\_PO\\_00003,](#page-13-0) [RS\\_PO\\_00004,](#page-13-1) [RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00009,](#page-13-5) [RS\\_PO\\_00010\)](#page-13-6)*

38 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

and facility protocols for Vehicle-2-X applications as defined by ETSI

Geo-networking (GN) and the basic transport protocol (BTP) are essential

The facilities (FAC) implement the functionality for reception and transmission of standardized V2X messages. V2X facilities also build the interface for vehicle specific applications. For the European market they especially support decoding, encoding and management of cooperative awareness messages.

All protocols are accompanied by standardized mechanisms to secure privacy

Examples e.g. enhance traffic flow by provision of infrastructure messages

and maintain availability of the service in highly congested areas

(traffic lights ahead, ...) to software components, implementation of

fusion

c*[\(RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00009\)](#page-13-5)*

**tion Systems** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*AppliesTo:* FO

*AppliesTo:* FO

c*[\(RS\\_PO\\_00005,](#page-13-4) [RS\\_PO\\_00009\)](#page-13-5)*

<span id="page-38-0"></span>**6 References**

AUTOSAR\_FO\_TR\_Glossary

39 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

<span id="page-38-1"></span>[1] Glossary

<span id="page-39-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R23-11**

[\[RS\\_Main\\_00286\]](#page-37-1) Time Sensitive Communication Support

<span id="page-39-2"></span>**A.1.1 Added Requirements in R23-11**

<span id="page-39-3"></span>**A.1.2 Changed Requirements in R23-11**

[\[RS\\_Main\\_00012\]](#page-12-15) Highly Available Systems Support

between executed SW

[\[RS\\_Main\\_00060\]](#page-12-2) Standardized Application Communication Interface [\[RS\\_Main\\_00100\]](#page-31-3) AUTOSAR shall provide standardized Basic Software

vehicle networks

applications

requirements

[\[RS\\_Main\\_00261\]](#page-27-1) AUTOSAR shall provide means for calibration

maturity

[\[RS\\_Main\\_00180\]](#page-20-1) Intellectual Property Protection

[\[RS\\_Main\\_00270\]](#page-12-0) Backward Compatibility

[\[RS\\_Main\\_00121\]](#page-34-1) Acceptance tests shall minimize test effort and test costs

**Number Heading**

**Number Heading**

[\[RS\\_Main\\_00026\]](#page-27-2)

[\[RS\\_Main\\_00050\]](#page-31-1)

[\[RS\\_Main\\_00106\]](#page-31-2)

[\[RS\\_Main\\_00122\]](#page-35-0)

[\[RS\\_Main\\_00123\]](#page-35-1)

[\[RS\\_Main\\_00124\]](#page-35-2)

[\[RS\\_Main\\_00125\]](#page-36-0)

[\[RS\\_Main\\_00128\]](#page-36-1)

[\[RS\\_Main\\_00301\]](#page-33-2)

<span id="page-39-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Added Requirements in R23-11**

implement concurrent application internal control flows

SWCs without recompiling the platform foundation

AUTOSAR release in one vehicle network

[\[RS\\_Main\\_00170\]](#page-26-2) AUTOSAR shall provide secure access to ECU data and services

large inter- and intra-company development groups 5

40 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall support high speed and high bandwidth communication

AUTOSAR shall provide an Execution Framework towards applications to

AUTOSAR shall provide the possibility to extend the software with new

Acceptance tests shall test interoperability of BSW implementations in

Acceptance tests shall test interoperability of BSW implementations to

Acceptance tests shall cover a commonly agreed subset of AUTOSAR

Acceptance tests shall provide means to measure the BSW implementation

AUTOSAR shall specify profiles for data exchange to support work-share in

Acceptance tests shall test interoperability of BSW implementations of one

4

de-facto standards for basic software functionality [\[RS\\_Main\\_00430\]](#page-32-0) AUTOSAR shall support established automotive communication standards

[\[RS\\_Main\\_00435\]](#page-32-1) AUTOSAR shall support automotive microcontrollers

[\[RS\\_Main\\_00490\]](#page-36-2) AUTOSAR processes shall be compliant to ISO26262

[\[RS\\_Main\\_00501\]](#page-25-0) AUTOSAR shall support redundancy concepts

at runtime. [\[RS\\_Main\\_00507\]](#page-12-16) Development Collaboration Support [\[RS\\_Main\\_00510\]](#page-12-12) Secure Onboard Communication [\[RS\\_Main\\_00511\]](#page-25-1) AUTOSAR shall support virtualization

[\[RS\\_Main\\_00450\]](#page-33-0) AUTOSAR shall standardize access to general purpose I/O

[\[RS\\_Main\\_00650\]](#page-27-0) AUTOSAR shall support up - and download of data and software

[\[RS\\_Main\\_01005\]](#page-29-3) AUTOSAR shall establish communication paths dynamically

FlexRay, Ethernet, or proprietary networks [\[RS\\_Main\\_01004\]](#page-29-1) AUTOSAR shall support standards for wireless off-board communication

[\[RS\\_Main\\_01008\]](#page-29-2) AUTOSAR shall provide secure communication with off-board entities [\[RS\\_Main\\_01025\]](#page-28-1) AUTOSAR shall support debugging of software on the target and onboard [\[RS\\_Main\\_01026\]](#page-28-2) AUTOSAR shall support tracing and profiling on the target and onboard

[\[RS\\_Main\\_01007\]](#page-30-1) AUTOSAR communication shall assure quality of service on communication

**Table A.2: Changed Requirements in R23-11**

41 of 41 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall use established software standards and consolidate

AUTOSAR shall support change of communication and application software

AUTOSAR shall support mirroring of CAN, LIN, and FlexRay to CAN,

**Number Heading**

[\[RS\\_Main\\_00491\]](#page-15-1) Function Monitoring

<span id="page-40-0"></span>**A.1.3 Deleted Requirements in R23-11**

[\[RS\\_Main\\_00420\]](#page-25-2)

[\[RS\\_Main\\_00503\]](#page-29-0)

[\[RS\\_Main\\_00651\]](#page-33-1)

none