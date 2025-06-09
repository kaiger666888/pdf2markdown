**Document Title** Requirements on Port Driver

**Document Change History**

• No content changes

• Editorial Changes

• Editorial Changes

• Editorial Changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

ChangeDocumentation

published

• Changed Document Status from Final to

• minor corrections clarifications editorial changes; For details please refer to the

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 196

4

• Editorial changes

• [TPS\_STDT\_00078] formatting

• Legal disclaimer revised

• Legal disclaimer revised

• Traceability of BSWAndRTE\_Features

• Document meta information extended

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents for Release 2.0

• minor changes regarding formal issues

• Initial release as a part of the SRS SPAL

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

V1.0.0

2 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2014-10-31 4.2.1

2013-03-15 4.1.11 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of document](#page-4-0) 5

[2 How to Read this Document](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirement Specification](#page-8-0) 9

[5 Requirements traceability](#page-13-0) 14

[6 References](#page-14-0) 15

[A Change history of AUTOSAR traceable items](#page-15-0) 16

[lease R24-11](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [A.1.1 Added Requirements in R24-11](#page-15-2) . . . . . . . . . . . . . . . . . 16 [A.1.2 Changed Requirements in R24-11](#page-15-3) . . . . . . . . . . . . . . . . 16 [A.1.3 Deleted Requirements in R24-11](#page-15-4) . . . . . . . . . . . . . . . . . 16

[lease R23-11](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [A.2.1 Added Requirements in R23-11](#page-15-6) . . . . . . . . . . . . . . . . . 16 [A.2.2 Changed Requirements in R23-11](#page-15-7) . . . . . . . . . . . . . . . . 16 [A.2.3 Deleted Requirements in R23-11](#page-16-0) . . . . . . . . . . . . . . . . . 17

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-15-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-15-5)

4 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.1 Configuration](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.2 Normal Operation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.3 Non-Functional Requirements](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3.1 Process Requirements](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13

[2.1 Conventions used](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of document**

**Constraints**

medium priority.

This document specifies requirements on the module PORT Driver.

First scope for specification of requirements on basic software modules is systems, which are not safety relevant. For this reason safety requirements are assigned to

5 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

<span id="page-5-0"></span>**2 How to Read this Document**

specified in [TPS\_STDT\_00078], see [\[1\]](#page-14-1).

an absolute requirement of the specification.

another vendor may omit the same item.

document are to be interpreted as follows.

• In requirements, the following specific semantics are used

• The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

6 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

<span id="page-5-1"></span>**2.1 Conventions used**

force of these words.

the specification.

different course.

this label.

provides.)

<span id="page-6-0"></span>**2.2 Requirements structure**

**Functional Requirements**

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

**Non-Functional Requirements**

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialisation

the following headlines (where applicable):

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

7 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

glossary [\[2\]](#page-14-2). These must appear in a local glossary.

ADC Analogue to Digital Converter

MCAL Microconroller Abstraction Layer

**Acronym: Description:**

DIO Digital Input Output ICU Input Capture Unit

MCU Microcontroller Unit OS Operating System PWM Pulse Width Modulation SCI Serial Communication Interface

SPI Serial Peripheral Interface

UNINIT Uninitialized (= not initialized)

WP Work Package

**Abbreviation: Description:** STD Standard REQ Requirement

to be known.

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

SPAL The name of this working group (Standard Peripheral Abstraction Layer)

**Table 3.1: Acronyms used in the scope of this Document**

**Table 3.2: Abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

8 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

<span id="page-8-0"></span>**4 Requirement Specification**

port pins can be assigned to various functionalities like e.g.

The following expressions are used within the Port driver:

Physical Level (Output): three states possible: LOW/HIGH/High Impedance Logical Level: This level is seen within the software: TRUE/FALSE

Physical Level (Input): Two states possible: LOW/HIGH

**Expression: Explanation:**

<span id="page-8-1"></span>**4.1 Functional Overview**

• General purpose I/O

• ADC

• SPI

• SCI

dependent.

• PWM

This chapter describes all requirements driving the work to define the Port Driver.

This module initializes the whole port structure of the microcontroller. Many ports and

For this reason there has to be an overall configuration and initialization of this port structure. The configuration and usage of those port pins is microcontroller and ECU

9 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

<span id="page-9-0"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-1)

microcontroller dependent. Mandatory parameters:

• Pin direction (input, output)

• Pin level init value

• Slew rate control • Input thresholds

(not inverted).

Basic configuration;

• Pin usage (e.g. DIO, ADC, SPI, ...)

• Pin direction changeable during runtime (yes/no)

Optional parameters (only if supported by hardware):

Level inversion is task of the I/O Hardware Abstraction.

direction and [\[SRS\\_Port\\_12406\]](#page-11-1) Refresh port direction.

10 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

• Activation of internal pull-ups/pull-downs

• Pin driver mode (push-pull/open drain) • Further microcontroller specific properties

<span id="page-9-2"></span>**[SRS\_Port\_12001] The Port driver shall allow the static configuration of the fol-**

The Port driver shall allow the static configuration of the following options for each port. The granularity of configuration (whole port or single port pin) is

Level inversion features shall not be configurable, but be set to the default value

Pin direction changeable during runtime: this is information necessary for port refreshing and runtime direction change, see [\[SRS\\_Port\\_12405\]](#page-10-1) Set port pin

<span id="page-9-1"></span>**4.2.1 Configuration**

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

–

**lowing options for each port**

<span id="page-10-2"></span>**[SRS\_Port\_12302] The port driver shall allow the static configuration of the port**

*Rationale:* Provide human readable symbolic names for microcontroller ports and port

<span id="page-10-1"></span>**[SRS\_Port\_12405] The Port driver shall provide a service for setting the direction**

11 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

The Port driver shall provide a service for setting the direction of port pins

The Port driver shall only allow to change the direction of those port pins that

The port driver shall allow the static configuration of the following symbolic

**pin names**

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

<span id="page-10-0"></span>**4.2.2 Normal Operation**

**of port pins during runtime**

d

c

d

c

*Description:*

*Supporting Material:*

*Rationale:* –

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-1)

names:

pins.

–

Examples:

• Port pin names

• PORT\_A\_PIN\_0

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-13-2) [RS\\_BRF\\_01864](#page-13-1)

are configured as changeable.

*Use Case:* Single wire bidirectional communication with ASICs. *Dependencies:* [\[SRS\\_Port\\_12001\]](#page-9-2) Configuration of port pin properties

during runtime.

–

<span id="page-11-1"></span>**[SRS\_Port\_12406] The Port driver shall provide a service to refresh the direction**

The Port driver shall provide a service to refresh the direction of all configured

The Port driver shall exclude those port pins from refreshing that are configured

**of all configured ports**

d

c

d

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Description:*

*Supporting Material:*

*Use Case:* –

–

<span id="page-11-0"></span>**4.3 Non-Functional Requirements**

**register access actions in an atomic way**

functions.

blocked.

–

actions in an atomic way.

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-1)

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-13-2) [RS\\_BRF\\_01864](#page-13-1)

ports to the configured direction.

data direction register corruption).

*Dependencies:* [\[SRS\\_Port\\_12001\]](#page-9-2) Configuration of port pin properties

as "pin direction changeable during runtime".

*Rationale:* Make system more robust against EMC and application software bugs (port

<span id="page-11-2"></span>**[SRS\_Port\_12423] All re-entrant functions of the Port Driver shall perform port**

*Description:* All re-entrant functions of the Port Driver shall perform port register access

*Rationale:* Avoid data integrity problems within concurrent access of Port Driver API

12 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

A specific microcontroller (or a specific compiler) does not provide atomic access to single port pins. For that reason, the implementation has to use read-modify-write operations on the whole port. Concurrent access to pins of the same port will lead to data integrity problems if concurrent access it not

<span id="page-12-0"></span>**4.3.1 Process Requirements**

*Upstream requirements:* [RS\\_BRF\\_01864](#page-13-1)

–

configuration.

*Rationale:* Ensure that all ports and port pins are in a defined state.

**state**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

d

c

<span id="page-12-1"></span>**[SRS\_Port\_12300] Ports and port pins that are not used shall be set to a defined**

13 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

Ports and port pins that are not used (neither as general purpose I/O nor as special purpose I/O) shall be set to a defined state by the Port module

[\[SRS\\_Port\\_12405\]](#page-10-1) [\[SRS\\_Port\\_12406\]](#page-11-1)

[\[SRS\\_Port\\_12001\]](#page-9-2) [\[SRS\\_Port\\_12300\]](#page-12-1) [\[SRS\\_Port\\_12302\]](#page-10-2) [\[SRS\\_Port\\_12405\]](#page-10-1) [\[SRS\\_Port\\_12406\]](#page-11-1) [\[SRS\\_Port\\_12423\]](#page-11-2)

<span id="page-13-0"></span>**5 Requirements traceability**

<span id="page-13-2"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-13-1"></span>**[RS\_BRF\_01864]** AUTOSAR microcontroller

**Requirement Description Satisfied by**

provide standardized interfaces

abstraction shall provide mapping of I/O signals to digital I/O ports

of these.

The following table references the features specified in [\[3\]](#page-14-3) and links to the fulfillments

**Table 5.1: Requirements Tracing**

14 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

<span id="page-14-0"></span>**6 References**

<span id="page-14-2"></span>[2] Glossary

<span id="page-14-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-14-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

15 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

<span id="page-15-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

<span id="page-15-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-15-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

<span id="page-15-7"></span>**A.2.2 Changed Requirements in R23-11**

each port

**Number Heading**

[\[SRS\\_Port\\_12001\]](#page-9-2)

<span id="page-15-6"></span>**A.2.1 Added Requirements in R23-11**

each port

**Number Heading**

[\[SRS\\_Port\\_12001\]](#page-9-2)

<span id="page-15-2"></span>**A.1.1 Added Requirements in R24-11**

none

none

none

<span id="page-15-1"></span>**A.1 Traceable item history of this document according to AU-**

[\[SRS\\_Port\\_12302\]](#page-10-2) The port driver shall allow the static configuration of the port pin names

**Table A.1: Changed Requirements in R24-11**

<span id="page-15-5"></span>**A.2 Traceable item history of this document according to AU-**

[\[SRS\\_Port\\_12300\]](#page-12-1) Ports and port pins that are not used shall be set to a defined state [\[SRS\\_Port\\_12302\]](#page-10-2) The port driver shall allow the static configuration of the port pin names 5

16 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

The Port driver shall allow the static configuration of the following options for

The Port driver shall allow the static configuration of the following options for

4

**Table A.2: Changed Requirements in R23-11**

17 of 17 Document ID 196: AUTOSAR\_CP\_RS\_PortDriver

The Port driver shall provide a service for setting the direction of port pins

All re-entrant functions of the Port Driver shall perform port register access

The Port driver shall provide a service to refresh the direction of all

**Number Heading**

<span id="page-16-0"></span>**A.2.3 Deleted Requirements in R23-11**

during runtime

configured ports

actions in an atomic way

[\[SRS\\_Port\\_12405\]](#page-10-1)

[\[SRS\\_Port\\_12406\]](#page-11-1)

[\[SRS\\_Port\\_12423\]](#page-11-2)

none