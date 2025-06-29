**Document Title** Requirements on Execution

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 720

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 18

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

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

2 of 18

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 Acronyms and abbreviations](#page-5-0) 6

[3 Requirements Tracing](#page-6-0) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Functional overview](#page-9-0) 10

[6 Requirements specification](#page-10-0) 11

[7 References](#page-17-0) 18

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[6.1 Startup and Shutdown of Applications](#page-10-1) . . . . . . . . . . . . . . . . . . 11 [6.2 Configuration](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.3 Machine State Management](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Document Conventions](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 18

<span id="page-3-0"></span>**1 Scope of this document**

police applications platform wide.

4 of 18

This document specifies requirements of the AUTOSAR Adaptive Platform on the Execution Management. The motivation is to provide a standardized way to start, stop and

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-4-0"></span>**1.1 Document Conventions**

([\[1\]](#page-17-1)).

5 of 18

Traceability ([\[1\]](#page-17-1)).

The element of the Adaptive Platform responsible for the ordered startup and shutdown of the Adaptive Platform and

The element of the Execution Management managing modes of operation for Adaptive Platform. It allows flexible definition of functions which are active on the platform at any given

The element of the Machine State Management which characterize the current status of the machine. It defines the set of active Applications for any certain situation. The set of Machine States is platform specific and it will be deployed in the

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

**Term Description**

Application Dependency –

Execution Management

Machine State

6 of 18

Machine State Management

All technical terms used throughout this document – except the ones listed here – can be found in the official [\[2,](#page-17-2) AUTOSAR glossary] or [\[3,](#page-17-3) TPS Manifest Specification].

Process A process is a loaded instance of an Executable to be executed

on a Machine.

time.

the Applications.

Machine Manifest.

**Table 2.1: Technical Terms**

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00010\]](#page-12-0)

[\[RS\\_EM\\_00002\]](#page-10-2) [\[RS\\_EM\\_00004\]](#page-11-1) [\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00006\]](#page-11-2) [\[RS\\_EM\\_00007\]](#page-12-1) [\[RS\\_EM\\_00008\]](#page-12-2) [\[RS\\_EM\\_00009\]](#page-12-3) [\[RS\\_EM\\_00013\]](#page-13-0)

[\[RS\\_EM\\_00006\]](#page-11-2) [\[RS\\_EM\\_00009\]](#page-12-3)

[\[RS\\_EM\\_00001\]](#page-10-3) [\[RS\\_EM\\_00002\]](#page-10-2) [\[RS\\_EM\\_00003\]](#page-10-4) [\[RS\\_EM\\_00009\]](#page-12-3) [\[RS\\_EM\\_00010\]](#page-12-0) [\[RS\\_EM\\_00100\]](#page-14-1)

[\[RS\\_EM\\_00008\]](#page-12-2) [\[RS\\_EM\\_00051\]](#page-14-2) [\[RS\\_EM\\_00052\]](#page-15-2) [\[RS\\_EM\\_00103\]](#page-15-1)

[\[RS\\_EM\\_00001\]](#page-10-3) [\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00006\]](#page-11-2) [\[RS\\_EM\\_00007\]](#page-12-1) [\[RS\\_EM\\_00008\]](#page-12-2) [\[RS\\_EM\\_00010\]](#page-12-0) [\[RS\\_EM\\_00012\]](#page-13-1) [\[RS\\_EM\\_00103\]](#page-15-1)

[\[RS\\_EM\\_00003\]](#page-10-4) [\[RS\\_EM\\_00004\]](#page-11-1)

[\[RS\\_EM\\_00001\]](#page-10-3) [\[RS\\_EM\\_00010\]](#page-12-0) [\[RS\\_EM\\_00011\]](#page-13-2) [\[RS\\_EM\\_00052\]](#page-15-2) [\[RS\\_EM\\_00101\]](#page-15-3) [\[RS\\_EM\\_00103\]](#page-15-1)

[\[RS\\_EM\\_00002\]](#page-10-2) [\[RS\\_EM\\_00007\]](#page-12-1)

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

[\[RS\\_EM\\_00100\]](#page-14-1)

[\[RS\\_EM\\_00012\]](#page-13-1)

[\[RS\\_EM\\_00013\]](#page-13-0)

[\[RS\\_EM\\_00103\]](#page-15-1)

[\[RS\\_EM\\_00051\]](#page-14-2)

[\[RS\\_EM\\_00002\]](#page-10-2)

[\[RS\\_EM\\_00001\]](#page-10-3)

[\[RS\\_EM\\_00008\]](#page-12-2)

<span id="page-6-0"></span>**3 Requirements Tracing**

<span id="page-6-9"></span>**[RS\_Main\_00002]** AUTOSAR shall provide a

platforms

systems.

systems.

<span id="page-6-5"></span>**[RS\_Main\_00010]** AUTOSAR shall support the

<span id="page-6-10"></span>**[RS\_Main\_00011]** AUTOSAR shall support the

<span id="page-6-12"></span>**[RS\_Main\_00012]** AUTOSAR shall provide a

<span id="page-6-1"></span>**[RS\_Main\_00049]** AUTOSAR shall provide an

<span id="page-6-11"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an

<span id="page-6-13"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a

control flows.

Applications

<span id="page-6-6"></span>**[RS\_Main\_00080]** AUTOSAR shall provide means

foundation

<span id="page-6-2"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-6-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-6-8"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure access to ECU

<span id="page-6-4"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall

<span id="page-6-7"></span>**[RS\_Main\_00320]** AUTOSAR shall provide formats

on an ECU

7 of 18

The following tables reference the requirements specified in [\[4\]](#page-17-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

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

deployment and reallocation of AUTOSAR Application Software

to specify all aspects necessary to integrate Application Software

— AUTOSAR CONFIDENTIAL —

for Application Software

with new SWCs without recompiling the platform

allow resource efficient implementations

[\[RS\\_EM\\_00002\]](#page-10-2) [\[RS\\_EM\\_00009\]](#page-12-3)

[\[RS\\_EM\\_00005\]](#page-11-0) [\[RS\\_EM\\_00006\]](#page-11-2) [\[RS\\_EM\\_00052\]](#page-15-2) [\[RS\\_EM\\_00100\]](#page-14-1)

[\[RS\\_EM\\_00012\]](#page-13-1) [\[RS\\_EM\\_00050\]](#page-14-3) [\[RS\\_EM\\_00100\]](#page-14-1) [\[RS\\_EM\\_00101\]](#page-15-3)

[\[RS\\_EM\\_00008\]](#page-12-2) [\[RS\\_EM\\_00010\]](#page-12-0)

[\[RS\\_EM\\_00003\]](#page-10-4) [\[RS\\_EM\\_00004\]](#page-11-1)

[\[RS\\_EM\\_00103\]](#page-15-1)

**Requirement Description Satisfied by**

observance of timing

redundancy concepts

requirements

principle of information hiding

methods to organize mode management on Application, ECU and System level

development of secure systems

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-7-0"></span>**[RS\_Main\_00330]** AUTOSAR shall support the

<span id="page-7-2"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

<span id="page-7-4"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize

<span id="page-7-3"></span>**[RS\_Main\_00501]** AUTOSAR shall support

8 of 18

<span id="page-7-1"></span>**[RS\_Main\_00514]** AUTOSAR shall support the

<span id="page-8-0"></span>**4 Constraints and assumptions**

Platform will evolve future releases.

This chapter lists known limitations of Execution Management in terms of unimplemented requirements. The intent is to not only provide an indication how the Adaptive

The following requirements are described within this document but not otherwise con-

The functionality described above is subject to modification and will be considered for

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-8-1"></span>**4.1 Limitations**

sidered in this release:

• [\[RS\\_EM\\_00003\]](#page-10-4)

• [\[RS\\_EM\\_00004\]](#page-11-1)

• [\[RS\\_EM\\_00005\]](#page-11-0)

• [\[RS\\_EM\\_00006\]](#page-11-2)

• [\[RS\\_EM\\_00007\]](#page-12-1)

• [\[RS\\_EM\\_00008\]](#page-12-2)

• [\[RS\\_EM\\_00013\]](#page-13-0)

• [\[RS\\_EM\\_00050\]](#page-14-3)

• [\[RS\\_EM\\_00051\]](#page-14-2)

• [\[RS\\_EM\\_00052\]](#page-15-2)

No restrictions to applicability.

9 of 18

inclusion in a future release of this document.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

The AUTOSAR Adaptive Platform provides services to influence the lifecycle of Applications based on configuration. This document therefore includes requirements that determine the facilities provided by Execution Management to affect the machine-wide startup, shutdown and restart of an Application based on configura-

The Execution Management is responsible for all aspects of platform lifecycle man-

• Required process hierarchy of started services, e.g., init and its child process.

• The Execution Management is the initial ("boot") process of the operating sys-

• The Execution Management enforces process isolation with each Exe-

• Startup and shutdown of Applications, including platform-level Applica-

**–** Specific requirements until starting an Executable main function (i.e. entry

**–** after booting. The boot process in this case corresponds to machine init

agement and application lifecycle management, including:

• Machine startup, and Machine shutdown.

tem and is responsible for Machine startup.

cutable managed as a single process.

tions and Adaptive Applications.

• Privileges and use of access control

• Machine state management

**–** bounded time and time variance of the boot process

**–** Loading Executable based on a defined precedence

**–** description and semantics of access control in manifest files

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

**–** conditions for the execution of Applications

<span id="page-9-0"></span>**5 Functional overview**

process.

point)

10 of 18

tion.

<span id="page-10-0"></span>**6 Requirements specification**

**execution of each Executable instance** d

<span id="page-10-1"></span>**6.1 Startup and Shutdown of Applications**

*Rationale:* Code execution from RAM is faster than from flash.

Application Manifest. *Rationale:* Isolation of Executable instances from each other.

**integrity of Executables at startup of Executable.** d

intentionally tampered.

*Use Case:* Safety and security related Applications require isolation.

ager's functionality.

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00330\)](#page-7-0)*

*Description:*

11 of 18

*Type:* draft

*Dependencies:* –

*Use Case:* Security

*Supporting*

*Description:*

*Supporting*

This chapter describes all requirements driving the work to define the execution man-

<span id="page-10-3"></span>**[RS\_EM\_00001] The Execution Management shall load Executables.** d

c*[\(RS\\_Main\\_00049,](#page-6-1) [RS\\_Main\\_00106,](#page-6-2) [RS\\_Main\\_00150,](#page-6-3) [RS\\_Main\\_00200\)](#page-6-4)*

*Description:* Executables reside in a single location and for execution the Execution

<span id="page-10-2"></span>**[RS\_EM\_00002] The Execution Management shall set-up one process for the**

c*[\(RS\\_Main\\_00010,](#page-6-5) [RS\\_Main\\_00049,](#page-6-1) [RS\\_Main\\_00080,](#page-6-6) [RS\\_Main\\_00320,](#page-6-7)*

<span id="page-10-4"></span>**[RS\_EM\_00003] The Execution Management shall support the checking of the**

— AUTOSAR CONFIDENTIAL —

*Rationale:* Executable of an Application could get changed after installation.

For each instance of an Executable, the Execution Management shall allocate one POSIX process. Furthermore process specific properties (like priority, scheduling policy and access rights) shall be assigned based on the

Before executing the Executable the Execution Management shall check

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

whether the Executable are corrupted, were accidentally changed or

Management loads the Executable before initiating execution.

Note: It is still to be decided if external stored data (outside the Executable of the Application) is to be used by the Executable. If so, is there a need to

do integrity check by the Executable?

**and authorization of Executables at startup of Executable** d

*Rationale:* Different access rights for different Executables.

c*[\(RS\\_Main\\_00010,](#page-6-5) [RS\\_Main\\_00170,](#page-6-8) [RS\\_Main\\_00514\)](#page-7-1)*

*Rationale:* Real-time guarantees shall be defined

ulimit.

**cutables during installation and run-time** d

Executable. *Rationale:* Real-time guarantees shall be kept.

Execution Management.

<span id="page-11-1"></span>**[RS\_EM\_00004] The Execution Management shall support the authentication**

<span id="page-11-0"></span>**[RS\_EM\_00005] The Execution Management shall support the configuration of**

*Use Case:* Like cgroups (based on containers which contain one or more processes) and

<span id="page-11-2"></span>**[RS\_EM\_00006] The Execution Management shall support the analysis of available and required OS resource budgets for Executables and groups of Exe-**

Based on the configuration of OS resource budgets the Execution

Note: If a violation is detected this violations shall be handled by the

— AUTOSAR CONFIDENTIAL —

Management shall observe violations of assigned OS resources used by the

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

Based on the Application Manifest the Execution Management shall allocate OS resources to the Executable. The allocation shall be possible for

**OS resource budgets for Executable and groups of Executables** d

c*[\(RS\\_Main\\_00002,](#page-6-9) [RS\\_Main\\_00010,](#page-6-5) [RS\\_Main\\_00106,](#page-6-2) [RS\\_Main\\_00340\)](#page-7-2)*

single Executable and groups of Executables.

Before executing the Executable the Execution Management shall validate the authenticity of the Executable and check whether the Executable is given access and user rights to required resources.

c*[\(RS\\_Main\\_00049,](#page-6-1) [RS\\_Main\\_00170,](#page-6-8) [RS\\_Main\\_00514\)](#page-7-1)*

*Supporting Material:*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Description:*

*Supporting Material:*

12 of 18

*Use Case:* Security

c*[\(RS\\_Main\\_00010,](#page-6-5) [RS\\_Main\\_00011,](#page-6-10) [RS\\_Main\\_00106,](#page-6-2) [RS\\_Main\\_00340\)](#page-7-2)*

**dedicated resources for the Executable (e.g GPU)** d

c*[\(RS\\_Main\\_00010,](#page-6-5) [RS\\_Main\\_00106,](#page-6-2) [RS\\_Main\\_00320\)](#page-6-7)*

**cutable threads to a specified set of processor cores.** d

*Description:* Not applicable for this release.

*Type:* draft

*Rationale:* – *Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00501\)](#page-7-3)*

*Description:*

*Supporting*

13 of 18

*Type:* draft

*Dependencies:* –

*Material:* –

**tion of Executables** d

*Type:* draft

Executable.

*Rationale:* Avoid code duplication.

*Supporting*

*Supporting*

<span id="page-12-1"></span>**[RS\_EM\_00007] The Execution Management shall support of the allocation of**

<span id="page-12-2"></span>**[RS\_EM\_00008] The Execution Management shall support the binding of Exe-**

*Description:* The Execution Management shall allow to bind threads to specific set of

*Use Case:* Assign two parallel threads to two processor cores to achieve true parallelism.

c*[\(RS\\_Main\\_00010,](#page-6-5) [RS\\_Main\\_00050,](#page-6-11) [RS\\_Main\\_00106,](#page-6-2) [RS\\_Main\\_00320,](#page-6-7)*

<span id="page-12-3"></span>**[RS\_EM\_00009] Only Execution Management shall start Executables** d

*Use Case:* Better control of the temporal and spatial properties for safety and security.

<span id="page-12-0"></span>**[RS\_EM\_00010] The Execution Management shall support multiple instantia-**

*Description:* It shall be possible to start more than one process from a single Application

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

c*[\(RS\\_Main\\_00010,](#page-6-5) [RS\\_Main\\_00011,](#page-6-10) [RS\\_Main\\_00049,](#page-6-1) [RS\\_Main\\_00330\)](#page-7-0)*

*Rationale:* Executables shall not start Executables directly.

*Rationale:* Mechanism to influence load balancing, reaction times, and latencies.

processor cores based on configuration in the Application Manifest.

Only Execution Management shall start Executables. This shall lead to execution of the Executable entry point. The code within the entry point of an

Executable shall execute the Application developer's code.

*Use Case:* Redundancy of an Executable by parallel execution of two instances.

c*[\(RS\\_Main\\_00002,](#page-6-9) [RS\\_Main\\_00049,](#page-6-1) [RS\\_Main\\_00106,](#page-6-2) [RS\\_Main\\_00200,](#page-6-4)*

<span id="page-13-2"></span>**[RS\_EM\_00011] Execution Management shall support self-initiated graceful**

*Rationale:* The process of an Executable instance is finished and shuts down itself.

<span id="page-13-1"></span>**[RS\_EM\_00012] Application Manifest shall support unambiguous identifica-**

<span id="page-13-0"></span>**[RS\_EM\_00013] Execution Management shall support configurable recovery**

— AUTOSAR CONFIDENTIAL —

configurable in the Application Manifest.

The Execution Management shall support recovery actions (e.g. Application, Executable or Machine restart, degradation) in case an Executable deviates from normal behavior. The recovery action shall be

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The Application Manifest shall include a Machine-wide unique identifier and version information for each Executable instance (i.e. process). The Execution Management shall consider this identifier and version information

to determine the dependencies between instances of Executables.

When an Executable instance finished its functionality, the Execution Management shall support self-initiated graceful shutdown of Executable instances. This contains freeing of allocated dedicated resources and inform other interacting entities about its shutdown (e.g. de-registering a service) to create a consistent state within the Machine/vehicle. Executable instance shutdown shall only be initiated by the Executable itself or by Execution

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00501\)](#page-7-3)*

*Description:*

*Supporting*

*Description:*

*Supporting*

**actions** d

14 of 18

*Description:*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00200\)](#page-6-4)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

**tion of Executable instances** d

**shutdown of Executable instances** d

Management.

c*[\(RS\\_Main\\_00011,](#page-6-10) [RS\\_Main\\_00106,](#page-6-2) [RS\\_Main\\_00460\)](#page-7-4)*

*Supporting*

*Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

<span id="page-14-0"></span>**6.2 Configuration**

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00460\)](#page-7-4)*

*Type:* draft

*Use Case:*

*Supporting*

15 of 18

**tion of activities** d

*Supporting*

c*[\(RS\\_Main\\_00010,](#page-6-5) [RS\\_Main\\_00012\)](#page-6-12)*

**and shutdown of Executables** d

<span id="page-14-1"></span>**[RS\_EM\_00100] The Execution Management shall support the ordered startup**

*Description:* The Execution Management shall support the ordered startup and

*Rationale:* Ensure that dependencies between Executables are respected.

*Use Case:* A defined startup order of the Executable based on Executable

c*[\(RS\\_Main\\_00002,](#page-6-9) [RS\\_Main\\_00049,](#page-6-1) [RS\\_Main\\_00340,](#page-7-2) [RS\\_Main\\_00460\)](#page-7-4)*

<span id="page-14-3"></span>**[RS\_EM\_00050] The Execution Management shall do a system-wide coordina-**

*Description:* The Execution Management shall provide an API for an Executable to

necessary system-wide view for the coordination.

**ecutable for configuring external trigger conditions for its activities** d

conditions of registered activities.

the activities.

<span id="page-14-2"></span>**[RS\_EM\_00051] The Execution Management shall provide functions to the Ex-**

*Description:* The Execution Management shall provide an API for configuring the trigger

*Rationale:* The Execution Management must have the information when to schedule

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Rationale:* Coordinated scheduling of activities across Executables.

register its activities for being able to coordinate their execution.

Usage of computation resources within the running Executables must be managed in the system to ensure that activities can be coordinated across Executables. Registration enables the execution manager to form the

shutdown of Executables.

dependencies.

*Supporting*

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

c*[\(RS\\_Main\\_00050,](#page-6-11) [RS\\_Main\\_00060\)](#page-6-13)*

the activities.

c*[\(RS\\_Main\\_00050,](#page-6-11) [RS\\_Main\\_00200,](#page-6-4) [RS\\_Main\\_00340\)](#page-7-2)*

manage Machine State change.

are saved for relevant Executables.

to control their startup and shutdown.

*Use Case:* Provide mechanism to define modes of operation of the Machine.

*Use Case:* Cyclic execution of activities

<span id="page-15-0"></span>**6.3 Machine State Management**

**Management functionality** d

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00200,](#page-6-4) [RS\\_Main\\_00460\)](#page-7-4)*

*Description:*

*Rationale:*

*Supporting*

**management** d

16 of 18

*Type:* draft

*Supporting*

*Use Case:* Execution on data receipt, sequencing of activity execution.

**ecutable for configuring cyclic triggering of its activities** d

triggering of registered activities.

<span id="page-15-2"></span>**[RS\_EM\_00052] The Execution Management shall provide functions to the Ex-**

*Description:* The Execution Management shall provide an API for configuring the cyclic

*Rationale:* The Execution Management must have the information when to schedule

<span id="page-15-3"></span>**[RS\_EM\_00101] The Execution Management shall provide Machine State**

<span id="page-15-1"></span>**[RS\_EM\_00103] Execution Management shall support application lifecycle**

*Description:* Execution Management shall support Application lifecycle management

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

The Execution Management starts and stops Applications in response to changes in the Machine State. It must therefore include an interface to

Ensure that only required set of Applications (and hereby Executables) are running in any given operation conditions and therefore platform resources

Ensure that startup and shutdown of Applications can be coordinated between groups of Applications which shall run in the same Machine

Executable processes which depend on their functionality can be started.

*Use Case:* Executable processes need to be fully up and running before other

c*[\(RS\\_Main\\_00049,](#page-6-1) [RS\\_Main\\_00050,](#page-6-11) [RS\\_Main\\_00106,](#page-6-2) [RS\\_Main\\_00200,](#page-6-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

*Rationale:*

*Supporting*

*Dependencies:* –

*Material:* –

*[RS\\_Main\\_00460\)](#page-7-4)*

17 of 18

State.

<span id="page-17-0"></span>**7 References**

<span id="page-17-2"></span>[2] Glossary

18 of 18

— AUTOSAR CONFIDENTIAL —

Document ID 720: AUTOSAR\_RS\_ExecutionManagement

<span id="page-17-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_Features

<span id="page-17-3"></span>[3] Specification of Manifest

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-17-4"></span>[4] Requirements on AUTOSAR Features