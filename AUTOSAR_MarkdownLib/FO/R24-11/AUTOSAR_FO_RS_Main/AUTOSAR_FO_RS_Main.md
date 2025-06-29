**Document Title** Main Requirements

**Document Change History**

• set document to obsolete

• Introduced IEEE 1722 related features handling of streams and tunneling legacy communication (CAN and LIN)

and Methodology extension for modelling of TSN related features

• Introduced Secure SOME/IP-ACL

• OBSOLETE requirements and traces to OSOLETE requirements removed

• Added definition of explicity backward compability for AUTOSAR extensions

• Requirements reworked with experts

• Requirements rephrased according

• Requirements checked according requirements quality criteria

• [RS\_Main\_00513] removed

• [\[RS\\_Main\\_00129\]](#page-32-0) added

• CANXL support added

• Firewall support added

sentence pattern

• [\[RS\\_Main\\_00700\]](#page-15-0) added

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** obsolete **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

**Document Identification No** 54

2024-11-27 R24-11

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

2 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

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

3 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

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

Administration • Changed [\[RS\\_Main\\_00270\]](#page-10-0)

• safety requirements

[RS\_Main\_00370]

• Legal disclaimer revised

• Legal disclaimer revised

• Changed [RS\_Main\_00090] and

• Document meta information extended

• Small layout adaptations made

• "Revision Information" added

• Changed [\[RS\\_Main\\_00011\]](#page-10-1) ,

• Changed [RS\_Main\_00020]

• Changed [\[RS\\_Main\\_00010\]](#page-10-4),

• Changed [RS\_Main\_00160],

[RS\_Main\_00050], [\[RS\\_Main\\_00080\]](#page-10-5), [RS\_Main\_00090], [\[RS\\_Main\\_00130\]](#page-10-6), [\[RS\\_Main\\_00230\]](#page-13-0), [RS\_Main\_00240]

5

• Removed section "2.1 Recipients"

[\[RS\\_Main\\_00060\]](#page-10-2), [RS\_Main\_00300], [RS\_Main\_00310], [RS\_Main\_00320], [RS\_Main\_00330], [RS\_Main\_00340], [\[RS\\_Main\\_00350\]](#page-20-0), [\[RS\\_Main\\_00360\]](#page-10-3), [RS\_Main\_00370], [RS\_Main\_00380]

• "Advice for users" revised

• Legal disclaimer revised

• Update of section 3.1.1

• Use Case added

• Rationale extended

• Rationale added

5

4 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

[\[RS\\_Main\\_00280\]](#page-10-7)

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

5 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of the document](#page-7-0) 8

[2 How to read this document](#page-8-0) 9

[3 Requirements Tracing](#page-10-8) 11

[4 Requirements Specification](#page-12-0) 13

[5 Platform Level Candidates](#page-21-0) 22

[6 References](#page-42-0) 43

[A Change history of AUTOSAR traceable items](#page-43-0) 44

[lease R24-11](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [A.1.1 Added Requirements in R24-11](#page-43-2) . . . . . . . . . . . . . . . . . 44 [A.1.2 Changed Requirements in R24-11](#page-43-3) . . . . . . . . . . . . . . . . 44 [A.1.3 Deleted Requirements in R24-11](#page-43-4) . . . . . . . . . . . . . . . . . 44

[lease R23-11](#page-43-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [A.2.1 Added Requirements in R23-11](#page-43-6) . . . . . . . . . . . . . . . . . 44 [A.2.2 Changed Requirements in R23-11](#page-43-7) . . . . . . . . . . . . . . . . 44 [A.2.3 Deleted Requirements in R23-11](#page-45-0) . . . . . . . . . . . . . . . . . 46

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-43-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-43-5)

7 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

[2.1 Conventions used](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Acronyms and Abbreviations](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

> hardware abstraction layer

intellectual property protection

highly available systems support

runtime diagnostics means

security mechanisms

means for secure onboard communication

<span id="page-7-0"></span>**1 Scope of the document**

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

<span id="page-7-1"></span>mechanisms

**Figure 1.1: Requirements Scope**

8 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

migration

AUTOSAR

intra ECU communication support

The scope of the requirements in this document is illustrated in figure [1.1.](#page-7-1)

security properties

software platform

<span id="page-8-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

document are to be interpreted as follows.

<span id="page-8-1"></span>**2.1 Conventions used**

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

9 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

tation, which does not include the option (except, of course, for the feature the option

All acronyms and abbreviations used throughout this document are included in the

10 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

official AUTOSAR Glossary [\[1\]](#page-42-1). For respective explanation please see there.

provides.)

<span id="page-9-0"></span>**2.2 Acronyms and Abbreviations**

<span id="page-10-8"></span>**3 Requirements Tracing**

**Requirement Description Satisfied by**

<span id="page-10-16"></span><span id="page-10-1"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_Main\\_00501\]](#page-26-0) **[RS\_Main\_00012]** Highly Available Systems Support [\[RS\\_Main\\_00026\]](#page-29-0)

Communication Interface

<span id="page-10-5"></span>**[RS\_Main\_00080]** Formal Description Language [\[RS\\_Main\\_00310\]](#page-37-1)

assure interoperability of AUTOSAR implementations (ICC1 level) on application level (RTE) and bus level

a predefinition of typical roles and

<span id="page-10-15"></span><span id="page-10-0"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_Main\\_00261\]](#page-28-1) **[RS\_Main\_00270]** Backward Compatibility [\[RS\\_Main\\_00129\]](#page-32-0)

Communication Protocols

exchange formats to support work-share in large inter and intra company development groups

<span id="page-10-3"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_Main\\_00261\]](#page-28-1)

<span id="page-10-11"></span>**[RS\_Main\_00507]** Development Collaboration Support [\[RS\\_Main\\_00150\]](#page-25-1)

<span id="page-10-19"></span><span id="page-10-13"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_Main\\_00170\]](#page-28-0) **[RS\_Main\_00653]** Means for Functional Modeling [\[RS\\_Main\\_00650\]](#page-28-2) **[RS\_Main\_01001]** Intra ECU Communication Support [\[RS\\_Main\\_00410\]](#page-25-0)

portability of software.

to organize mode management on Application, ECU and System level

<span id="page-10-18"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_Main\\_00170\]](#page-28-0) [\[RS\\_Main\\_00445\]](#page-27-1)

5

11 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

and links to the fulfilments of these.

<span id="page-10-2"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-10-10"></span>**[RS\_Main\_00120]** AUTOSAR shall provide means to

<span id="page-10-20"></span>**[RS\_Main\_00250]** AUTOSAR methodology shall provide

activities

<span id="page-10-7"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-10-21"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

<span id="page-10-22"></span><span id="page-10-12"></span>**[RS\_PO\_00001]** AUTOSAR shall support the

<span id="page-10-9"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

The following table references the requirements specified in [RS\_ProjectObjectives]

[\[RS\\_Main\\_00131\]](#page-33-0) [\[RS\\_Main\\_00435\]](#page-35-0) [\[RS\\_Main\\_00460\]](#page-10-9) [\[RS\\_Main\\_01007\]](#page-32-1)

[\[RS\\_Main\\_00049\]](#page-33-1) [\[RS\\_Main\\_00050\]](#page-33-2) [\[RS\\_Main\\_00100\]](#page-34-1) [\[RS\\_Main\\_00301\]](#page-37-0) [\[RS\\_Main\\_00310\]](#page-37-1) [\[RS\\_Main\\_00400\]](#page-24-1) [\[RS\\_Main\\_00410\]](#page-25-0) [\[RS\\_Main\\_00420\]](#page-26-1) [\[RS\\_Main\\_00503\]](#page-31-0) [\[RS\\_Main\\_01002\]](#page-29-1) [\[RS\\_Main\\_01003\]](#page-29-2) [\[RS\\_Main\\_01005\]](#page-32-2) [\[RS\\_Main\\_01025\]](#page-30-0) [\[RS\\_Main\\_01026\]](#page-30-1)

[\[RS\\_Main\\_00121\]](#page-38-0) [\[RS\\_Main\\_00122\]](#page-38-1) [\[RS\\_Main\\_00123\]](#page-39-0) [\[RS\\_Main\\_00124\]](#page-39-1) [\[RS\\_Main\\_00125\]](#page-39-2) [\[RS\\_Main\\_00128\]](#page-40-1)

[\[RS\\_Main\\_00440\]](#page-27-0) [\[RS\\_Main\\_00450\]](#page-36-0)

[\[RS\\_Main\\_00026\]](#page-29-0) [\[RS\\_Main\\_00410\]](#page-25-0) [\[RS\\_Main\\_00430\]](#page-35-1) [\[RS\\_Main\\_00650\]](#page-28-2) [\[RS\\_Main\\_01004\]](#page-31-1) [\[RS\\_Main\\_01008\]](#page-31-2)

[\[RS\\_Main\\_00106\]](#page-34-0) [\[RS\\_Main\\_00301\]](#page-37-0)

[\[RS\\_Main\\_00050\]](#page-33-2) [\[RS\\_Main\\_00150\]](#page-25-1)

[\[RS\\_Main\\_00060\]](#page-10-2) [\[RS\\_Main\\_00100\]](#page-34-1) [\[RS\\_Main\\_00120\]](#page-10-10) [\[RS\\_Main\\_00130\]](#page-10-6) [\[RS\\_Main\\_00270\]](#page-10-0) [\[RS\\_Main\\_00507\]](#page-10-11)

[\[RS\\_Main\\_00511\]](#page-26-2)

[\[RS\\_Main\\_00301\]](#page-37-0)

[\[RS\\_Main\\_00310\]](#page-37-1)

[\[RS\\_Main\\_01001\]](#page-10-12)

<span id="page-10-14"></span>**[RS\_Main\_00001]** Real-Time System Software Platform [\[RS\\_Main\\_00002\]](#page-24-0) [\[RS\\_Main\\_00106\]](#page-34-0)

<span id="page-10-4"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_Main\\_00170\]](#page-28-0) [\[RS\\_Main\\_00501\]](#page-26-0)

<span id="page-10-17"></span>**[RS\_Main\_00030]** Safety Related Process Support [\[RS\\_Main\\_00170\]](#page-28-0) [\[RS\\_Main\\_00490\]](#page-40-0)

<span id="page-10-6"></span>**[RS\_Main\_00130]** Hardware Abstraction Layer [\[RS\\_Main\\_00100\]](#page-34-1) [\[RS\\_Main\\_00310\]](#page-37-1)

4

[\[RS\\_Main\\_00060\]](#page-10-2) [\[RS\\_Main\\_00130\]](#page-10-6) [\[RS\\_Main\\_00200\]](#page-18-0) [\[RS\\_Main\\_00230\]](#page-13-0) [\[RS\\_Main\\_00270\]](#page-10-0) [\[RS\\_Main\\_00360\]](#page-10-3) [\[RS\\_Main\\_00653\]](#page-10-13) [\[RS\\_Main\\_01001\]](#page-10-12)

[\[RS\\_Main\\_00280\]](#page-10-7) [\[RS\\_Main\\_00285\]](#page-41-0)

[\[RS\\_Main\\_00001\]](#page-10-14) [\[RS\\_Main\\_00080\]](#page-10-5) [\[RS\\_Main\\_00120\]](#page-10-10) [\[RS\\_Main\\_00190\]](#page-18-1) [\[RS\\_Main\\_00260\]](#page-10-15) [\[RS\\_Main\\_00280\]](#page-10-7) [\[RS\\_Main\\_00285\]](#page-41-0) [\[RS\\_Main\\_00320\]](#page-22-0)

[\[RS\\_Main\\_00010\]](#page-10-4) [\[RS\\_Main\\_00011\]](#page-10-1) [\[RS\\_Main\\_00012\]](#page-10-16) [\[RS\\_Main\\_00030\]](#page-10-17) [\[RS\\_Main\\_00260\]](#page-10-15) [\[RS\\_Main\\_00280\]](#page-10-7) [\[RS\\_Main\\_00285\]](#page-41-0) [\[RS\\_Main\\_00286\]](#page-41-1) [\[RS\\_Main\\_00340\]](#page-23-0) [\[RS\\_Main\\_00350\]](#page-20-0) [\[RS\\_Main\\_00510\]](#page-10-18) [\[RS\\_Main\\_00512\]](#page-40-2) [\[RS\\_Main\\_00514\]](#page-10-19) [\[RS\\_Main\\_00700\]](#page-15-0)

[\[RS\\_Main\\_00030\]](#page-10-17) [\[RS\\_Main\\_00060\]](#page-10-2) [\[RS\\_Main\\_00080\]](#page-10-5) [\[RS\\_Main\\_00100\]](#page-34-1) [\[RS\\_Main\\_00120\]](#page-10-10) [\[RS\\_Main\\_00180\]](#page-19-0) [\[RS\\_Main\\_00250\]](#page-10-20) [\[RS\\_Main\\_00300\]](#page-10-21) [\[RS\\_Main\\_00320\]](#page-22-0) [\[RS\\_Main\\_00500\]](#page-23-1)

[\[RS\\_Main\\_00011\]](#page-10-1) [\[RS\\_Main\\_00012\]](#page-10-16) [\[RS\\_Main\\_00030\]](#page-10-17) [\[RS\\_Main\\_00260\]](#page-10-15) [\[RS\\_Main\\_00280\]](#page-10-7) [\[RS\\_Main\\_00285\]](#page-41-0) [\[RS\\_Main\\_00286\]](#page-41-1) [\[RS\\_Main\\_00350\]](#page-20-0) [\[RS\\_Main\\_00491\]](#page-14-0) [\[RS\\_Main\\_00507\]](#page-10-11) [\[RS\\_Main\\_00512\]](#page-40-2) [\[RS\\_Main\\_00700\]](#page-15-0)

[\[RS\\_Main\\_00653\]](#page-10-13)

[\[RS\\_Main\\_00653\]](#page-10-13)

[\[RS\\_Main\\_00285\]](#page-41-0)

**Table 3.1: Requirements Tracing**

12 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

**Requirement Description Satisfied by**

and hardware variants.

scalability to different architectures

architecture for automotive software.

development of dependable systems.

collaboration between partners.

international automotive standards and state-of-the-art technologies.

exchange with non AUTOSAR

<span id="page-11-0"></span>**[RS\_PO\_00003]** AUTOSAR shall be domain agnostic. [\[RS\\_Main\\_00001\]](#page-10-14) [\[RS\\_Main\\_00190\]](#page-18-1)

<span id="page-11-2"></span>**[RS\_PO\_00002]** AUTOSAR shall support the

<span id="page-11-1"></span>**[RS\_PO\_00004]** AUTOSAR shall define an open

<span id="page-11-4"></span>**[RS\_PO\_00005]** AUTOSAR shall support the

<span id="page-11-3"></span>**[RS\_PO\_00007]** AUTOSAR shall enable the

<span id="page-11-5"></span>**[RS\_PO\_00009]** AUTOSAR shall support applicable

<span id="page-11-6"></span>**[RS\_PO\_00010]** AUTOSAR shall support data

systems.

<span id="page-12-0"></span>**4 Requirements Specification**

*Upstream requirements:* [RS\\_PO\\_00003,](#page-11-0) [RS\\_PO\\_00004](#page-11-1)

Additional Information:

systems.

d

c

d

c

d

*Description:*

*Description:*

*Description:*

**[RS\_Main\_00001] Real-Time System Software Platform**

AUTOSAR shall provide a software platform.

answer in a given time in a dedicated average.

**[RS\_Main\_00060] Standardized Application Communication Interface**

are located on the same or on different ECUs.

*Rationale:* A standardized interface definition for applications is a prerequisite for the reuse of software and hardware independent deployment.

AUTOSAR shall provide a hardware abstraction layer.

hardware for software that is not part of the abstraction layer. 5

13 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall provide an application communication interface.

The AUTOSAR application communication interface shall allow AUTOSAR applications to use the same interface definition independently of whether they

The AUTOSAR hardware abstraction layer shall standardize access to the

*Upstream requirements:* [RS\\_PO\\_00001,](#page-10-22) [RS\\_PO\\_00002,](#page-11-2) [RS\\_PO\\_00007](#page-11-3)

**[RS\_Main\_00130] Hardware Abstraction Layer** *Upstream requirements:* [RS\\_PO\\_00001,](#page-10-22) [RS\\_PO\\_00002](#page-11-2)

The AUTOSAR software platform shall be applicable for the domain of real-time

Real time systems are divided into hard and soft real time systems. Hard real time systems always have to deliver the correct result in the given time whereas from soft real time systems it is demanded that they compute the correct

4

*Rationale:* Application software has to be independent from the underlying hardware in order to be reused (e.g. on other hardware platforms).

AUTOSAR shall provide means for functional modeling.

*Rationale:* To enable design of vehicles without the need to preselect a dedicated

*Rationale:* Current in-vehicle E/E-architectures use multiple networks with different

AUTOSAR shall provide runtime diagnostics means.

standards (OBD, ISO14229) and protocols (UDS).

5

14 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

The AUTOSAR runtime diagnostics means shall support the following

The AUTOSAR means for functional modeling shall be the same for AUTOSAR

technology beforehand (AUTOSAR platforms, Non-AUTOSAR platforms)

AUTOSAR shall support E/E architectures that use more than one in vehicle

AUTOSAR shall support interconnection of networks via gateways, bridges and

**[RS\_Main\_00653] Means for Functional Modeling**

*Dependencies:* [\[RS\\_Main\\_00080\]](#page-10-5), [\[RS\\_Main\\_00507\]](#page-10-11)

<span id="page-13-0"></span>**[RS\_Main\_00230] Network Technology Support**

network technology.

network technologies.

*Upstream requirements:* [RS\\_PO\\_00004,](#page-11-1) [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00009](#page-11-5)

**[RS\_Main\_00260] Runtime Diagnostics Means**

repeaters.

*Upstream requirements:* [RS\\_PO\\_00002](#page-11-2)

*Upstream requirements:* [RS\\_PO\\_00002,](#page-11-2) [RS\\_PO\\_00003,](#page-11-0) [RS\\_PO\\_00004](#page-11-1)

and Non-AUTOSAR platforms.

*Status:* DRAFT

c

d

c

d

c

d

*Description:*

*Description:*

4

AUTOSAR shall support standardized automotive communication protocols.

AUTOSAR shall support the communication between platforms defined by AUTOSAR and platforms defined by other parties (e.g. running other operating

Automotive networks consist of ECUs running different software platforms (including offboard systems) beside the software platforms defined by

The AUTOSAR function monitoring shall include logging, distribution and

The AUTOSAR function monitoring shall be usable without knowing anything

*Rationale:* Standardized diagnostics access is required for field service, approval and

**[RS\_Main\_00280] Standardized Automotive Communication Protocols** *Upstream requirements:* [RS\\_PO\\_00003,](#page-11-0) [RS\\_PO\\_00004,](#page-11-1) [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00009](#page-11-5)

AUTOSAR shall provide function monitoring.

storage of application-internal information at runtime.

about the ECU internal memory usage/addressing.

*Rationale:* Standardized function monitoring is required by development to be able to inspect and understand the system behavior at runtime.

15 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

production.

systems).

AUTOSAR.

<span id="page-14-0"></span>**[RS\_Main\_00491] Function Monitoring** *Upstream requirements:* [RS\\_PO\\_00009](#page-11-5)

c

d

c

d

c

*Description:*

*Rationale:*

**[RS\_Main\_00510] Secure Onboard Communication**

means to check

• data authenticity, • data integrity,

• optionally confidentiality, • optionally data freshness.

**[RS\_Main\_01001] Intra ECU Communication Support**

*Upstream requirements:* [RS\\_PO\\_00002,](#page-11-2) [RS\\_PO\\_00001](#page-10-22)

*Upstream requirements:* [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00009](#page-11-5)

Diagnostic Services (UDS).

means.

<span id="page-15-0"></span>**[RS\_Main\_00700] UDS Compliance**

*Status:* DRAFT

AUTOSAR shall provide means for secure onboard communication.

AUTOSAR shall provide intra ECU communication support.

*Rationale:* Software modules send signals to each other to exchange algorithm data.

*Description:* AUTOSAR shall be compliant with the ISO 14229-2 standard for Unified

16 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* UDS-compliant test equipment is currently in widespread use.

The AUTOSAR intra ECU communication support shall enable software modules on the same ECU to communicate with each other with standardized

The AUTOSAR means for secure onboard communication shall include at least

*Upstream requirements:* [RS\\_PO\\_00005](#page-11-4)

d

c

d

c

d

c

*Description:*

**[RS\_Main\_00010] Safety Mechanisms** *Upstream requirements:* [RS\\_PO\\_00005](#page-11-4)

communication.

operational systems.

power steering systems.

**[RS\_Main\_00030] Safety Related Process Support**

standards.

ISO26262

*Upstream requirements:* [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00007,](#page-11-3) [RS\\_PO\\_00009](#page-11-5)

AUTOSAR shall provide system safety support.

AUTOSAR shall provide safety mechanisms.

between safety relevant software modules.

implement safety by using the templates.

The AUTOSAR safety mechanisms shall ensure freedom from interferences

The AUTOSAR safety mechanisms shall ensure safe inter and intra ECU

The AUTOSAR safety mechanisms shall support the implementation of fail

The AUTOSAR safety mechanisms shall include a methodology how to

Facilitate the development of safety related systems by using AUTOSAR

platforms. Platforms designed for the support of safety related systems are

needed for safety related ECUs like digital engine control units and electronic

The AUTOSAR system safety support shall include at least exchange formats

for safety process relevant information in the development process.

17 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

The AUTOSAR system safety support shall enable users to apply safety

configuration and documentation of safety relevant aspects.

The AUTOSAR safety mechanisms shall include a methodology to support the

d

*Description:*

*Rationale:*

*Description:*

*Supporting Material:*

c

d

c

**[RS\_Main\_00011] Mechanisms for Reliable Systems**

**[RS\_Main\_00012] Highly Available Systems Support**

Additional Information:

platforms.

**[RS\_Main\_00080] Formal Description Language** *Upstream requirements:* [RS\\_PO\\_00004,](#page-11-1) [RS\\_PO\\_00007](#page-11-3)

AUTOSAR software.

Software allocability and reusability.

and/or AUTOSAR platforms.

*Upstream requirements:* [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00009](#page-11-5)

*Description:* AUTOSAR shall provide mechanisms for reliable systems.

*Rationale:* Reliability is one of the important characteristics to achieve safety.

AUTOSAR shall provide highly available systems support.

available systems support shall ensure availability.

operate. It excludes functions like software updates.

AUTOSAR shall provide a formal description language.

18 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

When system malfunction occurs during normal runtime then AUTOSAR highly

Normal runtime: The runtime when system's main function is intended to

Facilitate the development of highly available systems by using AUTOSAR

Highly available systems are required for automated driving applications.

The AUTOSAR formal description language shall allow users to describe

The AUTOSAR formal description language allows users to define application models that abstract from communication configuration, mapping to ECUs

*Upstream requirements:* [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00009](#page-11-5)

d

c

d

*Description:*

*Rationale:*

*Description:*

*Rationale:*

c

d

c

<span id="page-18-1"></span>**[RS\_Main\_00190] Non-AUTOSAR Software Integration**

*Description:* AUTOSAR shall support AUTOSAR users to integrate non

AUTOSAR-compliant software into AUTOSAR software.

*Rationale:* Limited resources like flash, RAM, computing power characterize automotive

AUTOSAR shall provide development collaboration support.

19 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

The AUTOSAR development collaboration support shall include processes,

During the development of a vehicle, software system at different process steps

information is exchanged between the various partners working independently.

low AUTOSAR users to implement AUTOSAR software efficiently with respect to

*Rationale:* Users want to reuse proprietary software or software based on former

*Upstream requirements:* [RS\\_PO\\_00003,](#page-11-0) [RS\\_PO\\_00004](#page-11-1)

AUTOSAR versions.

AUTOSAR shall al-

<span id="page-18-0"></span>**[RS\_Main\_00200] Resource Efficiency** *Upstream requirements:* [RS\\_PO\\_00002](#page-11-2)

• RAM

• ROM, Flash

computers.

• Computing power • Bus bandwith.

**[RS\_Main\_00507] Development Collaboration Support**

exchange formats and methodology.

*Upstream requirements:* [RS\\_PO\\_00001,](#page-10-22) [RS\\_PO\\_00009](#page-11-5)

Automotive SPICE

d

c

d

c

d

c

*Description:*

*Rationale:*

*Supporting Material:*

**[RS\_Main\_00514] System Security Support**

• authenticity, • confidentiality,

• non-repudiation.

<span id="page-19-0"></span>**[RS\_Main\_00180] Intellectual Property Protection**

intellectual property issues.

**[RS\_Main\_00270] Backward Compatibility**

*Upstream requirements:* [RS\\_PO\\_00001,](#page-10-22) [RS\\_PO\\_00002](#page-11-2)

• integrity,

*Upstream requirements:* [RS\\_PO\\_00007](#page-11-3)

AUTOSAR shall provide system security support.

The AUTOSAR security properties shall at least include

AUTOSAR shall provide intellectual property protection.

*Rationale:* Integration of software solutions from different partners requires dealing with

AUTOSAR shall provide Backward Compatibility means.

5

20 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

property of development artifacts exchanged between parties.

The AUTOSAR intellectual property protection shall secure the intellectual

The AUTOSAR Backward Compatibility means shall enable users to assess

how to migrate from AUTOSAR release n to AUTOSAR release n+1.

The AUTOSAR system security support shall provide security mechanisms.

The AUTOSAR system security support shall provide security properties.

*Upstream requirements:* [RS\\_PO\\_00005](#page-11-4)

d

c

d

c

d

*Description:*

*Description:*

*AppliesTo:* FO

4 *Rationale:* Backward compatibility means ensuring a long term usability of devices based

AUTOSAR shall provide a documented software architecture.

perform a safety analysis according to ISO26262.

and implementation are safe is required.

*Rationale:* In the context of the safety-related developments a confirmation that design

AUTOSAR shall provide variant management support.

*Rationale:* Integration of ECUs in one or different E/E-architectures requires variant

21 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

The AUTOSAR variant management support shall enable users to ensure the compatibility of application software across vehicle variants and vehicle

The AUTOSAR documented software architecture shall enable users to

on the AUTOSAR standard.

<span id="page-20-0"></span>**[RS\_Main\_00350] Documented Software Architecture**

*Upstream requirements:* [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00009](#page-11-5)

ISO26262

*Upstream requirements:* [RS\\_PO\\_00002](#page-11-2)

**[RS\_Main\_00360] Variant Management Support**

software releases.

management.

*AppliesTo:* FO

c

d

c

d

c

*Description:*

*Supporting Material:*

<span id="page-21-0"></span>**5 Platform Level Candidates**

*Upstream requirements:* [RS\\_Main\\_00001](#page-10-14)

or vehicle.

d

c

d

*Description:*

*Rationale:*

*Use Case:*

c

*Description:*

*Rationale:*

*AppliesTo:* FO

**agement on Application, ECU and System level**

**[RS\_Main\_00460] AUTOSAR shall standardize methods to organize mode man-**

**[RS\_Main\_00120] AUTOSAR shall provide means to assure interoperability of AUTOSAR implementations (ICC1 level) on application level (RTE) and bus level**

AUTOSAR shall provide specified test cases and the essential test

methodology to ensure interoperability on application (RTE side) and bus level for BSW on ICC1 level (Black Box Test). These specified test cases and its related methodology shall be developed to test implementations of AUTOSAR

Acceptance tests are strongly needed to provide evidence that a product complies with the AUTOSAR specification i.e. to ensure a certain behavior of the regarded elements at the interfaces to application and communication

Integration of the infrastructure SW into a specific ECU, bring it into the

Integration of BSW stack (ICC1 level) to applications and the ECU

Reuse of the same test specification even when the ICC3 specification details

Support test of any ICC implementations (from ICC1 to ICC3).

22 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

E/E-architecture without backlashes on the system.

*Use Case:* Degradation of application functionality in certain power modes.

*Upstream requirements:* [RS\\_PO\\_00001,](#page-10-22) [RS\\_PO\\_00004,](#page-11-1) [RS\\_PO\\_00007](#page-11-3)

basic software.

Example from real world:

infrastructure without difficulties.

busses.

change

AUTOSAR shall provide a method to configure mode management

mechanisms for Application Software to control or react on modes of the ECU

The behavior of Application Software highly depends on the overall mode of the ECU. Therefore the method of mode management has to be standardized to achieve the same behavior if Application Software is allocated on another ECU.

**[RS\_Main\_00250] AUTOSAR methodology shall provide a predefinition of typical**

*Description:* The definition and description of roles and activities in the design methodology

*Rationale:* As AUTOSAR enables work-share on different positions and activities it shall provide a common understanding of roles and activities.

partitioning between software integrator and software architect.

**[RS\_Main\_00300] AUTOSAR shall provide data exchange formats to support**

*Description:* AUTOSAR shall support the work-share in large development projects via

<span id="page-22-0"></span>**[RS\_Main\_00320] AUTOSAR shall provide formats to specify system develop-**

the Application Software in such an environment on an ECU.

*Rationale:* The AUTOSAR format will include system, ECU and SW specification and is

5

23 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

necessary for the ECU integration process.

A typical AUTOSAR system is expected to carry a huge number of signals per

To develop vehicle descriptions a good organization of work-share is needed. To support such organizations, well defined concepts for information exchange

In AUTOSAR it shall be possible to describe all requirements of Application Software to their platform environment. This enables the integrator to provide

*Use Case:* Share activities like AUTOSAR configuration and Application Software

**work-share in large inter and intra company development groups**

well-defined exchange formats.

*Use Case:* Data sharing between OEM and 1st Tier supplier.

should support a work-share model.

**roles and activities**

*AppliesTo:* FO

d

c

d

c

d

**ment**

*Description:*

*Rationale:*

*AppliesTo:* FO

*Upstream requirements:* [RS\\_PO\\_00007](#page-11-3)

*Upstream requirements:* [RS\\_PO\\_00007](#page-11-3)

vehicle.

are required.

*Upstream requirements:* [RS\\_PO\\_00004,](#page-11-1) [RS\\_PO\\_00007](#page-11-3)

4

<span id="page-23-0"></span>**[RS\_Main\_00340] AUTOSAR shall support the continuous timing requirement**

*Description:* AUTOSAR shall support observation, assessment and methodology of timing

*Description:* AUTOSAR shall define naming conventions for internal and external symbols

24 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

Work-share models between OEM and supplier.

Development of AUTOSAR specifications.

Application Software has specific timing requirements which have to follow the common methodology in order to provide reliable and comparable information

Naming conventions shall be defined in specification documents to achieve a standardized and consistent documentation. This is good documentary practice, helps for better understanding, reduces ambiguities and improves

requirements throughout the development cycle.

*Use Case:* OEM designs an Application Software and a Supplier will integrate these AUTOSAR Software Applications on an ECU.

*AppliesTo:* FO

*Upstream requirements:* [RS\\_PO\\_00005](#page-11-4)

*Upstream requirements:* [RS\\_PO\\_00007](#page-11-3)

cooperation

towards timing.

*Use Case:* Real time control of today's gasoline injection system.

<span id="page-23-1"></span>**[RS\_Main\_00500] AUTOSAR shall provide naming conventions**

created and used by the standard.

c

d

c

d

c

*Rationale:*

*Use Case:*

*AppliesTo:* FO

**analysis**

*Rationale:*

*AppliesTo:* FO

<span id="page-24-0"></span>**[RS\_Main\_00002] AUTOSAR shall provide a software platform for high perfor-**

demands regarding computing power and memory.

*Use Case:* Development of applications for automated driving and advanced driving

<span id="page-24-1"></span>**[RS\_Main\_00400] AUTOSAR shall provide a layered software architecture**

*Description:* AUTOSAR shall provide a software architecture, which distinguishes between

Application Software, a Runtime Environment and Basic Software.

This enables the reallocation and reuse of Software Components.

25 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

The Runtime Environment defines a standardized programming interface for

AUTOSAR shall provide a software platform called AUTOSAR Adaptive Platform, which targets the domain of automotive applications with high

Advanced automotive applications require a huge amount of ressources (computing power and memory). To develop efficiently such systems a

software platform with different characteristics as required for RS\_Main\_00001 is required e.g. different scheduling strategies, dynamic memory management

**mance computing platforms**

d

c

d

c

*Rationale:*

*AppliesTo:* CP

*Description:*

*Rationale:*

*AppliesTo:* FO

*Upstream requirements:* [RS\\_Main\\_00001](#page-10-14)

etc.

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

assistance systems

the Application Software.

*Use Case:* Relocation of yaw rate control from one ECU to another.

<span id="page-25-1"></span>**[RS\_Main\_00150] AUTOSAR shall support the deployment and reallocation of**

AUTOSAR shall develop means to enable reallocation of AUTOSAR Application

• Run-time: Time between start-up and shut-down of the software stack

• OEM provides safety or security related software for installation onto vehicle

• Update of (single) Adaptive Application or update of specific configurations

• OEM provides additional QM software for installation onto vehicle

• Developer performs agile development of vehicle functions • Reallocation of yaw rate control from one ECU to another at

<span id="page-25-0"></span>**[RS\_Main\_00410] AUTOSAR shall provide specifications for routines commonly**

*Description:* AUTOSAR shall support the development of Application Software by providing standardized libraries with commonly used functions.

26 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

Use of optimized routines by Applications integrated in different ECUs.

**AUTOSAR Application Software**

d

*Description:*

*Use Case:*

c

d

c

*Rationale:*

*AppliesTo:* FO

*AppliesTo:* AP

*Dependencies:* RS\_Main\_00141

*Upstream requirements:* [RS\\_Main\\_00460,](#page-10-9) [RS\\_Main\\_00507](#page-10-11)

development-time

over the air

microcontroller.

Software at the following points in time:

• Life-time: Time after start of production *Rationale:* Enable the reallocation of Application Software to different ECUs.

• Optimization of overall system architecture.

**used by Application Software to support sharing and optimization** *Upstream requirements:* [RS\\_Main\\_00060,](#page-10-2) [RS\\_Main\\_00280,](#page-10-7) [RS\\_Main\\_01001](#page-10-12)

Share routines between different Applications.

*Use Case:* Relocation of SW component from ECU A to ECU B with a different

• Design-time: During development of the ECUs

<span id="page-26-0"></span>**[RS\_Main\_00501] AUTOSAR shall support redundancy concepts**

In engineering, redundancy is the duplication of critical components or functionalities of a system with the intention of increasing reliability of the system. AUTOSAR shall support the freedom from interference according to

*Rationale:* Use-Cases like highly automated driving require a high system reliability.

*Use Case:* Driver temporarily/partially passes responsibility for driving task to vehicle.

http://en.wikipedia.org/wiki/Redundancy\_(engineering)

*Description:* AUTOSAR shall support virtualization in a way that it can be hosted and

*Use Case:* Development of ECUs which contain infotainment as well as control

**solidate de-facto standards for basic software functionality**

*Rationale:* It shall be possible to run AUTOSAR on top of existing hypervisor solutions.

<span id="page-26-1"></span>**[RS\_Main\_00420] AUTOSAR shall use established software standards and con-**

standards provided that they meet the given requirements. 5

27 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

The different solutions for basic software functionalities shall be consolidated to a single standard. Whenever possible AUTOSAR shall make use of existing

executed as a guest operating system in a virtualized environment.

http://en.wikipedia.org/wiki/Active\_redundancy

<span id="page-26-2"></span>**[RS\_Main\_00511] AUTOSAR shall support virtualization**

*Upstream requirements:* [RS\\_Main\\_00010,](#page-10-4) [RS\\_Main\\_00011](#page-10-1)

ISO26262.

*Upstream requirements:* [RS\\_Main\\_00130](#page-10-6)

functionality

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

d

c

d

c

d

*Description:*

*Description:*

*Supporting Material:*

*AppliesTo:* FO

*AppliesTo:* FO

*Dependencies:* ISO26262

4

AUTOSAR in order to ease reuse of existing software.

<span id="page-27-0"></span>**[RS\_Main\_00440] AUTOSAR shall standardize access to non-volatile memory**

*Description:* AUTOSAR shall standardize access to non-volatile memory for code and data

<span id="page-27-1"></span>**[RS\_Main\_00445] AUTOSAR shall standardize access to crypto-specific HW and**

*Description:* The AUTOSAR platforms shall support access to crypto and security related

*Rationale:* Software Components need to encrypt, authenticate and store data in a secure

28 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

Hardware and define Software to access those.

memory for protection against malicious entities.

Since the current AUTOSAR memory stack only targets non-volatile data memory access, adding the statement clarifies that the memory stack shall also

Operating System in AUTOSAR ECUs.

be capable of accessing code memory.

*Use Case:* NV data storage, software update (OTA, flash bootloader)

Partial Networking. Network Management.

POSIX

*Upstream requirements:* [RS\\_Main\\_00130](#page-10-6)

*Upstream requirements:* [RS\\_Main\\_00510](#page-10-18)

memory.

Historically, OEMs and the major Tier1 suppliers have created proprietary standard core solutions, with partly different functionality. To achieve a common standard, which is accepted and used by all of the participating partners these solutions shall be consolidated by AUTOSAR. If an agreed common solution supported by OEMs and Tier 1 already exists, this solution shall be adopted by

*Rationale:*

*Use Case:*

*Rationale:*

*AppliesTo:* AP, CP

*AppliesTo:* FO *Use Case:* Security

c

d

c

**SW**

d

c

*AppliesTo:* FO

<span id="page-28-0"></span>**[RS\_Main\_00170] AUTOSAR shall provide secure access to ECU data and ser-**

*Upstream requirements:* [RS\\_Main\\_00510,](#page-10-18) [RS\\_Main\\_00010,](#page-10-4) [RS\\_Main\\_00030,](#page-10-17) [RS\\_Main\\_00514](#page-10-19)

*Rationale:* Secure access and authentication mechanisms are required for prevention of

<span id="page-28-2"></span>**[RS\_Main\_00650] AUTOSAR shall support up - and download of data and soft-**

decisions need to be enforced.

unauthorized access.

*Upstream requirements:* [RS\\_Main\\_00653,](#page-10-13) [RS\\_Main\\_00280](#page-10-7)

standardized mechanisms.

*Upstream requirements:* [RS\\_Main\\_00260,](#page-10-15) [RS\\_Main\\_00360](#page-10-3)

*Use Case:* Download of dedicated Software Components in ECU.

<span id="page-28-1"></span>**[RS\_Main\_00261] AUTOSAR shall provide means for calibration**

*Rationale:* Use of calibration data for production and field service.

*Use Case:* Measurement and logging of customer data in product use

requirements.

*Use Case:* Secure V2X connection

AUTOSAR shall provide secured access to ECU data and services by secure authentication of external ECU users. For this mechanisms access control

To fulfill this requirement it is also necessary that the environment that is not standardized by AUTOSAR (e.g. bootloader) matches the same security

AUTOSAR shall support standardized up- and download of data and software. For all kind of data exchange between off- and onboard artifacts mechanisms and methods shall be defined. These mechanisms and methods shall support common protocols used for data-transfer. Partial updates of the software shall

be supported. Independent access control rules and policies apply.

*Rationale:* Up- and download of data and software is required for software updates using

*Description:* AUTOSAR shall provide a unified way for off- and onboard data calibration. The calibration data shall be accessable by Applications.

29 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

**vices**

*Description:*

*Dependencies:*

*AppliesTo:* AP, CP

d

c

d

c

d

c

**ware**

*Description:*

*AppliesTo:* AP

*AppliesTo:* FO

<span id="page-29-0"></span>**[RS\_Main\_00026] AUTOSAR shall support high speed and high bandwidth com-**

*Description:* The middleware shall support high speed and high bandwidth communication

*Rationale:* Requirements for communication speed and bandwidth have grown at a rapid pace in the past and continue to grow at an unbroken rate.

*Use Case:* High-bandwidth data like image or sensor data is exchanged between

<span id="page-29-1"></span>**[RS\_Main\_01002] AUTOSAR shall support service-oriented communication**

*Description:* AUTOSAR shall support service-oriented communication between applications

*Rationale:* Reuseability of services and dynamic configuration of communication paths.

*Use Case:* A parking assistant application wants to use camera and radar services.

<span id="page-29-2"></span>**[RS\_Main\_01003] AUTOSAR shall support data-oriented communication**

configured to receive the respective data. *Rationale:* Transfer data to applications on other ECUs or on the same ECU.

*Use Case:* Send current vehicle speed over CAN bus to various applications.

30 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall support data-oriented communication between applications.

This means that applications are able to send data to all applications

independently of the location of the applications.

components within automotive networks.

**munication between executed SW**

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

*AppliesTo:* FO

*AppliesTo:* AP

*Dependencies:* RS\_Main\_00150

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

d

c

d

c

d

c

*Description:*

*AppliesTo:* FO

*Dependencies:* RS\_Main\_00150

*Upstream requirements:* [RS\\_Main\\_00280,](#page-10-7) [RS\\_Main\\_00012](#page-10-16)

between executed SW.

<span id="page-30-0"></span>**[RS\_Main\_01025] AUTOSAR shall support debugging of software on the target**

<span id="page-30-1"></span>**[RS\_Main\_01026] AUTOSAR shall support tracing and profiling on the target and**

AUTOSAR shall provide a standardized method and interface to enable debugging the software of AUTOSAR systems with awareness of the AUTOSAR architecture. If a module provides methods of obtaining internal state information to be used by debuggers then it shall use this standardized

Debugging tools need internal information to visualize the state of the software. Components and modules implementing this requirement shall provide the necessary state information that can be used by internal and external tools.

AUTOSAR shall provide a standardized method and interface to enable tracing

and profiling the software of AUTOSAR systems with awareness of the AUTOSAR architecture. If a module provides methods of obtaining internal event information to be used by trace analysis tools, then it shall use this

Tracing and timing analysis tools need internal information to visualize and inspect the run-time behavior of the software. Components and modules implementing this requirement shall provide the necessary details and hooks

**and onboard**

*Description:*

*Rationale:*

**onboard**

*Description:*

*Rationale:*

*AppliesTo:* FO

*AppliesTo:* FO

d

c

d

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

method.

*Use Case:* Debugging the software.

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

standardized method.

that can be used by tools.

*Use Case:* Run-time tracing the software, profiling, timing measurement.

31 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Status:* DRAFT

<span id="page-31-0"></span>**[RS\_Main\_00503] AUTOSAR shall support change of communication and appli-**

provides these Software changes at runtime.

development or production).

*Rationale:* Advanced driving assistance functions have to be updated (e.g. after

*Use Case:* Update of Application Software or update of configuration over the air

<span id="page-31-1"></span>**[RS\_Main\_01004] AUTOSAR shall support standards for wireless off-board com-**

communication needs to support off-board communication standards.

*Description:* AUTOSAR communication shall support standards for wireless off-board

*Use Case:* Services for automotive applications can be provided in cloud instances or

<span id="page-31-2"></span>**[RS\_Main\_01008] AUTOSAR shall provide secure communication with off-board**

*Description:* AUTOSAR communication shall provide secure communication with off-board

*Rationale:* Data should be securely transferred between the vehicle and off-board entities to protect data integrity, privacy and prevent misuse.

*Use Case:* Purchasing applications or unlocking functionality through the headunit HMI

32 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* To be compatible with off-board service providers, the AUTOSAR

Advanced systems require dynamic allocation of AUTOSAR Applications and adaptations of the communication topology after development and production at life-time of the system AUTOSAR shall provide a technical possibility which

**cation software at runtime.**

d

c

d

c

d

c

**entities**

*Description:*

**munication**

*AppliesTo:* AP

*AppliesTo:* AP

*AppliesTo:* FO

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

*Upstream requirements:* [RS\\_Main\\_00280](#page-10-7)

*Upstream requirements:* [RS\\_Main\\_00280](#page-10-7)

entities.

should be safe and secure.

communication.

vehicle backend

<span id="page-32-2"></span>**[RS\_Main\_01005] AUTOSAR shall establish communication paths dynamically**

*Description:* AUTOSAR communication shall establish communication paths dynamically. *Rationale:* The deployment of services can depend on many factors, changing several

*Use Case:* A service is selected based on availability of sensor data.

times during the development process or after release in the field.

<span id="page-32-1"></span>**[RS\_Main\_01007] AUTOSAR communication shall assure quality of service on**

*Description:* AUTOSAR communication shall assure quality of service on communication

*Use Case:* An algorithm in the ESP needs data from the wheel sensors with low-latency

<span id="page-32-0"></span>**[RS\_Main\_00129] AUTOSAR shall tolerate unexpected communication elements.**

*Use Case:* A component can stay unchanged despite that the network it is connected to

33 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

If unanticipated elements of a communication (e.g. new data elements of a serialized data package) are received, AUTOSAR tolerant communication mechanisms shall not invalidate the communication behaviour for anticipated

This allows the extension of existing subsystems or the creation of new subsystems without requiring modifications to unrelated subsystems with

Some applications are sensitive to delays in signal reception. Other applications may need guaranteed reception of certain signals for proper

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

*Upstream requirements:* [RS\\_Main\\_00001](#page-10-14)

operation.

and guaranteed reception.

communication elements.

has been modified.

shared communication elements.

*AppliesTo:* AP

**communication**

*Rationale:*

*AppliesTo:* AP

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00270](#page-10-0)

d

c

d

c

d

c

*Description:*

*Rationale:*

*AppliesTo:* FO

<span id="page-33-0"></span>**[RS\_Main\_00131] Communication filtering mechanisms**

AUTOSAR formal description language.

protect against denial-of-service attacks

AUTOSAR shall support communication filtering mechanisms. The AUTOSAR communication filtering mechanisms shall be configurable by the means of the

SWCs can be started and stopped based on application logic. To support this, the execution management should be able to facilitate lifecycle operations for

With an increasing risk of remote attacks performed on cars, numerous regulations are now driving the implementation of communication filtering mechanisms in automobiles like UN R155, MIIT ICV, China Gateway GB/T.

*Use Case:* To mitigate potential attackers from taking control of vehicular functions and

<span id="page-33-1"></span>**[RS\_Main\_00049] AUTOSAR shall provide an Execution Management for running**

*Description:* The middleware shall provide an execution framework for adaptive SWCs.

*Use Case:* The execution management starts all required SWCs at system initialization.

<span id="page-33-2"></span>**[RS\_Main\_00050] AUTOSAR shall provide an Execution Framework towards ap-**

**plications to implement concurrent application internal control flows**

*Description:* AUTOSAR shall provide an Execution Framework towards applications to implement concurrent application internal control flows. *Rationale:* If the execution framework manages numerous running SWCs it will handle

*Use Case:* The execution framework starts several SWCs in an ordered manner.

34 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Upstream requirements:* [RS\\_Main\\_00001](#page-10-14)

d

c

d

c

d

c

*Rationale:*

*Description:*

*Rationale:*

*AppliesTo:* FO

**multiple applications**

*AppliesTo:* AP

*AppliesTo:* AP

*Upstream requirements:* [RS\\_Main\\_00060](#page-10-2)

numerous SWCs.

*Upstream requirements:* [RS\\_Main\\_00460,](#page-10-9) [RS\\_Main\\_00060](#page-10-2)

their control flows independently.

<span id="page-34-0"></span>**[RS\_Main\_00106] AUTOSAR shall provide the possibility to extend the software**

*Description:* It shall be possible to extend AUTOSAR with new SWCs without recompiling

*Use Case:* A new SWC is introduced to an ECU implementation at a later point in time

<span id="page-34-1"></span>**[RS\_Main\_00100] AUTOSAR shall provide standardized Basic Software**

*Upstream requirements:* [RS\\_PO\\_00001,](#page-10-22) [RS\\_PO\\_00007,](#page-11-3) [RS\\_Main\\_00130,](#page-10-6) [RS\\_Main\\_00060](#page-10-2)

*Description:* AUTOSAR shall provide a complete functional specification of the Basic Software including interfaces and behavioral description.

implementing applications on multiple ECUs.

To prevent unnecessary build time, individual SWCs should be able to be compiled independently without the need to recompile all other system

To support reallocation of Software Components it is necessary that the Software Components can rely on identical services provided by the Basic

Software. The Basic Software is a necessary stable foundation for

*Use Case:* Application Software shall be useable on multiple implementations of the Basic

35 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

**with new SWCs without recompiling the platform foundation**

*Upstream requirements:* [RS\\_Main\\_00001,](#page-10-14) [RS\\_Main\\_00300](#page-10-21)

the platform foundation

during the SW project.

software.

Software.

d

c

d

c

*Rationale:*

*AppliesTo:* CP

*Rationale:*

*AppliesTo:* AP

<span id="page-35-1"></span>**[RS\_Main\_00430] AUTOSAR shall support established automotive communica-**

This includes at least but is not restricted to:

*Rationale:* Automotive ECUs communicate over different standardized communication systems. These shall be supported by AUTOSAR.

*Use Case:* Implementation of distributed functionality e. g. driving assistance systems

<span id="page-35-0"></span>**[RS\_Main\_00435] AUTOSAR shall support automotive microcontrollers**

*Description:* AUTOSAR shall support hardware features of commonly used automotive

Bus controllers for CAN, LIN, FlexRay, Ethernet

Development of typical automotive control units

36 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

[UC\_AD1.4] Highly Automated Driving

Automotive ECUs use dedicated, highly integrated microcontrollers, which have to pass automotive qualification procedures. The AUTOSAR shall support the integrated features of these microcontrollers. These include, but are not limited

AUTOSAR ECUs shall support common established communication systems.

**tion standards**

*Description:*

*AppliesTo:* CP

d

c

d

*Rationale:*

*Use Case:*

c

*AppliesTo:* CP

*Upstream requirements:* [RS\\_Main\\_00280](#page-10-7)

CAN,

LIN,

*Upstream requirements:* [RS\\_Main\\_00001](#page-10-14)

to:

Digital I/O

Flash

Microprocessors

Analog/Digital converter Pulse-width modulation

Multiprocessor architectures Many core architectures Memory protection units

microcontrollers.

FlexRay,

Ethernet

<span id="page-36-0"></span>**[RS\_Main\_00450] AUTOSAR shall standardize access to general purpose I/O**

*Description:* The AUTOSAR Basic Software shall support access to general purpose I/O. *Rationale:* Software Components need to access application specific hardware (sensor

<span id="page-36-1"></span>**[RS\_Main\_00651] AUTOSAR shall support mirroring of CAN, LIN, and FlexRay to**

The following forwardings shall be supported:

AUTOSAR shall support direct forwarding of CAN, LIN, and FlexRay frames from multiple source buses to a destination CAN or FlexRay bus, to Ethernet, or to a proprietary network (CDD). The destination can be a diagnostic connector (CAN, CAN-FD, CAN XL or Ethernet/DoIP), an intermediate bus, or a CDD that represents a special bus or a bus controlled by a non-AUTOSAR application.

It is not always possible or sometimes just too complicated to connect an analysis tool directly to an internal network. Forwarding of internal

communication to a diagnostic connector allows for observation of internal

*Upstream requirements:* [RS\\_Main\\_00130](#page-10-6)

*AppliesTo:* CP

*Status:* DRAFT

*Description:*

*Rationale:*

*Supporting Material:*

c

*AppliesTo:* CP

and actuators)

*Use Case:* Temperature sensor for engine control.

**CAN, FlexRay, Ethernet, or proprietary networks**

• LIN/CAN -> CAN

• LIN/CAN/CAN-FD -> CAN-FD

• LIN/CAN/CAN-FD/FlexRay -> CAN XL • LIN/CAN/CAN-FD/FlexRay -> FlexRay • LIN/CAN/CAN-FD/FlexRay -> Ethernet • LIN/CAN/CAN-FD/FlexRay -> CDD

communication using an external tester.

Concept 634 "Bus Mirroring"

*Use Case:* Debugging of internal networks without direct access from an analysis tool.

37 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

d

c

d

<span id="page-37-0"></span>**[RS\_Main\_00301] AUTOSAR shall specify profiles for data exchange to support**

data exchange point for all stakeholders. Early identification

<span id="page-37-1"></span>**[RS\_Main\_00310] AUTOSAR shall support hierarchical Application Software de-**

*Upstream requirements:* [RS\\_Main\\_00060,](#page-10-2) [RS\\_Main\\_00130,](#page-10-6) [RS\\_Main\\_00080,](#page-10-5) [RS\\_Main\\_00300](#page-10-21)

adapted / changed in the next hierarchical level.

required level and tasks.

by using hierarchical strategies.

*Rationale:* Objective is to allow each actor in the development chain to focus on the

*Use Case:* Software development of an engine management system can only be achieved

38 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall provide means to structure Application Software in a hierarchical way, so that only links to outside Software need to be treated /

AUTOSAR shall support the work-share in large development projects via the definition of common data exchange points and profiles which provide guidance with respect to completeness and correctness of data at these data exchange

Smooth exchange of data between different stakeholders by improved tool interoperability. Avoid iterations due to incomplete data. Clear definition of a

**work-share in large inter- and intra-company development groups** *Upstream requirements:* [RS\\_Main\\_00060,](#page-10-2) [RS\\_Main\\_00300,](#page-10-21) [RS\\_Main\\_00250](#page-10-20)

of possible data exchange problems.

*Dependencies:* RS\_Main\_00300, RS\_Main\_00250, RS\_Main\_00251 *Use Case:* Data sharing between OEM and 1st Tier supplier.

d

c

d

c

*Description:*

*Rationale:*

**sign methods**

*Description:*

*AppliesTo:* FO

*AppliesTo:* FO

points.

<span id="page-38-0"></span>**[RS\_Main\_00121] Acceptance tests shall minimize test effort and test costs**

Test concept shall address explicitly efficiency.

implement the tests and who execute the tests).

implementation (where test results will be provided)

<span id="page-38-1"></span>**[RS\_Main\_00122] Acceptance tests shall test interoperability of BSW implemen-**

*Description:* Acceptance tests shall ensure interoperability of BSW implementations of one

*Rationale:* Sourcing and differences in lifecycles of ECUs require flexibility in the choice of

*Use Case:* Heterogenic vehicle networks of ECUs with different BSW implementations of

39 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR release in one vehicle network

BSW handover into Development process

In order to avoid redundant test cycles and ease the reuse of test results for users of AUTOSAR standard, acceptance tests shall focus on reduction of test

Users of acceptance tests will typically use these tests for checking that a BSW

development process. Within this development process, there are usually more

The acceptance tests are thus not required to test the BSW in full depth and with full coverage and can therefore not replace release tests at OEMs or

Standard test ease the reuse of test results because they are commonly understood by different market partners (who use the test results / who

required) / documentation of the standard test supported by a BSW

Selection of the standard tests needed for an application (where test results are

implementation is mature enough to enter the user's ECU software

*Upstream requirements:* [RS\\_Main\\_00120](#page-10-10)

Tier1s.

*Upstream requirements:* [RS\\_Main\\_00120](#page-10-10)

effort and test costs.

in-depth release tests in place.

**tations of one AUTOSAR release in one vehicle network**

BSW implementations

the same AUTOSAR release

d

*Description:*

*Rationale:*

*Use Case:*

c

d

c

<span id="page-39-0"></span>**[RS\_Main\_00123] Acceptance tests shall test interoperability of BSW implemen-**

*Description:* Acceptance tests shall test interoperability of BSW implementations in vehicle

*Use Case:* heterogenic vehicle networks of ECUs from different suppliers and gateways

<span id="page-39-1"></span>**[RS\_Main\_00124] Acceptance tests shall test interoperability of BSW implemen-**

*Description:* Acceptance tests shall test interoperability of BSW implementations to

*Rationale:* Application development has to be independent from the different BSW

Strategic, abstract and generic application development

<span id="page-39-2"></span>**[RS\_Main\_00125] Acceptance tests shall provide means to measure the BSW**

*Description:* Acceptance tests shall provide a reference to measure maturity.

*Use Case:* Reuse of standard tests during the qualification process of BSW

implementations. The used application interfaces have to behave the same.

An existing test specification provides verification for requirements that are available with the AUTOSAR software standard. A common set of test cases as

a reference enables the verification in the software implementation.

40 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

Support for different development cycles for applications and BSW

**tations in vehicle networks**

**tations to applications**

**implementation maturity**

*Upstream requirements:* [RS\\_Main\\_00120](#page-10-10)

d

c

d

c

d

c

*Use Case:*

*Rationale:*

*Upstream requirements:* [RS\\_Main\\_00120](#page-10-10)

*Upstream requirements:* [RS\\_Main\\_00120](#page-10-10)

applications.

implementations

implementation.

networks.

*Rationale:* BSW is supplied from various sources and suppliers

<span id="page-40-1"></span>**[RS\_Main\_00128] Acceptance tests shall cover a commonly agreed subset of**

By definition acceptance tests are designed from user perspective, the user

The configurability of AUTOSAR requires focusing on the most used features.

To develop safety related automotive systems all processes applied need to follow the corresponding requirements given in ISO26262.Accordingly the applicable process related requirements of ISO26262 have to be fulfilled by

*Description:* Acceptance tests shall cover a commonly agreed subset of AUTOSAR

<span id="page-40-0"></span>**[RS\_Main\_00490] AUTOSAR processes shall be compliant to ISO26262**

decides to accept the BSW for further usage in projects.

*Use Case:* Specification and implementation effort focussed on the features or test cases

*Rationale:* AUTOSAR shall support the development of systems according to the highest

availability and fail-operational systems for highly automated driving

*Use Case:* Development of safety related automotive systems, e.g. to achieve high

*Description:* The AUTOSAR platforms shall support a time synchronization of ECUs with multiple timebases over automotive communication busses.

*Use Case:* Time synchronized applications, vehicle-wide synchronized logging and sensor

41 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Rationale:* A synchronized time between the ECUs in a vehicle is necessary.

<span id="page-40-2"></span>**[RS\_Main\_00512] AUTOSAR shall support time synchronization**

**AUTOSAR requirements**

d

c

d

c

d

c

*Description:*

*Supporting Material:*

*AppliesTo:* FO

*AppliesTo:* FO

*Rationale:*

*Upstream requirements:* [RS\\_Main\\_00120](#page-10-10)

*Upstream requirements:* [RS\\_Main\\_00030](#page-10-17)

ASIL.

ISO26262

*Upstream requirements:* [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00009](#page-11-5)

fusion

requirements.

with the highest market needs

AUTOSAR processes.

<span id="page-41-0"></span>**[RS\_Main\_00285] AUTOSAR shall support protocols for Intelligent Transporta-**

*Upstream requirements:* [RS\\_PO\\_00003,](#page-11-0) [RS\\_PO\\_00004,](#page-11-1) [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00009,](#page-11-5) [RS\\_-](#page-11-6)

*Description:* AUTOSAR communication shall support geo-networking, transport protocols

and facility protocols for Vehicle-2-X applications as defined by ETSI

Geo-networking (GN) and the basic transport protocol (BTP) are essential

The facilities (FAC) implement the functionality for reception and transmission of standardized V2X messages. V2X facilities also build the interface for vehicle specific applications. For the European market they especially support decoding, encoding and management of cooperative awareness messages.

All protocols are accompanied by standardized mechanisms to secure privacy

Examples e.g. enhance traffic flow by provision of infrastructure messages

and maintain availability of the service in highly congested areas

(traffic lights ahead, ...) to software components, implementation of

[PO\\_00010](#page-11-6)

components of a V2X stack.

standardized sending applications

<span id="page-41-1"></span>**[RS\_Main\_00286] Time Sensitive Communication Support**

*Description:* AUTOSAR shall support time sensitive communication.

*Rationale:* Guaranteed network robustness and low latency for time critical traffic.

42 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

*Upstream requirements:* [RS\\_PO\\_00005,](#page-11-4) [RS\\_PO\\_00009](#page-11-5)

*Use Case:* Sensor fusion, Audio/Video applications

EN 302 636, EN 302 636, ETSI TS 102 636-3

**tion Systems**

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

c

*AppliesTo:* FO

*Status:* DRAFT

*AppliesTo:* FO

d

<span id="page-42-0"></span>**6 References**

AUTOSAR\_FO\_TR\_Glossary

43 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

<span id="page-42-1"></span>[1] Glossary

<span id="page-43-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R24-11**

<span id="page-43-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-43-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-43-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

[\[RS\\_Main\\_00286\]](#page-41-1) Time Sensitive Communication Support

<span id="page-43-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-43-7"></span>**A.2.2 Changed Requirements in R23-11**

[\[RS\\_Main\\_00012\]](#page-10-16) Highly Available Systems Support

between executed SW

[\[RS\\_Main\\_00060\]](#page-10-2) Standardized Application Communication Interface

**Number Heading**

**Number Heading**

[\[RS\\_Main\\_00026\]](#page-29-0)

[\[RS\\_Main\\_00050\]](#page-33-2)

none

none

none

<span id="page-43-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-43-5"></span>**A.2 Traceable item history of this document according to**

**Table A.1: Added Requirements in R23-11**

implement concurrent application internal control flows

5

44 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

AUTOSAR shall support high speed and high bandwidth communication

AUTOSAR shall provide an Execution Framework towards applications to

4

SWCs without recompiling the platform foundation

AUTOSAR release in one vehicle network

[\[RS\\_Main\\_00170\]](#page-28-0) AUTOSAR shall provide secure access to ECU data and services

large inter- and intra-company development groups

de-facto standards for basic software functionality [\[RS\\_Main\\_00430\]](#page-35-1) AUTOSAR shall support established automotive communication standards

AUTOSAR shall provide the possibility to extend the software with new

Acceptance tests shall test interoperability of BSW implementations in

Acceptance tests shall test interoperability of BSW implementations to

Acceptance tests shall cover a commonly agreed subset of AUTOSAR

Acceptance tests shall provide means to measure the BSW implementation

AUTOSAR shall specify profiles for data exchange to support work-share in

AUTOSAR shall support change of communication and application software

AUTOSAR shall support mirroring of CAN, LIN, and FlexRay to CAN,

AUTOSAR shall use established software standards and consolidate

Acceptance tests shall test interoperability of BSW implementations of one

[\[RS\\_Main\\_00100\]](#page-34-1) AUTOSAR shall provide standardized Basic Software

[\[RS\\_Main\\_00121\]](#page-38-0) Acceptance tests shall minimize test effort and test costs

vehicle networks

applications

requirements

[\[RS\\_Main\\_00261\]](#page-28-1) AUTOSAR shall provide means for calibration

[\[RS\\_Main\\_00435\]](#page-35-0) AUTOSAR shall support automotive microcontrollers

[\[RS\\_Main\\_00490\]](#page-40-0) AUTOSAR processes shall be compliant to ISO26262

[\[RS\\_Main\\_00501\]](#page-26-0) AUTOSAR shall support redundancy concepts

at runtime. [\[RS\\_Main\\_00507\]](#page-10-11) Development Collaboration Support [\[RS\\_Main\\_00510\]](#page-10-18) Secure Onboard Communication [\[RS\\_Main\\_00511\]](#page-26-2) AUTOSAR shall support virtualization

[\[RS\\_Main\\_00450\]](#page-36-0) AUTOSAR shall standardize access to general purpose I/O

[\[RS\\_Main\\_00650\]](#page-28-2) AUTOSAR shall support up - and download of data and software

[\[RS\\_Main\\_01005\]](#page-32-2) AUTOSAR shall establish communication paths dynamically

FlexRay, Ethernet, or proprietary networks [\[RS\\_Main\\_01004\]](#page-31-1) AUTOSAR shall support standards for wireless off-board communication

[\[RS\\_Main\\_01008\]](#page-31-2) AUTOSAR shall provide secure communication with off-board entities [\[RS\\_Main\\_01025\]](#page-30-0) AUTOSAR shall support debugging of software on the target and onboard 5

[\[RS\\_Main\\_01007\]](#page-32-1) AUTOSAR communication shall assure quality of service on communication

45 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

maturity

[\[RS\\_Main\\_00180\]](#page-19-0) Intellectual Property Protection

[\[RS\\_Main\\_00270\]](#page-10-0) Backward Compatibility

[\[RS\\_Main\\_00491\]](#page-14-0) Function Monitoring

**Number Heading**

[\[RS\\_Main\\_00106\]](#page-34-0)

[\[RS\\_Main\\_00122\]](#page-38-1)

[\[RS\\_Main\\_00123\]](#page-39-0)

[\[RS\\_Main\\_00124\]](#page-39-1)

[\[RS\\_Main\\_00125\]](#page-39-2)

[\[RS\\_Main\\_00128\]](#page-40-1)

[\[RS\\_Main\\_00301\]](#page-37-0)

[\[RS\\_Main\\_00420\]](#page-26-1)

[\[RS\\_Main\\_00503\]](#page-31-0)

[\[RS\\_Main\\_00651\]](#page-36-1)

4

**Table A.2: Changed Requirements in R23-11**

46 of 46 Document ID 54: AUTOSAR\_FO\_RS\_Main

[\[RS\\_Main\\_01026\]](#page-30-1) AUTOSAR shall support tracing and profiling on the target and onboard

**Number Heading**

none

<span id="page-45-0"></span>**A.2.3 Deleted Requirements in R23-11**