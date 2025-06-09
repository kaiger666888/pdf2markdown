Basic Software Modules

 New naming convention (SRS\_BSW\_00494) Introduced IDSM concept (SRS\_BSW\_00488 – SRS\_BSW\_00493)

> development error (SRS\_BSW\_00369)

SRS\_BSW\_00377)

No content changes

Final to published

of security events (SRS\_BSW\_00488)

module initialization (SRS\_BSW\_00487) Header File Cleanup

Editorial Changes

Editorial changes

updated

Clarification about no return after

 Updated enum examples with values (SRS\_BSW\_00441,

Changed Document Status from

Added requirement for errors for

Obsolete references removed

 Life cycle change for header files Related standards and norms are

Added requirement for classification

1 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**Document Change History**

**Document Title** General Requirements on

**Date Release Changed by Change Description**

Release Management

Release

Release Management

Release Management

Management

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 43

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

Editorial Changes

SRS\_BSW\_00403

SRS\_BSW\_00351 Modified requirement

SRS\_BSW\_00450

obsolete

errors

uration

errors

Editorial changes

Editorial changes

one module

Editorial changes

more abstract view

Introduce new requirement

Introduce new requirement

SRS\_BSW\_00406 and

to SWS\_BSWGeneral

Incorporation of concept

Debugging support marked as

Alignment of post-build configuration

Rephrasing of definition of runtime

SupportForPBLAndPBSECUConfig

 Erased/modified requirements about standard header files providing a

interfaces and the corresponding types into a dedicated header file for

Deleted a redundant requirement

Improved definition of run-time

Revised the management of

 Interfaces for C90 has been added Support for MISRA 2012 updated Obsolete references removed

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

Interface for BSW Modules to DEM

improvement callback functions of

Improvement of safety and integrity

 Improvement of safety and integrity: Limitation on callers for Init and

New implementation requirements

 Adaptation to the Include structure of the BSW modules. (e.g. RTE

The format of VENDOR\_ID adapted

for the interrupt routines in the BSW

and Debouncing for DEM Declaration and implementation requirements for the interrupt routines in the BSW modules

Function prototype and

AUTOSAR Services

definite functions Re-entrant handling

headers handling)

to ease the verification

modules

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

3 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

Changed Requirement

Changed Requirement

Changed Requirement

Changed Requirement

requirement relaxed. Changed Requirement

checks.

files.

[SRS\_BSW\_00416] (sequence of initialisation): added check of uninitialized module calls.

[SRS\_BSW\_00004] (version check): reworded to specify pass criteria of

[SRS\_BSW\_00346] (Basic set of module files): added Link-time and Post-Build configuration header

[SRS\_BSW\_00408] (Configuration parameter naming convention):

[SRS\_BSW\_00440] (Function Prototype for Callback functions of AUTOSAR): modified callback call

[SRS\_BSW\_00414] (Parameter if init function): added check on coherence of configuration type (pre-compile, link time, post-build)

[SRS\_BSW\_00462] (Requirement

mechanism through RTE.

and pointer passed to API.

Id for Standardized Autosar Interface): AUTOSAR Standard Interfaces description has now a Requirement ID and is binding.

Changed Requirement

Added Requirement

**Document Change History**

**Date Release Changed by Change Description**

Administration

2009-12-18 4.0.1 AUTOSAR

4 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

 Added New Requirements: [BSW00443], [BSW00444], [BSW00445], [BSW00446],

> [SRS\_BSW\_00442], [SRS\_BSW\_00448], [SRS\_BSW\_00447], [SRS\_BSW\_00450], [SRS\_BSW\_00453], [SRS\_BSW\_00455], [SRS\_BSW\_00456], [SRS\_BSW\_00457, [SRS\_BSW\_00449]

Removed Requirements :

 [BSW00434] The Schedule Module provides an API for exclusive areas.

 [BSW00431] The BSW Scheduler module implements task bodies. These requirements are available in

SRS RTE SRS\_Rte\_00222,

RTE00225 respectively.

 Changed requirements: [SRS\_BSW\_00416], [SRS\_BSW\_00407], SRS\_BSW\_00379], [SRS\_BSW\_00435], [SRS\_BSW\_00305], [SRS\_BSW\_00429], [SRS\_BSW\_00318], [SRS\_BSW\_00004], [SRS\_BSW\_00402], [SRS\_BSW\_00373], [SRS\_BSW\_00406], [SRS\_BSW\_00414], [SRS\_BSW\_00347], [SRS\_BSW\_00343], [SRS\_BSW\_00003], [SRS\_BSW\_00347]

Legal disclaimer revised

**Document Change History**

**Date Release Changed by Change Description**

Administration

2010-09-30 3.1.5 AUTOSAR

5 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

Legal disclaimer revised

AUTOSAR Services

Changes done for Interrupt

Document meta information

Small layout adaptations made

and Debouncing for DEM Changes in Configuration

 Module Headerfile Structure Naming separation of different instances of BSW drivers

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

Interface for BSW Modules to DEM

convention

Services

extended

Requirements

Second release

Initial release

 [SRS\_BSW\_00439] Declaration of interrupt handlers and ISRs [SRS\_BSW\_00440] Function

prototype for callback functions of

Handling, Configuration Parameter Naming Convention and AUTOSAR

 [SRS\_BSW\_00441] Enumeration literals and define naming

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

6 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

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

7 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

The goal of AUTOSAR WP Architecture and this document is to define a common set of basic requirements that apply to all SW modules of the AUTOSAR Basic Software. These requirements shall be adopted and refined by the work packages responsible

The functional requirements defined in this document shall be referenced in each

First scope for specification of requirements on Basic Software Modules are systems which are not safety relevant. For this reason safety requirements are assigned to

<span id="page-8-1"></span>Software Specification (SWS) document of the AUTOSAR Basic Software.

<span id="page-8-0"></span>**1 Scope of this document**

**1.1 Constraints**

medium priority.

for the specification of Basic SW modules .

9 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "MAY", and "OPTIONAL" in this document are to be interpreted as:

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word means that the definition is an absolute requirement of the

MUST NOT: This phrase means that the definition is an absolute prohibition of

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

<span id="page-9-0"></span>**2 How to read this document**

specified in [TPS\_STDT\_00078].

Internet Engineering Task Force IETF).

specification due to legal issues.

choosing a different course.

feature the option provides.)

the specification due to legal constraints.

any behavior described with this label.

**2.1 Conventions used**

specification.

of the specification.

<span id="page-9-1"></span>unique ID rather than chapter or page numbers!

10 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

All requirements tables comply with the template TPS\_StdT\_00077.

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

SW modules that are part of the AUTOSAR Basic Software.

For each requirement defined in the document "General Requirements on Basic Software Modules", there shall be a reference to the AUTOSAR release(s) for which the requirement is valid. This is achieved by the row "AUTOSAR release" in the

This Requirements Specification contains general requirements that are valid for all

The obligatory part of the requirements is stated in the description of each

<span id="page-10-0"></span>**2.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

requirement description table.

**2.3 Mapping to AUTOSAR releases**

- Timing Requirements - Resource Usage

- Initialization

- …

<span id="page-10-1"></span>- ...

- Usability

requirement.

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

11 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

Interrupt frame An interrupt frame is the code which is generated by the compiler or the assembler

ISR Interrupt Service Routine. Also used as a macro to declare in C a cat2 interrupt

Cat1 Category 1. Cat1 interrupts are not supported by the OS and are only allowed to

make a very small selection of OS calls to enable and disable all interrupts.

Cat2 Category 2. Cat2 ISRs are supported by the OS and can make OS calls.

code for prefix and postfix of interrupt routines. This code is Microcontroller specific

<span id="page-11-0"></span>**3 Acronyms and abbreviations**

service routine.

*Acronym: Description:*

*Abbreviation: Description:*

12 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

<span id="page-12-0"></span>**4 Requirements Tracing**

RS\_BRF\_00057 AUTOSAR shall define a

RS\_BRF\_00129 AUTOSAR shall support data

protection

RS\_BRF\_01000 AUTOSAR architecture shall

RS\_BRF\_01008 AUTOSAR shall organize the

RS\_BRF\_01016 AUTOSAR shall provide a

RS\_BRF\_01024 AUTOSAR shall provide

symbols

RS\_BRF\_01028 AUTOSAR shall provide

RS\_BRF\_01032 AUTOSAR modules shall

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

RS\_BRF\_01064 AUTOSAR BSW shall

modules

software layers

**Requirement Description Satisfied by**

SRS\_BSW\_00437

SRS\_BSW\_00472

SRS\_BSW\_00006

SRS\_BSW\_00161

SRS\_BSW\_00461

SRS\_BSW\_00411

SRS\_BSW\_00402

SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00453, SRS\_BSW\_00456,

SRS\_BSW\_00300, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00357, SRS\_BSW\_00373, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00410, SRS\_BSW\_00441, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00480, SRS\_BSW\_00481, SRS\_BSW\_00482, SRS\_BSW\_00487

SRS\_BSW\_00350, SRS\_BSW\_00408,

SRS\_BSW\_00003, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00334, SRS\_BSW\_00341, SRS\_BSW\_00351, SRS\_BSW\_00374, SRS\_BSW\_00379,

SRS\_BSW\_00007, SRS\_BSW\_00308, SRS\_BSW\_00358, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00371, SRS\_BSW\_00379, SRS\_BSW\_00414, SRS\_BSW\_00440, SRS\_BSW\_00454, SRS\_BSW\_00462, SRS\_BSW\_00477, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00483, SRS\_BSW\_00484, SRS\_BSW\_00485, SRS\_BSW\_00486

SRS\_BSW\_00333, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00384, SRS\_BSW\_00440, SRS\_BSW\_00457

memory mapping mechanism

corruption detection and

organize the BSW in a hardware independent and a hardware dependent layer

and a microcontroller dependent layer

modular design inside

naming rules for public

naming conventions for symbols in its documentation

provide meta data information

shall provide standardized

provide callback functions in order to access upper layer

hardware dependent layer in a microcontroller independent

13 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

SRS\_BSW\_00101, SRS\_BSW\_00395,

SRS\_BSW\_00459, SRS\_BSW\_00460

SRS\_BSW\_00407, SRS\_BSW\_00432

SRS\_BSW\_00323, SRS\_BSW\_00393

SRS\_BSW\_00336

SRS\_BSW\_00375

SRS\_BSW\_00406

SRS\_BSW\_00314

SRS\_BSW\_00009

SRS\_BSW\_00416

SRS\_BSW\_00172

SRS\_BSW\_00375

SRS\_BSW\_00425

SRS\_BSW\_00170

SRS\_BSW\_00410

SRS\_BSW\_00162

RS\_BRF\_01096 AUTOSAR shall support

ECUs

RS\_BRF\_01104 AUTOSAR shall support

RS\_BRF\_01136 AUTOSAR shall support

start-up

RS\_BRF\_01144 AUTOSAR shall support

runtime

RS\_BRF\_01160 AUTOSAR shall support

core MCUs

RS\_BRF\_01192 AUTOSAR shall document all

and the BSW

RS\_BRF\_01208 AUTOSAR OS shall support

RS\_BRF\_01320 AUTOSAR RTE shall

modules

RS\_BRF\_01352 AUTOSAR RTE shall offer

RS\_BRF\_01384 AUTOSAR RTE shall support

data

RS\_BRF\_01440 AUTOSAR services shall

RS\_BRF\_01464 AUTOSAR services shall

RS\_BRF\_01480 AUTOSAR shall support

RS\_BRF\_01616 AUTOSAR communication

signals

RS\_BRF\_01856 AUTOSAR microcontroller

functionality

and buses

start-up and shutdown of

sleep and wake-up of ECUs

variants of configured BSW data resolved after system

configuration parameters which allow to trade interrupt response time against

BSW distribution on multi-

architectural constraints which exist to use the RTE

to start lists of tasks regularly

direct read/write data access, and alternatively pre-read data before a runnable is called and post-write data after the runnable returns

automatic range checks of

support system diagnostic

software component local modes, ECU global modes, and system wide modes

shall support initial values for

abstraction shall provide access to internal MCU

support standardized handling of watchdogs

schedule SWC and BSW

14 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

SRS\_BSW\_00162

SRS\_BSW\_00162

SRS\_BSW\_00162

SRS\_BSW\_00162

SRS\_BSW\_00162

SRS\_BSW\_00162

SRS\_BSW\_00162

SRS\_BSW\_00162

SRS\_BSW\_00162

SRS\_BSW\_00162

SRS\_BSW\_00302

SRS\_BSW\_00328

SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491, SRS\_BSW\_00492, SRS\_BSW\_00493

configuration RS\_BRF\_01864 AUTOSAR microcontroller

digital I/O ports

RS\_BRF\_01872 AUTOSAR microcontroller

RS\_BRF\_01880 AUTOSAR microcontroller

RS\_BRF\_01888 AUTOSAR microcontroller

RS\_BRF\_01896 AUTOSAR microcontroller

RS\_BRF\_01904 AUTOSAR microcontroller

RS\_BRF\_01912 AUTOSAR microcontroller

RS\_BRF\_01920 AUTOSAR microcontroller

controllers

RS\_BRF\_01928 AUTOSAR microcontroller

RS\_BRF\_01936 AUTOSAR microcontroller

RS\_BRF\_02024 AUTOSAR shall provide

RS\_BRF\_02032 AUTOSAR security shall

manager

RS\_BRF\_02038 AUTOSAR shall support

use

access to SPI

controlled ports

abstraction shall provide mapping of I/O signals to

abstraction shall provide mapping of I/O signals to analog/digital converter ports

abstraction shall provide mapping of I/O signals to pulse-width modulation

abstraction shall provide mapping of I/O signals to an

abstraction shall provide mapping of I/O signals to input capture units

abstraction shall provide access to hardware timers

abstraction shall provide

abstraction shall provide access to communication bus

abstraction shall provide access to non-volatile memory hardware

abstraction shall provide access to MCU internal and external hardware watchdogs

mechanisms to protect the system from unauthorized

cryptographic primitives into the cryptographic service

Intrusion Detection System (IDS) security controls

allow integration of

output compare unit

15 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

SRS\_BSW\_00459, SRS\_BSW\_00460

SRS\_BSW\_00346, SRS\_BSW\_00353,

SRS\_BSW\_00337, SRS\_BSW\_00339, SRS\_BSW\_00369, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00417, SRS\_BSW\_00452, SRS\_BSW\_00458, SRS\_BSW\_00466, SRS\_BSW\_00469

SRS\_BSW\_00386, SRS\_BSW\_00452, SRS\_BSW\_00458, SRS\_BSW\_00466,

SRS\_BSW\_00339, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00417, SRS\_BSW\_00452, SRS\_BSW\_00458, SRS\_BSW\_00466, SRS\_BSW\_00469

SRS\_BSW\_00164

SRS\_BSW\_00328

SRS\_BSW\_00361

SRS\_BSW\_00470

SRS\_BSW\_00328

SRS\_BSW\_00168

SRS\_BSW\_00469

SRS\_BSW\_00396

SRS\_BSW\_00470

RS\_BRF\_02040 AUTOSAR BSW and RTE

RS\_BRF\_02056 AUTOSAR OS shall support timing protection

RS\_BRF\_02080 AUTOSAR libraries shall use C interfaces

RS\_BRF\_02072 AUTOSAR shall provide

RS\_BRF\_02096 AUTOSAR shall provide

RS\_BRF\_02112 AUTOSAR shall support

RS\_BRF\_02144 AUTOSAR diagnostic shall

RS\_BRF\_02168 AUTOSAR diagnostics shall provide a central

conditions

RS\_BRF\_02176 AUTOSAR error handling

behavior

RS\_BRF\_02184 AUTOSAR diagnostics shall

RS\_BRF\_02200 AUTOSAR diagnostic shall

fault conditions

calibration data

time hardware tests

RS\_BRF\_02224 AUTOSAR shall support run-

shall ensure data consistency

generic functionality which is in wide use in the automotive

checksum computation of cyclic redundancy check

floating point arithmetic functions as a library

provide standardized diagnostic services for

abnormal operative

classification and handling of

shall distinguish between defined abnormal operative conditions and unexpected exceptions from intended

provide central storage to document occurrences of

provide external access to internal configuration and

external testers

domain as libraries

sums as a library

16 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

<span id="page-16-0"></span>**5 General Requirements on Basic Software**

Body

 Powertrain Chassis

similar to the domains above)

Diesel engine ECU

domains listed above Infotainment control ECU

<span id="page-16-1"></span>**5.1 Functional Requirements**

ESP ECU

<span id="page-16-2"></span>**5.1.1 Configuration**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**configuration**

*Type:* Draft

optional.

are optional

⌈

⌋()

⌈

Sunroof and power window ECU

The requirements on Basic Software cover the following domains:

Safety (assumption: covered, because hardware and system infrastructure are

 BMW, DC and VW standard software packages ('Standard Core', 'Standard Software Platform', 'Standard Software Core') including ISO 17356-3 OS, communication modules, bootloader, basic diagnostic functions for the

**5.1.1.1 [SRS\_BSW\_00344] BSW Modules shall support link-time configuration**

*Description:* Link-time configuration phase shall be supported. Link-time parameters are

*Rationale:* Allow configurable functionality of modules that are deployed as object code.

Usually those modules are drivers.

*Dependencies:* [SRS\_BSW\_00342] Usage of source code and object code

**5.1.1.2 [SRS\_BSW\_00404] BSW Modules shall support post-build** 

The ECU application experience is taken from the following concrete applications:

17 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Rationale:* Change ECU configuration after ECU production without an update of the

*Description:* Post-build configuration phase shall be supported. Post-build parameters

whole application.

typedef struct ComM\_ConfigType\_Tag {

**5.1.1.3 [SRS\_BSW\_00405] BSW Modules shall support multiple configuration** 

*Description:* Modules of the AUTOSAR Basic Software shall be able to operate with more than one configuration set, selectable at start-up time.

typedef struct ComM\_ConfigType\_Tag ComM\_ConfigType; extern void ComM(ComM\_ConfigType \* ComMConfigPtr); (in

} ComM\_ConfigType; (in ComM.h)

as a forward declaration use:

*Dependencies:* [SRS\_BSW\_00342] Usage of source code and object code

*Rationale:* Application of the same software to different cars.

affected.

**support a tool based configuration**

configuration. *Rationale:* Integration into AUTOSAR methodology

*Dependencies:* [SRS\_BSW\_00342] Usage of source code and object code

**5.1.1.4 [SRS\_BSW\_00345] BSW Modules shall support pre-compile** 

*Rationale:* Static configuration is decoupled from implementation. Separation of

configuration dependent data at compile time furthermore enhances

flexibility, readability and reduces version management as no source code is

*Use Case:* type declaration of the Config Type

ComM.h)

*Supporting Material:* --

**sets**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**configuration**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋()

⌈

⌋()

⌈

*Description:*

*Use Case: Dependencies:*

⌋()

⌈

...

18 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Use Case:* The NVRAM manager can be automatically configured depending on the NV

**5.1.1.5 [SRS\_BSW\_00159] All modules of the AUTOSAR Basic Software shall** 

*Description:* All modules of the AUTOSAR Basic Software shall support a tool based

parameters and their corresponding attributes of the software components.

constraints to enable plausibility checks of configuration during ECU

Detect wrong or missing configurations as early as possible

**that is not required in the ECU shall be configurable at pre-compile-time**

ECU shall be configurable at pre-compile-time (on/off). *Rationale:* Optional functionalities of Basic SW components which are disabled by static

configuration shall not consume resources (RAM, ROM, runtime).

Implementation example: in C language, preprocessing directives can be

marked with high importance but not all are used in each ECU thus resource

2. The EEPROM write cycle reduction is a statically configurable optional

Ensure optimal resource consumption. There are many requirements

Checks can be made by a configuration tool or the preprocessor instead

**5.1.1.6 [SRS\_BSW\_00167] All AUTOSAR Basic Software Modules shall provide configuration rules and constraints to enable plausibility checks**

*Description:* All AUTOSAR Basic Software Modules shall provide configuration rules and

configuration time where possible.

**5.1.1.7 [SRS\_BSW\_00171] Optional functionality of a Basic-SW component** 

*Description:* Optional functionality of a Basic-SW component that is not required in the

*Use Case:* 1. The development error detection is a statically configurable optional function that can be enabled and disabled.

function that can be enabled and disabled.

during runtime.

*Dependencies:* [SRS\_BSW\_00334] Provision of XML file

Safety:

used.

overhead must be avoided.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Rationale:* Runtime efficiency:

⌋()

⌈

⌋()

⌈

⌋()

19 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

configuration demand of OEM or driver. These reconfiguration dependencies must be provided during ECU configuration time. This information must be used for cross checks and functional evaluation at ECU configuration time

- faults (CAN bus off, sensor defective, calibration data checksum error) - signal quality (lambda sensor not yet in operating temperature range)

separate c-files (effected parameters are those from link-time configuration

**5.1.1.8 [SRS\_BSW\_00170] The AUTOSAR SW Components shall provide** 

*Description:* AUTOSAR SW-Components may depend on the system fault state or

*Rationale:* Resolve the interdependencies between AUTOSAR SW-Components. *Use Case:* A fault of the steering angle sensor will lead to reduced function of the related AUTOSAR SW-Components.

**5.1.1.9 [SRS\_BSW\_00380] Configuration parameters being stored in memory** 

*Description:* Configuration parameters being stored in memory shall be placed into

as well as those from post-build time configuration).

**5.1.1.10 [SRS\_BSW\_00419] If a pre-compile time configuration parameter is implemented as "const" it should be placed into a separate c-file**

*Description:* If a pre-compile time configuration parameter is implemented as "const" it

Separation of configuration from implementation.

should be placed into a separate c-file.

*Supporting Material:* Layered Software Architecture ([\[DOC\\_LAYERED\\_ARCH\]](#page-81-5))

- driver demands (disable ESP)

Example:

- ...

**shall be placed into separate c-files**

*Rationale:* Enable the use of different object files.

*Rationale:* Enabling of object code integration.

*Dependencies:* [SRS\_BSW\_00346] Basic set of module files

*Supporting Material:* Layered Software Architecture ([\[DOC\\_LAYERED\\_ARCH\]](#page-81-5))

**demands**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01480)

⌈

⌈

⌋()

⌈

⌋()

**information about their dependency from faults, signal qualities, driver** 

and for correct shut down/activation behavior at runtime.

20 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**5.1.1.11 [SRS\_BSW\_00383] The Basic Software Module specifications** 

*Description:* The Basic Software Module specifications shall specify which other

**5.1.1.12 [SRS\_BSW\_00384] The Basic Software Module specifications shall specify at least in the description which other modules they require**

*Description:* The Basic Software Module specifications shall specify at least in the

**configuration parameters that are defined for the same object**

*Description:* Containers are used to group configuration parameters that are defined for

the same object. Containers are to be defined whenever

instantiated once for each memory block)

1. Several configuration parameters logically belong together.

3. Containers may contain parameters of different configuration classes. This will not map to the software implementation!

2. Configuration must be repeated with different parameter values for several entities of same type (e.g. the NVRAM manager has some parameters that are defined once for the whole module, which are collected in one container, and a set of parameters that are defined once per memory block, which are collected in another container. This second container is included in the first container and will be

*Dependencies:* [SRS\_BSW\_00383] List dependencies of configuration files

**5.1.1.13 [SRS\_BSW\_00388] Containers shall be used to group** 

description which other modules (in which versions) they require.

*Dependencies:* [SRS\_BSW\_00384] List dependencies to other modules

**use at least in the description**

*Rationale:* Resolve compatibility issues

*Rationale:* Resolve compatibility issues

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01064)

*Supporting Material:*

⌋()

⌈

⌋()

⌈

⌈

**shall specify which other configuration files from other modules they** 

configuration files from other modules they use at least in the description.

21 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Rationale:* Cluster the configuration parameters in order to ease the readability of code.

*Use Case:* Header configuration file with sections for each container

*Dependencies:* [SRS\_BSW\_00389] Containers shall have names

**5.1.1.14 [SRS\_BSW\_00389] Containers shall have names** 

parameters *Rationale:* Enable referencing to the .XML document.

*Supporting Material:* See Glossary ([\[GLOSSARY\]](#page-81-6))

*Description:* Containers shall have names – these names will map to section headers in

**5.1.1.15 [SRS\_BSW\_00390] Parameter content shall be unique within the** 

*Description:* The same intention, logical contents or semantic shall be placed in one

*Description:* Each Parameter shall have a type. Types shall be based on primitive or,

combined to structures, arrays etc.

intention, logical contents or semantic )

*Rationale:* Avoid multitude identical definitions. Ease the maintenance

**5.1.1.16 [SRS\_BSW\_00392] Parameters shall have a type** 

**5.1.1.17 [SRS\_BSW\_00393] Parameters shall have a range** 

the configuration header-files or configuration c-files containing the

parameter only (There must not be several parameters with the same

complex types defined within AUTOSAR specifications. I.e. they may be

Parameters based on a "define" are not required to have an explicit cast to their type, they shall have an appropriate C suffix ("U" if of unsigned integer type, "L" if of integer long type and "F" if of single precision floating type).

⌈

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**module** 

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* -- *Use Case:* -- *Dependencies:* --

*Type:* Valid

*Rationale:* --

⌋(RS\_BRF\_01024)

*Supporting Material:* MISRA-C Rule 7.2

⌋(RS\_BRF\_01024)

⌋(RS\_BRF\_01024)

22 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* Each parameter shall have a list of valid values or the minimum as well as

maximum values shall be specified.

*Use Case:* E.g. the range is used to enable the consistency check by a tool.

In this case, the parameter is marked as "local". Alternatively, the parameter

constraint items, all dependencies to this or other modules configuration parameters. A dependency is for example: the value of another parameter influences or invalidates the setting of this parameter. A dependency shall be documented only once, i.e. if a dependency between two Basic Software Modules exists, then the configuration constraint item shall be described only

in the Basic Software Module specification containing the influenced

only to parameters) and multiplicities (applicable both to parameters and containers). The Basic Software Module specifications shall specify the classes to be supported per parameter/container. The classes are:

"input clock frequency" which is defined in another module.

**5.1.1.18 [SRS\_BSW\_00394] The Basic Software Module specifications shall** 

may be shared with other modules (i.e. exported). *Rationale:* Increase the uniformity of the use of this attribute and let as single entity

(BSW UML model) be the source for import information.

*Description:* A parameter may only be applicable for the module it is defined in.

*Use Case:* Importing and exporting could be achieved in different ways: external reference, redefinition in the other module.

**5.1.1.19 [SRS\_BSW\_00395] The Basic Software Module specifications shall** 

*Description:* The Basic Software Module specifications must specify, via configuration

*Use Case:* Specified parameter "Bit timing register" requires other parameters e.g.,

**5.1.1.20 [SRS\_BSW\_00396] The Basic Software Module specifications shall** 

**specify the supported configuration classes for changing values and** 

**specify the scope of the configuration parameters**

**list all configuration parameter dependencies**

configuration parameter.

**multiplicities for each parameter/container**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01136)

*Supporting Material:*

⌋(RS\_BRF\_01384)

⌈

⌋()

⌈

⌈

23 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* There are three main configuration classes for changing values (applicable

- pre- compile time configuration

**values or multiplicity in different configuration sets**

**5.1.1.21 [SRS\_BSW\_00403] The Basic Software Module specifications shall specify for each parameter/container whether it supports different** 

*Description:* For each container, the module shall be able to specify whether the

*Rationale:* Enable to specify restrictions that are necessary to optimize the

**5.1.1.22 [SRS\_BSW\_00397] The configuration parameters in pre-compile** 

*Description:* The configuration parameters in pre-compile time are fixed before

**5.1.1.23 [SRS\_BSW\_00398] The link-time configuration is achieved on object code basis in the stage after compiling and before linking**

implementation.

**time are fixed before compilation starts**

code level. *Rationale:* Ease generation of efficient code.

*Supporting Material:* [SRS\_BSW\_00345] Pre-compile-time configuration

multiplicity may be different in different configuration sets. For each

the value may be different in different configuration sets.

parameter, the module shall be able to specify whether the multiplicity and/or

compilation starts. The configuration of the SW element is done at source

- link time configuration - post build time configuration *Rationale:* Enable optimizing towards different goals of configuration.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_02200)

⌈

⌋()

⌈

⌋()

⌈

24 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Supporting Material:* [SRS\_BSW\_00344] Reference to link-time configuration

*Description:* The link-time configuration is achieved on object code basis in the stage after compiling and before linking (locating). *Rationale:* Concept of configuration to support modules delivered as object code.

**5.1.1.24 [SRS\_BSW\_00399] Parameter-sets shall be located in a separate** 

*Description:* Parameter-sets are located in a separate segment and can be loaded after

**5.1.1.25 [SRS\_BSW\_00400] Parameter shall be selected from multiple sets** 

*Description:* Parameter will be selected from multiple sets of parameters after code has

contains the relevant parameter values.

**5.1.1.26 [SRS\_BSW\_00438] Configuration data shall be defined in a** 

**of parameters after code has been loaded and started**

the code. (see definition of post-build time configuration in the AUTOSAR glossary). This means as well the memory layout of ext. conf. parameters

This set of parameters may be optimized in a way (configuration is always located at the same address) that the pointer indirection is avoided.

been loaded and started. During module startup (initialization) one of several configurations is selected. This configuration is typically a data structure that

shall be selectable at initialization time, the configuration parameters of a BSW module shall be reachable from a single base structure. The pointer to

2. Allow moving of configuration in reprogrammable memory in case post-

this structure shall be passed to the Init function of the BSW module.

**segment and shall be loaded after the code**

must be known.

*Use Case:* Loadable CAN configuration or communication matrix.

⌋()

⌈

⌋()

⌈

⌋()

⌈

⌋()

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Dependencies:* -- *Supporting Material:* --

**structure**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Use Case:* Reuse of ECUs.

25 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* In case of post-build configuration, or when one of multiple configuration sets

*Rationale:* 1. Allow selection of one configuration set in case more than one set is

build configuration is applied.

available.

*Use Case:* Initialization concept for ComM or CanIf.

shall include: Vendor and module identification numbers, AUTOSAR release

configured) to the actual HW/SW environment it is used in. It thus contains version and manufacturer information to ease the integration of different

Within this notification the ECU State Manager shall store the passed wake-

evaluates the received key ID and decides to start-up and unlock or

SW module that doesn't change when the module is adapted (i.e.

**5.1.1.27 [SRS\_BSW\_00402] Each module shall provide version information**

*Description:* The provided informationshall be included in each module. This information

*Rationale:* The published information contains data defined by the implementer of the

version and software module version.

**5.1.2.1 [SRS\_BSW\_00375] Basic Software Modules shall report wake-up** 

up ID for later evaluation.

based on the wake-up reason.

the wake-up reason, the ECU

performs a full start-up

goto sleep again

*Description:* All Basic Software Modules that implement wake-up interrupts shall report the wake-up reason to the ECU State Manager.

*Rationale:* Allow ECU State Manager to decide which start-up sequence is chosen

*Use Case:* A body ECU can wake-up from 3 different wake-up sources. Depending on

blinks the door lock indication LEDs

BSW modules.

*Dependencies:* [SRS\_BSW\_00407], [SRS\_BSW\_00318]

⌈

⌈

⌈

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

**reasons**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.1.3 Initialization**

*Type:* Valid

<span id="page-25-1"></span>⌋(RS\_BRF\_01104,RS\_BRF\_01440)

<span id="page-25-0"></span>⌋(RS\_BRF\_01032)

**5.1.2 Wake-Up**

26 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* If a Basic Software Module needs to initialize variables and hardware

**5.1.3.1 [SRS\_BSW\_00101] The Basic Software Module shall be able to initialize** 

**variables and hardware in a separate initialization function**

resources, this should be done in a separate initialization function. This function shall be named <Module name>\_Init(). This function shall only

respect to environment, implementation and proprietary functionality the

If the Module is not initialized and Default Error Tracer (DeT) is enabled,

Module Initialization and initialization check shall not be performed for

ii) Version Check API, because it shall not need module initialization for

v) If Det not initialized before reporting functions, it shall return immediately

phase. Therefore DeT must be called and stop execution if an uninitialized

iv) BSW Main functions , Reason .- They return immediately without performing any functionality when the module is not initialized.

be called by the BswM or EcuM.

*Dependencies:* [SRS\_BSW\_00358] ,[SRS\_BSW\_00414] , [SRS\_BSW\_00406]

*Description:* The sequence of modules to be initialized shall be configurable.

error detection during development.

**5.1.3.2 [SRS\_BSW\_00416] The sequence of modules to be initialized shall be** 

*Rationale:* To enable the handling of dependencies of Basic SW-modules with the

start-up sequence needs to be adaptable.

*Use Case:* Start-up sequence is a proprietary functionality. DET dependency shall allow

**5.1.3.3 [SRS\_BSW\_00406] A static status variable denoting if a BSW module is** 

*Description:* If the Default Error Tracer (DeT) Error is enabled, module APIs shall check if

then the Module shall report respective error to DeT.

iii) Libraries, because they are generally stateless.

*Rationale:* Wrong control flows shall be detected (and happen only) during integration

*Use Case:* During optimization of init phase for fast startup, wrong init order has been

the module is initialized.

i) Init Functions itself

returning a hard coded value

without any other action.

configured and needs correction. *Dependencies:* [SRS\_BSW\_00407], [SRS\_BSW\_00369], [SRS\_BSW\_00450]

module is called.

**initialized shall be initialized with value 0 before any APIs of the BSW** 

*Rationale:* Interface to ECU state manager

*Use Case:* --

*Supporting Material:* --

**configurable**

*Type:* Valid

*Supporting Material:* --

⌋(RS\_BRF\_01208)

*Dependencies:* [SRS\_BSW\_00406]

**module is called**

*Type:* Valid

*Supporting Material:* --

⌋(RS\_BRF\_01136)

⌋(RS\_BRF\_01136)

⌈

⌈

27 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**5.1.3.4 [SRS\_BSW\_00467] The init / deinit services shall only be called by** 

*Description:* The init / deinit services shall only be called by BswM or EcuM *Rationale:* The module does not need to protect itself against untimely calls.

**5.1.3.5 [SRS\_BSW\_00437] Memory mapping shall provide the possibility to** 

**define RAM segments which are not to be initialized during startup**

*Description:* Memory mapping shall provide the possibility to define RAM segments which are not to be initialized during startup (NoInit-Area).

*Rationale:* There should be an area in the RAM, which will not be affected by a reset

*Use Case:* Reset information is stored in RAM and has to be evaluated after reset.

**5.1.4.1 [SRS\_BSW\_00168] SW components shall be tested by a function** 

*Description:* If a SW component above or below RTE has the requirement to be tested by

*Use Case:* Tester in the garage requires calibration of a certain SW-component e.g.

be ready for moving this SW-component. This interface can also be used by XCP.

This shall be achieved by using/modifying linker and C startup routines.

are needed during normal operation (and that will not be stored in

(clearing all memory). This area is used as storage for persistent data which

external devices e.g. in the garage, the required function shall be accessed via a common API from diagnostics services in Basic-SW (function, data

steering angle sensor monitoring in the ESP. The interface must remain to

**BswM or EcuM**

*Dependencies:* [SRS\_BSW\_00101]

EEPROM).

**defined in a common API in the Basis-SW**

interface).

*Rationale:* Ensure less difference in handling and kind of API

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.1.4 Normal Operation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02144)

<span id="page-27-0"></span>⌋(RS\_BRF\_00057)

⌈

⌋()

⌈

⌈

*Use Case:*

28 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**5.1.4.2 [SRS\_BSW\_00407] Each BSW module shall provide a function to read out the version information of a dedicated module implementation**

*Description:* Each BSW module shall provide a function to read out the version

*Rationale:* If problems are detected within an ECU during lifetime this enables the garage to check the version of the modules.

a software update might be sufficient, or not.

**5.1.4.3 [SRS\_BSW\_00423] BSW modules with AUTOSAR interfaces shall be** 

*Description:* BSW modules with AUTOSAR interfaces shall be describable with the

*Rationale:* AUTOSAR Services are located in the BSW, but have to interact with

*Use Case:* (1) SW-Cs use the service(s) related to the NvM\_Read C-API of the NvM

**5.1.4.4 [SRS\_BSW\_00424] BSW module main processing functions shall not** 

*Use Case:* With this API the garage can read out version information which is

*Dependencies:* [SRS\_BSW\_00318] ,[SRS\_BSW\_00374] ,[SRS\_BSW\_00411],

function is called).

[SRS\_BSW\_00406]

**describable with the means of the SW-C Template**

mode

**be allowed to enter a wait state** 

information of a dedicated module implementation.

This API shall be pre-compile time configurable (see SRS\_BSW\_00411).

The AUTOSAR specification version number is checked during compile time (see requirement SRS\_BSW\_00004) and therefore not required in this API.

implemented in a dedicated (erroneous) ECU to enable the decision whether

means of the SW-C Template. The BSW description template shall therefore

AUTOSAR SW-Cs (above the RTE) via ports. Therefore the RTE generator shall be able to read the input and shall be able to generate proper RTE.

(2) SW-Cs use services of the EcuM in order to request or release the run

inherit the concepts of the SW-C Template for those BSW modules.

It shall be possible to call this function at any time (e.g. before the init

⌈

⌈

⌋()

⌈

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01352)

29 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Rationale:* Typically, basic tasks are more efficient then extended tasks.

*Use Case:* Enabling schedule ability analysis of the ECU.

*Description:* BSW module main processing functions are not allowed to enter a wait state

Enables schedule ability analysis and predictability.

because the function must be able to be allocated to a basic task. (see extended and basic task according to AUTOSAR OS classification).

**5.1.4.5 [SRS\_BSW\_00425] The BSW module description template shall provide** 

*Description:* The BSW module description template shall provide means to model the following trigger conditions of schedulable objects:

*Rationale:* The model of the timing behavior of a BSW module can serve for the

**5.1.4.6 [SRS\_BSW\_00426] BSW Modules shall ensure data consistency of data** 

*Description:* BSW Modules shall ensure data consistency of data which is shared

There are two possible scenarios.

Sporadic events

purpose of (1) documentation

**which is shared between BSW modules**

functions.

consistency

resources.

**the BSW module description template**

between BSW modules.

**means to model the defined trigger conditions of schedulable objects**

Cyclic timings (fixed and selectable during runtime)

(2) integration supports the design of the schedule module.

Scenario 1: the data is defined and managed within one BSW Module. In this case, Exclusive Areas shall be defined and documented in the BSW module

implementation. The exclusive areas shall be defined with a name and the accessing main functions, API services, callback functions and ISR

Scenario 2: the data is not managed by a BSW Module. This is only possible

in case of special hardware resources like registers. In this case, the accessing modules need to disable and enable interrupts to ensure data

description template of the managing module and used in the

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01464)

⌋()

⌈

⌈

⌋()

⌈

30 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**5.1.4.7 [SRS\_BSW\_00427] ISR functions shall be defined and documented in** 

*Rationale:* To allow priority determination for preventing simultaneous access to shared

*Use Case:* Stop interrupt handler from corrupting a data buffer in COM due to simultaneous access via the RTE.

The ISR functions shall be defined with a name and the category according

executed in a specific order or sequence with respect to other BSW main

In case of the intention to support memory protection a BSW module

implementation shall at least support interrupt category 2.

*Description:* ISR functions shall be defined and documented in the BSW module

*Rationale:* Determination of locking scheme for a particular exclusive area. *Use Case:* Stop interrupt handler from corrupting a data buffer in COM due to simultaneous access via the RTE.

**5.1.4.8 [SRS\_BSW\_00428] A BSW module shall state if its main processing function(s) has to be executed in a specific order or sequence** 

*Description:* A BSW module shall state if its main processing function(s) has to be

*Use Case:* Improved efficiency in the COM stack by ensuring receive and transmit call

*Description:* BSW modules shall only be allowed to use certain OS services. The services

**processing functions for read/receive and write/transmit data path**

*Description:* Modules which propagate data up (read, receive) or down (write, transmit)

*Rationale:* Enables efficient scheduling of the main processing functions in a more

specific order to reduce execution time and latency.

through the different layers of the BSW should have separate main processing functions for the read/receive and write/transmit data path.

and their access shall be defined in SWS\_BSW\_General.

description template.

to the AUTOSAR OS.

processing function(s).

*Rationale:* Simplification of the OS integration of BSW modules. *Use Case:* Integration of different BSW modules in one ECU.

**5.1.4.10 [SRS\_BSW\_00432] Modules should have separate main** 

*Use Case:* TASK(BSW\_Scheduler\_Communications) {

...

*Rationale:* Improved integration of BSW modules.

sequence.

**5.1.4.9 [SRS\_BSW\_00429] Access to OS is restricted**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋()

⌈

⌋()

⌈

⌋()

⌈

31 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

CanIf\_MainFunction\_Receive();

 Com\_MainFunction\_Receive(); Com\_MainFunction\_Transmit(); CanIf\_MainFunction\_Transmit();

*Dependencies:* [SRS\_BSW\_00373] Main processing function naming convention

**5.1.4.11 [SRS\_BSW\_00433] Main processing functions are only allowed to be called from task bodies provided by the BSW Scheduler**

*Description:* Main processing functions are only allowed to be called from task bodies

*Rationale:* Indirect and in-transparent timing dependencies between BSW modules

**5.1.4.12 [SRS\_BSW\_00450] A Main function of a un-initialized module shall** 

*Description:* If a Main function of an un-initialized module is called, then it shall return

**5.1.4.13 [SRS\_BSW\_00461] Modules called by generic modules shall satisfy all interfaces requested by the generic module**

*Description:* If a generic module (e.g. PDU Router) requests an interface

the interface.

and non defined behaviour.

*Rationale:* Main Function processing of an un-initialized Module may result in undesired

immediately without performing any functionality and without raising any

from an surrounding module, the surrounding module shall offer the interface, unless a configuration parameter exists which suppresses calling

In case the respective module does not support the functionality of

the interface, the module shall supply an 'empty function'.

provided by the BSW Scheduler.

shall be prohibited.

errors.

...

}

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**return immediately**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01352)

⌈

⌋()

⌈

⌋()

⌈

32 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Rationale:* Keep generic modules independent of specification of surrounding

*Use Case:* Generic NM interface, COM Manager etc. need no adaptation to

**5.1.4.14 [SRS\_BSW\_00451] Hardware registers shall be protected if** 

*Description:* In all cases where concurrent access to hardware registers may occur, the

*Rationale:* The respective implementation restriction in the SWS General

caller has to protect manipulation of such registers by disabling interrupts and using read-modify-write functions, unless there is specific hardware

support (e.g. atomic instructions) which makes such precautions

guarantees system consistency with no influence on system functionality. It only applies to BSW modules with direct access to

Therefore the upper limit should be open (INF). Also the lower number should exclude 0, since this value does not make sense. An implementation may restrict the upper limit to a reasonable time, but the specifications should not be limited. The lower limit is typically given by the used

specific modules and CDDs

Modules.

**concurrent access to these registers occur** 

*Use Case:* CompletionOfCDD concept

unnecessary.

hardware registers

5.1.4.15 **[SRS\_BSW\_00478] Timing limits of main functions**

implementation and hardware.

limits.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01056)

⌋(RS\_BRF\_01016)

⌈

⌋()

⌈

33 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Use Case:* Avoid fragmentation of different main functions caused by different upper

*Description:* Basic Software Modules which require a periodic main function shall allow to configure the period time between ] 0 .. INF[ seconds. *Rationale:* It should be avoided to standardize different upper limits for main functions.

<span id="page-33-0"></span>**5.1.5 Shutdown Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

<span id="page-33-1"></span>⌋(RS\_BRF\_01096)

*Supporting Material:* ⌋(RS\_BRF\_02168)

*Type:* Valid

⌈

*Rationale:* Interface to ECU state manager

**5.1.6 Fault Operation and Error Detection**

⌈

⌈

**5.1.5.1 [SRS\_BSW\_00336] Basic SW module shall be able to shutdown**

*Description:* If a Basic SW module needs to shutdown functionality (e.g. release

**5.1.6.1 [SRS\_BSW\_00337] Classification of development errors**

*Description:* All AUTOSAR Basic Software Modules shall report development relevant errors if development error detection is enabled: Errors caused by software bugs

*Rationale:* Extended error detection for debugging and especially integration.

disabled afterwards ('deployment build').

**5.1.6.2 [SRS\_BSW\_00369] All AUTOSAR Basic Software Modules shall not** 

*Dependencies:* [SRS\_BSW\_00350] Development error detection keyword

**return specific development error codes via the API**

shall only be reported to the DET.

*Use Case:* The EEPROM driver provides internal checking of API parameters which is

Errors caused by invalid configuration

Errors caused by incorrect integration by the user

Development errors are handled like assertions: After calling the configured Det\_ReportError hooks, the normal control flow of execution shall not be

This can be done for example with an endless loop or a halt statement or by creating something like an exception stack trace. If there is only one hook function configured, this might also do the exception handling and stop

only activated for the first software integration test ('development build') and

error codes via the API. In case of a detected development error, the error

Errors caused by bugs in the integration tools

continued. DET shall stop execution of the entire process.

*Type:* **Changed (by the TF Production Errors)**

execution.

hardware resources), this shall be done in a separate API function.

34 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* All AUTOSAR Basic Software Modules shall not return specific development

*Rationale:* The production version of a module shall have a limited number of return

*Dependencies:* [SRS\_BSW\_00337] ,[SRS\_BSW\_00327] ,[SRS\_BSW\_00357]

**5.1.6.3 [SRS\_BSW\_00339] Reporting of production relevant error status**

*Description:* AUTOSAR Basic Software Modules shall report all production errors and

 Common reporting to the lamps Common reporting to the garage

*Use Case:* Error events like (e.g CANSM\_E\_BUS\_OFF) are reported to the DEM. *Dependencies:* [RS\_BSWMD\_00069] Configuration for production errors and extended

**5.1.6.4 [SRS\_BSW\_00422] Pre-de-bouncing of error status information is done** 

Dem\_SetEventStatus is done within the DEM.

*Rationale:* Central configuration and handling of error events instead of spreading the

*Use Case:* This is only one of several possible use cases (error detected and notified):

Error Event

handling all over the Basic Software.

**Dem Main Function**

P: DEM\_PASSED F: DEM\_FAILED

**Dem LibraryTimer .**

**Dem ReportError**

**BSW Module A**

0

AUTOSAR predefined generic signal de-bouncing libraries.

extensions for more complex pre-de-bouncing algorithms.

Pre-de-bouncing is handled inside the Diagnostic Event Manager using

defining the interface it is possible for the user to implement further

The Diagnostic Event Manager shall define the interface to the libraries. By

The timer function shall be provided (in this example) in the pre-de-bouncing

20 40 60 80 100

**Starts Timer**

P P F F F

Error Event treated as "Real" Error

t

*Description:* Pre-de-bouncing of error status information reported via

*Rationale:* Central configuration and handling of error events instead of

extended production errors to the Dem (Diagnostic Event Manager).

spreading the handling all over the Basic Software.

Centralized fail-safe reactions through FiM

[SRS\_Diag\_04063] Single Event ID for each monitoring path

values.

*Type:* **Changed (by the TF Production Errors)**

production errors

*Use Case:* --

*Supporting Material:* --

*Supporting Material:* --

⌋(RS\_BRF\_02184,RS\_BRF\_02168)

**within the DEM**

*Type:* Valid

⌋(RS\_BRF\_02168)

⌈

⌈

35 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

library of the Diagnostic Event Manager. *Dependencies:* [SRS\_BSW\_00339] Reporting of production relevant error status

**5.1.6.5 [SRS\_BSW\_00417] Software which is not part of the SW-C shall report** 

*Description:* Software which is not part of the SW-C shall report error events only after

operational. To simplify error handling within DEM (and to gain efficiency)

for validity. The (minimum) conditions if a parameter needs to be treated as invalid shall be described for each parameter (e.g. check of reserved

only activated for the first software integration test ('development build') and

The version numbers of all modules shall be listed in the Basic Software Description Template. During configuration a tool shall check whether the version numbers of all integrated modules belong to the same AUTOSAR

*Rationale:* It is only possible to store errors in error memory after the DEM is fully

**5.1.6.6 [SRS\_BSW\_00323] All AUTOSAR Basic Software Modules shall check** 

*Description:* All AUTOSAR Basic Software Modules shall check passed API parameters

module with one single preprocessor switch. *Rationale:* Ease of debugging for development, efficient code for deployment.

disabled afterwards ('deployment build').

*Use Case:* The EEPROM driver provides internal checking of API parameters which is

**5.1.6.7 [SRS\_BSW\_00004] All Basic SW Modules shall perform a pre-processor** 

*Description:* All Basic SW Modules shall perform a pre-processor check of the versions of all imported include files (Inter Module Checks).

**check of the versions of all imported include files**

*Rationale:* Compatibility enforcement, error avoidance, ease of integration *Use Case:* The integration of incompatible imported files shall be avoided.

This checking shall be statically configurable (ON/OFF) per

**error events only after the DEM is fully operational.**

the DEM is fully operational.

this requirement is needed.

*Use Case:* Reporting of non plausible sensor values.

**passed API parameters for validity**

values).

*Dependencies:* [SRS\_BSW\_00350],[SRS\_BSW\_00327]

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01384)

⌋( RS\_BRF\_02184,RS\_BRF\_02168)

⌋()

⌈

⌈

⌈

36 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

major and minor release (same baseline). If not an error shall be reported.

 For included files from other modules, the AUTOSAR- MAJOR and MINOR Release Version shall be verified. I.e. Can.c includes Dem.h: Only MAJOR and MINOR Release versions shall be verified.

For the update of Basic Software Modules, version conflicts shall be

detected. Example:

**Dem configuration**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_02184,RS\_BRF\_02168)

**detecting an error**

*Type:* Valid

*Rationale:* --

*Dependencies:*

⌋()

⌈

⌋()

⌈

⌈

*Dependencies:* [SRS\_BSW\_00003] ,[SRS\_BSW\_00318] ,[SRS\_BSW\_00402] *Supporting Material:* The term AUTOSAR baseline is defined in [\[ARReleaseManagement\]](#page-81-7).

**5.1.6.8 [SRS\_BSW\_00409] All production code error ID symbols are defined by** 

*Description:* All production code error ID symbols are defined by the Dem module and

*Description:* The BSW shall document all production errors, extended production errors,

**5.1.6.10 [SRS\_BSW\_00386] The BSW shall specify the configuration for** 

*Description:* The BSW shall specify the configuration for detecting an error. This

development errors.

*Rationale:* The error codes shall be defined in a central file, to simplify the include

structure of the DEM.

**5.1.6.9 [SRS\_BSW\_00385] List possible error notifications**

*Type:* **Changed (by the TF Production Errors)**

module. *Rationale:* Documentation, overview of errors

**the Dem module and shall be retrieved by the other BSW modules from** 

shall be retrieved by the other BSW modules from Dem configuration.

development errors and runtime errors which are supported by the BSW

configuration shall describe criteria and limits how the error is detected and possibly reset. This is applicable for production code errors as well as for

37 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Use Case:* a) configuration of debounce counters (counting up/down), configuration of

limits of these debounce counters etc.,

⌋( RS\_BRF\_02184,RS\_BRF\_02168,RS\_BRF\_02176)

**5.1.6.11 [SRS\_BSW\_00452] Classification of runtime errors**

(as DET will do).

*Description:* AUTOSAR Basic Software Modules may report runtime errors.

conditions reported to an error handler.

*Rationale:* Catch sporadic error events caused by seldom occurring systematic faults.

*Description:* All AUTOSAR Basic Software Modules shall report a production error if this

execute any reasonable action.

**5.1.6.12 [SRS\_BSW\_00458] Classification of production errors**

hardware)

Mode

⌋( RS\_BRF\_02184,RS\_BRF\_02168,RS\_BRF\_02176)

*Dependencies:* -- *Supporting Material:* --

*Type:* New

*Use Case:*

*Dependencies:* --

*Type:* New

*Supporting Material:*

⌈

⌈

so, specify how and when errors may be reset

b) specify the library function which is to be used to debounce.

c) specify whether the Diagnostic modules may request to delete errors. If

Runtime errors are systematic faults that do not necessarily affect the overall system behavior (e.g. wrong PDU-Ids, wrong post-build configurations). Runtime errors are not implementation errors; they will not cause assertions and therefore not cause the abortion of the 'normal' control flow of execution

Runtime errors shall only be reported as an event in case of the occurrence (have set conditions only). In contrast to production errors, there is no reset

An error handler of runtime errors is executed synchronously and may only store the corresponding events to a memory, may call DEM and may

CANNM\_E\_NET\_START\_IND: Reception of NM PDUs in Bus-Sleep

error is caused by any hardware problem, e.g., aging, deterioration, total

detected to fulfill applicable regulations.

Production errors shall be defined in a granularity of standardized

diagnostics trouble codes (e.g., SAE J2012), if possible.

 and the same root cause is not detected as a production error by any other BSW module (usually, but not necessarily closer to the

o The error leads to an increase of emissions and must be

o The error limits the capability of any other OBD relevant

o The error requires limp-home reactions, e.g. to prevent further damage to the hardware; or customer perceivable

o The garage shall be pointed to the failed component for

hardware failure, bad production quality, incorrect assembly, etc.

and if at least one of the following criteria is met:

diagnostic monitors.

38 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

repair actions.

properties.

Note: Production errors are regular operation of the software, but not of the system. It is not any kind of exception handling. Software bugs or software

beeing a production error or an extended production error may be selectable by configuration. Dependent of this classification the particular error may

by any hardware problem of the ECU itself, e.g., a memory

 by a misbehavior of the embedding environment, e.g., the loss of messages due to any problem of the communication channel

this error does not comply to any criteria of the production error

the error cause is already covered by any other production error

Note: Extended production errors are regular operation of the software, but not of the system. It is not any kind of exception handling. Software bugs or

Note: Extended production errors may not be entered in the primary event

to deduce 'real' production errors by tying several values influencing

to gain more detailed information of the real cause of a production

being a production error or an extended production error may be selectable by configuration. Dependent of this classification the particular error may

Extended production errors shall define set and reset conditions.

misbehavior are no production errors.

*Use Case:* Flash is no longer writable due to aging, emission relevant adaptation maps

*Dependencies:* If not specified by AUTOSAR, the real classification of a particular error

cause different reactions within the Dem.

**5.1.6.13 [SRS\_BSW\_00466] Classification of extended production errors**

*Description:* AUTOSAR Basic Software Modules may report extended production errors (to the module Dem) if this error is caused

transactions failed,

definition, notably

memory of the module Dem.

*Rationale:* Extended production errors may be used

⌋( RS\_BRF\_02184,RS\_BRF\_02168,RS\_BRF\_02176)

error

**5.1.6.14 [SRS\_BSW\_00488] Classification of security events**

o OBD relevance

the state of the ECU together

*Dependencies:* If not specified by AUTOSAR, the real classification of a particular error

cause different reactions within the Dem.

o direct limp-home reactions o direct repair actions in the garage

software misbehavior are no 'Extended production errors'.

can no longer be stored. The control unit must be replaced.

*Rationale:* Report errors that are useful in the field.

⌋( RS\_BRF\_02184,RS\_BRF\_02168,RS\_BRF\_02176)

AND

*Supporting Material:* --

*Type:* New

*Use Case:* --

*Supporting Material:* --

*Type:* Draft

⌈

⌈

39 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

the module IdsM. A security event is the identified occurrence of an onboard system, service or network state indicating a possible breach of information security policy or failure of controls, or a previously unknown situation that

Note: security events are not any kind of exception handling. Software bugs

*Description:* AUTOSAR Basic Software Modules and SWCs may report security events to

or software misbehavior are no security events. *Rationale:* Security events may be used to support off-board analysis of security incidents as part of an incident reponse process.

*Description:* AUTOSAR Basic Software Modules shall report the configured security

*Rationale:* Central configuration and handling of security events instead of spreading the handling all over the Basic Software. *Use Case:* Security events like the reception of unauthentic PDUs are reported to the

*Description:* The BSW shall document security events which are supported by the BSW

module in a section "Security events" in the chapter "Error classification". Each security event shall be documented by a "Security Event Short Name", e.g. "KEYM\_SEV\_INSTALL\_ROOT\_CERT \_FAILED", and a "Security Event Description", e.g. "Attempt to install or update a root certificate has failed".

event. The context data specifies which data is reported by the BSW module

events to the IdsM (Intrusion Detection System Manager).

can be security relevant.

**5.1.6.15 [SRS\_BSW\_00489] Reporting of security events**

**5.1.6.16 [SRS\_BSW\_00490] List possible security events**

*Rationale:* Documentation, overview of security events

IdsM.

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02038)

**data**

*Type:* Draft

⌋(RS\_BRF\_02038)

⌋(RS\_BRF\_02038)

⌈

⌈

⌈

40 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Rationale:* Trigger conditions specify which situations lead to the reporting of a security

*Description:* The BSW module shall specify the trigger conditions and context data for

each reported security event.

**5.1.6.17 [SRS\_BSW\_00491] Specification of trigger conditions and context** 

if the security event is triggered.

the IdsM is fully operational.

this requirement is needed.

*Use Case:* Reporting of security events during ECU startup

**5.1.6.18 [SRS\_BSW\_00492] Reporting of security events during startup**

*Rationale:* It is only possible to process security events after the IdsM is fully

**5.1.6.19 [SRS\_BSW\_00493] Definition of security event ID symbols**

include structure of the IdsM.

**errors and extended production errors**

reported.

*Description:* All security event ID symbols are defined by the IdsM module and shall be

*Rationale:* The security ID symbols shall be defined in a central file, to simplify the

**5.1.6.20 [SRS\_BSW\_00469] Fault detection and healing of production** 

*Description:* The detection of production errors and extended production errors shall

*Rationale:* Avoid incorrect healing in case a failure still persists: Do not heal the

garage tool to clear the error.

readiness information. *Use Case:* The driver re-connects a disconnected sensor, and the system is again

retrieved by the other BSW modules from IdsM configuration.

distinguish between fault detection, failure free detection, and undecided state. Only detected faults and explicitly failure free detected states shall be

OBD pending/confirmed state unless the vehicle is failure free. Allow the system to heal if the repair is executed without using a

 Heal only if the system is known to work, not in the absense of detected failures, i.e., ensure the correct computation of the OBD

*Description:* Software which is not part of a SW-C shall report security events only after

operational. To simplify error handling within IdsM (and to gain efficiency)

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* New

⌋(RS\_BRF\_02038)

⌋(RS\_BRF\_02038)

⌋(RS\_BRF\_02038)

⌈

⌈

⌈

41 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

working properly, and the production error is healed.

*Dependencies:* -- *Supporting Material:* --

**detection**

*Type:* New

*Dependencies:* --

*Supporting Material:* CCR1968-2

⌋(RS\_BRF\_02096,RS\_BRF\_02224)

**production errors**

*Type:* New

*Dependencies:* -- *Supporting Material:* --

*Type:* New

**the same root cause.**

⌈

⌈

⌋()

⌈

⌋( RS\_BRF\_02184,RS\_BRF\_02168,RS\_BRF\_02176)

*Rationale:* Timely detection of failures

**5.1.6.21 [SRS\_BSW\_00470] Execution frequency of production error** 

checked (event-based or cyclic).

Dem).

*Description:* State information are detected either by the change of the state or when

*Use Case:* If a monitor is required to be continuous according to the regulations

**5.1.6.22 [SRS\_BSW\_00471] Do not cause dead-locks on detection of** 

**production errors – the ability to heal from previously detected** 

*Description:* Production errors shall be able to heal, if a problem no longer persists. *Rationale:* Detected production errors may cause fail-safe / limp-home modes, usually

fail-safe / limp-home modes in the next operating cycle.

*Use Case:* A component is detected as faulty and the error is reported to the Dem. As a

and passes the tests, PASS is reported to the Dem.

Checks shall be executed as often as possible, at least once per related monitoring cycle (e.g. OBD driving cycle for emission relevant systems), or as often as required by applicable regulations, to the extend feasible.

(CCR1968-2) the execution cycle shall be at least 2 times per second.

through the FiM. During such operation, the detection algorithm may be disabled, preventing the error from healing. Therefore, care must be taken to avoid this situation or provide a means of healing, e.g., by starting without

consequence, the component is disabled and no further fault or fault free detection is possible. At the next operation cycle, the component is re-tested,

enableconditions are not fulfilled (if enable-conditions are handled in

 Readiness / self-healing in case failures are absent Ensure correct behavior of event handling during the

42 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* Some production errors detect the same root cause as failure. To avoid

**5.1.6.23 [SRS\_BSW\_00472] Avoid detection of two production errors with** 

duplicate error reports to the garage, detection of one error shall be disabled in case of the the other error, by a appropriate configuration of the FiM. Hence, the production error shall only be enabled when a permission is

causing unnecessary repair operations if there was only one root cause.

The garage reads out two production error trouble codes, one pointing to a disconnected wiring harness, and the other to a broken control unit. The control unit is detected as broken due to the disconnected wiring harness. The garage replaces both the control unit and the wiring harness, causing

Transient faults occur in the hardware due to particle passages or thermal noise for instance and may cause software issues. The handling of those transient faults may require use case dependent action that cannot be reasonably decided by the detecting BSW module (most probably drivers)

Transient faults are not implementation errors; they will not cause assertions and therefore even not necessarily cause the abortion of the 'normal' control flow of execution (as DET will do). They may heal in a sense that they disappear again or get masked or get corrected by software activity.

Monitors of transient errors (if any) shall stay in production code (deployment

Transient faults shall only be reported as an event in case of the occurrence (have set conditions only). In contrast to production errors, there is no reset

An error handler of transient faults handles the corresponding transient faults

• Peripheral action lasts accidentally longer than expected (and

*Rationale:* The garage will analyze all DTCs (resulting from production errors), possibly

granted.

unnecessary repair cost.

**5.1.6.24 [SRS\_BSW\_00473] Classification of transient faults**

themselves.

build).

specified)

*Description:* AUTOSAR Basic Software Modules may report transient faults.

conditions reported to an error handler.

*Rationale:* Catch sporadic error events caused by transient hardware faults. *Use Case:* • CAN controller goes offline due to bit-flip in its control register.

in a synchronous manner.

*Use Case:* This situation shall be avoided:

*Dependencies:* -- *Supporting Material:* --

*Type:* New

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_00129)

⌈

⌋()

43 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

<span id="page-43-0"></span>**5.2 Non-functional Requirements**

<span id="page-43-1"></span>**5.2.1 Software Architecture Requirements**

*Rationale:* Portability and reusability.

*Supporting Material:* [\[DOC\\_LAYERED\\_ARCH\]](#page-81-5)

**hardware abstraction layer**

*Supporting Material:* [\[DOC\\_LAYERED\\_ARCH\]](#page-81-5)

0,RS\_BRF\_01928,RS\_BRF\_01936)

possible.

⌋(RS\_BRF\_01008,RS\_BRF\_01016)

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌈

⌈

⌋(

**interface to higher software layers**

software layers.

**5.2.1.1 [SRS\_BSW\_00161] The AUTOSAR Basic Software shall provide a** 

**microcontroller abstraction layer which provides a standardized** 

*Description:* The AUTOSAR Basic Software shall provide a microcontroller abstraction

*Use Case:* Exchange microcontroller ST10 with STAR12 without affecting higher

**5.2.1.2 [SRS\_BSW\_00162] The AUTOSAR Basic Software shall provide a** 

*Description:* The AUTOSAR Basic Software shall provide a hardware abstraction layer

Flexibility for changes in the ECU hardware layout.

independent from the ECU hardware layout. *Rationale:* Keep the impact of changes in the ECU hardware layout as small as

*Use Case:* Change the hardware layout of the ECU (e.g. PortA.5 PortD.7)

abstraction layer.

external ADC ASIC.

layer which provides a standardized interface to higher software layers.

software layers interfacing with the microcontroller abstraction layer.

which provides a stable interface to higher software layers which is

without affecting software layers interfacing with the hardware

 Use the NVRAM manager with an internal and/or external EEPROM. Provide uniform access to analog signals using the on-chip ADC or an

Portability and reusability of modules of higher software layers.

Encapsulate implementation details of a specific microcontroller from higher

44 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

RS\_BRF\_01016,RS\_BRF\_01856,RS\_BRF\_01864,RS\_BRF\_01872,RS\_BRF\_01880 ,RS\_BRF\_01888,RS\_BRF\_01896,RS\_BRF\_01904,RS\_BRF\_01912,RS\_BRF\_0192

**5.2.1.3 [SRS\_BSW\_00005] Modules of the µC Abstraction Layer (MCAL) may** 

*Description:* Modules of the µC Abstraction Layer (MCAL) may not have hard coded

**5.2.1.4 [SRS\_BSW\_00415] Interfaces which are provided exclusively for one** 

*Description:* Interfaces and the corresponding types which are provided exclusively for

prevent the inclusion of the <ModuleName>.h file.

common header file (e.g. <Module Name>.h).

*Supporting Material:* < Module name > shall be derived from WP Architecture "List of Basic

**5.2.2.1 [SRS\_BSW\_00164] The Implementation of interrupt service routines** 

*Description:* Only the Operating System, complex drivers and modules of the

**shall be done by the Operating System, complex drivers or modules**

*Rationale:* Encapsulate an interface between modules in an include file

the user module from the same list.

The format of the file name shall be: <ModuleName>\_<User>.h

**module shall be separated into a dedicated header file**

Comment:

*Use Case:* Example: CanIf\_Pdur.h, CanIf\_NM.h

routines.

**5.2.2 Software Integration Requirements**

*Type:* Valid

*Dependencies:* [SRS\_BSW\_00346] Basic set of module files.

*Rationale:* Avoidance of strong coupling, ease of integration, better structure

Necessary interactions (e.g. GPT triggered ADC conversion) shall be implemented by using statically configurable notifications (callbacks).

one module should be separated into a dedicated header file. This should

Common definitions for different interfaces (e.g. types) shall be defined in a

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters). <User> shall be

microcontroller abstraction layer are allowed to implement interrupt service

If a transition from an interrupt service routine to an operating system task is needed, it shall take place at the lowest level possible of the Basic Software.

**not have hard coded horizontal interfaces**

horizontal interfaces.

⌈

⌋()

⌈

<span id="page-44-0"></span>⌋()

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

45 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

In the case of CAT2 ISRs this shall be at the latest in the RTE.

In the case of CAT1 ISRs this shall be at the latest in the Interface layer.

The implementation of interrupt service routines is highly microcontroller

Where an interrupt service routine is likely to take a long time, an operating

This means: no interrupts on application level.

*Use Case:* Exchange microcontroller ST10 with STAR12 without affecting higher

**5.2.2.2 [SRS\_BSW\_00325] The runtime of interrupt service routines and** 

interrupt context should be kept short.

system task should be used instead.

*Dependencies:* [SRS\_BSW\_00333] Documentation of callback function context

*Rationale:* Real time behavior, avoid blocking of the whole system. *Use Case:* An ISR calls a callback which is calling other callbacks.

**functions that are running in interrupt context shall be kept short**

*Description:* The runtime of interrupt service routines and functions that are running in

**5.2.2.3 [SRS\_BSW\_00342] It shall be possible to create an AUTOSAR ECU out** 

*Description:* It shall be possible to create an AUTOSAR ECU out of modules provided as

*Use Case:* Some simple drivers could be provided as object code. More complex and

integrator) : source code

source code and modules provided as object code, even mixed.

High efficiency and configurability at ECU configuration time (by

configurable modules could be provided as source code or even generated

IP protection and guaranteed test coverage : object code

**of modules provided as source code and modules provided as object** 

*Rationale:* Portability and reusability.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

**code, even mixed**

*Type:* Valid

*Supporting Material:* --

*Rationale:* Allow both:

code.

*Dependencies:* [SRS\_BSW\_00344] Configuration at Runtime

⌋(RS\_BRF\_02056)

⌈

⌋()

⌈

⌋()

⌈

dependent.

software layers.

46 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**5.2.2.4 [SRS\_BSW\_00343] The unit of time for specification and configuration of Basic SW modules shall be preferably in physical time unit**

*Description:* The unit of time for specification and configuration of Basic SW modules shall be preferably in physical time unit, not ticks.

**5.2.2.5 [SRS\_BSW\_00160] Configuration files of AUTOSAR Basic SW module** 

*Description:* Files holding configuration data for AUTOSAR Basic SW modules shall have

*Rationale:* Plausibility checking, comparison of different versions of configuration data.

*Description:* If an SWS of a BSW module is allowed to be linked to more than one

Can\_IdType can be uint16 or uint32 type.

*Rationale:* If the rule is not followed, systems with multiple implementations of one BSW

Module will mostly get an error at compile time or link time.

then it will lead to compilation / linking failure in the system. Hence it should be made sure that there are no ambiguities.

a format that is readable and understandable by human beings.

implementation of another BSW module into an AUTOSAR binary image, then all involved SWS's shall ensure that all externally visible C identifiers (i.e. types, variables, macros, functions, etc) are defined such that no conflicts can arise for surrounding BSW modules using these multiple implementations at compile time and that no ambiguity exists at link time.

If there are 2 CAN drivers implemented in one Autosar system by two different vendors and both implementations defines Can\_IdType differently,

OS Modules require time parameter values in ticks.

*Use Case:* The software specification defines the unit (e.g. µs, s) and software

*Rationale:* The duration of a "tick" varies from system to system.

**5.2.2.6 [SRS\_BSW\_00453] BSW Modules shall be harmonized**

*Use Case:* In CAN Driver there are 2 type definitions i) Can\_IdType ii) Can\_PduType

*Dependencies:* [SRS\_BSW\_00456]

*Supporting Material:* --

⌋(RS\_BRF\_01016)

which are used in CanIf.

**shall be readable for human beings**

configuration uses these units.

Nevertheless for some module "tick" parameters are accepted

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* XML is readable.

⌋()

⌈

⌋()

⌈

47 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**5.2.2.7 [SRS\_BSW\_00456] A Header file shall be defined in order to harmonize**

*Description:* If more than one implementation of a BSW Module is linked into an Autosar

*Rationale:* BSW systems with multiple implementations of one BSW Module will mostly

 The header file shall be named as <Module Abbreviation>\_GeneralTypes.h

**5.2.2.8 [SRS\_BSW\_00457] Callback functions of Application software** 

*Description:* An AUTOSAR Basic Software module shall only invoke the callback

CDDs are not affected by this requirement.

**5.2.2.9 [SRS\_BSW\_00479]** Interfaces for handling request from external devices

*Description:* Drivers for external devices shall use and offer the same interfaces as

*Rationale:* In general, the driver for external devices shall follow the same SWS

*Use Case:* System which uses an internal and an independent external HW Wdg

as the internal drivers.

module.

*Supporting Material:* [SRS\_BSW\_00005]

*Rationale:* RTE shall not be bypassed if AUTOSAR Basic Software Modules are calling

interfaces. This is to support memory partitioning.

**components shall be invoked by the Basis SW**

conflicting identifiers.

system which results in conflict of externally visible C Identifiers (i.e. types, variables, macros etc ), a common header file may define all the

to BSW Module which has more than one implementation.

get an error at compile time or link time, if they are not harmonized.

Module Abbreviation is defined in Basic Software Module List. It refers

functions of Application Software Components and/or Sensor/Actuator SW-

callbacks provided by Application SW-Cs and/or Sensor/Actuator SW-Cs, because only these components are restricted to having only AUTOSAR

internal drivers when calling or being called by the interface module.

specification. For external drivers, when calling Det, use the same module ID

Components through the Client Server communication of the RTE.

**BSW Modules**

*Type:* Draft

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01064)

⌋(RS\_BRF\_01016)

⌈

⌈

⌈

48 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

any additional requirements on the users. I.e. Buffers passed as arguments shall be treated as specified by their base types; alignment results from base

possible to allocate RAM buffers without the need to consider alignment

(imposing stricter alignments limits the value range for pointer parameters). Especially drivers shall hide HW/peripheral's alignment requirements from upper layers; they shall not map a HW's/peripheral's alignment requirements to data buffers, which would result in propagating them to upper layers.

5.2.2.10 **[SRS\_BSW\_00483]** BSW Modules shall handle buffer alignments

*Description:* BSW modules which require certain alignment of buffers shall not impose

*Rationale:* Avoid conflicting alignment requirements within software stack. It shall be

requirements throughout the software stack. *Use Case:* Interoperability of components; avoid "hidden" restrictions in API usage

type and platform specifics.

⌋(RS\_BRF\_01056)

⌈

internally

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01056)

49 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**[SRS\_BSW\_00007] All Basic SW Modules written in C language shall** 

Only in technically reasonable, exceptional cases MISRA violations are permissible. Such violations against MISRA rules shall be clearly identified and documented within comments in the C source code (including rationale

*Description:* MISRA C describes programming rules for the C programming language and a process to implement and follow these rules.

Examples of MISRA rules violations shall look like:

**[SRS\_BSW\_00300] All AUTOSAR Basic Software Modules shall be** 

unambiguous name. The module name is always part of related files.

- Spelling of module name: First letter of each word upper case,

- Module name: 2..8 letters, derived from WP Architecture SW Module

- Wildcard replacement according to module related file set (either

*Description:* All AUTOSAR Basic Software Modules shall be identified by an

Convention for module related files: - <Module name>\_\*.\*

/\* MR12 RULE XX VIOLATION: Reason \*/ /\* MR12 DIR XX VIOLATION: Reason \*/

<span id="page-49-0"></span>**5.2.3 Software Module Design Requirements**

**conform to the MISRA C 2012 Standard.**

why MISRA rule is violated).

*Rationale:* Portability, maintainability, error avoidance, safety

*Use Case:* Software for safety relevant systems

**identified by an unambiguous name**

List

**5.2.3.1 Software quality**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.2.3.2 Naming conventions**

*Type:* Draft

⌋(RS\_BRF\_01056)

⌈

⌈

50 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

basic and recommended) *Rationale:* The module name serves as an identifier and classification mechanism in

consecutive letters lower case

order to group module related files.

**[SRS\_BSW\_00413] An index-based accessing of the instances of BSW** 

**[SRS\_BSW\_00347] A Naming seperation of different instances of BSW** 

After that the vendor Id defined in the AUTOSAR vendor list has to be

At last a vendor specific name (the vendor API infix) follows

This naming extension applies to the following externally visible

For API names, <Vendor specific name> should be followed by "\_"

 For Published parameters and Memory allocation keyword names, <Vendor Specific name> shall have a trailing underscores.

For the creation of file names, no trailing underscore shall be

*Description:* Driver modules shall be named according to the following rules (only for implementation, not for the software specification):

First the module name has to be listed:

Only for API names, last name shall be

o Published parameters o Memory allocation keyword

All parts shall be separated by underscores "\_".

<Module Abbreviation>

<Vendor API infix>

elements of the module: o File names o API names

<API Service name>

added.

*Rationale:* Avoidance of name clashes

given <Vendor Id>

*Supporting Material:* WP Architecture SW Module List (Module Abbreviations)

*Description:* If instances of BSW modules are characterized by: - same vendor **and** - same functionality **and** - same hardware device

*Dependencies:* [SRS\_BSW\_00347] Naming separation of drivers

they shall be accessed index based.

*Use Case:* Example: Eep.c, Eep.h

**modules shall be done** 

**drivers shall be in place**

*Dependencies:* --

*Type:* Valid

*Rationale:* -- *Use Case:* --

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01024)

⌈

⌋()

⌈

51 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

and then <API Service Name>.

EEPROM (LD): Eep\_21\_LDExtEepDriver.c

**[SRS\_BSW\_00441] Naming convention for type, macro and function**

*Supporting Material:* [\[DOC\\_MOD\\_LIST\]](#page-81-8) List of Basic Software Modules (Module Abbreviations)

*Description:* All AUTOSAR Basic Software Modules shall label enumeration literals and #defines according to the following scheme:

separated by underscore

#define EEP\_PARAM\_CONFIG

EEP\_DRA\_CONFIG = 0,

} Eep\_NotificationType;

*Rationale:* Enhance readability and unique classification of enumeration literals and

API: Eep\_21\_LDExt\_Init()

underscore

#define EEP\_SIZE

Example enumeration literals: typedef enum

> EEP\_ARE = 1, EEP\_EV = 2

*Dependencies:* [SRS\_BSW\_00331] [SRS\_BSW\_00327] [SRS\_BSW\_00335]

**[SRS\_BSW\_00305] Data types naming convention**

the following scheme:

*Note:* 

#defines identifiers.

{

Published parameters: EEP\_21\_LDEXT\_SW\_MAJOR\_VERSION

 Composition: <Module Abbreviation>\_<Specific name> <Module Abbreviation> shall be written in UPPERCASE <Specific name> shall be written in UPPERCASE

If <Specific name> consists of several words, they shall be

The # defines E\_OK and E\_NOT\_OK are exceptions to this.

<Module Abbreviation> and <Specific name> shall be separated by

*Use Case:* Examples:

*Dependencies:* --

*Type:* Valid

*Use Case:* Example #define:

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01024)

⌈

⌋(RS\_BRF\_01024)

⌈

52 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* All AUTOSAR Basic Software Modules shall label data types according to

 Composition of type: <Module name>\_<Type name>Type Only one underscore between module name and type name

< Type name > shall be written in UpperCamelCase.

Basic AUTOSAR types ([SRS\_BSW\_00304]) need not support the scheme

defined here.

*Use Case:*

⌈

⌈

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01024)

⌋(RS\_BRF\_01024)

*Rationale:* Enhance readability and unique classification of data type identifiers.

**[SRS\_BSW\_00307] Global variables naming convention**

letters lower case *Rationale:* Enhance readability and unique classification of global variables.

**[SRS\_BSW\_00310] API naming convention**

following naming rules:

List

*Use Case:* Can\_TransmitFrame()

*Rationale:* Avoidance of name clashes, uniform AUTOSAR API;

 Adc\_Init() Eep\_Write() Nvm\_GetState()

*Supporting Material:* WP Architecture SW Module List (Module Abbreviations)

<Mip>\_<Sn>

API *Service name*

letters lower case

The API shows to which module it belongs

Nm\_RequestBusCommunication()

*Description:* All AUTOSAR Basic Software Modules shall label global variables according to the following scheme:

*Description:* All AUTOSAR Basic Software Modules shall implement an API based on the

- Composition of API: <Module name>\_ServiceName()

- Where *<Mip>* is the *Module implementation prefix* and <Sn> is the

- Module name: 2..8 letters, derived from WP Architecture SW Module

- Only one underscore between module name and service name - Spelling of API: First letter of each word upper case, consecutive

 Composition of name: <Module name>\_<Variable name> Only one underscore between module name and variable name Spelling of name: First letter of each word upper case, consecutive

53 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**[SRS\_BSW\_00494] ServiceInterface argument with a pointer datatype**

type shall use this postfix in its argument type or -name. The argument direction of a pointer datatype is always IN.

**[SRS\_BSW\_00373] The main processing function of each AUTOSAR** 

<Module name>\_MainFunction\_<module specific extension> ()

Module specific extension shall be used to distinguish between multiple main processing functions of one module (e.g. Cluster index, Rx /Tx …). If only one main processing function exists in one module no module specific

It is responsibility of the modules to either define one main processing function and handle all the processing internally or define multiple main processing functions with appropriate module specific extensions.

Main processing functions shall have no parameters and no return value.

(e.g. within an OS Task) and that do the main work of the module. These

**Basic Software Module shall be named according the defined** 

*Description:* The main processing function of each AUTOSAR Basic Software Module shall be named according to the following rule:

This depends on Module requirements.

void Eep\_MainFunction(void)

extension is required.

shall have unique names. *Use Case:* Possible main processing function of EEPROM driver:

shall have a Ptr postfix in its argument type and -name. No other argument

The argument direction IN is because the RTE just transfers the pointer and not the content behind the pointer. An argument direction other than IN would theoretically allocate a buffer for this pointer in the RTE, wherefore the

RTE is rejecting such configurations (according to SWS\_Rte\_07662).

*Description:* A ServiceInterface argument with a pointer datatype (DATA\_REFERENCE)

*Rationale:* A pointer datatype in ServiceInterface has limitations in use, so it should be

easily identifiable.

⌋(RS\_BRF\_01024)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**convention**

*Type:* Valid

⌈

⌋()

⌈

54 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

Main processing functions shall not be re-entrant. *Rationale:* Many modules have one or more functions that have to be called cyclically

> Possible main processing functions of FlexRay driver: void Fr\_MainFunction\_TxClst1(void) void Fr\_MainFunction\_TxClst2(void) void Fr\_MainFunction\_RxClst1(void)

Please Note: The Use case is not recommendation for the particular Module,

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 charactersWP Architecture SW

void Fr\_MainFunction\_RxClst2(void)

*Supporting Material:* <Module name> shall be derived from WP Architecture "List of Basic

**[SRS\_BSW\_00327] Error values naming convention**

*Description:* All AUTOSAR Basic Software Modules shall apply the following naming

separated by underscores

The error shows to which module it belongs.

*Supporting Material:* < MODULENAME > shall be derived from WP Architecture "List of Basic

**[SRS\_BSW\_00335] Status values naming convention**

*Description:* All AUTOSAR Basic Software Modules shall apply the following naming

separated by underscores

The status value shows to which module it belongs.

*Rationale:* Avoidance of name clashes, uniform AUTOSAR status values;

*Use Case:* The Eeprom driver has the following status values: EEP\_UNINIT EEP\_IDLE EEP\_BUSY *Dependencies:* [SRS\_BSW\_00331] Separation of error and status values

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

rules for status values that are visible outside of the module: - Status values shall have only CAPITAL LETTERS

- If <STATUSNAME> consists of several words, they shall be

*Rationale:* Avoidance of name clashes, uniform AUTOSAR error values;

 EEP\_E\_PARAM\_ADDRESS EEP\_E\_PARAM\_LENGTH EEP\_E\_WRITE\_FAILED

- Error values shall have only CAPITAL LETTERS

- Naming convention: <MODULENAME>\_E\_<ERRORNAME> - If <ERRORNAME> consists of several words, they shall be

rules for all error values:

*Use Case:* The EEPROM driver has the following error values: EEP\_E\_BUSY

*Dependencies:* [SRS\_BSW\_00331] [SRS\_BSW\_00369]

Module List (Module Abbreviations))

*Dependencies:*

⌈

⌈

⌋(RS\_BRF\_01024)

⌋(RS\_BRF\_01024)

⌋(RS\_BRF\_01024)

*Type:* Valid

*Type:* Valid

it just illustrates Main processing function possibilities.

55 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Supporting Material:* < MODULENAME > shall be derived from WP Architecture "List of Basic

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

**[SRS\_BSW\_00350] All AUTOSAR Basic Software Modules shall** 

detection and reporting of development errors. It shall be configurable and the default value of the configuration shall be that those error type is

#define EEP\_DEV\_ERROR\_DETECT STD\_ON /\* detection module

- Naming convention: <Module Abbreviation><ParameterName>

< ParameterName > may consist of several words which may or may not be

The configuration parameter name can either be in UpperCamelCase or

< Module Abbreviation > is the prefix derived from AUTOSAR\_WP

**allow the enabling/disabling of detection and reporting of** 

*Description:* All AUTOSAR Basic Software Modules shall allow the enabling/disabling of

*Rationale:* Provide module wide debug instrumentation facilities. Each defined keyword

#if ( EEP\_DEV\_ERROR\_DETECT == STD\_ON )

.. development errors to be detected

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

**[SRS\_BSW\_00408] All AUTOSAR Basic Software Modules configuration parameters shall be named according to a specific** 

*Description:* All AUTOSAR Basic Software Modules configuration parameters shall be named according to the following naming rules:

Architecture\_BasicSoftwareModules.xls.

*Rationale:* Avoidance of name clashes, uniform AUTOSAR configuration naming.

PDUR\_E\_INIT\_FAILED

separated by underscore.

Uppercase

*Use Case:* Example: CanIfTxConfirmation

#endif /\* EEP\_DEV\_ERROR\_DETECT \*/

*Supporting Material:* < MODULENAME > shall be derived from WP Architecture "List of Basic

has to be properly documented.

**development errors.**

disabled.

In Eep.h:

…

…

*Dependencies:* [SRS\_BSW\_00337],

**naming rule**

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01028)

⌈

..

..

wide enabled \*/

In source Eep.c: #include "Eep.h"

*Type:* Draft

*Use Case:* Example:

⌈

56 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Supporting Material:* < Module Abbreviation > shall be derived from WP1.1.2 "List of Basic

⌋(RS\_BRF\_01028)

*Type:* Valid

*Use Case:* Example:

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

*Use Case:* Example:

⌋(RS\_BRF\_01028)

*Type:* Valid

⌋(RS\_BRF\_01616,RS\_BRF\_01024)

⌈

⌈

⌈

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

**[SRS\_BSW\_00410] Compiler switches shall have defined values** 

In general the symbols which switch functionality on or off are defined in

*Description:* Compiler switches shall be compared with defined values. Simple checks if a compiler switch is defined shall not be used.

#if ( EEP\_DEV\_ERROR\_DETECT == STD\_ON )

**[SRS\_BSW\_00411] All AUTOSAR Basic Software Modules shall apply a naming rule for enabling/disabling the existence of the API**

> for enabling/disabling the existence of the API. It shall be configurable and the default value of the configuration shall be that this API is not available.

#define EEP\_VERSION\_INFO\_API STD\_ON /\*API enabled \*/

memory class. These memory classes will then be mapped to the actually

*Description:* All AUTOSAR Basic Software Modules shall apply the following naming rule

*Supporting Material:* < MODULENAME > shall be derived from WP Architecture "List of Basic

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

**[SRS\_BSW\_00463] Naming convention of callout prototypes**

*Rationale:* Enable/Disable the reading out of version information

In Eep.h:

…

*Dependencies:* [SRS\_BSW\_00407]

*Rationale:* C-Language allows asking for defined symbols. This shall be avoided.

#ifdef EEP\_DEV\_ERROR\_DETECT

Std\_Types.h

Do :

Don't:

..

..

57 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

implemented memory classes at integration time.

*Description:* Each callout function shall be mapped to its own memory section and

MSN: Module Short Name as officially defined in AUTOSAR (see

CBN: Call Back Name, which shall have the same spelling of the

Cbn: Callback name using the conventional Camel Case notation for

Callback name including module reference but using only capital letters.

developer. The integrator needs the freedom to map callouts independently

name to derive the name of the memory section and the name of the

FUNC(void, COM\_SOMECALLOUT\_CODE) Com\_SomeCallout(void);

#define COM\_START\_SEC\_COM\_SOMECALLOUT\_CODE

#define COM\_STOP\_SEC\_COM\_SOMECALLOUT\_CODE

**[SRS\_BSW\_00464] File names shall be considered case sensitive** 

same letters but with different cases. Allowing such variability in the

different cases, the compile and link process shall have unpredictable results depending on the file system on which they are executed, leading eventually

The following naming convention shall be used:

#define MSN\_START\_SEC\_CBN\_CODE

#define MSN\_STOP\_SEC\_CBN\_CODE

*Rationale:* The memory segment used for a callout is not known to the module

*Use Case:* In order to ensure uniqueness, it is recommended to use the function´s

FUNC(void, MSN\_CBN\_CODE) MSN\_Cbn (void);

--- Function prototype definition: ---

--- Start section definition: ---

--- Stop section definition: ---

Where:

API names.

memory class.

For example:

*Supporting Material:* "List of Basic Software Modules", UID [150]

*Dependencies:* --

*Type:* Draft

⌋(RS\_BRF\_01024)

⌈

supporting material).

from the module's design.

#include "Com\_MemMap.h"

#include "Com\_MemMap.h"

**regardless of the filesystem in which they are used**

definitions can cause ambiguities.

which they are used.

58 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* File names shall be considered case sensitive regardless of the filesystem in

*Rationale:* Some file systems do not distinguish between file names spelled with the

*Use Case:* If different implementers implement modules using same names with

to errors (source or object file not found).

the file name "ModuleAbc.h" is defined in a SWS;

on a case sensitive file system, the file won´t be found.

*Description:* It shall not be allowed to name any two files so that they only differ by the

*Rationale:* Problems deriving potentially ambiguous name definitons must be avoided

**[SRS\_BSW\_00465] It shall not be allowed to name any two files so** 

are defined and they are specified to contain different information. At compile time a compiler running in a file system which does not

**[SRS\_BSW\_00480] NullPointer Errors shall follow a naming rule**

for NULL pointer violations is <MIP>\_E\_PARAM\_POINTER.

*Description:* NULL pointer error naming convention. The name for the development errors

distinguish between cases shall include one or the other in a non predictable

"moduleabc.h" and "ModuleAbc.h" are implemented by two different implementers and then included in modules developed by different

If the file "moduleabc" is included with the directive #include <ModuleAbc.h"

Example of wrong implementation:

**that they only differ by the cases of their letters**

already in the specification phase

cases of their letters.

*Use Case:* In a SWS the include files:

RTE.h rte.h

order.

*Dependencies:* SRS\_BSW\_00464

*Rationale:* Harmonization of standard

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01024)

⌋(RS\_BRF\_01024)

implementers.

*Dependencies:* -- *Supporting Material:* --

*Type:* Draft

⌋(RS\_BRF\_01024)

⌈

⌈

59 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**[SRS\_BSW\_00487] Errors for module initialization shall follow a** 

**[SRS\_BSW\_00481] Invalid configuration set selection errors shall** 

The name for the Invalid configuration set selection errors

**[SRS\_BSW\_00482] Get Version Informationfunction shall follow a** 

*Description:* The name for the development errors for uninitialized modules is

*Description:* Invalid configuration set selection error naming convention

<MIP>\_E\_INIT\_FAILED.

<MIP>\_E\_UNINIT.

*Rationale:* Harmonization of standard

**follow a naming rule**

*Rationale:* Harmonization of standard

*Rationale:* Harmonization of standard

**naming rule**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**naming rule**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01024)

⌋(RS\_BRF\_01024)

⌋ ( RS\_BRF\_01024)

⌈

⌈

⌈

*Use Case:*

60 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* The Get Version Information API name follows SRS\_BSW\_00310 and has

Example: void Eep\_21\_LDExt\_GetVersionInfo ( Std\_VersionInfoType \*versioninfo

GetVersionInfo as Service name.

unique header files which separates source code from configuration. The exact structure shall be defined in SWS\_BSW\_General including the naming

configurations will not imply a change of the original source code. Other BSW Modules which need to access configuration data can do this without

**[SRS\_BSW\_00346] All AUTOSAR Basic Software Modules shall** 

*Description:* All AUTOSAR Basic Software Modules shall provide a standardized set of

*Use Case:* Separate post built configuration data from precompile configuration data, source code from configuration data in general etc..

*Supporting Material:* < Module name > shall be derived from WP Architecture "List of Basic

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

**[SRS\_BSW\_00314] All internal driver modules shall separate the** 

*Description:* All internal driver modules shall separate the interrupt frame definition from

implemented directly without changing the driver code.

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

<Module name>\_Irq.c: implementation of interrupt frame

<Module name>.c: implementation of service routine called from

The service routine can be called directly during module test without the

include its Application Types Header file in the Module Header File. II. Data Types used in Standard Interface and Standard AUTOSAR

the service routine in the following way:

*Rationale:* Flexibility using different compilers and/or different OS integrations *Use Case:* The interrupt could be realized as ISR frame of the operating system or

*Supporting Material:* < Module name > shall be derived from WP Architecture "List of Basic

convention using the module name. *Rationale:* Source code and configuration are strictly separated. User defined

*Dependencies:* [SRS\_BSW\_00345], [SRS\_BSW\_00347], [SRS\_BSW\_00314],

**interrupt frame definition from the service routine** 

interrupt frame

need of causing an interrupt.

**Modules Implementing Autosar Service**

need for source code change.

[SRS\_BSW\_00419]

**provide at least a basic set of module files**

**5.2.3.3 Module file structure**

*Type:* Valid

⌋(RS\_BRF\_02080,RS\_BRF\_01024)

*Type:* Valid

*Dependencies:* --

*Type:* Draft

⌋(RS\_BRF\_01144)

⌈

⌈

⌈

61 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* I. A Basic Software Module implementing an Autosar Service shall

**[SRS\_BSW\_00447] Standardizing Include file structure of BSW** 

Interface shall only be defined in RTE Types Header file only. III. A Basic Software Module implementing an Autosar Service shall include Rte\_<ModuleShortName>.h as AUTOSAR Service Application Header File, providing the interface for interaction with

IV. A Basic Software Module implementing an Autosar Service shall include its AUTOSAR Service Application Header File in module files, which are using RTE interfaces. The Application Header file shall not be included in module files, which are in included directly or

be defined in RTE Types header files. This will avoid double and inconsistent definition of data types in both BSW and Software Component. This will also

avoid type casts if SW-Cs are communicating with Autosar Services.

All BSW Services which are called by Application SW-C and share data

Asynchronous NvRAM Block request result returned by the operation

the RTE.

RequestResultPtr); is same.

Rte\_"Service"\_Type.h

Rte\_"Swc"\_Type.h

types. E.g.

*Use Case:*

⌋()

⌈

*Dependencies:* --

**5.2.3.4 Standard header files**

*Type:* Draft

indirectly by other modules.

Data Type NvM\_RequestResultType used in BSW C-API

operation GetErrorStatus (OUT NvM\_RequestResultType

Rte\_Type.h shall be included in BSW module header file via

Rte\_Type.h shall be included in SW-C module header file via

The proper types shall be generated in Rte\_Type.h.

*Rationale:* Standardizing Include Header file structure will allow common data types to

GetErrorStatus and API service NvM\_GetErrorStatus.

related information in Chapter "RTE Modules" of RTE\_SWS

**[SRS\_BSW\_00348] All AUTOSAR standard types and constants shall** 

Standard type header file naming convention: Std\_Types.h

 include the Platform specific type header (Platform\_Types.h) include the compiler specific language extension header

define values for STD\_ON, STD\_OFF,STD\_HIGH, STD\_LOW,

*Supporting Material:* Please see the Figure "Relationships between RTE Header Files" and

**be placed and organized in a standard type header file**

in a standard type header file.

(Compiler.h)

This standard type header file shall

"NvM\_GetErrorStatus" and in the AUTOSAR Interface "NvMService"

62 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

define the type Std\_ReturnType

define values for E\_OK and E\_NOT\_OK

*Description:* All AUTOSAR standard types and constants shall be placed and organized

Because E\_OK is already defined within ISO 17356-3, E\_OK has to be

/\* for ISO 17356-3 compliance this typedef has been

STD\_ACTIVE, STD\_IDLE *Rationale:* Provide uniform framework wide access to standard types to be used by all

*Use Case:* Each module that uses AUTOSAR integer data types and/or the standard return type shall include the file Std\_Types.h.

typedef unsigned char StatusType;

*Description:* All integer type definitions of target and compiler specific scope shall be placed and organized in a single type header.

*Rationale:* Separate compiler and µC-specific integer types from standard types. *Use Case:* Changing the microcontroller and/or compiler shall only affect a limited

**[SRS\_BSW\_00353] All integer type definitions of target and compiler specific scope shall be placed and organized in a single type header**

Name of platform types header file: Platform\_Types.h

**[SRS\_BSW\_00361] All mappings of not standardized keywords of compiler specific scope shall be placed and organized in a compiler** 

*Description:* All mappings of not standardized keywords of compiler specific scope shall

*Rationale:* Provision of a compiler specific header containing proprietary pre-processor

*Use Case:* Different compilers can require extended keywords to be placed in different

be placed and organized in a compiler specific type and keyword header.

directives as well as wrapper macros for all specialized language extensions.

It is not possible to accommodate the different implementations with inline macros, so a function-like macro style is adopted instead. This macro wraps the return type of the function and therefore permits additions to made, such

Name of compiler specific type/keyword header file: Compiler.h

modules.

*Dependencies:* [SRS\_BSW\_00357], [SRS\_BSW\_00353]

added \*/

#endif

⌋(RS\_BRF\_01024)

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_02080)

⌈

⌈

#define E\_OK 0

number of files.

*Dependencies:* [SRS\_BSW\_00308], [SRS\_BSW\_00348]

**specific type and keyword header**

places

*Supporting Material:* Important note for implementation of this header file:

checked for being already defined:

#ifndef STATUSTYPEDEFINED #define STATUSTYPEDEFINED

63 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

as \_\_far\_\_, either before or after the return type.

**[SRS\_BSW\_00301] All AUTOSAR Basic Software Modules shall only** 

information (i.e. header files) that is required to fulfill the modules functional

information in their correspondent header-files explicitly needed by other

someone has included the processor register file in another header file used

the module 3 of them have been updated, 1 has been forgotten BUG.

*Description:* All AUTOSAR Basic Software Modules shall only import the necessary

*Rationale:* Promote defensive module layout. Modules shall not import functionality that

**[SRS\_BSW\_00302] All AUTOSAR Basic Software Modules shall only** 

*Dependencies:* [SRS\_BSW\_00306], [SRS\_BSW\_00348]

**import the necessary information**

requirements.

could be misused. Shorten compile times.

**export information needed by other modules**

by the NVRAM manager.

modules.

business'.

**the duplication of code**

*Rationale:* Avoid bugs during maintenance

*Description:* All AUTOSAR Basic Software Modules shall export only that kind of

*Use Case:* The NVRAM Manager shall not know all processor registers because

*Rationale:* Prevent other modules accessing functionality and data that is 'none of their

**[SRS\_BSW\_00328] All AUTOSAR Basic Software Modules shall avoid** 

*Supporting Material:* --

**5.2.3.5 Module Design**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_02024)

⌋(RS\_BRF\_02080)

⌈

⌋()

⌈

⌈

64 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* All AUTOSAR Basic Software Modules should avoid the duplication of code.

*Use Case:* A module contains 4 code segments which are equal. During maintenance of

ensure reentrancy if code is exposed to preemptive or parallel environments.

For multi-core systems, reentrancy shall be ensured for unrestricted concurrent execution of that service on several cores (concurrency safety).

and maintainability. As a drawback, shared code shall be implemented reentrant if it is used in preemptive environments or on multiple partitions in parallel. Please note that an implementation that is reentrant on single core

called from several task contexts simultaneously without conflict. Use the

for all processor platforms without any changes. Any necessary processor or compiler specific instructions (e.g. memory locators, pragmas, use of atomic bit manipulations etc.) have to be exported to macros and include files.

systems might not be concurrency safe when used in a Multi-Core

- Guard static and/or global variables using blocking mechanisms

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**dependent.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* --

⌋(RS\_BRF\_01000)

⌈

⌋()

⌈

⌈

⌋(RS\_BRF\_02072,RS\_BRF\_02112,RS\_BRF\_02032)

environment.

**[SRS\_BSW\_00312] Shared code shall be reentrant** 

*Description:* All AUTOSAR Basic Software Modules implementing shared code shall

*Rationale:* Shared code eases functional composition, reusability, code size reduction

*Use Case:* A subroutine or function is reentrant if a single copy of the routine can be

- Avoid use of static and/or global variables

**[SRS\_BSW\_00006] The source code of software modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler** 

*Description:* Those software modules have to be developed once and shall be compilable

following reentrancy techniques:

- Use dynamic stack variables

*Rationale:* Minimize number of variants and development effort

*Use Case:* NVRAM Manager, Network Management, …

65 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**[SRS\_BSW\_00439] Enable BSW modules to handle interrupts**

*Description:* Autosar shall allow BSW modules to define and handle Interrupts.

In the case where the MCAL BSW module is delivered as object code, the interrupt handler could be written as a pair of small stubs (a cat1 stub and a cat2 stub) that are delivered as source, compiled as necessary, and simply call

*Use Case:* In the case where the entire driver is delivered as source this isn't a problem.

**[SRS\_BSW\_00448] Module SWS shall not contain requirements from** 

• If a requirement is missing, then raise an Rfc, possibly resulting in

• For this validrequirement give reference of the document where original

In this case there shall be a validCAN requirement in SRS which refers to

*Description:* It shall not be allowed for a module SWS to add requirements from Other

*Rationale:* Increase consistency between SWS documents, ease change management

the particular requirement in MCU Driver SRS

**[SRS\_BSW\_00449] BSW Service APIs used by Autosar Application** 

Refer to the Port Interface Section of the respective module, to

Call, any other return type or void shall cause incompatibility between the

*Description:* Every BSW Service API called by application software via RTE shall return a

confirm if the APIs are accessed by the RTE. *Rationale:* RTE call of BSW service always expect a return value of Std\_ReturnType *Use Case:* RTE always expects return type of Std\_ReturnType for the BSW Service API

a valid requirement within the module.

*Use Case:* CAN Driver SWS using requirements from MCU Driver SRS.

the main handler.

Modules

requirement resides.

of documents.

**Software shall return a Std\_ReturnType**

RTE and BSW.

Std\_ReturnType, return value.

*Dependencies:* -- *Supporting Material:* --

**Other Modules**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋()

⌈

⌋()

⌈

⌋()

66 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**[SRS\_BSW\_00357] For success/failure of an API call a standard return** 

If different success states can occur and they are of interest for the caller

return values: E\_OK (0), CAN\_BUSY (1), E\_OK is taken from Std\_Types.h,

Note: no strong type checking possible because return type is uint8 and

Note: strong type checking possible because only the values of the

enumeration may be assigned to variables of type Can\_ReturnType. E\_OK

*Description:* For success/failure of an API call, a return type is defined in Std\_Types.h which indicates the success or failure of the call. *Rationale:* Enforces usage of already defined types instead of attempting to override

then different return values need to be defined.

**[SRS\_BSW\_00377] A Basic Software Module can return a module** 

*Dependencies:* [SRS\_BSW\_00348], [SRS\_BSW\_00377],[ SRS\_BSW\_00359]

*Description:* A Basic Software Module can return a module specifictypes.

CAN\_BUSY is #defines in can.h.

Can\_ReturnType Can\_Write(…) Return values: CAN\_OK, CAN\_BUSY,

values are only #defines. E\_OK can be used.

Can\_ReturnType is an enumeration type in can.h:

uint8 Can\_Write(…)

Example for possibility 2:

typedef enum

 CAN\_OK = 0, CAN\_BUSY = 2, } Can\_ReturnType;

cannot be used here!

{

*Dependencies:* [SRS\_BSW\_00357]

*Supporting Material:* --

**5.2.3.6 Types and keywords**

*Type:* Valid

*Supporting Material:* --

**specific types**

*Rationale:* Example for possibility 1:

*Type:* Valid

⌋(RS\_BRF\_01024)

⌈

⌈

*Use Case:*

⌋()

*Use Case:*

**type shall be defined**

existing ones.

67 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**[SRS\_BSW\_00304] All AUTOSAR Basic Software Modules shall use** 

*Description:* All AUTOSAR Basic Software Modules shall not use the native C data types.

The usage of native C-data types (char, int, short, long) is

forbidden as size and sign are not unambiguously defined and therefore are

uint8\_least … uint32\_least could all be 32 bit on a 32 bit platform.

The only allowed operations shall be: assignment, return, test for quality.

#include "Std\_Types.h" /\* this automatically includes

the frameworks source code will create compiler and platform dependencies that must strictly be avoided. If no precautions were made, portability and

reusability of influenced code is deteriorated and effective release

**the following data types instead of native C data types**

platform specific. Portability, reusability *Use Case:* The '\_least' data types can be chosen if optimal performance is required

**[SRS\_BSW\_00378] AUTOSAR shall provide a boolean type**

*Rationale:* Repeating requests of several WPs to define a boolean data type.

boolean Eep\_Busy(void) {…}

if (Eep\_Busy() == FALSE) {…}

*Supporting Material:* Compiler vendors that provide a boolean data type that cannot be disabled

**[SRS\_BSW\_00306] AUTOSAR Basic Software Modules shall be** 

have to change their compiler (i.e. make it ANSI C compliant).

applicable) AUTOSAR shall provide a boolean type.

(e.g. for loop counters).

*Description:* For simple logical values and for API return values (if

Platform\_Types.h \*/

⌈

⌋()

⌈

⌋()

⌈

*Type:* Valid

*Type:* Draft

*Dependencies:* --

*Type:* Valid

*Rationale:* MISRA-C compliance.

*Dependencies:* [SRS\_BSW\_00353]

*Supporting Material:* [SRS\_BSW\_00007] MISRA C

*Use Case:* API return value. Example:

In file Eep.h:

In calling module:

**compiler and platform independent**

specific keywords directly.

68 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* All AUTOSAR Basic Software Modules shall not use compiler or platform

*Rationale:* Direct use of not standardized keywords like "\_near", "\_far", "\_pascal" in

management is costly and hard to maintain.

*Description:* AUTOSAR Basic Software Modules shall not define global data in their

*Rationale:* Avoid multiple definition and uncontrolled spreading of global data, limit

**[SRS\_BSW\_00309] All AUTOSAR Basic Software Modules shall** 

*Description:* All AUTOSAR Basic Software Modules shall indicate all global data with

*Rationale:* In principle, all global data shall be avoided due to extra blocking efforts

using the const qualifier.

*Use Case:* const uint8 MaxPayload = 0x18;

**indicate all global data with read-only purposes by explicitly assigning** 

read-only purposes by explicitly assigning the const keyword.

when used in preemptive runtime environments. Unforeseen effects are to occur if no precautions were made. If data is intended to serve as constant data, global exposure is permitted only if data is explicitly declared read-only

**global data in their header files, but in the C file**

visibility of global variables.

header files.

file.

**the const keyword**

**[SRS\_BSW\_00308] AUTOSAR Basic Software Modules shall not define** 

If global variables have to be used, the definition shall take place in the C

*Use Case:*

⌋()

⌈

⌈

⌋()

*Dependencies:* [SRS\_BSW\_00361]

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01056)

**5.2.3.7 Global data**

69 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**[SRS\_BSW\_00484] Input parameters of scalar and enum types shall** 

Std\_ReturnType and a single parameter named SomeParameter of type

Std\_ReturnType <Mip>\_SomeFunction(uint8 SomeParameter);

**[SRS\_BSW\_00485] Input parameters of structure type shall be passed** 

*Description:* All input parameters of scalar or enum type shall be passed as a value..

uint8 is defined with the following signature:

*Description:* All input parameters of structure type shall be passed as a reference

Rationale: Passing input parameters of structure type by value would result in additional

AUTOMATIC, <MIP>\_APPL\_DATA) SomeParameter);

**[SRS\_BSW\_00486] Input parameters of array type shall be passed as a** 

*Use Case:* For example a function named <Mip>\_SomeFunction with a return type of

run-time overhead due to efforts for copying the whole structure.

Std\_ReturnType and a single parameter named SomeParameter of type SomeStructure (where SomeStructure is a struct) is defined with the

a "declaration of a parameter as 'array of type' shall be adjusted to 'qualified

Std\_ReturnType <Mip>\_SomeFunction(P2CONST(SomeStructure,

**as a reference to a constant structure**

constant structure

following signature:

**reference to the constant array base type**

constant array base type

pointer to type'".

*Use Case:* For example a function named <Mip>\_SomeFunction with a return type of

**5.2.3.8 Interface and API**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌈

⌈

⌈

*Rationale:*

*Dependencies:*

⌋(RS\_BRF\_01056)

*Dependencies:*

⌋(RS\_BRF\_01056)

*Supporting Material:* --

*Type:* Valid

**be passed as a value.**

70 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

Rationale: This effectively matches the behavior specified in the ISO-C:90 namely that

*Description:* All input parameters of array type shall be passed as a reference to the

Std\_ReturnType and a single parameter named SomeParameter of type

Std\_ReturnType <Mip>\_SomeFunction(P2CONST(uint8, AUTOMATIC,

*Use Case:* For example a function named <Mip>\_SomeFunction with a return type of

<MIP>\_APPL\_DATA) SomeParameter);

**is forbidden for all AUTOSAR Basic Software Modules**

runtime

**by AUTOSAR Basic Software Modules shall be void**

Software Modules shall be void.

by configuration tool).

**configuration structure as single parameter**

*Description:* The return type of init() functions implemented by AUTOSAR Basic

**[SRS\_BSW\_00414] Init functions shall have a pointer to a** 

*Rationale:* Errors in initialization data shall be detected during configuration time (e.g.

*Description:* The passing of function pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules.

*Dependencies:*

⌋(RS\_BRF\_01056)

⌈

⌈

⌈

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01056)

⌋(RS\_BRF\_01056)

*Rationale:* MISRA C

*Use Case:* No, forbidden!! *Dependencies:* [SRS\_BSW\_00007]

array of uint8 is defined with the following signature:

**[SRS\_BSW\_00371] The passing of function pointers as API parameter** 

Protected Operating System compatibility

**[SRS\_BSW\_00358] The return type of init() functions implemented** 

Callbacks shall be defined statically at compile time, not during

71 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* For post-build time configuration, or when multiple configuration sets are

available, the pointer to the base configuration structure (see

is available, a NULL\_PTR shall be passed for this parameter.

[SRS\_BSW\_00438]) shall be passed to the init function of the BSW module. For pre-compile and link time configuration, when only one configuration set

<Mip>\_ConfigType

*Rationale:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01056,RS\_BRF\_01064)

⌋(RS\_BRF\_01056,RS\_BRF\_01064)

⌋(RS\_BRF\_01056)

⌈

⌈

*Use Case:* Example:

It shall be used for init function argument

*Dependencies:* [SRS\_BSW\_00101], [SRS\_BSW\_00358], [SRS\_BSW\_00400]

types other than void if possible.

partition is currently not available.

always E\_OK is returned.

**functions are allowed to have parameters**

*Rationale:* Enhance flexibility and scope of callback functionality.

parameters.

to be passed.

*Rationale:* Callbacks could be used for notifications.

void Eep\_Init (const Eep\_ConfigType \*ConfigPtr)

Callback functions routed to Software Components (SWCs) via the RTE shall be typed by Std\_ReturnType, not void. The caller of the callback function shall consider the case that the environment (RTE) can return infrastructure errors (refer SWS\_Rte\_02593) e.g. in case the servers'

In case the callback is used as notification only, the caller can assume that

If additional data is to be passed to the caller within the callback scope, it shall be possible to forward the contents of that data using a parameter.

**[SRS\_BSW\_00359] All AUTOSAR Basic Software Modules callback** 

**functions shall avoid return types other than void if possible**

*Description:* All AUTOSAR Basic Software Modules callback functions shall avoid return

**[SRS\_BSW\_00360] AUTOSAR Basic Software Modules callback** 

*Description:* AUTOSAR Basic Software Modules callback functions are allowed to have

*Use Case:* If callback functions do serve as simple triggers, no parameter is necessary

72 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**[SRS\_BSW\_00440] The callback function invocation by the BSW module shall follow the signature provided by RTE to invoke servers** 

*Description:* The callback function invocation by the BSW module, which is routed via

*Rationale:* The callback function has to be to be compatible to Rte\_Call

Basic Software not allowed.

used and runtime is critical.

RTE shall follow the signature provided by RTE to invoke servers via

**[SRS\_BSW\_00330] It shall be allowed to use macros instead of** 

do type checking of function parameters and return values.

**[SRS\_BSW\_00331] All Basic Software Modules shall strictly** 

[SRS\_BSW\_00335] Status values naming convention

It shall be allowed to use inline functions for the same purpose. Inline functions have the advantage (compared to macros) that the compiler can

**functions where source code is used and runtime is critical**

*Description:* It shall be allowed to use macros instead of functions where source code is

*Dependencies:* Macros as well as inline functions are only possible when source code is

*Description:* All Basic Software Modules shall strictly separate error and status

*Rationale:* Common API specification of AUTOSAR Basic Software Modules.

API of the RTE to enable a type safe configuration and implementation of AUTOSAR Services and IO Hardware Abstraction. Instance pointers are in

**via Rte\_Call API**

*Dependencies:* [SRS\_BSW\_00359]

*Rationale:* Improve runtime behavior.

delivered.

MISRA-C

**separate error and status information**

information.

*Supporting Material:* [SRS\_BSW\_00327] Error values naming convention

*Supporting Material:* Attention has to be paid within reentrant systems.

⌋( RS\_BRF\_01056,RS\_BRF\_01064)

Rte\_Call API.

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Type:* Valid

*Dependencies:* --

⌈

⌈

⌋()

⌈

⌋()

*Use Case:*

73 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**[SRS\_BSW\_00462] All Standardized Autosar Interfaces shall have** 

The purpose of the standardized AUTOSAR Interface definition is to provide a standard which has to be considered by Software Components defining

Therefore the Port of the Software Component has to be at least compatible

DATA\_REFERENCE, an alternative interface without such a parameter shall

AUTOSAR BSW can not do a full safety check on the pointer because the size of the data is not known. Therefore, if safety is an issue, the alternative

In general, to avoid such problems, AUTOSAR Interfaces should not use a

This implies that languages, which can interface to C90 can be used for

passes a DATA\_REFERENCE to the BSW with higher privileges.

**[SRS\_BSW\_00477] The functional interfaces of AUTOSAR BSW** 

process. This is because the Ports of the Service and the Ports of the

**[SRS\_BSW\_00454] An alternative interface without a parameter of** 

*Description:* All Standardized Autosar Interfaces shall have unique requirement Id /

to the definition in the related SWS document. *Rationale:* The standardized Autosar Interfaces definitions are not binding without a

*Use Case:* A SWC deviating from the Operation names will hinder the integration

Service User (SWC) are NOT compatible.

**category DATA\_REFERENCE shall be available.**

*Description:* In case an AUTOSAR interface supports a parameter of category

*Rationale:* A DATA\_REFERENCE will show up as a pointer to data at the interface

interface needs to be available and to be used.

*Use Case:* ECUs with safety requirements where an application with lower privileges

**unique requirement Id / number**

number.

Service ports.

requirement Id.

be available.

DATA\_REFERENCE.

application programming.

level.

**modules shall be specified in C90**

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01056)

⌋( RS\_BRF\_01056,RS\_BRF\_01024)

74 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Rationale:* A useful reduction of programming languages to current programming

*Description:* The specification of functional interfaces of AUTOSAR BSW modules shall be specified in C90 according to ISO/IEC 9899:1990.

languages reduces the impacts on AUTOSAR definitions and specifications

implementation of the service shall ensure that concurrent handling of calls is performed in a multi-core safe manner, i.e. several calls from different partitions to the same service at the same time do not interfere with each

This can be implemented, for example, by using exclusive areas and re-

entity shall conform to the reentrancy level enforced by the API description of

If the description of a module entity contains the optional reentrancy level attribute, this level must be compliant to the reentrancy requirements of the implemented entry, and the implementation must conform to the reentrancy

If a module can be invoked locally in multiple partitions, reentrancy also

due to logical and/or technical differences of different programming

**[SRS\_BSW\_00459] It shall be possible to concurrently execute a** 

**service offered by a BSW module in different partitions**

*Description:* If a service supports concurrent execution in different partitions , the

languages. *Use Case:* AUTOSAR implementation in C, C++.

*Supporting Material:* ISO/IEC 9899:1990 (C90)

other.

*Rationale:* Performance, error avoidance. *Use Case:* BSW running on multi core systems

*Rationale:* Performance, error avoidance. *Use Case:* BSW running on multi core systems

*Dependencies:* SRS\_BSW\_00426

⌋( RS\_BRF\_01160,RS\_BRF\_02040)

*Supporting Material:* --

*Dependencies:* SRS\_BSW\_00426,

⌋(RS\_BRF\_01160,RS\_BRF\_02040)

entrant code.

**[SRS\_BSW\_00460] Reentrancy Levels**

*Dependencies:* --

⌋(RS\_BRF\_01056)

**5.2.3.9 Concurrency**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

⌈

⌈

75 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* If BSW is executed in multiple partitions, all functions in a BSW module

the implemented Bsw module entry, or to a stricter level.

level enforced by the description of the module entity.

implies safe execution in parallel on multiple cores.

Cover sheet with title, version number, date, author, document status,

Change history with version number, date, author, change description,

Configuration description with parameter, description, unit, validrange,

The multiplicity of each configuration parameter has to be documented. It shall be documented what determines the number of entries (e.g. "one per

<span id="page-75-0"></span>**5.2.4 Software Documentation Requirements**

**according to a common standard.**

*Use Case:* Standard Core

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01192)

⌈

⌋()

⌈

*Type:* Valid

**5.2.4.1 [SRS\_BSW\_00009] All Basic SW Modules shall be documented** 

*Description:* The module documentation shall contain at least the following items:.

document name

document status

Functional overview

Module requirements

Table of contents (navigable)

Source file list and description

 the correct usage of the API the configuration of the module

**5.2.4.2 [SRS\_BSW\_00401] Documentation of multiple instances of** 

parameter) is instanciated.

**configuration parameters shall be available**

frame").

sent/received.

*Rationale:* User acceptance, maintainability, usability

*Dependencies:* [SRS\_BSW\_00010], [SRS\_BSW\_00333]

Used resources (interrupts, µC peripherals etc.)

default value, relation to other parameters

Integration description (OS, interface to other modules etc.)

The module documentation shall also contain examples for

76 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

*Description:* "Multiplicity" defines how many times an entity (in this case configuration

*Use Case:* Id of a PDU is multiple time present dependent on the number of PDUs to be

*Rationale:* Overall (throughout the complete Basic Software) harmonization of configuration parameter naming.

**5.2.4.3 [SRS\_BSW\_00172] The scheduling strategy that is built inside the** 

 polling / event driven cooperative / pre-emptive for each cyclic function:

maximum interrupt rate

in this SW-system.

supported platform: - RAM/ROM consumption

system

**the system**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**platforms.**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01320)

⌈

⌋()

⌈

**Basic Software Modules shall be compatible with the strategy used in** 

*Description:* The scheduling strategy that is built inside the Basic Software Modules shall be compatible with the strategy used in the system.

To achieve this, the following items shall be traced by BSW specific SWS:

Module provides several entry points to be accessed by the other Basic Software Modules/surrounding system. E.g. a function can react directly on event or by a scheduled polling. The differences may result in difference in

modules by using only scheduling and data interface – more deterministic. On the other hand it is possible that beside the scheduling additional functional interfaces exists to control BSW modules – less deterministic. The integrating SW-system and its SW-architecture might restrict direct function calls between SW-components. Thus not any SW-component will fit

document for each supported platform. If a further platform is added, the

invocation rate (either fixed value or allowed range)

execution order (dependencies to other modules)

minimum and maximum function runtime (WCET)

synchronous / asynchronous processing

*Rationale:* Today scheduling mechanisms differ between ECUs. A Basic Software

real-time requirements, system load, latency etc.! *Use Case:* On the one hand it is possible to avoid any direct function call between BSW

**5.2.4.4 [SRS\_BSW\_00010] The memory consumption of all Basic SW Modules shall be documented for a defined configuration for all supported** 

*Description:* For software integration the following data shall be available for each

module documentation remains unvalid *Use Case:* Microcontroller selection, software integration, configuration of operating

*Rationale:* Due to stability of documentation, this information is provided in a separate

77 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

**5.2.4.5 [SRS\_BSW\_00333] For each callback function it shall be specified if it** 

*Description:* For each callback function it shall be specified if it is called from interrupt

*Rationale:* User awareness. The code inside a callback function called from an ISR has

*Use Case:* Some notification function is called from an ISR of the CAN driver. The user

**5.2.4.6 [SRS\_BSW\_00374] All Basic Software Modules shall provide a readable** 

The vendor ID shall be represented in uint16 (16 bit).

The format of the vendor identification shall be only: #define <MODULENAME>\_VENDOR\_ID 0x0000u without any cast to allow a verification in pre-processor.

*Supporting Material:* < MODULENAME > shall be derived from WP Architecture "List of Basic

AUTOSAR Vendor ID List [\[VENDOR\\_ID\\_LIST\]](#page-81-4)

**identifier in the header file and in the module XML description file.**

*Description:* All software modules shall provide a module ID both in the header file and in

The value shall be taken from the Basic Software Module List.

**5.2.4.7 [SRS\_BSW\_00379] All software modules shall provide a module** 

the module XML description file.

<MODULENAME>\_MODULE\_ID

Naming convention:

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

*Description:* All Basic Software Modules shall provide a readable module vendor identification in their published parameters.

<MODULENAME>\_VENDOR\_ID

filling this callback function has to know that the function is running in

**is called from interrupt context or not**

context or not.

to be kept short.

interrupt context!

Naming convention:

*Rationale:* Allow identification of module vendor

*Use Case:* EEP\_VENDOR\_ID

*Dependencies:* --

*Type:* Valid

⌋(RS\_BRF\_01032)

**module vendor identification**

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01064)

78 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

The module ID shall be represented in uint16 (16 bit).

*Rationale:* Required for error reporting to Default Error Tracer (Det).

*Dependencies:* [SRS\_BSW\_00334] Provision of XML file

IDs.

import header files.

time and runtime.

*Dependencies:* [SRS\_BSW\_00004], [SRS\_BSW\_00318]

**provide version numbers in the header file**

Naming convention:

modules.

system automatically. *Rationale:* Compatibility checking, configuration supervision

#define EEP\_MODULE\_ID 90

**5.2.4.8 [SRS\_BSW\_00003] All software modules shall provide version and** 

*Description:* All software modules shall provide a readable software version number in all

**5.2.4.9 [SRS\_BSW\_00318] Each AUTOSAR Basic Software Module file shall** 

*Description:* Each AUTOSAR Basic Software Module file shall provide version numbers

 <MODULENAME>\_SW\_MAJOR\_VERSION <MODULENAME>\_SW\_MINOR\_VERSION <MODULENAME>\_SW\_PATCH\_VERSION

Each number shall be represent able as uint8 (8 bit).

 <MODULENAME>\_AR\_RELEASE\_MAJOR\_VERSION <MODULENAME>\_AR\_RELEASE\_MINOR\_VERSION <MODULENAME>\_AR\_RELEASE\_REVISION\_VERSION AR: Major/Minor/Revision Release Version number of AUTOSAR specification which the appropriate implementation is based on. SW: Major/minor/patch version number of the vendor specific

implementation of the module. The numbering shall be vendor specific

in the header file as defined below:

*Supporting Material:* < MODULENAME > shall be derived from WP Architecture "List of Basic

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

Basic Software Module List, Column 'Module ID', defines the module

Version number macros can be used for checking (Inter Module Checks) and reading out the software version of a software module during compile

It is preferred to derive this information from the version management

*Use Case:* In file Eep.h:

⌋(RS\_BRF\_01056,RS\_BRF\_01032)

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

⌋(RS\_BRF\_01032)

⌈

⌈

**identification information**

79 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

#define ADC\_SW\_MAJOR\_VERSION 1

*Use Case:* Example: Adc vendor module version 1.14.9; implemented according to the

*Rationale:* Allow version identification and version checking in between software

AUTOSAR Release 4.0, Revision 1

#define ADC\_SW\_MINOR\_VERSION 14 #define ADC\_SW\_PATCH\_VERSION 9

*Supporting Material:* < MODULENAME > shall be derived from WP Architecture "List of Basic

**5.2.4.10 [SRS\_BSW\_00321] The version numbers of AUTOSAR Basic Software Modules shall be enumerated according specific rules**

*Description:* The version numbers of AUTOSAR Basic Software Modules shall be enumerated according to the following rules:

any more (e.g. existing API valid)

**5.2.4.11 [SRS\_BSW\_00341] Module documentation shall contains all** 

documentation of the module.

*Rationale:* Opportunity to identify uniquely the specific microprocessor, including known

Compatibility is always visible!

*Use Case:* Example: ADC module with version 1.14.2:

established. *Use Case:* Different mask revisions of e.g. TriCore

*Dependencies:* [SRS\_BSW\_00318]

**needed informations**

*Supporting Material:* --

*Type:* Valid *Description:*

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01032)

⌋(RS\_BRF\_01032)

⌈

downwards compatible (e.g. bug fixed)

compatible (e.g. validfunctionality added)

*Rationale:* Provide unambiguous version identification for each module, provide version cross check as well as basic version retrieval facilities.

significant digits

*Dependencies:* [SRS\_BSW\_00321],[ SRS\_BSW\_00374],[ SRS\_BSW\_00402]

⌋(RS\_BRF\_01032)

*Type:* Valid

⌈

#define ADC\_AR\_RELEASE\_MAJOR\_VERSION 4 #define ADC\_AR\_RELEASE\_MINOR\_VERSION 0 #define ADC\_AR\_RELEASE\_REVISION\_VERSION 1

Software Modules", [\[DOC\\_MOD\\_LIST\]](#page-81-8) (2…8 characters)

- Increasing a more significant digit of a version number resets all less

- The PATCH\_VERSION is incremented if the module is still upwards and

- The MINOR\_VERSION is incremented if the module is still downwards

- The MAJOR\_VERSION is incremented if the module is not compatible

- Versions 1.14.2 and 1.14.9 are exchangeable. 1.14.2 may contain bugs

All needed informations by user of a module shall be stated in the

bugs in the silicon so that its compatibility with the software can be

- Version 1.14.2 can be used instead of 1.12.0, but not vice versa

- Version 1.14.2 cannot be used instead of 1.15.4 or 2.0.0

80 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

external flash drivers) on the same ECU without name clash

specific differences in memory mapping such that BSW modules and SWC

resources. Therefore a precise mapping of objects (data,code) is needed.

**5.2.4.12 [SRS\_BSW\_00334] All Basic Software Modules shall provide an** 

*Description:* All Basic Software Modules shall provide an XML file that contains the meta data which is required for the SW integration process. *Rationale:* Being able to have several drivers of the same type (e.g. 2 different

ST16RF42 is the type of the external EEPROM

**5.2.4.13 [SRS\_BSW\_00351] Encapsulation of compiler specific methods to** 

*Description:* AUTOSAR shall define header files which encapsulate compiler and platform

can be implemented of compiler and platform. *Rationale:* AUTOSAR focuses on embedded systems with only restricted memory

*Use Case:* Storage of different objects in memory with fast access times.

<name>Eep\_Write</name>

</function\_provided>

Ensure system consistency and correctness

<prototype>Eep\_ST16RF42\_Write</prototype>

**XML file that contains the meta data**

*Use Case:* <function\_provided>

*Supporting Material:* [\[ECU\\_CONF\\_SWS\]](#page-81-9)

⌈

⌈

*Type:* Valid

*Dependencies:* --

**map objects**

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01032)

*Supporting Material:* [\[RS\\_BRF\\_00057\]](#page-81-9)

⌋(RS\_BRF\_01032)

81 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral 

<span id="page-81-0"></span>**6 References**

<span id="page-81-1"></span>**6.1 Deliverables of AUTOSAR**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_RS\_ECUConfiguration.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_BSW\_Scheduler.pdf

AUTOSAR\_PD\_ReleaseManagementProcess.pdf

<span id="page-81-2"></span>AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-81-3"></span>**6.2 Related standards and norms**

**[STD\_ ISO 17356-3\_OS]** ISO 17356-3: OS

**[VENDOR\_ID\_LIST]** AUTOSAR Vendor ID List

**6.2.2 AUTOSAR Vendor ID List** 

**6.2.1 ISO 17356**

<span id="page-81-4"></span>http://www.iso.org

https://www.autosar.org

**[TPS\_STDT\_0078]** Software Standardization Template

<span id="page-81-6"></span>**[GLOSSARY]** Glossary, AUTOSAR\_TR\_Glossary.pdf

<span id="page-81-5"></span>**[DOC\_LAYERED\_ARCH]** Layered Software Architecture

**[ECU\_CONF\_SRS]** Requirements on ECU Configuration

<span id="page-81-9"></span>**[ECU\_CONF\_SWS]** Specification of ECU Configuration

**[DOC\_STDTYPE\_SWS**] Specification of Standard Types,

**[DOC\_MEMMAP\_SWS**] Specification of Memory Mapping,

**[DOC\_BSWSCHED\_SWS**] Specification of BSW Scheduler,

<span id="page-81-7"></span>**[ARReleaseManagement**] Definition of Release Management Process,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-81-8"></span>**[DOC\_MOD\_LIST]** List of Basic Software Modules

82 of 82 Document ID 43: AUTOSAR\_SRS\_BSWGeneral