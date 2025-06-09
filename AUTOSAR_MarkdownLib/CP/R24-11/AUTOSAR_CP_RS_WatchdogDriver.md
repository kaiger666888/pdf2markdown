**Document Title** Requirements on Watchdog Driver

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

published

• Changed Document Status from Final to

• Added chapter 5: Requirements Tracing

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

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

5

1 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

**Document Identification No** 197

4

• Editorial Changes

• usage of standardization template

• Link SRS requirements to new feature

• Requirement for Windowed Watchdog

• Document meta information extended

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 15 independent documents for Release 2.0

• Initial release as a part of the SRS SPAL

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

V1.0.0

2 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

• ID-Renaming,

documents

Concept added

• Legal disclaimer revised

• Legal disclaimer revised

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Aministration

Administration

2014-10-31 4.2.1

2013-10-31 4.1.2 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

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

3 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Internal Watchdog Driver](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.3 External Watchdog Driver](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.4 Functional Requirements](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.4.1 Internal Watchdog Driver](#page-8-5) . . . . . . . . . . . . . . . . . . . . . 9 [4.4.1.1 Configuration](#page-8-6) . . . . . . . . . . . . . . . . . . . . . . . 9 [4.4.1.2 Initialization](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.4.1.3 Normal Operation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . 11 [4.4.1.4 Shutdown Operation](#page-11-0) . . . . . . . . . . . . . . . . . . . 12 [4.4.2 External Watchdog Driver](#page-11-1) . . . . . . . . . . . . . . . . . . . . . 12 [4.4.2.1 General](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.4.2.2 Configuration](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13

[4.5 Non-Functional Requirements](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.5.1 External Watchdog Driver](#page-12-2) . . . . . . . . . . . . . . . . . . . . . 13

[5 Requirements Tracing](#page-14-0) 15

[6 References](#page-15-0) 16

[A Change history of AUTOSAR traceable items](#page-16-0) 17

[lease R24-11](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.1.1 Added Requirements in R24-11](#page-16-2) . . . . . . . . . . . . . . . . . 17 [A.1.2 Changed Requirements in R24-11](#page-16-3) . . . . . . . . . . . . . . . . 17 [A.1.3 Deleted Requirements in R24-11](#page-16-4) . . . . . . . . . . . . . . . . . 17

[lease R23-11](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [A.2.1 Added Requirements in R23-11](#page-16-6) . . . . . . . . . . . . . . . . . 17 [A.2.2 Changed Requirements in R23-11](#page-16-7) . . . . . . . . . . . . . . . . 17 [A.2.3 Deleted Requirements in R23-11](#page-16-8) . . . . . . . . . . . . . . . . . 17

[lease R22-11](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [A.3.1 Added Requirements in R22-11](#page-17-1) . . . . . . . . . . . . . . . . . 18 [A.3.2 Changed Requirements in R22-11](#page-17-2) . . . . . . . . . . . . . . . . 18 [A.3.3 Deleted Requirements in R22-11](#page-17-3) . . . . . . . . . . . . . . . . . 18

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-16-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-16-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-17-0)

4 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

[1.1 Constraints](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirement structure](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

<span id="page-4-1"></span>**1.1 Constraints**

medium priority.

This document specifies requirements on the module Watchdog Driver.

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

6 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[1\]](#page-15-1)).

Traceability ([\[1\]](#page-15-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

7 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

provides.)

<span id="page-6-0"></span>**2.2 Requirement structure**

Functional Requirements:

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialisation

the following headlines (where applicable):

Often used in the term 'EOL Programming' or 'EOL

MCAL because 'MAL' is a french term meaning 'bad')

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

Driver that are not included in the AUTOSAR Glossary [\[2\]](#page-15-2).

DIO Digital Input Output ECU Electric Control Unit EOL End Of Line

HIS Herstellerinitiative Software ICU Interrupt Capture Unit

MCAL Microconroller Abstraction Layer

MCU Microcontroller Unit MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

SPAL The name of this working group SFR Special Function Register RTE Runtime environment WP Work Package STD Standard REQ Requirement

UNINIT Uninitialized (= not initialized)

Acronym / Abbreviation Description: CS Chip select

The glossary below includes acronyms and abbreviations relevant to SRS Watchdog-

MAL Old name of Microconroller Abstraction Layer (replaced by

Master A device controlling other devices (slaves, see below) Slave A device beeing completely controlled by a master device

RX Reception (in the context of bus communication)

8 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

Configuration'

<span id="page-8-0"></span>**4 Requirements Specification**

the trigger functionality and a mode select service.

<span id="page-8-1"></span>**4.1 Functional Overview**

<span id="page-8-2"></span>**4.2 Internal Watchdog Driver**

<span id="page-8-3"></span>**4.3 External Watchdog Driver**

<span id="page-8-4"></span>**4.4 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01464](#page-14-1)

*Rationale:* For mode switching.

values will differ.

<span id="page-8-5"></span>**4.4.1 Internal Watchdog Driver**

<span id="page-8-6"></span>**4.4.1.1 Configuration**

**watchdog modes**

*Description:*

*Use Case:*

d

the internal watchdog driver.

This chapter describes all requirements driving the work to define the Watchdog.

The Internal Watchdog Driver controls the internal watchdog timer of the MCU. It offers

The External Watchdog Driver controls an external hardware watchdog. It offers the trigger functionality and a mode select service. It has the same functional scope like

<span id="page-8-7"></span>**[SRS\_Wdg\_12015] The watchdog driver shall allow the static configuration of**

5

9 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

MCU specific parameter can be added.

Other mode parameters could be: • selection of window / timeout mode

• timeout reaction (reset or NMI) *Dependencies:* [SRS\_Wdg\_12018] Watchdog mode selection service

The watchdog driver shall allow the static configuration of watchdog modes. A watchdog mode shall minimally consist of the desired watchdog period. Any

Further explanation: Each watchdog mode has the same set of parameters,

4

<span id="page-9-1"></span>**[SRS\_Wdg\_12105] The watchdog driver shall provide an initialization service that allows the selection of one of the statically configured watchdog modes**

selection of one of the statically configured watchdog modes.

The watchdog initialization service and the watchdog mode selection service

this feature shall be statically configurable (by a preprocessor switch)

*Rationale:* Avoid the presence of code sequences in a safety relevant ECU that disable

10 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

This requirement is only applicable for safety relevant systems. For that reason,

*Description:* The watchdog driver shall provide an initialization service that allows the

<span id="page-9-2"></span>**[SRS\_Wdg\_12106] The disabling of the watchdog shall not be possible**

must not allow the disabling of the watchdog.

BMW Specification MCAL V1.0a, REQ MAL31.1.2

*Supporting Material:*

<span id="page-9-0"></span>**4.4.1.2 Initialization**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01136](#page-14-2)

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01464](#page-14-1)

–

the watchdog. *Use Case:* Usage within safety relevant systems.

c

d

c

d

c

<span id="page-10-1"></span>**[SRS\_Wdg\_12018] The watchdog driver shall provide a service for selecting the**

The watchdog driver shall provide a service for selecting the watchdog mode:

Allow switching of different timeout periods for start-up and run mode:

It is not required for each microcontroller to provide all modes. Some watchdogs do not allow mode changes once they have been set up.

• ECU Start-up mode: Slow mode (long timeout period) • ECU Run mode: Fast mode (short timeout period)

<span id="page-10-2"></span>**[SRS\_Wdg\_12019] The watchdog driver shall provide a watchdog trigger routine.**

*Description:* The watchdog driver shall provide a watchdog trigger routine. This routine shall allow data exchange with the watchdog device (to and from)

11 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

As long as the watchdog trigger condition is valid, this routine shall re-trigger the watchdog to keep it from expiring. The data exchange can be used with complex watchdogs that provide a password mechanism (e.g. for use in safety

<span id="page-10-0"></span>**4.4.1.3 Normal Operation**

*Upstream requirements:* [RS\\_BRF\\_01448](#page-14-3)

*Upstream requirements:* [RS\\_BRF\\_01464](#page-14-1)

*Rationale:* Basic functionality

relevant systems).

Windowed Watchdog Concept

• Fast mode (mandatory) • Slow mode (optional)

*Rationale:* Allow adaptation of watchdog behavior to ECU state.

*Dependencies:* [SRS\_Wdg\_12015] Configuration of watchdog modes

• Off (optional)

**watchdog mode**

*Description:*

*Use Case:*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c

d

c

d

<span id="page-11-3"></span>**[SRS\_Wdg\_13500] The watchdog driver shall provide a service to set the watch-**

*Description:* The watchdog driver shall provide a service to set the watchdog trigger

trigger condition for the watchdog driver.

Windowed Watchdog Concept

*Use Case:* This service shall be used by the watchdog interface module to (re-)set the

A Deinit function is not provided for the watchdog driver due to safety reasons and because most watchdogs do not allow a deactivation. Thus, [SRS\_SPAL\_12163] Driver

<span id="page-11-4"></span>**[SRS\_Wdg\_12165] For an external watchdog driver the same requirements shall**

*Description:* For an external watchdog driver the same requirements shall apply like for an

*Rationale:* Make no functional differences between internal and external watchdog. Keep

12 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

**dog trigger condition**

*Dependencies:* –

*Supporting Material:*

d

c

d

c

*Upstream requirements:* [RS\\_BRF\\_01464](#page-14-1)

*Rationale:* Basic functionality

<span id="page-11-0"></span>**4.4.1.4 Shutdown Operation**

<span id="page-11-1"></span>**4.4.2 External Watchdog Driver**

<span id="page-11-2"></span>**4.4.2.1 General**

*Use Case:* –

*Supporting Material:*

condition.

module deinitialization is not valid for this module.

**apply like for an internal watchdog driver**

internal watchdog driver.

*Dependencies:* Requirements on internal watchdog driver

the functional scope the same.

*Upstream requirements:* [RS\\_BRF\\_01936](#page-14-4)

–

<span id="page-12-3"></span>**[SRS\_Wdg\_12166] A driver for an external SPI watchdog shall allow the static**

Those parameters are specified by the SPI Handler specification.

*Use Case:* Use the SPI watchdog driver together with other SPI device drivers on the

<span id="page-12-4"></span>**[SRS\_Wdg\_12167] The external watchdog driver shall have a semantically iden-**

*Description:* The external watchdog driver shall have a semantically identical API as an

*Rationale:* Ease control of watchdogs by the Watchdog Manager. Keep handling of

*Use Case:* Use the same Watchdog manager with an internal or with an external watchdog

13 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

internal and external Watchdogs similar.

A driver for an external SPI watchdog shall allow the static configuration of the

<span id="page-12-0"></span>**4.4.2.2 Configuration**

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

**configuration of the required SPI parameters**

*Rationale:* Basic configuration of SPI access

same SPI bus.

<span id="page-12-1"></span>**4.5 Non-Functional Requirements**

**tical API as an internal watchdog driver** *Upstream requirements:* [RS\\_BRF\\_01936](#page-14-4)

driver.

–

*Dependencies:* –

*Supporting Material:*

internal watchdog driver.

<span id="page-12-2"></span>**4.5.1 External Watchdog Driver**

required SPI parameters.

AUTOSAR SWS SPI Handler

*Upstream requirements:* [RS\\_BRF\\_01912](#page-14-5)

<span id="page-13-0"></span>**[SRS\_Wdg\_12168] The source code of the external watchdog driver shall be**

*Description:* The source code of the external watchdog driver shall be independent from the

14 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

Example: The same external watchdog driver for an SPI watchdog device can be used on a NEC V850 and on a Renesas M16C without any modification

*Rationale:* Reuse of external watchdog driver across multiple microcontrollers

using the standardized SPI Handler interface.

**independent from the underlying microcontroller**

underlying microcontroller.

*Upstream requirements:* [RS\\_BRF\\_01008](#page-14-6)

–

d

c

*Use Case:*

*Supporting Material:*

*Dependencies:* –

<span id="page-14-0"></span>**5 Requirements Tracing**

<span id="page-14-6"></span>**[RS\_BRF\_01008]** AUTOSAR shall organize the

<span id="page-14-2"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-14-3"></span>**[RS\_BRF\_01448]** AUTOSAR services shall support

<span id="page-14-1"></span>**[RS\_BRF\_01464]** AUTOSAR services shall support

<span id="page-14-5"></span>**[RS\_BRF\_01912]** AUTOSAR microcontroller abstraction

<span id="page-14-4"></span>**[RS\_BRF\_01936]** AUTOSAR microcontroller abstraction

system start-up

**Requirement Description Satisfied by**

hardware dependent layer in a microcontroller independent and a microcontroller dependent layer

mode and state management

shall provide access to SPI

configured BSW data resolved after

standardized handling of watchdogs

shall provide access to MCU internal and external hardware watchdogs

of these.

The following table references the features specified in [\[3\]](#page-15-3) and links to the fulfillments

**Table 5.1: Requirements Tracing**

15 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

[\[SRS\\_Wdg\\_12168\]](#page-13-0)

[\[SRS\\_Wdg\\_12105\]](#page-9-1)

[\[SRS\\_Wdg\\_12018\]](#page-10-1)

[\[SRS\\_Wdg\\_12166\]](#page-12-3)

[\[SRS\\_Wdg\\_12015\]](#page-8-7) [\[SRS\\_Wdg\\_12019\]](#page-10-2) [\[SRS\\_Wdg\\_12106\]](#page-9-2) [\[SRS\\_Wdg\\_13500\]](#page-11-3)

[\[SRS\\_Wdg\\_12165\]](#page-11-4) [\[SRS\\_Wdg\\_12167\]](#page-12-4)

<span id="page-15-0"></span>**6 References**

<span id="page-15-2"></span>[2] Glossary

<span id="page-15-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-15-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

16 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

<span id="page-16-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-16-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-16-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-16-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-16-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-16-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-16-8"></span>**A.2.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-16-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-16-5"></span>**A.2 Traceable item history of this document according to**

17 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

<span id="page-17-0"></span>**A.3 Traceable item history of this document according to**

18 of 18 Document ID 197: AUTOSAR\_CP\_RS\_WatchdogDriver

**AUTOSAR Release R22-11**

<span id="page-17-1"></span>**A.3.1 Added Requirements in R22-11**

<span id="page-17-2"></span>**A.3.2 Changed Requirements in R22-11**

<span id="page-17-3"></span>**A.3.3 Deleted Requirements in R22-11**

none

none

none