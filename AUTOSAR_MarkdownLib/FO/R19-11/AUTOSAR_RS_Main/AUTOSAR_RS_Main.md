Added requirement from concept

 Added requirement from concept Signal Service Translation Changed Document Status from

Restructuring of RS\_Main by

Platform Level candidates

splitting into functional and nonfunctional requirements, separating

 New requirements from concepts TLS (Draft), Bus Mirroring, ARTI

Improvement of requirements for

Removal of information hiding as

topics like Security and

 Improvement of definition of selected requirements

communication protocol

New requirement for logging

Communication

main requirement Merge of overlapping

requirements

Corrections

1 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**Document Title** Main Requirements

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Change History**

VFB++

(Draft)

Final to published

No content changes

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R19-11

**Document Identification No** 54

2019-11-28 R19-11 AUTOSAR

2019-03-29 1.5.1 AUTOSAR

2018-10-31 1.5.0 AUTOSAR

2018-03-29 1.4.0 AUTOSAR

2017-12-08 1.3.0 AUTOSAR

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

Cleanup outdated glossary

The following features are

 Updated format of requirements according to the Standardization

Update tracing to Project Objectives

Editorial changes

Template

incorporated Acceptance tests multicore support safety requirements

 Differentiation of AP requirements Improvement of readability and focus scope of requirements

abstraction levels

Editorial review

requirements

application

"Foundation"--

systems

points

Added service oriented

2 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2017-10-27 1.2.0 AUTOSAR

2017-03-31 1.1.0 AUTOSAR

2016-11-30 1.0.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

Changed [RS\_Main\_00270]

Legal disclaimer revised

Legal disclaimer revised

extended

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Small layout adaptations made

Changed [Main90] and [Main 370]

3 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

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

4 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

5 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

7 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Scope of the document**

its link to the AUTOSAR objectives.

have to be evaluated after FO 1.5.0..

development partnership.

requirements.

Each partner has committed to the overall project objectives (PO) of AUTOSAR. The objectives are listed in the AUTOSAR Standard Info Pack V3.3 or in subsequent documents. AUTOSAR Standard Info Pack is an official communication paper of

These objectives are not directly usable and have to be refined in order to generate

The goal of this document is to define the main requirements of AUTOSAR including

The term AUTOSAR is used as a synonym of the development partnership and the

As of FO R1.5.0 the requirement specification is following a preliminary structure for the future introduction of the RS\_Platform document. Requirements on RS\_Main level are included in chapters [4.1](#page-10-1) [Functional Requirements](#page-10-1) and [4.2](#page-15-0) [Non-Functional](#page-15-0)  [Requirements.](#page-15-0) Platform Level requirements in chapter [4.3](#page-24-0) [Platform Level Candidates](#page-24-0)

the specific technical requirements. For this purpose, the AUTOSAR Main Requirements are established as a fundamental base to derive these specific

technical product AUTomotive Open System ARchitecture.

8 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

<span id="page-7-0"></span>**2 How to read this document**

**2.1 Conventions used**

modifies the force of these words.

of the specification.

choosing a different course.

behavior described with this label.

indicate requirements.

Force IETF.

<span id="page-7-1"></span>to this unique ID rather than chapter or page numbers!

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

9 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

<span id="page-8-0"></span>**2.2 Acronyms and Abbreviations**

All acronyms and abbreviations used throughout this document are included in the official AUTOSAR glossary [Glossary]. For respective explanation please see there.

10 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

RS\_Main\_00652

The following table references the requirements specified in **[\[RS\\_ProjectObjectives\]](#page-48-1)**

RS\_Main\_01005

RS\_Main\_00060, RS\_Main\_00100, RS\_Main\_00120, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00130, RS\_Main\_00140, RS\_Main\_00150, RS\_Main\_00270, RS\_Main\_00310, RS\_Main\_00400, RS\_Main\_00410, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00450, RS\_Main\_00460, RS\_Main\_00480, RS\_Main\_00507, RS\_Main\_00513, RS\_Main\_00652, RS\_Main\_01001, RS\_Main\_01002, RS\_Main\_01003

RS\_Main\_00060, RS\_Main\_00121, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00130, RS\_Main\_00140, RS\_Main\_00200, RS\_Main\_00230, RS\_Main\_00310, RS\_Main\_00360, RS\_Main\_00400, RS\_Main\_00511, RS\_Main\_00653, RS\_Main\_01001,

RS\_Main\_00001, RS\_Main\_00002, RS\_Main\_00190, RS\_Main\_00280, RS\_Main\_00410, RS\_Main\_00653

RS\_Main\_00001, RS\_Main\_00002, RS\_Main\_00049, RS\_Main\_00050, RS\_Main\_00080, RS\_Main\_00106, RS\_Main\_00120, RS\_Main\_00170, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00280, RS\_Main\_00320, RS\_Main\_00410, RS\_Main\_00430, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00450, RS\_Main\_00460, RS\_Main\_00510, RS\_Main\_00513, RS\_Main\_00650, RS\_Main\_00653, RS\_Main\_01004, RS\_Main\_01008

RS\_Main\_00010, RS\_Main\_00011, RS\_Main\_00012, RS\_Main\_00030, RS\_Main\_00170, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00280, RS\_Main\_00340, RS\_Main\_00350, RS\_Main\_00435, RS\_Main\_00480, RS\_Main\_00490, RS\_Main\_00501, RS\_Main\_00503, RS\_Main\_00510, RS\_Main\_00514, RS\_Main\_00650,

RS\_Main\_00060, RS\_Main\_00080, RS\_Main\_00100, RS\_Main\_00106, RS\_Main\_00120, RS\_Main\_00121, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00125, RS\_Main\_00127, RS\_Main\_00128, RS\_Main\_00160, RS\_Main\_00161, RS\_Main\_00180, RS\_Main\_00250, RS\_Main\_00300, RS\_Main\_00301, RS\_Main\_00310, RS\_Main\_00320, RS\_Main\_00400, RS\_Main\_00420, RS\_Main\_00480, RS\_Main\_00500, RS\_Main\_00651, RS\_Main\_01025, RS\_Main\_01026

RS\_Main\_00011, RS\_Main\_00012, RS\_Main\_00026, RS\_Main\_00030, RS\_Main\_00170, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00280, RS\_Main\_00350, RS\_Main\_00420, RS\_Main\_00430, RS\_Main\_00435, RS\_Main\_00490, RS\_Main\_00491, RS\_Main\_00507,

RS\_Main\_00651, RS\_Main\_01007

**Requirement Description Satisfied by**

<span id="page-9-0"></span>**3 Requirements Tracing**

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

the development of dependable systems.

the collaboration between partners.

the portability of

the scalability to different architectures and hardware variants.

domain agnostic.

an open architecture for automotive software.

11 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Requirements Specification** 

**embedded real-time systems**

**4.1.1 [RS\_Main\_00001] AUTOSAR shall provide a software platform for** 

*Rationale:* Real time systems are divided into hard and soft real time

**4.1.2 [RS\_Main\_00060] AUTOSAR shall provide a standardized software** 

*Description:* As the interface definition for applications is a prerequisite for

reuse of software AUTOSAR shall provide such a

AUTOSAR Application Software of one AUTOSAR Platform shall be identical, independent whether the Application Software is located on the same or on another ECU.

**interface for communication between Applications**

standardized interface.

*Rationale:* From an application point of view the interface to other

*Use Case:* Application Software development independent from the underlying communication system.

answer in a given time in a dedicated average.

AUTOSAR Classic Platform, which targets the domain of

systems. Hard real time systems always have to deliver the correct result in the given time whereas from soft real time systems it is demanded that they compute the correct

*Description:* AUTOSAR shall provide a software platform called

real-time systems.

*Use Case:* Drive and brake by wire systems

<span id="page-10-1"></span>**4.1 Functional Requirements**

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00003, RS\_PO\_00004)

⌈

12 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* Independency from the underlying communication protocol is

**4.1.3 [RS\_Main\_00130] AUTOSAR shall provide an abstraction from** 

*Description:* AUTOSAR shall provide an abstraction from hardware

*Rationale:* Application Software has to be independent from the

*Use Case:* Relocate application from one ECU with hardware A to a

**4.1.1 [RS\_Main\_00653] AUTOSAR shall provide an abstract description of the vehicle VFB communications independent of platform**

*Description:* AUTOSAR shall provide a means to abstractly model the

*Rationale:* To enable pure design of vehicle VFB communications –

AUTOSAR platforms.

Offboard) selection

**communication mechanisms for applications**

*Use Case:* Separation of views on the system

⌋(RS\_PO\_00002, RS\_PO\_00003, RS\_PO\_00004)

protocol.

hardware platforms)

Software.

characteristics. This abstraction shall only be accessible to the software modules directly interacting with the hardware.

underlying hardware in order to be reused (e.g. on other

ECU with hardware B without changing the Application

vehicle VFB, independent of Classic, Adaptive of Non-

whilst allowing deferral of platform (Classic, Adaptive,

Software independent from the implemented communication

a prerequisite to support the reallocation of Application Software across ECUs that belong to the same Platform

Requirement decomposition and traceability

Functional derivation and traceability

**4.1.2 [RS\_Main\_00140] AUTOSAR shall provide network independent** 

*Description:* AUTOSAR shall support the development of Application

*Dependencies:* RS\_Main\_00080, RS\_Main\_00161, RS\_Main\_00507

**hardware**

*Type:* Valid

*Applies to:* CP, FO

⌋(RS\_PO\_00001, RS\_PO\_00002)

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Applies to:* CP, AP, FO

*Supporting Material:* Draft

*Type:* Valid

⌈

⌈

13 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.1.5 [RS\_Main\_00280] AUTOSAR shall support standardized automotive** 

type.

*Applies to:* CP, AP, FO

⌋(RS\_PO\_00001, RS\_PO\_00002)

*Type:* Valid

*Applies to:* CP, AP

*Dependencies:* -- *Supporting Material:* --

**including gateways**

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00002)

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

*Use Case:* Reallocation of Application Software from ECU A with CAN

**4.1.3 [RS\_Main\_00230] AUTOSAR shall support network topologies** 

*Description:* AUTOSAR shall support E/E architecture with different in-

*Rationale:* ECUs communicate via different communication systems. *Use Case:* Support of today's network topologies of E/E-architectures in

**4.1.4 [RS\_Main\_00260] AUTOSAR shall provide diagnostics means during** 

ISO14229) and communication protocols (UDS) to allow

*Description:* AUTOSAR shall support diagnostic standards (OBD and

*Use Case:* Perform diagnosis of Application Software or ECUs during

diagnostic access to the ECUs. *Rationale:* Standardized diagnostic access is required for field service

**runtime, for production and services purposes**

supported.

series production.

and admission.

⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

**communication protocols**

maintenance of the car.

communication to ECU B with FlexRay communication.

vehicle network technologies. Interconnection of these networks via gateways, bridges, or repeaters shall be

14 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Description*: AUTOSAR shall support the communication between

*Rationale:* Automotive networks consist of ECUs running different

*Use Case:* V2X (offboard) communication for vehicle data storage Communication with traffic light

⌋(RS\_PO\_00003,RS\_PO\_00004,RS\_PO\_00005,RS\_PO\_00009)

*Applies to:* AP, CP

*Type:* Valid

*Applies to:* AP, CP

⌋(RS\_PO\_00001, RS\_PO\_00004)

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

software platforms defined by AUTOSAR.

**4.1.6 [RS\_Main\_00460] AUTOSAR shall standardize methods to organize mode management on Application, ECU and System level**

or react on modes of the ECU or vehicle. *Rationale:* The behavior of Application Software highly depends on the

*Description:* AUTOSAR shall provide a method to configure mode

*Use Case:* Degradation of application functionality in certain power

**4.1.7 [RS\_Main\_00491] AUTOSAR shall provide means for logging**

memory usage/addressing.

might be needed.

state machine.

*Description:* AUTOSAR shall provide a unified way to monitor, distribute

*Rationale:* For development purpose additional meta information about

*Use Case:* Provide current values of application-internal variables,

modes.

High quality map data Car-2-X communication

platforms defined by AUTOSAR and platforms defined by other parties (e.g. running other operating systems).

software platforms (including offboard systems) beside the

management mechanisms for Application Software to control

or store application-internal information at runtime. This shall be possible without knowing anything about the ECU internal

the current status or current variable values of an application

provide information of the current state of an application's

overall mode of the ECU. Therefore the method of mode management has to be standardized to achieve the same behavior if Application Software is allocated on another ECU.

15 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

based and service-oriented communication.

*Description:* AUTOSAR shall support the translation between signal-

*Rationale:* Adaptive Platform restricts communication to Service-

**4.1.10 [RS\_Main\_00652] AUTOSAR shall support the translation between** 

**signal-based and service-oriented communication**

*Dependencies:* -- *Supporting Material:* --

**communication**

*Type:* Valid

*Applies to:* AP, CP

⌋(RS\_PO\_00004, RS\_PO\_00005)

*Type:* Valid

*Applies to:* CP, AP

⌋(RS\_PO\_00002, RS\_PO\_00001)

*Type:* Draft

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

**4.1.8 [RS\_Main\_00510] AUTOSAR shall support secure onboard** 

inter ECU communication.

or eavesdropping.

*Rationale:* Dependable systems rely on authentic and trustworthy

*Description:* AUTOSAR shall provide means to check data authenticity,

Confidentiality ensures privacy of data. *Use Case:* Protection of on-board communication against manipulation

**4.1.9 [RS\_Main\_01001] AUTOSAR shall support intra ECU communication**

*Description:* AUTOSAR communication shall support intra ECU

SWC within the same ECU. *Use Case:* Several SWCs send signals to each other to exchange

*Rationale:* A SWC should be able to communicate with each another

communication.

algorithm data.

data integrity, optionally confidentiality and data freshness in

exchange of information between ECUs. Protecting and assuring data authenticity, data integrity and data freshness in inter ECU communication allows for the development of secure and safe systems by using the AUTOSAR platform.

⌋(RS\_PO\_00009)

⌈

⌈

oriented communication, the rest of the vehicle however still uses Signal-based communication means - therefore a translation of these two approaches has to be performed.

Data which is produced on an Adaptive Machine is

*Use Case:* Data which is produced on a Can ECU using signals is consumed at an Aadaptive Machine.

consumed on a FlexRay ECU.

**4.2.1 [RS\_Main\_00010] AUTOSAR shall support the development of safety** 

*Description:* AUTOSAR Platforms shall support commonly used safety

ensured on system level.

systems.

mechanisms. This includes but is not limited to:

Safe inter ECU communication

*Rationale:* Facilitate the development of safety related systems by using

*Use Case:* Driver temporarily/partially passes responsibility for driving

task to vehicle (ADAS/HAD)

installation onto vehicle

 Mechanisms to ensure freedom of interference for Adaptive Applications, Functional Cluster, Software

Components and Basic Software Modules

 Measures to implement fail operational systems Templates to support the configuration and documentation of safety relevant aspects However, it cannot ensure safety for systems. This is to be

AUTOSAR platforms. Platforms designed for the support of safety related systems are needed for safety related ECUs like digital engine control units and electronic power steering

OEM provides safety or security related software for

*Dependencies:* RS\_Main\_01002, RS\_Main\_01003

*Applies to:* CP, AP, FO

⌋(RS\_PO\_00001, RS\_PO\_00009)

<span id="page-15-0"></span>**4.2 Non-Functional Requirements**

**related systems**

*Type:* Valid

*Applies to:* CP, AP

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00005)

⌈

*Supporting Material:* --

16 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

High availability, fail-operational systems

17 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* Automotive software is in many cases safety related.

**4.2.2 [RS\_Main\_00011] AUTOSAR shall support the development of reliable** 

order to support the development of reliable systems.

probability that platform services will operate satisfactorily at

applied need to follow the corresponding requirements given

processes for safety related systems by providing according

in ISO26262. AUTOSAR shall support development

exchange formats (e.g. for requirements tracing) and

Therefore dedicated development processes have to be followed. AUTOSAR shall support the users to apply these

a given point in time. It excludes both preventive and corrective maintenance downtime. Availability is limited to normal runtime behavior (excluding e.g. software update)

*Description:* AUTOSAR shall provide mechanisms for error handling in

**4.2.3 [RS\_Main\_00012] AUTOSAR shall provide a software platform to** 

**support the development of highly available systems**

*Description:* Availability of the Adaptive Platform is defined as the

*Rationale:* Facilitate the development of highly available systems by

*Use Case:* Highly available systems are required for automated driving

**4.2.4 [RS\_Main\_00030] AUTOSAR shall support development processes for** 

*Description:* To develop safety related automotive systems all processes

using AUTOSAR platforms.

applications.

concepts.

standards

*Rationale:* Reliability is one possibility to achieve safety without

*Use Case:* Reduction of repair time of a vehicle in field service.

decreasing availability.

**systems**

*Type:* Valid

*Applies to:* CP, AP

⌋(RS\_PO\_00005, RS\_PO\_00009)

*Type:* Valid

*Applies to:* AP, CP

⌋(RS\_PO\_00005, RS\_PO\_00009)

*Type:* Valid

**safety related systems** 

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

18 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Use Case:* Development of brake assist, highly automated driving

**4.2.5 [RS\_Main\_00080] AUTOSAR shall provide means to describe a** 

*Description:* AUTOSAR shall provide a formal description of Application

*Rationale:* Software reuse is one of the major aims of AUTOSAR.

**4.2.6 [RS\_Main\_00120] AUTOSAR shall provide means to assure** 

*Description:* AUTOSAR shall provide specified test cases and the

AUTOSAR basic software.

Example from real world:

specification details change

ICC3).

*Rationale:* Acceptance tests are strongly needed to provide evidence

*Use Case:* Integration of the infrastructure SW into a specific ECU, bring

ECU infrastructure without difficulties.

**interoperability of AUTOSAR implementations (ICC1 level) on** 

Software for the Adaptive Platform as well as the Classic Platform. This description together with source code and/or object code forms an AUTOSAR Application Software.

essential test methodology to ensure interoperability on application (RTE side) and bus level for BSW on ICC1 level (Black Box Test). These specified test cases and its related methodology shall be developed to test implementations of

that a product complies with the AUTOSAR specification i.e. to ensure a certain behavior of the regarded elements at the

it into the E/E-architecture without backlashes on the system.

Integration of BSW stack (ICC1 level) to applications and the

Support test of any ICC implementations (from ICC1 to

Reuse of the same test specification even when the ICC3

interfaces to application and communication busses.

**component model for Application Software**

*Use Case:* Momentum control in different ECUs.

**application level (RTE) and bus level**

*Applies to:* AP, CP, FO

*Supporting Material:* ISO26262 ⌋(RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* --

*Type:* Valid

*Applies to:* AP, CP, FO

⌋(RS\_PO\_00004, RS\_PO\_00007)

*Type:* Valid

*Applies to:* TC *Dependencies:* --

*Dependencies:* -- *Supporting Material:* --

⌈

19 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Description:* A comprehensive software model shall capture all elements

of a distributed software system. The definition of

functionality shall be independent from the final assignment

**4.2.9 [RS\_Main\_00161] AUTOSAR shall provide a unified way to describe software systems deployed to Adaptive and / or Classic platforms**

*Supporting Material:* -- *Tested Items:* --

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

⌋(RS\_PO\_00007)

⌈

⌈

⌋(RS\_PO\_00001, RS\_PO\_00004, RS\_PO\_00007)

**4.2.7 [RS\_Main\_00127] AUTOSAR shall provide generic test cases**

*Use Case:* Testability should be independent from the partners

**4.2.8 [RS\_Main\_00160] AUTOSAR shall provide means to describe** 

*Description:* Well-defined interfaces are the key for exchangeability,

*Rationale:* Principle: "divide and conquer" which is a key success factor in the development of large systems. *Use Case:* Development of large interconnected software systems with

Application Software.

reusability and the basis for the freedom of interference. Decomposition on interface level is essential for an appropriate clustering and partitioning in the AUTOSAR

a high degree of reuse, such as driving assistance systems.

implementation.

**interfaces of the entire system**

*Description:* As test cases are executed on implementation level they limit a possible generic verification by partners. *Rationale:* AUTOSAR test cases should create an implementation space that is includes a possible solution.

20 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

characterize automotive microcontrollers.

application in a typical 16-bit automotive microcontroller.

to platforms and ECUs.

**4.2.10 [RS\_Main\_00190] AUTOSAR shall support standardized** 

*Description:* Reuse of existing legacy software shall be supported by

*Rationale:* Independent of the target the code has to be compatible to legacy implementation on protocol level.

*Use Case:* Reuse of existing driver software for a new ECU that is developed according to AUTOSAR.

**4.2.11 [RS\_Main\_00200] AUTOSAR specifications shall allow resource** 

implementations with respect to

*Description:* AUTOSAR specifications shall allow efficient

ROM, Flash

 Computing Power Bus bandwith

*Rationale:* Limited resources like flash, RAM, computing power

*Use Case:* Integration of the AUTOSAR platform and a single

RAM

AUTOSAR. Integration of legacy software in an ECU

Communication with non-AUTOSAR software systems.

compliant to AUTOSAR shall be supported.

**interoperability with non-AUTOSAR software**

mixed platforms.

*Applies to:* CP, AP, FO

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* CP, AP, FO

**efficient implementations**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00002)

⌋(RS\_PO\_00003)

⌋(RS\_PO\_00007)

⌈

⌈

*Rationale:* The allocation of software to platforms shall be a subsequent

*Use Case:* Development of large software systems being deployed on

step after the overall definition of funcationality.

21 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.2.14 [RS\_Main\_00320] AUTOSAR shall provide formats to specify system** 

*Description:* In AUTOSAR it shall be possible to describe all requirements

such an environment on an ECU. *Rationale:* The AUTOSAR format will include system, ECU and SW

process.

**4.2.12 [RS\_Main\_00250] AUTOSAR methodology shall provide a** 

*Description:* The definition and description of roles and activities in the

*Rationale:* As AUTOSAR enables work-share on different positions and

*Use Case:* Share activities like AUTOSAR configuration and Application

**4.2.13 [RS\_Main\_00300] AUTOSAR shall provide data exchange formats to support work-share in large inter and intra company development** 

*Description:* AUTOSAR shall support the work-share in large

*Use Case:* Data sharing between OEM and 1st Tier supplier.

*Rationale:* A typical AUTOSAR system is expected to carry a huge number of signals per vehicle.

design methodology should support a work-share model.

activities it shall provide a common understanding of roles

Software partitioning between software integrator and

development projects via well-defined exchange formats.

To develop vehicle descriptions a good organization of workshare is needed. To support such organizations, well defined

of Application Software to their platform environment. This enables the integrator to provide the Application Software in

specification and is necessary for the ECU integration

concepts for information exchange are required.

**predefinition of typical roles and activities**

and activities.

software architect.

⌈

⌈

⌈

*Type:* Valid

*Applies to:* AP, CP, FO

*Dependencies:* -- *Supporting Material:* --

**groups**

*Type:* Valid

*Applies to:* AP, CP, FO

**development**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

⌋(RS\_PO\_00007)

22 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Use Case:* OEM designs an Application Software and a Supplier will

**4.2.15 [RS\_Main\_00340] AUTOSAR shall support the continuous timing** 

*Description:* AUTOSAR shall support observation, assessment and

*Use Case:* Real time control of today's gasoline injection system.

*Rationale:* Application Software has specific timing requirements which

**4.2.16 [RS\_Main\_00350] AUTOSAR specifications shall be analyzable and** 

*Description:* To achieve safety-related properties an adequate software

*Rationale:* In the context of the safety-related developments a

safe is required.

**support according methods to demonstrate the achievement of safety** 

development artifacts specified by AUTOSAR.

development cycle.

methodology of timing requirements throughout the

reliable and comparable information towards timing.

have to follow the common methodology in order to provide

architectural design and implementation matching the safety requirements is required and has to be demonstrated. Such demonstration can be done by safety analyses, therefore. AUTOSAR specifications shall be analyzable accordingly. Corresponding analysis methods shall be applicable to the

confirmation that design and implementation are adequately

*Applies to:* AP, CP, FO

⌋(RS\_PO\_00004, RS\_PO\_00007)

*Type:* Valid

*Applies to:* AP, CP

**related properties**

*Type:* Valid

*Use Case:* --

*Dependencies:* --

*Applies to:* AP, CP, FO

*Supporting Material:* ISO26262 ⌋(RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00005)

**requirement analysis**

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

integrate these AUTOSAR Software Applications on an ECU.

23 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

Development of AUTOSAR specifications.

**4.2.17 [RS\_Main\_00360] AUTOSAR shall support variant management**

*Description:* Variant management is introduced on vehicle level and is

*Rationale:* In today's automotive development and production it is

*Use Case:* Integration of Application Software on different ECUs and/or

**4.2.18 [RS\_Main\_00480] AUTOSAR shall support the test of implementations**

*Use Case:* Tool interoperability tests and/or test of of AUTOSAR Basic

**4.2.19 [RS\_Main\_00500] AUTOSAR shall provide naming conventions**

*Description:* AUTOSAR shall define naming conventions for internal and

*Rationale:* Naming conventions shall be defined in specification

*Use Case:* Work-share models between OEM and supplier.

development, software maturity and software safety

external symbols created and used by the standard.

documents to achieve a standardized and consistent

documentation. This is good documentary practice, helps for better understanding, reduces ambiguities and improves

*Description:* AUTOSAR shall support the testability of compliant implementations and tools. *Rationale:* Testing of implementations is required by software

Software implementations.

standards.

cooperation

⌋(RS\_PO\_00001, RS\_PO\_00005, RS\_PO\_00007)

Software variants.

E/E-architectures.

different vehicle versions and release states.

required to check compatibility of Application Software in

possible to reach many different variants for one vehicle platform. This also affects the AUTOSAR Application

⌈

⌈

⌈

*Type:* Valid

*Applies to:* AP, CP, FO

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP, TC

*Supporting Material:* ISO26262

*Dependencies:* --

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* --

⌋(RS\_PO\_00002)

24 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.2.20 [RS\_Main\_00507] AUTOSAR shall reflect the stages of a software** 

*Description:* AUTOSAR shall reflect the stages of a software development

*Rationale:* During the development of a vehicle, software system at

*Use Case:* OEM provides safety or security related software for installation onto vehicle

Methodology and exchange formats

**4.2.21 [RS\_Main\_00514] AUTOSAR shall support the development of secure** 

defining security mechanisms and properties.

Manage initialization, derivation and distribution of

Store security related events for on-board and off-board

AUTOSAR include authenticity, confidentiality, integrity and

*Description:* AUTOSAR shall specify an automotive security approach

*Use Case:* Protect after sales feature activation and data usage via appropriate security mechanisms.

*Rationale:* The security properties which shall be supported by

non-repudiation.

forensic analysis.

cryptographic material.

process and define templates how information at these stages can be exchanged between the different parties. As blueprint for such development processes AUTOSAR shall consider existing standards like ISO26262 and Automotive

different process steps information is exchanged between the various partners. AUTOSAR shall refine the formats and state criteria for completeness of the exchanged information

OEM provides additional QM software for installation onto

Developer performs agile development of vehicle functions

to capture general requirements on the progress of

**system development in a formal model description**

SPICE.

development.

vehicle

*Applies to:* AP, CP, FO

⌋( RS\_PO\_00001,RS\_PO\_00009)

*Dependencies:* -- *Supporting Material:* --

**systems**

*Type:* Valid

*Applies to:* CP, AP

*Dependencies:* --

⌈

*Supporting Material:* --

*Type:* Valid

⌋(RS\_PO\_00007)

25 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.1 [RS\_Main\_00002] AUTOSAR shall provide a software platform for high** 

AUTOSAR Adaptive Platform, which targets the domain of automotive applications with high demands regarding

ressources (computing power and memory). To develop efficiently such systems a software platform with different characteristics as required for RS\_Main\_00001 is required e.g. different scheduling strategies, dynamic memory

distinguishes between Application Software, a Runtime

programming interface for the Application Software. This enables the reallocation and reuse of Software

*Description:* AUTOSAR shall provide a software platform called

management etc.

computing power and memory.

*Use Case:* Development of applications for automated driving and advanced driving assistance systems

**4.3.2 [RS\_Main\_00400] AUTOSAR shall provide a layered software** 

*Description:* AUTOSAR shall provide a software architecture, which

Environment and Basic Software.

*Use Case:* Relocation of yaw rate control from one ECU to another.

*Rationale:* The Runtime Environment defines a standardized

Components.

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

*Rationale:* Advanced automotive applications require a huge amount of

*Supporting Material:* --

*Type:* Valid

*Applies to:* AP, FO

⌋(RS\_PO\_00003, RS\_PO\_00004)

**architecture** 

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

<span id="page-24-0"></span>**4.3 Platform Level Candidates**

**performance computing platforms**

⌋(RS\_PO\_00005)

⌈

26 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.3 [RS\_Main\_00150] AUTOSAR shall support the deployment and** 

*Description:* AUTOSAR shall develop means to enable reallocation of

*Rationale:* Enable the reallocation of Application Software to different

*Use Case:* OEM provides safety or security related software for installation onto vehicle

another at development-time

software stack

onto vehicle

functions

*Dependencies:* RS\_Main\_00140, RS\_Main\_00141

AUTOSAR Application Software at the following points in

Design-time: During development of the ECUs

Life-time: Time after start of production

Run-time: Time between start-up and shut-down of the

OEM provides additional QM software for installation

Developer performs agile development of vehicle

Reallocation of yaw rate control from one ECU to

Update of (single) Adaptive Application or update of

Optimization of overall system architecture.

specific configurations over the air

**reallocation of AUTOSAR Application Software**

time:

ECUs.

⌈

*Type:* Valid

*Applies to:* AP

*Supporting Material:* --

⌋(RS\_PO\_00001)

27 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Description:* AUTOSAR shall support virtualization in a way that it can be

hosted and executed as a guest operating system in a

**4.3.4 [RS\_Main\_00410] AUTOSAR shall provide specifications for routines commonly used by Application Software to support sharing and** 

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

⌋(RS\_PO\_00001, RS\_PO\_00003, RS\_PO\_00004)

*Rationale:* Share routines between different Applications.

different microcontroller.

**optimization**

*Type:* Valid

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* AP, CP *Dependencies:* ISO26262

*Type:* Valid

⌋(RS\_PO\_00005)

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

28 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

hypervisor solutions.

control functionality

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP

⌋(RS\_PO\_00007,RS\_PO\_00009)

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00002)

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

29 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.8 [RS\_Main\_00440] AUTOSAR shall standardize access to non-volatile** 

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

⌋(RS\_PO\_00001, RS\_PO\_00004)

*Type:* Valid

*Use Case:* Security *Applies to:* AP, CP

⌋(RS\_PO\_00001, RS\_PO\_00004)

*Dependencies:* -- *Supporting Material:* --

**specific HW and SW**

those.

malicious entities.

*Dependencies:* -- *Supporting Material:* --

⌈

30 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.10 [RS\_Main\_00170] AUTOSAR shall provide secure access to ECU data** 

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

⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

**and services**

*Type:* Valid

*Applies to:* AP, CP

**and software**

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_PO\_00004, RS\_PO\_00005)

*Supporting Material:* --

⌈

⌈

31 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* Use of calibration data for production and field service. *Use Case:* Measurement and logging of customer data in product use

*Applies to:* AP, CP

⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* -- *Supporting Material:* --

32 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* Transfer data to applications on other ECUs or on the same

**4.3.13 [RS\_Main\_00026] AUTOSAR shall support high speed and high** 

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

⌋(RS\_PO\_00001)

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00009)

33 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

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

⌋(RS\_PO\_00007)

⌈

⌋(RS\_PO\_00001)

34 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Supporting Material:* --

⌋(RS\_PO\_00007)

35 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

AUTOSAR communication needs to support off-board

*Description:* AUTOSAR communication shall support standards for wireless off-board communication. *Rationale:* To be compatible with off-board service providers, the

**4.3.20 [RS\_Main\_01004] AUTOSAR shall support standards for wireless off-**

**4.3.18 [RS\_Main\_00513] AUTOSAR shall support language bindings for** 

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

⌋(RS\_PO\_00005)

⌈

⌋(RS\_PO\_00001, RS\_PO\_00004)

36 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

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

⌋(RS\_PO\_00002)

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00004)

⌋(RS\_PO\_00004)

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

37 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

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

⌋(RS\_PO\_00004)

⌋(RS\_PO\_00005)

⌈

⌈

Other applications may need guaranteed reception of certain

logic. To support this, the execution management should be able to facilitate lifecycle operations for numerous SWCs.

38 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.26 [RS\_Main\_00106] AUTOSAR shall provide the possibility to extend the software with new SWCs without recompiling the platform foundation**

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

39 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.27 [RS\_Main\_00100] AUTOSAR shall provide standardized Basic** 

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

⌋(RS\_PO\_00004,RS\_PO\_00009)

**microcontrollers**

⌋(RS\_PO\_00001, RS\_PO\_00007)

**communication standards**

restricted to:

AUTOSAR.

assistance systems

**4.3.29 [RS\_Main\_00435] AUTOSAR shall support automotive** 

CAN, LIN, FlexRay, Ethernet

⌈

⌈

40 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00005, RS\_PO\_00009)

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

41 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.31 [RS\_Main\_00651] AUTOSAR shall support mirroring of CAN, LIN, and FlexRay to CAN, FlexRay, Ethernet, or proprietary networks**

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

42 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* Smooth exchange of data between different stakeholders by

all stakeholders. Early identification of possible data exchange problems.

**4.3.32 [RS\_Main\_00180] AUTOSAR shall provide mechanisms to protect** 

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

⌋(RS\_PO\_00007)

43 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.34 [RS\_Main\_00310] AUTOSAR shall support hierarchical Application** 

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

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

standard.

a former release.

**towards new releases**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00001)

⌈

44 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.36 [RS\_Main\_00121] Acceptance tests shall minimize test effort and test** 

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

45 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.37 [RS\_Main\_00122] Acceptance tests shall test interoperability of BSW implementations of one AUTOSAR release in one vehicle network**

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

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

**implementations in vehicle networks**

and gateways

RS\_Main\_00270

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* --

46 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.39 [RS\_Main\_00124] Acceptance tests shall test interoperability of BSW** 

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

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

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

47 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.41 [RS\_Main\_00128] Acceptance tests shall cover a commonly agreed** 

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

48 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.3.42 [RS\_Main\_00490] AUTOSAR processes shall be compliant to** 

*Rationale:* AUTOSAR shall support the development of systems according to the highest ASIL.

highly automated driving

*Use Case:* Development of safety related automotive systems, e.g. to

processes.

*Description:* To develop safety related automotive systems all processes

applied need to follow the corresponding requirements given in ISO26262.Accordingly the applicable process related requirements of ISO26262 have to be fulfilled by AUTOSAR

achieve high availability and fail-operational systems for

**ISO26262**

*Type:* Valid

*Applies to:* AP, CP

*Supporting Material:* ISO26262 ⌋(RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* --

49 of 49 Document ID 54: AUTOSAR\_RS\_Main - AUTOSAR confidential -

<span id="page-48-0"></span>**5 References**

**[Glossary]** Glossary,

AUTOSAR\_TR\_Glossary.pdf

**[TPS\_STDT]** Standardization Template,

AUTOSAR\_RS\_ProjectObjectives.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-48-1"></span>**[RS\_ProjectObjectives]** Project Objectives

**[ISO 26262]** Road vehicles — Functional safety — Part 1 to 9