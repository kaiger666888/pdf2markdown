**Document Title** Specification of Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 721

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 42

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 42

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[7.1 Technical Overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.1 Application](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.2 Adaptive Application](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.3 Executable](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.4 Process](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.5 Application Manifest](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.6 Machine Manifest](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.7 Manifest format](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Execution Management Responsibilities](#page-15-1) . . . . . . . . . . . . . . . . . 16 [7.3 Platform Lifecycle Management](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [7.4 Application Lifecycle Management](#page-16-1) . . . . . . . . . . . . . . . . . . . . 17 [7.4.1 Process States](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.2 Startup and shutdown](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [7.4.3 Startup sequence](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4.3.1 Application dependency](#page-19-0) . . . . . . . . . . . . . . . . 20

[7.5 Handling of Application Manifest](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22 [7.5.1 Overview](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.2 Application Dependency](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [7.5.3 Application Arguments](#page-22-1) . . . . . . . . . . . . . . . . . . . . . 23 [7.5.4 Machine State](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.5 Scheduling Policy](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.6 Scheduling Priority](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.5.7 Application Binary Name](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[4.1 Known limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Platform dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Other dependencies](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . 7 [3.3 Related specification](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[1.1 What is Execution Management?](#page-4-1) . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Interaction with AUTOSAR Runtime for Adaptive](#page-4-2) . . . . . . . . . . . . 5

**Table of Contents**

3 of 42

[7.6 State Management](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6.1 Overview](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6.2 Application State](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6.3 Machine State](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6.3.1 Machine State Management](#page-25-1) . . . . . . . . . . . . . . 26 [7.6.3.2 Startup](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.6.3.3 Shutdown](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.6.3.4 Restart](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6.3.5 State Change](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31

[8 API specification](#page-34-0) 35

[A Not applicable requirements](#page-39-0) 40

[B Mentioned Class Tables](#page-39-1) 40

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

4 of 42

[8.1 Type definitions](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.1.1 ApplicationState](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.1.2 StateError](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2 Class definitions](#page-34-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.1 ApplicationStateClient class](#page-34-5) . . . . . . . . . . . . . . . . . . 35 [8.2.1.1 ApplicationStateClient::ApplicationStateClient](#page-35-0) . . . . 36 [8.2.1.2 ApplicationStateClient::~ApplicationStateClient](#page-35-1) . . . 36 [8.2.1.3 ApplicationStateClient::ReportApplicationState](#page-35-2) . . . 36 [8.2.2 MachineStateClient class](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [8.2.2.1 MachineStateClient::MachineStateClient](#page-36-1) . . . . . . . 37 [8.2.2.2 MachineStateClient::~MachineStateClient](#page-36-2) . . . . . . 37 [8.2.2.3 MachineStateClient::Register](#page-36-3) . . . . . . . . . . . . . 37 [8.2.2.4 MachineStateClient::GetMachineState](#page-37-0) . . . . . . . . 38 [8.2.2.5 MachineStateClient::SetMachineState](#page-37-1) . . . . . . . . 38

<span id="page-4-0"></span>**1 Introduction and functional overview**

ming Interface (*API*) of the Execution Management is specified.

<span id="page-4-2"></span>**1.2 Interaction with AUTOSAR Runtime for Adaptive**

tional cluster within the Adaptive Platform.

<span id="page-4-1"></span>**1.1 What is Execution Management?**

Platform.

5 of 42

tions is called ARA.

the Communication Management.

This document is the software specification of the Execution Management func-

Execution Management is responsible for all aspects of system execution management including platform initialization and startup / shutdown of Applications. Execution Management works in conjunction with the Operating System to perform run-time scheduling of Applications. This document describes how these concepts are realized within the Adaptive Platform. Furthermore, the Application Program-

Execution Management is responsible for the startup and shutdown of Applications based on Manifest information. The usage of Execution Management is limited to the Adaptive Platform however the latter is usually not exclusively used within a single AUTOSAR System. The vehicle is also equipped with a number of ECUs developed on the *AUTOSAR Classic Platform* and the system design for the entire vehicle will therefore have to cover both ECUs built using that as well as the Adaptive

The Execution Management is a functional cluster contained in the Adaptive Platform Foundation. The set of programming interfaces to the Adaptive Applica-

Execution Management, in common with other Adaptive Applications is assumed to be a process executed on a POSIX compliant operating system. Execution Management is responsible for initiating execution of the processes in all the Functional Clusters, Adaptive AUTOSAR Services, and Adaptive Applications. The launching order must be given to the Execution Management according to the

The Adaptive AUTOSAR Services are provided via the Communication Management functional cluster of the Adaptive Platform Foundation. In order to use the Adaptive AUTOSAR Services, the functional clusters in the Foundation must be properly initialized beforehand. Refer to the respective specifications regarding more information on

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

specification defined in this document to ensure proper startup of the system.

The element of the Adaptive Platform responsible for the ordered startup and shutdown of the Adaptive Platform and

The element of the Execution Management managing modes of operation for Adaptive Platform. It allows flexible definition of functions which are active on the platform at any given

The element of the Machine State Management which characterize the current status of the machine. It defines the set of active Applications for any certain situation. The set of Machine States is platform specific and it will be deployed in the

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

**Term Description**

Application Dependency –

Execution Management

Machine State

6 of 42

Machine State Management

All technical terms used throughout this document – except the ones listed here – can be found in the official [\[1,](#page-6-4) AUTOSAR glossary] or [\[2,](#page-6-5) TPS Manifest Specification].

Process A process is a loaded instance of an Executable to be executed

on a Machine.

time.

the Applications.

Machine Manifest.

**Table 2.1: Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-6-0"></span>**3 Related documentation**

The main documents that serve as input for the specification of the Execution Man-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-6-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-6-7"></span>[3] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-6-2"></span>**3.2 Related standards and norms**

<span id="page-6-3"></span>**3.3 Related specification**

<span id="page-6-8"></span>[5] Methodology for Adaptive Platform

<span id="page-6-6"></span>[4] Requirements on Operating System Interface AUTOSAR\_RS\_OperatingSystemInterface

<span id="page-6-5"></span>[2] Specification of Manifest

agement are:

<span id="page-6-4"></span>[1] Glossary

See chapter [3.1.](#page-6-1)

See chapter [3.1.](#page-6-1)

7 of 42

<span id="page-7-0"></span>**4 Constraints and assumptions**

Adaptive Platform will evolve future releases.

*monitoring* and *Application cleanup*.

inclusion in a future release of this document.

<span id="page-7-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

8 of 42

ment::ApplicationRestart interface.

evolve in future releases of the Adaptive Platform.

This chapter lists known limitations of Execution Management and their relation to this release of the Adaptive Platform. The intent is to not only provide a specification of the current state of Execution Management but also an indication how the

The following functionality is mentioned within this document but is not fully specified

• Section [7.3](#page-16-0) **Platform Lifecycle Management**, in particular the issues of *Platform*

• Figures [7.5](#page-26-0) and [7.6](#page-27-0) cover Watchdog Management and the ExecutionManage-

• Appendix [A](#page-39-0) details requirements from Execution Management Requirement Specification that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how Execution Management will

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-7-1"></span>**4.1 Known limitations**

in this release:

<span id="page-8-0"></span>**5 Dependencies to other modules**

The Execution Management functional cluster is dependent on the Operating System Interface [\[4\]](#page-6-6). The OSI is used by Execution Management to control specific aspects of Application execution. E.g. to set scheduling parameters or to execute

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-8-1"></span>**5.1 Platform dependencies**

**Operating System Interface**

<span id="page-8-2"></span>**5.2 Other dependencies**

Currently, no other library dependencies existing.

an Application.

9 of 42

[\[SWS\\_EM\\_01014\]](#page-23-2) [\[SWS\\_EM\\_01015\]](#page-23-3) [\[SWS\\_EM\\_01039\]](#page-23-4) [\[SWS\\_EM\\_01040\]](#page-23-5) [\[SWS\\_EM\\_01041\]](#page-23-6) [\[SWS\\_EM\\_01042\]](#page-23-7)

[\[SWS\\_EM\\_01017\]](#page-24-4)

[\[SWS\\_EM\\_01043\]](#page-23-8)

[\[SWS\\_EM\\_99999\]](#page-39-2)

[\[SWS\\_EM\\_99999\]](#page-39-2)

[\[SWS\\_EM\\_99999\]](#page-39-2)

[\[SWS\\_EM\\_99999\]](#page-39-2)

[\[SWS\\_EM\\_99999\]](#page-39-2)

[\[SWS\\_EM\\_99999\]](#page-39-2)

[\[SWS\\_EM\\_01030\]](#page-16-3)

[\[SWS\\_EM\\_01033\]](#page-22-3)

[\[SWS\\_EM\\_01005\]](#page-16-4)

[\[SWS\\_EM\\_99999\]](#page-39-2)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[\[SWS\\_EM\\_00017\]](#page-14-3) [\[SWS\\_EM\\_01012\]](#page-17-1)

<span id="page-9-0"></span>**6 Requirements tracing**

The following tables reference the requirements specified in [\[3\]](#page-6-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

shall load Executable s.

shall set-up one process for the execution of each Executable

shall support the checking of the integrity of Executable s at startup of Executable .

shall support the authentication

shall support the configuration of

Executable s at startup of

OS resource budgets for Executable and groups of

shall support the analysis of available and required OS resource budgets for

Executable s and groups of

shall support of the allocation of dedicated resources for the Executable (e.g GPU)

shall support the binding of Executable threads to a specified set of processor cores.

shall start Executables

instantiation of Executable s

support self-initiated graceful shutdown of Executable

support configurable recovery

— AUTOSAR CONFIDENTIAL —

shall support multiple

Executable s during installation and run-time

and authorization of

Executable

Executable s

<span id="page-9-5"></span>**[RS\_EM\_00001]** The Execution Management

<span id="page-9-4"></span>**[RS\_EM\_00002]** The Execution Management

instance

<span id="page-9-6"></span>**[RS\_EM\_00003]** The Execution Management

<span id="page-9-7"></span>**[RS\_EM\_00004]** The Execution Management

<span id="page-9-8"></span>**[RS\_EM\_00005]** The Execution Management

<span id="page-9-9"></span>**[RS\_EM\_00006]** The Execution Management

<span id="page-9-10"></span>**[RS\_EM\_00007]** The Execution Management

<span id="page-9-11"></span>**[RS\_EM\_00008]** The Execution Management

<span id="page-9-2"></span>**[RS\_EM\_00009]** Only Execution Management

<span id="page-9-1"></span>**[RS\_EM\_00010]** The Execution Management

<span id="page-9-3"></span>**[RS\_EM\_00011]** Execution Management shall

instances

<span id="page-9-12"></span>**[RS\_EM\_00013]** Execution Management shall

actions

10 of 42

[\[SWS\\_EM\\_01000\]](#page-18-1) [\[SWS\\_EM\\_01050\]](#page-17-2)

[\[SWS\\_EM\\_01013\]](#page-22-4) [\[SWS\\_EM\\_01023\]](#page-28-2) [\[SWS\\_EM\\_01024\]](#page-28-3) [\[SWS\\_EM\\_01025\]](#page-29-1) [\[SWS\\_EM\\_01026\]](#page-30-1) [\[SWS\\_EM\\_01027\]](#page-27-1) [\[SWS\\_EM\\_01028\]](#page-32-0) [\[SWS\\_EM\\_01029\]](#page-32-1) [\[SWS\\_EM\\_01034\]](#page-32-2) [\[SWS\\_EM\\_01035\]](#page-29-2) [\[SWS\\_EM\\_01036\]](#page-28-4) [\[SWS\\_EM\\_01037\]](#page-28-5) [\[SWS\\_EM\\_01056\]](#page-26-1) [\[SWS\\_EM\\_01057\]](#page-27-2) [\[SWS\\_EM\\_01058\]](#page-29-3) [\[SWS\\_EM\\_01059\]](#page-29-4) [\[SWS\\_EM\\_01060\]](#page-30-2) [\[SWS\\_EM\\_02005\]](#page-34-6) [\[SWS\\_EM\\_02006\]](#page-36-4) [\[SWS\\_EM\\_02007\]](#page-36-5) [\[SWS\\_EM\\_02008\]](#page-36-6) [\[SWS\\_EM\\_02009\]](#page-36-7) [\[SWS\\_EM\\_02014\]](#page-37-2) [\[SWS\\_EM\\_02019\]](#page-37-3)

[\[SWS\\_EM\\_01002\]](#page-16-5) [\[SWS\\_EM\\_01003\]](#page-16-6) [\[SWS\\_EM\\_01004\]](#page-16-7) [\[SWS\\_EM\\_01005\]](#page-16-4) [\[SWS\\_EM\\_01006\]](#page-17-4) [\[SWS\\_EM\\_01052\]](#page-24-5) [\[SWS\\_EM\\_01053\]](#page-24-6) [\[SWS\\_EM\\_01055\]](#page-25-3) [\[SWS\\_EM\\_02000\]](#page-34-7) [\[SWS\\_EM\\_02001\]](#page-34-8) [\[SWS\\_EM\\_02002\]](#page-35-3) [\[SWS\\_EM\\_02003\]](#page-35-4) [\[SWS\\_EM\\_02030\]](#page-35-5) [\[SWS\\_EM\\_02031\]](#page-25-2)

[\[SWS\\_EM\\_99999\]](#page-39-2)

[\[SWS\\_EM\\_99999\]](#page-39-2)

[\[SWS\\_EM\\_99999\]](#page-39-2)

[\[SWS\\_EM\\_01051\]](#page-17-3)

[\[SWS\\_EM\\_02031\]](#page-25-2)

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Requirement Description Satisfied by**

shall do a system-wide coordination of activities

shall provide functions to the Executable for configuring external trigger conditions for its

shall provide functions to the Executable for configuring cyclic triggering of its activities

shall support the ordered startup and shutdown of Executable s

shall provide Machine State Management functionality

support application lifecycle

— AUTOSAR CONFIDENTIAL —

<span id="page-10-3"></span>**[RS\_EM\_00050]** The Execution Management

<span id="page-10-4"></span>**[RS\_EM\_00051]** The Execution Management

activities

<span id="page-10-5"></span>**[RS\_EM\_00052]** The Execution Management

<span id="page-10-1"></span>**[RS\_EM\_00100]** The Execution Management

<span id="page-10-2"></span>**[RS\_EM\_00101]** The Execution Management

<span id="page-10-0"></span>**[RS\_EM\_00103]** Execution Management shall

11 of 42

management

<span id="page-11-0"></span>**7 Functional specification**

This chapter presents a short summary of the relationship between Application, Executable, and Process, including the configuration information which is assigned

Applications are developed to resolve a set of coherent functional requirements. An Application consists of executable software units, additional execution related items (e.g. data or parameter files), and descriptive information used for integration end execution (e.g. a formal model description based on the AUTOSAR meta model,

Applications can be located on user level above the middleware or can implement functional clusters of the Adaptive Platform (located on the level of the middle-

Applications might use all mechanisms and APIs provided by the operating system and other functional clusters of the Adaptive Platform, which in general restricts

All Applications, including Adaptive Applications (see below), are treated the

An Adaptive Application is a specific type of Application. The implementation of an Adaptive Application fully complies with the AUTOSAR specification, i.e. it is restricted to use APIs standardized by AUTOSAR and needs to follow specific coding guidelines to allow reallocation between different Adaptive Platforms.

Adaptive Applications are always located above the middleware. To allow portability and reuse, user level Applications should be Adaptive Applications

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

to these items. For a detailed and formal specification see [\[5\]](#page-6-8).

<span id="page-11-1"></span>**7.1 Technical Overview**

ware), see [TPS\_MANI\_01009] in [\[2\]](#page-6-5).

same by Execution Management.

<span id="page-11-3"></span>**7.1.2 Adaptive Application**

whenever technically possible.

12 of 42

Figure [7.1](#page-12-0) shows the different types of Applications.

portability to other Adaptive Platforms.

<span id="page-11-2"></span>**7.1.1 Application**

test cases).

fully AUTOSAR compliant

Adaptive Application

platform/ machine

typical functional cluster Application

necessary.

13 of 42

OS/hardware specific implementation

Applications need to be agreed on beforehand. For details see [\[5\]](#page-6-8).

specific resolution is known and memory resources can be configured.

<span id="page-12-0"></span>**Figure 7.1: Types of Applications**

An Adaptive Application is the result of functional development and is the unit of delivery for Machine specific configuration and integration. The development of an Adaptive Application also requires consideration of non-functional (e.g. concerning safety, security, and performance) requirements and constraints. Some contracts (e.g. concerning used libraries) and Service Interfaces to interact with other Adaptive

An Adaptive Application might be configurable, i.e. an output of development can contain a range for configuration settings, which need to be fixed at integration or calibration time to meet the specific system requirements. As an example, a video filter can be developed to support different video resolutions. At integration time, the

To allow tool-supported integration (without extensive human intervention) of an Adaptive Application, the Service Interfaces, the component model, properties (e.g. concerning safety or performance), fixed configuration settings and variable configuration ranges should be delivered with the Adaptive Application in a machine readable form, preferably based on the AUTOSAR meta model. This also allows checking whether an additional Adaptive Application can be integrated for a specific Machine. In general, because one should assume a potentially high number of differently configured Machines, e.g. due to an individual selection of Adaptive Applications by the end-user, support for a fully automatic integration process might be

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

user level

non portable, e.g. hardware-dependent user Application

AUTOSAR AP Release 17-03

portable Adaptive Application

reusable platform Application

Standardized description of Application design properties and demands (component model, Service Interfaces, trigger conditions, timing and monitoring assumptions, resources, safety assumptions etc.), range for configuration options.

Same as above plus additional build

Application Manifest, see

Processed Application Manifest, stored in a platform-specific format which is efficiently readable at

The Execution Management uses contents of the Processed Application Manifest to start up and configure each process individually depending on the current Machine

chain information.

[7.1.5](#page-14-1) and [\[2\]](#page-6-5).

Machine startup.

State (see chapter [7.6\)](#page-24-1).

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

An Executable is a software unit which is part of an Application. It has exactly one entry point (main function), see [SWS\_OSI\_01300]. An Application can be

**Process Step Code Output Model Description Output**

Portable, target-independent (assuming agreed on contracts and Service Interfaces are considered) source

Compiled code for delivery into the integration process step, in case the source code shall not be revealed to the integrating organization. Additional target-specific information (e.g. type of microprocessor) is required.

Linked, configured and calibrated binary for deployment onto the target Machine. The binary might contain code which was generated at integra-

**Table 7.1: Executable Lifecycle**

Executables which belong to the same Adaptive Application might need to be deployed to different Machines, e.g. to one high performance Machine and one high

**Remark:** Throughout this document, on execution level the term Application refers to one Executable of this Application, i.e. whenever mechanism on the Machine or contents of the Application Manifest are described, there is no distinction between Application and Executable, because the Application component

— AUTOSAR CONFIDENTIAL —

model is flattened into independent Executables after deployment.

<span id="page-13-0"></span>**7.1.3 Executable**

Development

Delivery

Integration

safety Machine.

14 of 42

implemented in one or more Executables.

code

tion time.

chine.

nary.

Installation Binary installed on the target Ma-

Execution Process started as instance of the bi-

The lifecycle of Executables usually consists of:

<span id="page-14-3"></span>**[SWS\_EM\_00017] Application Processes** d Each Executable instance, i.e. each process, has its own specific set of startup parameters defined by [TPS\_MANI\_01012], [TPS\_MANI\_01013], [TPS\_MANI\_01014], [TPS\_MANI\_01015], [TPS\_MANI\_01059],

**Remark:** In this release of this document it is assumed, that processes are selfcontained, i.e. that they take care of controlling thread creation and scheduling by calling APIs from within the code. Execution Management only starts and terminates the processes and while the processes are running, Execution Management only interacts with the processes by using State Management mechanisms (see [7.6\)](#page-24-1).

The Application Manifest consists of parts of the Application design information which is provided by the application developer in the application description, and additional machine-specific information which is added at integration time. For details on the Application Manifest contents see chapter [7.5.](#page-21-0) A formal specification can

An Application Manifest is created at integration time and deployed onto a Machine together with the Executables it is attached to. It describes in a standardized way the machine-specific configuration of Process properties (startup parameters, re-

Each instance of an Executable binary, i.e. each started process, is individually configurable, with the option to use a different configuration set per Machine State

For deployment, the configuration information of several instances of the same or different Executable binaries can be combined in the same Manifest file, if the instances

The Machine Manifest is also created at integration time for a specific Machine and is deployed like Application Manifests whenever its contents change. The Machine Manifest holds all configuration information which cannot be assigned to a specific Executable, i.e. which is not already covered by an Application Man-

The contents of a Machine Manifest includes the configuration of Machine properties and features (resources, safety, security, services etc.), e.g. available states, resource groups, access right groups, scheduler configuration, SOME/IP configuration,

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[TPS\_MANI\_01017] and [TPS\_MANI\_01041]. c*[\(RS\\_EM\\_00010\)](#page-9-1)*

source group assignment, Service Interfaces, priorities etc.).

<span id="page-14-0"></span>**7.1.4 Process**

<span id="page-14-1"></span>**7.1.5 Application Manifest**

(see [7.6](#page-24-1) and [TPS\_MANI\_01012]).

are started on the same Machine.

<span id="page-14-2"></span>**7.1.6 Machine Manifest**

memory segmentation.

ifest.

15 of 42

be found in [\[2\]](#page-6-5) .

The Application Manifests and the Machine Manifest can be transformed into a platform-specific format (called Processed Manifest), which is efficiently readable at Machine startup. The format transformation can be done either off board at integration time or at deployment time, or on the Machine (by SW Configuration Man-

Execution Management is responsible for all aspects of Adaptive Platform ex-

Execution Management is started as part of the Adaptive Platform startup phase and is responsible for the initialization of the Adaptive Plat-

During execution, Execution Management monitors the Adaptive Platform and, when required, the ordered shutdown of the Adaptive Platform.

The Execution Management determines the set of deployed Applications based on information in the Machine Manifest and Application Manifests and derives an ordering for startup/shutdown based on declared Application dependencies. The dependencies are described in the Application

Depending on the Machine State, deployed Applications are started during Adaptive Platform startup or later, however it is not expected that all will begin active work immediately since many Applications will provide services to other Applications and therefore wait and "listen" for incoming service re-

The Execution Management is **not** responsible for run-time scheduling of Applications since this is the responsibility of the Operating System. However the Execution Management is responsible for initialization / configuration of the OS to enable it to perform the necessary run-time scheduling based on information extracted by the Execution Management from the Machine Manifest and Application Man-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

2. **Application Lifecycle Management** – the Execution Management is responsible for the ordered startup and shutdown of the deployed Applications.

ecution management and Application execution management including:

<span id="page-15-0"></span>**7.1.7 Manifest format**

agement) at installation time.

<span id="page-15-1"></span>**7.2 Execution Management Responsibilities**

1. **Platform Lifecycle Management**

form and deployed Applications.

Manifests, see [TPS\_MANI\_01041].

quests.

ifests.

16 of 42

<span id="page-16-0"></span>**7.3 Platform Lifecycle Management**

stages of the Adaptive Platform including:

<span id="page-16-1"></span>**7.4 Application Lifecycle Management**

*[\(RS\\_EM\\_00009\)](#page-9-2)*

execution.

see [4.1.](#page-7-1)

<span id="page-16-2"></span>**7.4.1 Process States**

<span id="page-16-6"></span>*[\(RS\\_EM\\_00103\)](#page-10-0)*

17 of 42

cated. c*[\(RS\\_EM\\_00103\)](#page-10-0)*

The Execution Management controls the ordered startup and shutdown of the Adaptive Platform. The Platform Lifecycle Management characterize different

**Platform startup** – the Execution Management is started as the "init" process by

the Operating System and then takes over responsibility for subsequent initialization of the Adaptive Platform and deployed Application Executables.

<span id="page-16-3"></span>**[SWS\_EM\_01030] Start of Application execution** d Execution Management shall be solely responsible for initiating execution of Applications. c

Note that [\[SWS\\_EM\\_01030\]](#page-16-3) is exclusive; once the Execution Management is running no other element of Adaptive Platform initiates Application

Watchdog to perform Application monitoring and to "clean-up" should an Application terminate unexpectedly. Note: This functionality is not fully specified,

of the Adaptive Platform based on the dependencies, with the exception that

**Platform monitoring** – the Execution Management works in conjunction with the

**Platform shutdown** – the Execution Management performs the ordered shutdown

already terminated Applications do not represent an error in the order.

From the execution stand point, *Process State* characterize the lifecycle of any Application Executable. Note that each instance (i.e. process) of an Application

<span id="page-16-5"></span>**[SWS\_EM\_01002] Idle Process State** d The **Idle** Process State shall be the Process state prior to creation of the Application's process and resource allocation. c

**[SWS\_EM\_01003] Starting Process State** d The **Starting** Process State shall apply when the Application's process has been created and resources have been allo-

<span id="page-16-7"></span>**[SWS\_EM\_01004] Running Process State** d The **Running** Process State shall apply to an Application's process after it has been scheduled and it has reported

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Executable is independent and therefore has its own *Process State*.

<span id="page-16-4"></span>Running State to the Execution Management. c*[\(RS\\_EM\\_00103\)](#page-10-0)*

**[SWS\_EM\_01005] Terminating Process State** d The **Terminating** Process State shall apply either after an Application's process has received the termination in-

The termination indication uses the ReportApplicationState API (see Sec-

On entering the **Terminating** Process State the Application's process performs persistent storage of the working data, frees all Application's process internal re-

**[SWS\_EM\_01006] Terminated Process State** d The **Terminated** Process State shall apply after the Application's process has been terminated and the process resources have been freed. For that, Execution Management shall observe the exit status of all Applications processes, with the POSIX waitpid() command. From the resource allocation stand point, **Terminated** state is similar to the **Idle** state as there is no process running and no resources are allocated anymore. From the execution stand point, **Terminated** state is different from the **Idle** state since it tells that the Application's process has already been executed and terminated. This is relevant for one shot Applications processes which are supposed to run only once. Once they have reached their **Terminated** state, they shall stay in that state and never go back in any other state. E.g. System Initialization Application's process is supposed

to run only once before any other application execution. c*[\(RS\\_EM\\_00103\)](#page-10-0)*

**Figure 7.2: Process Lifecycle**

<span id="page-17-2"></span>**[SWS\_EM\_01050] Start dependent Application Executables** d The Execution Management shall respect Application Dependencys and start any Application Executables in this list first. In case no dependency is specified between two Application Executables, they should be started in parallel. c*[\(RS\\_EM\\_00100\)](#page-10-1)*

<span id="page-17-3"></span>**[SWS\_EM\_01051] Shutdown Application Executables** d The Execution Management shall respect Application Dependencys and shutdown dependent Application Executables before the Application Executable that was ini-

**[SWS\_EM\_01012] Application Argument Passing** d The Execution Management shall provide argument passing for a [Process](#page-40-0) containing one ore more [ModeDepen-](#page-40-1)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

[dentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDependentStartupConfig](#page-40-2).

dication or after it has decided to terminate. c*[\(RS\\_EM\\_00103,](#page-10-0) [RS\\_EM\\_00011\)](#page-9-3)*

tion [8.2.1.3\)](#page-35-2).

<span id="page-17-4"></span>sources, and exits.

<span id="page-17-0"></span>**7.4.2 Startup and shutdown**

18 of 42

<span id="page-17-1"></span>tially requested to be shutdown. c*[\(RS\\_EM\\_00100\)](#page-10-1)*

At the initiation of startup of a [Process](#page-40-0), the aggregated [StartupOption](#page-41-0)s of the [StartupConfig](#page-41-1) referenced by the [ModeDependentStartupConfig](#page-40-1) shall be passed to the call of the exec-family based POSIX interface to start the [Process](#page-40-0) by

• for arg\_0, the name of the Application Executable shall be passed

[neSimpleForm](#page-39-3): arg\_n = [StartupOption](#page-41-0).[optionArgument](#page-41-3)

**–** for a [StartupOption](#page-41-0) with [StartupOption](#page-41-0).[optionKind](#page-41-2) = [commandLi-](#page-39-3)

**–** for a [StartupOption](#page-41-0) with [StartupOption](#page-41-0).[optionKind](#page-41-2) = [commandLi-](#page-39-4)

**–** for a [StartupOption](#page-41-0) with [StartupOption](#page-41-0).[optionKind](#page-41-2) = [command-](#page-39-5)

∗ When multiplicity of [StartupOption](#page-41-0).[optionArgument](#page-41-3) = 1:

When the Machine is started the OS will be initialized first and then Execution Man-

ters and platform-level Applications of the Adaptive Platform Foundation are then launched by Execution Management. After the Adaptive Platform Foundation is up and running, Execution Management continues to launch Adaptive Applica-

**[SWS\_EM\_01000] Startup order** d The startup order of the platform-level Applications and also the Adaptive Applications are determined by the Execution

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

arg\_n = '-' + [StartupOption](#page-41-0).[optionName](#page-41-4) + ' ' + [StartupOp-](#page-41-0)

arg\_n = '--' + [StartupOption](#page-41-0).[optionName](#page-41-4) + '=' + [StartupOp-](#page-41-0)

∗ When multiplicity of [StartupOption](#page-41-0).[optionArgument](#page-41-3) = 1:

• for each aggregated [StartupOption](#page-41-0), starting with n = 1:

arg\_n = '-' + [StartupOption](#page-41-0).[optionName](#page-41-4)

arg\_n = '--' + [StartupOption](#page-41-0).[optionName](#page-41-4)

the Operating System, with the following behavior:

[tion](#page-41-0).[optionArgument](#page-41-3)

[tion](#page-41-0).[optionArgument](#page-41-3)

agement is launched as one of the OS's initial processes[1](#page-18-2)

[neShortForm](#page-39-4):

∗ otherwise:

[LineLongForm](#page-39-5):

∗ otherwise:

**–** n = n + 1

<span id="page-18-0"></span>**7.4.3 Startup sequence**

<span id="page-18-2"></span><sup>1</sup>Typically the *init* process

c*[\(RS\\_EM\\_00010\)](#page-9-1)*

<span id="page-18-1"></span>tions.

19 of 42

AUTOSAR AP Release 17-03

. Other functional clus-

Management, based on Machine Manifest and Application Manifest infor-

OS boot

OS starts the Execution Management

The Execution Management reads the processed manifests and determines the application startup order based on the dependency description.

Other Adaptive Platform Foundation modules are also started as they are Applications described with Manifests

Processes of Application Executables are instantiated based on the startup order.

<span id="page-19-1"></span>**Figure 7.3: Startup sequence**

The Execution Management provides support to the Adaptive Platform for ordered startup and shutdown of Applications. This ensures that Applications are started before dependent Applications use the services that they provide and, likewise, that Applications are shutdown only when their provided services are no longer required. At development or integration time, the service dependencies need to be mapped to dependencies between the Executable instances which provide or require these services. These dependencies, see [TPS\_MANI\_01041], are configured in the Application Manifests, which is created at integration time based on

In real life, specifying a simple dependency to an Application might not be sufficient to ensure that the depending service is actually provided. Since some Applications shall reach a certain *Application State* to be able to offer their services to other Applications, the dependency information shall also refer to *Application State* of the Application specified as dependency. With that in mind, the dependency information may be represented as a pair like: <Application>.<ApplicationState>.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

For more details regarding the *Application States* refer to Section [7.6.2.](#page-24-3)

The following dependency use-cases have been identified:

mation. c*[\(RS\\_EM\\_00100\)](#page-10-1)* Please see Section [7.5.1.](#page-21-1)

Figure [7.3](#page-19-1) shows the overall startup sequence.

<span id="page-19-0"></span>**7.4.3.1 Application dependency**

20 of 42

information provided by the Application developer.

• In case Application B has a simple dependency on Application A, the *Running Application State* of Application A is specified in the dependency

• In case Application B depends on One-Shot Application A, the *Terminated Application State* of Application A is specified in the dependency section of

Version information within the Application Manifest is required since a consuming Executable and its required services might not be compatible with all versions of the producing Executable and its provided services. An example for the definition of the version information attached to several Executables could be found in Listing

**Listing 7.1: Example for Executable versions**

An example for the definition of the Executable dependency information could be

**Listing 7.2: Example for Executable dependency**

**<EXECUTABLE-REF DEST=**"EXECUTABLE"**>**/Executables/SensorFusion**</EXECUTABLE-**

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVR/ ApplicationStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

— AUTOSAR CONFIDENTIAL —

section of Application's B Application Manifest.

Application's B Application Manifest.

**<SHORT-NAME>**Executables**</SHORT-NAME>**

**<VERSION>**1.0.3**</VERSION>**

**<VERSION>**1.0.4**</VERSION>**

**<VERSION>**1.0.2**</VERSION>**

**<SHORT-NAME>**Diag**</SHORT-NAME> <VERSION>**1.0.0**</VERSION>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

**PROTOTYPE-REF>**

**<MODE-DEPENDENT-STARTUP-CONFIGS> <MODE-DEPENDENT-STARTUP-CONFIG> <EXECUTION-DEPENDENCYS> <EXECUTION-DEPENDENCY> <APPLICATION-MODE-IREF>**

**<SHORT-NAME>**RadarSensorVR**</SHORT-NAME>**

**<SHORT-NAME>**RadarSensorVL**</SHORT-NAME>**

**<SHORT-NAME>**SensorFusion**</SHORT-NAME>**

<span id="page-20-0"></span>[7.1.](#page-20-0)

**<AR-PACKAGE>**

**<ELEMENTS>**

**<EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE> <EXECUTABLE>**

**</EXECUTABLE>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-20-1"></span>found in Listing [7.2](#page-20-1)

**REF>**

**<PROCESS>**

21 of 42

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/RadarSensorVL/ ApplicationStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

**<CONTEXT-MODE-DECLARATION-GROUP-PROTOTYPE-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Processes/Diag/

**<TARGET-MODE-DECLARATION-REF DEST=**"MODE-DECLARATION"**>**/

StartupConfigSet\_AA/SensorFusion\_Startup**</STARTUP-CONFIG-REF>**

**<STARTUP-CONFIG-REF DEST=**"STARTUP-CONFIG"**>**/StartupConfigSets/

The Application Manifest is created at integration time by the system integrator. It contains information provided by the Application developer, which has been adapted to the Machine-specific environment, and additional attributes and other

An Application Manifest includes all information needed for deployment and installation of Application Executables onto an Adaptive Platform and execution of its instances (i.e. processes). The Execution Management is responsible for parsing the content of the Application Manifests to perform integrity checks over the available data, to determine Machine State and startup dependencies, and to configure the Operating System accordingly at startup of the Executable instances.

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

ApplicationStateMachine**</CONTEXT-MODE-DECLARATION-GROUP-**

ModeDeclarationGroups/ApplicationStateMachine/Running**</**

ModeDeclarationGroups/ApplicationStateMachine/Running**</**

**TARGET-MODE-DECLARATION-REF>**

**TARGET-MODE-DECLARATION-REF>**

**TARGET-MODE-DECLARATION-REF>**

**</APPLICATION-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <APPLICATION-MODE-IREF>**

**PROTOTYPE-REF>**

**</APPLICATION-MODE-IREF> </EXECUTION-DEPENDENCY> <EXECUTION-DEPENDENCY> <APPLICATION-MODE-IREF>**

**PROTOTYPE-REF>**

**</APPLICATION-MODE-IREF> </EXECUTION-DEPENDENCY> </EXECUTION-DEPENDENCYS>**

**</MODE-DEPENDENT-STARTUP-CONFIG> </MODE-DEPENDENT-STARTUP-CONFIGS>**

<span id="page-21-0"></span>**7.5 Handling of Application Manifest**

**</PROCESS>**

<span id="page-21-1"></span>**7.5.1 Overview**

model elements.

22 of 42

ModeDeclarationGroups/ApplicationStateMachine/Running**</**

For more information regarding the Application Manifest specification please

To perform its necessary actions, the Execution Management imposes a number of requirements on the content of the Application Manifest. This section serves as

The required dependency information is provided by the Application developer. It is adapted to the specific Machine environment at integration time and made available

The Execution Management parses the information and uses it to build the startup sequence to ensure that the required antecedent Executable instances have reached a certain *Application State* before starting a dependent Executable in-

The set of static arguments required by an Application Executable can either be provided by the Application developer or specified at integration time. The integrator then makes the arguments available in the Application Manifest for use by Execution Management when starting the Application Executable's process.

<span id="page-22-4"></span>**[SWS\_EM\_01013] Machine State** d The Execution Management shall support the execution of specific instances of Application Executables depending on the current Machine State, based on information provided in the Application Mani-

Each instance of an Application Executable is assigned to one or several startup configurations (StartupConfig), which each can define the startup behaviour in one or several Machine States. For details see [\[2\]](#page-6-5). By parsing this information from the Application Manifests, Execution Management can determine which processes need to be launched if a specific Machine State is entered, and which

**[SWS\_EM\_01033] Application start-up configuration** d To enable an Application Executable to be launched in multiple Machine States, Execution Management shall be able to configure the Application start-up on every Machine State change based on information provided in the Application Manifest. c

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

see [\[2\]](#page-6-5).

stance.

a reference for those requirements.

<span id="page-22-0"></span>**7.5.2 Application Dependency**

in the Application Manifest.

<span id="page-22-1"></span>**7.5.3 Application Arguments**

<span id="page-22-2"></span>**7.5.4 Machine State**

fests. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

<span id="page-22-3"></span>startup parameters are valid.

*[\(RS\\_EM\\_00010\)](#page-9-1)*

23 of 42

<span id="page-23-2"></span>**[SWS\_EM\_01014] Scheduling policy** d Execution Management shall support the configuration of the scheduling policy when lauching an instance of an Application Executable, based on information provided by the Application Manifest. c*[\(](#page-9-4)*

For the detailed definitions of these policies, refer to The Open Group Base Specifications Issue 7, IEEE Std 1003.1, 2013 Edition. Note, SCHED\_OTHER shall be treated as non-realtime scheduling policy, and actual behavior of the policy is implementation specific. It must not be assumed that the scheduling behavior is compatible between different Adaptive Platform implementations, except that it is a non-realtime scheduling

• **[SWS\_EM\_01041] Scheduling FIFO** d The Execution Management shall be able to configure FIFO scheduling using policy SCHED\_FIFO. c*[\(RS\\_EM\\_00002\)](#page-9-4)*

<span id="page-23-7"></span>• **[SWS\_EM\_01042] Scheduling Round-Robin** d The Execution Management shall be able to configure round-robin scheduling using policy SCHED\_RR. c

<span id="page-23-8"></span>• **[SWS\_EM\_01043] Scheduling Other** d The Execution Management shall be able to configure non real-time scheduling using policy SCHED\_OTHER. c

<span id="page-23-3"></span>**[SWS\_EM\_01015] Scheduling priority** d Execution Management shall support the configuration of a scheduling priority when lauching an instance of an Application Executable, based on information provided by the Application Manifest. c

The available priority range and actual meaning of the scheduling priority depends on

**[SWS\_EM\_01039] Scheduling priority range for SCHED\_FIFO and SCHED\_RR** d For SCHED\_FIFO ([\[SWS\\_EM\\_01041\]](#page-23-6)) and SCHED\_RR ([\[SWS\\_EM\\_01042\]](#page-23-7)), an integer between 1 (lowest priority) and 32 (highest priority) shall be used. c*[\(RS\\_EM\\_00002\)](#page-9-4)*

<span id="page-23-5"></span>**[SWS\_EM\_01040] Scheduling priority range for SCHED\_OTHER** d For the non realtime policy SCHED\_OTHER ([\[SWS\\_EM\\_01043\]](#page-23-8)) the scheduling priority shall always be

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-23-0"></span>**7.5.5 Scheduling Policy**

<span id="page-23-6"></span>policy in a given implementation.

*[\(RS\\_EM\\_00002\)](#page-9-4)*

*[\(RS\\_EM\\_00002\)](#page-9-4)*

<span id="page-23-1"></span>**7.5.6 Scheduling Priority**

<span id="page-23-4"></span>the selected scheduling policy.

zero. c*[\(RS\\_EM\\_00002\)](#page-9-4)*

24 of 42

*[\(RS\\_EM\\_00002\)](#page-9-4)*

*[RS\\_EM\\_00002\)](#page-9-4)*

<span id="page-24-4"></span>**[SWS\_EM\_01017] Application Binary Name** d The Execution Management shall obtain the name of the Application Executable from the Application Mani-

Machine State Management provides a mechanism to define the state of the operation for an Adaptive Platform. The Application Manifest allows definition in which Machine State the Application Executables have to run (see [\[2\]](#page-6-5)). Machine State Management grants full control over the set of Applications to be executed and ensures that Applications are only executed (and hence resources

The *Application State* characterizes the lifecycle of any instance of an Application Executable. The states are defined by the ApplicationState enumeration (see

**Figure 7.4: Adaptive Application States**

<span id="page-24-5"></span>**[SWS\_EM\_01052] Application State Initializing** d When launched by Execution Management, an Application shall set its state to Initializing (represented by the kInitializing enumeration) prior to commencing its initialization pro-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-24-6"></span>cedure where Application data initialization happens. c*[\(RS\\_EM\\_00103\)](#page-10-0)*

Two different states are relevant for Execution Management:

<span id="page-24-0"></span>**7.5.7 Application Binary Name**

fest. c*[\(RS\\_EM\\_00001\)](#page-9-5)*

<span id="page-24-2"></span>**7.6.1 Overview**

<span id="page-24-1"></span>**7.6 State Management**

allocated) when actually needed.

They are introduced within this chapter.

• Application State

<span id="page-24-3"></span>**7.6.2 Application State**

Section [8.1.1\)](#page-34-2).

25 of 42

• Machine State

**[SWS\_EM\_01053] Application State Running** d Once the initialization is complete, the Application shall switch to the Running state (represented by the kRunning

Note: An Application is expected to perform its main functionality within the code

• The switch from the Running state to Terminating shall be initiated by the POSIX Signal SIGTERM or by any Application internal functionality causing

• On Reception of that Signal, the Application shall switch to the Terminating

• During the Terminating state, Application shall free internally used re-

<span id="page-25-2"></span>**[SWS\_EM\_02031] Application State Reporting** d An Application shall report its state to the Execution Management, using the [Application-](#page-35-6)[StateClient::ReportApplicationState\(\)](#page-35-6) interface. c*[\(RS\\_EM\\_00101,](#page-10-2)*

Machine State defines the current set of running Applications. It is significantly

Each Application declares in its Application Manifest in which Machine

There are several mandatory machine states specified in this document that have to be present on each machine. Additional Machine States can be defined on a machine

Machine State Management is the ability to control the Machine State during the runtime of an Adaptive AUTOSAR ECU. Machine State Management is machine specific and AUTOSAR decided against specifying functionality like the Classic

Therefore, Machine State Management can be implemented in two different ways:

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

state, represented by the kTerminating enumeration value.

• When the Terminating state finishes, the Application shall exit.

enumeration value). c*[\(RS\\_EM\\_00103\)](#page-10-0)*

**[SWS\_EM\_01055] Application State Termination** d

<span id="page-25-3"></span>section of the Running state.

this state change.

sources.

c*[\(RS\\_EM\\_00103\)](#page-10-0)*

*[RS\\_EM\\_00103\)](#page-10-0)*

26 of 42

<span id="page-25-0"></span>**7.6.3 Machine State**

States it has to be active.

influenced by vehicle-wide events and modes.

specific basis and are therefore not standardized.

Platform's BswM for the Adaptive Platform.

<span id="page-25-1"></span>**7.6.3.1 Machine State Management**

• Integrated in the Execution Management

**7.6.3.1.1 Integrated in the Execution Management**

implement it. Therefore a separation is also possible.

27 of 42

**7.6.3.1.2 Separate Machine State Management Application**

and Applications is shown in Figrue [7.5.](#page-26-0)

• As separate Machine State Management Application

nicate, based on IPC mechanisms, with the Execution Management.

When integrated, to request Machine State change, all Applications interested in doing so, are using the MachineStateClient API (see Section [8.2.2\)](#page-36-0) to commu-

An overview of the first Use-Case with the interaction of the Execution Management

<span id="page-26-0"></span>**Figure 7.5: Machine State Management within Execution Management**

The integrated approach has the disadvantage that the Execution Management is increasing in complexity as the algorithm and vendor specific knowledge is needed to

For this use-case, the Execution Management only provides operative mechanisms and interfaces to control the actual set of running Applications. The decision of state changes is fully given to the Application, that uses the MachineStateClient

**[SWS\_EM\_01056] Machine State Management Application** d It is recommended to have one Application within the Adaptive Platform that uses the MachineS-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

<span id="page-26-1"></span>API and is then known as the Machine State Management Application.

tateClient API, and is responsible for the Machine State Management through-

For this use-case, the MachineStateClient API doesn't contain any restrictions of Machine State change requests. This functionality has to be provided by the Machine State Management Application. The Machine State Management is here the central point where all Applications refer to, for retrieving the current and

<span id="page-27-2"></span>**[SWS\_EM\_01057] Machine State Change arbitration** d The Machine State Management Application shall arbitrate all Machine State change requests and request the arbitrated change at the Execution Management via the [MachineState-](#page-37-4)

<span id="page-27-1"></span>**[SWS\_EM\_01027] Rejection of Client Requests** d The Execution Management shall reject requests from any MachineStateClient::Register if there is already a MachineStateClient connected to the Execution Management. c

An overview of the second Use-Case with the interaction of the Machine State Management Application, the Execution Management and Applications is

<span id="page-27-0"></span>**Figure 7.6: Machine State Management Application**

The ara::com interfaces between Applications and the Machine State Management for requesting and retrieving Machine State is not specified and is there-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

out using this API. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

requesting new Machine States.

*[\(RS\\_EM\\_00101\)](#page-10-2)*

shown in Figrue [7.6.](#page-27-0)

fore machine specific.

28 of 42

[Client::SetMachineState\(\)](#page-37-4) API. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

<span id="page-28-2"></span>**[SWS\_EM\_01023] Machine State Startup** d The Startup Machine State shall be the first state to be active after the startup of Execution Management Application. Therefore, a [ModeDeclaration](#page-39-6) for the Startup has to be defined in

<span id="page-28-5"></span>**[SWS\_EM\_01037] Machine State Startup behavior** d The following behavior ap-

[fig](#page-40-1).modeDeclaration that belongs to the Startup Machine State.

• For startup of Applications, the startup requirements of section [7.4](#page-16-1) apply.

• Execution Management shall wait for all started Applications until their

• If that is the case, Execution Management shall notify the MachineState-

• Execution Management shall not change the Machine State by itself until

<span id="page-28-3"></span>**[SWS\_EM\_01024] Machine State Shutdown** d The Shutdown Machine State shall be active after the Shutdown Machine State is requested via the MachineStateClient API. Therefore, a [ModeDeclaration](#page-39-6) for the Shutdown has to be de-

<span id="page-28-4"></span>**[SWS\_EM\_01036] Machine State Shutdown behavior** d The following behavior

• All Applications, including the platform-level Applications, that have a Process State different than Idle or Terminated shall be shutdown.

• For shutdown of Applications, the shutdown requirements of section [7.4](#page-16-1) ap-

• When Process State of all Applications is Idle or Terminated, all Applications shall be started, based on the reference from the Application's [Process](#page-40-0)es to the [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[mod](#page-40-2)[eDependentStartupConfig](#page-40-2) with the instanceRef to the [ModeDeclaration](#page-39-6)

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Client that the Startup Machine State is ready to be changed.

a new state is requested via the MachineStateClient API.

• All platform-level Applications shall be started, based on the reference from the Application's [Process](#page-40-0)es to the [ModeDependentStartup-](#page-40-1)[Config](#page-40-1) in the role [Process](#page-40-0).[modeDependentStartupConfig](#page-40-2) with the instanceRef to the [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupCon-](#page-40-1)

<span id="page-28-0"></span>**7.6.3.2 Startup**

c*[\(RS\\_EM\\_00101\)](#page-10-2)*

<span id="page-28-1"></span>**7.6.3.3 Shutdown**

ply.

29 of 42

the Machine Manifest. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

Application State Running is reported.

fined in the Machine Manifest. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

apply for the Shutdown Machine State:

ply for the Startup Machine State:

in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that belongs

<span id="page-29-3"></span>**[SWS\_EM\_01058] Shutdown of the Operating System** d There shall be at least one Application consisting of at least one [Process](#page-40-0) that has a [ModeDepen](#page-40-1)[dentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDependentStartupConfig](#page-40-2) with the instanceRef to the [ModeDeclaration](#page-39-6) in the role [ModeDependentStartup-](#page-40-1)[Config](#page-40-1).modeDeclaration that belongs to the Shutdown Machine State. This Application shall contain the actual mechanism(s) to initiate shutdown of the Oper-

<span id="page-29-1"></span>**[SWS\_EM\_01025] Machine State Restart** d The Restart Machine State shall be active after the Restart Machine State is requested via the MachineStateClient API. Therefore, a [ModeDeclaration](#page-39-6) for the Restart has to be de-

<span id="page-29-2"></span>**[SWS\_EM\_01035] Machine State Restart behavior** d The following behavior ap-

• All Applications, including the platform-level Applications, that have a Process State different than Idle or Terminated shall be shutdown.

• For shutdown of Applications, the shutdown requirements of Section [7.4](#page-16-1) ap-

• When Process State of all Applications is Idle or Terminated, all Applications shall be started, based on the reference from the Application's [Process](#page-40-0)es to the [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[mod](#page-40-2)[eDependentStartupConfig](#page-40-2) with the instanceRef to the [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that belongs

**[SWS\_EM\_01059] Restart of the Operating System** d There shall be at least one Application consisting of at least one [Process](#page-40-0) that has a [ModeDepen](#page-40-1)[dentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDependentStartupConfig](#page-40-2) with the instanceRef to the [ModeDeclaration](#page-39-6) in the role [ModeDependentStartup-](#page-40-1)[Config](#page-40-1).modeDeclaration that belongs to the Restart Machine State. This Application shall contain the actual mechanism(s) to initiate restart of the Operat-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

to the Shutdown Machine State.

fined in the Machine Manifest. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

plies for the Restart Machine State:

to the Restart Machine State.

c*[\(RS\\_EM\\_00101\)](#page-10-2)*

<span id="page-29-0"></span>**7.6.3.4 Restart**

ply.

<span id="page-29-4"></span>c*[\(RS\\_EM\\_00101\)](#page-10-2)*

30 of 42

ing System. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

ating System. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

<span id="page-30-1"></span>**[SWS\_EM\_01026] Machine State change** d A request of a Machine State change at the Execution Management via the ApplicationState-Client::SetMachineState() API shall lead to a state transition and hereof a state change to the requested Machine State in the Execution Management. c*[\(](#page-10-2)*

**[SWS\_EM\_01060] Machine State change behavior** d The following behavior applies for the transition of a current Machine State (referred to as *CurrentState*) to a

1. For each Application: For each Executable of that Application, that has

• exactly one aggregation from the Executable's [Process](#page-40-0) containing a [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDepen](#page-40-2)[dentStartupConfig](#page-40-2) with an instanceRef to a [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that belongs

• no existing aggregation from the Executable's [Process](#page-40-0) containing a [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDepen](#page-40-2)[dentStartupConfig](#page-40-2) with an instanceRef to a [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that belongs

• exactly one aggregation from the Executable's [Process](#page-40-0) containing a [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDepen](#page-40-2)[dentStartupConfig](#page-40-2) with an instanceRef to the [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that be-

• exactly one aggregation from the Executable's [Process](#page-40-0) containing a [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDepen](#page-40-2)[dentStartupConfig](#page-40-2) with an instanceRef to a [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that belongs

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

• a Process State different than [Idle or Terminated]

requested Machine State (referred to as *RequestedState*):

to the *CurrentState*

to the *RequestedState*

longs to the *CurrentState*

to the *RequestedState*

and

and

and

and

31 of 42

] or [

<span id="page-30-0"></span>**7.6.3.5 State Change**

<span id="page-30-2"></span>*[RS\\_EM\\_00101\)](#page-10-2)*

[

• different aggregated [StartupOption](#page-41-0)s in the role [StartupConfig](#page-41-1).[star](#page-41-5)[tupOption](#page-41-5), referenced by the [ModeDependentStartupConfig](#page-40-1)s in the

**–** with an instanceRef to the [ModeDeclaration](#page-39-6) in the role [ModeDepen](#page-40-1)[dentStartupConfig](#page-40-1).modeDeclaration that belongs to the *Cur-*

**–** and with an instanceRef to the [ModeDeclaration](#page-39-6) in the role [Mod](#page-40-1)[eDependentStartupConfig](#page-40-1).modeDeclaration that belongs to the

the Executable shall be shutdown. For shutdown the requirements of section

2. Wait until Process State of all affected Processes is Idle or Terminated.

3. For each Application: For each Executable of that Application, that has

• no existing aggregation from the Executable's [Process](#page-40-0) containing a [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDepen](#page-40-2)[dentStartupConfig](#page-40-2) with an instanceRef to a [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that belongs

• exactly one aggregation from the Executable's [Process](#page-40-0) containing a [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDepen](#page-40-2)[dentStartupConfig](#page-40-2) with an instanceRef to a [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that belongs

• exactly one aggregation from the Executable's [Process](#page-40-0) containing a [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDepen](#page-40-2)[dentStartupConfig](#page-40-2) with an instanceRef to the [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that be-

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

role [ModeDependentStartupConfig](#page-40-1).[startupConfig](#page-40-3)

*rentState*

*RequestedState*.

to the *CurrentState*

to the *RequestedState*

longs to the *CurrentState*

• a Process State that is [Idle or Terminated]

and

],

[

[7.4](#page-16-1) apply.

and

and

and

] or [

32 of 42

• exactly one aggregation from the Executable's [Process](#page-40-0) containing a [ModeDependentStartupConfig](#page-40-1) in the role [Process](#page-40-0).[modeDepen](#page-40-2)[dentStartupConfig](#page-40-2) with an instanceRef to a [ModeDeclaration](#page-39-6) in the role [ModeDependentStartupConfig](#page-40-1).modeDeclaration that belongs

• different aggregated [StartupOption](#page-41-0)s in the role [StartupConfig](#page-41-1).[star](#page-41-5)[tupOption](#page-41-5), referenced by the [ModeDependentStartupConfig](#page-40-1)s in the

**–** with an instanceRef to the [ModeDeclaration](#page-39-6) in the role [ModeDepen](#page-40-1)[dentStartupConfig](#page-40-1).modeDeclaration that belongs to the *Cur-*

**–** and with an instanceRef to the [ModeDeclaration](#page-39-6) in the role [Mod](#page-40-1)[eDependentStartupConfig](#page-40-1).modeDeclaration that belongs to the

the Executable shall be started. For startup the requirements of section [7.4](#page-16-1)

5. When Machine State change is originated by the MachineStateClient API, a confirmation of the change shall be sent to the ApplicationState-

<span id="page-32-0"></span>**[SWS\_EM\_01028] GetMachineState API** d The Execution Management shall provide the interface [MachineStateClient::GetMachineState\(\)](#page-37-5) to retrieve the

<span id="page-32-1"></span>**[SWS\_EM\_01029] SetMachineState API** d The Execution Management shall provide the interface [MachineStateClient::SetMachineState\(\)](#page-37-4) to request a

<span id="page-32-2"></span>**[SWS\_EM\_01034] Deny SetMachineState API Request** d The Execution Management shall deny Machine State change requests, that are received before confirmation of the previous Machine State change. If a request is denied, Execution Management shall return an error code to the requester (see [8.1.2\)](#page-34-3). c*[\(RS\\_EM\\_00101\)](#page-10-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

4. Wait until Process State of all affected Processes is Running.

role [ModeDependentStartupConfig](#page-40-1).[startupConfig](#page-40-3)

to the *RequestedState*

*rentState*

*RequestedState*.

current Machine State. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

change to a new Machine State. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

and

],

apply.

Client.

c*[\(RS\\_EM\\_00101\)](#page-10-2)*

33 of 42

and

**Figure 7.7: Adaptive Platform - Lifecycle**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

34 of 42

<span id="page-34-0"></span>**8 API specification**

};

<span id="page-34-3"></span>**8.1.2 StateError**

**Header file:** application\_state\_client.hpp

kSuccess, kInvalidState, kInvalidRequest

kTimeout

<span id="page-34-5"></span>**8.2.1 ApplicationStateClient class**

<span id="page-34-8"></span>state to the Execution Management.

}; **Header file:** state\_error.hpp

<span id="page-34-4"></span>**8.2 Class definitions**

35 of 42

*Name:* **[SWS\_EM\_02000]** dApplicationStatec*[\(RS\\_EM\\_00103\)](#page-10-0)*

*Syntax:* enum class ApplicationState : uint8\_t {

*Description:* Defines the states of an Application (see [7.6.2\)](#page-24-3).

*Name:* **[SWS\_EM\_02005]** dStateErrorc*[\(RS\\_EM\\_00101\)](#page-10-2)*

*Range:* kSuccess 0 --

*Type:* Scoped Enumeration of uint8\_t

*Syntax:* enum class StateError : uint8\_t {

*Description:* Defines the error codes for Machine State operations.

application\_state\_client.hpp header file. c*[\(RS\\_EM\\_00103\)](#page-10-0)*

*Range:* kInitializing 0 --

<span id="page-34-7"></span>kRunning 1 - kShuttingdown 2 --

**Table 8.1: ApplicationState**

<span id="page-34-6"></span>kInvalidState 1 - kInvalidRequest 2 - kTimeout 3 --

**Table 8.2: StateError**

The Application State API provides the functionality for an Application to report its

**[SWS\_EM\_02001]** d The ApplicationStateClient class shall be defined in the

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

*Type:* Scoped Enumeration of uint8\_t

kInitializing, kRunning, kShuttingdown

<span id="page-34-1"></span>**8.1 Type definitions**

<span id="page-34-2"></span>**8.1.1 ApplicationState**

<span id="page-35-0"></span>**8.2.1.1 ApplicationStateClient::ApplicationStateClient**

<span id="page-35-5"></span>*Syntax:* ApplicationStateClient();

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

*Service name:* **[SWS\_EM\_02030]** dApplicationStateClient Constructorc*[\(RS\\_EM\\_00103\)](#page-10-0)*

**Exceptions:** OpenPipeException In case the underlying POSIX FIFO open() operation fails. *Description:* Creates an instance of ApplicationStateClient which opens the Execu-

<span id="page-35-3"></span>**Table 8.3: ApplicationStateClient Constructor**

*Service name:* **[SWS\_EM\_02002]** dApplicationStateClient Destructorc*[\(RS\\_EM\\_00103\)](#page-10-0)*

*Description:* ~ApplicationStateClient deletes the ApplicationStateClient instance.

**Table 8.4: ApplicationStateClient Destructor**

*Service name:* **[SWS\_EM\_02003]** dApplicationStateClient::ReportApplicationStatec

*Description:* Interface for an Application to report the state to Execution Man-

POSIX FIFO) to the Execution Management.

**Table 8.5: ApplicationStateClient::ReportApplicationState**

— AUTOSAR CONFIDENTIAL —

agement. It sends the state value via underlying IPC mechanism (e.g.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

stance of this class to report its state.

<span id="page-35-1"></span>**8.2.1.2 ApplicationStateClient::~ApplicationStateClient**

<span id="page-35-2"></span>**8.2.1.3 ApplicationStateClient::ReportApplicationState**

*[\(RS\\_EM\\_00103\)](#page-10-0) Syntax:* void ReportApplicationState(

);

**Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

36 of 42

<span id="page-35-6"></span><span id="page-35-4"></span>ApplicationState state

**Parameters (in):** state Value of the Applications state

*Syntax:* ~ApplicationStateClient();

tion Management's communication channel (e.g. POSIX FIFO available under: "/usr/run/execution-manager/appstate-server-fifo") for reporting the application state. Each Application shall create an in-

The MachineStateClient class provides the functionality for an Application to request a Machine State switch or to retrieve the current Machine State to/from

The Application responsible for managing and controlling the states, Machine State Management has to instantiate this class. The Execution Management al-

**[SWS\_EM\_02006]** d The MachineStateClient class shall be defined in the

*Service name:* **[SWS\_EM\_02007]** dMachineStateClient Constructorc*[\(RS\\_EM\\_00101\)](#page-10-2)*

**Parameters (in):** path Path to the platform-wide known communication channel.

**Exceptions:** OpenPipeException In case the underlying POSIX FIFO open() operation fails. *Description:* Creates an instance of MachineStateClient which opens the Execution

<span id="page-36-6"></span>**Table 8.6: MachineStateClient Constructor**

*Service name:* **[SWS\_EM\_02008]** dMachineStateClient Destructorc*[\(RS\\_EM\\_00101\)](#page-10-2)*

*Description:* ~MachineStateClient deletes the MachineStateClient instance.

*Service name:* **[SWS\_EM\_02009]** dMachineStateClient::Registerc*[\(RS\\_EM\\_00101\)](#page-10-2)*

<span id="page-36-7"></span>**Table 8.7: MachineStateClient Destructor**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Management's communication channel (e.g. POSIX FIFO available under: "/usr/run/execution-manager/machinestate-server-fifo") for retrieving or requesting Machine States from/to Execution Management.

<span id="page-36-4"></span>lows only one client to be registered (See [\[SWS\\_EM\\_01027\]](#page-27-1)).

machine\_state\_client.hpp header file. c*[\(RS\\_EM\\_00101\)](#page-10-2)*

<span id="page-36-5"></span>std::string path

<span id="page-36-1"></span>**8.2.2.1 MachineStateClient::MachineStateClient**

<span id="page-36-2"></span>**8.2.2.2 MachineStateClient::~MachineStateClient**

*Syntax:* ~MachineStateClient();

*Syntax:* MachineStateClient(

);

<span id="page-36-0"></span>**8.2.2 MachineStateClient class**

Execution Management.

**Parameters (inout):** None **Parameters (out):** None **Return value:** None

**Parameters (in):** None **Parameters (inout):** None **Parameters (out):** None **Return value:** None **Exceptions:** None

37 of 42

<span id="page-36-3"></span>**8.2.2.3 MachineStateClient::Register**

*Syntax:* StateError Register(

);

<span id="page-37-0"></span>**8.2.2.4 MachineStateClient::GetMachineState**

);

<span id="page-37-1"></span>**8.2.2.5 MachineStateClient::SetMachineState**

);

*[\(RS\\_EM\\_00101\)](#page-10-2) Syntax:* StateError SetMachineState(

> <span id="page-37-4"></span><span id="page-37-3"></span>std::string state, uint32\_t timeout

*[\(RS\\_EM\\_00101\)](#page-10-2) Syntax:* StateError GetMachineState(

> <span id="page-37-5"></span><span id="page-37-2"></span>uint32\_t timeout, std::string &state

**Return value:** kSuccess Retrieval operation succeeded.

FIFO) of Execution Management.

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

**Parameters (inout):** None

**Exceptions:** None

38 of 42

std::string app\_name, uint32\_t timeout

**Parameters (in):** app\_name Name of the Application to be registered to Ex-

**Return value:** kSuccess Registration to Execution Management suc-

*Description:* Register the MachineStateClient to the Execution Management. That

**Table 8.8: MachineStateClient::Register**

*Service name:* **[SWS\_EM\_02014]** dMachineStateClient::GetMachineStatec

**Parameters (in):** timeout Time to wait in milliseconds to get the required in-

**Parameters (out):** state String containing the current Machine State.

ment.

*Description:* Retrieve the current Machine State from the Execution Manage-

**Table 8.9: MachineStateClient::GetMachineState**

*Service name:* **[SWS\_EM\_02019]** dMachineStateClient::SetMachineStatec

**Parameters (in):** state String containing the requested Machine State.

— AUTOSAR CONFIDENTIAL —

is done by the Machine State Manager Application.

ecution Management timeout Time to wait in milliseconds to get the confirmation

ceeded and confirmed. kTimeout No registration confirmation received from Execution Management.

of registration from Execution Management.

formation back from Execution Management.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

Empty string if return value is kTimeout.

kTimeout No answer received from Execution Manage-

ment. It sends a request over the corresponding IPC channel (e.g POSIX

change confirmation back form Execution Man-

timeout Time to wait in milliseconds to get Machine State

kTimeout No confirmation received from Execution Man-

kInvalidRequest Request cannot be fulfilled as it was received before

the corresponding IPC channel (e.g POSIX FIFO) of Execution Management for changing the current Machine State. The method re-

turns after Machine State change is confirmed, or on timeout.

confirmation of the previous change.

agement.

agement.

**Return value:** kSuccess Machine State change operation succeeded.

kInvalidState Invalid state provided.

*Description:* Requests a new Machine State at the Execution Management via

**Table 8.10: MachineStateClient::SetMachineState**

— AUTOSAR CONFIDENTIAL —

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Parameters (inout):** None **Parameters (out):** None

**Exceptions:** None

39 of 42

<span id="page-39-0"></span>**A Not applicable requirements**

*[RS\\_EM\\_00051,](#page-10-4) [RS\\_EM\\_00052\)](#page-10-5)*

<span id="page-39-1"></span>**B Mentioned Class Tables**

*Enumeration* **CommandLineOptionKindEnum**

<span id="page-39-7"></span>command line.

*Literal Description*

*Class* **ModeDeclaration**

in the meta-model.

*Attribute Type Mul. Kind Note*

<span id="page-39-5"></span>command LineLong Form

<span id="page-39-4"></span>command LineShort Form

<span id="page-39-3"></span>command LineSimple Form

40 of 42

**Tags:** atp.Status=draft

<span id="page-39-2"></span>**[SWS\_EM\_99999]** d These requirements are not applicable as they are not within the scope of the 2017-03 release. c*[\(RS\\_EM\\_00003,](#page-9-6) [RS\\_EM\\_00004,](#page-9-7) [RS\\_EM\\_00005,](#page-9-8) [RS\\_EM\\_00006,](#page-9-9) [RS\\_EM\\_00007,](#page-9-10) [RS\\_EM\\_00008,](#page-9-11) [RS\\_EM\\_00013,](#page-9-12) [RS\\_EM\\_00050,](#page-10-3)*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This enum defines the different styles how the command line option appear in the

<span id="page-39-6"></span>**Table B.1: CommandLineOptionKindEnum**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined

value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

**Table B.2: ModeDeclaration**

— AUTOSAR CONFIDENTIAL —

In this case the command line option does not have any formal structure. Just the

ModeDeclaration.

generating the source code representation of this

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

Long form of command line option.

Short form of command line option.

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

value is passed to the program.

**Tags:** atp.EnumerationValue=2

MultilanguageReferrable, Referrable

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Identifiable,

<span id="page-40-1"></span>\* aggr This attribute defines that all processes that are

launched and shall reach a certain

\* iref This represent the applicable modeDeclaration.

0..1 aggr Set of ApplicationStates (Modes) that are defined

for the process.

process.

**Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

\* aggr Applicable startup configurations.

**Tags:** atp.Status=draft

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[StartupConfig](#page-41-1) 1 ref Reference to a reusable startup configuration with startup parameters.

referenced via the ExecutionDependency shall be

ApplicationState before the referencing process is

*Class* **ModeDependentStartupConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

Referrable, PackageableElement, Referrable

*Attribute Type Mul. Kind Note*

ModeDeclaratio nGroupPrototyp

[ModeDependen](#page-40-1) [tStartupConfig](#page-40-1)

e

collection of machine states.

**Tags:** atp.Status=draft

ExecutionDepe

[ModeDeclaratio](#page-39-6)

ndency

[n](#page-39-6)

*Class* **Process**

*Attribute Type Mul. Kind Note*

*Base* ARObject

executionD ependency

machineM ode

<span id="page-40-3"></span>startupCon

application ModeMach

<span id="page-40-2"></span>modeDepe ndentStart upConfig

41 of 42

ine

fig

*Note* This meta-class defines the startup configuration for the process depending on a

started.

<span id="page-40-0"></span>**Table B.3: ModeDependentStartupConfig**

*Note* This meta-class provides information required to execute the referenced executable.

*Base* ARElement, ARObject, AtpClassifier, CollectableElement, Identifiable, Multilanguage

executable Executable 0..1 ref Reference to executable that is executed in the

**Table B.4: Process**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft; atp.recommendedPackage=Processes

*Class* **StartupConfig**

*Class* **StartupOption**

*Base* ARObject

<span id="page-41-2"></span>optionKind [CommandLineO](#page-39-7)

<span id="page-41-3"></span>optionArgu ment

<span id="page-41-4"></span>optionNam

e

42 of 42

resourceGr

scheduling Policy

scheduling Priority

<span id="page-41-5"></span>startupOpti

oup

on

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Process

*Base* ARObject, Identifiable, MultilanguageReferrable, Referrable

<span id="page-41-1"></span>**Tags:** atp.Status=draft

SchedulingPolic yKindEnum

optional argument.

[ptionKindEnum](#page-39-7)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents a reusable startup configuration for processes..

[StartupOption](#page-41-0) \* aggr Applicable startup options

<span id="page-41-0"></span>**Table B.5: StartupConfig**

*Note* This meta-class represents a single startup option consisting of option name and an

String 0..1 attr This attribute defines option value.

String 0..1 attr This attribute defines option name.

**Table B.6: StartupOption**

— AUTOSAR CONFIDENTIAL —

ResourceGroup \* ref Reference to applicable resource groups.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

scheduling policy.

Integer 0..1 attr This is the scheduling priority requested by the application itself.

0..1 attr This attribute represents the ability to define the

1 attr This attribute specifies the style how the command line options appear in the command line.

Document ID 721: AUTOSAR\_SWS\_ExecutionManagement