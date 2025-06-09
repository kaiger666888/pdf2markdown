1 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

**Document Change History**

**Document Title** General Requirements on

SPAL

No content changes

Final to published

Editorial changes

specifications

Editorial changes

Editorial changes

Document

according to

description

Legal disclaimer revised

Changed Document Status from

SRS requirements refer to BMW

editorial changes; for details please refer to the ChangeDocumentation

Link Requirement with BSW Feature

Updating format of requirements

TPS\_StandardizationTemplate

removed "All other registers shall be initialized by the start-up code" from

Changes in SRS\_SPAL\_12461:

Removed references to HIS

minor corrections / clarifications /

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 9

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Legal disclaimer revised

 Updated the use case in SRS\_SPAL\_12092

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

Split the document. Each SPAL

driver now has its own requirements

Changed the wake-up requirements.

extended

BSW12161

document.

Initial release

 Added 3 requirements Changed 9 requirements Rejected 5 requirements

Document meta information

Small layout adaptations made

 Deleted the supporting material in SRS\_SPAL\_12077 since it was referencing a rejected requirement

2 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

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

5 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

This document specifies general requirements on Basic Software Modules of the

The selection of modules is derived from the WP Architecture BSW Module List and

First scope for specification of requirements on basic software modules are systems which are not safety relevant. For this reason safety requirements are assigned to

Memory drivers and interfaces (internal/external EEPROM, Flash, Flash

<span id="page-4-0"></span>**1 Scope of Document**

ECU Abstraction Layer

EEPROM Emulation)

I/O Hardware Abstraction

Microcontroller Abstraction Layer

Those modules are of the following type:

Drivers for µC-internal and external peripherals

Layered Architecture. The following modules are in scope:

I/O drivers (PORT, ADC, DIO, PWM, ICU, OCU)

ECU onboard communication drivers and handlers (SPI)

System drivers (internal/external Watchdog, MCU, GPT, RAM test)

following software layers:

 Handlers Interfaces

**Constraints**

medium priority.

6 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Requirements Guidelines**

<span id="page-5-1"></span>**2.1 Conventions Used**

specified in [5].

different course.

provides.)

described with this label.

<span id="page-5-2"></span>**2.2 Requirements quality**

All Requirements shall have the following properties:

Existing specifications shall be referenced (in form of a single requirement).

The representation of requirements in AUTOSAR documents follows the table

 In requirements, the following specific semantics are used (taken from Request for Comment RFC 2119 from the Internet Engineering Task Force IETF)

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119. Note that the requirement

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the definition

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the definition

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

level of the document in which they are used modifies the force of these words.

is an absolute requirement of the specification.

is an absolute prohibition of the specification.

Differences to these specifications are specified as additional requirements.

Requirements shall not be repeated within one requirement or in other

All requirements shall allow one possibility of interpretation only. Only

Each Requirement shall only contain one requirement. A Requirement is

7 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

Redundancy

Clearness

Atomicity

Testability

Traceability

<span id="page-6-0"></span>**2.3 Requirements identification**

<span id="page-6-1"></span>**2.4 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- Usability

- ...

- Normal Operation - Shutdown Operation - Fault Operation

unique ID rather than chapter or page numbers!

Each chapter shall be structured in the following way:

requirements

technical terms of the glossary may be used.

atomic if it cannot be split up in further requirements.

Requirements shall be testable by analysis, review or test.

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

The source and status of a requirement shall be visible at all times.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions please refer to this

8 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

MCAL Microcontroller Abstraction Layer

*Acronym: Description:* CS Chip Select

DIO Digital Input Output ECU Electric Control Unit ICU Interrupt Capture Unit

MCU Microcontroller Unit

MMU Memory Management Unit

NMI Non Maskable Interrupt

group) SFR Special Function Register RTE Runtime Environment

UNINIT Uninitialized (= not initialized)

WP Work Package

*Acronym: Description:* STD Standard REQ Requirement

expected to be known.

OS Operating System OCU Output Compare Unit PLL Phase Locked Loop PWM Pulse Width Modulation

AUTOSAR glossary. These must appear in a local glossary.

Acronyms and abbreviations that have a local scope are not contained in the

MAL Old name of Microcontroller Abstraction Layer (replaced by MCAL

SPAL Standard Peripheral Abstraction Layer (The name of this working

As this is a document from professionals for professionals, all other terms are

because 'MAL' is a French term meaning 'bad')

Master A device controlling other devices (slaves, see below) Slave A device being completely controlled by a master device

RX Reception (in the context of bus communication)

9 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

1. Don't do anything within our callbacks that exceeds 50 µs runtime this will

2. Each driver specification is designed so that the driver itself will take care of

3. Application buffers shall be passed as pointers from the user to the driver.

The clock frequency is a parameter that has a very large influence to most of the drivers included in WP "Specification / Standardization of BSW". Below is a list of the

Conclusion: Most of the drivers have a strong dependency of the clock frequency therefore it is very important to carefully consider the influence across the whole

The drivers included in WP "Specification / Standardization of BSW" shall support the

Different clock modes have to be supported. All drivers shall support re-initialization with different configuration settings. Please refer to the document "ECU State

Due to different timing requirements (e.g. ECUs that wake up cyclically and only check some inputs and go to sleep again as fast as possible) different initialization

Conclusion: It is not possible to have a standard wake-up sequence. This sequence depends on the microcontroller hardware and the system requirements. Current specified concept allows for a standardized way to handle wake-up signaling and

ECU power modes defined in the Specification of ECU State Manager.

software modules that do not have a direct dependency on the clock frequency:

<span id="page-8-0"></span>**4 Conceptual Issues**

affect the system performance too much.

system when configuring each software component.

<span id="page-8-3"></span>**4.3 MCAL relevant ECU Power Modes**

atomicity and data integrity for data inside of the driver.

<span id="page-8-2"></span>**4.2 List of drivers not affected by the clock frequency**

<span id="page-8-1"></span>**4.1 General Rules**

 PORT DIO

Manager".

<span id="page-8-4"></span>**4.4 Wake-up Scenarios**

procedures are necessary. Examples: Initialization after Wake-up

Initialization after Power On Reset

offers the possibility to customize the actual wake-up sequence.

RAM test

10 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

<span id="page-9-0"></span>**4.5 Scheduling and integration of drivers**

comparison to pre-emptive systems

system than with a full pre-emptive

are:

code.

Today, 90% of the functions of known ECUs are scheduled cooperatively. Reasons

Technical: Better possibility to create a deterministic behavior

Historical: Many ECUs are using a cooperative scheduling concept

Technical: Lower overhead (task switch time and task stack consumption) in

Technical: It is easier to reach stable 95% system load with a cooperative

For this reason, all drivers shall allow to be used within a cooperatively scheduled system. They shall not implement blocking code and expect that they are pre-empted by the operating system. Implementation hint: use state machines instead of linear

SRS\_SPAL\_00157, SRS\_SPAL\_12056

SRS\_SPAL\_12057, SRS\_SPAL\_12068, SRS\_SPAL\_12125, SRS\_SPAL\_12163, SRS\_SPAL\_12461, SRS\_SPAL\_12463

SRS\_SPAL\_12067, SRS\_SPAL\_12069,

SRS\_SPAL\_00157, SRS\_SPAL\_12064

SRS\_SPAL\_00157, SRS\_SPAL\_12448

SRS\_SPAL\_12267

SRS\_SPAL\_12265

SRS\_SPAL\_12064

SRS\_SPAL\_12267

11 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Requirements Tracing**

RS\_BRF\_01064 AUTOSAR BSW shall provide

upper layer modules

RS\_BRF\_01096 AUTOSAR shall support start-up and shutdown of ECUs

RS\_BRF\_01104 AUTOSAR shall support sleep and

RS\_BRF\_01152 AUTOSAR shall support limited

RS\_BRF\_01440 AUTOSAR services shall support

RS\_BRF\_01496 AUTOSAR shall standardize how

RS\_BRF\_02168 AUTOSAR diagnostics shall provide

RS\_BRF\_02232 AUTOSAR shall support

checks

wake-up of ECUs and buses

system diagnostic functionality

events which move an ECU out of the SLEEP mode are handled

a central classification and handling of abnormal operative conditions

development with run-time assertion

dynamic reconfiguration

**Requirement Description Satisfied by**

callback functions in order to access

12 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

**6.1.1.1.3 [SRS\_SPAL\_12267] Wakeup sources shall be initialized by MCAL drivers** 

This chapter contains general requirements which apply to all modules of the Microcontroller and ECU Abstraction Layers, but not necessarily to Basic Software

**6.1.1.1.1 [SRS\_SPAL\_12263] The implementation of all driver modules shall** 

callback functions

*Use Case:* Internal development models of e.g. SVDO and Hella *Dependencies:* [SRS\_SPAL\_12264] Specification of configuration items

structure. *Rationale:* Delivery of driver modules as object code

mechanisms.

a protected OS.

**of notification mechanism**

*Rationale:* Flexibility and scalability

**and/or the MCU driver**

*Description:* The implementation of all driver modules shall allow the configuration of the following module parameter types at link time: values written to hardware registers

*Supporting Material:* Sophisticated software design techniques are necessary to achieve similar scalability and resource efficiency like source code.

**6.1.1.1.2 [SRS\_SPAL\_12056] All driver modules shall allow the static configuration** 

*Description:* All driver modules shall allow the static configuration of notification

*Use Case:* Give the possibility to run a driver within a protected operating system.

**allow the configuration of specific module parameter types at link time**

values used within the driver module (e.g. timings)

Pointers to callback functions shall not be passed via the API.

MISRA recommends avoiding dynamic pointers to functions.

Callbacks passed by the API and "pointing anywhere" cannot be used within

Those parameters shall be placed in a module external initialization data

<span id="page-11-0"></span>**6 Requirement Specification**

<span id="page-11-1"></span>**6.1 Functional Requirements**

<span id="page-11-2"></span>**6.1.1 General Requirements** 

Modules of other layers.

**6.1.1.1 Configuration**

*Type:* Valid

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01064)

⌈

⌋()

⌈

⌈

13 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

used by this module to their default reset value.

*Rationale:* Shut down the module. Create the same conditions like before initialization.

Values of registers which are not writeable are excluded.

*Description:* Wakeup sources shall be initialized by MCAL drivers and/or the MCU driver.

*Use Case:* The GPT interrupt is enabled by the GPT driver and should wake-up the

**6.1.1.2.1 [SRS\_SPAL\_12057] All driver modules shall implement an interface for** 

*Description:* All driver modules shall implement an interface for initialization.

**6.1.1.2.2 [SRS\_SPAL\_12125] All driver modules shall only initialize the** 

*Rationale:* Allow integration with complex drivers without resource conflicts.

used by complex drivers *Dependencies:* [SRS\_SPAL\_12057] Driver module initialization

Empty queues.

*Description:* All driver modules shall only initialize the configured resources. Resources

*Use Case:* Timer channels 0..3 are used by the GPT driver, timer channels 4..6 are

**6.1.1.2.3 [SRS\_SPAL\_12163] All driver modules shall implement an interface** 

*Description:* All driver modules shall implement an interface for de-initialization.

that are not configured in the configuration file shall not be touched.

This service shall reset all module global variables and all SFRs that are

are used by this module.

*Dependencies:* [SRS\_SPAL\_12125] Initialization of hardware resources

MCU from Idle/Sleep/Stop mode.

*Rationale:* Allow the configuration of MCU to wake-up.

Possible wake-up sources are e.g. reset, watchdog, NMI, interrupt etc.

This service shall initialize all module global variables and those SFRs that

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.1.1.2 Initialization**

⌈

⌈

⌈

⌋(RS\_BRF\_01104,RS\_BRF\_01496)

**initialization**

*Rationale:* Basic functionality.

**configured resources**

**for de-initialization**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋( RS\_BRF\_01096)

⌋( RS\_BRF\_01096)

14 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

*Description:* The configurator shall combine all initialization settings from different drivers

and check them for consistency (dependency and conflict).

If this check is successful it shall forward those combined settings to the

**6.1.1.2.4 [SRS\_SPAL\_12461] Specific rules regarding initialization of controller** 

*Description:* The following rules regarding initialization of controller registers shall apply to

initializing the register

*Rationale:* Unambiguous initialization of controller registers, no changes in driver

the flash driver

*Supporting Material:* I/O register: Everything that can affect the functionality of a port pin.

**6.1.1.2.5 [SRS\_SPAL\_12462] The register initialization settings shall be** 

**6.1.1.2.6 [SRS\_SPAL\_12463] The register initialization settings shall be** 

directly by the driver

*Description:* The implementers of the respective driver modules have to publish all

*Rationale:* The configurator (human or tool responsible for configuring the software)

implementation needed for different configurations. *Use Case:* 1) All registers concerning the flash module shall be initialized by

be initialized by the PORT driver

1. If the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for

2. If the register can affect several hardware modules and if it is an

3. If the register can affect several hardware modules and if it is not

4. One-time writable registers that require initialization directly after

2) I/O Registers that can be used either for CAN, ADC or DIO shall

3) Registers that affect the clock settings of different hardware

4) Registers affecting the mapping of the register set, RAM or

I/O register it shall be initialized by the PORT driver

an I/O register it shall be initialized by the MCU driver

reset shall be initialized by the startup code

modules shall be initialized by the MCU driver

EEPROM shall be initialized in the startup code

register initialization settings in the driver modules documentation.

needs to get the register settings of the register that are not initialized

**registers shall apply to all driver implementations**

all driver implementations:

*Supporting Material:* ⌋(RS\_BRF\_01096)

*Type:* Valid

*Dependencies:* --

**published**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Dependencies:* SRS\_SPAL\_12461

**combined and forwarded**

⌋(RS\_BRF\_01096)

⌈

⌋()

⌈

⌈

module that is responsible for initializing the hardware.

requirements on register initialization settings are fulfilled.

2. initialize overall registers (MCAL system module)

the system build process has to be restarted. *Rationale:* Make sure all controller registers are used in a consistent way and all driver

**6.1.1.2.7 [SRS\_SPAL\_12068] The modules of the MCAL shall be initialized in a** 

*Description:* The modules of the MCAL shall be initialized in the following sequence: 1. disable global interrupts

4. global interrupts may be enabled

**6.1.1.2.8 [SRS\_SPAL\_12069] All drivers of the SPAL that wake up from a wake-**

*Description:* All drivers of the SPAL that wake up from a wake-up interrupt shall report the

*Rationale:* The ECU State Manager needs the wake-up reason. It allows guaranteeing

function of the ECU State Manager if wake-up occurs.

*Use Case:* The ISR of the associated wake-up interrupt calls the wake-up report

wake-up reason to the ECU State Manager via the IO hardware abstraction.

Notifications come from SPAL-drivers and shall be handled within the IO hardware abstraction module before the wake up reason is sent to the ECU

low consumption. For the ICU for instance, it avoids the report of non valid

Usually this notification is done from the ISR of the wake-up.

3. initialize all drivers

*Rationale:* Defined initialization sequence without side effects.

**up interrupt shall report the wake-up reason** 

state manager.

Implementation hint:

wake-up reasons (spikes).

*Dependencies:* [SRS\_SPAL\_12461], [SRS\_SPAL\_12462]

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**6.1.1.3 Normal Operation**

⌋(RS\_BRF\_01104)

⌋(RS\_BRF\_01096)

**defined sequence**

*Use Case:* Power On Reset

⌋(RS\_BRF\_01096)

⌈

⌈

If there are any inconsistencies, the configurator has to raise an error and

15 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

16 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

**6.1.1.3.1 [SRS\_SPAL\_00157] All drivers and handlers of the AUTOSAR Basic** 

*Description:* All drivers and handlers of the AUTOSAR Basic Software shall implement

Polling (by reading a status information)

Avoidance of strong coupling and dependencies *Use Case:* The completion of an EEPROM write command can be signaled via a

**6.1.1.3.2 [SRS\_SPAL\_12169] All driver modules that provide different operation** 

*Description:* All driver modules that provide different operation modes shall provide a

*Rationale:* Allow operation mode changes where a full de-initialization and a new initialization would cause not desired artifacts.

*Dependencies:* [SRS\_SPAL\_12064] Change of operation mode during running operation

**6.1.1.3.3 [SRS\_SPAL\_12063] All driver modules shall only support raw value** 

*Description:* All driver modules shall only support raw value mode. In this mode values

*Rationale:* Scaling and adaptation to physical values is task of the ECU Abstraction

(e.g. voltage) and the other way round.

Raw value mode provides the highest performance. *Use Case:* The I/O Hardware Abstraction converts a raw ADC value to a scaled value

Error reporting function of the Default Error Tracer

within the Basic Software:

module interface).

*Dependencies:* Review annotation #35 of Mr. Schumpelt/Bosch

⌋( RS\_BRF\_01064, RS\_BRF\_02232, RS\_BRF\_02168)

Layer.

Callback functions

the Diagnostic Event Manager.

**modes shall provide a service for mode selection**

service for mode selection.

*Use Case:* Switch EEPROM driver from normal mode to burst mode

the following notification mechanisms (configurable per module) for use

Event reporting function of the Diagnostic Event Manager

callback function or by setting status information (which is accessible via the

A fault occurred during EEPROM writing (cell defective) can be signaled to

This service allows switching from one operation mode to another operation

mode without the need of de-initialization and new initialization.

passed via the API services are used directly without further scaling.

**handlers**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**mode**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Rationale:* Flexible integration

⌈

⌈

⌋()

⌈

**Software shall implement notification mechanisms of drivers and** 

17 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

**6.1.1.3.4 [SRS\_SPAL\_12075] All drivers with random streaming capabilities** 

*Description:* All drivers with random streaming capabilities (memory drivers) shall use

*Use Case:* The EEPROM write service gets a pointer to the source data to be written.

**6.1.1.3.5 [SRS\_SPAL\_12129] The ISRs shall be responsible for resetting the interrupt flags and calling the according notification function**

according notification function.

have direct access to hardware.

**6.1.1.4.1 [SRS\_SPAL\_12064] All driver modules shall raise an error if the** 

*Use Case:* The SPI EEPROM operation mode is valid during a running SPI

communication sequence. *Dependencies:* [SRS\_SPAL\_12169] Control of operation mode

Further comment:

**change of the operation mode leads to degradation of running** 

*Description:* All driver modules shall raise an error if the change of the operation mode leads to degradation of running operations. The running operation shall be maintained.

This error condition shall never happen in correct system designs.

*Description:* The ISRs shall be responsible for resetting the interrupt flags and calling the

*Rationale:* The notification functions can be user defined and therefore not allowed to

processing of the driver. *Rationale:* Minimal RAM consumption, runtime efficiency

application buffers. The caller shall not change the data during job

buffer. The EEPROM driver does not provide an own data buffer.

During EEPROM write operation the driver reads data from the application

**shall use application buffers**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**6.1.1.4 Fault Operation**

**operations**

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

⌋(RS\_BRF\_02168,RS\_BRF\_01440)

⌋()

⌈

⌋()

⌈

⌋()

⌈

18 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

*Rationale:* Avoid undetermined waiting times. Allow all drivers to be used within a

**6.1.1.4.2 [SRS\_SPAL\_12448] All driver modules shall have a specific behavior** 

report the error to the Default Error Tracer (DET)

in case of standard return value return E\_NOT\_OK

skip the desired functionality (leave service without any action)

in case of arbitrary return values (e.g. Dio\_ReadPort) return 0

The driver service is called with a faulty input parameter value. The service

Avoid processing of wrong API parameters and thus avoid damage to

shall NOT process the command (which might result in a serious

*Description:* In case of a development error detection, all driver modules shall

hardware or dangerous system behavior.

*Dependencies:* [SRS\_SPAL\_00157] Notification mechanisms of drivers and handlers

**6.1.1.5.1 [SRS\_SPAL\_12067] All driver modules shall set their wake-up conditions depending on the selected operation mode**

selected operation mode. *Rationale:* Allow enabling of module specific wake-up interrupts.

*Dependencies:* [SRS\_SPAL\_12169] Control of operation mode

'ECU\_POWERMODE\_SLEEP'.

**6.2.1.1 [SRS\_SPAL\_12077] All drivers shall provide a non blocking** 

*Description:* All drivers shall provide a non blocking implementation.

*Description:* All driver modules shall set their wake-up conditions depending on the

The ECU state manager switches the ECU power mode to

to their configuration related to 'ECU\_POWERMODE\_SLEEP'.

The modules 'GPT' and 'ICU' enable specific wake-up interrupts according

Note: 'blocking implementation' in this requirement means 'insensible,

uncooperative usage of processor time' like long term loops.

*Use Case:* The development error detection is enabled for a Driver.

**after a development error detection**

*Rationale:* Uniform behavior of all SPAL modules.

malfunction).

⌈

⌈

⌈

*Type:* Valid

*Supporting Material:* --

**6.1.1.5 Shutdown Operation**

*Type:* valid

*Supporting Material:* --

<span id="page-17-1"></span>**6.2.1 Timing requirements**

*Type:* Valid

**implementation**

⌋(RS\_BRF\_01104)

*Use Case:* Example:

<span id="page-17-0"></span>**6.2 Non-Functional Requirements**

⌋(RS\_BRF\_02232)

19 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

*Description:* The contents of the init structure passed to the module via the init function shall be kept constant and available during runtime.

Usually, this init data structure is located in ROM.

cooperatively scheduled system.

**efficient in terms of memory and runtime resources**

and runtime resources.

*Use Case:* Usage of the driver in embedded automotive systems.

additional timeout condition.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**manager**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01152)

*Rationale:* Avoid waste of resources.

directly.

Interface.

Comment:

*Rationale:* The module could access this structure at any time.

<span id="page-18-0"></span>**6.2.2 Software design requirements**

⌋()

⌈

⌋()

⌈

⌋()

⌈

*Use Case:* The waiting loop for the 'ADC Conversion Ready Flag' shall have an

**6.2.1.2 [SRS\_SPAL\_12078] The drivers shall be coded in a way that is most** 

*Description:* The drivers shall be coded in a way that is most efficient in terms of memory

**6.2.2.1 [SRS\_SPAL\_12092] The driver's API shall be accessed by its handler or** 

*Description:* If a driver is controlled by a handler or a manager, it is not allowed to bypass

*Rationale:* Consistent access. Handlers and Managers shall not be bypassed. *Use Case:* The EEPROM driver is controlled exclusively by the NVRAM

**6.2.2.2 [SRS\_SPAL\_12265] Configuration data shall be kept constant**

the handler/manager and access the driver's API directly.

If a driver does not have a handler/manager above, it may be accessed

Manager via the EEPROM Abstraction module and the Memory Abstraction

No other form of access to the EEPROM driver's API shall be allowed.

20 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

<span id="page-19-0"></span>**6.2.3 Process requirements**

**provided**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

element

object code delivery

*Dependencies:* [SRS\_SPAL\_12263] Configuration after compile time

⌈

⌋()

**6.2.3.1 [SRS\_SPAL\_12264] Specification of configuration items shall be** 

*Description:* The SWS (software specification) shall specify for each configuration

configuration header file \*\_Cfg.h) *Rationale:* Enable correct implementation of configuration parameters that allow for

 whether it is configurable before or after compile time where this configuration item is located (init data structure,

21 of 21 Document ID 9: AUTOSAR\_SRS\_SPALGeneral - AUTOSAR confidential -

<span id="page-20-0"></span>**7 References**

[1] Glossary

None.

<span id="page-20-1"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

AUTOSAR\_TR\_Glossary.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

[5] Software Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-20-2"></span>**7.2 Related standards and norms**