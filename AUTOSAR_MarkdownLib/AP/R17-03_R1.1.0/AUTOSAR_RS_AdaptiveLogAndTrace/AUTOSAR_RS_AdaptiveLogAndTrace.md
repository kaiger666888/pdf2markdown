**Document Title** Requirements on Log and Trace

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 864

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 13

for Adaptive Platform

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 13

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Document Conventions](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Functional Overview](#page-6-0) 7

[5 Requirements Tracing](#page-7-0) 8

[6 Requirements Specification](#page-8-0) 9

[7 References](#page-12-0) 13

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

[6.1 Initialization and registration](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [6.2 Logging Information](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

3 of 13

This document specifies requirements on Logging of the AUTOSAR Adaptive Platform.

This is a draft specification to indicate the intended scope and direction of discussion to the AUTOSAR development community. This specification has seen less quality measures, less discussions among partners and may, generally, be in a less mature

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

<span id="page-3-0"></span>**1 Scope of Document**

state.

4 of 13

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceabil-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

<span id="page-4-0"></span>**2 Document Conventions**

ity [\[1\]](#page-12-1).

5 of 13

Traceability [\[1\]](#page-12-1).

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

Logging information Meta information about software internal parameters or states Logging framework Implementation of a Software Module used for Logging purpose Severity Classification of logging information, i.e.: A logging information

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

can be rated e.g. as "fatal" or as "information"

**Abbreviation / Acronym: Description:**

6 of 13

The AUTOSAR Adaptive Platform Logging provides interfaces for Applications to initialize a Logging framework, forwarding logging information to the console, the file system, or the communication bus, and to convert decimal values into the hexadecimal-

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

<span id="page-6-0"></span>**4 Functional Overview**

or binary system.

7 of 13

The following table references the features specified in [\[2\]](#page-12-2) and links to the fulfillments

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

**Feature Description Satisfied by**

interface for communication between Applications

<span id="page-7-2"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-7-1"></span>**[RS\_Main\_00400]** AUTOSAR shall provide a layered software

architecture

<span id="page-7-0"></span>**5 Requirements Tracing**

of these.

8 of 13

AUTOSAR AP Release 17-03

[\[RS\\_LOG\\_00005\]](#page-9-0) [\[RS\\_LOG\\_00006\]](#page-10-1) [\[RS\\_LOG\\_00007\]](#page-10-2) [\[RS\\_LOG\\_00008\]](#page-10-3) [\[RS\\_LOG\\_00009\]](#page-10-4) [\[RS\\_LOG\\_00010\]](#page-9-1)

[\[RS\\_LOG\\_00001\]](#page-8-2) [\[RS\\_LOG\\_00002\]](#page-8-3) [\[RS\\_LOG\\_00003\]](#page-8-4) [\[RS\\_LOG\\_00004\]](#page-9-2)

This chapter describes all requirements driving the work to define the logging function-

*Description:* Logging shall support to initialize the logging framework, and to register the

*Use Case:* Associate logging information with the origin, apply filter settings, and provide

necessary that Applications register themselves at the logging framework.

*Rationale:* To be able to filter and associate logging information with the origin, it is

*Description:* Logging shall enable Applications to provide additional information about

*Description:* Logging shall enable Applications to provide logging information. The logging information shall include information about its severity. *Rationale:* While developing applications, it is important to get additional information what

*Use Case:* Getting internal information of an application, e.g.: Variable values, the current internal state of a state machine, and other information.

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

*Rationale:* Being able to identify the origin of generated logging information.

*Use Case:* Sort, filter and associate received logging information.

is going on internally of an application.

<span id="page-8-0"></span>**6 Requirements Specification**

<span id="page-8-1"></span>**6.1 Initialization and registration**

*Type:* draft

*Dependencies:* - -

*Material:* - -

c*[\(RS\\_Main\\_00400\)](#page-7-1)*

*Type:* draft

*Dependencies:* - -

*Material:* - -

c*[\(RS\\_Main\\_00400\)](#page-7-1)*

*Type:* draft

*Dependencies:* - -

*Material:* - -

*Supporting*

9 of 13

*Supporting*

*Supporting*

<span id="page-8-2"></span>**[RS\_LOG\_00001] Initialization and registration** d

source of logging information.

additional information.

<span id="page-8-3"></span>**[RS\_LOG\_00002] Meta information about Applications** d

themselves.

<span id="page-8-4"></span>**[RS\_LOG\_00003] Providing Logging Information** d

ality.

c*[\(RS\\_Main\\_00400\)](#page-7-1)*

*Type:* draft

*Dependencies:* - -

*Material:* - -

c*[\(RS\\_Main\\_00400\)](#page-7-1)*

*Type:* draft

*Dependencies:* - -

*Material:* - -

c*[\(RS\\_Main\\_00060\)](#page-7-2)*

*Type:* draft

*Dependencies:* - -

*Material:* - -

c*[\(RS\\_Main\\_00060\)](#page-7-2)*

<span id="page-9-1"></span>**[RS\_LOG\_00010] Early logging** d

*Supporting*

*Description:*

*Rationale:*

*Supporting*

10 of 13

*Supporting*

<span id="page-9-2"></span>**[RS\_LOG\_00004] Grouping of Logging Information.** d

<span id="page-9-0"></span>**[RS\_LOG\_00005] Logging Information targets** d

the communication bus.

initialization phase.

*Description:* Logging shall support to logically group logging information. *Rationale:* Cluster logging information, which logically belong together.

*Use Case:* Associate or filter all logging information which belong together.

*Description:* Logging shall allow to select the destination of the provided logging information. *Rationale:* There are different possibilities where the logging information can be stored.

*Use Case:* Forward logging information to the console, to the file system, or to send it via

*Use Case:* Create log contexts and/or initiate log messages before initialization phase of

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

the Logging back-end was accomplished.

Logging framework shall provide early logging possibility. The API shall be able to handle log message attempts as well as creating new log contexts instances, before the main initialization phase of the Logging back-end was accomplished.

Calling the initialization procedure at earliest is possible when the program code is executed within the main event loop. Before that, applications might create global/static objects which constructors might already log useful information. Since global/static object are instantiated before the main event loop enters, the Logging framework **must** support calls to all its interfaces without crashing. Ideally it **shall** buffer log attempts (an unspecified amount) and statically created log context instances and process them ASAP after the

<span id="page-10-0"></span>**6.2 Logging Information**

*Type:* draft

*Dependencies:* - -

*Material:* - -

c*[\(RS\\_Main\\_00060\)](#page-7-2)*

*Type:* draft

*Dependencies:* - -

*Material:* - -

c*[\(RS\\_Main\\_00060\)](#page-7-2)*

*Type:* draft

*Dependencies:* - -

*Material:* - -

c*[\(RS\\_Main\\_00060\)](#page-7-2)*

*Type:* draft

*Supporting*

*Rationale:*

*Supporting*

11 of 13

*Supporting*

<span id="page-10-1"></span>**[RS\_LOG\_00006] Interface for logging information** d

<span id="page-10-2"></span>**[RS\_LOG\_00007] Provide raw buffer content** d

information.

*Rationale:* Forward logging information to the logging framework.

*Description:* Logging shall provide Interfaces for applications to forward its logging information, including the associated severity level.

*Description:* Logging shall support to provide the content of a raw buffer as logging

*Use Case:* Get the exact raw data which is located in the memory.

<span id="page-10-3"></span>**[RS\_LOG\_00008] Check the current severity level** d

severity level.

*Rationale:* The original content of a buffer might be of interest for developing purpose.

*Description:* Logging shall provide the possibility for applications to check the current active

anyway by the underlying logging framework.

<span id="page-10-4"></span>**[RS\_LOG\_00009] Conversion functions for hexadecimal and binary values** d

*Description:* Logging shall provide the possibility for applications to convert decimal values

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

*Use Case:* Avoidance of unnecessary CPU and/or memory consumption.

into the hexadecimal or binary system.

To avoid unnecessary CPU and/or memory consumption, which is needed for the generation of logging information, Applications shall have the possibility to first check whether or not its created logging information will be filtered out

*Use Case:* Forward logging information to a logging framework for further process it (e.g. store it locally, or forward it to the communication bus).

*Rationale:* Provide some debug information as a hexadecimal or as a binary value, instead

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

*Use Case:* Providing logging information as hexadecimal value or as binary value.

of a decimal value.

*Dependencies:* - -

*Material:* - -

c*[\(RS\\_Main\\_00060\)](#page-7-2)*

*Supporting*

12 of 13

<span id="page-12-0"></span>**7 References**

<span id="page-12-1"></span>[1] System Template

13 of 13

— AUTOSAR CONFIDENTIAL —

Document ID 864: AUTOSAR\_RS\_AdaptiveLogAndTrace

AUTOSAR\_TPS\_SystemTemplate

<span id="page-12-2"></span>[2] Requirements on AUTOSAR Features

AUTOSAR\_RS\_Features