**Document Title** Requirements of State

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 909

Management

**Document Change History**

• No content changes

safety

considered

published

• No content changes

• No content changes

intended design

• Initial release

1 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

• Added requirements regarding functional

• Changed Document Status from Final to

• Updated requirements due to reworked

• Requirements from RS-Safety

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Requirements Specification](#page-7-0) 8

[4 Requirements Tracing](#page-12-0) 13

[5 References](#page-13-0) 14

[A History of Constraints and Specification Items](#page-14-0) 15

[to AUTOSAR Release R23-11](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [A.1.1 Added Requirements in R23-11](#page-14-2) . . . . . . . . . . . . . . . . . 15 [A.1.2 Changed Requirements in R23-11](#page-14-3) . . . . . . . . . . . . . . . . 15 [A.1.3 Deleted Requirements in R23-11](#page-14-4) . . . . . . . . . . . . . . . . . 15 [A.1.4 Added Constraints in R23-11](#page-14-5) . . . . . . . . . . . . . . . . . . . 15 [A.1.5 Changed Constraints in R23-11](#page-14-6) . . . . . . . . . . . . . . . . . 15 [A.1.6 Deleted Constraints in R23-11](#page-14-7) . . . . . . . . . . . . . . . . . . 15

[to AUTOSAR Release R22-11](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [A.2.1 Added Requirements in R22-11](#page-15-1) . . . . . . . . . . . . . . . . . 16 [A.2.2 Changed Requirements in R22-11](#page-15-2) . . . . . . . . . . . . . . . . 16 [A.2.3 Deleted Requirements in R22-11](#page-15-3) . . . . . . . . . . . . . . . . . 16 [A.2.4 Added Constraints in R22-11](#page-15-4) . . . . . . . . . . . . . . . . . . . 16 [A.2.5 Changed Constraints in R22-11](#page-15-5) . . . . . . . . . . . . . . . . . 16 [A.2.6 Deleted Constraints in R22-11](#page-16-0) . . . . . . . . . . . . . . . . . . 17

[to AUTOSAR Release R21-11](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.3.1 Added Requirements "in R21-11"](#page-16-2) . . . . . . . . . . . . . . . . 17 [A.3.2 Changed Requirements "in R21-11"](#page-16-3) . . . . . . . . . . . . . . . 17 [A.3.3 Deleted Requirements "in R21-11"](#page-16-4) . . . . . . . . . . . . . . . . 17 [A.3.4 Added Constraints "in R21-11"](#page-16-5) . . . . . . . . . . . . . . . . . . 17 [A.3.5 Changed Constraints "in R21-11"](#page-17-0) . . . . . . . . . . . . . . . . 18

[A.1 Constraint and Specification Item History of this document according](#page-14-1)

[A.2 Constraint and Specification Item History of this document according](#page-15-0)

[A.3 Constraint and Specification Item History of this document according](#page-16-1)

3 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[3.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.1 State Management](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.2 Support for Diagnostics](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . 9 [3.2.3 Virtualization support / Hierarchical State Management](#page-9-0) . . . . 10 [3.2.4 Calibration and variant support](#page-9-1) . . . . . . . . . . . . . . . . . . 10 [3.2.5 Dynamic communication paths](#page-10-0) . . . . . . . . . . . . . . . . . . 11 [3.2.6 Recovery actions](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.3 Non-Functional Requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12

[1.1 Document Conventions](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

[A.3.6 Deleted Constraints "in R21-11"](#page-17-1) . . . . . . . . . . . . . . . . . 18

[to AUTOSAR Release R20-11](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.4.1 Added Requirements in R20-11](#page-17-3) . . . . . . . . . . . . . . . . . 18 [A.4.2 Changed Requirements in R20-11](#page-17-4) . . . . . . . . . . . . . . . . 18 [A.4.3 Deleted Requirements in R20-11](#page-17-5) . . . . . . . . . . . . . . . . . 18 [A.4.4 Added Constraints in R20-11](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [A.4.5 Changed Constraints in R20-11](#page-18-1) . . . . . . . . . . . . . . . . . 19 [A.4.6 Deleted Constraints in R20-11](#page-18-2) . . . . . . . . . . . . . . . . . . 19

[to AUTOSAR Release R19-11](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . 19 [A.5.1 Added Requirements in 19-11](#page-18-4) . . . . . . . . . . . . . . . . . . 19 [A.5.2 Changed Requirements in 19-11](#page-18-5) . . . . . . . . . . . . . . . . . 19 [A.5.3 Deleted Requirements in 19-11](#page-18-6) . . . . . . . . . . . . . . . . . . 19 [A.5.4 Added Constraints in 19-11](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [A.5.5 Changed Constraints in 19-11](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [A.5.6 Deleted Constraints in 19-11](#page-19-2) . . . . . . . . . . . . . . . . . . . 20

[to AUTOSAR Release R19-03](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.6.1 Added Requirements in 19-03](#page-19-4) . . . . . . . . . . . . . . . . . . 20 [A.6.2 Changed Requirements in 19-03](#page-19-5) . . . . . . . . . . . . . . . . . 20 [A.6.3 Deleted Requirements in 19-03](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [A.6.4 Added Constraints in 19-03](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21 [A.6.5 Changed Constraints in 19-03](#page-20-2) . . . . . . . . . . . . . . . . . . 21 [A.6.6 Deleted Constraints in 19-03](#page-20-3) . . . . . . . . . . . . . . . . . . . 21

[A.4 Constraint and Specification Item History of this document according](#page-17-2)

[A.5 Constraint and Specification Item History of this document according](#page-18-3)

[A.6 Constraint and Specification Item History of this document according](#page-19-3)

4 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-4-0"></span>**1 Scope of Document**

by the project itself.

This document specifies requirements on [State Management](#page-6-1). [State Manage](#page-6-1)[ment](#page-6-1) implements interfaces of State Manager on the AUTOSAR Adaptive Platform, because [State Management](#page-6-1) is highly project specific and therefor to be implemented

5 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-5-0"></span>**1.1 Document Conventions**

([\[1\]](#page-13-1)).

Traceability ([\[1\]](#page-13-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Terms: Description:**

tracing purposes.

**Term Description**

<span id="page-6-11"></span><span id="page-6-10"></span><span id="page-6-9"></span><span id="page-6-5"></span><span id="page-6-4"></span><span id="page-6-3"></span><span id="page-6-2"></span>Adaptive Application see [\[2\]](#page-13-2) AUTOSAR Glossary Application see [\[2\]](#page-13-2) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[2\]](#page-13-2) AUTOSAR Glossary Executable see [\[2\]](#page-13-2) AUTOSAR Glossary Functional Cluster see [\[2\]](#page-13-2) AUTOSAR Glossary Machine see [\[2\]](#page-13-2) AUTOSAR Glossary Manifest see [\[2\]](#page-13-2) AUTOSAR Glossary Adaptive Platform Foundation see [\[2\]](#page-13-2) AUTOSAR Glossary Adaptive Platform Services see [\[2\]](#page-13-2) AUTOSAR Glossary

The glossary below includes acronyms and abbreviations relevant to the [State Man-](#page-6-1)

<span id="page-6-7"></span>Process A process is a loaded instance of an [Executable](#page-6-2) to be executed

<span id="page-6-15"></span>Execution Management The element of the [AUTOSAR Adaptive Platform](#page-6-4) responsi-

<span id="page-6-1"></span>State Management The element defining modes of operation for [AUTOSAR Adap-](#page-6-4)

<span id="page-6-6"></span>Function Group A [Function Group](#page-6-6) is a set of coherent [Processes](#page-6-7) which

<span id="page-6-8"></span>Function Group State The element of [State Management](#page-6-1) that characterizes the cur-

<span id="page-6-14"></span>Network Management A [Functional Cluster](#page-6-11) within the [Adaptive Platform](#page-6-12)

**Table 2.1: Technical Terms**

The following technical terms used throughout this document are defined in the official [\[2\]](#page-13-2) AUTOSAR Glossary or [\[3\]](#page-13-3) TPS Manifest Specification – they are repeated here for

**Table 2.2: Glossary-defined Technical Terms**

<span id="page-6-12"></span>7 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-6-13"></span>[Machine](#page-6-3) [Manifest](#page-6-10) [\[3\]](#page-13-3). Machine State The state of [Function Group](#page-6-6) "MachineState" with some

ble for the ordered startup and shutdown of the [AUTOSAR Adap-](#page-6-4)

[tive Platform](#page-6-4). It allows flexible definition of functions which

need to be controlled consistently. Depending on the state of the [Function Group](#page-6-6), [Processes](#page-6-7) are started or terminated. [Processes](#page-6-7) can belong to more than one [Function Group](#page-6-8)

"MachineState" is a [Function Group](#page-6-6) with a predefined name, which is mainly used to control [Machine](#page-6-3) lifecycle and [Processes](#page-6-7) of platform level [Applications](#page-6-9). Other [Function](#page-6-6) [Groups](#page-6-6) are sort of general purpose tools used (for example) to

rent status of a set of (functionally coherent) user-level [Appli](#page-6-9)[cations](#page-6-9). The set of [Function Groups](#page-6-6) and their [Function](#page-6-8) [Group States](#page-6-8) is machine specific and are configured in the

[tive Platform](#page-6-4) and [Adaptive Applications](#page-6-5).

are active on the platform at any given time.

[State](#page-6-8) (but at exactly one [Function Group](#page-6-6)).

control [Processes](#page-6-7) of user level [Applications](#page-6-9).

predefined states (Startup/Shutdown/Restart).

[Services](#page-6-12). Part of Communication Management.

[agement](#page-6-1) module that are not included in the AUTOSAR glossary[\[2\]](#page-13-2).

on a [Machine](#page-6-3).

<span id="page-7-0"></span>**3 Requirements Specification**

<span id="page-7-1"></span>**3.1 Functional Overview**

<span id="page-7-2"></span>**3.2 Functional Requirements**

<span id="page-7-3"></span>**3.2.1 State Management**

*Rationale:*

*Supporting Material:*

*Dependencies:* –

**ple sets of [Applications](#page-6-9).** d

–

c*[\(RS\\_Main\\_00050,](#page-12-1) [RS\\_Main\\_00460\)](#page-12-2)*

[agement](#page-6-1).

This chapter describes all requirements driving the work to define the [State Man-](#page-6-1)

This document specifies the requirements regarding the realization of the [State Man](#page-6-1)[agement](#page-6-1) on Adaptive Platform. Only the interfaces and abstract functionality will be

EM, PHM and SM are the main safety relevant functional clusters of the AUTOSAR Adaptive Platform. Consequently, their development may require certain processes to be followed - as recommended in ISO26262 and, for instance, RS\_SAF\_21301 [\[4\]](#page-13-4). A safety argumentation for the AUTOSAR Adaptive Platform, describing functional safety measures and use-cases is provided through Explanation of Safety Overview [\[5\]](#page-13-5).

<span id="page-7-4"></span>**[RS\_SM\_00001]**{DRAFT} **[State Management](#page-6-1) shall coordinate and control multi-**

*Description:* [State Management](#page-6-1) shall allow to change the availability of [Applications](#page-6-9) based on internal decision and/or external requests.

8 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

*Use Case:* Provide interface to influence [State Managements](#page-6-1) internal states.

[State Management](#page-6-1) shall coordinate and control one or multiple sets of [Applications](#page-6-9) ([Function Group State](#page-6-8)) and the platform ([Machine](#page-6-13) [State](#page-6-13)) itself so that the machine behaves as to fulfill the intended system

defined, because [State Management](#page-6-1) is highly project specific.

design of a particular project.

<span id="page-8-1"></span>**[RS\_SM\_00004]**{DRAFT} **[State Management](#page-6-1) shall provide standardized inter-**

interfaces over at least ara::com.

<span id="page-8-3"></span>**[RS\_SM\_00005]**{DRAFT} **[State Management](#page-6-1) internal states.** d

internal states based on external inputs

*Description:* [State Management](#page-6-1) shall support to change [State Managements](#page-6-1) its

project-specific requirements via its provided interfaces.

<span id="page-8-2"></span>**[RS\_SM\_00100]**{DRAFT} **[State Management](#page-6-1) shall support ECU reset** d

Diagnostic [Application](#page-6-9) [\[6\]](#page-13-6) shall support ECUReset according to ISO 14229-1 [\[7\]](#page-13-7). [State Management](#page-6-1) shall handle and coordinate the requests

9 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

*Description:* [State Management](#page-6-1) shall support to reset the ECU.

from Diagnostic [Application](#page-6-9).

Configuration Management"

c*[\(RS\\_Main\\_00060,](#page-12-3) [RS\\_Main\\_01002,](#page-12-4) [RS\\_Main\\_01005\)](#page-12-5)*

[State Management](#page-6-1) implementation shall be portable between different AUTOSAR Adaptive Platform compliant stacks. [State Management](#page-6-1) shall only depend on the standardized interfaces when it interacts with other [Functional Cluster](#page-6-11). Therefor [State Management](#page-6-1) shall provide

Support error reaction of "Platform Health Management", configure [Application](#page-6-9) availability based on "Diagnostic" and "Update and

[State Management](#page-6-1) shall support to implement one or more state machines. [State Management](#page-6-1) shall change its internal states in a project-specific manner based on requests from external inputs via its provided interfaces. [State Management](#page-6-1) may reflect the changes of its internal states based on

**faces.** d

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00260\)](#page-12-6)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00460\)](#page-12-2)*

–

<span id="page-8-0"></span>**3.2.2 Support for Diagnostics**

–

<span id="page-9-0"></span>**3.2.3 Virtualization support / Hierarchical State Management**

instances used in a hierarchically manner.

by instances with a higher priority

**[State Management](#page-6-1) instances.** d

<span id="page-9-1"></span>**3.2.4 Calibration and variant support**

c*[\(RS\\_Main\\_00261,](#page-12-8) [RS\\_Main\\_00360\)](#page-12-9)*

**based on calibration data.** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00511\)](#page-12-7)*

*Dependencies:*

<span id="page-9-3"></span>**[RS\_SM\_00200]**{DRAFT} **[State Management](#page-6-1) shall provide an interface between**

*Description:* [State Management](#page-6-1) shall provide an interface between [State Management](#page-6-1)

<span id="page-9-2"></span>**[RS\_SM\_00300]**{DRAFT} **[State Management](#page-6-1) shall support variant handling**

calibration data to enable only the wanted [Function Groups](#page-6-6).

10 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

depending on read configuration data.

[State Management](#page-6-1) shall evaluate calibration data. [State Management](#page-6-1) should (or not) set [Function Groups](#page-6-6) to specified [Function Group State](#page-6-8)

For different car lines, countries or regions different [Function Groups](#page-6-6) will be allowed to be started. [State Management](#page-6-1) evaluates this information from

In a virtualized/hierarchical environment several instances of [State](#page-6-1)

The components are possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [State Management](#page-6-1) might be used and it should be possible to operate these instances in a hierarchically manner.

[Management](#page-6-1) will be active. Instances with lower priority have to be controlled

<span id="page-10-0"></span>**3.2.5 Dynamic communication paths**

c*[\(RS\\_Main\\_01002,](#page-12-4) [RS\\_Main\\_01005\)](#page-12-5)*

state.

c*[\(RS\\_Main\\_01002,](#page-12-4) [RS\\_Main\\_01005\)](#page-12-5)*

**pending on dynamic communication paths .** d

**paths dynamically.** d

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

<span id="page-10-1"></span>**[RS\_SM\_00400]**{DRAFT} **[State Management](#page-6-1) shall establish communication**

them from [Network Management](#page-6-14).

[State Management](#page-6-1) shall be able to evaluate which communication channels are needed by [Applications](#page-6-9) and therefor by their corresponding [Function](#page-6-6) [Group](#page-6-6). Opening and closing of these channels shall be done by requesting

communication with other ones. Therefore [State Management](#page-6-1) evaluates this

[Applications](#page-6-9) as part of a[Function Group](#page-6-6) will have a need to use

information from configuration and requests [Network Management](#page-6-14) to establish or shutdown the corresponding communication channel.

[State Management](#page-6-1) shall be able to evaluate which [Applications](#page-6-9) and therefor their corresponding [Function Group](#page-6-6) are needed by establishing communication channels. starting and stopping of [Applications](#page-6-9) shall be

[Applications](#page-6-9) as part of a [Function Group](#page-6-6) will have a need to use

communication with other ones. Therefore [State Management](#page-6-1) evaluates this information from configuration and requests [Execution Management](#page-6-15) to set a [Function Group](#page-6-6) (and therefor the related [Applications](#page-6-9)) to a dedicated

<span id="page-10-2"></span>**[RS\_SM\_00401]**{DRAFT} **[State Management](#page-6-1) shall control [Applications](#page-6-9) de-**

11 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

done on request from [Network Management](#page-6-14).

<span id="page-11-3"></span>**[RS\_SM\_00601]**{DRAFT} **State Management shall coordinate recovery actions.** d

<span id="page-11-2"></span>**[RS\_SM\_00600]**{DRAFT} **State Management shall be implemented at least according to the highest safety integrity level from any process that is managed by**

*Description:* State Management shall be implemented at least according to the highest

implemented with an ASIL C.

application or even ECU reset) should be triggered. *Use Case:* PHM supervises a safety critical application. This application fails. PHM

State Management is a central functional cluster to which Platform Health Management reports supervision failures and State Management decides which recovery action (e.g. functional group state change, notification to a safe

detects the issue and reports to SM. SM coordinates the error recovery actions.

safety integrity level from any process that is managed by State Management.

An ASIL C, B and QM Application is running on the adaptive Platform. SM shall

SM manages state changes and recovery actions of all the processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by SM in the system

manage the ASIL C, B and the QM application, therefore SM shall be

12 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

*Description:* State Management shall coordinate recovery actions.

<span id="page-11-0"></span>**3.2.6 Recovery actions**

*Rationale:*

*Supporting Material:*

*AppliesTo:* AP

**State Management.** d

*AppliesTo:* AP *Dependencies:* SM

c*[\(RS\\_SAF\\_10001\)](#page-12-12)*

–

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* SM, PHM

–

c*[\(RS\\_SAF\\_10005,](#page-12-10) [RS\\_SAF\\_10006\)](#page-12-11)*

<span id="page-11-1"></span>**3.3 Non-Functional Requirements**

<span id="page-12-0"></span>**4 Requirements Tracing**

<span id="page-12-3"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-12-4"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-12-5"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

**Requirement Description Satisfied by**

internal control flows

Communication Interface

<span id="page-12-6"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[RS\\_SM\\_00100\]](#page-8-2)

<span id="page-12-9"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_SM\\_00300\]](#page-9-2)

<span id="page-12-7"></span>**[RS\_Main\_00511]** AUTOSAR shall support virtualization [\[RS\\_SM\\_00200\]](#page-9-3)

service-oriented communication

communication paths dynamically

to support safe initialization of software components.

to support safe shutdown and termination of applications, software components, basic software modules

to support safe transition of states in a basic software module, software component, application or service life

**Table 4.1: RequirementsTracing**

13 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

to organize mode management on Application, ECU and System level

Framework towards applications to implement concurrent application

<span id="page-12-1"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

<span id="page-12-8"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

<span id="page-12-2"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-12-12"></span>**[RS\_SAF\_10001]** AUTOSAR shall provide mechanisms

<span id="page-12-10"></span>**[RS\_SAF\_10005]** AUTOSAR shall provide mechanisms

<span id="page-12-11"></span>**[RS\_SAF\_10006]** AUTOSAR shall provide mechanisms

cycle.

and services.

of these.

The following table references the features specified in [\[8\]](#page-13-8) and links to the fulfillments

[\[RS\\_SM\\_00001\]](#page-7-4)

[\[RS\\_SM\\_00004\]](#page-8-1)

[\[RS\\_SM\\_00300\]](#page-9-2)

[\[RS\\_SM\\_00600\]](#page-11-2)

[\[RS\\_SM\\_00601\]](#page-11-3)

[\[RS\\_SM\\_00601\]](#page-11-3)

[\[RS\\_SM\\_00001\]](#page-7-4) [\[RS\\_SM\\_00005\]](#page-8-3)

[\[RS\\_SM\\_00004\]](#page-8-1) [\[RS\\_SM\\_00400\]](#page-10-1) [\[RS\\_SM\\_00401\]](#page-10-2)

[\[RS\\_SM\\_00004\]](#page-8-1) [\[RS\\_SM\\_00400\]](#page-10-1) [\[RS\\_SM\\_00401\]](#page-10-2)

<span id="page-13-0"></span>**5 References**

<span id="page-13-2"></span>[2] Glossary

Platform

<span id="page-13-1"></span>[1] Standardization Template

<span id="page-13-3"></span>[3] Specification of Manifest

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Safety

<span id="page-13-5"></span>[5] Explanation of Safety Overview

<span id="page-13-6"></span>[6] Specification of Diagnostics

AUTOSAR\_FO\_RS\_Main

<https://www.iso.org>

<span id="page-13-8"></span>[8] Main Requirements

AUTOSAR\_FO\_EXP\_SafetyOverview

AUTOSAR\_AP\_SWS\_Diagnostics

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-13-4"></span>[4] Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic

<span id="page-13-7"></span>[7] Unified diagnostic services (UDS) – Part 1:Application layer (Release 2013-03)

14 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-14-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release R23-11**

<span id="page-14-2"></span>**A.1.1 Added Requirements in R23-11**

<span id="page-14-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-14-4"></span>**A.1.3 Deleted Requirements in R23-11**

<span id="page-14-5"></span>**A.1.4 Added Constraints in R23-11**

<span id="page-14-6"></span>**A.1.5 Changed Constraints in R23-11**

<span id="page-14-7"></span>**A.1.6 Deleted Constraints in R23-11**

none

none

none

none

none

none

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-14-1"></span>**A.1 Constraint and Specification Item History of this document**

15 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-15-0"></span>**A.2 Constraint and Specification Item History of this document**

**Table A.1: Added Requirements in R22-11**

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.2: Changed Requirements in R22-11**

**Table A.3: Deleted Requirements in R22-11**

16 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

State Management shall be implemented at least according to the highest

[State Management](#page-6-1) shall control [Applications](#page-6-9) depending on dynamic

safety integrity level from any process that is managed by State

**according to AUTOSAR Release R22-11**

[\[RS\\_SM\\_00601\]](#page-11-3) State Management shall coordinate recovery actions.

communication paths .

[RS\_SM\_00101] [State Management](#page-6-1) shall support diagnostic reset cause

Management.

<span id="page-15-1"></span>**A.2.1 Added Requirements in R22-11**

<span id="page-15-2"></span>**A.2.2 Changed Requirements in R22-11**

<span id="page-15-3"></span>**A.2.3 Deleted Requirements in R22-11**

<span id="page-15-4"></span>**A.2.4 Added Constraints in R22-11**

<span id="page-15-5"></span>**A.2.5 Changed Constraints in R22-11**

**Number Heading**

**Number Heading**

**Number Heading**

[\[RS\\_SM\\_00600\]](#page-11-2)

[\[RS\\_SM\\_00401\]](#page-10-2)

none

none

<span id="page-16-0"></span>**A.2.6 Deleted Constraints in R22-11**

<span id="page-16-2"></span>**A.3.1 Added Requirements "in R21-11"**

**Number Heading**

[\[RS\\_SM\\_00001\]](#page-7-4)

[\[RS\\_SM\\_00200\]](#page-9-3)

[\[RS\\_SM\\_00300\]](#page-9-2)

[\[RS\\_SM\\_00401\]](#page-10-2)

none

none

none

<span id="page-16-1"></span>**A.3 Constraint and Specification Item History of this document**

[State Management](#page-6-1) shall coordinate and control multiple sets of

[State Management](#page-6-1) shall provide an interface between [State](#page-6-1)

[State Management](#page-6-1) shall support variant handling based on calibration

[State Management](#page-6-1) shall control [Applications](#page-6-9) depending on dynamic

**according to AUTOSAR Release R21-11**

[Applications](#page-6-9).

[\[RS\\_SM\\_00100\]](#page-8-2) [State Management](#page-6-1) shall support ECU reset

[Management](#page-6-1) instances.

communication paths .

[\[RS\\_SM\\_00005\]](#page-8-3) [State Management](#page-6-1) internal states.

data.

<span id="page-16-3"></span>**A.3.2 Changed Requirements "in R21-11"**

<span id="page-16-4"></span>**A.3.3 Deleted Requirements "in R21-11"**

<span id="page-16-5"></span>**A.3.4 Added Constraints "in R21-11"**

[\[RS\\_SM\\_00004\]](#page-8-1) [State Management](#page-6-1) shall provide standardized interfaces.

[RS\_SM\_00101] [State Management](#page-6-1) shall support diagnostic reset cause

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.4: Added Requirements "in R21-11"**

17 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

none

<span id="page-17-0"></span>**A.3.5 Changed Constraints "in R21-11"**

<span id="page-17-1"></span>**A.3.6 Deleted Constraints "in R21-11"**

<span id="page-17-3"></span>**A.4.1 Added Requirements in R20-11**

[tions](#page-6-9).

data.

<span id="page-17-4"></span>**A.4.2 Changed Requirements in R20-11**

<span id="page-17-5"></span>**A.4.3 Deleted Requirements in R20-11**

[\[RS\\_SM\\_00005\]](#page-8-3) [State Management](#page-6-1) internal states.

[\[RS\\_SM\\_00100\]](#page-8-2) [State Management](#page-6-1) shall support ECU reset

communication paths .

[ment](#page-6-1) instances.

**Number Heading**

[\[RS\\_SM\\_00001\]](#page-7-4)

[\[RS\\_SM\\_00200\]](#page-9-3)

[\[RS\\_SM\\_00300\]](#page-9-2)

[\[RS\\_SM\\_00401\]](#page-10-2)

none

none

<span id="page-17-2"></span>**A.4 Constraint and Specification Item History of this document**

[State Management](#page-6-1) shall coordinate and control multiple sets of [Applica-](#page-6-9)

[State Management](#page-6-1) shall provide an interface between [State Manage-](#page-6-1)

[State Management](#page-6-1) shall support variant handling based on calibration

[State Management](#page-6-1) shall control [Applications](#page-6-9) depending on dynamic

**according to AUTOSAR Release R20-11**

[\[RS\\_SM\\_00004\]](#page-8-1) [State Management](#page-6-1) shall provide standardized interfaces.

[RS\_SM\_00101] [State Management](#page-6-1) shall support diagnostic reset cause

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.5: Added Requirements in R20-11**

18 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

none

none

<span id="page-18-0"></span>**A.4.4 Added Constraints in R20-11**

<span id="page-18-1"></span>**A.4.5 Changed Constraints in R20-11**

<span id="page-18-2"></span>**A.4.6 Deleted Constraints in R20-11**

<span id="page-18-4"></span>**A.5.1 Added Requirements in 19-11**

<span id="page-18-5"></span>**A.5.2 Changed Requirements in 19-11**

<span id="page-18-6"></span>**A.5.3 Deleted Requirements in 19-11**

**Number Heading**

data.

**Number Heading**

[\[RS\\_SM\\_00300\]](#page-9-2)

<span id="page-18-3"></span>**A.5 Constraint and Specification Item History of this document**

**according to AUTOSAR Release R19-11**

[\[RS\\_SM\\_00004\]](#page-8-1) [State Management](#page-6-1) shall provide standardized interfaces.

[RS\_SM\_00500] [State Management](#page-6-1) shall support efficient resource usage.

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.6: Changed Requirements in 19-11**

**Table A.7: Deleted Requirements in 19-11**

19 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[State Management](#page-6-1) shall support variant handling based on calibration

none

none

none

none

<span id="page-19-0"></span>**A.5.4 Added Constraints in 19-11**

<span id="page-19-1"></span>**A.5.5 Changed Constraints in 19-11**

<span id="page-19-2"></span>**A.5.6 Deleted Constraints in 19-11**

<span id="page-19-4"></span>**A.6.1 Added Requirements in 19-03**

<span id="page-19-5"></span>**A.6.2 Changed Requirements in 19-03**

[tions](#page-6-9).

[ment](#page-6-1) instances.

**Number Heading**

**Number Heading**

[\[RS\\_SM\\_00401\]](#page-10-2)

[\[RS\\_SM\\_00001\]](#page-7-4)

[\[RS\\_SM\\_00200\]](#page-9-3)

<span id="page-19-3"></span>**A.6 Constraint and Specification Item History of this document**

**Table A.8: Added Requirements in 19-03**

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.9: Changed Requirements in 19-03**

20 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[State Management](#page-6-1) shall control [Applications](#page-6-9) depending on dynamic

[State Management](#page-6-1) shall coordinate and control multiple sets of [Applica-](#page-6-9)

[State Management](#page-6-1) shall provide an interface between [State Manage-](#page-6-1)

**according to AUTOSAR Release R19-03**

communication paths .

[\[RS\\_SM\\_00005\]](#page-8-3) [State Management](#page-6-1) internal states.

[\[RS\\_SM\\_00004\]](#page-8-1) [State Management](#page-6-1) shall provide standardized interfaces.

none

none

none

<span id="page-20-0"></span>**A.6.3 Deleted Requirements in 19-03**

[RS\_SM\_00002] [State Management](#page-6-1) shall support Component State change requests.

**Table A.10: Deleted Requirements in 19-03**

21 of 21 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[RS\_SM\_00201] [State Management](#page-6-1) shall provide the interface over ara::com.

**Number Heading**

<span id="page-20-1"></span>**A.6.4 Added Constraints in 19-03**

<span id="page-20-2"></span>**A.6.5 Changed Constraints in 19-03**

<span id="page-20-3"></span>**A.6.6 Deleted Constraints in 19-03**

none

none

none