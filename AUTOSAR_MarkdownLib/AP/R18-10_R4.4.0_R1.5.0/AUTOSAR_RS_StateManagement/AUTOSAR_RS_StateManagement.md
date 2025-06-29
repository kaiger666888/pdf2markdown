**Document Title** Requirements of State

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 909

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

1 of 10

Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 909: AUTOSAR\_RS\_StateManagement

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 909: AUTOSAR\_RS\_StateManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 10

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-3-2) 4

[3 Requirements Specification](#page-4-0) 5

[4 Requirements Tracing](#page-8-1) 9

[5 References](#page-9-0) 10

— AUTOSAR CONFIDENTIAL —

Document ID 909: AUTOSAR\_RS\_StateManagement

[3.1 Functional Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [3.2 Functional Requirements](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [3.2.1 State Management](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . 5 [3.2.2 Support for Diagnostics](#page-5-0) . . . . . . . . . . . . . . . . . . . . . 6 [3.2.3 Virtualization support](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . 7 [3.2.4 Calibration and variant support](#page-7-0) . . . . . . . . . . . . . . . . . 8 [3.2.5 Dynamic communication paths](#page-7-1) . . . . . . . . . . . . . . . . . 8 [3.2.6 Efficient resource usage](#page-8-0) . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Document Conventions](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Table of Contents**

3 of 10

<span id="page-3-0"></span>**1 Scope of Document**

plemented by the project itself.

([\[1\]](#page-9-1)).

4 of 10

Traceability ([\[1\]](#page-9-1)).

<span id="page-3-1"></span>**1.1 Document Conventions**

<span id="page-3-2"></span>**2 Acronyms and Abbreviations**

**Terms: Description:**

This document specifies requirements on [State Management](#page-3-3). [State Manage](#page-3-3)[ment](#page-3-3) implements interfaces of State Manager on the AUTOSAR Adaptive Platform, because [State Management](#page-3-3) is highly project specific and therefor to be im-

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The glossary below includes acronyms and abbreviations relevant to the StateMan-

<span id="page-3-6"></span>Process A process is a loaded instance of an Executable to be executed

<span id="page-3-9"></span>Execution Management The element of the Adaptive Platform responsible for the

<span id="page-3-3"></span>State Management The element defining modes of operation for Adaptive Plat-

<span id="page-3-4"></span>the platform at any given time. Function Group State The element of [State Management](#page-3-3) that characterizes the cur-

<span id="page-3-8"></span>Machine Manifest [\[3\]](#page-9-3). Machine State The element of the [State Management](#page-3-3). See [Function](#page-3-4)

<span id="page-3-5"></span>Operational State The element of [State Management](#page-3-3) that characterizes the cur-

— AUTOSAR CONFIDENTIAL —

<span id="page-3-7"></span>from somewhere within the system. Component Element of a [Process](#page-3-6). [Processes](#page-3-6) are comprised of one or

**'Component' is not yet fixed for this scope.**

[Group State](#page-3-4).

ordered startup and shutdown of the Adaptive Platform and

form. It allows flexible definition of functions which are active on

rent status of a set of (functionally coherent) user-level Applications. The set of Function Groups and their [Function](#page-3-4) [Group States](#page-3-4) is machine specific and are configured in the

rent internal state of the State Manager. The [Operational](#page-3-5) [State](#page-3-5) is machine specific and are depends on multiple events

more SW-entities that provide a particular function or group of related functions, called Component. **Please note that the term**

Document ID 909: AUTOSAR\_RS\_StateManagement

agement module that are not included in the AUTOSAR glossary[\[2\]](#page-9-2).

on a Machine.

the Applications.

rent state of [Components](#page-3-7) within an Adaptive Application. The Component State is Adaptive Application specific and therefore it has to be described in the respective Execution Manifest. Every Adaptive Application provides at least

<span id="page-4-4"></span>Component State The element of [State Management](#page-3-3) that characterizes the cur-

an "On" and an "Off" State.

This chapter describes all requirements driving the work to define the StateManage-

This document specifies the requirements regarding the realization of the StateManagement on Adaptive Platform. Only the interfaces and abstract functionality will be

<span id="page-4-5"></span>**[RS\_SM\_00001] [State Management](#page-3-3) shall support Function Group state**

*Description:* [State Management](#page-3-3) shall allow an Application to request a change in [Machine State](#page-3-8) or [Function Group State](#page-3-4).

*Use Case:* Provide a mechanism to define modes of operation of the Machine.

— AUTOSAR CONFIDENTIAL —

Document ID 909: AUTOSAR\_RS\_StateManagement

To support the starting and stopping of Applications based on declared state dependencies, [State Management](#page-3-3) shall include an interface to request [Machine State](#page-3-8) and/or [Function Group State](#page-3-4) changes by external Applications. In response to state change requests, [State Management](#page-3-3)

triggers requests to the [Execution Management](#page-3-9) [\[4\]](#page-9-4) that creates or terminates [Processes](#page-3-6) based on the configured mode dependencies of the

defined, because StateManagement is highly project specific.

respective applications.

<span id="page-4-0"></span>**3 Requirements Specification**

<span id="page-4-1"></span>**3.1 Functional Overview**

<span id="page-4-2"></span>**3.2 Functional Requirements**

<span id="page-4-3"></span>**3.2.1 State Management**

**change requests.** d

*Dependencies:* –

<span id="page-4-6"></span>c*[\(RS\\_Main\\_00460\)](#page-8-2)*

–

*Rationale:*

*Supporting Material:*

5 of 10

*Type:* draft

ment.

**[RS\_SM\_00002] [State Management](#page-3-3) shall support [Component State](#page-4-4) change**

*Description:* [State Management](#page-3-3) shall support to change the state of individual software

[Processes](#page-3-6) are comprised of one or more software [Components](#page-3-7). Component states allow [State Management](#page-3-3) to interact with those [Components](#page-3-7) and change their behavior based on a external and internal events. [State Management](#page-3-3) is also able to orchestrate between the states of different software components. [Component State](#page-4-4) changes do not require to

Diagnostic Application [\[5\]](#page-9-5) shall support ECUReset according to ISO 14229-1 [\[6\]](#page-9-6). [State Management](#page-3-3) shall handle and coordinate the requests

<span id="page-5-2"></span>**[RS\_SM\_00101] [State Management](#page-3-3) shall support diagnostic reset cause** d

*Description:* [State Management](#page-3-3) shall support the provision of the last reset cause to

5

— AUTOSAR CONFIDENTIAL —

Document ID 909: AUTOSAR\_RS\_StateManagement

Functional Clusters, e.g. Diagnostics.

**requests.** d

*Rationale:*

*Supporting Material:*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00460\)](#page-8-2)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00260\)](#page-8-3)*

*Type:* draft

*Rationale:*

*Supporting Material:*

6 of 10

–

<span id="page-5-0"></span>**3.2.2 Support for Diagnostics**

–

[Components](#page-3-7)

restart the hosting [Process](#page-3-6).

<span id="page-5-1"></span>**[RS\_SM\_00100] [State Management](#page-3-3) shall support ECU reset** d

*Description:* [State Management](#page-3-3) shall support to reset the ECU.

from Diagnostic Application.

4

<span id="page-6-1"></span>**[RS\_SM\_00200] [State Management](#page-3-3) shall provide an interface between [State](#page-3-3)**

*Description:* [State Management](#page-3-3) shall provide an interface between [State Management](#page-3-3)

<span id="page-6-2"></span>**[RS\_SM\_00201] [State Management](#page-3-3) shall provide the interface over ara::com.**

*Description:* [State Management](#page-3-3) shall provide the hierarchically interface over at

5

— AUTOSAR CONFIDENTIAL —

Document ID 909: AUTOSAR\_RS\_StateManagement

In a virtualized environment several instances of [State Management](#page-3-3) will be active. Instances with lower priority have to be controlled by instances with a

The components are possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [State Management](#page-3-3) might be used and it should be possible to operate these instances in a hierarchically manner.

instances used in a hierarchically manner.

(Diagnostic) Applications need to determine the cause of the last reset, e.g. to support UDS service ECUReset. The information on what triggered a reset is required so that as after a reset Diagnostics can determine whether it was a

planned (controlled, requested) reset or unplanned and have to react

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00260\)](#page-8-3)*

accordingly.

higher priority

least ara::com.

–

<span id="page-6-0"></span>**3.2.3 Virtualization support**

**[Management](#page-3-3) instances.** d

*Type:* draft

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale: Dependencies:*

7 of 10

d

c*[\(RS\\_Main\\_00511\)](#page-8-4)*

*Type:* draft

*Dependencies:*

4

<span id="page-7-2"></span>**[RS\_SM\_00300] [State Management](#page-3-3) shall support variant handling based on**

calibration data to enable only the wanted Function Groups.

<span id="page-7-3"></span>**[RS\_SM\_00400] [State Management](#page-3-3) shall establish communication paths dy-**

shall be done by requesting them from Network Management. 5

— AUTOSAR CONFIDENTIAL —

depending on read configuration data.

[State Management](#page-3-3) shall evaluate calibration data. [State Management](#page-3-3) should (or not) set Function Groups to specified [Function Group State](#page-3-4)

For different car lines, countries or regions different Function Groups will be allowed to be started. [State Management](#page-3-3) evaluates this information from

[State Management](#page-3-3) shall be able to evaluate which communication channels are needed by a Function Group. Opening and closing of these channels

Document ID 909: AUTOSAR\_RS\_StateManagement

The [State Management](#page-3-3) is possibly provided by different vendors, working on different microcontrollers or virtual machines. On each controller or (virtual) machine a separate instance of [State Management](#page-3-3) might be used and it should be possible to operate these instances in a hierarchically manner. Note: Providing the ara::com is mandatory for each implementation [State](#page-3-3) [Management](#page-3-3), but it is also possible to add more efficient implementations

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00511\)](#page-8-4)*

**calibration data.** d

*Description:*

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

**namically.** d

*Description:*

8 of 10

*Type:* draft

*Type:* draft

locally.

<span id="page-7-0"></span>**3.2.4 Calibration and variant support**

c*[\(RS\\_Main\\_00261,](#page-8-5) [RS\\_Main\\_00360\)](#page-8-6)*

<span id="page-7-1"></span>**3.2.5 Dynamic communication paths**

4

<span id="page-8-8"></span>**[RS\_SM\_00500] [State Management](#page-3-3) shall support efficient resource usage.** d

*Description:* [State Management](#page-3-3) shall be able to use the system resources efficiently

*Rationale:* [State Management](#page-3-3) shall implement means to parallelize and order startup of

The following table references the features specified in [\[7\]](#page-9-8) and links to the fulfillments

**Feature Description Satisfied by**

runtime, for production and services purposes

mode management on Application, ECU and

<span id="page-8-6"></span><span id="page-8-5"></span>**[RS\_Main\_00261]** AUTOSAR shall provide means for calibration [\[RS\\_SM\\_00300\]](#page-7-2) **[RS\_Main\_00360]** AUTOSAR shall support variant management [\[RS\\_SM\\_00300\]](#page-7-2)

<span id="page-8-4"></span>**[RS\_Main\_00511]** AUTOSAR shall support virtualization [\[RS\\_SM\\_00200\]](#page-6-1)

— AUTOSAR CONFIDENTIAL —

<span id="page-8-7"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

<span id="page-8-3"></span>**[RS\_Main\_00260]** AUTOSAR shall provide diagnostics means during

<span id="page-8-2"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

System level

Function Groups in such way as to minimize system startup time.

during system startup.

corresponding communication channel.

Function Group will have a need to use communication with other ones. Therefore [State Management](#page-3-3) evaluates this information from configuration

and requests NetworkManagement to establish or shutdown the

*Rationale: Dependencies:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_01005\)](#page-9-7)*

*Type:* draft

*Dependencies: Use Case: Supporting Material:*

c*[\(RS\\_Main\\_00200\)](#page-8-7)*

of these.

9 of 10

<span id="page-8-1"></span>**4 Requirements Tracing**

<span id="page-8-0"></span>**3.2.6 Efficient resource usage**

AUTOSAR AP Release 18-10

[\[RS\\_SM\\_00500\]](#page-8-8)

[\[RS\\_SM\\_00100\]](#page-5-1) [\[RS\\_SM\\_00101\]](#page-5-2)

[\[RS\\_SM\\_00001\]](#page-4-5) [\[RS\\_SM\\_00002\]](#page-4-6)

[\[RS\\_SM\\_00201\]](#page-6-2)

Document ID 909: AUTOSAR\_RS\_StateManagement

<span id="page-9-7"></span>**[RS\_Main\_01005]** AUTOSAR shall establish communication paths

dynamically

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-9-6"></span>[6] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

— AUTOSAR CONFIDENTIAL —

Document ID 909: AUTOSAR\_RS\_StateManagement

<span id="page-9-4"></span>[4] Specification of Execution Management

<span id="page-9-0"></span>**5 References**

<span id="page-9-2"></span>[2] Glossary

<span id="page-9-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-9-5"></span>[5] Specification of Diagnostics

lease 2013-03) <http://www.iso.org>

<span id="page-9-8"></span>[7] Main Requirements

10 of 10

AUTOSAR\_RS\_Main

AUTOSAR\_SWS\_Diagnostics

<span id="page-9-3"></span>[3] Specification of Manifest

AUTOSAR AP Release 18-10

[\[RS\\_SM\\_00400\]](#page-7-3)