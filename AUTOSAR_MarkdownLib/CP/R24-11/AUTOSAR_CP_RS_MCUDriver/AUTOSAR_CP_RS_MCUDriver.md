**Document Title** Requirements on MCU Driver

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

• Removed references to HIS

published

• Changed Document Status from Final to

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

**Document Identification No** 195

• Added "Chapter [5](#page-18-0) - Requirement Tracing" to trace against AUTOSAR

• Link Requirement with BSW Feature

FO\_TPS\_StandardizationTemplate [\[1\]](#page-19-0)

• Lots requirements rephrased to make

• Insertion of a new service (Api) to read the Status after the reset.(Affected also

• Insertion new configuration parameters

publish all the different resets that Micro

• Document meta information extended

• Release as a separate document. The SRS SPAL V1.0.0 has been split into 12 independent documents for Release 2.0

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Legal disclaimer revised

• Updating format of requirements

• Debugging Concept inserted.

to enable/disable PLL Apis.

Controller support.

• Legal disclaimer revised

• Legal disclaimer revised

• Introduction of a new container to

4

features.

• Editorial changes

• Editorial changes

• Editorial changes

Document

according to

them atomic.

SRS R4.0)

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

5

2 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

4

3 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

Administration • 1.0.0 initial release

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements Specification](#page-9-0) 10

[5 Requirements Tracing](#page-18-0) 19

[6 References](#page-19-1) 20

5 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

[4.1 Functional Overview](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Functional Requirements](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 Configuration and Initialization](#page-10-1) . . . . . . . . . . . . . . . . . . 11 [4.2.2 Normal Operation](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.3 Fault operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.4 Shutdown operation](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3 Remarks](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[2.1 Document Conventions](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Requirements structure](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

<span id="page-5-0"></span>**1 Scope of Document**

**Constraints**

medium priority.

This document specifies requirements on the module MCU Driver.

First scopes for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

6 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

<span id="page-6-0"></span>**2 Conventions to be used**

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

7 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

<span id="page-6-1"></span>**2.1 Document Conventions**

([\[1\]](#page-19-0)).

Traceability ([\[1\]](#page-19-0)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling,...)

8 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

provides.)

<span id="page-7-0"></span>**2.2 Requirements structure**

**Functional Requirements:**

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

**Non-Functional Requirements:**

• Timing Requirements

• Resource Usage

• Usability

• ...

• Initialisation

the following headlines (where applicable):

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-19-2).

**Abbreviation / Acronym: Description:** CS Chip select

DIO Digital Input Output ECU Electric Control Unit EOL End Of Line

ICU Interrupt Capture Unit

MCU Microcontroller Unit MMU Memory Management Unit

NMI Non maskable interrupt OS Operating System PLL Phase Locked Loop PWM Pulse Width Modulation

SFR Special Function Register RTE Runtime environment WP Work Package

*Abbreviation: Description:* STD Standard REQ Requirement

to be known.

MCAL Microcontroller Abstraction Layer

Master A device controlling other devices (slaves, see below) Slave A device beeing completely controlled by a master device

RX Reception (in the context of bus communication)

UNINIT Uninitialized (= not initialized)

SPAL The name of this working group (Standard Peripheral Abstraction Layer)

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

9 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

The glossary below includes acronyms and abbreviations relevant to MCUDriver that

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is a french term meaning 'bad')

Often used in the term 'EOL Programming' or 'EOL Configuration'

<span id="page-9-0"></span>**4 Requirements Specification**

before standardized MCU initialization is able to start.

Microcontroller Abstraction Layer (MCAL).

by another MCAL module e.g. global clock settings

• Set up off PLL and MCU clock distribution

• Service for RAM section initialization

• Activation of µC reduced power modes

**MCU driver Features:**

requirements

<span id="page-9-1"></span>**4.1 Functional Overview**

This chapter describes all requirements driving the work to define the MCU Driver.

The MCU Driver [**M**icro**c**ontroller **U**nit] provides services for basic microcontroller initialization, power down functionality, reset and microcontroller specific functions required from other MCAL software modules. The initialization services allow a flexible and application related MCU initialization in addition to the start-up code (see figure below). The start-up code is very MCU specific. The provided start-up code description in this document is for guidance and implies functionality, which have to be taken into account

**Figure 4.1**

The MCU driver accesses the microcontroller hardware directly and is located in the

• Describe set up required to configure a functionality that is not presently covered

• Setting of MCU dependent configuration control bits not covered by general SPAL

10 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

• Perform a µC reset

• Get the reset reason from hardware

<span id="page-10-0"></span>**4.2 Functional Requirements**

<span id="page-10-1"></span>**4.2.1 Configuration and Initialization**

*Upstream requirements:* [RS\\_BRF\\_01184](#page-18-1)

*Dependencies:* [\[SRS\\_Mcu\\_12268\]](#page-16-2)

–

*Upstream requirements:* [RS\\_BRF\\_01096](#page-18-2)

not.

*Dependencies:* [\[SRS\\_Mcu\\_12331\]](#page-11-0)

–

**segments that are initialized during start-up**

initialized during start-up.

*Use Case:* Allow to save data in specific RAM segments over a reset.

d

c

d

c

*Description:*

*Supporting Material:*

*Supporting Material:*

*Use Case:* –

<span id="page-10-3"></span>**[SRS\_Mcu\_12421] Low Power Mode Configuration**

hardware and required by the application.

*Rationale:* Reduce power consumption of the MCU depending on application needs

<span id="page-10-2"></span>**[SRS\_Mcu\_12350] The MCU Driver shall allow the static configuration of RAM**

*Description:* The MCU Driver shall allow the static configuration of RAM segments that are

*Rationale:* Allow to define which segments of RAM are initialized (zeroed-out) and which

11 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

The configuration setting of Low Power Modes is completely microcontroller specific. It shall be possible to configure the different modes supported by the

<span id="page-11-0"></span>**[SRS\_Mcu\_12331] The MCU Driver shall provide a service to initialize the con-**

The MCU Driver shall provide a service to initialize the contents of configured

RAM sections that are not configured to be initialized shall not be touched.

It is used for flexible initialization of RAM sections with defined content. The ECU state manager can decide during ECU start-up, whether the initialization

The MCU driver shall provide a service to query the lock status of all PLLs in

of some RAM section is required (e.g. depending on Reset reason).

<span id="page-11-1"></span>**[SRS\_Mcu\_12392] The MCU driver shall provide a service to query the lock status**

12 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

**tents of configured RAM sections** *Upstream requirements:* [RS\\_BRF\\_01096](#page-18-2)

*Dependencies:* [\[SRS\\_Mcu\\_12350\]](#page-10-2)

–

*Upstream requirements:* [RS\\_BRF\\_01856](#page-18-3)

RAM sections.

**of all PLLs in the micro controller individually**

• Locked • Un-Locked • Unsupported

*Dependencies:* [\[SRS\\_Mcu\\_12208\]](#page-13-1)

–

the micro controller individually.

*Use Case:* To know the status of any PLL in the microcontroller.

This service shall return:

*Rationale:* Defined RAM contents after ECU start-up.

d

c

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Rationale:* –

<span id="page-12-1"></span>**[SRS\_Mcu\_12336] The MCU Driver shall provide a service for activating the PLL**

provide a separate enable bit releasing the PLL clock.

<span id="page-12-0"></span>**[SRS\_Mcu\_12207] The MCU Driver shall configure the clock safety features**

• Loss of crystal detect enable/disable

*Use Case:* Loss of crystal recovery and orderly shutdown

• notification enable/disable on error detection

*Rationale:* An example is limp mode where the loss of crystal allows a back up clock source to provide a mechanism for safe system shutdown

13 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

The MCU Driver shall provide a service for activating the PLL clock distribution to the whole MCU. This service is required if the PLL modules in the MCU

This service shall only be executed after the respective PLL is locked. This service shall, if supported, be provided for all the PLLs in the micro controller

The MCU Driver shall configure the clock safety features if supported by HW

• Loss of crystal clock source (limp home mode) enable/disable

**clock distribution to the whole MCU** *Upstream requirements:* [RS\\_BRF\\_01856](#page-18-3)

individually.

–

*Upstream requirements:* [RS\\_BRF\\_01856](#page-18-3)

*Dependencies:* [\[SRS\\_Mcu\\_12208\]](#page-13-1)

–

like e.g.:

*Dependencies:* [\[SRS\\_Mcu\\_12208\]](#page-13-1) [\[SRS\\_Mcu\\_12392\]](#page-11-1)

*Rationale:* Some micro controllers have more than one PLL *Use Case:* Make the locked PLL clock active within the MCU.

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

d

<span id="page-13-1"></span>**[SRS\_Mcu\_12208] The MCU Driver shall provide a service to initialize the clock**

*Use Case:* Set appropriate clock speed for MCU sub systems for example after wake-up

<span id="page-13-2"></span>**[SRS\_Mcu\_12000] The MCU Driver shall provide a service for querying the stan-**

• Power On Reset (default return value)

*Rationale:* Different reset reasons may require different actions during the initialization

*Use Case:* Information for ECU state manager (e.g. decide what start-up sequence is

5

14 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

• Internal Watchdog Timer Reset

The MCU Driver shall provide a service for querying the reset reason. The following standardized reset reasons shall be distinguished (if supported by

prescalers that affect more than one driver. It is not mandatory to wait for the PLL lock.

from MCU reduced power modes.

The MCU Driver shall provide a service to initialize the clock system of the MCU. This includes the initialization of the PLL factors, start PLL lock process (if selected) and other MCU specific clock options like for example clock

**system of the MCU**

*Rationale:* –

*Description:*

*Supporting Material:*

c

d

*Description:*

*Dependencies:* –

d

*Upstream requirements:* [RS\\_BRF\\_01856](#page-18-3)

*Dependencies:* [\[SRS\\_Mcu\\_12392\]](#page-11-1)

<span id="page-13-0"></span>**4.2.2 Normal Operation**

**dardized reset reason**

–

*Upstream requirements:* [RS\\_BRF\\_01856](#page-18-3)

hardware):

phase.

chosen).

• External Hard Reset

• Other reset reasons

4

<span id="page-14-0"></span>**[SRS\_Mcu\_12215] The MCU driver shall provide a service that allows to query**

*Description:* The MCU driver shall provide a service that allows to query the reset reason.

*Rationale:* After full ECU start-up, the raw reset status can be queried and stored as reset

information to the diagnostic error memory.

This service shall return the full, raw and µC specific reset information.

This information shall be used only to store reset information to the diagnostic

If a microcontroller does not provide a reset status register, this service shall

15 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

Note: The reset reasons listed above are not required to be implemented in each microcontroller device. If a microcontroller does not have the ability to distinguish between multiple reset reasons, the default value shall be "Power

*Supporting Material:*

**the raw reset status**

c

d

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

On Reset".

*Upstream requirements:* [RS\\_BRF\\_01856](#page-18-3)

error memory.

• Soft Reset

return 0 (zero).

• ...

Example for Reset Types:

• Debug System Reset

• Reset caused by exception

• Internal Watchdog Timer Reset

• Power On Reset • External Hard Reset

<span id="page-15-1"></span>**[SRS\_Mcu\_12277] The MCU driver shall provide a reset trigger function**

structure of the MCU driver.

I/O pin to trigger external reset circuit.

detects particular unknown system states.

Could be triggered in case of fatal errors, e.g.

The MCU driver shall provide a reset trigger function using the features of the microcontroller hardware. As the MCU's provides different kind of reset variant, the configuration of the reset trigger shall be defined in the configuration

responsible to use other application specific methods for example to switch an

• if SW statemachines suddenly encounter undefined states (e.g. due to bit

If the microcontroller does not support methods for triggering a reset by software, this function shall not be used. In this case the upper layer is

*Rationale:* Force a controlled initialization of the microcontroller hardware if the software

• if non-recoverable µC traps occur (e.g. bus error trap),

<span id="page-15-0"></span>**[SRS\_Mcu\_13701] The MCU Driver shall provide a service for querying the RAM**

The MCU Driver shall provide a service for querying the RAM status.

The following standardized RAM states shall be distinguished (if supported by

If the hardware does not support this feature, this function shall be disabled.

Different RAM states may require different actions during the

*Use Case:* ECU State Manager can use this information to reload the Ram content after a

5

16 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

errors in RAM) and no other reaction is possible

*Upstream requirements:* [RS\\_BRF\\_01856](#page-18-3)

d

*Description:*

*Use Case:*

*Supporting Material:*

c

d

**status**

*Description:*

*Rationale:*

*Dependencies:* –

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_00129](#page-18-4)

hardware):

reset.

• RAM state valid

Initialization phase.

• RAM state invalid [default]

4

<span id="page-16-3"></span>**[SRS\_Mcu\_12394] The MCU driver shall provide a notification of failure of the**

notification shall not be called during startup phase.

<span id="page-16-2"></span>**[SRS\_Mcu\_12268] The MCU driver shall provide a service to activate MCU power**

*Description:* The MCU driver shall provide a service to activate MCU power saving modes of

5

17 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

*Rationale:* Once a fault is detected a choice of recovery may be desired.

Note: The RAM states listed above are not required to be implemented in each

The MCU driver shall provide a notification in order to report failure conditions for the clock source when a failure has occurred with the clock generation in the MCU. The notification shall be provided if MCU is able to detect these kind of failures. As the Diagnostic Event Manager will interface to this function, the

microcontroller device. If a microcontroller does not have the ability to distinguish between multiple RAM states, the default value shall be "RAM

*Supporting Material:*

**clock source**

*Description:*

*Supporting Material:*

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_01184](#page-18-1)

the µC.

<span id="page-16-1"></span>**4.2.4 Shutdown operation**

**saving modes of the µC**

*Rationale:* –

<span id="page-16-0"></span>**4.2.3 Fault operation**

c

d

c

d

invalid"

*Upstream requirements:* [RS\\_BRF\\_01064,](#page-18-5) [RS\\_BRF\\_02168](#page-18-6)

*Use Case:* Loss of crystal recovery and orderly shutdown

4

*Use Case:* The upper layer intends to enter ECU reduced power mode. The upper layer is calling the MCU driver to activate the appropriate MCU setting.

This chapter [MCU driver] has many types of functionality gathered together to solve a problem of correct initialization following recovery from an MCU power saving mode or

A configuration tool is very important for the correct implementation of this functionality

18 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

in each microcontroller device.

Note: The MCU modes Low Power Modes are not required to be implemented

*Dependencies:* [\[SRS\\_Mcu\\_12421\]](#page-10-3)

and may need to be part of the final solution.

*Supporting Material:*

<span id="page-17-0"></span>**4.3 Remarks**

a reset.

c

<span id="page-18-0"></span>**5 Requirements Tracing**

<span id="page-18-4"></span>**[RS\_BRF\_00129]** AUTOSAR shall support data

<span id="page-18-5"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-18-2"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-18-6"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

<span id="page-18-1"></span>**[RS\_BRF\_01184]** AUTOSAR shall support different

<span id="page-18-3"></span>**[RS\_BRF\_01856]** AUTOSAR microcontroller

**Requirement Description Satisfied by**

upper layer modules

shutdown of ECUs

methods of degradation

corruption detection and protection

callback functions in order to access

abstraction shall provide access to internal MCU configuration

central classification and handling of abnormal operative conditions

of these.

The following table references the features specified in [\[3\]](#page-19-3) and links to the fulfillments

**Table 5.1: Requirements Tracing**

19 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver

[\[SRS\\_Mcu\\_13701\]](#page-15-0)

[\[SRS\\_Mcu\\_12394\]](#page-16-3)

[\[SRS\\_Mcu\\_12392\]](#page-11-1)

[\[SRS\\_Mcu\\_12394\]](#page-16-3)

[\[SRS\\_Mcu\\_12331\]](#page-11-0) [\[SRS\\_Mcu\\_12350\]](#page-10-2)

[\[SRS\\_Mcu\\_12268\]](#page-16-2) [\[SRS\\_Mcu\\_12421\]](#page-10-3)

[\[SRS\\_Mcu\\_12000\]](#page-13-2) [\[SRS\\_Mcu\\_12207\]](#page-12-0) [\[SRS\\_Mcu\\_12208\]](#page-13-1) [\[SRS\\_Mcu\\_12215\]](#page-14-0) [\[SRS\\_Mcu\\_12277\]](#page-15-1) [\[SRS\\_Mcu\\_12336\]](#page-12-1)

<span id="page-19-1"></span>**6 References**

<span id="page-19-2"></span>[2] Glossary

<span id="page-19-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-19-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

20 of 20 Document ID 195: AUTOSAR\_CP\_RS\_MCUDriver