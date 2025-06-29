Specification of Health

Platform

**Document Change History**

Administration • Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

Management for Adaptive

**Document Title**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

**Document Identification No** 851

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03 AUTOSAR

1 of 41

AUTOSAR AP Release 18-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 41

writing from the publisher.

AUTOSAR AP Release 18-03

[1 Introduction and functional overview](#page-3-0) 4

[2 Acronyms and abbreviations](#page-4-0) 5

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-12-0) 13

[8 Health Management API specification](#page-14-0) 15

[A Not applicable requirements](#page-28-0) 29

[B Example implementation of](#page-28-1) ara::phm 29

[C Mentioned Class Tables](#page-35-0) 36

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

[B.1 Application](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [B.2 PHM Generated code](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [B.3 PHM Non-generated code](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33

[8.1 C++ language binding](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.1.1 API Header files](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.1.1.1 Generated header file\(s\)](#page-14-3) . . . . . . . . . . . . . . . . 15 [8.1.1.2 Non-generated header files](#page-17-0) . . . . . . . . . . . . . . 18 [8.1.2 API Types](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.1.2.1 Generated Types](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19 [8.1.2.2 Non-generated types](#page-22-0) . . . . . . . . . . . . . . . . . . 23 8.1.2.3 Daisy Chaining [Related Types \(Non-generated\)](#page-24-0) . 25 [8.1.2.4 Error and Exception Types](#page-24-1) . . . . . . . . . . . . . . . 25 [8.1.2.5 E2E Related Data Types](#page-25-0) . . . . . . . . . . . . . . . . 26 [8.1.3 API Reference](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 8.1.3.1 [SupervisedEntity](#page-26-1) API . . . . . . . . . . . . . . . 27 8.1.3.2 [HealthChannel](#page-26-2) API . . . . . . . . . . . . . . . . . 27 [8.1.3.3](#page-26-3) PHM API . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.3.4 Forward supervision state \(daisy-chain\)](#page-27-0) . . . . . . . 28

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 Platform dependencies](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

3 of 41

AUTOSAR AP Release 18-03

<span id="page-3-0"></span>**1 Introduction and functional overview**

tional cluster within the Adaptive Platform [\[1\]](#page-7-3).

relevant requirements from this standard.

RS Health Monitoring] and [\[4,](#page-7-6) SWS Health Monitoring].

ment].

4 of 41

This document is the software specification of the Platform Health Management func-

The specification implements the requirements specified in [\[2,](#page-7-4) RS Health Manage-

It also implements the general functionality described in the Foundation documents [\[3,](#page-7-5)

[Health Monitoring](#page-5-0) is required by [\[5,](#page-7-7) ISO 26262] (under the terms control flow monitoring, external monitoring facility, watchdog, logical monitoring, temporal monitoring, program sequence monitoring) and this specification is supposed to address all

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

AUTOSAR AP Release 18-03

<span id="page-4-0"></span>**2 Acronyms and abbreviations**

**Abbreviation: Description:**

SE Supervised Entity

**Acronym: Description:**

Failed Supervision Reference

Cycle

5 of 41

<span id="page-4-4"></span>PHM Platform Health Management

glossary].

The glossary below includes acronyms and abbreviations relevant to the specification or implementation of [Health Monitoring](#page-5-0) that are not included in the [\[6,](#page-7-8) AUTOSAR

Alive Counter An independent data resource in context of a Checkpoint to track

Alive Indication An indication of a [Supervised Entity](#page-5-1) to signal its aliveness

<span id="page-4-1"></span>Alive Supervision Mechanism to check the timing constraints of cyclic Supervised

<span id="page-4-3"></span>Checkpoint A point in the control flow of a [Supervised Entity](#page-5-1) where the

Deadline End Checkpoint A Checkpoint for which [Deadline Supervision](#page-4-2) is configured

Deadline Start Checkpoint A Checkpoint for which [Deadline Supervision](#page-4-2) is configured

<span id="page-4-2"></span>Deadline Supervision Mechanism to check that the timing constraints for execution of

Expired Supervision Cycle A Supervision Cycle where the [Alive Supervision](#page-4-1) has failed

Global Supervision Status Status that summarizes the Local Supervision Status of all Su-

— AUTOSAR CONFIDENTIAL —

lowed amount of failed reference cycles).

expected amount of Alive Indications.

pervised Entities of a software subsystem.

min and max limits.

activity is reported.

chained.

and handle its amount of Alive Indications.

by calling a checkpoint used for [Alive Supervision](#page-4-1).

Entities to be within the configured min and max limits.

and which is a ending point for a particular Transition. It is possible that a Checkpoint is both a Deadline Start Checkpoint and Deadline End Checkpoint - if [Deadline Supervision](#page-4-2) is

the transition from a to a corresponding are within the configured

its two escalation steps (Alive Counter fails the expected amount of Alive Indications (including tolerances) more often than the al-

A Supervision Reference Cycle that ends with a detected deviation (including tolerances) between the Alive Counter and the

Document ID 851: AUTOSAR\_SWS\_HealthManagement

and which is a starting point for a particular Transition.

CM AUTOSAR Adaptive Communication Management DM AUTOSAR Adaptive Diagnostic Management

AUTOSAR AP Release 18-03

least one of Checkpoints is an Initial Checkpoint and there is a path (through Transitions) between any two Checkpoints of the

(sub)system. This might be the Global Supervision Status of an application, the result any test routine or the status reported by a (sub)system (e.g. voltage monitoring, OS kernel, ECU status,

by the supervised software are within the tolerances/limits.

the Global Supervision Status of an application, a Voltage State, an application state, the result of a RAM monitoring algorithm).

ware (Supervised Entity or set of Supervised Entities) is executed in the sequence defined by the programmer (by the developed

Deadline Supervision and Logical Supervision of a single Super-

vised Entity denotes a collection of Checkpoints within an application. There may be zero, one or more Supervised Entities in an application. A Supervised Entity may be instantiated multiple times, in which case each instance is independently supervised.

tity which is updated during each supervision cycle and which is used by the [Alive Supervision](#page-4-1) algorithm to perform the

Document ID 851: AUTOSAR\_SWS\_HealthManagement

Graph A set of Checkpoints connected through Transitions, where at

<span id="page-5-3"></span>Health Channel Channel providing information about the health status of a

Health Channel Supervision Kind of supervision that checks if the health indicators registered

<span id="page-5-0"></span>Health Monitoring Supervision of the software behaviour for correct timing and se-

<span id="page-5-4"></span>Health Status A set of states that are relevant to the supervised software (e.g.

Logical Supervision Kind of online supervision of software that checks if the soft-

Local Supervision Status Status that represents the current result of Alive Supervision,

<span id="page-5-1"></span>Supervised Entity A software entity which is included in the supervision. A Super-

Supervised Entity Identifier An Identifier that identifies uniquely a Supervised Entity within an

Supervision Counter An independent data resource in context of a Supervised En-

Supervision Cycle The time period in which the cyclic [Alive Supervision](#page-4-1) is per-

— AUTOSAR CONFIDENTIAL —

check against counted Alive Indications.

Graph.

...).

quence.

code).

vised Entity.

<span id="page-5-2"></span>Platform Health Management [Health Monitoring](#page-5-0) for the Adaptive Platform

Application.

formed.

6 of 41

AUTOSAR AP Release 18-03

vised Entity denotes a collection of Checkpoints within a software component. There may be zero, one or more Supervised Entities in a Software Component. A Supervised Entity may be instantiated multiple times, in which case each instance is independently

are mutually exclusive and all Supervised Entities are in the same Supervision Mode. A mode can be e.g. Startup, Shutdown, Low

the [Alive Supervision](#page-4-1) to perform the check of counted Alive

Indications (individually for each Supervised Entity).

Supervised Entity A software entity which is included in the supervision. A Super-

<span id="page-6-0"></span>Supervision Mode An overall state of a microcontroller or virtual machine. Modes

Supervision Reference Cycle The amount of Supervision Cycles to be used as reference by

**Table 2.1: Acronyms**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

supervised.

power.

7 of 41

AUTOSAR AP Release 18-03

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-3"></span>[1] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_RS\_HealthManagement

AUTOSAR\_SWS\_HealthMonitoring

<span id="page-7-9"></span>[7] Specification of Execution Management

AUTOSAR\_TR\_AdaptiveMethodology

AUTOSAR\_RS\_CPP14Guidelines

<span id="page-7-2"></span>**3.2 Related specification**

<span id="page-7-10"></span>[8] Methodology for Adaptive Platform

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-7-5"></span>[3] Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

<span id="page-7-6"></span>[4] Specification of Health Monitoring

<http://www.iso.org>

AUTOSAR\_TR\_Glossary

<span id="page-7-8"></span>[6] Glossary

tems

See section [3.1.](#page-7-1)

8 of 41

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-4"></span>[2] Requirements on Health Management for Adaptive Platform

<span id="page-7-7"></span>[5] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

<span id="page-7-11"></span>[9] Guidelines for the use of the C++14 language in critical and safety-related sys-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

AUTOSAR AP Release 18-03

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

<span id="page-8-3"></span>**[SWS\_PHM\_00110] Daisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health channel information to an entity external to PHM or another PHM instance) is currently not supported in this document release.** d c

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

<span id="page-8-1"></span>**4.1 Limitations**

*[\(RS\\_PHM\\_00108\)](#page-11-0)*

No restriction

9 of 41

AUTOSAR AP Release 18-03

<span id="page-9-0"></span>**5 Dependencies to other modules**

The Platform Health Management functional cluster is dependent on the Execution Management Interface [\[7\]](#page-7-9). The Execution Management Interfaces are used by Platform Health Management to request terminating or restarting an Application execution

The Platform Health Management functional cluster is dependent also on the Watchdog Interface, although this interface is not standardized as it is implementor specific.

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

or to request changing machine state, function group state or application state.

<span id="page-9-1"></span>**5.1 Platform dependencies**

10 of 41

AUTOSAR AP Release 18-03

[\[SWS\\_PHM\\_00457\]](#page-26-4) [\[SWS\\_PHM\\_01116\]](#page-19-0) [\[SWS\\_PHM\\_01120\]](#page-21-0) [\[SWS\\_PHM\\_01121\]](#page-21-1) [\[SWS\\_PHM\\_01123\]](#page-26-5) [\[SWS\\_PHM\\_01133\]](#page-19-1)

[\[SWS\\_PHM\\_01116\]](#page-19-0) [\[SWS\\_PHM\\_01120\]](#page-21-0) [\[SWS\\_PHM\\_01121\]](#page-21-1) [\[SWS\\_PHM\\_01133\]](#page-19-1)

[\[SWS\\_PHM\\_00321\]](#page-22-1) [\[SWS\\_PHM\\_00424\]](#page-18-2) [\[SWS\\_PHM\\_00425\]](#page-18-3) [\[SWS\\_PHM\\_00458\]](#page-26-6) [\[SWS\\_PHM\\_01010\]](#page-23-0) [\[SWS\\_PHM\\_01123\]](#page-26-5) [\[SWS\\_PHM\\_01124\]](#page-26-7) [\[SWS\\_PHM\\_01125\]](#page-27-1) [\[SWS\\_PHM\\_01127\]](#page-26-8) [\[SWS\\_PHM\\_01131\]](#page-22-2) [\[SWS\\_PHM\\_01132\]](#page-23-1)

[\[SWS\\_PHM\\_00321\]](#page-22-1) [\[SWS\\_PHM\\_00457\]](#page-26-4) [\[SWS\\_PHM\\_00458\]](#page-26-6) [\[SWS\\_PHM\\_01010\]](#page-23-0) [\[SWS\\_PHM\\_01118\]](#page-20-0) [\[SWS\\_PHM\\_01119\]](#page-20-1) [\[SWS\\_PHM\\_01122\]](#page-23-2) [\[SWS\\_PHM\\_01124\]](#page-26-7) [\[SWS\\_PHM\\_01126\]](#page-27-2) [\[SWS\\_PHM\\_01128\]](#page-26-9) [\[SWS\\_PHM\\_01131\]](#page-22-2)

[\[SWS\\_PHM\\_01002\]](#page-15-0) [\[SWS\\_PHM\\_01013\]](#page-17-1) [\[SWS\\_PHM\\_01020\]](#page-15-1) [\[SWS\\_PHM\\_01101\]](#page-17-2) [\[SWS\\_PHM\\_01114\]](#page-16-0) [\[SWS\\_PHM\\_01115\]](#page-16-1)

[\[SWS\\_PHM\\_01005\]](#page-14-4) [\[SWS\\_PHM\\_01018\]](#page-17-3) [\[SWS\\_PHM\\_01113\]](#page-15-2)

Document ID 851: AUTOSAR\_SWS\_HealthManagement

The following tables reference the requirements specified in [\[2\]](#page-7-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

multiple occurrences of the same Supervised Entity.

multiple instances of

reached Checkpoint.

Entity occurrence.

Checkpoints in a Supervised

an interface to Supervised Entities to report the currently

an interface to Supervised Entities for report their health

[Management](#page-5-2) shall provide a standardized header file structure for each service.

define the namespace for the

— AUTOSAR CONFIDENTIAL —

respective service.

<span id="page-10-4"></span>**[RS\_HM\_09240]** Health Monitoring shall support

<span id="page-10-5"></span>**[RS\_HM\_09241]** Health Monitoring shall support

<span id="page-10-3"></span>**[RS\_HM\_09254]** Health Monitoring shall provide

<span id="page-10-6"></span>**[RS\_HM\_09257]** Health Monitoring shall provide

status.

<span id="page-10-2"></span>**[RS\_PHM\_00001]** The [Platform Health](#page-5-2)

<span id="page-10-1"></span>**[RS\_PHM\_00002]** The service header files shall

11 of 41

<span id="page-10-0"></span>**6 Requirements Tracing**

AUTOSAR AP Release 18-03

[\[SWS\\_PHM\\_00424\]](#page-18-2) [\[SWS\\_PHM\\_00425\]](#page-18-3) [\[SWS\\_PHM\\_01116\]](#page-19-0) [\[SWS\\_PHM\\_01118\]](#page-20-0) [\[SWS\\_PHM\\_01119\]](#page-20-1) [\[SWS\\_PHM\\_01120\]](#page-21-0) [\[SWS\\_PHM\\_01121\]](#page-21-1) [\[SWS\\_PHM\\_01122\]](#page-23-2) [\[SWS\\_PHM\\_01132\]](#page-23-1) [\[SWS\\_PHM\\_01133\]](#page-19-1)

[\[SWS\\_PHM\\_00321\]](#page-22-1) [\[SWS\\_PHM\\_00424\]](#page-18-2) [\[SWS\\_PHM\\_00425\]](#page-18-3) [\[SWS\\_PHM\\_00458\]](#page-26-6) [\[SWS\\_PHM\\_01010\]](#page-23-0) [\[SWS\\_PHM\\_01123\]](#page-26-5) [\[SWS\\_PHM\\_01124\]](#page-26-7) [\[SWS\\_PHM\\_01125\]](#page-27-1) [\[SWS\\_PHM\\_01127\]](#page-26-8) [\[SWS\\_PHM\\_01131\]](#page-22-2) [\[SWS\\_PHM\\_01132\]](#page-23-1)

[\[SWS\\_PHM\\_00321\]](#page-22-1) [\[SWS\\_PHM\\_00457\]](#page-26-4) [\[SWS\\_PHM\\_00458\]](#page-26-6) [\[SWS\\_PHM\\_01010\]](#page-23-0) [\[SWS\\_PHM\\_01118\]](#page-20-0) [\[SWS\\_PHM\\_01119\]](#page-20-1) [\[SWS\\_PHM\\_01122\]](#page-23-2) [\[SWS\\_PHM\\_01124\]](#page-26-7) [\[SWS\\_PHM\\_01126\]](#page-27-2) [\[SWS\\_PHM\\_01128\]](#page-26-9) [\[SWS\\_PHM\\_01131\]](#page-22-2)

[\[SWS\\_PHM\\_NA\]](#page-28-3)

Document ID 851: AUTOSAR\_SWS\_HealthManagement

[\[SWS\\_PHM\\_00110\]](#page-8-3) [\[SWS\\_PHM\\_NA\]](#page-28-3)

**Requirement Description Satisfied by**

[Management](#page-5-2) shall define how language specific data types are derived from modeled data

[Management](#page-5-2) shall provide a standardized C++ interface for the reporting of [Checkpoints](#page-4-3) .

[Management](#page-5-2) shall provide a standardized C++ interface for the reporting of [Health](#page-5-3)

[Management](#page-5-2) shall provide a standardized interface between

[Management](#page-5-2) components used

[Management](#page-5-2) shall provide the daisy chaining interface

— AUTOSAR CONFIDENTIAL —

[Platform Health](#page-5-2)

in a daisy chain.

over ara::com .

<span id="page-11-1"></span>**[RS\_PHM\_00003]** The [Platform Health](#page-5-2)

<span id="page-11-2"></span>**[RS\_PHM\_00101]** [Platform Health](#page-5-2)

<span id="page-11-3"></span>**[RS\_PHM\_00102]** [Platform Health](#page-5-2)

<span id="page-11-0"></span>**[RS\_PHM\_00108]** [Platform Health](#page-5-2)

<span id="page-11-4"></span>**[RS\_PHM\_00109]** [Platform Health](#page-5-2)

12 of 41

[Channel](#page-5-3) .

types.

AUTOSAR AP Release 18-03

The Platform Health Management supervises the Applications and could trigger a Recovery Action in case any supervision entity fails. The Recovery Actions are defined by the integrator based on the software architecture requirements for the Platform Health Management and configured in the Application Manifest and/or PHM Manifest. The Execution Management is responsible for the state dependent management of Appli-

[Platform Health Management](#page-5-2) invokes functional cluster internal interfaces (RestartProcess API) provided by the Execution Management to restart a specific Pro-

[Platform Health Management](#page-5-2) invokes functional cluster internal interfaces (OverrideState API) provided by the Execution Management to force the Execution Management to switch to specific Function Group States and/or to a specific Machine State.

[Platform Health Management](#page-5-2) invokes functional cluster internal interfaces (ReportApplicationState API) provided by the Execution Management to evaluate the application state. The application state is used to determine the [Supervision Mode](#page-6-0).

The interfaces of Health Management to other Functional Clusters (Over-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

rideState and RestartProcess) are only informative and not standardized.

<span id="page-12-0"></span>**7 Functional specification**

cation start/stop.

cess.

13 of 41

AUTOSAR AP Release 18-03

**Figure 7.1: [Platform Health Management](#page-5-2) and the environment**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

14 of 41

AUTOSAR AP Release 18-03

<span id="page-14-0"></span>**8 Health Management API specification**

This section describes the header files of the ara::phm API.

and [Health Channels](#page-5-3) to use the health management.

Note that in this release (2018-03) the C++ language binding uses generated types that are made available to the application (e.g. enumerations with checkpoints), which is generated by AUTOSAR toolchain based on the AUTOSAR manifest. It is possible

The input for the generated header files of [Platform Health Management](#page-5-2) are the AUTOSAR metamodel classes within the [PlatformHealthManagementContribu](#page-38-0)[tion](#page-38-0) description, as defined in the AUTOSAR Adaptive Methodology Specification [\[8\]](#page-7-10).

The generated header files provide the generated types for [Supervised Entitys](#page-5-1)

For each [Supervised Entity](#page-5-1), a separate namespace with a contents is generated.

Namespaces are used to separate the definition of services from each other to prevent name conflicts and they allow to use reasonably short names. It is recommended to

**[SWS\_PHM\_01005] Namespace of generated header files for a [Supervised En](#page-5-1)[tity](#page-5-1)** d Based on the [symbol](#page-36-0) attributes of the ordered [SymbolProps](#page-40-0) aggregated by [PhmSupervisedEntityInterface](#page-37-0) in role namespace, the C++ namespace of a

<sup>6</sup> namespace <PhmSupervisedEntityInterface.namespace[0].symbol> { <sup>7</sup> namespace <PhmSupervisedEntityInterface.namespace[1].symbol> {

<sup>9</sup> namespace <PhmSupervisedEntityInterface.namespace[n].symbol> {

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

<sup>11</sup> namespace <PhmSupervisedEntityInterface.shortName> {

<span id="page-14-4"></span>define the namespace unique, e.g. by using the company domain name.

that this approach will be modified in upcoming 2018-10 AUTOSAR release.

<span id="page-14-1"></span>**8.1 C++ language binding**

<span id="page-14-3"></span>**8.1.1.1 Generated header file(s)**

**8.1.1.1.1 [Supervised Entity](#page-5-1)**

[Supervised Entity](#page-5-1) shall be:

<sup>4</sup> namespace supervised\_entities {

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>8</sup> namespace <...> {

3

5

10

15 of 41

<span id="page-14-2"></span>**8.1.1 API Header files**

AUTOSAR AP Release 18-03

<sup>13</sup> } // namespace <PhmSupervisedEntityInterface.shortName>

<sup>15</sup> } // namespace <PhmSupervisedEntityInterface.namespace[n].symbol>

<sup>17</sup> } // namespace <PhmSupervisedEntityInterface.namespace[1].symbol> <sup>18</sup> } // namespace <PhmSupervisedEntityInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. c*[\(RS\\_PHM\\_00002\)](#page-10-1)*

ara::phm::supervised\_entities::oem:body::headlights::low\_beam

with low\_beam being the name of the [Supervised Entity](#page-5-1) and body, headlights and low\_beam are namespaces used to organize uniquely identify the [Supervised](#page-5-1)

**[SWS\_PHM\_01020] Folder structure for [Supervised Entity](#page-5-1) files** d The generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-15-0) shall be located within the folder:

<folder>/ara/phm/supervised\_entities/<namespace[0]>/.../<namespace[n]>/

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

**[SWS\_PHM\_01002] Generated header files for Supervised Entities** d The health management shall provide one [Supervised Entity](#page-5-1) *header file* for each [Phm-](#page-37-0)[SupervisedEntityInterface](#page-37-0) defined in the input by using the file name <name>.h, where <name> is the [PhmSupervisedEntityInterface](#page-37-0).[shortName](#page-39-0)

So effectively, for each [Supervised Entity](#page-5-1), there is a separate generated file. There can be several [Supervised Entitys](#page-5-1) in the same namespace, which results

The generation of files/namespaces for [Health Channels](#page-5-3) is similar to the one of

**[SWS\_PHM\_01113] Namespace of generated header files for a [Health Chan](#page-5-3)[nel](#page-5-3)** d Based on the [symbol](#page-36-0) attributes of the ordered [SymbolProps](#page-40-0) aggregated

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

<sup>12</sup> ...

<sup>16</sup> } // namespace <...>

<sup>22</sup> } // namespace phm <sup>23</sup> } // namespace ara

So example namespace could be e.g.

<span id="page-15-0"></span>[\[SWS\\_PHM\\_01005\]](#page-14-4). c*[\(RS\\_PHM\\_00001\)](#page-10-2)*

with several files in the same folder.

**8.1.1.1.2 [Health Channel](#page-5-3)**

<span id="page-15-2"></span>[Supervised Entity](#page-5-1).

16 of 41

<sup>20</sup> } // namespace supervised\_entities

14

19

21

<span id="page-15-1"></span>[Entity](#page-5-1).

where:

platform vendor,

c*[\(RS\\_PHM\\_00001\)](#page-10-2)*

AUTOSAR AP Release 18-03

by [PhmHealthChannelInterface](#page-37-1) in role namespace, the C++ namespace of the

<sup>5</sup> namespace <PhmHealthChannelInterface.namespace[0].symbol> { <sup>6</sup> namespace <PhmHealthChannelInterface.namespace[1].symbol> {

<sup>8</sup> namespace <PhmHealthChannelInterface.namespace[n].symbol> {

<sup>14</sup> } // namespace <PhmHealthChannelInterface.namespace[n].symbol>

<sup>16</sup> } // namespace <PhmHealthChannelInterface.namespace[1].symbol> <sup>17</sup> } // namespace <PhmHealthChannelInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. c*[\(RS\\_PHM\\_00002\)](#page-10-1)*

ara::phm::health\_channels::oem::drivetrain::wheels:pressure

with pressure being the name of the [Health Channel](#page-5-3) and oem, drivetrain and wheels are namespaces used to organize uniquely identify the [Health Channel](#page-5-3).

<span id="page-16-0"></span>**[SWS\_PHM\_01114] Folder structure for [Supervised Entity](#page-5-1) files** d The generated header files defined by [\[SWS\\_PHM\\_01002\]](#page-15-0) shall be located within the folder:

<folder> is the start folder for the ara::phm header files specific for a project or

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

<span id="page-16-1"></span>**[SWS\_PHM\_01115] Generated header files for [Health Channels](#page-5-3)** d The health management shall provide one [Health Channel](#page-5-3) *header file* for each [HealthChan](#page-36-1)[nel](#page-36-1) defined in the input by using the file name <name>.h, where <name> is the

So effectively, for each [Health Channel](#page-5-3), there is a separate generated file. There can be several [Health Channels](#page-5-3) in the same namespace, which results with several

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

<folder>/ara/phm/health\_channels/<namespace[0]>/.../<namespace[n]>/

<sup>10</sup> namespace <PhmHealthChannelInterface.shortName> {

<sup>12</sup> } // namespace <PhmHealthChannelInterface.shortName>

[Health Channel](#page-5-3) shall be: <sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

<sup>7</sup> namespace <...> {

<sup>15</sup> } // namespace <...>

<sup>21</sup> } // namespace phm <sup>22</sup> } // namespace ara

<sup>19</sup> } // namespace health\_channels

So example namespace could be e.g.

[\[SWS\\_PHM\\_01113\]](#page-15-2). c*[\(RS\\_PHM\\_00001\)](#page-10-2)*

[HealthChannel](#page-36-1).[shortName](#page-39-0) c*[\(RS\\_PHM\\_00001\)](#page-10-2)*

4

9

13

18

20

where:

17 of 41

platform vendor,

files in the same folder.

<sup>11</sup> ...

<sup>3</sup> namespace health\_channels {

AUTOSAR AP Release 18-03

The Non-generated header files include the types that provide the ara::phm API. Such type definitions are used in the standardized interfaces defined in chapter

1. [PHM](#page-4-4) - existing in one instance per application, providing supervisions executed

<span id="page-17-2"></span>**[SWS\_PHM\_01101] Folder structure for Non-generated files** d The *Non-*

<folder> is the start folder for the ara::phm header files specific for a project or

<span id="page-17-3"></span>**[SWS\_PHM\_01018] Non-generated header file namespace** d The C++ namespace

<span id="page-17-1"></span>**[SWS\_PHM\_01013] Non-generated header file existence** d The health management

Note that in the current demonstrator SupervisedEntity.cpp and HealthChan-

It is not mandatory that all data type definitions are located directly in the *Nongenerated header file*. Health Management implementation can also distribute the definitions into different header files, but at least all those header files need to be in-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

nel.cpp are not needed as they are implemented as class templates.

for the data type definitions included by the *Non-generated header file* shall be:

locally and providing the communication with remote [PHM](#page-4-4) components.

2. SupervisedEntity - a class to report [Checkpoints](#page-4-3).

3. HealthChannel - a class to report [Health Statuss](#page-5-4).

shall provide the following Non-generated header files:

*generated header file*s shall be located within the folder:

<span id="page-17-0"></span>**8.1.1.2 Non-generated header files**

There are following classes:

<folder>/ara/phm/

<sup>1</sup> namespace ara { <sup>2</sup> namespace phm {

c*[\(RS\\_PHM\\_00002\)](#page-10-1)*

c*[\(RS\\_PHM\\_00001\)](#page-10-2)*

18 of 41

<sup>4</sup> } // namespace phm <sup>5</sup> } // namespace ara

1. PHM.hpp and PHM.cpp

3. HealthChannel.hpp

2. SupervisedEntity.hpp

cluded into the *Non-generated header file*.

platform vendor. c*[\(RS\\_PHM\\_00001\)](#page-10-2)*

[8.1.3.](#page-26-0)

where:

<sup>3</sup> ...

AUTOSAR AP Release 18-03

This chapter describes the standardized types provided by the ara::phm API, both the ones generated from the description based on the AUTOSAR Metamodel and the

The types described in this chapter will exist only if there is a related [PhmSu](#page-37-0)[pervisedEntityInterface](#page-37-0) or [PhmHealthChannelInterface](#page-37-1) configured by the user, i.e. they are fully dependent on the input configuration. These types are intended to be used for the unique, configuration-dependent identification of [Supervised En-](#page-5-1)

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an enumeration is a first-class object and can take any of these enumerators

The following three items are generated for each [Supervised Entity](#page-5-1), within the

<span id="page-18-2"></span>**[SWS\_PHM\_00424] Enumeration for [Supervised Entity](#page-5-1)** d For each [PhmSuper](#page-37-0)[visedEntityInterface](#page-37-0), there shall exist the corresponding type declaration as:

**<enumerator-list>** are the enumerators as defined by [\[SWS\\_PHM\\_00425\]](#page-18-3).

<span id="page-18-3"></span>**[SWS\_PHM\_00425] Definition of enumerators of [Supervised Entitys](#page-5-1)** d For each [PhmCheckpoint](#page-36-2) contained in the [PhmSupervisedEntityInterface](#page-37-0), there shall exist the corresponding enumeration nested in the declaration defined by

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

**[EnumUnderlyingType](#page-22-3)** defines the standardized underlying type for the Id.

**8.1.2.1.1 Generated code for [PhmSupervisedEntityInterface](#page-37-0)**

1. An enumeration with the [Checkpoints](#page-4-3)

2. A type identifying this [Supervised Entity](#page-5-1)

enum class Checkpoints : EnumUnderlyingType {

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_PHM\\_00101,](#page-11-2) [RS\\_HM\\_09254\)](#page-10-3)*

3. A type identifying each [Supervised Entity](#page-5-1) prototype

<span id="page-18-0"></span>**8.1.2 API Types**

as a value.

namespace:

};

where:

19 of 41

<enumerator-list>

[\[SWS\\_PHM\\_00424\]](#page-18-2) as:

specific ones that are non-generated.

<span id="page-18-1"></span>**8.1.2.1 Generated Types**

[titys](#page-5-1) and [Health Channels](#page-5-3).

AUTOSAR AP Release 18-03

<enumeratorLiteral> = <initializer><suffix>,

**<enumeratorLiteral>** is [PhmCheckpoint](#page-36-2).[shortName](#page-39-0)

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_PHM\\_00101,](#page-11-2) [RS\\_HM\\_09254\)](#page-10-3)*

enum class Checkpoints : EnumUnderlyingType

InitializingFinished = 2U

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_HM\\_09240,](#page-10-4) [RS\\_HM\\_09241\)](#page-10-5)*

[Interface](#page-37-0).numberOfPrototypes - 1.

template <PrototypeType PrototypeId>

**[SWS\_PHM\_01116] Definition of an identifier for a [Supervised Entitys](#page-5-1)** d For

each Supervised Entity there shall exist a corresponding declaration as:

using SE = Identifier<<supervisedEntityId><suffix>,

PrototypeId, Checkpoints>;

**<supervisedEntityId>** is [PhmSupervisedEntityInterface](#page-37-0).id

**[PrototypeType](#page-22-4)** defines the standardized underlying type for a prototype

<span id="page-19-1"></span>using SE = Identifier<100U, PrototypeId, Checkpoints>;

using Prototype<prototypeId> = SE<<prototypeId><suffix>>;

**Identifer** is a class template provided by [Platform Health Management](#page-5-2).

For example, this can generate (with 100U being the Supervised Entity ID):

**[SWS\_PHM\_01133] Definition of an identifier for a Supervised Entity Prototypes** d For each Supervised Entity Prototype there shall exist a list of corre-

**<prototypeId>** is list of numbers in the range from 0 to [PhmSupervisedEntity-](#page-37-0)

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

**<initializer>** is the [PhmCheckpoint](#page-36-2).id

Initializing = 0U, StartupTest = 1U,

template <PrototypeType PrototypeId>

where:

{

<span id="page-19-0"></span>};

where:

where:

20 of 41

**<suffix>** shall be "U"

sponding declarations as:

**<suffix>** shall be "U".

For example, this can generate:

AUTOSAR AP Release 18-03

**<suffix>** shall be "U".

[tys](#page-5-1).

laration as:

};

where:

where:

21 of 41

[\[SWS\\_PHM\\_00424\]](#page-18-2) as:

**<suffix>** shall be "U".

using Prototype0 = SE<0U>; using Prototype1 = SE<1U>;

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_HM\\_09240,](#page-10-4) [RS\\_HM\\_09241\)](#page-10-5)*

1. An enumeration with the [Health Statuses](#page-5-4)

enum class HealthStatuses : EnumUnderlyingType {

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09257\)](#page-10-6)*

<enumeratorLiteral> = <initializer><suffix>,

**<initializer>** is the [PhmHealthChannelStatus](#page-37-2).id

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09257\)](#page-10-6)*

2. A type identifying this [Health Channel](#page-5-3)

<enumerator-list>

**8.1.2.1.2 Enumeration for [PhmHealthChannelInterface](#page-37-1)**

Items are generated for each [Health Channel](#page-5-3), within the namespace:

3. A type identifying each possible [Health Channel](#page-5-3) prototype.

For example, this can generate, for a [Supervised Entity](#page-5-1) that has 2 prototypes:

The generation for [Health Channels](#page-5-3) is similar to the one of [Supervised Enti-](#page-5-1)

<span id="page-20-0"></span>**[SWS\_PHM\_01118] Enumeration for [Health Channel](#page-5-3)** d For each [PhmHealthChannelInterface](#page-37-1), there shall exist the corresponding type dec-

**<enumerator-list>** are the enumerators as defined by [\[SWS\\_PHM\\_01119\]](#page-20-1)

<span id="page-20-1"></span>**[SWS\_PHM\_01119] Definition of enumerators of [Health Channels](#page-5-3)** d For each [PhmHealthChannelStatus](#page-37-2) contained in the [PhmHealthChannelInterface](#page-37-1), there shall exist the corresponding enumeration nested in the declaration defined by

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

**[EnumUnderlyingType](#page-22-3)** defines the standardized underlying type for the Id.

**<enumeratorLiteral>** is [PhmHealthChannelStatus](#page-37-2).[shortName](#page-39-0)

AUTOSAR AP Release 18-03

For example, this can generate:

Low = 0U, High = 1U, Ok = 2U, VeryLow = 3, VeryHigh = 4

template <PrototypeType PrototypeId>

{

<span id="page-21-0"></span>};

where:

where:

22 of 41

**<suffix>** shall be "U"

For example, this can generate:

sponding declarations as:

**<suffix>** shall be "U".

using Prototype0 = HC<0>; using Prototype1 = HC<1>; using Prototype2 = HC<2>; using Prototype3 = HC<3>;

enum class HealthStatuses : EnumUnderlyingType

**[SWS\_PHM\_01120] Definition of an identifier for a [Health Channels](#page-5-3)** d For each

using HC = Identifier<<HealthChannelId><suffix>, PrototypeId, HealthStatuses>;

Health Channel there shall exist a corresponding declaration as:

**<HealthChannelId>** is [PhmHealthChannelInterface](#page-37-1).id

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_HM\\_09240,](#page-10-4) [RS\\_HM\\_09241\)](#page-10-5)*

[terface](#page-37-1).numberOfPrototypes - 1.

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_HM\\_09240,](#page-10-4) [RS\\_HM\\_09241\)](#page-10-5)*

template <PrototypeType PrototypeId>

**[PrototypeType](#page-22-4)** defines the standardized underlying type for a prototype

<span id="page-21-1"></span>using HC = Identifier<102U, PrototypeId, HealthStatuses>;

using Prototype<prototypeId> = SE<<prototypeId><suffix>>;

**Identifer** is a class template provided by [Platform Health Management](#page-5-2).

**[SWS\_PHM\_01121] Definition of an identifier for a Health Channel Prototypes** d For each Health Channel Prototype there shall exist a list of corre-

**<prototypeId>** is list of numbers in the range from 0 to [PhmHealthChannelIn-](#page-37-1)

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

For example, this can generate, for a [Health Channel](#page-5-3) that has 4 prototypes:

AUTOSAR AP Release 18-03

<span id="page-22-0"></span>**8.1.2.2 Non-generated types**

**8.1.2.2.1 Data types**

<span id="page-22-3"></span>EnumUnderlyingType:

[Health Status](#page-5-4) takes 4 bytes.

**8.1.2.2.2 [Identifier](#page-22-5)**

struct Identifier

HealthChannel.

tion type.

{

};

23 of 41

This section defines the types that are non-generated.

using InterfaceType = std::uint16\_t; using PrototypeType = std::uint8\_t; using InstanceType = std::int32\_t; using EnumUnderlyingType = std::uint8\_t;

<span id="page-22-1"></span>**[SWS\_PHM\_00321] Underlying data types** d Health Management shall provide the following data types - InterfaceType, PrototypeType, InstanceType,

This means that a globally unique serialized representation of a [Checkpoint](#page-4-3) or of a

<span id="page-22-5"></span><span id="page-22-2"></span>**[SWS\_PHM\_01131] Identifier Class Template** d Health Management shall provide a [Identifier](#page-22-5) class, which represents uniquely an prototype of a Supervised Entity Prototype/Health Channel Prototype and it identifies its enumera-

template <InterfaceType Id, PrototypeType PrototypeId, typename Enum>

/// definition of the supervised entity Id / health channel Id

constexpr static PrototypeType prototypeId = PrototypeId;

[Identifier](#page-22-5) is used by the generated classes SupervisedEntity and

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

/// definition of all checkpoints/health statuses of this SE

c*[\(RS\\_PHM\\_00101,](#page-11-2) [RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

constexpr static InterfaceType id = Id;

c*[\(RS\\_PHM\\_00101,](#page-11-2) [RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

/// definition of the prototype Id,

using EnumType = Enum;

<span id="page-22-4"></span>AUTOSAR AP Release 18-03

<span id="page-23-1"></span>**[SWS\_PHM\_01132] SupervisedEntity Class Template** d Health Management shall provide a SupervisedEntity class template which shall inherit from [PHM](#page-4-4) and

class SupervisedEntity<Identifier<InterfaceId, PrototypeId, Enum>>

explicit SupervisedEntity(PHM& phm) : PHM{phm} {}

<span id="page-23-2"></span>**[SWS\_PHM\_01122] HealthChannel Class Template** d Health Management shall provide a HealthChannel class template which shall inherit from [PHM](#page-4-4) and which shall

class HealthChannel<Identifier<InterfaceId, PrototypeId, Enum>>

explicit HealthChannel(PHM& phm) : PHM{phm} {}

<span id="page-23-0"></span>**[SWS\_PHM\_01010] PHM Class** d The Health Management shall provide a C++ class named PHM, which shall be responsible for the establishment of the communication with the PHM Daemons and the establishment of the supervision executed locally and which shall contain a copy-constructor and two protected methods (used by Super-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

void ReportHealthStatus(Enum t);

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09257\)](#page-10-6)*

visedEntity and HealthChannel).

template <InterfaceType InterfaceId, PrototypeType PrototypeId, typename Enum>

template <InterfaceType InterfaceId, PrototypeType PrototypeId, typename Enum>

**8.1.2.2.3 SupervisedEntity**

: private PHM

public:

**8.1.2.2.4 HealthChannel**

: private PHM

public:

{

};

{

};

**8.1.2.2.5 [PHM](#page-4-4)**

24 of 41

which shall provide a method to report [Checkpoints](#page-4-3).

void ReportCheckpoint(Enum t);

c*[\(RS\\_PHM\\_00003,](#page-11-1) [RS\\_PHM\\_00101,](#page-11-2) [RS\\_HM\\_09254\)](#page-10-3)*

provide a method to report HealthStatuss.

AUTOSAR AP Release 18-03

<sup>1</sup> class PHM

<sup>3</sup> public: <sup>4</sup> PHM() {

<sup>8</sup> PHM(PHM& phm) {

coding guidelines.

custom implementation.

<sup>5</sup> // implementation-specific

<sup>10</sup> // implementation-specific, shallow-copy

<sup>16</sup> // Probably the move constructor does not make sense.

<sup>14</sup> // remaining special member functions and destructor according to C++14

<sup>15</sup> // It is implementation specific if they are delete, default or have

<sup>19</sup> void ReportCheckpoint(InterfaceType supervisedEntityId, PrototypeType

<sup>21</sup> void ReportHealthStatus(InterfaceType healthChannelId, PrototypeType

c*[\(RS\\_PHM\\_00101,](#page-11-2) [RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

<span id="page-24-0"></span>**8.1.2.3 Daisy Chaining Related Types (Non-generated)**

Daisy chaining is not supported in this AUTOSAR release.

<span id="page-24-1"></span>**8.1.2.4 Error and Exception Types**

prototypeId, InstanceType instanceId, EnumUnderlyingType checkpointId);

prototypeId, InstanceType instanceId, EnumUnderlyingType healthStatusId)

The ara::phm API make use of C++ exceptions to notify the user of the API about any errors occurred. ara::phm API does hereby strictly follow [\[9,](#page-7-11) AUTOSAR CPP14 guidelines] regarding exception usage. I.e. there is a clean separation of exception types into Unchecked Exceptions and Checked Exceptions, which ara::phm

The former ones (i.e., Unchecked Exceptions) can basically occur in *any* ara::phm API call, are not formally modeled in the Manifest, and are fully implementation specific.

The latter ones (i.e., Unchecked Exceptions) are not used by Health Manage-

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

<sup>2</sup> {

7

9

11

13

17

20

<sup>22</sup> }; 23

<sup>6</sup> }

<sup>12</sup> }

<sup>18</sup> protected:

;

API builds upon.

ment API.

25 of 41

AUTOSAR AP Release 18-03

The usage of E2E communication protection for Health Management is not

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

<span id="page-25-0"></span>**8.1.2.5 E2E Related Data Types**

standardized.

26 of 41

AUTOSAR AP Release 18-03

<span id="page-26-5"></span>**[SWS\_PHM\_01123] Creation of a SupervisedEntity** d The Health Management shall provide constructor for class SupervisedEntity accepting the reference to

**[SWS\_PHM\_01127] ReportCheckpoint** d The Health Management shall provide a

Where Enum is defined by the class template SupervisedEntity c

<span id="page-26-4"></span>**[SWS\_PHM\_00457] Creation of a HealthChannel** d The Health Management shall

<span id="page-26-9"></span>**[SWS\_PHM\_01128] ReportHealthStatus** d The Health Management shall provide a

Where Enum is defined by the class template HealthChannel c*[\(RS\\_PHM\\_00102,](#page-11-3)*

<span id="page-26-6"></span>**[SWS\_PHM\_00458] Creation of PHM service interface** d The Health Management

<span id="page-26-7"></span>**[SWS\_PHM\_01124] Copy constructor for the use by SupervisedEntity and by HealthChannel** d The Health Management shall provide a copy default constructor

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

c*[\(RS\\_PHM\\_00101,](#page-11-2) [RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

provide constructor for class HealthChannel accepting the reference to [PHM](#page-4-4).

<span id="page-26-0"></span>**8.1.3 API Reference**

[PHM](#page-4-4).

<span id="page-26-1"></span>**8.1.3.1 SupervisedEntity API**

SupervisedEntity(PHM& phm): PHM{phm}

void ReportCheckpoint(Enum t);

*[\(RS\\_PHM\\_00101,](#page-11-2) [RS\\_HM\\_09254\)](#page-10-3)*

HealthChannel(PHM& phm): PHM{phm}

void ReportHealthStatus(Enum t);

shall provide a default constructor for class [PHM](#page-4-4).

*[RS\\_HM\\_09257\)](#page-10-6)*

<span id="page-26-3"></span>**8.1.3.3 [PHM](#page-4-4) API**

PHM()

27 of 41

for class [PHM](#page-4-4).

PHM(PHM& phm)

c*[\(RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09257,](#page-10-6) [RS\\_HM\\_09240\)](#page-10-4)*

method ReportHealthStatus, provided by HealthChannel.

<span id="page-26-2"></span>**8.1.3.2 HealthChannel API**

<span id="page-26-8"></span>c*[\(RS\\_PHM\\_00101,](#page-11-2) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09240\)](#page-10-4)*

method ReportCheckpoint, provided by SupervisedEntity.

AUTOSAR AP Release 18-03

c*[\(RS\\_PHM\\_00101,](#page-11-2) [RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09254,](#page-10-3) [RS\\_HM\\_09257\)](#page-10-6)*

c*[\(RS\\_PHM\\_00101,](#page-11-2) [RS\\_HM\\_09254\)](#page-10-3)*

c*[\(RS\\_PHM\\_00102,](#page-11-3) [RS\\_HM\\_09257\)](#page-10-6)*

28 of 41

<span id="page-27-0"></span>**8.1.3.4 Forward supervision state (daisy-chain)**

This feature is not supported by this AUTOSAR release.

<span id="page-27-1"></span>**[SWS\_PHM\_01125] ReportCheckpoint** d The Health Management shall provide a protected method ReportCheckpoint, provided by [PHM](#page-4-4), used by SupervisedEntity.

<span id="page-27-2"></span>**[SWS\_PHM\_01126] ReportHealthStatus** d The Health Management shall provide a protected method ReportHealthStatus, provided by [PHM](#page-4-4), used by HealthChannel.

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

EnumUnderlyingType checkpointId);

EnumUnderlyingType healthStatusId);

AUTOSAR AP Release 18-03

void ReportCheckpoint(InterfaceType supervisedEntityId, PrototypeType prototypeId, InstanceType instanceId,

void ReportHealthStatus(InterfaceType healthChannelId, PrototypeType prototypeId, InstanceType instanceId,

<span id="page-28-0"></span>**A Not applicable requirements**

demonstrator.

<span id="page-28-2"></span>**B.1 Application**

1 #include "ara/phm/HealthChannel.hpp"

3 #include "ara/phm/SupervisedEntity.hpp"

13 // namespace with non-generated phm code

24 << "PHM Demo" << std::endl

Prototype0::prototypeId)

17 using namespace ara::phm::supervised\_entities; 18 using namespace ara::phm::health\_channels;

16 // namespaces with the generated code

6 #include "ara/phm/health\_channels/TyrePressure.hpp" 7 #include "ara/phm/supervised\_entities/Engine.hpp" 8 #include "ara/phm/supervised\_entities/Wheel.hpp"

2 #include "ara/phm/PHM.hpp"

14 using namespace ara::phm;

23 std::cout << std::endl

29 << std::endl;

::endl;

code 11 #include <typeinfo>

4

9

12

15

19

21 { 22

20 int main()

29 of 41

scope of this release. c*[\(RS\\_PHM\\_00108,](#page-11-0) [RS\\_PHM\\_00109\)](#page-11-4)*

<span id="page-28-1"></span>**B Example implementation of ara::phm**

The following listing shows an example adaptive application. It has:

3. WheelPressure [Health Channel](#page-5-3) that is in four instances

1. Engine [Supervised Entity](#page-5-1) that is a single instance

2. Wheel [Supervised Entity](#page-5-1) that is in four instances

instance, enum), this is cleanly encapsulated by the API.

5 // generated files with the Supervised Entities and Health Channels.

<span id="page-28-3"></span>**[SWS\_PHM\_NA]** d These requirements are not applicable as they are not within the

This chapter provides an example implementation of ara::phm API. This chapter is informative. It can be used as a user manual, as an implementation hint or as an initial

There are no explicit integer identifiers in the application code (for supervised entity,

10 // this file is just for the purpose of the demonstration, they are not needed in production

25 << "for each supervised entity prototype, e.g. engine::Prototype0, there is " 26 << "a type with 3 attributes, available for the application: " << std::endl; 27 std::cout << "Id of engine Supervised Entity: " << engine::Prototype0::interfaceId << std

28 std::cout << "Id of engine0 Supervised Entity Prototype: " << static\_cast<int>(engine::

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

AUTOSAR AP Release 18-03

std::cout << "Enum type for engine: " << typeid(engine::Prototype0::EnumType).name() <<

std::cout << std::endl << "example 1: single prototype of SE (engine) with 3 checkpoints"

std::cout << std::endl << "example 2: four prototypes of the same SE (wheel), each with 4

std::cout << std::endl << "Creating phm" << std::endl;

SupervisedEntity<engine::Prototype0> engine0{phm};

 SupervisedEntity<wheel::Prototype0> wheel0{phm}; SupervisedEntity<wheel::Prototype1> wheel1{phm}; SupervisedEntity<wheel::Prototype2> wheel2{phm}; SupervisedEntity<wheel::Prototype3> wheel3{phm};

 wheel0.ReportCheckpoint(wheel::Checkpoints::Started); wheel0.ReportCheckpoint(wheel::Checkpoints::Finished);

 wheel1.ReportCheckpoint(wheel::Checkpoints::Started); wheel1.ReportCheckpoint(wheel::Checkpoints::Finished);

 wheel2.ReportCheckpoint(wheel::Checkpoints::Started); wheel2.ReportCheckpoint(wheel::Checkpoints::Finished);

 wheel3.ReportCheckpoint(wheel::Checkpoints::Started); wheel3.ReportCheckpoint(wheel::Checkpoints::Finished);

 HealthChannel<tyre\_pressure::Prototype0> tyre0{phm}; HealthChannel<tyre\_pressure::Prototype1> tyre1{phm}; HealthChannel<tyre\_pressure::Prototype2> tyre2{phm}; HealthChannel<tyre\_pressure::Prototype3> tyre3{phm};

 tyre0.ReportHealthStatus(tyre\_pressure::HealthStatuses::Low); tyre0.ReportHealthStatus(tyre\_pressure::HealthStatuses::Ok);

tyre1.ReportHealthStatus(tyre\_pressure::HealthStatuses::Ok);

tyre2.ReportHealthStatus(tyre\_pressure::HealthStatuses::High);

tyre3.ReportHealthStatus(tyre\_pressure::HealthStatuses::VeryLow);

This example application generates the following text output:

// example 3: four prototypes of the type wheel pressure health status

std::cout << "- prototype 0 - with 2 health statuses reported" << std::endl;

std::cout << std::endl << "example 3: four prototypes of the type (wheel pressure health

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

std::cout << "- prototype 0" << std::endl;

std::cout << "- prototype 1" << std::endl;

std::cout << "- prototype 2" << std::endl;

std::cout << "- prototype 3" << std::endl;

std::cout << "- prototype 1" << std::endl;

std::cout << "- prototype 2" << std::endl;

std::cout << "- prototype 3" << std::endl;

status)" << std::endl;

std::cout << "- prototype 0" << std::endl;

checkpoints" << std::endl;

// example 1: single prototype of SE (engine0) with 3 checkpoints

engine0.ReportCheckpoint(engine::Checkpoints::InitializingFinished);

// example 2: four prototypes of the same SE, each with 2 checkpoints

 engine0.ReportCheckpoint(engine::Checkpoints::Initializing); engine0.ReportCheckpoint(engine::Checkpoints::StartupTest);

std::endl;

<< std::endl;

PHM phm{};

 

}

return 0;

PHM Demo

30 of 41

AUTOSAR AP Release 18-03

for each supervised entity prototype, e.g. engine::Prototype0, there is a type with 3

 Received checkpoint. Supervised entity:100 Prototype:0 Instance:6921 Checkpoint:0 Received checkpoint. Supervised entity:100 Prototype:0 Instance:6921 Checkpoint:1 Received checkpoint. Supervised entity:100 Prototype:0 Instance:6921 Checkpoint:2

 Received checkpoint. Supervised entity:101 Prototype:0 Instance:6921 Checkpoint:0 Received checkpoint. Supervised entity:101 Prototype:0 Instance:6921 Checkpoint:1

 Received checkpoint. Supervised entity:101 Prototype:1 Instance:6921 Checkpoint:0 Received checkpoint. Supervised entity:101 Prototype:1 Instance:6921 Checkpoint:1

 Received checkpoint. Supervised entity:101 Prototype:2 Instance:6921 Checkpoint:0 Received checkpoint. Supervised entity:101 Prototype:2 Instance:6921 Checkpoint:1

 Received checkpoint. Supervised entity:101 Prototype:3 Instance:6921 Checkpoint:0 Received checkpoint. Supervised entity:101 Prototype:3 Instance:6921 Checkpoint:1

 Received health status. Health channel:102 Prototype:0 Instance:6921 Health status:0 Received health status. Health channel:102 Prototype:0 Instance:6921 Health status:2

Received health status. Health channel:102 Prototype:1 Instance:6921 Health status:2

Received health status. Health channel:102 Prototype:2 Instance:6921 Health status:1

Received health status. Health channel:102 Prototype:3 Instance:6921 Health status:3

The following information is generated out of the configuration files:

1. namespace of [Supervised Entity](#page-5-1) or [Health Channel](#page-5-3)

2. a separate type for each [Supervised Entity](#page-5-1) or [Health Channel](#page-5-3)

3. a separate enumeration for the list of possible [Checkpoints](#page-4-3) or [Health Sta-](#page-5-4)

4. a separate type for each instance of [Supervised Entity](#page-5-1) or [Health Chan-](#page-5-3)

The following two files show the generated types for the example application for [Su-](#page-5-1)

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

Enum type for engine: N3ara3phm19supervised\_entities6engine11CheckpointsE

example 2: four prototypes of the same SE (wheel), each with 4 checkpoints

example 3: four prototypes of the type (wheel pressure health status)

- prototype 0 - with 2 health statuses reported

<span id="page-30-0"></span>**B.2 PHM Generated code**

attributes, available for the application:

example 1: single prototype of SE (engine) with 3 checkpoints

Id of engine Supervised Entity: 100

Creating phm

- prototype 0

- prototype 0

- prototype 1

- prototype 2

- prototype 3

- prototype 1

- prototype 2

- prototype 3

[tuses](#page-5-4)

[nel](#page-5-3).

Engine:

31 of 41

[pervised Entitys](#page-5-1):

#include "ara/phm/PHM.hpp"

 #ifndef \_ARA\_PHM\_SUPERVISED\_ENTITIES\_ENGINE\_HPP #define \_ARA\_PHM\_SUPERVISED\_ENTITIES\_ENGINE\_HPP

Id of engine0 Supervised Entity Prototype: 0

AUTOSAR AP Release 18-03

{

 { 

 { 

 { 

{

 }; 

{

 { 

 { 

 { 

{

 }; 

namespace ara

namespace phm

namespace engine

 Initializing = 0U, StartupTest = 1U,

InitializingFinished = 2U

 using Prototype0 = SE<0U>; } // namespace engine

#include "ara/phm/PHM.hpp"

namespace supervised\_entities

 } // namespace phm } // namespace ara

Wheel:

namespace ara

namespace phm

namespace wheel

 Started = 0U, Finished = 1U

template <PrototypeType PrototypeId>

} // namespace supervised\_entities

namespace supervised\_entities

 // definition of all health statuses of this SE enum class Checkpoints : EnumUnderlyingType

using SE = Identifier<100U, PrototypeId, Checkpoints>;

#endif // \_ARA\_PHM\_SUPERVISED\_ENTITIES\_ENGINE\_HPP

 #ifndef \_ARA\_PHM\_SUPERVISED\_ENTITIES\_WHEEL\_HPP #define \_ARA\_PHM\_SUPERVISED\_ENTITIES\_WHEEL\_HPP

 // definition of all checkpoints of this SE enum class Checkpoints : EnumUnderlyingType

using SE = Identifier<101U, PrototypeId, Checkpoints>;

#endif // \_ARA\_PHM\_SUPERVISED\_ENTITIES\_WHEEL\_HPP

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

template <PrototypeType PrototypeId>

} // namespace supervised\_entities

 using Prototype0 = SE<0>; using Prototype1 = SE<1>; using Prototype2 = SE<2>; using Prototype3 = SE<3>; } // namespace wheel

 } // namespace phm } // namespace ara

32 of 41

// definition of the supervised entity prototype - with prototype ID

AUTOSAR AP Release 18-03

A similar code is generated for [Health Channels](#page-5-3):

 #ifndef \_ARA\_PHM\_HEALTH\_CHANNELS\_TYREPRESSURE\_HPP #define \_ARA\_PHM\_HEALTH\_CHANNELS\_TYREPRESSURE\_HPP

 // definition of all possible health statuses enum class HealthStatuses : EnumUnderlyingType

template <PrototypeType PrototypeId>

 using Prototype0 = HC<0>; using Prototype1 = HC<1>; using Prototype2 = HC<2>; using Prototype3 = HC<3>; } // namespace tyre\_pressure } // namespace health\_channels

PHM.hpp (simplified): #ifndef \_ARA\_PHM\_PHM\_HPP #define \_ARA\_PHM\_PHM\_HPP

 #include <cstdint> #include <iostream> #include <type\_traits> #include <unistd.h>

// non-generated code

namespace ara

33 of 41

 } // namespace phm } // namespace ara

// definition of the supervised entity - with the SE ID

#endif // \_ARA\_PHM\_HEALTH\_CHANNELS\_TYREPRESSURE\_HPP

<span id="page-32-0"></span>**B.3 PHM Non-generated code**

using HC = Identifier<102U, PrototypeId, HealthStatuses>;

// definition of the supervised entity prototype - with prototype ID

PHM operates fully based on the xml/json configuration.

Class PHM provides supervision checks executed locally and it provides a communication with remote PHM daemons. It sees [Checkpoints](#page-4-3)/[Health Statuses](#page-5-4) as a tuples of 3 integers (id, instance id, serialized enum value), taking together 4 bytes.

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

#include "ara/phm/PHM.hpp"

namespace health\_channels

namespace tyre\_pressure

namespace ara

namespace phm

 Low = 0U, High = 1U, Ok = 2U, VeryLow = 3, VeryHigh = 4

{

 { 

 { 

 { 

{

 }; 

{

AUTOSAR AP Release 18-03

namespace phm

class PHM

public:

protected:

private:

struct Identifier

InstanceType instanceId;

using EnumType = Enum;

#endif // \_ARA\_PHM\_PHM\_HPP

#include "ara/phm/PHM.hpp"

template <typename T>

 } // namespace phm } // namespace ara

namespace ara

namespace phm

34 of 41

/// definition of the prototype Id,

struct DependentFalse : std::false\_type

~PHM() = default;

 using InterfaceType = uint16\_t; using PrototypeType = uint8\_t; using InstanceType = int32\_t; using EnumUnderlyingType = uint8\_t;

PHM() : instanceId{getpid()} {}

PHM(PHM& phm) : instanceId{phm.instanceId} {}

 void ReportCheckpoint(InterfaceType supervisedEntityId, PrototypeType prototypeId, InstanceType instanceId,

EnumUnderlyingType checkpointId);

 void ReportHealthStatus(InterfaceType healthChannelId, PrototypeType prototypeId, InstanceType instanceId,

InstanceType GetInstanceId() { return instanceId; };

EnumUnderlyingType healthStatusId);

 /// definition of the supervised entity Id / health channel Id constexpr static InterfaceType interfaceId = InterfaceId;

constexpr static PrototypeType prototypeId = PrototypeId;

 void PHM::ReportCheckpoint(InterfaceType supervisedEntityId, PrototypeType prototypeId, InstanceType instanceId,

/// definition of all checkpoints/health statuses of this SE

PHM.cpp (simplified - the methods only print out the identifiers):

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

 // An identifier for each Supervised Entity prototype or Health Channel prototype template <InterfaceType InterfaceId, PrototypeType PrototypeId, typename Enum>

 { 

 }; 

 { 

 }; 

 { };

{

 { 

{

AUTOSAR AP Release 18-03

EnumUnderlyingType checkpointId)

<< " Instance:" << static\_cast<int>(instanceId)

 void PHM::ReportHealthStatus(InterfaceType healthChannelId, PrototypeType prototypeId, InstanceType instanceId,

EnumUnderlyingType healthStatusId)

<< " Instance:" << static\_cast<int>(instanceId)

<< "Supervised entity:" << +supervisedEntityId << " Prototype:" << static\_cast<

<< "Health channel:" << +healthChannelId << " Prototype:" << static\_cast<int>(

The class PHM is used by classes SupervisedEntity and HealthChannel, which are template classes over the generated types. Moreover, they also inherit from PHM to have a access it its protected methods (it is a has-a relationship realized with private

static\_assert(DependentFalse<T>::value, "SupervisedEntity must be created using Identifier

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

 template <InterfaceType Id, PrototypeType PrototypeId, typename Enum> class SupervisedEntity<Identifier<Id, PrototypeId, Enum>> : private PHM

template <InterfaceType Id, PrototypeType PrototypeId, typename Enum>

auto checkpointId = static\_cast<std::underlying\_type\_t<Enum>>(t);

void SupervisedEntity<Identifier<Id, PrototypeId, Enum>>::ReportCheckpoint(Enum t)

explicit SupervisedEntity(PHM& phm) : PHM{phm} {}

<< " Health status:" << static\_cast<int>(healthStatusId) << std::endl;

<< " Checkpoint:" << static\_cast<int>(checkpointId) << std::endl;

std::cout << " Received checkpoint. "

std::cout << " Received health status. "

int>(prototypeId)

prototypeId)

 } // namespace phm } // namespace ara

inheritance).

 #include <cstdint> #include <iostream> #include <type\_traits>

namespace ara

namespace phm

SupervisedEntity.hpp:

#include "ara/phm/PHM.hpp"

using namespace ara::phm;

 template <typename T> class SupervisedEntity

template");

void ReportCheckpoint(Enum t);

 #ifndef \_ARA\_PHM\_SUPERVISEDENTITY\_HPP #define \_ARA\_PHM\_SUPERVISEDENTITY\_HPP

 { 

 } 

 { 

}

{

 { 

{

 }; 

{

 }; 

{

public:

35 of 41

AUTOSAR AP Release 18-03

PHM::ReportCheckpoint(Id, PrototypeId, GetInstanceId(), checkpointId);

introduce differences to SupervisedEntity):

explicit HealthChannel(PHM& phm) : PHM{phm} {}

<span id="page-35-0"></span>**C Mentioned Class Tables**

void ReportHealthStatus(Enum t);

 #ifndef \_ARA\_PHM\_HEALTHCHANNEL\_HPP #define \_ARA\_PHM\_HEALTHCHANNEL\_HPP

HealthChannel.hpp (right now looking similar, but we assume that new use cases will

static\_assert(DependentFalse<T>::value, "HealthChannel must be created using Identifier

 template <InterfaceType Id, PrototypeType PrototypeId, typename Enum> class HealthChannel<Identifier<Id, PrototypeId, Enum>> : private PHM

template <InterfaceType Id, PrototypeType PrototypeId, typename Enum>

auto healthStatusId = static\_cast<std::underlying\_type\_t<Enum>>(t);

void HealthChannel<Identifier<Id, PrototypeId, Enum>>::ReportHealthStatus(Enum t)

PHM::ReportHealthStatus(Id, PrototypeId, GetInstanceId(), healthStatusId);

directly in the scope of describing specific meta-model semantics.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

{

 { 

{

 }; 

{

 }; 

{

}

#endif

36 of 41

 } // namespace phm } // namespace ara

public:

}

#endif

 } // namespace phm } // namespace ara

 #include <cstdint> #include <iostream> #include <type\_traits>

namespace ara

namespace phm

 template <typename T> class HealthChannel

template");

#include <ara/phm/PHM.hpp>

AUTOSAR AP Release 18-03

concrete case) either a complete replacement or a

indicate the reporting of this Checkpoint to the

Document ID 851: AUTOSAR\_SWS\_HealthManagement

*Class HealthChannel* **(abstract)**

<span id="page-36-1"></span>Management

*Attribute Type Mul. Kind Note* – – – – –

*Class ImplementationProps* **(abstract)**

*Base ARObject*, *[Referrable](#page-39-1)*

*Class* **PhmCheckpoint**

checkpointI

d

37 of 41

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::PlatformHealth

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft

<span id="page-36-3"></span>**Table C.1: HealthChannel**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete

*Subclasses* BswSchedulerNamePrefix, ExecutableEntityActivationReason, SectionNamePrefix,

prefix.

<span id="page-36-2"></span>**Table C.2: ImplementationProps**

*Note* This meta-class provides the ability to implement a checkpoint for interaction with the

PositiveInteger 1 attr Defines the numeric value which is used to

**Tags:** atp.Status=draft

Phm.

**Table C.3: PhmCheckpoint**

— AUTOSAR CONFIDENTIAL —

<span id="page-36-0"></span>symbol CIdentifier 1 attr The symbol to be used as (depending on the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-39-1)*

Platform Health Management Supervised Entity.

*Note* This element defines the source of a health channel.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-39-1) Subclasses* HealthChannelExternalStatus, HealthChannelSupervision

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

[SymbolProps,](#page-40-0) SymbolicNameProps

*Attribute Type Mul. Kind Note*

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

replacement or a prefix when generating code artifacts.

AUTOSAR AP Release 18-03

indicate the reporting of this Health Channel to the

indicate the indication of this status the Phm.

Document ID 851: AUTOSAR\_SWS\_HealthManagement

*Class* **PhmHealthChannelInterface**

Interfaces

status [PhmHealthCha](#page-37-2)

[nnelStatus](#page-37-2)

*Class* **PhmHealthChannelStatus**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **PhmSupervisedEntityInterface**

*Attribute Type Mul. Kind Note*

Interfaces

38 of 41

healthChan nelId

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class provides the ability to implement a PortInterface for interaction with

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

*[PlatformHealthManagementInterface](#page-39-2)*, *PortInterface*, *[Referrable](#page-39-1)*

**Tags:** atp.Status=draft; atp.recommendedPackage=PlatformHealthManagement

*CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

**Tags:** atp.Status=draft

<span id="page-37-2"></span>**Tags:** atp.Status=draft

<span id="page-37-0"></span>**Tags:** atp.Status=draft

\* aggr Defines the possible set of status information available to the health channel.

PositiveInteger 1 attr Defines the numeric value which is used to

Phm.

**Table C.4: PhmHealthChannelInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* The PhmHealthChannelStatus specifies one possible status of the health channel.

*Base ARObject*, *AtpFeature*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-39-1)*

statusId PositiveInteger 1 attr Defines the numeric value which is used to

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class provides the ability to implement a PortInterface for interaction with

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

*[PlatformHealthManagementInterface](#page-39-2)*, *PortInterface*, *[Referrable](#page-39-1)*

— AUTOSAR CONFIDENTIAL —

the Platform Health Management Supervised Entity.

**Table C.5: PhmHealthChannelStatus**

**Tags:** atp.Status=draft; atp.recommendedPackage=PlatformHealthManagement

*CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

the Platform Health Management Health Channel.

<span id="page-37-1"></span>AUTOSAR AP Release 18-03

with this Supervised Entity when calling the Phm.

of a PlatformHealthManagementContribution.

**Tags:** atp.Splitkey=shortName; atp.Status=draft

**Tags:** atp.Splitkey=shortName; atp.Status=draft

**Tags:** atp.Splitkey=shortName; atp.Status=draft

**Tags:** atp.Splitkey=shortName; atp.Status=draft

**Tags:** atp.Splitkey=shortName; atp.Status=draft

Document ID 851: AUTOSAR\_SWS\_HealthManagement

a PlatformHealthManagementContribution.

PlatformHealthManagementContribution.

PlatformHealthManagementContribution.

PlatformHealthManagementContribution.

\* aggr Collection of GlobalSupervisions in the context of

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

\* aggr Collection of checkpoints in the context of a

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

xml.sequenceOffset=30

xml.sequenceOffset=30

[HealthChannel](#page-36-1) \* aggr Collection of HealthChannels in the context of a

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=10

xml.sequenceOffset=40

xml.sequenceOffset=50

\* aggr Defines the set of checkpoints which can be reported on this supervised entity.

**Tags:** atp.Status=draft

<span id="page-38-0"></span>**Tags:** atp.Status=draft

PositiveInteger 1 attr Defines the numeric value which is used to interact

**Tags:** atp.ManifestKind=ApplicationManifest; atp.Status=draft; atp.recommended

**Table C.6: PhmSupervisedEntityInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::PlatformHealth

*Note* This element defines a contribution to the Platform Health Management.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-39-1)*, *UploadablePackageElement*

action Action \* aggr Collection of Actions and ActionLists in the context

arbitration Arbitration \* aggr Collection of Arbitrations in the context of a

Package=PlatformHealthManagementContributions

*Attribute Type Mul. Kind Note*

*Class* **PlatformHealthManagementContribution**

*Attribute Type Mul. Kind Note*

Management

checkpoint SupervisionCh

ion

globalSuper vision

healthChan

nel

39 of 41

eckpoint

GlobalSupervis

checkpoint [PhmCheckpoin](#page-36-2) [t](#page-36-2)

supervised EntityId

AUTOSAR AP Release 18-03

*Attribute Type Mul. Kind Note*

*Class PlatformHealthManagementInterface* **(abstract)**

**Tags:** atp.Status=draft

*PortInterface*, *[Referrable](#page-39-1)*

*Attribute Type Mul. Kind Note* – – – – –

namespace borders).

*Attribute Type Mul. Kind Note*

ShortNameFra

gment

*Class Referrable* **(abstract)**

*Base ARObject*

shortName Fragment

40 of 41

interaction with Platform Health Management.

*Subclasses* [PhmHealthChannelInterface,](#page-37-1) [PhmSupervisedEntityInterface](#page-37-0)

process Process 0..1 ref Reference to the Process this PhmContribution

**Table C.7: PlatformHealthManagementContribution**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class provides the abstract ability to define a PortInterface for the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-39-1"></span>**Table C.8: PlatformHealthManagementInterface**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClient

<span id="page-39-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

**Table C.9: Referrable**

— AUTOSAR CONFIDENTIAL —

DebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, EventHandler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *[ImplementationProps](#page-36-3)*, LinSlaveConfigIdent, ModeTransition, *Multilanguage*

ServerEntry, BswVariableAccess, CouplingPortTrafficClassAssignment, Diagnostic

*Referrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

reference.

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

Document ID 851: AUTOSAR\_SWS\_HealthManagement

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

*Note* Instances of this class can be referred to by their identifier (while adhering to

*CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

shall be applied to.

<span id="page-39-2"></span>**Tags:** atp.Status=draft xml.sequenceOffset=90

AUTOSAR AP Release 18-03

*Class* **SymbolProps**

41 of 41

RTE source code.

*Base ARObject*, *[ImplementationProps](#page-36-3)*, *[Referrable](#page-39-1) Attribute Type Mul. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This meta-class represents the ability to attach with the symbol attribute a symbolic

**Table C.10: SymbolProps**

— AUTOSAR CONFIDENTIAL —

Document ID 851: AUTOSAR\_SWS\_HealthManagement

<span id="page-40-0"></span>name that is conform to C language requirements to another meta-class, e.g. AtomicSwComponentType, that is a potential subject to a name clash on the level of

AUTOSAR AP Release 18-03