**Document Title** General Requirements on SPAL

**Document Change History**

• No content changes

• Editorial changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

published

• Changed Document Status from Final to

• SRS requirements refer to BMW

• minor corrections / clarifications /

to the ChangeDocumentation

editorial changes; for details please refer

specifications removed

• Removed references to HIS

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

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

5

1 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

**Document Identification No** 9

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

4

• Editorial changes

• Editorial changes

according to TPS

Document

12092

• Link Requirement with BSW Feature

• Changes in SRS SPAL 12461: removed "All other registers shall be initialized by the start-up code" from description

• Document meta information extended

• Updated the use case in SRS SPAL

• Deleted the supporting material in SRS SPAL 12077 since it was referencing a rejected requirement BSW12161

• Small layout adaptations made

• Updating format of requirements

StandardizationTemplate

• Legal disclaimer revised

• Legal disclaimer revised

• Legal disclaimer revised

• "Advice for users" revised

• Added 3 requirements

• Changed 9 requirements

• Rejected 5 requirements

• "Revision Information" added

• Split the document. Each SPAL driver now has its own requirements document

• Changed the wake-up requirements

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration • Initial release

2 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Requirements Guidelines](#page-5-0) 6

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Conceptual Issues](#page-9-0) 10

[5 Requirements Specification](#page-11-0) 12

[5.1 Functional Requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 General Requirements](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1.1 Configuration](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1.2 Initialization](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1.3 Normal Operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [5.1.1.4 Fault Operation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [5.1.1.5 Shutdown Operation](#page-20-0) . . . . . . . . . . . . . . . . . . . 21

[5.2 Non-Functional Requirements \(Qualities\)](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [5.2.1 Timing requirements](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.2.2 Software design requirements](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [5.2.3 Process requirements](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23

[6 Requirements Tracing](#page-23-0) 24

[7 References](#page-24-0) 25

[A Change history of AUTOSAR traceable items](#page-25-0) 26

4 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

[lease R24-11](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [A.1.1 Added Requirements in R24-11](#page-25-2) . . . . . . . . . . . . . . . . . 26 [A.1.2 Changed Requirements in R24-11](#page-25-3) . . . . . . . . . . . . . . . . 26 [A.1.3 Deleted Requirements in R24-11](#page-25-4) . . . . . . . . . . . . . . . . . 26

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-25-1)

[4.1 General Rules](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 List of drivers not affected by the clock frequency](#page-9-2) . . . . . . . . . . . . . 10 [4.3 MCAL relevant ECU Power Modes](#page-9-3) . . . . . . . . . . . . . . . . . . . . . 10 [4.4 Wake-up Scenarios](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.5 Scheduling and integration of drivers](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11

[2.1 Conventions used](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements quality](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.3 Requirements identification](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.4 Requirements status](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

• ECU Abstraction Layer

• Microcontroller Abstraction Layer

Those modules are of the following type:

ture. The following modules are in scope:

• Drivers for µC-internal and external peripherals

• I/O drivers (PORT, ADC, DIO, PWM, ICU, OCU)

• ECU onboard communication drivers and handlers (SPI)

• System drivers (internal/external Watchdog, MCU, GPT, RAM test)

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

5 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

lowing software layers:

• Handlers

• Interfaces

**Constraints**

medium priority.

ROM Emulation)

• I/O Hardware Abstraction

This document specifies general requirements on Basic Software Modules of the fol-

The selection of modules is derived from CP SWS BSWGeneral and Layered Architec-

• Memory drivers and interfaces (internal/external EEPROM, Flash, Flash EEP-

<span id="page-5-0"></span>**2 Requirements Guidelines**

document are to be interpreted as follows.

<span id="page-5-1"></span>**2.1 Conventions used**

specified in [\[1\]](#page-24-1).

force of these words.

the specification.

different course.

this label.

Existing specifications shall be referenced (in form of a single requirement). Differ-

• The representation of requirements in AUTOSAR documents follows the table

• In requirements, the following specific semantics are used (taken from Request

for Comment RFC 2119 from the Internet Engineering Task Force IETF)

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

6 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

ences to these specifications are specified as additional requirements.

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Only technical

Each Requirement shall only contain one requirement. A Requirement is atomic

provides.)

<span id="page-6-0"></span>**2.2 Requirements quality**

• Redundancy

ments

• Clearness

• Atomicity

• Testability

• Traceability

All Requirements shall have the following properties:

terms of the glossary may be used.

<span id="page-6-1"></span>**2.3 Requirements identification**

<span id="page-6-2"></span>**2.4 Requirements status**

Functional Requirements:

unique ID rather than chapter or page numbers!

Each chapter shall be structured in the following way:

if it cannot be split up in further requirements.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

• Configuration (which elements of the module need to be configurable)

7 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions please refer to this

• Initialization

• Normal Operation

• Fault Operation

• ...

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

• Output for other WPs (e.g. Description Templates, Tooling,...)

8 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

• Resource Usage

• Usability

• ...

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

MCAL Microcontroller Abstraction Layer

MCU Microcontroller Unit MMU Memory Management Unit

NMI Non Maskable Interrupt OS Operating System OCU Output Compare Unit PLL Phase Locked Loop PWM Pulse Width Modulation

SFR Special Function Register RTE Runtime Environment WP Work Package STD Standard REQ Requirement

UNINIT Uninitialized (= not initialized)

to be known.

**Abbreviation / Acronym: Description:** CS Chip Select DIO Digital Input Output ECU Electric Control Unit ICU Interrupt Capture Unit

The glossary below includes acronyms and abbreviations relevant to General Require-

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL because 'MAL' is a French term meaning 'bad')

ments on SPAL that are not included in the AUTOSAR Glossary [\[2\]](#page-24-2).

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

SPAL Standard Peripheral Abstraction Layer (The name of this working group)

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

As this is a document from professionals for professionals, all other terms are expected

9 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-9-0"></span>**4 Conceptual Issues**

the system performance too much.

when configuring each software component.

<span id="page-9-4"></span>**4.4 Wake-up Scenarios**

• Initialization after Wake-up

are necessary. Examples:

<span id="page-9-3"></span>**4.3 MCAL relevant ECU Power Modes**

atomicity and data integrity for data inside of the driver.

<span id="page-9-2"></span>**4.2 List of drivers not affected by the clock frequency**

modules that do not have a direct dependency on the clock frequency:

ECU power modes defined in the Specification of ECU State Manager.

1. Don't do anything within our callbacks that exceeds 50 µs runtime this will affect

2. Each driver specification is designed so that the driver itself will take care of

3. Application buffers shall be passed as pointers from the user to the driver.

The clock frequency is a parameter that has a very large influence to most of the drivers included in WP "Specification / Standardization of BSW". Below is a list of the software

Conclusion: Most of the drivers have a strong dependency of the clock frequency therefore it is very important to carefully consider the influence across the whole system

The drivers included in WP "Specification / Standardization of BSW" shall support the

Different clock modes have to be supported. All drivers shall support re-initialization with different configuration settings. Please refer to the document "ECU State Man-

Due to different timing requirements (e.g. ECUs that wake up cyclically and only check some inputs and go to sleep again as fast as possible) different initialization procedures

10 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-9-1"></span>**4.1 General Rules**

• PORT

• RAM test

• DIO

ager".

• Initialization after Power On Reset

parison to pre-emptive systems

than with a full pre-emptive

are:

code.

possibility to customize the actual wake-up sequence.

<span id="page-10-0"></span>**4.5 Scheduling and integration of drivers**

Conclusion: It is not possible to have a standard wake-up sequence. This sequence depends on the microcontroller hardware and the system requirements. Current specified concept allows for a standardized way to handle wake-up signaling and offers the

Today, 90% of the functions of known ECUs are scheduled cooperatively. Reasons

• Technical: Better possibility to create a deterministic behavior

• Historical: Many ECUs are using a cooperative scheduling concept

• Technical: Lower overhead (task switch time and task stack consumption) in com-

• Technical: It is easier to reach stable 95% system load with a cooperative system

For this reason, all drivers shall allow to be used within a cooperatively scheduled system. They shall not implement blocking code and expect that they are pre-empted by the operating system. Implementation hint: use state machines instead of linear

11 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-11-0"></span>**5 Requirements Specification**

This chapter contains general requirements which apply to all modules of the Microcontroller and ECU Abstraction Layers, but not necessarily to Basic Software Modules

**[SRS\_SPAL\_12263] The implementation of all driver modules shall allow the con-**

The implementation of all driver modules shall allow the configuration of the

Those parameters shall be placed in a module external initialization data

Sophisticated software design techniques are necessary to achieve similar

**figuration of specific module parameter types at link time** d

• callback functions

*Rationale:* Delivery of driver modules as object code

*Use Case:* Internal development models of e.g. SVDO and Hella *Dependencies:* [SRS\_SPAL\_12264] Specification of configuration items

structure.

following module parameter types at link time:

• values used within the driver module (e.g. timings)

scalability and resource efficiency like source code.

<span id="page-11-4"></span>**[SRS\_SPAL\_12056] All driver modules shall allow the static configuration of no-**

All driver modules shall allow the static configuration of notification

Pointers to callback functions shall not be passed via the API.

5

12 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

• values written to hardware registers

<span id="page-11-1"></span>**5.1 Functional Requirements**

<span id="page-11-2"></span>**5.1.1 General Requirements**

of other layers.

*Description:*

*Supporting Material:*

*Description:*

**tification mechanism**

*Upstream requirements:* [RS\\_BRF\\_01064](#page-23-1)

*Rationale:* Flexibility and scalability

mechanisms.

c

d

<span id="page-11-3"></span>**5.1.1.1 Configuration**

4

MISRA recommends avoiding dynamic pointers to functions.

<span id="page-12-2"></span>**[SRS\_SPAL\_12267] Wakeup sources shall be initialized by MCAL drivers and/or**

*Description:* Wakeup sources shall be initialized by MCAL drivers and/or the MCU driver.

*Use Case:* The GPT interrupt is enabled by the GPT driver and should wake-up the MCU

<span id="page-12-1"></span>**[SRS\_SPAL\_12057] All driver modules shall implement an interface for initializa-**

All driver modules shall implement an interface for initialization.

5

13 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

This service shall initialize all module global variables and those SFRs that are

Possible wake-up sources are e.g. reset, watchdog, NMI, interrupt etc.

Give the possibility to run a driver within a protected operating system.

Callbacks passed by the API and "pointing anywhere" cannot be used within a

*Use Case:*

*Supporting Material:*

**the MCU driver**

*Dependencies:* –

<span id="page-12-0"></span>**5.1.1.2 Initialization**

*Supporting Material:*

c

d

c

**tion**

*Description:*

*Use Case:* –

d

*Dependencies:* –

protected OS.

*Upstream requirements:* [RS\\_BRF\\_01104,](#page-23-2) [RS\\_BRF\\_01496](#page-23-3)

*Rationale:* Allow the configuration of MCU to wake-up.

from Idle/Sleep/Stop mode.

–

–

*Upstream requirements:* [RS\\_BRF\\_01096](#page-23-4)

*Rationale:* Basic functionality.

used by this module.

*Dependencies:* [SRS\_SPAL\_12125] Initialization of hardware resources

4

<span id="page-13-0"></span>**[SRS\_SPAL\_12125] All driver modules shall only initialize the configured re-**

*Description:* All driver modules shall only initialize the configured resources. Resources that are not configured in the configuration file shall not be touched.

*Use Case:* Timer channels 0..3 are used by the GPT driver, timer channels 4..6 are used

<span id="page-13-1"></span>**[SRS\_SPAL\_12163] All driver modules shall implement an interface for de-**

All driver modules shall implement an interface for de-initialization.

Values of registers which are not writeable are excluded. *Rationale:* Shut down the module. Create the same conditions like before initialization.

14 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

This service shall reset all module global variables and all SFRs that are used

*Rationale:* Allow integration with complex drivers without resource conflicts.

by this module to their default reset value.

*Supporting Material:*

**sources**

*Supporting Material:*

**initialization**

*Description:*

*Use Case:* – *Dependencies:* –

c

d

c

d

c

–

*Upstream requirements:* [RS\\_BRF\\_01096](#page-23-4)

–

*Upstream requirements:* [RS\\_BRF\\_01096](#page-23-4)

Empty queues.

by complex drivers

*Dependencies:* [SRS\_SPAL\_12057] Driver module initialization

<span id="page-14-0"></span>**[SRS\_SPAL\_12461] Specific rules regarding initialization of controller registers**

The following rules regarding initialization of controller registers shall apply to

1. If the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for initializing the register 2. If the register can affect several hardware modules and if it is an I/O register

3. If the register can affect several hardware modules and if it is not an I/O

1. All registers concerning the flash module shall be initialized by the flash

2. I/O Registers that can be used either for CAN, ADC or DIO shall be initialized

3. Registers that affect the clock settings of different hardware modules shall be

4. Registers affecting the mapping of the register set, RAM or EEPROM shall

The configurator (human or tool responsible for configuring the software) needs to get the register settings of the register that are not initialized directly by the

I/O register: Everything that can affect the functionality of a port pin.

**[SRS\_SPAL\_12462] The register initialization settings shall be published** d

*Description:* The implementers of the respective driver modules have to publish all register initialization settings in the driver modules documentation.

15 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

4. One-time writable registers that require initialization directly after reset shall

**shall apply to all driver implementations**

driver

driver

*Dependencies:* SRS\_SPAL\_12461

–

by the PORT driver

initialized by the MCU driver

be initialized in the startup code

all driver implementations:

it shall be initialized by the PORT driver

be initialized by the startup code

register it shall be initialized by the MCU driver

*Rationale:* Unambiguous initialization of controller registers, no changes in driver implementation needed for different configurations.

*Upstream requirements:* [RS\\_BRF\\_01096](#page-23-4)

d

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* –

c

*Dependencies:* –

<span id="page-15-1"></span>**[SRS\_SPAL\_12463] The register initialization settings shall be combined and**

and check them for consistency (dependency and conflict).

module that is responsible for initializing the hardware.

*Rationale:* Make sure all controller registers are used in a consistent way and all driver requirements on register initialization settings are fulfilled.

<span id="page-15-0"></span>**[SRS\_SPAL\_12068] The modules of the MCAL shall be initialized in a defined**

2. initialize overall registers (MCAL system module)

16 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

The modules of the MCAL shall be initialized in the following sequence:

system build process has to be restarted.

*Dependencies:* [SRS\_SPAL\_12461], [SRS\_SPAL\_12462]

1. disable global interrupts

4. global interrupts may be enabled *Rationale:* Defined initialization sequence without side effects.

3. initialize all drivers

The configurator shall combine all initialization settings from different drivers

If there are any inconsistencies, the configurator has to raise an error and the

If this check is successful it shall forward those combined settings to the

**forwarded**

*Description:*

*Supporting Material:*

**sequence**

*Description:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Use Case:* –

d

*Upstream requirements:* [RS\\_BRF\\_01096](#page-23-4)

–

*Upstream requirements:* [RS\\_BRF\\_01096](#page-23-4)

*Use Case:* Power On Reset

–

<span id="page-16-2"></span>**[SRS\_SPAL\_12069] All drivers of the SPAL that wake up from a wake-up interrupt**

Usually this notification is done from the ISR of the wake-up.

*Use Case:* The ISR of the associated wake-up interrupt calls the wake-up report function

<span id="page-16-1"></span>**[SRS\_SPAL\_00157] All drivers and handlers of the AUTOSAR Basic Software**

All drivers and handlers of the AUTOSAR Basic Software shall implement the following notification mechanisms (configurable per module) for use within the

**shall implement notification mechanisms of drivers and handlers** *Upstream requirements:* [RS\\_BRF\\_01064,](#page-23-1) [RS\\_BRF\\_02232,](#page-23-5) [RS\\_BRF\\_02168](#page-23-6)

• Polling (by reading a status information)

• Error reporting function of the Default Error Tracer

Avoidance of strong coupling and dependencies

• Event reporting function of the Diagnostic Event Manager

5

17 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

of the ECU State Manager if wake-up occurs.

All drivers of the SPAL that wake up from a wake-up interrupt shall report the wake-up reason to the ECU State Manager via the IO hardware abstraction. Notifications come from SPAL-drivers and shall be handled within the IO hardware abstraction module before the wake up reason is sent to the ECU

The ECU State Manager needs the wake-up reason. It allows guaranteeing low consumption. For the ICU for instance, it avoids the report of non valid wake-up

**shall report the wake-up reason**

d

*Description:*

*Rationale:*

*Supporting Material:*

c

d

*Description:*

*Rationale:*

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_01104](#page-23-2)

state manager.

Implementation hint:

reasons (spikes).

Basic Software:

• Callback functions

Flexible integration

–

<span id="page-16-0"></span>**5.1.1.3 Normal Operation**

4

**[SRS\_SPAL\_12169] All driver modules that provide different operation modes**

mode without the need of de-initialization and new initialization.

*Rationale:* Allow operation mode changes where a full de-initialization and a new initialization would cause not desired artifacts.

*Dependencies:* [SRS\_SPAL\_12064] Change of operation mode during running operation

**[SRS\_SPAL\_12063] All driver modules shall only support raw value mode** d

*Description:* All driver modules shall only support raw value mode. In this mode values

Raw value mode provides the highest performance.

voltage) and the other way round.

*Use Case:* The I/O Hardware Abstraction converts a raw ADC value to a scaled value (e.g.

18 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

passed via the API services are used directly without further scaling.

Scaling and adaptation to physical values is task of the ECU Abstraction Layer.

*Use Case:* Switch EEPROM driver from normal mode to burst mode

All driver modules that provide different operation modes shall provide a

This service allows switching from one operation mode to another operation

The completion of an EEPROM write command can be signaled via a callback function or by setting status information (which is accessible via the module

A fault occurred during EEPROM writing (cell defective) can be signaled to the

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

c

interface).

**shall provide a service for mode selection** d

–

–

–

Diagnostic Event Manager. *Dependencies:* Review annotation #35 of Mr. Schumpelt/Bosch

service for mode selection.

**[SRS\_SPAL\_12075] All drivers with random streaming capabilities shall use ap-**

All drivers with random streaming capabilities (memory drivers) shall use application buffers. The caller shall not change the data during job processing

The EEPROM write service gets a pointer to the source data to be written. During EEPROM write operation the driver reads data from the application

buffer. The EEPROM driver does not provide an own data buffer.

**[SRS\_SPAL\_12129] The ISRs shall be responsible for resetting the interrupt flags**

*Description:* The ISRs shall be responsible for resetting the interrupt flags and calling the

*Rationale:* The notification functions can be user defined and therefore not allowed to have

<span id="page-18-1"></span>**[SRS\_SPAL\_12064] All driver modules shall raise an error if the change of the**

This error condition shall never happen in correct system designs. 5

19 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

All driver modules shall raise an error if the change of the operation mode leads

**plication buffers** d

*Dependencies:* –

*Use Case:* – *Dependencies:* –

<span id="page-18-0"></span>**5.1.1.4 Fault Operation**

*Supporting Material:*

c

d

*Description:*

of the driver.

**and calling the according notification function** d

according notification function.

**operation mode leads to degradation of running operations**

to degradation of running operations.

The running operation shall be maintained.

*Upstream requirements:* [RS\\_BRF\\_02168,](#page-23-6) [RS\\_BRF\\_01440](#page-23-7)

Further comment:

direct access to hardware.

–

–

*Rationale:* Minimal RAM consumption, runtime efficiency

*Description:*

*Use Case:*

*Supporting Material:*

c

4

*Use Case:* The SPI EEPROM operation mode is valid during a running SPI communication

<span id="page-19-0"></span>**[SRS\_SPAL\_12448] All driver modules shall have a specific behavior after a de-**

In case of a development error detection, all driver modules shall

• skip the desired functionality (leave service without any action)

• in case of arbitrary return values (e.g. Dio\_ReadPort) return 0

Avoid processing of wrong API parameters and thus avoid damage to hardware

The driver service is called with a faulty input parameter value. The service shall NOT process the command (which might result in a serious malfunction).

• report the error to the Default Error Tracer (DET)

• in case of standard return value return E\_NOT\_OK

The development error detection is enabled for a Driver.

20 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

*Dependencies:* [SRS\_SPAL\_00157] Notification mechanisms of drivers and handlers

Uniform behavior of all SPAL modules.

or dangerous system behavior.

*Rationale:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

d

sequence.

–

*Upstream requirements:* [RS\\_BRF\\_02232](#page-23-5)

–

**velopment error detection**

*Dependencies:* [SRS\_SPAL\_12169] Control of operation mode

<span id="page-20-0"></span>**5.1.1.5 Shutdown Operation**

d

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

c

**pending on the selected operation mode**

operation mode.

Example:

–

<span id="page-20-2"></span>**5.2.1 Timing requirements**

*Rationale:* Allow enabling of module specific wake-up interrupts.

POWERMODE\_SLEEP'.

*Dependencies:* [SRS\_SPAL\_12169] Control of operation mode

<span id="page-20-1"></span>**5.2 Non-Functional Requirements (Qualities)**

*Upstream requirements:* [RS\\_BRF\\_01104](#page-23-2)

<span id="page-20-3"></span>**[SRS\_SPAL\_12067] All driver modules shall set their wake-up conditions de-**

*Description:* All driver modules shall set their wake-up conditions depending on the selected

The ECU state manager switches the ECU power mode to 'ECU\_

their configuration related to 'ECU\_POWERMODE\_SLEEP'.

**[SRS\_SPAL\_12077] All drivers shall provide a non blocking implementation** d

All drivers shall provide a non blocking implementation.

*Rationale:* Avoid undetermined waiting times. Allow all drivers to be used within a

cooperatively scheduled system.

timeout condition.

–

uncooperative usage of processor time' like long term loops.

*Use Case:* The waiting loop for the 'ADC Conversion Ready Flag' shall have an additional

21 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

Note: 'blocking implementation' in this requirement means 'insensible,

The modules 'GPT' and 'ICU' enable specific wake-up interrupts according to

**[SRS\_SPAL\_12078] The drivers shall be coded in a way that is most efficient in**

*Description:* The drivers shall be coded in a way that is most efficient in terms of memory

**[SRS\_SPAL\_12092] The driver's API shall be accessed by its handler or manager**

the handler/manager and access the driver's API directly.

The EEPROM driver is controlled exclusively by the NVRAM

*Rationale:* Consistent access. Handlers and Managers shall not be bypassed.

<span id="page-21-1"></span>**[SRS\_SPAL\_12265] Configuration data shall be kept constant**

be kept constant and available during runtime.

Usually, this init data structure is located in ROM.

5

22 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

If a driver is controlled by a handler or a manager, it is not allowed to bypass

Manager via the EEPROM Abstraction module and the Memory Abstraction

The contents of the init structure passed to the module via the init function shall

No other form of access to the EEPROM driver's API shall be allowed.

If a driver does not have a handler/manager above, it may be accessed directly.

**terms of memory and runtime resources** d

*Rationale:* Avoid waste of resources.

–

<span id="page-21-0"></span>**5.2.2 Software design requirements**

Interface.

–

*Upstream requirements:* [RS\\_BRF\\_01152](#page-23-8)

Comment:

*Dependencies:* –

*Supporting Material:*

c

d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

and runtime resources.

*Use Case:* Usage of the driver in embedded automotive systems.

4

**[SRS\_SPAL\_12264] Specification of configuration items shall be provided** d

• whether it is configurable before or after compile time

*Rationale:* Enable correct implementation of configuration parameters that allow for object

23 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

The SWS (software specification) shall specify for each configuration element

• where this configuration item is located (init data structure, configuration

*Rationale:* The module could access this structure at any time.

header file \*\_Cfg.h)

*Dependencies:* [SRS\_SPAL\_12263] Configuration after compile time

code delivery

–

*Use Case:* – *Dependencies:* –

–

<span id="page-22-0"></span>**5.2.3 Process requirements**

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Use Case:* –

c

[\[SRS\\_SPAL\\_00157\]](#page-16-1) [\[SRS\\_SPAL\\_12056\]](#page-11-4)

[\[SRS\\_SPAL\\_12057\]](#page-12-1) [\[SRS\\_SPAL\\_12068\]](#page-15-0) [\[SRS\\_SPAL\\_12125\]](#page-13-0) [\[SRS\\_SPAL\\_12163\]](#page-13-1) [\[SRS\\_SPAL\\_12461\]](#page-14-0) [\[SRS\\_SPAL\\_12463\]](#page-15-1)

[\[SRS\\_SPAL\\_12067\]](#page-20-3) [\[SRS\\_SPAL\\_12069\]](#page-16-2)

[\[SRS\\_SPAL\\_00157\]](#page-16-1) [\[SRS\\_SPAL\\_12064\]](#page-18-1)

[\[SRS\\_SPAL\\_00157\]](#page-16-1) [\[SRS\\_SPAL\\_12448\]](#page-19-0)

[\[SRS\\_SPAL\\_12267\]](#page-12-2)

[\[SRS\\_SPAL\\_12265\]](#page-21-1)

[\[SRS\\_SPAL\\_12064\]](#page-18-1)

[\[SRS\\_SPAL\\_12267\]](#page-12-2)

<span id="page-23-0"></span>**6 Requirements Tracing**

<span id="page-23-1"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-23-4"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-23-2"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and

<span id="page-23-8"></span>**[RS\_BRF\_01152]** AUTOSAR shall support limited

<span id="page-23-7"></span>**[RS\_BRF\_01440]** AUTOSAR services shall support

<span id="page-23-3"></span>**[RS\_BRF\_01496]** AUTOSAR shall standardize how

<span id="page-23-6"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

<span id="page-23-5"></span>**[RS\_BRF\_02232]** AUTOSAR shall support development

**Requirement Description Satisfied by**

wake-up of ECUs and buses

system diagnostic functionality

SLEEP mode are handled

events which move an ECU out of the

central classification and handling of abnormal operative conditions

with run-time assertion checks

dynamic reconfiguration

upper layer modules

shutdown of ECUs

callback functions in order to access

of these.

The following table references the features specified in [\[3\]](#page-24-3) and links to the fulfillments

**Table 6.1: Requirements Tracing**

24 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-24-0"></span>**7 References**

<span id="page-24-2"></span>[2] Glossary

<span id="page-24-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-24-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

25 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-25-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

<span id="page-25-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-25-4"></span>**A.1.3 Deleted Requirements in R24-11**

<span id="page-25-2"></span>**A.1.1 Added Requirements in R24-11**

none

none

none

<span id="page-25-1"></span>**A.1 Traceable item history of this document according to AU-**

26 of 26 Document ID 9: AUTOSAR\_CP\_RS\_SPALGeneral