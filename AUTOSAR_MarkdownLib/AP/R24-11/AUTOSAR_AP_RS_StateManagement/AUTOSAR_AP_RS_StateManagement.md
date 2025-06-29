• Remove support for DiagnosticReset

• Added requirements regarding functional

• Changed Document Status from Final to

• Updated requirements due to reworked

• Requirements from RS-Safety

• No content changes

safety

considered

published

• No content changes

• No content changes

intended design

• Initial release

1 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

**Document Title** Requirements of State

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

**Document Identification No** 909

Management

**Document Change History**

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-13-0) 14

[6 References](#page-15-0) 16

[A Change history of AUTOSAR traceable items](#page-16-0) 17

[lease R24-11](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.1.1 Added Requirements in R24-11](#page-16-2) . . . . . . . . . . . . . . . . . 17 [A.1.2 Changed Requirements in R24-11](#page-16-3) . . . . . . . . . . . . . . . . 17 [A.1.3 Deleted Requirements in R24-11](#page-16-4) . . . . . . . . . . . . . . . . . 17

[lease R23-11](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.2.1 Added Requirements in R23-11](#page-17-1) . . . . . . . . . . . . . . . . . 18 [A.2.2 Changed Requirements in R23-11](#page-17-2) . . . . . . . . . . . . . . . . 18 [A.2.3 Deleted Requirements in R23-11](#page-17-3) . . . . . . . . . . . . . . . . . 18 [A.2.4 Added Constraints in R23-11](#page-17-4) . . . . . . . . . . . . . . . . . . . 18 [A.2.5 Changed Constraints in R23-11](#page-17-5) . . . . . . . . . . . . . . . . . 18 [A.2.6 Deleted Constraints in R23-11](#page-17-6) . . . . . . . . . . . . . . . . . . 18

[lease R22-11](#page-17-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.3.1 Added Requirements in R22-11](#page-17-8) . . . . . . . . . . . . . . . . . 18 [A.3.2 Changed Requirements in R22-11](#page-18-0) . . . . . . . . . . . . . . . . 19 [A.3.3 Deleted Requirements in R22-11](#page-18-1) . . . . . . . . . . . . . . . . . 19 [A.3.4 Added Constraints in R22-11](#page-18-2) . . . . . . . . . . . . . . . . . . . 19 [A.3.5 Changed Constraints in R22-11](#page-18-3) . . . . . . . . . . . . . . . . . 19 [A.3.6 Deleted Constraints in R22-11](#page-18-4) . . . . . . . . . . . . . . . . . . 19

[lease R21-11](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-16-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-17-0)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-17-7)

[A.4 Traceable item history of this document according to AUTOSAR Re-](#page-19-0)

3 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[5.1 Not applicable requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 State Management](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.2 Virtualization support / Hierarchical State Management](#page-9-0) . . . . 10 [4.2.3 Calibration and variant support](#page-9-1) . . . . . . . . . . . . . . . . . . 10 [4.2.4 Dynamic communication paths](#page-10-0) . . . . . . . . . . . . . . . . . . 11 [4.2.5 Recovery actions](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Non-Functional Requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[A.4.1 Added Requirements "in R21-11"](#page-19-1) . . . . . . . . . . . . . . . . 20 [A.4.2 Changed Requirements "in R21-11"](#page-19-2) . . . . . . . . . . . . . . . 20 [A.4.3 Deleted Requirements "in R21-11"](#page-19-3) . . . . . . . . . . . . . . . . 20 [A.4.4 Added Constraints "in R21-11"](#page-19-4) . . . . . . . . . . . . . . . . . . 20 [A.4.5 Changed Constraints "in R21-11"](#page-19-5) . . . . . . . . . . . . . . . . 20 [A.4.6 Deleted Constraints "in R21-11"](#page-20-0) . . . . . . . . . . . . . . . . . 21

[lease R20-11](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.5.1 Added Requirements in R20-11](#page-20-2) . . . . . . . . . . . . . . . . . 21 [A.5.2 Changed Requirements in R20-11](#page-20-3) . . . . . . . . . . . . . . . . 21 [A.5.3 Deleted Requirements in R20-11](#page-20-4) . . . . . . . . . . . . . . . . . 21 [A.5.4 Added Constraints in R20-11](#page-20-5) . . . . . . . . . . . . . . . . . . . 21 [A.5.5 Changed Constraints in R20-11](#page-21-0) . . . . . . . . . . . . . . . . . 22 [A.5.6 Deleted Constraints in R20-11](#page-21-1) . . . . . . . . . . . . . . . . . . 22

[lease R19-11](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [A.6.1 Added Requirements in 19-11](#page-21-3) . . . . . . . . . . . . . . . . . . 22 [A.6.2 Changed Requirements in 19-11](#page-21-4) . . . . . . . . . . . . . . . . . 22 [A.6.3 Deleted Requirements in 19-11](#page-21-5) . . . . . . . . . . . . . . . . . . 22 [A.6.4 Added Constraints in 19-11](#page-21-6) . . . . . . . . . . . . . . . . . . . . 22 [A.6.5 Changed Constraints in 19-11](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [A.6.6 Deleted Constraints in 19-11](#page-22-1) . . . . . . . . . . . . . . . . . . . 23

[lease R19-03](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.7.1 Added Requirements in 19-03](#page-22-3) . . . . . . . . . . . . . . . . . . 23 [A.7.2 Changed Requirements in 19-03](#page-22-4) . . . . . . . . . . . . . . . . . 23 [A.7.3 Deleted Requirements in 19-03](#page-22-5) . . . . . . . . . . . . . . . . . . 23 [A.7.4 Added Constraints in 19-03](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [A.7.5 Changed Constraints in 19-03](#page-23-1) . . . . . . . . . . . . . . . . . . 24 [A.7.6 Deleted Constraints in 19-03](#page-23-2) . . . . . . . . . . . . . . . . . . . 24

[A.5 Traceable item history of this document according to AUTOSAR Re-](#page-20-1)

[A.6 Traceable item history of this document according to AUTOSAR Re-](#page-21-2)

[A.7 Traceable item history of this document according to AUTOSAR Re-](#page-22-2)

4 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-4-0"></span>**1 Scope of Document**

plemented by the project itself.

This document specifies requirements on [State Management](#page-6-1). [State Manage](#page-6-1)[ment](#page-6-1) implements interfaces of State Manager on the [AUTOSAR Adaptive Plat](#page-6-2)[form](#page-6-2), because [State Management](#page-6-1) is highly project specific and therefor to be im-

5 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-5-0"></span>**2 Conventions to be used**

([\[1\]](#page-15-1)).

Traceability ([\[1\]](#page-15-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

document mentioned in the table below.

**Abbreviation / Acronym: Description:**

<span id="page-6-10"></span><span id="page-6-8"></span><span id="page-6-7"></span><span id="page-6-5"></span><span id="page-6-2"></span>Process see [\[5\]](#page-15-5) AUTOSAR Glossary Adaptive Application see [\[5\]](#page-15-5) AUTOSAR Glossary AUTOSAR Adaptive Platform see [\[5\]](#page-15-5) AUTOSAR Glossary Executable see [\[5\]](#page-15-5) AUTOSAR Glossary Functional Cluster see [\[5\]](#page-15-5) AUTOSAR Glossary Machine see [\[5\]](#page-15-5) AUTOSAR Glossary Manifest see [\[5\]](#page-15-5) AUTOSAR Glossary Adaptive Platform Foundation see [\[5\]](#page-15-5) AUTOSAR Glossary Adaptive Platform Services see [\[5\]](#page-15-5) AUTOSAR Glossary

The glossary below includes acronyms and abbreviations relevant to this Document.

<span id="page-6-1"></span>State Management The element defining modes of operation for [AUTOSAR Adaptive Platform](#page-6-2).

**Table 3.1: Technical Terms**

The following technical terms used in this document are defined in the corresponding

**Table 3.2: Reference to Technical Terms**

7 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

given time.

<span id="page-6-9"></span><span id="page-6-6"></span><span id="page-6-4"></span><span id="page-6-3"></span>Platform Health Management see [\[2\]](#page-15-2) Specification of Platform Health Management Execution Management see [\[3\]](#page-15-3) Requirements on Execution Management Function Group see [\[3\]](#page-15-3) Requirements on Execution Management Function Group State see [\[3\]](#page-15-3) Requirements on Execution Management Machine State see [\[3\]](#page-15-3) Requirements on Execution Management Network Management see [\[4\]](#page-15-4) Specification of Network Management

It allows flexible definition of functions which are active on the platform at any

<span id="page-7-0"></span>**4 Requirements Specification**

vided through Explanation of Safety Overview [\[6\]](#page-15-6).

<span id="page-7-2"></span>**4.2 Functional Requirements**

<span id="page-7-3"></span>**4.2.1 State Management**

*Status:* DRAFT

–

**Applications.**

*Rationale:*

*Supporting Material:*

*Dependencies:* –

d

c

<span id="page-7-1"></span>**4.1 Functional Overview**

[agement](#page-6-1).

This chapter describes all requirements driving the work to define the [State Man-](#page-6-1)

This document specifies the requirements regarding the realization of the [State Man](#page-6-1)[agement](#page-6-1) on Adaptive Platform. Only the interfaces and abstract functionality will be

[Execution Management](#page-6-3), [Platform Health Management](#page-6-4) and [State Man](#page-6-1)[agement](#page-6-1) are the main safety relevant functional clusters of the [AUTOSAR Adaptive](#page-6-2) [Platform](#page-6-2). Consequently, their development may require certain processes to be followed - as recommended in ISO26262. A safety argumentation for the [AUTOSAR](#page-6-2) [Adaptive Platform](#page-6-2), describing functional safety measures and use-cases is pro-

<span id="page-7-4"></span>**[RS\_SM\_00001] State Management shall coordinate and control multiple sets of**

*Upstream requirements:* [RS\\_Main\\_00050,](#page-13-1) [RS\\_Main\\_00460,](#page-13-2) [RS\\_Main\\_00150,](#page-13-3) [RS\\_Main\\_00106](#page-13-4)

[Applications](#page-6-5) based on internal decision and/or external requests.

[State Management](#page-6-1) shall coordinate and control one or multiple sets of [Adaptive Applications](#page-6-5) ([Function Group State](#page-6-6)) and the platform [\(](#page-6-7) [Machine State](#page-6-7)) itself so that the machine behaves as to fulfill the intended

*Description:* [State Management](#page-6-1) shall allow to change the availability of [Adaptive](#page-6-5)

*Use Case:* Provide interface to influence [State Managements](#page-6-1) internal states.

8 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

system design of a particular project.

defined, because [State Management](#page-6-1) is highly project specific.

<span id="page-8-0"></span>**[RS\_SM\_00004] State Management shall provide standardized interfaces.**

interfaces over at least ara::com.

Configuration Management"

<span id="page-8-1"></span>**[RS\_SM\_00005] State Management internal states.**

*Upstream requirements:* [RS\\_Main\\_00060,](#page-13-5) [RS\\_Main\\_01002,](#page-13-6) [RS\\_Main\\_01005,](#page-13-7) [RS\\_Main\\_00650](#page-13-8)

[State Management](#page-6-1) implementation shall be portable between different [AUTOSAR Adaptive Platform](#page-6-2) compliant stacks. [State Management](#page-6-1) shall only depend on the standardized interfaces when it interacts with other [Functional Cluster](#page-6-8). Therefor [State Management](#page-6-1) shall provide

Support error reaction of "Platform Health Management", configure [Adaptive](#page-6-5)

[State Management](#page-6-1) shall support to implement one or more state machines. [State Management](#page-6-1) shall change its internal states in a project-specific manner based on requests from external inputs via its provided interfaces. [State Management](#page-6-1) may reflect the changes of its internal states based on

[Applications](#page-6-5) availability based on "Diagnostic" and "Update and

*Description:* [State Management](#page-6-1) shall support to change [State Managements](#page-6-1) its

project-specific requirements via its provided interfaces.

9 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

internal states based on external inputs

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00460](#page-13-2)

–

d

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c

d

c

<span id="page-9-0"></span>**4.2.2 Virtualization support / Hierarchical State Management**

*Upstream requirements:* [RS\\_Main\\_00511,](#page-13-9) [RS\\_Main\\_00150](#page-13-3)

**agement instances.**

d

*Rationale:*

*Use Case:*

*Supporting Material:*

**ibration data.**

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

c

d

c

*Dependencies:*

*Status:* DRAFT

<span id="page-9-1"></span>**4.2.3 Calibration and variant support**

*Upstream requirements:* [RS\\_Main\\_00261,](#page-13-10) [RS\\_Main\\_00360](#page-13-11)

depending on read configuration data.

*Status:* DRAFT

<span id="page-9-2"></span>**[RS\_SM\_00200] State Management shall provide an interface between State Man-**

*Description:* [State Management](#page-6-1) shall provide an interface between [State Management](#page-6-1)

<span id="page-9-3"></span>**[RS\_SM\_00300] State Management shall support variant handling based on cal-**

[State Management](#page-6-1) shall evaluate calibration data. [State Management](#page-6-1) should (or not) set [Function Groups](#page-6-9) to specified [Function Group State](#page-6-6)

For different car lines, countries or regions different [Function Groups](#page-6-9) will be allowed to be started. [State Management](#page-6-1) evaluates this information from

calibration data to enable only the wanted [Function Groups](#page-6-9).

10 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

In a virtualized/hierarchical environment several instances of [State](#page-6-1)

The components are possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [State Management](#page-6-1) might be used and it should be possible to operate these instances in a hierarchically manner.

[Management](#page-6-1) will be active. Instances with lower priority have to be controlled

instances used in a hierarchically manner.

by instances with a higher priority

<span id="page-10-0"></span>**4.2.4 Dynamic communication paths**

*Status:* DRAFT

**namic communication paths .** *Status:* DRAFT

[Management](#page-6-10).

to a dedicated state.

**ically.**

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

c

c

d

d

<span id="page-10-1"></span>**[RS\_SM\_00400] State Management shall establish communication paths dynam-**

[State Management](#page-6-1) shall be able to evaluate which communication channels are needed by [Adaptive Applications](#page-6-5) and therefor by their corresponding [Function Group](#page-6-9). Opening and closing of these channels shall be done by

[Adaptive Applications](#page-6-5) as part of a[Function Group](#page-6-9) will have a need to use communication with other ones. Therefore [State Management](#page-6-1) evaluates this information from configuration and requests [Network Management](#page-6-10) to

establish or shutdown the corresponding communication channel.

<span id="page-10-2"></span>**[RS\_SM\_00401] State Management shall control Applications depending on dy-**

[State Management](#page-6-1) shall be able to evaluate which [Adaptive](#page-6-5)

11 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[Applications](#page-6-5) and therefor their corresponding [Function Group](#page-6-9) are needed by establishing communication channels. starting and stopping of [Adaptive Applications](#page-6-5) shall be done on request from [Network](#page-6-10)

[Adaptive Applications](#page-6-5) as part of a [Function Group](#page-6-9) will have a need to use communication with other ones. Therefore [State Management](#page-6-1) evaluates this information from configuration and requests [Execution Management](#page-6-3) to set a [Function Group](#page-6-9) (and therefor the related [Adaptive Applications](#page-6-5))

*Upstream requirements:* [RS\\_Main\\_01002,](#page-13-6) [RS\\_Main\\_01005,](#page-13-7) [RS\\_Main\\_00503](#page-13-12)

*Upstream requirements:* [RS\\_Main\\_01002,](#page-13-6) [RS\\_Main\\_01005,](#page-13-7) [RS\\_Main\\_00503](#page-13-12)

requesting them from [Network Management](#page-6-10).

<span id="page-11-0"></span>**4.2.5 Recovery actions**

d

c

*Rationale:*

*Use Case:*

*Supporting Material:*

**agement.**

*Description:*

*Rationale:*

*Use Case:*

*Dependencies:* –

d

*Dependencies:* PHM

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10001](#page-13-15)

[Management](#page-6-1).

[State Management](#page-6-1) in the system.

<span id="page-11-1"></span>**4.3 Non-Functional Requirements**

*Status:* DRAFT

*Upstream requirements:* [RS\\_SAF\\_10005,](#page-13-13) [RS\\_SAF\\_10006](#page-13-14)

<span id="page-11-3"></span>**[RS\_SM\_00601] State Management shall coordinate recovery actions.**

application or even ECU reset) should be triggered.

[Management](#page-6-1) coordinates the error recovery actions.

<span id="page-11-2"></span>**[RS\_SM\_00600] State Management shall be implemented at least according to the highest safety integrity level from any process that is managed by State Man-**

[State Management](#page-6-1) shall be implemented at least according to the highest

[State Management](#page-6-1) manages state changes and recovery actions of all the processes and therefore needs to be developed and executed according to the same safety standards as the highest rated safety application managed by

An ASIL C, B and QM Application is running on the adaptive Platform. [State](#page-6-1) [Management](#page-6-1) shall manage the ASIL C, B and the QM application, therefore

safety integrity level from any process that is managed by [State](#page-6-1)

[State Management](#page-6-1) shall be implemented with an ASIL C.

5

12 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[State Management](#page-6-1) is a central functional cluster to which Platform Health Management reports supervision failures and [State Management](#page-6-1) decides which recovery action (e.g. functional group state change, notification to a safe

PHM supervises a safety critical [Adaptive Applications](#page-6-5). This application fails. PHM detects the issue and reports to [State Management](#page-6-1). [State](#page-6-1)

*Description:* [State Management](#page-6-1) shall coordinate recovery actions.

4

13 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

*Supporting Material:*

c

–

<span id="page-13-0"></span>**5 Requirements Tracing**

applicable" to the [State Management](#page-6-1).

<span id="page-13-5"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-13-4"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-13-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-13-10"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration

<span id="page-13-2"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-13-12"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

<span id="page-13-8"></span>**[RS\_Main\_00650]** AUTOSAR shall support up - and

<span id="page-13-15"></span>**[RS\_SAF\_10001]** AUTOSAR shall provide mechanisms

<span id="page-13-13"></span>**[RS\_SAF\_10005]** AUTOSAR shall provide mechanisms

<span id="page-13-14"></span>**[RS\_SAF\_10006]** AUTOSAR shall provide mechanisms

cycle.

and services.

<span id="page-13-6"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-13-7"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

<span id="page-13-1"></span>**[RS\_Main\_00050]** AUTOSAR shall provide an Execution

**Requirement Description Satisfied by**

internal control flows

platform foundation

Communication Interface

Framework towards applications to implement concurrent application

possibility to extend the software with new SWCs without recompiling the

deployment and reallocation of AUTOSAR Application Software

<span id="page-13-11"></span>**[RS\_Main\_00360]** Variant Management Support [\[RS\\_SM\\_00300\]](#page-9-3)

to organize mode management on Application, ECU and System level

communication and application

<span id="page-13-9"></span>**[RS\_Main\_00511]** AUTOSAR shall support virtualization [\[RS\\_SM\\_00200\]](#page-9-2)

download of data and software

service-oriented communication

communication paths dynamically

to support safe initialization of software components.

to support safe shutdown and termination of applications, software components, basic software modules

to support safe transition of states in a basic software module, software component, application or service life

**Table 5.1: Requirements Tracing**

14 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

software at runtime.

The following table references the features specified in [\[7\]](#page-15-7) and links to the fulfillments of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document. Likewise, an entry of [\[RS\\_SM\\_NA\]](#page-14-1) indicates that the source requirement has been evaluated as "not

[\[RS\\_SM\\_00001\]](#page-7-4)

[\[RS\\_SM\\_00004\]](#page-8-0)

[\[RS\\_SM\\_00001\]](#page-7-4)

[\[RS\\_SM\\_00300\]](#page-9-3)

[\[RS\\_SM\\_00004\]](#page-8-0)

[\[RS\\_SM\\_00600\]](#page-11-2)

[\[RS\\_SM\\_00601\]](#page-11-3)

[\[RS\\_SM\\_00601\]](#page-11-3)

[\[RS\\_SM\\_00001\]](#page-7-4) [\[RS\\_SM\\_00200\]](#page-9-2)

[\[RS\\_SM\\_00001\]](#page-7-4) [\[RS\\_SM\\_00005\]](#page-8-1)

[\[RS\\_SM\\_00400\]](#page-10-1) [\[RS\\_SM\\_00401\]](#page-10-2)

[\[RS\\_SM\\_00004\]](#page-8-0) [\[RS\\_SM\\_00400\]](#page-10-1) [\[RS\\_SM\\_00401\]](#page-10-2)

[\[RS\\_SM\\_00004\]](#page-8-0) [\[RS\\_SM\\_00400\]](#page-10-1) [\[RS\\_SM\\_00401\]](#page-10-2)

<span id="page-14-0"></span>**5.1 Not applicable requirements**

RS\_Main\_01007

*Upstream requirements:* RS\_Main\_01004, RS\_Main\_00049, RS\_Main\_00170, RS\_Main\_00440,

dThese requirements are not applicable as they are not within the scope of this release

15 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

*Status:* DRAFT

<span id="page-14-1"></span>**[RS\_SM\_NA]**

or this document.c

<span id="page-15-0"></span>**6 References**

<span id="page-15-5"></span>[5] Glossary

<span id="page-15-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_AP\_SWS\_PlatformHealthManagement

16 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-15-2"></span>[2] Specification of Platform Health Management

AUTOSAR\_AP\_RS\_ExecutionManagement

AUTOSAR\_AP\_SWS\_NetworkManagement

<span id="page-15-3"></span>[3] Requirements on Execution Management

AUTOSAR\_FO\_EXP\_SafetyOverview

<span id="page-15-4"></span>[4] Specification of Network Management

AUTOSAR\_FO\_TR\_Glossary

<span id="page-15-6"></span>[6] Explanation of Safety Overview

AUTOSAR\_FO\_RS\_Main

<span id="page-15-7"></span>[7] Main Requirements

<span id="page-16-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

**AUTOSAR Release R24-11**

<span id="page-16-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-16-3"></span>**A.1.2 Changed Requirements in R24-11**

instances.

Management.

<span id="page-16-4"></span>**A.1.3 Deleted Requirements in R24-11**

**Number Heading**

**Number Heading**

[\[RS\\_SM\\_00200\]](#page-9-2)

[\[RS\\_SM\\_00401\]](#page-10-2)

[\[RS\\_SM\\_00600\]](#page-11-2)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-16-1"></span>**A.1 Traceable item history of this document according to**

[\[RS\\_SM\\_00001\]](#page-7-4) State Management shall coordinate and control multiple sets of Applications.

**Table A.1: Changed Requirements in R24-11**

**Table A.2: Deleted Requirements in R24-11**

17 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[\[RS\\_SM\\_00400\]](#page-10-1) State Management shall establish communication paths dynamically.

State Management shall provide an interface between State Management

State Management shall be implemented at least according to the highest

State Management shall control Applications depending on dynamic

safety integrity level from any process that is managed by State

[\[RS\\_SM\\_00004\]](#page-8-0) State Management shall provide standardized interfaces.

communication paths .

[RS\_SM\_00100] [State Management](#page-6-1) shall support ECU reset

[\[RS\\_SM\\_00601\]](#page-11-3) State Management shall coordinate recovery actions.

<span id="page-17-0"></span>**A.2 Traceable item history of this document according to**

<span id="page-17-7"></span>**A.3 Traceable item history of this document according to**

5

18 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

State Management shall be implemented at least according to the highest

safety integrity level from any process that is managed by State

**AUTOSAR Release R23-11**

<span id="page-17-1"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-17-2"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-17-3"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-17-4"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-17-5"></span>**A.2.5 Changed Constraints in R23-11**

<span id="page-17-6"></span>**A.2.6 Deleted Constraints in R23-11**

**AUTOSAR Release R22-11**

Management.

<span id="page-17-8"></span>**A.3.1 Added Requirements in R22-11**

**Number Heading**

[\[RS\\_SM\\_00600\]](#page-11-2)

none

none

none

none

none

none

4

**Table A.3: Added Requirements in R22-11**

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.4: Changed Requirements in R22-11**

**Table A.5: Deleted Requirements in R22-11**

19 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

on dynamic communication paths .

[RS\_SM\_00101] [State Management](#page-6-1) shall support diagnostic reset cause

[State Management](#page-6-1) shall control [Adaptive Applications](#page-6-5) depending

[\[RS\\_SM\\_00601\]](#page-11-3) State Management shall coordinate recovery actions.

**Number Heading**

**Number Heading**

**Number Heading**

[\[RS\\_SM\\_00401\]](#page-10-2)

none

none

none

<span id="page-18-0"></span>**A.3.2 Changed Requirements in R22-11**

<span id="page-18-1"></span>**A.3.3 Deleted Requirements in R22-11**

<span id="page-18-2"></span>**A.3.4 Added Constraints in R22-11**

<span id="page-18-3"></span>**A.3.5 Changed Constraints in R22-11**

<span id="page-18-4"></span>**A.3.6 Deleted Constraints in R22-11**

<span id="page-19-0"></span>**A.4 Traceable item history of this document according to**

[Adaptive Applications](#page-6-5). [\[RS\\_SM\\_00004\]](#page-8-0) [State Management](#page-6-1) shall provide standardized interfaces.

[RS\_SM\_00101] [State Management](#page-6-1) shall support diagnostic reset cause

on dynamic communication paths .

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.6: Added Requirements "in R21-11"**

20 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[State Management](#page-6-1) shall coordinate and control multiple sets of

[State Management](#page-6-1) shall provide an interface between [State](#page-6-1)

[State Management](#page-6-1) shall support variant handling based on calibration

[State Management](#page-6-1) shall control [Adaptive Applications](#page-6-5) depending

**AUTOSAR Release R21-11**

[\[RS\\_SM\\_00005\]](#page-8-1) [State Management](#page-6-1) internal states.

data.

<span id="page-19-2"></span>**A.4.2 Changed Requirements "in R21-11"**

<span id="page-19-3"></span>**A.4.3 Deleted Requirements "in R21-11"**

<span id="page-19-4"></span>**A.4.4 Added Constraints "in R21-11"**

<span id="page-19-5"></span>**A.4.5 Changed Constraints "in R21-11"**

[RS\_SM\_00100] [State Management](#page-6-1) shall support ECU reset

[Management](#page-6-1) instances.

<span id="page-19-1"></span>**A.4.1 Added Requirements "in R21-11"**

**Number Heading**

[\[RS\\_SM\\_00001\]](#page-7-4)

[\[RS\\_SM\\_00200\]](#page-9-2)

[\[RS\\_SM\\_00300\]](#page-9-3)

[\[RS\\_SM\\_00401\]](#page-10-2)

none

none

none

none

<span id="page-20-0"></span>**A.4.6 Deleted Constraints "in R21-11"**

**AUTOSAR Release R20-11**

[Applications](#page-6-5).

[RS\_SM\_00100] [State Management](#page-6-1) shall support ECU reset

[ment](#page-6-1) instances.

data.

<span id="page-20-3"></span>**A.5.2 Changed Requirements in R20-11**

<span id="page-20-4"></span>**A.5.3 Deleted Requirements in R20-11**

<span id="page-20-5"></span>**A.5.4 Added Constraints in R20-11**

[\[RS\\_SM\\_00005\]](#page-8-1) [State Management](#page-6-1) internal states.

[\[RS\\_SM\\_00004\]](#page-8-0) [State Management](#page-6-1) shall provide standardized interfaces.

[RS\_SM\_00101] [State Management](#page-6-1) shall support diagnostic reset cause

on dynamic communication paths .

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.7: Added Requirements in R20-11**

21 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

<span id="page-20-2"></span>**A.5.1 Added Requirements in R20-11**

**Number Heading**

[\[RS\\_SM\\_00001\]](#page-7-4)

[\[RS\\_SM\\_00200\]](#page-9-2)

[\[RS\\_SM\\_00300\]](#page-9-3)

[\[RS\\_SM\\_00401\]](#page-10-2)

none

none

none

<span id="page-20-1"></span>**A.5 Traceable item history of this document according to**

[State Management](#page-6-1) shall coordinate and control multiple sets of [Adaptive](#page-6-5)

[State Management](#page-6-1) shall provide an interface between [State Manage-](#page-6-1)

[State Management](#page-6-1) shall support variant handling based on calibration

[State Management](#page-6-1) shall control [Adaptive Applications](#page-6-5) depending

none

<span id="page-21-0"></span>**A.5.5 Changed Constraints in R20-11**

<span id="page-21-1"></span>**A.5.6 Deleted Constraints in R20-11**

<span id="page-21-3"></span>**A.6.1 Added Requirements in 19-11**

<span id="page-21-4"></span>**A.6.2 Changed Requirements in 19-11**

<span id="page-21-5"></span>**A.6.3 Deleted Requirements in 19-11**

**Number Heading**

<span id="page-21-6"></span>**A.6.4 Added Constraints in 19-11**

data.

**Number Heading**

[\[RS\\_SM\\_00300\]](#page-9-3)

**AUTOSAR Release R19-11**

<span id="page-21-2"></span>**A.6 Traceable item history of this document according to**

[\[RS\\_SM\\_00004\]](#page-8-0) [State Management](#page-6-1) shall provide standardized interfaces.

[RS\_SM\_00500] [State Management](#page-6-1) shall support efficient resource usage.

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.8: Changed Requirements in 19-11**

**Table A.9: Deleted Requirements in 19-11**

22 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[State Management](#page-6-1) shall support variant handling based on calibration

none

none

none

none

<span id="page-22-0"></span>**A.6.5 Changed Constraints in 19-11**

<span id="page-22-1"></span>**A.6.6 Deleted Constraints in 19-11**

**AUTOSAR Release R19-03**

[\[RS\\_SM\\_00005\]](#page-8-1) [State Management](#page-6-1) internal states.

[Applications](#page-6-5).

[ment](#page-6-1) instances.

<span id="page-22-3"></span>**A.7.1 Added Requirements in 19-03**

<span id="page-22-4"></span>**A.7.2 Changed Requirements in 19-03**

<span id="page-22-5"></span>**A.7.3 Deleted Requirements in 19-03**

**Number Heading**

**Number Heading**

**Number Heading**

[\[RS\\_SM\\_00401\]](#page-10-2)

[\[RS\\_SM\\_00001\]](#page-7-4)

[\[RS\\_SM\\_00200\]](#page-9-2)

<span id="page-22-2"></span>**A.7 Traceable item history of this document according to**

**Table A.10: Added Requirements in 19-03**

[\[RS\\_SM\\_00400\]](#page-10-1) [State Management](#page-6-1) shall establish communication paths dynamically.

**Table A.11: Changed Requirements in 19-03**

[RS\_SM\_00002] [State Management](#page-6-1) shall support Component State change requests. 5

23 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[State Management](#page-6-1) shall control [Adaptive Applications](#page-6-5) depending

[State Management](#page-6-1) shall coordinate and control multiple sets of [Adaptive](#page-6-5)

[State Management](#page-6-1) shall provide an interface between [State Manage-](#page-6-1)

[\[RS\\_SM\\_00004\]](#page-8-0) [State Management](#page-6-1) shall provide standardized interfaces.

on dynamic communication paths .

none

none

4

**Table A.12: Deleted Requirements in 19-03**

24 of 24 Document ID 909: AUTOSAR\_AP\_RS\_StateManagement

[RS\_SM\_00201] [State Management](#page-6-1) shall provide the interface over ara::com.

**Number Heading**

<span id="page-23-0"></span>**A.7.4 Added Constraints in 19-03**

<span id="page-23-1"></span>**A.7.5 Changed Constraints in 19-03**

<span id="page-23-2"></span>**A.7.6 Deleted Constraints in 19-03**

none

none

none