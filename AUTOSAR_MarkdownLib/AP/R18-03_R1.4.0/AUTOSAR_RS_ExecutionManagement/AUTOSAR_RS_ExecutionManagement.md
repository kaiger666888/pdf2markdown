• Removed: RS\_EM\_00006,

RS\_EM\_00007 and RS\_EM\_00012 • Minor changes and document clean

• Minor changes, document clean up

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**Document Title** Requirements on Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 720

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 17

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

up

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 17

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 Acronyms and abbreviations](#page-5-0) 6

[3 Requirements Tracing](#page-6-0) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Functional overview](#page-9-0) 10

[6 Requirements specification](#page-10-0) 11

[7 References](#page-16-0) 17

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[6.1 Startup and Shutdown of Applications](#page-10-1) . . . . . . . . . . . . . . . . . . 11 [6.2 Execution](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.3 State Management](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.4 Support for Diagnostics](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Known Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Document Conventions](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 17

<span id="page-3-0"></span>**1 Scope of this document**

police applications platform wide.

4 of 17

This document specifies requirements of the AUTOSAR Adaptive Platform on the Execution Management. The motivation is to provide a standardized way to start, stop and

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-4-0"></span>**1.1 Document Conventions**

([\[1\]](#page-16-1)).

5 of 17

Traceability ([\[1\]](#page-16-1)).

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

**Term Description**

<span id="page-5-1"></span>Execution Management

<span id="page-5-2"></span>State Management

<span id="page-5-3"></span>Machine State

6 of 17

<span id="page-5-4"></span>Function Group State

All technical terms used throughout this document – except the ones listed here – can be found in the official [\[2,](#page-16-2) AUTOSAR glossary] or [\[3,](#page-16-3) TPS Manifest Specification].

Process A process is a loaded instance of an Executable to be executed

<span id="page-5-5"></span>Execution Dependency Dependencies between Executable instances can be config-

ured to define a sequence for starting and terminating them.

The element of the Adaptive Platform responsible for the ordered startup and shutdown of the Adaptive Platform and

The element of the [Execution Management](#page-5-1) defining modes of operation for Adaptive Platform. It allows flexible definition of functions which are active on the platform at any given time. Architecture and functionality of State Management are still under dicussion. State Management will be covered by a new functional

The element of the [State Management](#page-5-2) which characterize the current status of the machine. It defines a set of active Applications for any certain situation. The set of [Machine](#page-5-3) [States](#page-5-3) is machine specific and it will be deployed in the Machine Manifest. [Machine States](#page-5-3) are mainly used to control machine lifecycle (startup/shut-down/restart) and platform-

The element of [State Management](#page-5-2) that characterizes the current status of a set of (functionally coherent) user-level Applications. The set of Function Groups and their [Function](#page-5-4) [Group States](#page-5-4) is machine specific and are deployed as part of

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

are reproducible, assuming a given initial internal state.

on a Machine.

the Applications.

cluster in a later release.

the Machine Manifest. Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

**Table 2.1: Technical Terms**

— AUTOSAR CONFIDENTIAL —

level processes.

a given deadline.

Full Determinism Combination of Time and Data Determinism.

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00010\]](#page-11-1)

[\[RS\\_EM\\_00002\]](#page-10-2) [\[RS\\_EM\\_00004\]](#page-10-3) [\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00008\]](#page-11-2) [\[RS\\_EM\\_00009\]](#page-11-3) [\[RS\\_EM\\_00013\]](#page-12-2)

[\[RS\\_EM\\_00002\]](#page-10-2) [\[RS\\_EM\\_00003\]](#page-10-4) [\[RS\\_EM\\_00009\]](#page-11-3) [\[RS\\_EM\\_00010\]](#page-11-1) [\[RS\\_EM\\_00100\]](#page-12-1) [\[RS\\_EM\\_00103\]](#page-14-2)

[\[RS\\_EM\\_00008\]](#page-11-2) [\[RS\\_EM\\_00051\]](#page-13-1) [\[RS\\_EM\\_00052\]](#page-13-2) [\[RS\\_EM\\_00103\]](#page-14-2)

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00008\]](#page-11-2) [\[RS\\_EM\\_00010\]](#page-11-1) [\[RS\\_EM\\_00103\]](#page-14-2)

[\[RS\\_EM\\_00003\]](#page-10-4) [\[RS\\_EM\\_00004\]](#page-10-3)

[\[RS\\_EM\\_00002\]](#page-10-2) [\[RS\\_EM\\_00008\]](#page-11-2)

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00052\]](#page-13-2)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[\[RS\\_EM\\_00100\]](#page-12-1)

[\[RS\\_EM\\_00053\]](#page-14-1)

[\[RS\\_EM\\_00009\]](#page-11-3)

[\[RS\\_EM\\_00013\]](#page-12-2)

[\[RS\\_EM\\_00051\]](#page-13-1)

[\[RS\\_EM\\_00002\]](#page-10-2)

[\[RS\\_EM\\_00110\]](#page-15-1)

[\[RS\\_EM\\_00100\]](#page-12-1)

<span id="page-6-0"></span>**3 Requirements Tracing**

<span id="page-6-7"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

platforms

systems.

systems.

control flows.

Applications

<span id="page-6-3"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means

foundation

<span id="page-6-6"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure access to ECU

<span id="page-6-4"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

<span id="page-6-9"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

7 of 17

analysis

<span id="page-6-15"></span>**[RS\_Main\_00260]** AUTOSAR shall provide

<span id="page-6-8"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-6-1"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-6-11"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-6-13"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a

<span id="page-6-2"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-6-10"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-6-14"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

The following tables reference the requirements specified in [\[4\]](#page-16-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-6-12"></span>**Requirement Description Satisfied by [RS\_EM\_NA]** No description [\[RS\\_EM\\_00011\]](#page-12-0)

> software platform for high performance computing

development of safety related

development of reliable systems

software platform to support the development of highly available

Execution Management for running multiple applications

Execution Framework towards applications to implement concurrent application internal

standardized software interface for communication between

to describe a component model

possibility to extend the software

for Application Software

with new SWCs without recompiling the platform

diagnostics means during runtime, for production and

to specify system development

continuous timing requirement

<span id="page-6-5"></span>**[RS\_Main\_00330]** No description [\[RS\\_EM\\_00002\]](#page-10-2) [\[RS\\_EM\\_00009\]](#page-11-3)

— AUTOSAR CONFIDENTIAL —

services purposes

[\[RS\\_EM\\_00050\]](#page-13-3) [\[RS\\_EM\\_00100\]](#page-12-1) [\[RS\\_EM\\_00101\]](#page-14-3) [\[RS\\_EM\\_00103\]](#page-14-2)

[\[RS\\_EM\\_00008\]](#page-11-2) [\[RS\\_EM\\_00010\]](#page-11-1)

[\[RS\\_EM\\_00003\]](#page-10-4) [\[RS\\_EM\\_00004\]](#page-10-3)

[\[RS\\_EM\\_00053\]](#page-14-1)

**Requirement Description Satisfied by**

methods to organize mode management on Application, ECU and System level

development of secure systems

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

redundancy concepts

<span id="page-7-2"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

<span id="page-7-1"></span>**[RS\_Main\_00501]** AUTOSAR shall support

8 of 17

<span id="page-7-0"></span>**[RS\_Main\_00514]** AUTOSAR shall support the

<span id="page-8-0"></span>**4 Constraints and assumptions**

This chapter lists known limitations of [Execution Management](#page-5-1) in terms of unimplemented requirements with the intent to provide an indication how [Execution Man](#page-5-1)[agement](#page-5-1) within the context of the Adaptive Platform will evolve in future releases.

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

• [\[RS\\_EM\\_00003\]](#page-10-4) – Application integrity management.

• [\[RS\\_EM\\_00050\]](#page-13-3) – System-wide coordination

• [\[RS\\_EM\\_00051\]](#page-13-1) – External trigger conditions

inclusion in a future release of this document.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

9 of 17

• [\[RS\\_EM\\_00110\]](#page-15-1) – Provision of last reset cause

• [\[RS\\_EM\\_00004\]](#page-10-3) – Application authentication and authorization.

<span id="page-8-1"></span>**4.1 Known Limitations**

sidered in this release:

The AUTOSAR Adaptive Platform provides services to influence the lifecycle of Applications based on configuration. This document therefore includes requirements that determine the facilities provided by [Execution Management](#page-5-1) to affect the machine-wide startup, shutdown and restart of an Application based on configura-

[Execution Management](#page-5-1) is responsible for all aspects of platform lifecycle manage-

• Required process hierarchy of started services, e.g., init and its child process.

• Provision of process isolation with each instance of an Executable managed

**–** Loading Executable based on a defined [Execution Dependency](#page-5-5).

**–** description and semantics of access control in manifest files

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**–** Conditions for the execution of Applications

**–** Specific requirements until starting an Executable main function (i.e. entry

**–** [Execution Management](#page-5-1) is the initial ("boot") process of the operating sys-

**–** after booting. The boot process in this case corresponds to machine init

<span id="page-9-0"></span>**5 Functional overview**

ment and application lifecycle management, including:

• Startup and shutdown of Applications.

• Privileges and use of access control

• Machine startup and shutdown.

tem.

process.

as a single process.

point)

• State management

10 of 17

tion.

<span id="page-10-0"></span>**6 Requirements specification**

**cution of each Executable instance** d

<span id="page-10-1"></span>**6.1 Startup and Shutdown of Applications**

Application Manifest. *Rationale:* Isolation of Executable instances from each other.

**tegrity of Executables at startup of Executable.** d

c*[\(RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00170,](#page-6-6) [RS\\_Main\\_00514\)](#page-7-0)*

**authorization of Executables at startup of Executable** d

*Rationale:* Different access rights for different Executables.

*Use Case:* Safety and security related Applications require isolation.

has been subject to intentional tampering.

*Rationale:* Executable of an Application could get changed after installation.

the Application) is to be used by the Executable.

given access and user rights to required resources.

<span id="page-10-3"></span>**[RS\_EM\_00004] [Execution Management](#page-5-1) shall support the authentication and**

— AUTOSAR CONFIDENTIAL —

ager's functionality.

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00330\)](#page-6-5)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting*

11 of 17

*Type:* draft

*Dependencies:* –

*Use Case:* Security

*Type:* draft

*Dependencies:* –

*Material:* –

*Use Case:* Security

*Description:*

*Supporting*

This chapter describes all requirements driving the work to define the execution man-

<span id="page-10-2"></span>**[RS\_EM\_00002] [Execution Management](#page-5-1) shall set-up one process for the exe-**

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00080,](#page-6-3) [RS\\_Main\\_00320,](#page-6-4)*

<span id="page-10-4"></span>**[RS\_EM\_00003] [Execution Management](#page-5-1) shall support the checking of the in-**

Before executing the Executable, [Execution Management](#page-5-1) shall check whether the Executable has been corrupted, was accidentally changed or

Note: It is still to be decided if external stored data (outside the Executable of

Before executing the Executable, [Execution Management](#page-5-1) shall validate the authenticity of the Executable and check whether the Executable is

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

For each instance of an Executable, [Execution Management](#page-5-1) shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00170,](#page-6-6) [RS\\_Main\\_00514\)](#page-7-0)*

*Rationale:* Real-time guarantees shall be defined

**cutable threads to a specified set of processor cores.** d

other Executables.

properties.

ulimit.

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00501\)](#page-7-1)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Supporting*

*Rationale:*

*Supporting*

**ecutables** d

12 of 17

*Description:*

*Supporting*

**resource budgets for Executable and groups of Executables** d

<span id="page-11-0"></span>**[RS\_EM\_00005] [Execution Management](#page-5-1) shall support the configuration of OS**

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

<span id="page-11-2"></span>**[RS\_EM\_00008] [Execution Management](#page-5-1) shall support the binding of Exe-**

*Description:* [Execution Management](#page-5-1) shall allow the binding of threads to specific set of

*Use Case:* Assign two parallel threads to two processor cores to achieve true parallelism.

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00050,](#page-6-10) [RS\\_Main\\_00106,](#page-6-8) [RS\\_Main\\_00320,](#page-6-4)*

*Description:* [Execution Management](#page-5-1) shall prevent Executables from directly starting

<span id="page-11-1"></span>**[RS\_EM\_00010] [Execution Management](#page-5-1) shall support multiple instances of Ex-**

— AUTOSAR CONFIDENTIAL —

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

<span id="page-11-3"></span>**[RS\_EM\_00009] Only [Execution Management](#page-5-1) shall start Executables** d

[Management](#page-5-1) shall start Executable instances.

*Use Case:* Segregation between applications with different safety and/or security

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00011,](#page-6-11) [RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00330\)](#page-6-5)*

processor cores based on configuration in the Application Manifest.

[Execution Management](#page-5-1) needs full control of starting applications to ensure

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

required isolation of temporal and spatial properties. Only [Execution](#page-5-1)

single Executable and groups of Executables.

c*[\(RS\\_Main\\_00002,](#page-6-7) [RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00106,](#page-6-8) [RS\\_Main\\_00340\)](#page-6-9)*

Based on the Application Manifest, [Execution Management](#page-5-1) shall allocate OS resources to the Executable. The allocation shall be possible for

*Description:* It shall be possible to start more than one process from a single Application

<span id="page-12-0"></span>**[RS\_EM\_00011] [Execution Management](#page-5-1) shall support self-initiated graceful**

*Use Case:* The process of an Executable instance is finished and shuts down itself.

<span id="page-12-2"></span>**[RS\_EM\_00013] [Execution Management](#page-5-1) shall support configurable recovery**

<span id="page-12-1"></span>**[RS\_EM\_00100] [Execution Management](#page-5-1) shall support the ordered startup and**

*Description:* [Execution Management](#page-5-1) shall support the ordered startup and shutdown of

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[Execution Management](#page-5-1) shall support self-initiated graceful shutdown of Executable instances. This contains freeing of allocated dedicated resources and inform other interacting entities about its shutdown (e.g. de-registering a service) to create a consistent state within the Machine/vehicle. Executable instance shutdown shall only be initiated by the Executable itself or by

[Execution Management](#page-5-1) shall support recovery actions (e.g. Application, Executable or Machine restart, degradation) in case an Executable deviates from normal behavior. The recovery action shall be configurable in the

*Use Case:* Redundancy of an Executable by parallel execution of two instances.

c*[\(RS\\_Main\\_00002,](#page-6-7) [RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00106,](#page-6-8) [RS\\_Main\\_00501\)](#page-7-1)*

[Execution Management](#page-5-1).

Application Manifest.

Executable instances.

Executable.

*Rationale:* Avoid code duplication.

**shutdown of Executable instances** d

*Dependencies:* –

*Material:* –

*Type:* draft

*Rationale:* — *Dependencies:* –

*Material:* –

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00012\)](#page-6-13)*

**shutdown of Executables** d

*Type:* draft

*Supporting*

*Description:*

*Supporting*

c*[\(RS\\_EM\\_NA\)](#page-6-12)*

*Description:*

*Supporting*

13 of 17

**actions** d

Ensure that startup and shutdown dependencies between Executable instances are respected, if an execution dependency is specified in the Application Manifest of an Executable instance. If no execution dependency is specified between Executable instances, they can be started

and stopped in an arbitrary order.

before it can be started.

*Use Case:* An Executable needs a specific functional cluster to be up and running

<span id="page-13-3"></span>**[RS\_EM\_00050] [Execution Management](#page-5-1) shall perform system-wide coordina-**

*Description:* [Execution Management](#page-5-1) shall provide an API for an Executable to register its activities for being able to coordinate their execution.

<span id="page-13-1"></span>**[RS\_EM\_00051] [Execution Management](#page-5-1) shall provide functions to the Exe-**

*Description:* [Execution Management](#page-5-1) shall provide an API for configuring the trigger

*Rationale:* [Execution Management](#page-5-1) must have the information when to schedule the

<span id="page-13-2"></span>**[RS\_EM\_00052] [Execution Management](#page-5-1) shall provide functions to the Exe-**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Usage of computation resources within the running Executables must be managed in the system to ensure that activities can be coordinated across Executables. Registration enables [Execution Management](#page-5-1) to form the

c*[\(RS\\_Main\\_00002,](#page-6-7) [RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00340,](#page-6-9) [RS\\_Main\\_00460\)](#page-7-2)*

*Rationale:* Coordinated scheduling of activities across Executables.

necessary system-wide view for the coordination.

**cutable for configuring external trigger conditions for its activities** d

conditions of registered activities.

**cutable for configuring cyclic triggering of its activities** d

*Use Case:* Execution on data receipt, sequencing of activity execution.

activities.

c*[\(RS\\_Main\\_00050,](#page-6-10) [RS\\_Main\\_00060\)](#page-6-14)*

*Rationale:*

*Supporting*

*Dependencies:* –

*Material:* –

<span id="page-13-0"></span>**6.2 Execution**

**tion of Processes** d

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00460\)](#page-7-2)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Supporting*

14 of 17

*Use Case:*

*Supporting*

*Type:* draft

*Description:* [Execution Management](#page-5-1) shall provide an API for configuring the cyclic

*Rationale:* [Execution Management](#page-5-1) must have the information when to schedule the

<span id="page-14-1"></span>**[RS\_EM\_00053] [Execution Management](#page-5-1) shall provide functions to support de-**

High ASIL systems require safety mechanism like software lockstep to be implemented on non-automotive grade microprocessors. The redundant

execution must guarantee deterministic, i.e. reproducible results.

<span id="page-14-3"></span>**[RS\_EM\_00101] [Execution Management](#page-5-1) shall support [State Management](#page-5-2)**

*Description:* [Execution Management](#page-5-1) shall allow an Application to request a change in [Machine State](#page-5-3) or [Function Group State](#page-5-4).

therefore platform resources are saved for relevant Processs.

<span id="page-14-2"></span>**[RS\_EM\_00103] [Execution Management](#page-5-1) shall support Process lifecycle man-**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Use Case:* Provide a mechanism to define modes of operation of the Machine.

To support the starting and stopping of Applications based on declared state dependencies, [Execution Management](#page-5-1) includes an interface to request [Machine State](#page-5-3) and/or [Function Group State](#page-5-4) changes by external [State Management](#page-5-2) Applications. In response to state change requests, [Execution Management](#page-5-1) ensures that only the required set of Applications (Processs) are running in any given operation conditions and

*Description:* [Execution Management](#page-5-1) shall provide APIs to support deterministic redundant execution of high performance Executables.

*Use Case:* Redundant execution of activities to implement software lockstep

triggering of registered activities.

activities.

*Use Case:* Cyclic execution of activities

**terministic redundant execution of Executables** d

c*[\(RS\\_Main\\_00050,](#page-6-10) [RS\\_Main\\_00340\)](#page-6-9)*

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00501\)](#page-7-1)*

<span id="page-14-0"></span>**6.3 State Management**

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

*Rationale:*

*Supporting*

**functionality** d

*Rationale:*

*Supporting*

**agement** d

15 of 17

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00460\)](#page-7-2)*

The lifecycle of an Process consists of its startup, running and terminating (shutdown) phases. As well as supporting transitions between these phases of the Process lifecycle, [Execution Management](#page-5-1) should ensure that phases, e.g. the startup and shutdown, of Processs can be coordinated between groups of Processs which shall run in the same [Machine State](#page-5-3) or [Function Group State](#page-5-4). Coordination and tracking of lifecycle phases enables [Execution Management](#page-5-1) to ensure that Executable processes are fully established and running before other Executable processes which

Coordination and tracking of lifecycle phases enables [Execution](#page-5-1)

running before other executable Processes which depend on their

[Management](#page-5-1) to ensure that Executable Processes are fully established and

depend on their functionality can be started.

c*[\(RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00050,](#page-6-10) [RS\\_Main\\_00106,](#page-6-8) [RS\\_Main\\_00460\)](#page-7-2)*

<span id="page-15-1"></span>**[RS\_EM\_00110] [Execution Management](#page-5-1) shall support diagnostic reset cause** d

*Description:* [Execution Management](#page-5-1) shall support the provision of the last reset cause to

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

(Diagnostic) Applications need to determine the cause of the last reset cause, e.g. to support UDS service ECUReset. The information on what triggered a reset is required so that as after a reset Diagnostics can determine whether it was a planned (controlled, requested) reset or unplanned and have

Functional Clusters, e.g. Diagnostics [\[5\]](#page-16-5).

functionality can be started.

*Type:* draft

*Description:*

*Rationale:*

*Use Case: Supporting*

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-6-15)*

*Rationale:*

*Supporting*

16 of 17

<span id="page-15-0"></span>**6.4 Support for Diagnostics**

to react accordingly.

<span id="page-16-0"></span>**7 References**

<span id="page-16-2"></span>[2] Glossary

17 of 17

<span id="page-16-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-16-3"></span>[3] Specification of Manifest

AUTOSAR\_RS\_Main

<span id="page-16-4"></span>[4] Main Requirements

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_AdaptiveDiagnostics

<span id="page-16-5"></span>[5] Specification of Diagnostics for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement