1 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

**Document Change History**

Document Title Requirements on Watchdog

Driver

No content changes

Final to published

Editorial changes

Tracing

Editorial Changes

ID-Renaming,

feature documents

Legal disclaimer revised

Legal disclaimer revised

 Requirement for Windowed Watchdog Concept added

Changed Document Status from

minor corrections / clarifications /

Added chapter 5: Requirements

 usage of standardization template Link SRS requirements to new

editorial changes; For details please refer to the ChangeDocumentation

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

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 197

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

for Release 2.0

SPAL V1.0.0

Small layout adaptations made

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 15 independent documents

Initial release as a part of the SRS

extended

2 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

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

4 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

1 Scope of document [.............................................................................................](#page-4-0) 5

2 [How to read this document..................................................................................](#page-5-0) 6

3 Acronyms and abbreviations [...............................................................................](#page-7-0) 8

4 [Functional Overview............................................................................................](#page-8-0) 9

5 Requirements Tracing [.......................................................................................](#page-9-0) 10

6 [Requirement Specification.................................................................................](#page-10-0) 11

6.1 [Functional Requirements](#page-10-1) 11 6.1.1 Internal Watchdog Driver [......................................................](#page-10-2) 11 6.1.2 External Watchdog Driver [.....................................................](#page-12-0) 13

6.2 [Non-Functional Requirements](#page-13-0) 14 6.2.1 External Watchdog Driver [.....................................................](#page-13-1) 14

7 References [........................................................................................................](#page-14-0) 15

7.1 [Deliverables of AUTOSAR](#page-14-1) 15 7.2 [Related standards and norms](#page-14-2) 15

4.1 [Internal Watchdog Driver](#page-8-1) 9 4.2 [External Watchdog Driver](#page-8-2) 9

2.1 [Conventions used](#page-5-1) 6 2.2 [Requirement structure](#page-6-0) 7

**Table of Contents**

5 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of document**

**Constraints**

medium priority.

This document specifies requirements on the module Watchdog Driver.

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

choosing a different course.

feature the option provides.)

any behavior described with this label.

<span id="page-5-1"></span>**2.1 Conventions used**

specified in [5].

unique ID rather than chapter or page numbers!

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

 In requirements, the following specific semantics are used (taken from Request for Comment RFC 2119 from the Internet Engineering Task Force IETF)

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement

level of the document in which they are used modifies the force of these words.

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

7 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-6-0"></span>**2.2 Requirement structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialisation

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

8 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

As this is a document from professionals for professionals, all other terms are

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

*Description:*

*Acronym / Abbreviation*

CS Chip select

EOL End Of Line

DIO Digital Input Output ECU Electric Control Unit

MCU Microcontroller Unit

HIS Herstellerinitiative Software ICU Interrupt Capture Unit

MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

MCAL Microconroller Abstraction Layer

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package STD Standard REQ Requirement

UNINIT Uninitialized (= not initialized)

expected to be known.

AUTOSAR glossary. These must appear in a local glossary.

a french term meaning 'bad')

Master A device controlling other devices (slaves, see below) Slave A device beeing completely controlled by a master device

RX Reception (in the context of bus communication)

Acronyms and abbreviations that have a local scope are not contained in the

Often used in the term 'EOL Programming' or 'EOL Configuration'

MAL Old name of Microconroller Abstraction Layer (replaced by MCAL because 'MAL' is

9 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

The Internal Watchdog Driver controls the internal watchdog timer of the MCU. It

The External Watchdog Driver controls an external hardware watchdog. It offers the trigger functionality and a mode select service. It has the same functional scope like

<span id="page-8-0"></span>**4 Functional Overview**

<span id="page-8-1"></span>**4.1 Internal Watchdog Driver**

<span id="page-8-2"></span>**4.2 External Watchdog Driver**

the internal watchdog driver.

offers the trigger functionality and a mode select service.

SRS\_Wdg\_12168

SRS\_Wdg\_12105

SRS\_Wdg\_12018

SRS\_Wdg\_12015, SRS\_Wdg\_12019, SRS\_Wdg\_12106, SRS\_Wdg\_13500

SRS\_Wdg\_12166

SRS\_Wdg\_12165, SRS\_Wdg\_12167

10 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Requirements Tracing**

layer

RS\_BRF\_01008 AUTOSAR shall organize the hardware

dependent layer in a microcontroller

BSW data resolved after system start-up

provide access to MCU internal and external

RS\_BRF\_01136 AUTOSAR shall support variants of configured

RS\_BRF\_01464 AUTOSAR services shall support standardized handling of watchdogs

RS\_BRF\_01448 AUTOSAR services shall support mode and

RS\_BRF\_01912 AUTOSAR microcontroller abstraction shall provide access to SPI

RS\_BRF\_01936 AUTOSAR microcontroller abstraction shall

hardware watchdogs

state management

independent and a microcontroller dependent

**Requirement Description Satisfied by**

11 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

*Description:* The watchdog initialization service and the watchdog mode selection service

**6.1.1.2.2 [SRS\_Wdg\_12106] The disabling of the watchdog shall not be** 

<span id="page-10-0"></span>**6 Requirement Specification**

**6.1.1.1.1 [SRS\_Wdg\_12015] The watchdog driver shall allow the static** 

*Description:* The watchdog driver shall allow the static configuration of watchdog modes.

Any MCU specific parameter can be added.

 selection of window / timeout mode timeout reaction (reset or NMI)

**6.1.1.2.1 [SRS\_Wdg\_12105] The watchdog driver shall provide an initialization** 

**service that allows the selection of one of the statically configured** 

*Description:* The watchdog driver shall provide an initialization service that allows the

selection of one of the statically configured watchdog modes.

A watchdog mode shall minimally consist of the desired watchdog period.

Further explanation: Each watchdog mode has the same set of parameters,

**configuration of watchdog modes**

values will differ.

*Dependencies:* [SRS\_Wdg\_12018] Watchdog mode selection service *Supporting Material:* BMW Specification MCAL V1.0a, REQ MAL31.1.2

*Use Case:* Other mode parameters could be:

<span id="page-10-1"></span>**6.1 Functional Requirements**

*Rationale:* For mode switching.

**watchdog modes**

*Rationale:* Basic functionality

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**possible**

*Type:* Valid

⌋( RS\_BRF\_01136)

<span id="page-10-2"></span>**6.1.1 Internal Watchdog Driver**

**6.1.1.1 Configuration**

*Type:* Valid

⌋(RS\_BRF\_01464)

**6.1.1.2 Initialization**

⌈

⌈

⌈

12 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

must not allow the disabling of the watchdog.

*Rationale:* Avoid the presence of code sequences in a safety relevant ECU that disable

**6.1.1.3.1 [SRS\_Wdg\_12018] The watchdog driver shall provide a service for** 

*Description:* The watchdog driver shall provide a service for selecting the watchdog

*Use Case:* Allow switching of different timeout periods for start-up and run mode:

*Supporting Material:* It is not required for each microcontroller to provide all modes. Some

**6.1.1.3.2 [SRS\_Wdg\_12019] The watchdog driver shall provide a watchdog** 

*Description:* The watchdog driver shall provide a watchdog trigger routine. This routine

*Use Case:* As long as the watchdog trigger condition is valid, this routine shall re-trigger

 ECU Start-up mode: Slow mode (long timeout period) ECU Run mode: Fast mode (short timeout period)

watchdogs do not allow mode changes once they have been set up.

shall allow data exchange with the watchdog device (to and from)

the watchdog to keep it from expiring. The data exchange can be used with complex watchdogs that provide a password mechanism (e.g. for use in

 Fast mode (mandatory) Slow mode (optional)

 Off (optional) *Rationale:* Allow adaptation of watchdog behavior to ECU state.

*Dependencies:* [SRS\_Wdg\_12015] Configuration of watchdog modes

safety relevant systems).

switch)

**selecting the watchdog mode**

mode:

*Dependencies:* -- *Supporting Material:* --

**6.1.1.3 Normal Operation**

*Type:* Valid

⌋( RS\_BRF\_01448)

**trigger routine.**

*Rationale:* Basic functionality

*Supporting Material:* Windowed Watchdog Concept

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01464)

⌋( RS\_BRF\_01464)

⌈

⌈

the watchdog. *Use Case:* Usage within safety relevant systems.

This requirement is only applicable for safety relevant systems. For that reason, this feature shall be statically configurable (by a preprocessor

13 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

*Description:* A driver for an external SPI watchdog shall allow the static configuration of

Those parameters are specified by the SPI Handler specification.

the required SPI parameters.

**6.1.2.2.1 [SRS\_Wdg\_12166] A driver for an external SPI watchdog shall allow the static configuration of the required SPI parameters**

**6.1.1.3.3 [SRS\_Wdg\_13500] The watchdog driver shall provide a service to set** 

*Description:* The watchdog driver shall provide a service to set the watchdog trigger

A Deinit function is not provided for the watchdog driver due to safety reasons and because most watchdogs do not allow a deactivation. Thus, [SRS\_SPAL\_12163]

**6.1.2.1.1 [SRS\_Wdg\_12165] For an external watchdog driver the same** 

an internal watchdog driver.

*Dependencies:* Requirements on internal watchdog driver

*Rationale:* Basic configuration of SPI access

**requirements shall apply like for an internal watchdog driver**

*Description:* For an external watchdog driver the same requirements shall apply like for

*Rationale:* Make no functional differences between internal and external watchdog.

Keep the functional scope the same.

*Use Case:* This service shall be used by the watchdog interface module to (re-)set the trigger condition for the watchdog driver.

**the watchdog trigger condition**

condition.

Driver module deinitialization is not valid for this module.

*Supporting Material:* Windowed Watchdog Concept

*Type:* Valid

*Dependencies:* --

**6.1.1.4 Shutdown Operation**

<span id="page-12-0"></span>**6.1.2 External Watchdog Driver**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**6.1.2.2 Configuration**

*Type:* Valid

⌋(RS\_BRF\_01936)

⌋(RS\_BRF\_01464)

**6.1.2.1 General**

⌈

⌈

*Rationale:* Basic functionality

⌈

14 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

*Use Case:* Use the SPI watchdog driver together with other SPI device drivers on the

**6.2.1.1 [SRS\_Wdg\_12167] The external watchdog driver shall have a semantically identical API as an internal watchdog driver**

internal watchdog driver.

watchdog driver.

*Description:* The external watchdog driver shall have a semantically identical API as an

*Rationale:* Ease control of watchdogs by the Watchdog Manager. Keep handling of internal and external Watchdogs similar. *Use Case:* Use the same Watchdog manager with an internal or with an external

**6.2.1.2 [SRS\_Wdg\_12168] The source code of the external watchdog driver shall be independent from the underlying microcontroller**

the underlying microcontroller.

*Rationale:* Reuse of external watchdog driver across multiple microcontrollers

*Description:* The source code of the external watchdog driver shall be independent from

*Use Case:* Example: The same external watchdog driver for an SPI watchdog device

can be used on a NEC V850 and on a Renesas M16C without any

modification using the standardized SPI Handler interface.

same SPI bus.

*Supporting Material:* AUTOSAR SWS SPI Handler

<span id="page-13-0"></span>**6.2 Non-Functional Requirements** 

<span id="page-13-1"></span>**6.2.1 External Watchdog Driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01008)

--

⌋(RS\_BRF\_01936)

*Dependencies:* --

⌋(RS\_BRF\_01912)

⌈

⌈

15 of 15 Document ID 197: AUTOSAR\_SRS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-14-0"></span>**7 References**

NA

<span id="page-14-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

<span id="page-14-2"></span>**7.2 Related standards and norms**

**[5]** Software Standardization Template

**[4]** General Requirements on SPAL

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[3]** General Requirements on Basic Software Modules

AUTOSAR\_TPS\_StandardizationTemplate.pdf

**[1]** List of Basic Software Modules

**[2]** Layered Software Architecture