<sup>1</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

**Document Title** Requirements on Port Driver

**Document Change History**

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Traceability of

extended

TPS\_STDT\_0078 formatting

BSWAndRTE\_Features

Legal disclaimer revised

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Small layout adaptations made

Changed Document Status from

minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

Administration

**Document Identification No** 196

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents

minor changes regarding formal

Initial release as a part of the SRS

for Release 2.0

SPAL V1.0.0

issues

<sup>2</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

<sup>3</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

<sup>5</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of document**

Constraints

medium priority

This document specifies requirements on the module PORT Driver.

First scope for specification of requirements on basic software modules is systems, which are not safety relevant. For this reason safety requirements are assigned to

<sup>6</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

<span id="page-5-0"></span>**2 How to Read this Document**

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

is an absolute requirement of the specification.

is an absolute prohibition of the specification.

<span id="page-5-1"></span>**2.1 Conventions used**

different course.

provides.)

described with this label.

<span id="page-5-2"></span>**2.2 Requirements structure**

under the following headlines (where applicable):

specified in [TPS\_STDT\_0078].

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the definition

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the definition

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be

understood and the case carefully weighed before implementing any behavior

marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not

include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which

does not include the option (except, of course, for the feature the option

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular

<sup>7</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialisation

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<sup>8</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

ADC Analogue to Digital Converter

MCAL Microconroller Abstraction Layer

SCI Serial Communication Interface

UNINIT Uninitialized (= not initialized)

Acronym: Description:

DIO Digital Input Output ICU Input Capture Unit

MCU Microcontroller Unit OS Operating System

PWM Pulse Width Modulation

Layer) SPI Serial Peripheral Interface

WP Work Package

Abbreviation: Description: STD Standard REQ Requirement

expected to be known.

AUTOSAR glossary. These must appear in a local glossary.

Acronyms and abbreviations that have a local scope are not contained in the

SPAL The name of this working group (Standard Peripheral Abstraction

As this is a document from professionals for professionals, all other terms are

<sup>9</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

This module initializes the whole port structure of the microcontroller. Many ports and

For this reason there has to be an overall configuration and initialization of this port structure. The configuration and usage of those port pins is microcontroller and ECU

port pins can be assigned to various functionalities like e.g.

The following expressions are used within the Port driver:

Physical Level (Input): Two states possible: LOW/HIGH

Physical Level (Output): three states possible: LOW/HIGH/High Impedance Logical Level: This level is seen within the software: TRUE/FALSE

Expression Explanation

<span id="page-8-0"></span>**4 Functional Overview** 

General purpose I/O

 ADC SPI SCI PWM

dependent.

<sup>10</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

**5.1.1.2 [SRS\_Port\_12302] The port driver shall allow the static configuration of** 

*Description:* The port driver shall allow the static configuration of the following symbolic

*Rationale:* Provide human readable symbolic names for microcontroller ports and port

**5.1.1.1 [SRS\_Port\_12001] The Port driver shall allow the static configuration of** 

*Description:* The Port driver shall allow the static configuration of the following options for

pin usage (e.g. DIO, ADC, SPI, …)

pin direction changeable during runtime (yes/no)

Optional parameters (only if supported by hardware): activation of internal pull-ups/pull-downs

 pin driver mode (push-pull/open drain) further microcontroller specific properties

Level inversion is task of the I/O Hardware Abstraction.

pin direction (input, output)

microcontroller dependent.

pin level init value

 slew rate control input thresholds

value (not inverted).

*Rationale:* Basic configuration;

**the port pin names**

names:

pins.

port pin names

PORT\_A\_PIN\_0

*Type:* Valid

*Use Case:* Examples:

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01864)

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01864)

⌈

Mandatory parameters:

each port. The granularity of configuration (whole port or single port pin) is

Level inversion features shall not be configurable, but be set to the default

Pin direction changeable during runtime: this is information necessary for port refreshing and runtime direction change, see [SRS\_Port\_12405] Set

port pin direction and [SRS\_Port\_12406] Refresh port direction.

<span id="page-9-0"></span>**5 Requirement Specification**

**the following options for each port**

<span id="page-9-1"></span>**5.1 Functional Requirements**

<span id="page-9-2"></span>**5.1.1 Configuration**

*Type:* Valid

⌈

<sup>11</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

*Description:* All re-entrant functions of the Port Driver shall perform port register access

*Rationale:* Avoid data integrity problems within concurrent access of Port Driver API

*Use Case:* A specific microcontroller (or a specific compiler) does not provide atomic

access to single port pins. For that reason, the implementation has to use read-modify-write operations on the whole port. Concurrent access to pins of the same port will lead to data integrity problems if concurrent access it not

**5.1.2.1 [SRS\_Port\_12405] The Port driver shall provide a service for setting the** 

*Description:* The Port driver shall provide a service for setting the direction of port pins

**5.1.2.2 [SRS\_Port\_12406] The Port driver shall provide a service to refresh the** 

*Description:* The Port driver shall provide a service to refresh the direction of all configured ports to the configured direction.

data direction register corruption).

**5.2.1.1 [SRS\_Port\_12423] All re-entrant functions of the Port Driver shall perform port register access actions in an atomic way**

*Dependencies:* [SRS\_Port\_12001] Configuration of port pin properties

actions in an atomic way.

functions.

blocked.

The Port driver shall only allow to change the direction of those port pins that

The Port driver shall exclude those port pins from refreshing that are

configured as "pin direction changeable during runtime".

*Rationale:* Make system more robust against EMC and application software bugs (port

**direction of port pins during runtime**

during runtime.

are configured as changeable.

*Use Case:* Single wire bidirectional communication with ASICs. *Dependencies:* [SRS\_Port\_12001] Configuration of port pin properties

<span id="page-10-0"></span>**5.1.2 Normal Operation**

*Type:* valid

*Rationale:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01056,RS\_BRF\_01864)

<span id="page-10-1"></span>**5.2 Non-Functional Requirements**

⌋(RS\_BRF\_01056,RS\_BRF\_01864)

**direction of all configured ports**

⌈

⌈

⌈

<sup>12</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

**5.2.2.1 [SRS\_Port\_12300] Ports and port pins that are not used shall be set to a** 

*Description:* Ports and port pins that are not used (neither as general purpose I/O nor as

configuration.

*Rationale:* Ensure that all ports and port pins are in a defined state.

special purpose I/O) shall be set to a defined state by the Port module

*Supporting Material:* --

<span id="page-11-0"></span>**5.2.2 Process Requirements**

**defined state**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01864)

⌋(RS\_BRF\_01864)

⌈

<sup>13</sup> of 13 Document ID 196: AUTOSAR\_SRS\_PortDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**6 References**

<span id="page-12-1"></span>**6.1 Deliverables of AUTOSAR** 

[AUTOSAR\_GLOSSARY] Glossary,

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_TR\_Glossary.pdf

**[DOC\_LAYERED\_ARCH]** Layered Software Architecture,

**[SRS\_BSW\_GENERAL]** General Requirements on Basic Software Modules,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[SRS\_BSW\_SPAL]** General Requirements on SPAL,

**[TPS\_STDT\_0078]** Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf