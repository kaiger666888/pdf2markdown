1 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on MCU Driver

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Document

according to

features.

Changed Document Status from

Removed references to HIS

Added "Chapter 5 – Requirement

Tracing" to trace against AUTOSAR

Link Requirement with BSW Feature

Updating format of requirements

TPS\_StandardizationTemplate

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 195

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Lots requirements rephrased to

 Insertion of a new service (Api) to read the Status after the reset.

parameters to enable/disable PLL

 Introduction of a new container to publish all the different resets that

Micro Controller support. Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

for Release 2.0

1.0.0 initial release

Small layout adaptations made

 Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents

Legal disclaimer revised

Debugging Concept inserted.

(Affected also SRS R4.0) Insertion new configuration

make them atomic.

Apis.

extended

2 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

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

5 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of document**

Constraints

medium priority.

This document specifies requirements on the module MCU Driver.

First scopes for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

<span id="page-5-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

<span id="page-5-1"></span>**2.1 Conventions used**

specified in [TPS\_STDT\_00078].

choosing a different course.

feature the option provides.)

any behavior described with this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

In requirements, the following specific semantics are used

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

which they are used modifies the force of these words.

7 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-6-0"></span>**2.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialisation

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

8 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

As this is a document from professionals for professionals, all other terms are

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

*Acronym: Description:* CS Chip select

EOL End Of Line

DIO Digital Input Output ECU Electric Control Unit

ICU Interrupt Capture Unit

MCU Microcontroller Unit

MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

SFR Special Function Register RTE Runtime environment WP Work Package

UNINIT Uninitialized (= not initialized)

*Abbreviation: Description:* STD Standard REQ Requirement

expected to be known.

MCAL Microcontroller Abstraction Layer

Acronyms and abbreviations that have a local scope are not contained in the

Often used in the term 'EOL Programming' or 'EOL Configuration'

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is

AUTOSAR glossary. These must appear in a local glossary.

a french term meaning 'bad')

Master A device controlling other devices (slaves, see below) Slave A device beeing completely controlled by a master device

RX Reception (in the context of bus communication)

SPAL The name of this working group (Standard Peripheral Abstraction Layer)

9 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

The MCU driver accesses the microcontroller hardware directly and is located in the

Describe set up required to configure a functionality that is not presently

Setting of MCU dependent configuration control bits not covered by general

covered by another MCAL module e.g. global clock settings

The MCU Driver [**M**icro**c**ontroller **U**nit] provides services for basic microcontroller initialization, power down functionality, reset and microcontroller specific functions required from other MCAL software modules. The initialization services allow a flexible and application related MCU initialization in addition to the start-up code (see figure below). The start-up code is very MCU specific. The provided start-up code description in this document is for guidance and implies functionality, which have to

MCU driver

additional initialization services power down service reset service

Bootloader Not Needed

> Standardized in AUTOSAR

be taken into account before standardized MCU initialization is able to start.

STARTUP Code

Reset

BOOTLOADER

Microcontroller Abstraction Layer (MCAL).

Set up off PLL and MCU clock distribution

Service for RAM section initialization

Activation of µC reduced power modes

Get the reset reason from hardware

SPAL requirements

Perform a µC reset

**MCU driver Features:**

Bootloader Needed

Not in scope of AUTOSAR

<span id="page-8-0"></span>**4 Functional Overview**

10 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Requirements Tracing**

RS\_BRF\_00129 AUTOSAR shall support data

RS\_BRF\_01064 AUTOSAR BSW shall provide

upper layer modules

RS\_BRF\_01096 AUTOSAR shall support start-up and shutdown of ECUs

methods of degradation

internal MCU configuration

RS\_BRF\_01184 AUTOSAR shall support different

RS\_BRF\_02168 AUTOSAR diagnostics shall provide

RS\_BRF\_01856 AUTOSAR microcontroller

**Requirement Description Satisfied by**

SRS\_Mcu\_13701

SRS\_Mcu\_12394

SRS\_Mcu\_12392

SRS\_Mcu\_12394

SRS\_Mcu\_12331, SRS\_Mcu\_12350

SRS\_Mcu\_12268, SRS\_Mcu\_12421

SRS\_Mcu\_12000, SRS\_Mcu\_12207, SRS\_Mcu\_12208, SRS\_Mcu\_12215, SRS\_Mcu\_12277, SRS\_Mcu\_12336,

corruption detection and protection

callback functions in order to access

abstraction shall provide access to

a central classification and handling of abnormal operative conditions

11 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

*Use Case:* It is used for flexible initialization of RAM sections with defined content. The

<span id="page-10-0"></span>**6 Requirement Specification**

<span id="page-10-1"></span>**6.1 Functional Requirements** 

<span id="page-10-2"></span>**6.1.1 Configuration and Initialization**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01096)

⌋(RS\_BRF\_01184)

⌈

⌈

⌈

**6.1.1.1 [SRS\_Mcu\_12421] Low Power Mode Configuration** 

*Dependencies:* [SRS\_Mcu\_12268] MCU Power Management Control

**of RAM segments that are initialized during start-up**

are initialized during start-up.

*Use Case:* Allow to save data in specific RAM segments over a reset.

which not.

*Dependencies:* [SRS\_Mcu\_12331] RAM Initialization

**the contents of configured RAM sections**

*Rationale:* Defined RAM contents after ECU start-up.

reason).

*Description:* The configuration setting of Low Power Modes is completely microcontroller

the hardware and required by the application. *Rationale:* Reduce power consumption of the MCU depending on application needs

**6.1.1.2 [SRS\_Mcu\_12350] The MCU Driver shall allow the static configuration** 

*Description:* The MCU Driver shall allow the static configuration of RAM segments that

*Rationale:* Allow to define which segments of RAM are initialized (zeroed-out) and

**6.1.1.3 [SRS\_Mcu\_12331] The MCU Driver shall provide a service to initialize** 

*Description:* The MCU Driver shall provide a service to initialize the contents of

configured RAM sections.

specific. It shall be possible to configure the different modes supported by

RAM sections that are not configured to be initialized shall not be touched.

ECU state manager can decide during ECU start-up, whether the initialization of some RAM section is required (e.g. depending on Reset

12 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

*Dependencies:* [SRS\_Mcu\_12350] Configuration of RAM segments

**6.1.1.4 [SRS\_Mcu\_12392] The MCU driver shall provide a service to query the** 

*Description:* The MCU driver shall provide a service to query the lock status of all PLLs in

**6.1.1.5 [SRS\_Mcu\_12336] The MCU Driver shall provide a service for activating** 

distribution to the whole MCU. This service is required if the PLL modules in

This service shall only be executed after the respective PLL is locked. This service shall, if supported, be provided for all the PLLs in the micro controller

Loss of crystal clock source (limp home mode) enable/disable

the MCU provide a separate enable bit releasing the PLL clock.

*Description:* The MCU Driver shall provide a service for activating the PLL clock

**6.1.1.6 [SRS\_Mcu\_12207] The MCU Driver shall configure the clock safety** 

*Description:* The MCU Driver shall configure the clock safety features if supported by HW

Loss of crystal detect enable/disable

*Rationale:* An example is limp mode where the loss of crystal allows a back up clock

notification enable/disable on error detection

source to provide a mechanism for safe system shutdown

**lock status of all PLLs in the micro controller individually**

the micro controller individually.

This service shall return: Locked Un-Locked Unsupported

*Use Case:* To know the status of any PLL in the microcontroller. *Dependencies:* [SRS\_Mcu\_12208] Initialization of the MCU clock

**the PLL clock distribution to the whole MCU**

individually.

*Dependencies:* [SRS\_Mcu\_12208] ,[SRS\_Mcu\_12392]

like e.g.:

*Use Case:* Loss of crystal recovery and orderly shutdown

*Rationale:* Some micro controllers have more than one PLL *Use Case:* Make the locked PLL clock active within the MCU.

*Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**features** 

*Type:* Valid

*Dependencies:* [SRS\_Mcu\_12208]

⌋(RS\_BRF\_01856)

⌋(RS\_BRF\_01856)

⌋(RS\_BRF\_01096)

⌈

⌈

⌈

13 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

**6.1.2.2 [SRS\_Mcu\_12215] The MCU driver shall provide a service that allows to** 

**6.1.1.7 [SRS\_Mcu\_12208] The MCU Driver shall provide a service to initialize** 

*Description:* The MCU Driver shall provide a service to initialize the clock system of the

clock prescalers that affect more than one driver. It is not mandatory to wait for the PLL lock.

*Use Case:* Set appropriate clock speed for MCU sub systems for example after wake-

**6.1.2.1 [SRS\_Mcu\_12000] The MCU Driver shall provide a service for querying** 

*Description:* The MCU Driver shall provide a service for querying the reset reason. The

Internal Watchdog Timer Reset

*Rationale:* Different reset reasons may require different actions during the initialization

*Use Case:* Information for ECU state manager (e.g. decide what start-up sequence is

*Supporting Material:* Note: The reset reasons listed above are not required to be implemented in

External Hard Reset

Other reset reasons

Power On Reset (default return value)

following standardized reset reasons shall be distinguished (if supported by

each microcontroller device. If a microcontroller does not have the ability to distinguish between multiple reset reasons, the default value shall be "Power

up from MCU reduced power modes.

*Dependencies:* [SRS\_Mcu\_12392] Provide lock status of PLL

MCU. This includes the initialization of the PLL factors, start PLL lock process (if selected) and other MCU specific clock options like for example

*Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

<span id="page-12-0"></span>**6.1.2 Normal Operation**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋(RS\_BRF\_01856)

⌋(RS\_BRF\_01856)

**the clock system of the MCU**

**the standardized reset reason**

hardware):

phase.

chosen).

On Reset".

**query the raw reset status**

⌋(RS\_BRF\_01856)

⌈

⌈

⌈

14 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

*Description:* The MCU driver shall provide a service that allows to query the reset reason.

*Rationale:* After full ECU start-up, the raw reset status can be queried and stored as reset information to the diagnostic error memory.

Internal Watchdog Timer Reset

*Supporting Material:* If a microcontroller does not provide a reset status register, this service shall

**6.1.2.3 [SRS\_Mcu\_12277] The MCU driver shall provide a reset trigger function** 

*Description:* The MCU driver shall provide a reset trigger function using the features of

configuration structure of the MCU driver.

an I/O pin to trigger external reset circuit.

detects particular unknown system states.

**6.1.2.4 [SRS\_Mcu\_13701] The MCU Driver shall provide a service for querying** 

*Description:* The MCU Driver shall provide a service for querying the RAM status.

RAM state invalid [default]

*Rationale:* Different RAM states may require different actions during the

*Rationale:* Force a controlled initialization of the microcontroller hardware if the software

the microcontroller hardware. As the MCU's provides different kind of reset

If the microcontroller does not support methods for triggering a reset by software, this function shall not be used. In this case the upper layer is responsible to use other application specific methods for example to switch

if non-recoverable µC traps occur (e.g. bus error trap),

to bit errors in RAM) and no other reaction is possible

The following standardized RAM states shall be distinguished (if supported

If the hardware does not support this feature, this function shall be disabled.

if SW statemachines suddenly encounter undefined states (e.g. due

variant, the configuration of the reset trigger shall be defined in the

 Debug System Reset Reset caused by exception

*Use Case:* This information shall be used only to store reset information to the

diagnostic error memory.

Example for Reset Types: Power On Reset External Hard Reset

Soft Reset

...

return 0 (zero).

*Use Case:* Could be triggered in case of fatal errors, e.g.

by hardware):

RAM state valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**the RAM status**

*Type:* Valid

⌋(RS\_BRF\_01856)

⌋( RS\_BRF\_01856)

⌈

⌈

This service shall return the full, raw and µC specific reset information.

15 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

Initialization phase.

a reset.

"RAM invalid"

*Dependencies:* --

⌋( RS\_BRF\_00129)

<span id="page-14-0"></span>**6.1.3 Fault operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-14-1"></span>**6.1.4 Shutdown operation**

*Type:* Valid

*Rationale:* --

⌋(RS\_BRF\_01184)

⌈

⌈

**of the clock source**

⌋( RS\_BRF\_01064,RS\_BRF\_02168)

*Use Case:* ECU State Manager can use this information to reload the Ram content after

each microcontroller device. If a microcontroller does not have the ability to

conditions for the clock source when a failure has occurred with the clock generation in the MCU. The notification shall be provided if MCU is able to detect these kind of failures. As the Diagnostic Event Manager will interface to this function, the notification shall not be called during startup phase.

distinguish between multiple RAM states, the default value shall be

*Supporting Material:* Note: The RAM states listed above are not required to be implemented in

**6.1.3.1 [SRS\_Mcu\_12394] The MCU driver shall provide a notification of failure** 

*Description:* The MCU driver shall provide a notification in order to report failure

**6.1.4.1 [SRS\_Mcu\_12268] The MCU driver shall provide a service to activate** 

*Description:* The MCU driver shall provide a service to activate MCU power saving

*Use Case:* The upper layer intends to enter ECU reduced power mode. The upper

*Supporting Material:* Note: The MCU modes Low Power Modes are not required to be implemented in each microcontroller device.

layer is calling the MCU driver to activate the appropriate MCU setting.

*Rationale:* Once a fault is detected a choice of recovery may be desired.

*Use Case:* Loss of crystal recovery and orderly shutdown

**MCU power saving modes of the µC**

modes of the µC.

*Dependencies:* [SRS\_Mcu\_12421] Low Power Mode Configuration

16 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

This chapter [MCU driver] has many types of functionality gathered together to solve a problem of correct initialization following recovery from an MCU power saving mode

A configuration tool is very important for the correct implementation of this

functionality and may need to be part of the final solution.

<span id="page-15-0"></span>**6.2 Remarks**

or a reset.

17 of 17 Document ID 195: AUTOSAR\_SRS\_MCUDriver - AUTOSAR confidential -

<span id="page-16-0"></span>**7 References**

<span id="page-16-1"></span>**7.1 Deliverables of AUTOSAR**

**[AUTOSAR\_GLOSSARY]** Glossary, AUTOSAR\_TR\_Glossary.pdf.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

**[DOC\_LAYERED\_ARCH]** Layered Software Architecture,

**[SRS\_BSW\_GENERAL]** General Requirements on Basic Software Modules,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[SRS\_BSW\_SPAL]** General Requirements on SPAL,

**[TPS\_STDT\_0078]** Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-16-2"></span>**7.2 Related standards and norms**