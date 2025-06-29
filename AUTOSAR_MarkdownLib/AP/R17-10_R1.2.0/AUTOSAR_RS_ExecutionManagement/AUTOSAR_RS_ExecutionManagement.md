• Minor changes, document clean up

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

• Initial release

**Document Title** Requirements on Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 720

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

2017-03-31 17-03

1 of 17

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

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

[4 Functional overview](#page-8-0) 9

[5 Requirements specification](#page-9-0) 10

[6 References](#page-16-0) 17

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[5.1 Startup and Shutdown of Applications](#page-9-1) . . . . . . . . . . . . . . . . . . 10 [5.2 Execution](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.3 State Management](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.4 Support for Diagnostics](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16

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

State Manager

<span id="page-5-2"></span>Machine State

6 of 17

<span id="page-5-3"></span>Function Group State

All technical terms used throughout this document – except the ones listed here – can be found in the official [\[2,](#page-16-2) AUTOSAR glossary] or [\[3,](#page-16-3) TPS Manifest Specification].

Process A process is a loaded instance of an Executable to be executed

Application Dependency Dependencies between Executable instances can be config-

ured to define a sequence for starting and terminating them.

The element of the Adaptive Platform responsible for the ordered startup and shutdown of the Adaptive Platform and

The element of the [Execution Management](#page-5-1) defining modes of operation for Adaptive Platform. It allows flexible definition of functions which are active on the platform at any given time. Architecture and functionality of State Management are still under dicussion. A consolidated description will follow in a later release.

The element of the State Management which characterize the current status of the machine. It defines a set of active Applications for any certain situation. The set of [Machine State](#page-5-2)s is machine specific and it will be deployed in the Machine Manifest. [Machine State](#page-5-2)s are mainly used to control machine lifecycle (startup/shut-down/restart) and platform-level process-

The element of the State Management which characterize the current status of functionally coherent user-level Applications. The set of Function Groups and their [Function Group S](#page-5-3)[tate](#page-5-3)s is machine specific and it will be deployed in the Machine

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

are reproducible, assuming a given initial internal state.

on a Machine.

the Applications.

es.

Manifest.

Full Determinism Combination of Time and Data Determinism.

a given deadline.

Time Determinism The results of a calculation are guaranteed to be available before

Data Determinism The results of a calculation only depend on the input data and

**Table 2.1: Technical Terms**

— AUTOSAR CONFIDENTIAL —

[\[RS\\_EM\\_00005\]](#page-10-0) [\[RS\\_EM\\_00010\]](#page-11-0)

[\[RS\\_EM\\_00002\]](#page-9-2) [\[RS\\_EM\\_00004\]](#page-9-3) [\[RS\\_EM\\_00005\]](#page-10-0) [\[RS\\_EM\\_00006\]](#page-10-1) [\[RS\\_EM\\_00007\]](#page-10-2) [\[RS\\_EM\\_00008\]](#page-10-3) [\[RS\\_EM\\_00009\]](#page-11-1) [\[RS\\_EM\\_00013\]](#page-12-1)

[\[RS\\_EM\\_00006\]](#page-10-1) [\[RS\\_EM\\_00009\]](#page-11-1)

[\[RS\\_EM\\_00002\]](#page-9-2) [\[RS\\_EM\\_00003\]](#page-9-4) [\[RS\\_EM\\_00009\]](#page-11-1) [\[RS\\_EM\\_00010\]](#page-11-0) [\[RS\\_EM\\_00100\]](#page-12-0) [\[RS\\_EM\\_00103\]](#page-14-1)

[\[RS\\_EM\\_00008\]](#page-10-3) [\[RS\\_EM\\_00051\]](#page-13-2) [\[RS\\_EM\\_00052\]](#page-13-3) [\[RS\\_EM\\_00103\]](#page-14-1)

[\[RS\\_EM\\_00005\]](#page-10-0) [\[RS\\_EM\\_00006\]](#page-10-1) [\[RS\\_EM\\_00007\]](#page-10-2) [\[RS\\_EM\\_00008\]](#page-10-3) [\[RS\\_EM\\_00010\]](#page-11-0) [\[RS\\_EM\\_00012\]](#page-12-2)

[\[RS\\_EM\\_00003\]](#page-9-4) [\[RS\\_EM\\_00004\]](#page-9-3)

[\[RS\\_EM\\_00010\]](#page-11-0) [\[RS\\_EM\\_00011\]](#page-11-2) [\[RS\\_EM\\_00052\]](#page-13-3) [\[RS\\_EM\\_00101\]](#page-14-2)

[\[RS\\_EM\\_00100\]](#page-12-0)

[\[RS\\_EM\\_00053\]](#page-13-1)

[\[RS\\_EM\\_00012\]](#page-12-2)

[\[RS\\_EM\\_00013\]](#page-12-1)

[\[RS\\_EM\\_00051\]](#page-13-2)

[\[RS\\_EM\\_00002\]](#page-9-2)

[\[RS\\_EM\\_00103\]](#page-14-1)

[\[RS\\_EM\\_00103\]](#page-14-1)

[\[RS\\_EM\\_00110\]](#page-15-1)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-6-0"></span>**3 Requirements Tracing**

<span id="page-6-5"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

platforms

systems.

systems.

control flows.

Applications

<span id="page-6-3"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means

foundation

<span id="page-6-4"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure access to ECU

<span id="page-6-9"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall

<span id="page-6-12"></span>**[RS\_Main\_00260]** AUTOSAR shall provide

7 of 17

<span id="page-6-6"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-6-1"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-6-7"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-6-10"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a

<span id="page-6-2"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-6-8"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-6-11"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

The following tables reference the requirements specified in [\[4\]](#page-16-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

software platform for high performance computing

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

allow resource efficient implementations

diagnostics means during runtime, for production and

— AUTOSAR CONFIDENTIAL —

services purposes

[\[RS\\_EM\\_00002\]](#page-9-2) [\[RS\\_EM\\_00007\]](#page-10-2)

[\[RS\\_EM\\_00002\]](#page-9-2) [\[RS\\_EM\\_00009\]](#page-11-1)

[\[RS\\_EM\\_00005\]](#page-10-0) [\[RS\\_EM\\_00006\]](#page-10-1) [\[RS\\_EM\\_00052\]](#page-13-3) [\[RS\\_EM\\_00100\]](#page-12-0)

[\[RS\\_EM\\_00012\]](#page-12-2) [\[RS\\_EM\\_00050\]](#page-13-4) [\[RS\\_EM\\_00100\]](#page-12-0) [\[RS\\_EM\\_00101\]](#page-14-2)

[\[RS\\_EM\\_00008\]](#page-10-3) [\[RS\\_EM\\_00010\]](#page-11-0)

[\[RS\\_EM\\_00003\]](#page-9-4) [\[RS\\_EM\\_00004\]](#page-9-3)

[\[RS\\_EM\\_00008\]](#page-10-3)

[\[RS\\_EM\\_00103\]](#page-14-1)

[\[RS\\_EM\\_00053\]](#page-13-1)

**Requirement Description Satisfied by**

to specify all aspects necessary to integrate Application Software

principle of information hiding

methods to organize mode management on Application, ECU and System level

development of secure systems

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

observance of timing

redundancy concepts

<span id="page-7-0"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

on an ECU

requirements

<span id="page-7-1"></span>**[RS\_Main\_00330]** AUTOSAR shall support the

<span id="page-7-3"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

<span id="page-7-5"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

<span id="page-7-4"></span>**[RS\_Main\_00501]** AUTOSAR shall support

8 of 17

<span id="page-7-2"></span>**[RS\_Main\_00514]** AUTOSAR shall support the

The AUTOSAR Adaptive Platform provides services to influence the lifecycle of Applications based on configuration. This document therefore includes requirements that determine the facilities provided by [Execution Management](#page-5-1) to affect the machine-wide startup, shutdown and restart of an Application based on configura-

The [Execution Management](#page-5-1) is responsible for all aspects of platform lifecycle man-

• Required process hierarchy of started services, e.g., init and its child process.

• The [Execution Management](#page-5-1) is the initial ("boot") process of the operating sys-

• The [Execution Management](#page-5-1) enforces process isolation with each instance of

• Startup and shutdown of Applications, including platform-level Applica-

**–** Specific requirements until starting an Executable main function (i.e. entry

**–** after booting. The boot process in this case corresponds to machine init

agement and application lifecycle management, including:

• Machine startup, and Machine shutdown.

tem and is responsible for Machine startup.

an Executable managed as a single process.

tions and Adaptive Applications.

• Privileges and use of access control

• Machine state management

**–** bounded time and time variance of the boot process

**–** Loading Executable based on a defined precedence

**–** description and semantics of access control in manifest files

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**–** conditions for the execution of Applications

<span id="page-8-0"></span>**4 Functional overview**

process.

point)

9 of 17

tion.

<span id="page-9-0"></span>**5 Requirements specification**

**ecution of each Executable instance** d

<span id="page-9-1"></span>**5.1 Startup and Shutdown of Applications**

Application Manifest. *Rationale:* Isolation of Executable instances from each other.

**integrity of Executables at startup of Executable.** d

intentionally tampered.

c*[\(RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00170,](#page-6-4) [RS\\_Main\\_00514\)](#page-7-2)*

**authorization of Executables at startup of Executable** d

*Rationale:* Different access rights for different Executables.

*Use Case:* Safety and security related Applications require isolation.

ager's functionality.

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00330\)](#page-7-1)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting*

10 of 17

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

<span id="page-9-2"></span>**[RS\_EM\_00002] The Execution Management shall set-up one process for the ex-**

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00080,](#page-6-3) [RS\\_Main\\_00320,](#page-7-0)*

<span id="page-9-4"></span>**[RS\_EM\_00003] The Execution Management shall support the checking of the**

*Rationale:* Executable of an Application could get changed after installation.

the Application) is to be used by the Executable.

<span id="page-9-3"></span>**[RS\_EM\_00004] The Execution Management shall support the authentication and**

— AUTOSAR CONFIDENTIAL —

For each instance of an Executable, the [Execution Management](#page-5-1) shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

Before executing the Executable the [Execution Management](#page-5-1) shall check

Note: It is still to be decided if external stored data (outside the Executable of

whether the Executable are corrupted, were accidentally changed or

Before executing the Executable the [Execution Management](#page-5-1) shall validate the authenticity of the Executable and check whether the Executable is given access and user rights to required resources.

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00170,](#page-6-4) [RS\\_Main\\_00514\)](#page-7-2)*

*Rationale:* Real-time guarantees shall be defined

ulimit.

Executable. *Rationale:* Real-time guarantees shall be kept.

**ed resources for the Executable (e.g GPU)** d

*Description:* Not applicable for this release.

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00106,](#page-6-6) [RS\\_Main\\_00320\)](#page-7-0)*

**cutable threads to a specified set of processor cores.** d

*Type:* draft

*Dependencies:* –

*Material:* –

**cutables during installation** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Supporting*

11 of 17

*Description:*

*Supporting*

*Description:*

*Supporting Material:*

<span id="page-10-0"></span>**[RS\_EM\_00005] The Execution Management shall support the configuration of**

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

<span id="page-10-1"></span>**[RS\_EM\_00006] The Execution Management shall support the supervision of available and required OS resource budgets for Executables and groups of Exe-**

Based on the configuration of OS resource budgets the [Execution](#page-5-1)

[Management](#page-5-1) shall observe violations of assigned OS resources used by the

single Executable and groups of Executables.

c*[\(RS\\_Main\\_00002,](#page-6-5) [RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00106,](#page-6-6) [RS\\_Main\\_00340\)](#page-7-3)*

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00011,](#page-6-7) [RS\\_Main\\_00106,](#page-6-6) [RS\\_Main\\_00340\)](#page-7-3)*

<span id="page-10-2"></span>**[RS\_EM\_00007] The Execution Management shall support allocation of dedicat-**

<span id="page-10-3"></span>**[RS\_EM\_00008] The Execution Management shall support the binding of Exe-**

*Description:* The [Execution Management](#page-5-1) shall allow to bind threads to specific set of

— AUTOSAR CONFIDENTIAL —

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

processor cores based on configuration in the Application Manifest.

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Based on the Application Manifest the [Execution Management](#page-5-1) shall allocate OS resources to the Executable. The allocation shall be possible for

**OS resource budgets for Executable and groups of Executables** d

*Use Case:* Assign two parallel threads to two processor cores to achieve true parallelism.

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00050,](#page-6-8) [RS\\_Main\\_00106,](#page-6-6) [RS\\_Main\\_00320,](#page-7-0)*

*Rationale:* [Execution Management](#page-5-1) needs full control of starting applications to ensure required isolation of temporal and spatial properties.

<span id="page-11-0"></span>**[RS\_EM\_00010] The Execution Management shall support multiple instances of**

*Description:* It shall be possible to start more than one process from a single Application

c*[\(RS\\_Main\\_00002,](#page-6-5) [RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00106,](#page-6-6) [RS\\_Main\\_00200,](#page-6-9)*

<span id="page-11-2"></span>**[RS\_EM\_00011] Execution Managemen shall support self-initiated graceful shut-**

*Rationale:* The process of an Executable instance is finished and shuts down itself.

— AUTOSAR CONFIDENTIAL —

When an Executable instance finished its functionality, the [Execution](#page-5-1) [Management](#page-5-1) shall support self-initiated graceful shutdown of Executable instances. This contains freeing of allocated dedicated resources and inform other interacting entities about its shutdown (e.g. de-registering a service) to create a consistent state within the Machine/vehicle. Executable instance shutdown shall only be initiated by the Executable itself or by [Execution](#page-5-1)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Use Case:* Redundancy of an Executable by parallel execution of two instances.

*Use Case:* Segregation between applications with different safety and/or security

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00011,](#page-6-7) [RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00330\)](#page-7-1)*

Only [Execution Management](#page-5-1) shall start Executable instances. The [Execution Management](#page-5-1) shall prevent Executables from directly starting

<span id="page-11-1"></span>**[RS\_EM\_00009] Only Execution Management shall start Executables** d

other Executables.

properties.

Executable.

[Management](#page-5-1).

*Rationale:* Avoid code duplication.

**down of Executable instances** d

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00501\)](#page-7-4)*

*Description:*

*Supporting*

**Executables** d

*Supporting*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00501\)](#page-7-4)*

*Description:*

12 of 17

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting*

<span id="page-12-2"></span>**[RS\_EM\_00012] Application Manifes shall support unique identification of Exe-**

<span id="page-12-1"></span>**[RS\_EM\_00013] Execution Management shall support configurable recovery ac-**

<span id="page-12-0"></span>**[RS\_EM\_00100] The Execution Management shall support the ordered startup**

Ensure that startup and shutdown dependencies between Executable instances are respected, if an execution dependency is specified in the Application Manifest of an Executable instance. If no execution dependency is specified between Executable instances, they can be started

*Description:* The [Execution Management](#page-5-1) shall support the ordered startup and

*Use Case:* An Executable needs a specific functional cluster to be up and running

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

c*[\(RS\\_Main\\_00002,](#page-6-5) [RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00340,](#page-7-3) [RS\\_Main\\_00460\)](#page-7-5)*

shutdown of Executable instances.

and stopped in an arbitrary order.

before it can be started.

configurable in the Application Manifest.

The [Execution Management](#page-5-1) shall support recovery actions (e.g. Application, Executable or Machine restart, degradation) in case an Executable deviates from normal behavior. The recovery action shall be

The Application Manifest shall include a Machine-wide unique identifier and version information for each Executable instance (i.e. process). The [Execution Management](#page-5-1) shall consider this identifier and version information

to determine the dependencies between instances of Executables.

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Rationale:*

*Supporting*

13 of 17

**tions** d

*Material:* –

c*[\(RS\\_Main\\_00200\)](#page-6-9)*

**cutable instances** d

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00012\)](#page-6-10)*

**and shutdown of Executables** d

c*[\(RS\\_Main\\_00011,](#page-6-7) [RS\\_Main\\_00106,](#page-6-6) [RS\\_Main\\_00460\)](#page-7-5)*

*Type:* draft

<span id="page-13-4"></span>**[RS\_EM\_00050] The Execution Managemen shall do a system-wide coordination**

*Description:* The [Execution Management](#page-5-1) shall provide an API for an Executable to

necessary system-wide view for the coordination.

**cutable for configuring external trigger conditions for its activities** d

conditions of registered activities.

**cutable for configuring cyclic triggering of its activities** d

triggering of registered activities.

*Use Case:* Execution on data receipt, sequencing of activity execution.

the activities.

the activities.

c*[\(RS\\_Main\\_00050,](#page-6-8) [RS\\_Main\\_00200,](#page-6-9) [RS\\_Main\\_00340\)](#page-7-3)*

*Use Case:* Cyclic execution of activities

**redundant execution of Executables** d

c*[\(RS\\_Main\\_00050,](#page-6-8) [RS\\_Main\\_00060\)](#page-6-11)*

<span id="page-13-2"></span>**[RS\_EM\_00051] The Execution Management shall provide functions to the Exe-**

*Description:* The [Execution Management](#page-5-1) shall provide an API for configuring the trigger

*Rationale:* The [Execution Management](#page-5-1) must have the information when to schedule

<span id="page-13-3"></span>**[RS\_EM\_00052] The Execution Management shall provide functions to the Exe-**

*Description:* The [Execution Management](#page-5-1) shall provide an API for configuring the cyclic

*Rationale:* The [Execution Management](#page-5-1) must have the information when to schedule

<span id="page-13-1"></span>**[RS\_EM\_00053] The Execution Management shall provide functions to support**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Rationale:* Coordinated scheduling of activities across Executables.

register its activities for being able to coordinate their execution.

Usage of computation resources within the running Executables must be managed in the system to ensure that activities can be coordinated across Executables. Registration enables the execution manager to form the

<span id="page-13-0"></span>**5.2 Execution**

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00460\)](#page-7-5)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Supporting*

14 of 17

*Supporting*

**of activities** d

*Use Case:*

*Supporting*

*Description:* The [Execution Management](#page-5-1) shall provide APIs to support deterministic redundant execution of high performance Executables

*Use Case:* Redundant execution of activities to implement software lockstep

High ASIL systems require safety mechanism like software lockstep to be implemented on non-automotive grade microprocessors. The redundant

execution must guarantee deterministic, i.e. reproducible results.

<span id="page-14-2"></span>**[RS\_EM\_00101] The Execution Management shall provide State Management**

resources are saved for relevant Executables.

*Use Case:* Provide mechanism to define modes of operation of the Machine.

to control their startup and shutdown.

[State](#page-5-2) or [Function Group State](#page-5-3).

*Use Case:* Executable processes need to be fully up and running before other

<span id="page-14-1"></span>**[RS\_EM\_00103] Execution Management shall support application lifecycle man-**

*Description:* [Execution Management](#page-5-1) shall support Application lifecycle management

c*[\(RS\\_Main\\_00049,](#page-6-2) [RS\\_Main\\_00050,](#page-6-8) [RS\\_Main\\_00106,](#page-6-6) [RS\\_Main\\_00200,](#page-6-9)*

— AUTOSAR CONFIDENTIAL —

Ensure that startup and shutdown of Applications can be coordinated between groups of Applications which shall run in the same [Machine](#page-5-2)

Executable processes which depend on their functionality can be started.

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The [Execution Management](#page-5-1) starts and stops Applications in response to changes in the [Machine State](#page-5-2) or [Function Group State](#page-5-3). It must therefore include an interface to manage [Machine State](#page-5-2) and [Function](#page-5-3)

Ensure that only the required set of Applications (and hereby Executable instances) is running in any given operation conditions and therefore platform

*Rationale:*

*Supporting*

**functionality** d

*Description:*

*Rationale:*

*Supporting*

**agement** d

*Rationale:*

*Supporting*

15 of 17

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00460\)](#page-7-5)*

c*[\(RS\\_Main\\_00200,](#page-6-9) [RS\\_Main\\_00460\)](#page-7-5)*

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00010,](#page-6-1) [RS\\_Main\\_00501\)](#page-7-4)*

[Group State](#page-5-3) changes.

<span id="page-14-0"></span>**5.3 State Management**

<span id="page-15-0"></span>**5.4 Support for Diagnostics**

cause.

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00260\)](#page-6-12)*

*Supporting*

16 of 17

<span id="page-15-1"></span>**[RS\_EM\_00110] Execution Management shall support diagnostic reset cause** d

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Description:* [Execution Management](#page-5-1) shall support diagnostics in term of last reset

*Rationale:* (Diagnostic) Applications have to get the last reset cause.

<span id="page-16-0"></span>**6 References**

<span id="page-16-2"></span>[2] Glossary

17 of 17

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-16-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-16-3"></span>[3] Specification of Manifest

AUTOSAR\_RS\_Main

<span id="page-16-4"></span>[4] Main Requirements

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification