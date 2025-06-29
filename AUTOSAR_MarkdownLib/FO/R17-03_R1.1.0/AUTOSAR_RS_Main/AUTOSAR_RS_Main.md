AUTOSAR FO Release 1.1.0

Introduced RS Methodlogy

 Introduced RS Communication Management requirements Editorial review for AP and CP

communication requirements

--Migration of document to standard

Support of intelligent transportation

Support of profile data exchange

Support of crypto interfaces

 New requirement for Secure Onboard Communication New requirement for naming schemes and conventions

Update of tracing information

Cleanup outdated glossary

 Updated format of requirements according to the Standardization

Update tracing to Project Objectives

Editorial changes

Template

requirements

application

"Foundation"--

systems

points

Added service oriented

1 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**Document Title** Main Requirements

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Document Identification No** 054

**Document Status** Final

**Part of Standard Release** 1.1.0

2017-03-31 1.1.0 AUTOSAR

2016-11-30 1.0.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

AUTOSAR FO Release 1.1.0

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

incorporated Acceptance tests multicore support safety requirements

2 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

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

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

AUTOSAR FO Release 1.1.0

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

3 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

AUTOSAR FO Release 1.1.0

4 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

AUTOSAR FO Release 1.1.0

6 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Scope of the document**

its link to the AUTOSAR objectives.

development partnership.

requirements.

Each partner has committed to the overall project objectives (PO) of AUTOSAR. The objectives are listed in the AUTOSAR Standard Info Pack V3.3 or in subsequent documents. AUTOSAR Standard Info Pack is an official communication paper of

These objectives are not directly usable and have to be refined in order to generate

The goal of this document is to define the main requirements of AUTOSAR including

The term AUTOSAR is used as a synonym of the development partnership and the

the specific technical requirements. For this purpose, the AUTOSAR Main Requirements are established as a fundamental base to derive these specific

technical product AUTomotive Open System ARchitecture.

AUTOSAR FO Release 1.1.0

7 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

All acronyms and abbreviations used throughout this document are included in the official AUTOSAR glossary [Glossary]. For respective explanation please see there.

<span id="page-6-0"></span>**2 How to read this document**

**2.1 Conventions used**

<span id="page-6-1"></span>to this unique ID rather than chapter or page numbers!

Internet Engineering Task Force IETF)

modifies the force of these words.

choosing a different course.

feature the option provides.)

<span id="page-6-2"></span>**2.2 Acronyms and Abbreviations**

behavior described with this label.

Each requirement has its unique identifier starting with the prefix "RS\_Main\_" (for "Main Requirement"). For any review annotations, remarks or questions, please refer

 The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078]. In requirements, the following specific semantics are used (taken from Request for Comment RFC 2119 from the

 The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement level of the document in which they are used

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist Valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist Valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

AUTOSAR FO Release 1.1.0

RS\_Main\_00060, RS\_Main\_00100, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00130, RS\_Main\_00140, RS\_Main\_00150, RS\_Main\_00220, RS\_Main\_00270, RS\_Main\_00310, RS\_Main\_00400, RS\_Main\_00410, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00450, RS\_Main\_00460, RS\_Main\_00480, RS\_Main\_00507, RS\_Main\_00513, RS\_Main\_01001,

RS\_Main\_00060, RS\_Main\_00121, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00130, RS\_Main\_00140, RS\_Main\_00230, RS\_Main\_00310, RS\_Main\_00360, RS\_Main\_00400, RS\_Main\_00511,

RS\_Main\_00001, RS\_Main\_00002, RS\_Main\_00190, RS\_Main\_00280, RS\_Main\_00285, RS\_Main\_00410

RS\_Main\_00001, RS\_Main\_00002, RS\_Main\_00049, RS\_Main\_00050, RS\_Main\_00080, RS\_Main\_00106, RS\_Main\_00170, RS\_Main\_00220, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00285, RS\_Main\_00320, RS\_Main\_00410, RS\_Main\_00430, RS\_Main\_00440, RS\_Main\_00445, RS\_Main\_00450, RS\_Main\_00460, RS\_Main\_00505, RS\_Main\_00510, RS\_Main\_00513,

RS\_Main\_00010, RS\_Main\_00011, RS\_Main\_00012, RS\_Main\_00030, RS\_Main\_00170, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00285, RS\_Main\_00340, RS\_Main\_00350, RS\_Main\_00435, RS\_Main\_00480, RS\_Main\_00490, RS\_Main\_00501, RS\_Main\_00503, RS\_Main\_00510, RS\_Main\_00514, RS\_Main\_01007

RS\_Main\_00026, RS\_Main\_00049, RS\_Main\_00050, RS\_Main\_00200, RS\_Main\_00285, RS\_Main\_01005

RS\_Main\_00060, RS\_Main\_00080, RS\_Main\_00100, RS\_Main\_00106, RS\_Main\_00121, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00125, RS\_Main\_00126, RS\_Main\_00127, RS\_Main\_00128, RS\_Main\_00129, RS\_Main\_00160, RS\_Main\_00161, RS\_Main\_00180, RS\_Main\_00250, RS\_Main\_00251, RS\_Main\_00300, RS\_Main\_00301, RS\_Main\_00310, RS\_Main\_00320, RS\_Main\_00330, RS\_Main\_00400, RS\_Main\_00420, RS\_Main\_00480, RS\_Main\_00500

RS\_Main\_00001, RS\_Main\_00002, RS\_Main\_00120, RS\_Main\_00122, RS\_Main\_00123, RS\_Main\_00124, RS\_Main\_00125, RS\_Main\_00435, RS\_Main\_00510

RS\_Main\_00011, RS\_Main\_00012, RS\_Main\_00030, RS\_Main\_00170, RS\_Main\_00260, RS\_Main\_00261, RS\_Main\_00285, RS\_Main\_00290, RS\_Main\_00350,

RS\_Main\_01002, RS\_Main\_01003

RS\_Main\_01001, RS\_Main\_01005

RS\_Main\_01004, RS\_Main\_01008

8 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

The following table references the requirements specified in **[\[RS\\_ProjectObjectives\]](#page-49-1)**

**Requirement Description Satisfied by**

<span id="page-7-0"></span>**3 Requirements Tracing**

and links to the fulfilments of these.

RS\_PO\_00001 AUTOSAR shall support

software.

RS\_PO\_00002 AUTOSAR shall support

RS\_PO\_00003 AUTOSAR shall support

RS\_PO\_00004 AUTOSAR shall define

RS\_PO\_00005 AUTOSAR shall support

RS\_PO\_00006 AUTOSAR shall support

RS\_PO\_00007 AUTOSAR shall support

partners.

RS\_PO\_00009 AUTOSAR shall support

RS\_PO\_00008 AUTOSAR shall

the collaboration between various

standardize basic software functionality of automotive ECUs.

applicable international automotive standards

the development of dependable systems.

sustainable utilization of natural resources.

the scalability to different vehicle and platform variants.

a broad variety of functional domains.

an open architecture for automotive software.

the transferability of

AUTOSAR FO Release 1.1.0

RS\_Main\_00420, RS\_Main\_00430, RS\_Main\_00435, RS\_Main\_00490, RS\_Main\_00505, RS\_Main\_00507

9 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

and state-of-the-art technologies.

AUTOSAR FO Release 1.1.0

10 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Requirements Specification** 

**deeply embedded systems**

*Use Case:* Drive and brake by wire systems

**performance computing platforms**

⌋(RS\_PO\_00003, RS\_PO\_00004, RS\_PO\_00008)

**4.1.1 [RS\_Main\_00001] AUTOSAR shall provide a software platform for** 

AUTOSAR Classic Platform, which targets the domain of

AUTOSAR Adaptive Platform, which targets the domain of automotive applications with high demands regarding

ressources (computing power and memory). To develop efficiently such systems a software platform with different characteristics as required for RS\_Main\_00001 is required e.g. different scheduling strategies, dynamic memeory

physical world and have high demands regarding

*Description:* AUTOSAR shall provide a software platform called

deeply embedded systems.

*Description:* AUTOSAR shall provide a software platform called

management etc.

⌋(RS\_PO\_00003, RS\_PO\_00004, RS\_PO\_00008)

computing power and memory.

*Use Case:* Development of applications for automated driving and advanced driving assistance systems

*Rationale:* Advanced automotive applications require a huge amount of

*Rationale:* Many automotive applications are deeply embedded in the

predictability, safety and responisvness.

**4.1.2 [RS\_Main\_00002] AUTOSAR shall provide a software platform for high** 

<span id="page-9-1"></span>**4.1 Architecture**

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, FO

*Dependencies:* -- *Supporting Material:* --

⌈

AUTOSAR FO Release 1.1.0

11 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.1.3 [RS\_Main\_00400] AUTOSAR shall provide a layered software** 

*Description:* AUTOSAR shall provide a software architecture, which

Enironment and Basic Software.

*Use Case:* Relocation of yaw rate control from one ECU to another.

**4.1.4 [RS\_Main\_00150] AUTOSAR shall support the deployment and** 

*Description:* AUTOSAR shall develop means to enable reallocation of

*Rationale:* Enable the reallocation of Application Software to different

*Use Case:* OEM provides safety or security related software for installation onto vehicle

another at development-time

software stack

onto vehicle

functions

*Dependencies:* RS\_Main\_00140, RS\_Main\_00141

**reallocation of AUTOSAR Application Software**

*Rationale:* The Runtime Environment defines a standardized

Components.

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

time:

ECUs.

distinguishes between Application Software, a Runtime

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

programming interface for the Application Software. This enables the reallocation and reuse of Software

**architecture** 

*Type:* Valid

*Applies to:* CP, *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP, FO

*Supporting Material:* --

⌋(RS\_PO\_00001)

⌈

AUTOSAR FO Release 1.1.0

12 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.1.5 [RS\_Main\_00060] AUTOSAR shall provide a standardized software** 

*Description:* As the interface definition for applications is a prerequisite for

*Rationale:* From an applications point of view the interface to other

reuse of software AUTOSAR shall provide such a

shall be identical, independent whether the Software

on the same ECU on another microcontroller

Software independently from the underlying communication

Components across ECUs that belong to the same Platform

a prerequisite to support the reallocation of Software

 on the same ECU on the same core on the same ECU on another core

AUTOSAR Application Software of one AUTOSAR Platform

**interface for communication between Applications**

standardized interface.

Components are located

on another ECU

*Use Case:* Application Software development independent from the underlying communication system.

**4.1.6 [RS\_Main\_00140] AUTOSAR shall provide network independent** 

*Description:* AUTOSAR shall support the development of Application

systems specific to each Platform. *Rationale:* Independency from the underlying communication system is

*Use Case:* Relocation of SW component from ECU A with CAN-Bus to

**communication mechanisms for applications**

ECU B with FlexRay.

⌈

⌈

*Type:* Valid

*Applies to:* AP, CP, FO

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

type.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* CP, AP, FO

⌋(RS\_PO\_00001, RS\_PO\_00002)

*Dependencies:* -- *Supporting Material:* --

AUTOSAR FO Release 1.1.0

13 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.1.7 [RS\_Main\_00410] AUTOSAR shall provide specifications for routines commonly used by Application Software to support sharing and** 

Software by providing standardized libraries with commonly

Use of optimized routines by Applications integrated in

Integration of legacy software in an ECU complaint to

Communication with non-AUTOSAR software systems.

*Description:* AUTOSAR shall support the development of Application

*Use Case:* Relocation of SW component from ECU A to ECU B with a

**4.1.8 [RS\_Main\_00190] AUTOSAR shall support interoperability with non-**

*Description:* Reuse of existing legacy software shall be supported by

AUTOSAR shall be supported. *Rationale:* A smooth migration to AUTOSAR requires that existing

*Use Case:* Reuse of existing driver software for a new ECU that is developed according to AUTOSAR.

software can be reused.

used functions.

different ECUs.

⌋(RS\_PO\_00001, RS\_PO\_00003, RS\_PO\_00004)

**AUTOSAR software on the same ECU**

AUTOSAR.

*Rationale:* Share routines between different Applications.

different microcontroller.

**optimization**

*Type:* Valid

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP, FO

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00003)

*Dependencies:* -- *Supporting Material:* --

⌈

AUTOSAR FO Release 1.1.0

14 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* ECUs communicate via different communication systems.

**4.1.9 [RS\_Main\_00330] AUTOSAR shall support the principle of information** 

*Description:* AUTOSAR shall provide protection mechanisms for internal

*Rationale:* Well-defined interfaces and data flow between AUTOSAR

**4.1.10 [RS\_Main\_00011] AUTOSAR shall support the development of reliable** 

which are properly functioning over time.

in order to support the development of reliable systems,

vehicle network technologies. Interconnection of these networks via gateways, bridges, or repeaters shall be

information of Applications.

*Use Case:* Reduce impact of modifications within a Software

Application Software.

*Description:* AUTOSAR shall provide mechanisms for

 error prevention error detection error handling

*Rationale:* Reliability is one possibility to achieve safety without

*Use Case:* Reduction of repair time of a vehicle in field service.

**4.1.11 [RS\_Main\_00230] AUTOSAR shall support network topologies** 

*Description:* AUTOSAR shall support net topologies with different in-

supported.

decreasing availability.

Component.

**hiding**

*Type:* Valid

*Applies to:* CP, AP, FO

*Dependencies:* -- *Supporting Material:* --

**systems**

*Type:* Valid

*Applies to:* CP, AP

⌋(RS\_PO\_00005, RS\_PO\_00009)

*Type:* Valid

**including gateways**

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

⌈

⌈

AUTOSAR FO Release 1.1.0

15 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* Facilitate the development of highly available systems by

**4.1.12 [RS\_Main\_00501] AUTOSAR shall support redundancy concepts**

*Use Case:* Support of today's network topologies of E/E-architectures in

series production.

*Description:* In engineering, redundancy is the duplication of critical

*Rationale:* Applications like highly automated driving requires the

task to vehicle (ADAS/HAD) Highly Automated Driving

*Supporting Material:* [http://en.wikipedia.org/wiki/Redundancy\\_\(engineering\)](http://en.wikipedia.org/wiki/Redundancy_(engineering))

*Use Case:* Driver temporarily/partially passes responsibility for driving

High availability, fail-operational systems

[http://en.wikipedia.org/wiki/Active\\_redundancy](http://en.wikipedia.org/wiki/Active_redundancy)

**4.1.13 [RS\_Main\_00012] AUTOSAR shall provide a software platform to support the development of highly available systems.** 

*Description:* AUTOSAR shall support the development of highly available

measures to support availability.

systems at the level of a full vehicle: A mixed system

Availability of the Adaptive platform is defined as the

a given point in time when used in a realistic operating environment. It excludes both preventive and corrective maintenance downtime. So, the service is operational and servicing the applications. Downtime of the platform service e.g. during a software update or restart of the application providing the service shall not count as being available.

consisting of Classic and Adaptive Platforms shall establish

probability that platform services will operate satisfactorily at

 Fault detection Fault isolation Reconfiguration

redundancy:

components or functions of a system with the intention of increasing reliability of the system. AUTOSAR shall support

probability of a system failure to be extraordinarily small.

the following functions needed to implement active

⌋(RS\_PO\_00002)

*Type:* Valid

*Applies to:* CP, AP

*Dependencies:* -- *Supporting Material:* --

*Applies to:* AP, CP

*Type:* Valid

*Dependencies:* --

⌋(RS\_PO\_00005)

⌈

AUTOSAR FO Release 1.1.0

16 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Use Case:* Driver temporarily/partially passes responsibility for driving

task to vehicle (ADAS/HAD)

*Rationale:* Facilitate the development of safety related systems by using

using AUTOSAR platforms.

**4.1.14 [RS\_Main\_00511] AUTOSAR shall support virtualization**

virtualized environment.

hypervisor solutions.

control functionality

*Rationale:* It shall be possible to run AUTOSAR on top of existing

*Applies to:* AP, CP

⌋(RS\_PO\_00005, RS\_PO\_00009)

*Type:* Valid

*Applies to:* CP, AP

**related systems.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00002)

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

*Use Case:* Highly available systems are required for automated driving

*Description:* AUTOSAR shall support virtualization in a way that it can be

*Use Case:* Development of ECUs which contain infotainment as well as

**4.1.15 [RS\_Main\_00010] AUTOSAR shall support the development of safety** 

*Description:* AUTOSAR Platforms shall support commonly used safety

ensured on system level.

systems.

mechanisms. This includes but is not limited to:

Safe inter ECU communication

Mechanisms to ensure freedom of interference for

Components and Basic Software Modules

 Measures to implement fail operational systems Templates to support the configuration and documentation of safety relevant aspects However, it cannot ensure safety for systems. This is to be

AUTOSAR platforms. Platforms designed for the support of safety related systems are needed for safety related ECUs like digital engine control units and electronic power steering

Adaptive Applications, Functional Cluster, Software

applications, and also support customer expectations.

hosted and executed as a guest operating system in a

AUTOSAR FO Release 1.1.0

OEM provides safety or security related software for

be consolidated to a single standard. Whenever possible AUTOSAR shall make use of existing standards provided

standard core solutions, with partly different functionality. To achieve a common standard, which is accepted and used by

all of the participating partners these solution shall be consolidated by AUTOSAR. If an agreed common solution supported by OEMs and Tier 1 already exists, this solution shall be adopted by AUTOSAR in order to ease reuse of

High availability, fail-operational systems

**4.1.16 [RS\_Main\_00420] AUTOSAR shall use established software standards and consolidate de-facto standards for basic software functionality**

*Description:* The different solutions for basic software functionalities shall

that they meet the given requirements. *Rationale:* Historically, OEMs and the big Tier1 have created proprietary

existing software.

POSIX

*Use Case:* OSEK Operating System in AUTOSAR ECUs. Partial Networking. Network Management.

installation onto vehicle

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP

⌋(RS\_PO\_00007,RS\_PO\_00009)

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00005)

⌈

17 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

AUTOSAR FO Release 1.1.0

18 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.1.17 [RS\_Main\_00440] AUTOSAR shall standardize access to non-volatile** 

*Description:* An important functionality of Basic Software is the access to

*Rationale:* Application Softare needs to store data, which is available

**4.1.18 [RS\_Main\_00445] AUTOSAR shall standardize access to crypto-**

*Description:* The AUTOSAR platforms shall support access to crypto and

*Rationale:* Software Components need to encrypt, authenticate and

security related Hardware and define Software to access

store data in a secure memory for protection against

non-volatile memory. The AUTOSAR platforms shall provide support access (read / write / management) to non-volatile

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

memory.

*Use Case:* Storage of error codes

after a restart.

⌈

AUTOSAR FO Release 1.1.0

19 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

protect this information against misuse.

*Rationale:* The more information that is stored in the car (e.g. personal

**4.1.19 [RS\_Main\_00460] AUTOSAR shall standardize methods to organize mode management on Application, ECU and System level**

or react on modes of the ECU / vehicle *Rationale:* The behavior of Application Software highly depends on the

*Use Case:* Degradation of application functionality in certain power

**4.1.20 [RS\_Main\_00514] AUTOSAR shall support the development of secure** 

approach defining security measures and properties for

Detailed technologies required will have to be determined by

An ECU typically is equipped with software and applications from different sources. The software needs to cooperate and communicate. However more than one owner of protected IP is involved. AUTOSAR shall therefore provide a platform such that IP is still only accessible by the corresponding owner; e.g. no key which is shared by more than one IP owner allows access to IP and each individual IP is secured by individual keys, e.g. for reflashing, download of ECU data,

data, credit card information) the more important it is to

*Description:* AUTOSAR shall specify a layered automotive security

specific layers. Layers can be: Individual ECU, In-vehicle network, E/E-Architecture, Connected vehicle.

design of secure architecture

calibration)

management mechanisms for Application Software to control

overall mode of the ECU and/or the System. Therefore the overall mode management has to be standardized to achieve the same behavior if Application Software is transferred from one ECU to another ECU or from one System to another

*Description:* The AUTOSAR Basic Software shall provide mode

System.

modes.

⌈

⌈

*Type:* Valid

*Applies to:* AP, CP

⌋(RS\_PO\_00001, RS\_PO\_00004)

*Dependencies:* -- *Supporting Material:* --

**systems**

*Type:* Valid

AUTOSAR FO Release 1.1.0

20 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Use Case:* Protection of on-board communication against manipulation.

*Use Case:* Driver temporarily/partially passes responsibility for driving

**4.1.21 [RS\_Main\_00170] AUTOSAR shall provide secure access to ECU**

*Description:* AUTOSAR shall provide secured access to ECU, (e.g. by

*Rationale:* The update and upgrade feasibility provided by AUTOSAR

*Use Case:* Download of dedicated Software Components in ECU.

*Dependencies:* To fulfill this requirement it is also necessary that the

**4.1.22 [RS\_Main\_00510] AUTOSAR shall support secure onboard** 

communication.

*Description:* AUTOSAR shall provide means to check data authenticity,

*Rationale:* Dependable systems rely on authentic and trustworthy

data integrity and data freshness in inter ECU

exchange of information between ECUs. Protecting and assuring data authenticity, data integrity and data freshness in inter ECU communication allows for the development of secure and safe systems by using the AUTOSAR platform.

methods shall be defined.

user authentication), including standardized up- and download of data and software. For this mechanisms and

includes technical challenges (e.g. standardized up- /download protocol, partly update of the software) and

environment that is not standardized by AUTOSAR (e.g. bootloader) needs to match the same security requirements.

mechanisms (e.g. how to authorize the user).

OEM provides safety or security related software for

Authorized party accesses configuration vehicle parameters

Developer performs agile development of vehicle functions Customer acquires license to use feature or data in his

task to vehicle (ADAS/HAD)

installation onto vehicle

Vehicle data provision

and data

vehicle

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* AP, CP

**communication**

*Type:* Valid

⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

*Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00005)

⌈

AUTOSAR FO Release 1.1.0

21 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Applies to:* AP, CP

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00008)

**4.1.23 [RS\_Main\_00260] AUTOSAR shall provide diagnostics means during** 

ISO14229 or OBD. Specifications of error handling must be

data calibration. The calibration data shall be accessable by

**runtime, for production and services purposes**

developed.

admission.

Applications.

field service.

the field.

⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

⌋(RS\_PO\_00004, RS\_PO\_00005, RS\_PO\_00009)

*Use Case:* Diagnosis of a SW component or a ECU.

*Description:* AUTOSAR shall support diagnostics standards like

*Rationale:* Standardized diagnostics is necessary for field service and

**4.1.24 [RS\_Main\_00261] AUTOSAR shall provide means for calibration**

*Description:* AUTOSAR shall provide a unified way for off- and onboard

*Rationale:* Standardized means for calibration are for production and

*Use Case:* Calibration of Application Software during production or in

*Dependencies:* -- *Supporting Material:* --

⌈

AUTOSAR FO Release 1.1.0

22 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.1.25 [RS\_Main\_00280] AUTOSAR shall provide standardized** 

**ECUs with different software platforms**

operating systems).

different ECUs

⌈

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

**Transportation Systems**

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00003)

⌈

**communication interfaces for the onboard data exchange between** 

one MCU with different cores (virtualization)

defined by AUTOSAR or other parties (e.g. running other

These interacting software platforms may be deployed on:

software platforms beside the software platforms defined by

automotive networks are Genivi, WinCE, VxWorks, Linux, Android, or QNX. For a seamless integration, it is essential to

AUTOSAR. Examples, which can also be found in

provide standardized communication mechanisms.

Car-2-X communication, vehicle data storage

Description: AUTOSAR shall support the interaction between platforms

one ECU with different MCUs

*Rationale:* Automotive networks consist of ECUs running different

*Use Case:* Driver temporarily/partially passes responsibility for driving

task to vehicle (ADAS/HAD)

Heterogeneuos Architecture Highly Automated Driving

Communication with traffic light

**4.1.26 [RS\_Main\_00285] AUTOSAR shall support protocols for Intelligent** 

*Description:* AUTOSAR communication shall support geo-networking,

*Rationale:* Geo-networking (GN) and the basic transport protocol (BTP) are essential components of a V2X stack.

applications as defined by ETSI

transport protocols and facility protocols for Vehicle-2-X

The facilities (FAC) implement the functionality for reception and transmission of standardized V2X messages. V2X facilities also build the interface for vehicle specific applications. For the European market they especially

Software as a product Smartphone integration

App interaction

AUTOSAR FO Release 1.1.0

support decoding, encoding and management of cooperative

All protocols are accompanied by standardized mechanisms to secure privacy and maintain availability of the service in

infrastructure messages (traffic lights ahead, …) to software

components, implementation of standardized sending

bandwidth communication between executed SW.

between components within automotive networks.

grown at a rapid pace in the past and continue to grow at an

awareness messages.

highly congested areas *Use Case:* Examples e.g. enhance traffic flow by provision of

*Supporting Material:* EN 302 636, EN 302 636, ETSI TS 102 636-3

**bandwidth communication between executed SW**

*Description:* The middleware shall support high speed and high

unbroken rate.

⌋(RS\_PO\_00003,RS\_PO\_00004,RS\_PO\_00005,RS\_PO\_00006,RS\_PO\_00009)

**4.1.27 [RS\_Main\_00026] AUTOSAR shall support high speed and high** 

*Rationale:* Requirements for communication speed and bandwidth have

*Use Case:* High-bandwidth data like image or sensor data is exchanged

**4.1.28 [RS\_Main\_01001] AUTOSAR shall support intra ECU communication**

*Rationale:* An SWC should be able to communicate with each another

*Description:* AUTOSAR communication shall support intra ECU

SWC within the same ECU. *Use Case:* Several SWCs send signals to each other to exchange

communication.

algorithm data.

applications

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP

*Type:* Valid

*Applies to:* CP, AP

⌋(RS\_PO\_00002, RS\_PO\_00001)

*Dependencies:* -- *Supporting Material:* --

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00006)

*Dependencies:* --

⌈

⌈

23 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

AUTOSAR FO Release 1.1.0

24 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.1.29 [RS\_Main\_01002] AUTOSAR shall support service-oriented** 

*Description:* AUTOSAR shall support service-oriented communication

*Rationale:* Reuseability of services and dynamic configuration of

*Use Case:* A parking assistant application wants to use camera and

communication paths.

**4.1.30 [RS\_Main\_01003] AUTOSAR shall support data-oriented** 

*Description:* AUTOSAR shall support data-oriented communication

*Use Case:* Send current vehicle speed over CAN bus to various

*Rationale:* Transfer data to applications on other ECUs or on the same

applications.

radar services.

respective data.

applications.

*Dependencies:* RS\_Main\_00150, RS\_Main\_00140

ECU.

*Dependencies:* RS\_Main\_00150, RS\_Main\_00140

between applications independently of the location of the

between applications. This means that applications are able to send data to all applications configured to receive the

**communication**

*Type:* Valid

*Applies to:* AP

*Supporting Material:* --

**communication**

*Type:* Valid

*Applies to:* CP, AP

*Supporting Material:* --

⌋(RS\_PO\_00001)

⌋(RS\_PO\_00001)

⌈

AUTOSAR FO Release 1.1.0

25 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.2.1 [RS\_Main\_00513] AUTOSAR shall support language bindings for** 

implementation of Application Software in different

project different programming languages might be appropriate. AUTOSAR shall support a variety of

Implementation of safety relevant functionality in C

communication between AUTOSAR Application Software and offboard services provided by devices, which are not permanently integrated into the vehicle network. These

from different offboard systems such as infrastructure

elements (e.g. traffic lights) and different back end systems

Authorized party accesses configuration vehicle parameters

Developer performs agile development of vehicle functions. Customer acquires license to use feature or data in his

*Description:* The AUTOSAR Adaptive Platform shall support the

*Rationale:* Depending on the context and domain of a development

**4.2.2 [RS\_Main\_00505] AUTOSAR support the interaction of onboard** 

*Description:* The AUTOSAR Adaptive Platform shall support the

includes but is not limited to

(e.g. OEM-specific back end).

task to vehicle (ADAS/HAD).

and data.

vehicle.

 mobile devices backend systems

infrastructure such as traffic lights

*Rationale:* Automotive applications require more and more information

*Use Case:* Driver temporarily/partially passes responsibility for driving

**application software with offboard systems.**

programming languages.

programming languages. *Use Case:* Implementation of complex algorithms in C++

**different programming languages**

<span id="page-24-0"></span>**4.2 Adaptive Platform**

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_PO\_00001, RS\_PO\_00004)

⌈

AUTOSAR FO Release 1.1.0

High quality map data Car-2-X communication, vehicle data

Applications and adaptations of the communication topology after development and production, but at life-time of the system. AUTOSAR shall provide a platform, which provides

over the air. This might include changes to the scheduling and the communication behavior of the function and has to

OEM provides additional QM software for installation onto

Developer performs agile development of vehicle functions

Developer performs agile development of vehicle functions Reallocation of yaw rate control from one ECU to another at

Update of (single) SWCs or update of specific configurations

Optimization of overall system architecture.

**4.2.3 [RS\_Main\_00503] AUTOSAR shall provide a Software Platform that supports adaptation of communication topology after production**

*Description:* Advanced systems require dynamic allocation of AUTOSAR

*Rationale:* Advanced driving assistance functions have to be updated

be supported by the platform. *Use Case:* OEM provides safety or security related software for installation onto vehicle

*Dependencies:* [RS\_Main\_00400] AUTOSAR shall provide a layered

Software as a product

development-time

software architecture

over the air

storage

these features.

vehicle

*Applies to:* AP, CP

⌋(RS\_PO\_00004, RS\_PO\_00009)

*Type:* Valid

*Applies to:* AP

*Supporting Material:* --

*Type:* Valid

**board communication**

⌋(RS\_PO\_00005)

⌈

*Dependencies:* -- *Supporting Material:* --

⌈

26 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

AUTOSAR communication needs to support off-board

*Description:* AUTOSAR communication shall support standards for wireless off-board communication. *Rationale:* To be compatible with off-board service providers, the

**4.2.4 [RS\_Main\_01004] AUTOSAR shall support standards for wireless off-**

AUTOSAR FO Release 1.1.0

27 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Description:* AUTOSAR communication shall assure quality of service on

**4.2.7 [RS\_Main\_01007] AUTOSAR communication shall assure quality of** 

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

⌋(RS\_PO\_00006, RS\_PO\_00002)

**service on communication**

communication

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00004)

⌋(RS\_PO\_00004)

⌈

⌈

⌈

*Use Case:* Services for automotive applications can be provided in cloud

**4.2.5 [RS\_Main\_01008] AUTOSAR shall provide secure communication with** 

communication with off-board entities. *Rationale:* Data should be securely transferred between the vehicle and

*Use Case:* Purchasing applications or unlocking functionality through the headunit HMI should be safe and secure.

**4.2.6 [RS\_Main\_01005] AUTOSAR shall establish communication paths** 

*Description:* AUTOSAR communication shall establish communication

*Rationale:* The deployment of services can depend on many factors,

*Use Case:* A service is selected based on availability of sensor data.

paths dynamically.

after release in the field.

off-board entities to protect data integrity, privacy and

changing several times during the development process or

AUTOSAR FO Release 1.1.0

28 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* Some applications are sensitive to delays in signal reception.

*Use Case:* An algorithm in the ESP needs data from the wheel sensors

with low-latency and guaranteed reception.

**4.2.8 [RS\_Main\_00049] AUTOSAR shall provide an Execution Management** 

*Description:* The middleware shall provide an execution framework for

*Rationale:* SWCs can by started and stopped based on application

*Use Case:* The execution management starts all required SWCs at

**4.2.9 [RS\_Main\_00050] AUTOSAR shall provide an Execution Framework towards applications to implement concurrent application internal** 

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

⌋(RS\_PO\_00006, RS\_PO\_00004)

**control flows.**

*Type:* Valid

*Applies to:* AP *Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00006, RS\_PO\_00004)

⌋(RS\_PO\_00005)

⌈

⌈

Other applications may need guaranteed reception of certain

logic. To support this, the execution management should be able to facilitate lifecycle operations for numerous SWCs.

AUTOSAR FO Release 1.1.0

**4.2.10 [RS\_Main\_00106] AUTOSAR shall provide the possibility to extend the software with new SWCs without recompiling the platform foundation**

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

29 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

AUTOSAR FO Release 1.1.0

30 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Use Case:* Compatibility of the Basic Software with defined quality and

costs for automotive software.

**4.3.1 [RS\_Main\_00130] AUTOSAR shall provide an abstraction from** 

*Description:* AUTOSAR shall provide an abstraction layer from hardware

*Rationale:* Reuse of the Application Software independent of the

*Use Case:* Relocate application from one ECU with hardware A to a

**4.3.2 [RS\_Main\_00100] AUTOSAR shall provide standardized Basic** 

*Description:* AUTOSAR shall provide a complete functional specification

*Rationale:* The Basic Software provides the infrastructural functionalities

This abstraction layer shall onnly be accessable to the software modules directly interacting with the HW.

Software sharing between multiple HW platforms.

ECU with hardware B without changing the Application

of the Basic Software including interfaces and behavioral

of an ECU and is per definition not visible to the customer.

implemented, and tested once but integrated in many ECUs of an E/E-architecture. Achieving this for many OEMs the

implementing their application without bothering about details of the basic software. This leads to a higher quality and lower

To support reallocation of Software Components it is necessary that the Software Components can rely on identical services provided by the Basic Software. This basic software functionality shall be defined,

suppliers and OEMs have stable foundations for

Other parts of the System Software shall be independent

characteristics.

from hardware.

Software.

description.

underlaying hardware.

<span id="page-29-0"></span>**4.3 Classic Platform**

**hardware**

*Type:* Valid

*Applies to:* CP, FO

⌋(RS\_PO\_00001, RS\_PO\_00002)

**Software**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

AUTOSAR FO Release 1.1.0

31 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

Bus controllers for CAN, LIN, FlexRay, Ethernet

maintenance is achieved.

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00004,RS\_PO\_00009)

**microcontrollers**

*Type:* Valid

⌈

⌈

⌋(RS\_PO\_00001, RS\_PO\_00007)

**communication standards**

restricted to:

AUTOSAR.

assistance systems

**4.3.4 [RS\_Main\_00435] AUTOSAR shall support automotive** 

*Description:* AUTOSAR shall support hardware features of commonly used automotive microcontrollers.

*Rationale:* Automotive ECUs use dedicated, highly integrated

Analog/Digital converter Pulse-width modulation

Multiprocessor architectures Many core architectures Memory protection units

limited to: Digital I/O

CAN, LIN, FlexRay, Ethernet

Application Software shall be useable on multiple

communication systems. This includes at least but is not

communication systems. These shall be supported by

microcontrollers, which have to pass automotive qualification procedures. The AUTOSAR shall support the integrated features of these microcontrollers. These include, but are not

implementations of the Basic Software.

**4.3.3 [RS\_Main\_00430] AUTOSAR shall support established automotive** 

*Rationale:* Automotive ECUs communicate over different standardized

*Use Case:* Implementation of distributed functionality e. g. driving

*Description:* AUTOSAR ECUs shall support common established

AUTOSAR FO Release 1.1.0

32 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

Flash

⌋(RS\_PO\_00005,RS\_PO\_00008, RS\_PO\_00009)

*Applies to:* CP,AP

**purpose I/O**

*Type:* Valid

*Applies to:* CP *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* CP, FO

⌋(RS\_PO\_00001, RS\_PO\_00004)

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00001, RS\_PO\_00004)

**specified in standard C**

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

Microprocessors

*Use Case:* Development of typical automotive control units

[UC\_AD1.4] Highly Automated Driving

**4.3.5 [RS\_Main\_00450] AUTOSAR shall standardize access to general** 

*Description:* The AUTOSAR Basic Software shall support access to

*Rationale:* Software Components need to access application specific hardware (sensor and actuators)

**4.3.6 [RS\_Main\_00220] The functional interfaces of AUTOSAR shall be** 

*Description:* The specification of functional interfaces of AUTOSAR shall

C90 can be used for application programming.

differences of different programming languages.

This implies that languages, which can interface to standard

programming languages reduces the impacts on AUTOSAR definitions and specifications due to logical and/or technical

be specified in standard C90.

*Rationale:* A useful reduction of programming languages to current

*Use Case:* AUTOSAR implementation in C, C++.

general purpose I/O.

*Use Case:* Temperature sensor for engine control.

AUTOSAR FO Release 1.1.0

33 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.4.1 [RS\_Main\_00160] AUTOSAR shall provide means to describe** 

*Description:* Well-defined interfaces are the key for exchangeability,

*Rationale:* Principle: "divide and conquer" which is a key success factor in the development of large systems. *Use Case:* Development of large interconnected software systems with

**4.4.2 [RS\_Main\_00161] AUTOSAR shall provide a unified way to describe software systems deployed to Adaptive and / or Classic platforms.**

*Description:* A comprehensive software model shall capture all elements

*Rationale:* The allocation of software to platforms shall be a subsequent

*Use Case:* Development of large software systems being deployed on

to platforms and ECUs.

mixed platforms.

of a distributed software system. The definition of

step after the overall definition of funcationality.

functionality shall be independent from the final assignment

Application Software.

reusability and the basis for the freedom of interference. Decomposition on interface level is essential for an appropriate clustering and partitioning in the AUTOSAR

a high degree of reuse, such as driving assistance systems.

**interfaces of the entire system.**

<span id="page-32-0"></span>**4.4 Methodology**

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Applies to:* CP, AP, FO

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

⌈

AUTOSAR FO Release 1.1.0

34 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.4.3 [RS\_Main\_00180] AUTOSAR shall provide mechanisms to protect** 

exchange of software (especially source code) between the

AUTOSAR shall ensure a smooth integration process that at the same time protects intellectual property of the companies

Thus, AUTOSAR shall provide mechanisms to safeguard

2) Integration of BSW modules of different suppliers.

development projects via well-defined exchange formats.

To develop vehicle descriptions a good organization of workshare is needed. To support such organizations, well defined

concepts for information exchange are required.

**intellectual property in a shared development process**

*Description:* Integration of software of different suppliers requires

*Rationale:* Integration of third party solutions requires dealing with intellectual property issues. *Use Case:* 1) SW sale of split-screen software for navigation.

**4.4.4 [RS\_Main\_00300] AUTOSAR shall provide data exchange formats to support work-share in large inter and intra company development** 

*Description:* AUTOSAR shall support the work-share in large

*Use Case:* Data sharing between OEM and 1st Tier supplier.

*Rationale:* A typical AUTOSAR system is expected to carry a huge number of signals per vehicle.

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

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

⌋(RS\_PO\_00007)

AUTOSAR FO Release 1.1.0

35 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.4.7 [RS\_Main\_00310] AUTOSAR shall support hierarchical Application** 

*Description:* AUTOSAR shall provide means to structure Application

hierarchical level.

**4.4.5 [RS\_Main\_00301] AUTOSAR shall specify profiles for data exchange** 

*Rationale:* Smooth exchange of data between different stakeholders by

all stakeholders. Early identification of possible data exchange problems.

*Description:* AUTOSAR shall support the work-share in large

data exchange points.

*Use Case:* Data sharing between OEM and 1st Tier supplier.

*Dependencies:* RS\_Main\_00300, RS\_Main\_00250, RS\_Main\_00251

**4.4.6 [RS\_Main\_00080] AUTOSAR shall provide means to describe a** 

*Description:* AUTOSAR shall provide a formal description Application

*Rationale:* Software reuse is one of the major aims of AUTOSAR.

**component model for Application Software**

*Use Case:* Momentum control in different ECUs.

**groups**

*Type:* Valid

*Applies to:* AP, CP, FO

*Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP, FO

⌋(RS\_PO\_00004, RS\_PO\_00007)

*Type:* Valid

**Software design methods**

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

⌈

⌈

⌈

**to support work-share in large inter- and intra-company development** 

development projects via the definition of common data exchange points and profiles which provide guidance with respect to completeness and correctness of data at these

improved tool interoperability. Avoid iterations due to

incomplete data. Clear definition of a data exchange point for

Software fort he Adaptive as well as the Classic Platform. This description together with source code and/or object

Software in a hierarchical way, so that only links to outside Software need to be treated / adapted / changed in the next

code forms an AUTOSAR Application Software.

AUTOSAR FO Release 1.1.0

36 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* Objective is to allow each actor in the development chain to focus on the required level and tasks. *Use Case:* Software development of an engine management system

**4.4.8 [RS\_Main\_00320] AUTOSAR shall provide formats to specify all** 

**aspects necessary to integrate Application Software on an ECU**

*Description:* In AUTOSAR it shall be possible to describe all requirements

ensure correct and reliable functionality. *Use Case:* OEM designs Application Software and a 1st Tier Supplier

**4.4.9 [RS\_Main\_00340] AUTOSAR shall support the observance of timing** 

implementation of timing requirements.

*Rationale:* Application Software has specific timing requirements, which

*Description:* AUTOSAR shall support the description and correct

*Use Case:* Real time control of today's gasoline injection systems.

such an environment on an ECU. *Rationale:* Application Software need a well defined environment to

*Applies to:* AP, CP, FO

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007)

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP, FO

⌋(RS\_PO\_00004, RS\_PO\_00007)

**requirements**

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00005)

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

can only be achieved by using hierarchical strategies.

of Application Software to their platform environment. This enables the integrator to provide the Application Software

shall integrate these AUTOSAR Applications into an ECU.

This includes dataflow and control flow related requirements.

are not to be overwritten by architectural changes.

AUTOSAR FO Release 1.1.0

37 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Rationale:* This definition serves the understanding of workflow for the

**4.4.10 [RS\_Main\_00360] AUTOSAR shall support management of vehicle** 

*Description:* Diversity management is introduced on vehicle level. This

*Rationale:* Diversity of e.g. a wiring harness is reaching the amount of

Application Software and connections. *Use Case:* Integration of Application Software on different ECUs and/or

**predefinition of typical roles and activities in work-share model**

*Description:* Work-share requires visibility and common understanding of

logistic of vehicle software.

**4.4.11 [RS\_Main\_00250] AUTOSAR methodology shall provide a** 

E/E-architectures.

evaluated and tracked with reasonable effort.

enables formal check of compatibility of Application Software, management of availability of partner Application Software in vehicle versions their release state etc. Also the number of required software versions per ECU integration can be

10 000 to 1.000.000 different versions for the same vehicle platform. Same diversity requirements multiplied with the version management per AUTOSAR Application Software apply for the entity of the software on the vehicle level.

Unmanaged this effect can lead to deadlock situations in the

specific roles and activities in the design methodology. Roles

related to different disciplines like static architecture, dynamic

Typical activities could be e.g. SW/SW partitioning, mapping

design of the tools. Individual roles and activities might be combined to one person in the later application, or distributed differently. This also does not assign tasks to OEM or Tier1 suppliers. Application of later work-share- distribution is

could be e.g. vehicle architect, domain architect, ECU integrator, function designer. Roles could also be found

of SW to ECU, configuration of AUTOSAR Platform.

architecture, communication architecture, etc.

Potential implementations are e.g. "existence" property matrix per class, group and instance of AUTOSAR

**diversity**

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00002)

⌈

AUTOSAR FO Release 1.1.0

matter of individual contracts between the parties.

AUTOSAR shall support a general approach to express roles

user while editing AUTOSAR descriptions and reduce the

and their rights to create/access/modify AUTOSAR

*Use Case:* System architect or SW component developer are such roles

**4.4.12 [RS\_Main\_00251] AUTOSAR methodology shall support roles and** 

*Description:* Distributed Development needs definable responsibilities.

*Rationale:* The definition of roles and the corresponding rights guide the

configuration of basic software modules.

*Use Case:* It is forbidden e.g. for software developers to change the

**4.4.13 [RS\_Main\_00507] AUTOSAR shall reflect the stages of a software** 

*Description:* AUTOSAR shall reflect the stages of a software development

*Rationale:* During the development of a vehicle, software system at

*Use Case:* OEM provides safety or security related software for installation onto vehicle

process and define templates how information at these stages can be exchanged between the different parties. As blueprint for such development processes AUTOSAR shall consider existing standards like ISO26262 and Automotive

different process steps information is exchanged between the various partners. AUTOSAR shall refine the formats and state criteria for completeness of the exchanged information

OEM provides additional QM software for installation onto

Developer performs agile development of vehicle functions

to capture general requirements on the progress of

**system development in a formal model description**

which shall be predefined.

*Applies to:* AP, CP, FO

**rights in a work-share model**

descriptions.

SPICE.

development.

vehicle

risk to introduce errors.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

⌋(RS\_PO\_00007)

⌈

⌈

38 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

AUTOSAR FO Release 1.1.0

39 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

Methodology and exchange formats

**4.5.1 [RS\_Main\_00200] AUTOSAR specifications shall allow resource** 

implementations with respect to

characterize automotive microcontrollers.

application in a typical 16-bit automotive microcontroller.

supported. AUTOSAR shall provide migration strategies, how Software Components and ECUs of different release have to

latest AUTOSAR release in a network built from ECU's using

*Description:* AUTOSAR specifications shall allow efficient

ROM, Flash

 Computing Power Bus bandwith *Rationale:* Limited resources like flash, RAM, computing power

*Use Case:* Integration of the AUTOSAR platform and a single

**4.5.2 [RS\_Main\_00270] AUTOSAR shall provide mitigation strategies** 

*Description:* Migration from AUTOSAR release n to release n+1 shall be

*Rationale:* Compatibility ensures a long time usage of the AUTOSAR

*Use Case:* Integration of ECU's using infrastructure software of the

be adapted to interoperate.

standard.

a former release.

RAM

*Applies to:* AP, CP, FO

<span id="page-38-0"></span>⌋( RS\_PO\_00001,RS\_PO\_00009)

*Type:* Valid

*Applies to:* AP, CP

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00001)

**towards new releases**

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00006)

**4.5 Non-functional Requirements**

**efficient implementations**

*Dependencies:* -- *Supporting Material:* --

⌈

AUTOSAR FO Release 1.1.0

40 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.5.3 [RS\_Main\_00500] AUTOSAR shall provide naming conventions**

*Description:* AUTOSAR shall define naming conventions for internal and

Development of AUTOSAR specifications.

*Rationale:* Naming conventions shall be defined in specification

*Use Case:* Work-share models between OEM and supplier.

cooperation

external symbols created and used by the standard.

documents to achieve a standardized and consistent

documentation. This is good documentary practice, helps for better understanding, reduces ambiguities and improves

⌈

*Type:* Valid

*Applies to:* AP, CP

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

AUTOSAR FO Release 1.1.0

41 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

<span id="page-40-0"></span>**4.6 Acceptance Testing**

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

⌋(RS\_PO\_00008)

⌈

**4.6.1 [RS\_Main\_00120] AUTOSAR shall provide means to assure** 

*Description:* AUTOSAR shall provide specified test cases and the

AUTOSAR basic software.

Example from real world:

specification details change

ICC3).

*Rationale:* Acceptance tests are strongly needed to provide evidence

*Use Case:* Integration of the infrastructure SW into a specific ECU, bring

ECU infrastructure without difficulties.

**application level (RTE) and bus level.**

**interoperability of AUTOSAR implementations (ICC1 level) on** 

essential test methodology to ensure interoperability on application (RTE side) and bus level for BSW on ICC1 level (Black Box Test). These specified test cases and its related methodology shall be developed to test implementations of

that a product complies with the AUTOSAR specification i.e. to ensure a certain behavior of the regarded elements at the

it into the E/E-architecture without backlashes on the system.

Integration of BSW stack (ICC1 level) to applications and the

Support test of any ICC implementations (from ICC1 to

Reuse of the same test specification even when the ICC3

interfaces to application and communication busses.

AUTOSAR FO Release 1.1.0

42 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.6.2 [RS\_Main\_00121] Acceptance tests shall minimize test effort and test** 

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

Standard test ease the reuse of test results because they are commonly understood by different market partners (who use the

Selection of the standard tests needed for an application (where test results are required) / documentation of the standard test supported by a BSW implementation (where test results will be

test results / who implement the tests and who execute the

shall focus on reduction of test effort and test costs.

Test concept shall address explicitly efficiency.

**costs**

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

⌋(RS\_PO\_00007, RS\_PO\_00002)

AUTOSAR FO Release 1.1.0

43 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.6.3 [RS\_Main\_00122] Acceptance tests shall test interoperability of BSW implementations of one AUTOSAR release in one vehicle network**

*Rationale:* Sourcing and differences in lifecycles of ECUs require flexibility in the choice of BSW implementations *Use Case:* Heterogenic vehicle networks of ECUs with different BSW

**4.6.4 [RS\_Main\_00123] Acceptance tests shall test interoperability of BSW** 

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

⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007, RS\_PO\_00008)

**implementations in vehicle networks**

and gateways

RS\_Main\_00270 ⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007, RS\_PO\_00008)

network

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* --

AUTOSAR FO Release 1.1.0

44 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.6.5 [RS\_Main\_00124] Acceptance tests shall test interoperability of BSW** 

*Rationale:* Application development must be independent from the different

with its interfaces and the BSW services.

*Use Case:* Strategic, abstract and generic application development

*Tested Items:* RS\_Main\_00400, RS\_Main\_00150, RS\_Main\_00060,

**4.6.6 [RS\_Main\_00125] Acceptance tests shall provide means to measure** 

*Description:* Acceptance tests shall provide a reference to measure quality.

*Use Case:* Usage of standard tests during the qualification process of BSW

BSW implementations

RS\_Main\_00320 ⌋(RS\_PO\_00001, RS\_PO\_00002, RS\_PO\_00007, RS\_PO\_00008)

*Rationale:* Generic test goal, it is the purpose of testing

impementation

**quality of BSW implementation**

BSW implementations. The application interfaces are the RTE

Support for different development cycles for applications and

RS\_Main\_00410, RS\_Main\_00440, RS\_Main\_00460, RS\_Main\_00260, RS\_Main\_00160, RS\_Main\_00080,

*Description:* Acceptance tests shall test interoperability of BSW implementations to applications.

**implementations to applications**

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

⌋(RS\_PO\_00007, RS\_PO\_00008)

AUTOSAR FO Release 1.1.0

**4.6.7 [RS\_Main\_00126] Acceptance tests shall support mainstream releases**

*Description:* Acceptance tests shall support mainstream releases starting

*Use Case:* Support users of multiple releases and reduce development and

**4.6.8 [RS\_Main\_00127] Execution of acceptance tests shall be feasible by** 

*Description:* Execution of acceptance tests shall be feasible by any market

*Rationale:* AUTOSAR does not enforce a specific business model (OEM, Tier 1, Tier 2, independent laboratory, …)

maintenance effort by supporting multiple release in the same

from release 3.2. *Rationale:* Provide tests for the most used releases

test specification.

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Tested Items:* -- *Supporting Material:* --

**any market partner**

partner.

*Use Case:* AUTOSAR is an open architecture

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

⌋(RS\_PO\_00007)

⌋(RS\_PO\_00007)

45 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

AUTOSAR FO Release 1.1.0

46 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.6.9 [RS\_Main\_00128] Acceptance tests shall cover a commonly agreed** 

*Description:* Acceptance tests shall cover a commonly agreed subset of

perspective, the user decides to accept the BSW for further

features or test cases with the highest market needs

The configurability of AUTOSAR requires focusing on the most

AUTOSAR requirements.

usage in projects.

used features.

methodology.

methodology

suites

*Rationale:* By definition acceptance tests are designed from user

*Use Case:* Specification and implementation effort focussed on the

**4.6.10 [RS\_Main\_00129] Acceptance tests shall provide a commonly agreed** 

*Description:* Acceptance test shall provide a commonly agreed test

*Rationale:* Consistencies within test suites and between users of test

*Use Case:* Extension of the standard test suite with OEM specific tests is possible by using the same methodology

Cooperation between companies using the acceptance tests

**subset of AUTOSAR requirements**

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Supporting Material:* -- *Tested Items:* --

**test methodology**

*Type:* Valid

*Applies to:* TC *Dependencies:* -- *Tested Items:* -- *Supporting Material:* --

⌋(RS\_PO\_00007)

⌋(RS\_PO\_00007)

AUTOSAR FO Release 1.1.0

47 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

**4.7.1 [RS\_Main\_00030] AUTOSAR shall support development processes for** 

*Description:* To develop safety related automotive systems all processes

*Rationale:* Automotive software is in many cases safety related.

*Use Case:* Development of brake assist, highly automated driving

**4.7.2 [RS\_Main\_00490] AUTOSAR processes shall be compliant to** 

*Rationale:* AUTOSAR shall support the development of systems according to the highest ASIL.

highly automated driving

*Use Case:* Development of safety related automotive systems, e.g. to

*Description:* To develop safety related automotive systems all processes

applied need to follow the corresponding requirements given

processes for safety related systems by providing according

in ISO26262. AUTOSAR shall support development

exchange formats (e.g. for requirements tracing) and

Therefore dedicated development processes have to be followed. AUTOSAR shall support the users to apply these

applied need to follow the corresponding requirements given in ISO26262.Accordingly the applicable process related requirements of ISO26262 have to be fulfilled by AUTOSAR

achieve high availability and fail-operational systems for

<span id="page-46-0"></span>**4.7 Processes**

*Type:* Valid

*Applies to:* AP, CP, FO

*Supporting Material:* ISO26262 ⌋(RS\_PO\_00005, RS\_PO\_00009)

**ISO26262**

*Type:* Valid

*Applies to:* AP, CP

*Supporting Material:* ISO26262 ⌋(RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* --

*Dependencies:* --

⌈

⌈

**safety related systems** 

concepts.

standards

processes.

AUTOSAR FO Release 1.1.0

48 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

development, software maturity and software safety

**4.7.5 [RS\_Main\_00480] AUTOSAR shall support the test of implementations**

**4.7.3 [RS\_Main\_00290] AUTOSAR shall support the verification of its** 

development artifacts need to be verified. Accordingly the

achieve high availability and fail-operational systems for

development artifacts of AUTOSAR shall be verified.

*Description:* To develop safety related automotive systems all

highly automated driving.

*Rationale:* AUTOSAR shall support the development of systems according to the highest ASIL.

*Use Case:* Development of safety related automotive systems, e.g. to

**4.7.4 [RS\_Main\_00350] AUTOSAR specifications shall be analyzable and** 

*Description:* To achieve safety-related properties an adequate software

*Rationale:* In the context of the safety-related developments a

*Description:* AUTOSAR shall support the testability of compliant implementations and tools. *Rationale:* Testing of implementations is required by software

standards.

safe is required.

**support according methods to demonstrate the achievement of safety** 

development artifacts specified by AUTOSAR.

architectural design and implementation matching the safety requirements is required and has to be demonstrated. Such demonstration can be done by safety analyses, therefore. AUTOSAR specifications shall be analyzable accordingly. Corresponding analysis methods shall be applicable to the

confirmation that design and implementation are adequately

**specifications**

*Type:* Valid

*Applies to:* AP, CP

*Supporting Material:* ISO26262

**related properties.**

*Type:* Valid

*Use Case:* --

*Dependencies:* --

*Type:* Valid

*Applies to:* AP, CP, FO

*Supporting Material:* ISO26262 ⌋(RS\_PO\_00005, RS\_PO\_00009)

*Dependencies:* --

⌋(RS\_PO\_00009)

⌈

⌈

AUTOSAR FO Release 1.1.0

49 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

*Use Case:* Tool interoperability tests and/or test of of AUTOSAR Basic

Software implementations.

*Applies to:* AP, CP, TC

*Supporting Material:* ISO26262

⌋(RS\_PO\_00001, RS\_PO\_00005, RS\_PO\_00007)

*Dependencies:* --

AUTOSAR FO Release 1.1.0

50 of 50 Document ID 054: AUTOSAR\_RS\_Main - AUTOSAR confidential -

<span id="page-49-0"></span>**5 References**

**[Glossary]** Glossary,

AUTOSAR\_TR\_Glossary.pdf

**[TPS\_STDT]** Standardization Template,

AUTOSAR\_RS\_ProjectObjectives.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-49-1"></span>**[RS\_ProjectObjectives]** Project Objectives

**[ISO 26262]** Road vehicles — Functional safety — Part 1 to 9