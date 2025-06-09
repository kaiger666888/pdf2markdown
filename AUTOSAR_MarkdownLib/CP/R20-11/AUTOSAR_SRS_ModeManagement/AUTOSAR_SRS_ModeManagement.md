Concept "VNSM (Vehicle Network Stage Manager)" incorporated

"EthernetWakeUpOnDataLine"

 Concept "Rework of PNC related ComM and NM handling"

changed Document Status from

1 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**Document Change History**

Management

**Document Title** Requirements on Mode

Concept

incorporated

incorporated

No content changes

Final to published

Editorial changes

information

EcuMFixed is obsolete

Clarification of Network

Management requirements Introduced Requirements Tracing

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 69

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Clarified post-build configurability of

 Moved former SWS EcuM item describing the handling of sleep modes / shutdown targets to SRS

Removed Defensive Behavior

Enhanced Traceability

Editorial changes

RS\_Feature

Updated RS\_BSWandFeature as

level

some requirements

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

Introduced new requirement to

EnhancedBSWAllocation

standard doc template Introduced links to feature

documents

Manager).

BSWMs

Manager) by:

 program flow monitoring windowed watchdogs Legal disclaimer revised

Legal disclaimer revised

implement ECU degradation and

Formal update to comply with the

Extension of BswM in order to

relevant parts of the Partial

Extension of ComM in order to

Partial Networks concept.

The EcuM-Flex (ECU State

configurable states.

Networks concept.

implement the mode management

implement the communication mode management relevant parts of the

The new module BswM (BSW Mode

Manager Flexible) which has freely

 New functionality within the EcuM-Flex to support: Multi Core, Alarm Clocks and Defensive Behaviour of

Extension of the WdgM (Watchdog

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

3 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

introduction of Bus-specific State Managers below Communication

removed due to direct initialization of the communication stack by the

 BSW09170 and BSW09171 added for alive supervision during startup,

 SRS\_ModeMgm\_09172 added for clarification of Communication

 SRS\_ModeMgm\_09173 added for clarification of ECU State Manager

 Rephrased multiple requirements to clarify behavior and configuration

Document meta information

Small layout adaptations made

BSW09075 removed (moved to

SRS\_ModeMgm\_09168 and SRS\_ModeMgm\_09169 created References to OSEK OS replaced with references to AUTOSAR OS Formal adjustments and glossary

BSW09088 removed due to

BSW09130 and BSW09131

ECU State Manager

shutdown, and sleep

Manager behavior

behavior

classes

extended

update

Initial Release

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

SRS General) New requirements

Manager

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

4 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**Disclaimer**

in writing from the publisher.

work.

5 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-6-0"></span>**1 Scope of Document**

released;

on the ECU.

defined in [\[6\].](#page-79-1)

for all modules of the AUTOSAR mode management:

the hardware watchdog in a suitable way;

the independent applications.

7 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

The goal of this document is to define the functional and non-functional requirements

1. ECU State Manager (EcuM) which manages startup and shutdown of the ECU. This includes triggering the shutdown when all requests for run are

2. Watchdog Manager (WdgM) which collects the indications of aliveness and correct execution order from the independent applications and relays them to

3. Communication Manager (ComM) which coordinates the communication of

4. Basic Software Mode Manager (BswM) which organizes mode handling and

All modules are needed if more than one independent software component resides

The location of these modules within the whole AUTOSAR ECU SW Architecture is

mode related interaction of SW-Cs and the BSW modules.

<span id="page-7-0"></span>**2 Conventions to be used**

document are to be interpreted as:

of the specification.

specification.

Internet Engineering Task Force IETF).

specification due to legal issues.

choosing a different course.

feature the option provides.)

the specification due to legal constraints.

any behavior described with this label.

specified in [9].

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word means that the definition is an absolute requirement of the

MUST NOT: This phrase means that the definition is an absolute prohibition of

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

8 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

<span id="page-8-0"></span>**3 Terminology**

*Term: Description:*

Active wake-up Wake-up caused by the ECU e.g. by a sensor.

Alive indication Indication that a supervised SW-C is alive – meaning active – provided

Application Applications are used synonymous to a SW-C. A SW-C may span

not affect the generated code.

belonging to that application.

in the BSW.

Low-power mode All *power modes* except "on" (full power).

Application Mode Manager An Application Mode Manager is a SW-C therefore a priori not

BSW Mode A BSW Mode is *mode*, which is controlled and standardized by the

BSW Mode Manager The BSW Mode Manager is a BSW module that collects *mode* 

ECU state General term to indicate the states managed by the ECU State

Examples: EcuM Modes, ComM Modes

Communication mode Related to a physical channel or to a *user*, it indicates if it is possible to

Communication request A communication request indicates a demand for communication from

Switching, Enabling/Disabling I-PDU Groups, …

send/receive, only receive, neither send nor receive.

established, by using query functions or callbacks.

activities of software to enter/leave these *power modes*.

from the SW-C itself to the Watchdog Manager.

application but can be 'global' to several ECUs.

Application Mode An Application Mode is a *mode* that is not controlled and standardized

Examples: Normal Operation, Limp Home

several atomic SW-Cs. AUTOSAR provides the element of a "composition" to formally group several atomic SW-Cs of an

Note: The atomic SW-Cs in a composition can still be mapped to different ECUs. Application Modes are therefore 'local' to an

*mode* only affects one composition, it is an Application Mode.

be local to one ECU depending on the distribution of the SW-C

can switch *Application Modes* (that are not controlled and

application. A composition is used to structure the description and does

by the Mode Managers in the BSW. The scope of an Application Mode is a limited number of SW-Cs that belongs to a logical Application. If a

An Application Mode may be distributed across multiple ECUs or may

standardized. It collects environmental data and *Mode Requests* via application-specific (non-standardized) interfaces from other SW-Cs. It

standardized by the *Mode Managers* in the BSW). It can also request *modes* from other *Mode Managers*, specifically from *Mode Managers*

Mode Manager in the BSW. A BSW Mode is always local to one ECU.

a given *user* (e.g. a runnable requiring an operational communication stack). However, it can neither be assumed that the request will be fulfilled within a certain time nor that it will be fulfilled at all. The demander itself has to make sure that communication is indeed

Manager. They represent a structured model that extends the *power modes* of the ECU with states and transitions to support necessary

running. It comprises all meanings of *off, sleeping, frozen*, etc. Using this definition is beneficial since it has no predefined meaning.

*requests* via a standardized interface and controls functionality of other BSW modules accordingly. Examples are: LIN Schedule Table

Glossary

9 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

Inoperation An artificial word to describe the ECU when it is not operational, i.e. not

Mode A mode is a certain set of states of the various state machines that are

signal reception, operation invocation. Mode Declaration Group A Mode Declaration Group is defined in the Software Component Template and implemented by the RTE.

Group.

*modes* in there.

*Group*(s) accordingly.

*mode*.

Receiver Port.

standardized.

*Manager*. Mode Switch Port Favored replacement of phrase *Mode Port*

C, a BSW module, an application, a whole vehicle

physically accessed, it just exists conceptually).

of a Mode Declaration Group. (Limitation in VFB)

Mode Manager A Mode Manager is a role that can be taken by either a BSW module (and optionally additionally by an SW-C).

Manager and BSW Mode Manager Mode Port A Mode Port is port that has a Sender-Receiver Interface which contains a **Mode Declaration Group**.

Mode Request A Mode Request is some information communicated to a *Mode* 

running in the vehicle that are relevant to a particular entity, e.g. a SW-

In its lifetime, an entity changes between a set of mutually exclusive modes. These changes are triggered by environmental data, e.g.

A Mode Declaration Group defines a number of mutually exclusive *modes*. There is no hierarchy of *modes* within a Mode Declaration

system. All *modes* of all Mode Declaration Groups on an ECU describe the abstract *mode* of the ECU. Similarly, all *modes* of all Mode Declaration Groups in a system describe the abstract *mode* of all ECUs in the system. (The *mode* is abstract because it cannot be

Each Mode Declaration Group describes only one aspect of the whole

There is a standardized set of Mode Declaration Groups defined in the BSW, e.g. ComM, WdgM, EcuM. Each system designer is free to extend the number of Mode Declaration Groups and define his/her own

Only one Mode Manager is allowed to switch the mode of an instance

The Mode Manager collects requests from *Mode Requesters*, arbitrates them and switches the *mode* of its *Mode Declaration* 

Examples of Mode Managers are: EcuM, ComM, WdgM and BswM Note: If a SW-C Mode Manager switches *modes* directly, the mode arbitration in the *BSW Mode Manager* cannot resolve conflicts. Thus, it is recommended to use multi-level mode arbitration, of SW-C mode

Note: This is called Mode Port in SWS RTE -> To distinguish it from

a *mode* from a *Mode Manager*. It can be a Client-Server or a Sender-

For **Mode Managers** in the BSW the Mode Request Port is

Note: For EcuM, ComM and WdgM it is always a Provided Client-Server Port. For BswM it is a Required Sender-Receiver Ports.

hardware design, the ECU can or cannot react to passive wake-up in

*Manager* that requests the *Mode Manager* to switch to a certain

For *Mode Managers* in the BSW the interface to send a Mode Request is a standardized client-server interface defined by the corresponding *Mode Manager*. Examples: Client-server interface ComM\_UserRequest with operation RequestComMode(…). For *Application Mode Managers* the interface can be any clientserver or sender-receiver interface defined by the *Mode Manager*.

*Mode Request Ports*, we should call it Mode Switch Port

10 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

this state (wakeability is not required in this state).

Mode Request Port A Mode Request Port is a port with the special semantics of requesting

Mode Requester A Mode Requester is an entity that requests *modes* from a *Mode* 

OFF state *ECU state*. It denotes the unpowered ECU. Depending on the

Mode User A Mode User is an entity that reacts on *mode* changes.

Passive wake-up Wakeup initiated by another ECU and propagated (e.g. by bus or

multiple Port Groups.

limp home.

powered.

the ECU.

See *User*.

State/communication

requestor

wakeup-line) to the ECU currently in focus. Port Group A Port Group is a logical group of ports that are needed to realize the

same functionality in the *Application*. A port can be a member of

A Port Group can be used to request all associated communication resources and to inquire their state. Thereby, the Port Group also defines a mapping between Application Ports and Communication Resources. Thus, the purpose of a port group is to have an abstraction

For example, an *Application* contains normal-operation functionality and limp-home functionality with reduced communication requirements. Then it is useful to define two Port Groups, A and B. A contains the ports that are necessary for the normal-operation functionality and B contains the ports for the limp-home functionality. Thereby, the *Application* can recognize the condition when the communication resources for normal operation are unavailable but are sufficient for

Port Groups are defined on SW-C composition level, which means that they may be distributed on several ECUs. The requests and indications for the Port Groups shall however only affect the portion of the Port Group that is local to an ECU. If distributed control of Port Groups is needed it can be handled on "Application Mode Management" level

standby, etc… The last two items can take several forms depending on

the *SLEEP state* supports several *sleep modes*, the shutdown target

capabilities. "Sleep mode" is the overall abstracted term for a variety of *low-power modes* that could exist at different CPU's, which have in common that they currently do not perform code-execution, but are still

is still supplied, and if configured correctly, the ECU is wakeable. The SLEEP state provides a configurable set of *sleep modes* which typically are a trade off between power consumption and time to restart

monitoring of the Watchdog Manager. Each **supervised entity** has exactly one identifier. A **supervised entity** denotes a collection of **checkpoints** within a software component or basic software module. There may be zero, one or more **supervised entities** in a software

Communication Manager. A user may be a runnable entity, a SW-C/BSW or even a group of SW-Cs/BSWs, which acts as a single unit towards the ECU State Manager and the Communication Manager.

hardware capabilities (reduced clock, peripheral standby, etc.).

program sequence seen during valid execution of a program.

of the required communication resources of that functionality

(above the RTE) using normal communication features.

and application software components are able to run.

Power mode Hardware power mode of the ECU. Typically: on (full power), off, sleep,

RUN state *ECU state*. The ECU is fully functional, all BSW modules are initialized

Shutdown target The chosen low-power state (OFF, SLEEP) for the next shutdown. If

shall indicate the chosen *sleep mode*. Sleep mode The term "mode" is related to the current availability of the ECU's

SLEEP state *ECU state*. It is an energy saving state: no code is executed but power

Supervised Entity A **supervised entity** is a software entity which is included in the

component or basic software module.

User Concept for requestors of the ECU State Manager and of the

Program flow monitoring Technique to detect errors that cause a divergence from the valid

11 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

Vehicle Mode A Vehicle Mode is a *mode* that is not controlled and standardized by

Vehicle Mode Manager A Vehicle Mode Manager is a special kind of *Application Mode Manager* that switches *Vehicle Modes*. Wake-up event A physical event which causes a wake-up. A CAN message or a

Wake-up reason The *wake-up event* being actually the cause of the current/last wake-

Wake-up source The peripheral or ECU component which deals with *wake-up events* is

called a wake-up source.

Mode.

Off

up.

BswM Basic Software Mode Manager ComM Communication Manager

DEM Diagnostic Event Manager EcuM ECU State Manager

FiM Function Inhibition Manager

DCM Diagnostic Communication Manager

*Abbreviation: Description:* BSW Basic Software

RE Runnable Entity SW-C Software Component WdgM Watchdog Manager

Abbreviations

the Mode Managers in the BSW. The scope of a Vehicle Mode is the whole vehicle. If a *mode* affects multiple compositions, it is a Vehicle

A Vehicle Mode is by definition distributed across the whole vehicle. Example: Transport Mode, Power Saving Mode, Ignition On, Ignition

toggling IO line can be wake-up events. Similarly, the internal SW representation, e.g. an interrupt, may also be called a wake-up event.

12 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

<span id="page-12-0"></span>**4 Requirement Specification**

<span id="page-12-1"></span>**4.1 ECU State Manager (EcuM)**

and the transitions between these states.

**4.1.1.1 Functional Requirements**

**State Manager** 

**4.1.1.1.1 Configuration (Common)**

handling.

**4.1.1 Common**

⌈

modules including startup of the OS;

The Mode Management cluster is in charge of four Basic Software modules:

aliveness status and control flow status of application software.

In the following, requirements will be assigned to each of these modules.

the ECU State Manager, controlling the startup phase of AUTOSAR BSW

 the Communication Manager, in charge of the network resource management; the Watchdog Manager, responsible for triggering the watchdog based on the

the Basic Software Mode Manager, responsible for supporting the mode

The ECU State Manager is a basic software module that manages the ECU states

The ECU State Manager shall support individual preparation-activities and transitions to bring up the ECU or put it into a decreased power mode (low-power mode, e.g. sleep / standby). By a well defined usage of ECU State Manager features and capabilities, this module can then be used to perform a pre-defined strategy of

It manages all wake-up events and configures the ECU for SLEEP when requested.

<span id="page-12-2"></span>power-consumption, thus allowing efficient energy management for the ECU.

13 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.1.1.1.1.1[SRS\_ModeMgm\_09122] Configuration of users of the ECU** 

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌋(RS\_BRF\_01488, RS\_BRF\_01448)

14 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* Users, indicating the operational needs of individual software components,

Requests from unknown sources are ignored.

on the ECU; it supports also testing and documentation.

**4.1.1.1.1.2 [SRS\_ModeMgm\_09100] Selection of wake-up sources** 

are relevant in which sleep mode, provided that they can be actually assigned to a sleep mode (i.e. they will be enabled when the ECU enters

cases cannot be standardized neither. Therefore this flexibility is needed.

Which wake-up source has to be activated in which sleep mode, is then a

*Description:* It shall be possible to configure in pre-compile time which wake-up sources

*Rationale:* Wake-up sources cannot be standardized in detail. Their mapping to use

either CAN frames or direct inputs,

**4.1.1.1.2.1[SRS\_ModeMgm\_09104] ECU State Manager shall take** 

**over control after OS shutdown** 

*Rationale:* All users are known and configured at compile-time.

**shall be configurable** 

that particular sleep mode).

direct input(s),

configuration parameter.

etc.

⌋(RS\_BRF\_01496,RS\_BRF\_01104,RS\_BRF\_01448)

**4.1.1.1.2 Normal Operation (Common)**

*Use Case:* Depending on the ECU, the allowed wake-up source may vary: reception of a CAN frame,

*Dependencies:* Requesting and releasing states.

shall be pre compile time configurable attributes of the ECU State Manager.

This requirement supports static administration of (known) state requestors

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌋(RS\_BRF\_01096,RS\_BRF\_01448)

*Description:* After OS shutdown, additional shutdown activities shall be taken like

- Startup/shutdown symmetry.

Manager. *Rationale:* - Provide services after OS-shutdown.

**supported**

the ECU: Power Off Reset of ECU Sleep Modes

ECU.

⌋(RS\_BRF\_01096,RS\_BRF\_01488,RS\_BRF\_01448)

⌋(RS\_BRF\_01096,RS\_BRF\_01488,RS\_BRF\_01448)

an API-service.

*Dependencies:* [SRS\_ModeMgm\_09119], [SRS\_ModeMgm\_09118]

preparing hardware for the next wake-up. Finally the ECU has to be

**4.1.1.1.2.2[SRS\_ModeMgm\_09128] Several shutdown targets shall be** 

*Description:* The ECU State Manager shall offer the following targets for shutting down

*Rationale:* Allow trade off between energy consumption and time to wake-up/startup the

**4.1.1.1.2.3[SRS\_ModeMgm\_09270] The ECU State Manager shall** 

*Description:* The ECU State Manager shall provide a service for the selection of the

*Rationale:* The application needs to control which shutdown target shall be used.

shutdown target to the application.

switched off or put into a sleep mode. This shall be the task of the ECU State

The default target shall be defined by configuration. It can be overridden by

Several Sleep Modes may be supported (SRS\_ModeMgm\_09119)

**provide a service for the selection of the shutdown target**

15 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.1.1.1.2.4[SRS\_ModeMgm\_09271] The ECU State Manager shall** 

**4.1.1.1.2.5[SRS\_ModeMgm\_09119] Several sleep modes shall be** 

compile or link-time configuration) set of sleep modes.

**4.1.1.1.2.6[SRS\_ModeMgm\_09102] API for selecting the sleep mode**

Whenever a decision to go to sleep is taken (which is independent from the use of this API; see rather SRS\_ModeMgm\_09072, SRS\_ModeMgm\_09115, SRS\_ModeMgm\_09165, SRS\_ModeMgm\_09166, SRS\_ModeMgm\_09114 and SRS\_ModeMgm\_09116), the current active sleep mode selection shall be used to choose the actual target sleep mode of the shutdown process.

decision to start the shutdown process will be totally independent from the

*Description:* The ECU State Manager shall provide an API to select the sleep mode which will be chosen for next ECU shutdown.

*Description:* The ECU State Manager shall be able to handle a pre-defined (either pre-

*Rationale:* Support portability of system-strategies according to increased inoperation

*Description:* The ECU State Manager shall provide a service for the retrieval of the current shutdown target to the application. *Rationale:* The application might need to check whether the appropriate shutdown

**target**

target is selected

⌋(RS\_BRF\_01096,RS\_BRF\_01488,RS\_BRF\_01448)

**available**

mechanism.

*Dependencies:* - The hardware has to support several sleep modes. - Interface of MCU-driver.

**shall be provided**

call of this API.

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01488,RS\_BRF\_01448)

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

⌈

⌈

⌈

**provide a service for the retrieval of the current shutdown** 

16 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Rationale:* Application needs a way to select the next shutdown target. However, the

**4.1.1.1.2.7[SRS\_ModeMgm\_09272] The ECU State Manager shall** 

**4.1.1.1.2.8 [SRS\_ModeMgm\_09072] ECU shutdown shall be forced**

to force starting the shutdown process SRS\_ModeMgm\_09114. This feature

shall not be available to the application, but only accessible by BSW.

*Description:* The ECU State Manager shall provide the means (explicit API or procedure)

*Use Case:* Force ECU to shutdown because it is assumed that this ECU does not work properly. Putting it into defined testing condition.

> **4.1.1.1.2.9[SRS\_ModeMgm\_09017] The ECU State Manager shall provide an API to query the current ECU state**

*Description:* The ECU State Manager shall provide an API to query the current ECU

*Rationale:* Basic functionality. SW may behave differently depending on current ECU

*Dependencies:* [SRS\_ModeMgm\_09114] Starting/invoking the shutdown process.

*Description:* The ECU State Manager shall provide a service for the retrieval of the last

*Rationale:* The application might execute different actions depending on the last

sleep targets to the application.

shutdown target.

*Rationale:* Controlled de-initialization of basic software.

⌋( RS\_BRF\_01488,RS\_BRF\_01056,RS\_BRF\_01448)

state.

state.

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

**provide a service for the retrieval of the last sleep targets**

17 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.1.1.1.2.10 [SRS\_ModeMgm\_09136] The ECU State Manager shall** 

propagate the information to other concerned components.

**4.1.1.1.2.11 [SRS\_ModeMgm\_09098] Storing the wake-up reasons**

and SWCs) the possibility to query the wake-up reason.

**4.1.1.1.2.12 [SRS\_ModeMgm\_09097] The ECU state Manager** 

**module shall start a timeout after receiving a wake-up** 

Some behaviors (Application mode management may be triggered by the

*Description:* The ECU State Manager shall be able to store the current wake-up reason. *Rationale:* Storing the wake-up reason in one module and give every module (BSWs

*Use Case:* Retrieve the last wake-up reason by means of an external diagnostic tool.

occur on its ECU; it shall react appropriately (e.g. ECU wake-up) and

**be the receiver of all wake-up events**

*Description:* The ECU State Manager shall be the receiver of all wake-up events which

*Rationale:* Unambiguous and defined behavior at wake-up events.

*Dependencies:* [SRS\_ModeMgm\_09113], [SRS\_ModeMgm\_09097]

**shall be available**

⌋(RS\_BRF\_01488,RS\_BRF\_01496,RS\_BRF\_01448)

wake up

**indication**

⌈

⌈

⌈

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01448)

18 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

(T\_wake\_up\_timeout greater than zero, statically configurable) after

If a valid message is received before the timeout expires, the timer shall be stopped and the ECU State Manager module indicates a system

ECU State Manager shall enable the hardware devices (Controller,

bus system by an extra callout function and shall poll the bus driver

but not forwarded to the upper layer before wakeup validation.

if a valid message is received. Messages shall be received by the bus driver

The ECU State Manager module shall indicate a system channel wake-up

first wake-up indication from the bus driver is confirmed by a subsequent valid message within T\_wake\_up\_timeout. In case no validation is possible,

module shall disable the hardware devices, which have been enabled for

If T\_wake\_up\_timeout is set to 0, validation process is disabled and the

occurs but no succeeding activity can be detected on the physical channel, the wake-up is not considered, in order to save power. Communication items are forwarded only after validation, in order not to forward inconsistent or

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01056,RS\_BRF\_01448)

⌈

⌋(RS\_BRF\_01104,RS\_BRF\_01448)

*Rationale:* For diagnostics purposes.

*Description:* The ECU State Manager module shall start a timeout

(ComMChannel) wake-up.

Transceiver) of the

ECU State Manager

is immediately confirmed.

meaningless signals

on the wake-up reason.

wake-up indication from the bus driver

validation, again by an extra callout function.

*Rationale:* Avoiding wake-up because of erroneous signals (e.g. spikes). If a wake-up

**4.1.1.1.2.13 [SRS\_ModeMgm\_09126] An API for querying the** 

**wake-up reason shall be provided**

*Description:* The ECU State Manager shall provide an API for querying the wake-up event causing the last ECU wake-up.

*Use Case:* At initialization, application needs to perform different treatments depending

receiving a

channel

only if the

wake-up

wake-up

19 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.1.1.1.2.14 [SRS\_ModeMgm\_09274] The ECU State Manager shall** 

*Description:* The ECU State Manager shall provide a service for the retrieval of the selected reset modality to the application. *Rationale:* The application might need to check if the appropriate shutdown target is

**4.1.1.1.2.15 [SRS\_ModeMgm\_09101] An API to query the reset** 

*Description:* The ECU State Manager shall provide an API to query the reason of the last

*Rationale:* This feature is needed for setting up different startup scenarios depending if the reset was intentional or unintentional.

**4.1.1.1.2.16 [SRS\_ModeMgm\_09276] The ECU State Manager shall** 

**provide a service allowing the selection of the boot target**

**reason shall be provided**

**modality**

selected

reset.

*Use Case:* Reset loop detection.

⌋(RS\_BRF\_01056,RS\_BRF\_01448)

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01056,RS\_BRF\_01448)

⌋(RS\_BRF\_01056,RS\_BRF\_01448)

**provide a service for the retrieval of the selected reset** 

20 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* The ECU State Manager shall provide a service to the application allowing

*Rationale:* The application might need to initiate a reset and make the system branch

the selection of the boot target.

into the bootloader.

**4.1.1.1.2.17 [SRS\_ModeMgm\_09275] The ECU State Manager shall** 

**4.1.1.1.2.18 [SRS\_ModeMgm\_09127] The ECU State Manager shall** 

**4.1.1.1.2.19 [SRS\_ModeMgm\_09116] Requesting and releasing the** 

**de-initialize Basic Software modules where appropriate** 

*Description:* The ECU State Manager shall provide a service for querying the time of

*Rationale:* The application might need to track the reset time for diagnostic purposes.

*Description:* The ECU State Manager shall de-initialize Basic Software modules where appropriate during the shutdown process.

previous resets to the application.

**during the shutdown process**

**RUN state shall be provided**

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* --

*Supporting Material:* --

⌋( RS\_BRF\_01056,RS\_BRF\_01448)

*Rationale:* Coordinated ECU shutdown.

*Dependencies:* [SRS\_ModeMgm\_09147]

⌋(RS\_BRF\_01096,RS\_BRF\_01448)

**provide a service for querying the time of previous resets**

21 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Type:* valid

*Supporting Material:* --

**4.1.2 Fixed**

SHUTDOWN).

22 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

<sup>1</sup> This mechanism is intended to wake-up the ECU after a certain time-period automatically, if no other wake-up reasons have occurred, in order to transfer the ECU into another sleep mode, which may be

*Description:* The ECU State Manager shall provide services to request and release the

*Use Case:* A wake-up event (e.g. door contact) related with a preheating functionality of

*Dependencies:* [SRS\_ModeMgm\_09115] Evaluate condition to stay in the RUN state.

**Please note that the Specification of ECU State Manager with fixed state** 

The ECU State Manager Fixed is a variant of the EcuM which has a fixed set of states: OFF, RUN, SLEEP and transient states: STARTUP, WAKEUP,

is responsible for the initialization and de-initialization of all basic software

cooperates with the so-called Resource Managers (e.g. the Communication

.

application context, which cannot be standardized. Therefore the ECU State Manager needs to get "user-requests" from application perspective to be aware of the current situation. It is recommended that independent applications (SWCs), having independent RUN state needs, shall control their "user request" by usage of the provided interface of the ECU State

the catalytic exhaust system occurs on the ECU which covers and controls this feature by software. With this wake-up event, a request to enter the RUN state on this ECU shall be established at the ECU State Manager. As soon as the preheating is finished, the preheating functionality shall release its

components on this ECU are requesting to stay in the RUN state, the ECU

demand to stay in the RUN state. If no other application software

State Manager will further proceed with the shutdown process.

*Rationale:* The decision to hold an ECU in the RUN state is always related to the

RUN state.

Manager.

<span id="page-21-0"></span>⌋(RS\_BRF\_01096,RS\_BRF\_01488,RS\_BRF\_01448)

**machine is not part of this Release anymore.**

modules, including OS and RTE;

Time triggered increased inoperation<sup>1</sup>

related to further decreased capabilities and power-consumption.

Manager) to shut down the ECU when needed;

In detail, the ECU State Manager Fixed:

**4.1.2.1 Functional Requirements**

**4.1.2.1.1 Configuration (EcuM Fixed)**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01152,RS\_BRF\_01448)

⌈

⌈

23 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.1.2.1.1.1[SRS\_ModeMgm\_09120] Configuration of initialization** 

*Description:* The Basic Software modules with their initialization routines and their

*Rationale:* The ECU State Manager shall have knowledge about the initialization-

demands of the Basic Software modules. *Use Case:* System A requires the initialization of the watchdog driver as soon as

driver), e.g. Display driver, into the startup sequence.

**4.1.2.1.1.2[SRS\_ModeMgm\_09147] Configuration of de-initialization** 

*Description:* The Basic Software modules with their de-initialization routines and their de-

*Rationale:* The ECU State Manager shall have knowledge about the de-initialization-

initialization demands of the Basic Software modules.

**process of Basic Software modules shall be provided**

initialization order shall be pre-compile time configurable attributes of the

relationships. However, it shall be possible to adapt the concrete deinitialization process of the ECU State Manager to the project specific de-

routines from Basic Software modules and their predecessors and successor

ECU State Manager.

⌋(RS\_BRF\_01096,RS\_BRF\_01152,RS\_BRF\_01448)

ECU State Manager.

**process of Basic Software modules shall be available**

initialization order shall be pre-compile time configurable attributes of the

process of the ECU State Manager to the project specific initialization

possible to monitor the system startup whereas in system B the watchdog driver shall be initialized last, in order to avoid resets based on long lasting hardware initializations. Integration of supplier specific driver (complex

routines from Basic Software modules and their predecessors and successor relationships. However, it shall be possible to adapt the concrete initialization

**4.1.2.1.1.3[SRS\_ModeMgm\_09146] Configuration of time triggered** 

**4.1.2.1.2.1[SRS\_ModeMgm\_09001] The number and names of main** 

*Description:* The number and names of main states and the transitions between main

**4.1.2.1.2.2 [SRS\_ModeMgm\_09173] A Run State shall have a** 

states shall be standardized.

**minimum duration**

**states and the transitions between main states shall be** 

inoperation at pre compile time. This feature shall stay of course disabled if the time triggered increased inoperation is not supported by the hardware (the wake-up/sleep capability and several sleep modes should be available

**increased inoperation shall be provided**

*Description:* It shall be possible to enable or disable the time triggered increased

on the ECU; see SRS\_ModeMgm\_09118 *Rationale:* Making this feature configurable will save resources on ECUs which do not

need it.

**standardized.**

*Rationale:* The state machine is standardized. *Use Case:* Relocatability of software components.

**4.1.2.1.2 Normal Operation (EcuM Fixed)**

*Dependencies:* [SRS\_ModeMgm\_09119] ,[SRS\_ModeMgm\_09118]

⌈

⌈

⌈

*Type:* valid

*Use Case:* valid

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

*Supporting Material:* --

⌋(RS\_BRF\_01448)

24 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Supporting Material:* --

⌋(RS\_BRF\_01096,RS\_BRF\_01448)

⌋(RS\_BRF\_1096,RS\_BRF\_01448)

⌈

⌈

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

25 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* After entering the Run state, the ECU State Manager shall maintain this

*Rationale:* The ECU State Manager has to stay in Run state for a period of time in order

**4.1.2.1.2.3[SRS\_ModeMgm\_09114] Starting/invoking the shutdown** 

*Description:* After the release of the last request for RUN state OR if the BSW forces the

*Rationale:* The ECU State Manager is the BSW module controlling the states of the

Defined responsibility to initiate the shutdown process.

**4.1.2.1.2.4[SRS\_ModeMgm\_09113] Initialization of Basic Software** 

*Description:* The ECU State Manager shall initialize the Basic Software modules. When

*Rationale:* Organize the initialization process of the BSW modules and give SWCs the

possibility to request the RUN state. *Use Case:* Defined initialization process of the basic software architecture.

state shall be configurable.

*Dependencies:* [SRS\_ModeMgm\_09113] ,[SRS\_ModeMgm\_09114]

**process shall be provided**

invoke the shutdown process.

*Dependencies:* [SRS\_ModeMgm\_09072] ,[SRS\_ModeMgm\_09173]

**modules shall be done**

*Dependencies:* [SRS\_ModeMgm\_09120], [SRS\_ModeMgm\_09173]

transitions.

RUN themselves

state for a minimum amount of time. The minimum duration to stay in Run

to avoid immediate shutdown and to give users the chance/time to request

shutdown, the ECU State Manager shall leave the RUN state and start /

ECU. Therefore the ECU State Manager is responsible to initiate the state

the init process has finished, the RUN state shall be entered. Nevertheless, the ECU State Manager is not responsible for the initialization of the application software components; this responsibility lies with the RTE.

**4.1.2.1.2.5[SRS\_ModeMgm\_09009] The ECU State Manager shall** 

**code at each transition between ECU states**

*Description:* The ECU State Manager shall provide the ability to execute external,

*Use Case:* Launching initialization/de-initialization routines when entering/leaving the

**4.1.2.1.2.6[SRS\_ModeMgm\_09118] The ECU State Manager shall** 

*Description:* The ECU State Manager shall provide a mechanism to enter a step by step

several sleep modes are available on the ECU.

*Rationale:* If the ECU provides a set of different sleep modes, it should be possible to

*Use Case:* If the car is left for a longer time – e.g. 3 days typically – more and more

while no user-requests are detected on this unit.

It shall be a configurable feature of the ECU State Manager

define a time-triggered sequence to change the sleep modes without additional interaction from outside of the ECU. It is assumed that the different sleep modes represent a different level of low-power consumption. The change of sleep mode should lead into a step by step decreasing power-consumption of the ECU, while the ECU is not needed in the system.

systems are shut off to save energy. The saving effect can be increased by shutting off more and more resources of the ECU itself: PLLs, clocks,

sensors, etc. The aliveness of a comfort-body unit (ECU), for example, is not needed the whole time, because the user doesn't place any requests on the functionality of this unit (e.g. pressing a button) while the system is running.

consumption by entering a given sleep mode. Further it goes down in powerconsumption by using the time triggered increased inoperation mechanism,

After a (configurable) period of time this unit could reduce its power

Build up a system strategy with shortened startup, if the system was in usage immediately before. The longer the system is not in usage, the power-

consumption is reduced by means of the time triggered increased inoperation, but as a consequence also the time for startup increases.

**provide a mechanism to enter a step by step decreasing** 

decreasing power mode (sleep modes), based on timeouts. This mechanism can only be available if the wake-up/sleep capability is available on the ECU;

⌈

⌈

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Supporting Material:* --

⌋(RS\_BRF\_01184,RS\_BRF\_01448)

states.

RUN state.

**power mode**

*Rationale:* Basic Functionality.

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

**provide the ability to execute external, statically-configured** 

This will be likely implemented by a callback when entering/leaving ECU

statically-configured code at each transition between ECU states.

26 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Dependencies:* [SRS\_ModeMgm\_09119] ,[SRS\_ModeMgm\_09146]

**4.1.2.1.2.7 [SRS\_ModeMgm\_09115] The ECU State Manager shall** 

*Description:* The ECU State Manager shall include a mechanism to evaluate the

*Rationale:* The ECU State Manager is responsible for managing the ECU states.

*Dependencies:* [SRS\_ModeMgm\_09116] Requesting and releasing the RUN state.

**SW-Components shall be supported**

*Description:* When leaving the RUN state, the ECU State Manager shall provide a

subsequent de-initialization of BSW.

*Use Case:* A digital filter algorithm that does not have the knowledge when its

shutdown.

**state**

*Dependencies:* [SRS\_ModeMgm\_09001], [SRS\_ModeMgm\_09116],

*Rationale:* This state will be requested by SWCs needing shutdown synchronization to

resources is decreased (i.e. Stop of RTE; Stop of OS).

[SRS\_ModeMgm\_09165], [SRS\_ModeMgm\_09166]

**4.1.2.1.2.9[SRS\_ModeMgm\_09165] The ECU State Manager shall** 

**4.1.2.1.2.8[SRS\_ModeMgm\_09164] Shutdown synchronization for** 

**the RUN state**

components.

application on the ECU.

⌈

⌈

⌈

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Supporting Material:* --

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

**include a mechanism to evaluate the condition to stay in** 

condition to stay in the RUN state, derived from current demands of the

Therefore, it is necessary to evaluate the condition to stay in the RUN state, which has to be in relationship with the needs of the application software

synchronization point for SWCs shutdown by defining a POST-RUN state. In

this state, BSW and the underlying hardware are still fully functional.

perform shutdown activities that are required before their access to

functionality is needed but needs to perform activities to prepare for

**provide services to request and release the POST-RUN** 

This state can only be entered when all users have released their RUN request. It is expected that the users release their POST-RUN request after finalization of their shutdown preparation activities, thus allowing the

27 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

⌈

⌈

⌋(RS\_BRF\_01488,RS\_BRF\_01448)

28 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* The ECU State Manager shall provide services to request and release the

*Rationale:* The decision to hold an ECU in the POST-RUN state is always related to the

**4.1.2.1.2.10 [SRS\_ModeMgm\_09166] The ECU State Manager shall evaluate the condition to stay in the POST-RUN state**

**4.1.2.1.2.11 [SRS\_ModeMgm\_09145] Wake-sleep operation shall** 

condition to stay in the POST-RUN state, derived from current demands of

Therefore, it is necessary to evaluate the condition to stay in the POST-RUN state, which has to be in relationship with the needs of the application

*Description:* The ECU State Manager shall include a mechanism to evaluate the

*Rationale:* The ECU State Manager is responsible for managing the ECU states.

the application on the ECU.

software components.

**be supported**

*Dependencies:* [SRS\_ModeMgm\_09164] ,[SRS\_ModeMgm\_09116], [SRS\_ModeMgm\_09165]

application context, which cannot be standardized. Therefore the ECU State Manager needs to get "user-requests" from application perspective to be aware of the current situation. It is recommended that independent applications (SWCs), having independent POST-RUN state needs, shall control their "user request" by usage of the provided interface of the ECU

POST-RUN state.

State Manager.

*Dependencies:* [SRS\_ModeMgm\_09164],[SRS\_ModeMgm\_09166]

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

**4.1.3 Flex**

⌈

⌈

*Rationale:* Energy saving.

<span id="page-28-0"></span>⌋(RS\_BRF\_01104,RS\_BRF\_01184,RS\_BRF\_01448)

the BswM (Basic Software Mode Manager).

**4.1.3.1 Functional Requirements**

**4.1.3.1.1 Normal Operation (EcuM Flexible)**

starts.

*Dependencies:* [SRS\_ModeMgm\_09120]

⌋(RS\_BRF\_01096,RS\_BRF\_01448)

*Rationale:* Organize the initialization process of the BSW.

*Type:* valid

*Supporting Material:* --

*Description:* The ECU State Manager shall support a sequence consisting of:

the context of the ECU State Manager.

*Use Case:* A cyclic wake-up by a timer-event, which should only do a short check of

The ECU State Manager Flex is a variant of the EcuM which can control the ECUstates in a very flexible way (partial run of BSW and Applications). This provides the basis to implement project specific energy saving strategies. To do so, it make use of

> **4.1.3.1.1.1[SRS\_ModeMgm\_09234] The EcuM shall handle the initialization of Basic Software modules**

*Description:* The EcuM handles initialization until the mode management by the BswM

*Use Case:* Defined initialization process of the basic software architecture.

o execution of limited jobs (see use case)

without OS context. This behaviour will be called "wake-sleep operation" in

system wake-up conditions of non wakeable-sources (standard IO-ports) or

execute a cyclic alive-feedback to customer, like i.e. a blinking LED.

o partial startup

o quick shutdown

29 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**two targets for shutting down the ECU**

**4.1.3.1.1.2[SRS\_ModeMgm\_09235] The ECU State Manager shall offer** 

*Description:* The ECU State Manager shall offer at least the following targets for shutting

*Rationale:* Allow trade off between energy consumption and time to wake-up/startup the

**4.1.3.1.2.1[SRS\_ModeMgm\_09185] A persistent Alarm Clock used by** 

time and remains "active" even during sleep and allows for wakeup services to be requested based on a future time to guarantee the ECU is in a RUN

shall be persistent while the ECU is in any sleep mode and still connected to

The default target shall be defined by configuration. There shall be an

down the ECU: Power Off ECU Reset

ECU.

⌋(RS\_BRF\_1096,RS\_BRF\_01488,RS\_BRF\_01448)

*Use Case:* valid shutdown after error,

interface to change the target.

valid shutdown for flashing

**local SW-Cs shall be provided**

state if requested by a local SW-C.

of only external I/O events.

Covered feature request:

**the ECU is powered**

a power supply.

*Description:* The ECU State Manager shall provide a persistent alarm clock that tracks

*Rationale:* Allow internal wakeup requests based on time to leave a sleep state instead

*Supporting Material:* Persistence does not mean non volatile during a powerless phase, but it

o RS\_BRF\_00196 (Alarm Clock)

**4.1.3.1.2.2[SRS\_ModeMgm\_09186] Alarm Clock shall be active while** 

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

**4.1.3.1.2 Alarm Clock**

*Type:* Valid

*Use Case:* --

⌋(RS\_BRF\_01448)

*Dependencies:* SRS\_ModeMgm\_09186

⌈

⌈

30 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

Each (re-) connect to a power supply shall reset the internal time to Zero, cancel all former active alarms and restart the time counting immediately.

up the ECU. The SW-Cs are responsible to arm the alarm clock while they

up the ECU. The SW-Cs are responsible to arm the alarm clock while they

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01448)

⌋(RS\_BRF\_01448)

⌋(RS\_BRF\_01448)

⌈

⌈

⌈

phase.

**clock shall be canceled**

**clock shall be canceled**

clock shall be canceled.

are executed.

are executed.

*Description:* The used time base shall count time while the ECU is powered.

*Rationale:* It is whether possible to estimate passed time while the ECU has been not powered nor to initiate any action in this case.

*Supporting Material:* It is not necessary to keep armed alarms in memory during a powerless

**4.1.3.1.2.3[SRS\_ModeMgm\_09187] In Case of wakeup, all the alarm** 

**4.1.3.1.2.4[SRS\_ModeMgm\_09188] In Case of startup, all the alarm** 

*Description:* When the ECU is going through a power on reset, all alarms of the alarm

*Rationale:* This avoids undesired behavior in case of unexpected events which wakes

*Description:* When the ECU is waking up, all alarms of the alarm clock shall be canceled. *Rationale:* This avoids undesired behavior in case of unexpected events which wakes

31 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**the earliest expiring alarm only**

**4.1.3.1.2.5[SRS\_ModeMgm\_09189] Consecutive requests shall honor** 

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01448)

⌋(RS\_BRF\_01448)

⌋(RS\_BRF\_01448)

⌈

⌈

⌈

*Description:* Consecutive requests shall honor the earliest expiring alarm only.

**time resolution of seconds**

RUN mode (POSTRUN).

**with a resolution of seconds**

*Rationale:* The SW-Cs shall be able to set an alarm

*Rationale:* The SW-Cs shall be able to set an alarm

**allow setting the clock**

are executed.

*Rationale:* This avoids undesired behavior in case of unexpected events which wakes

**4.1.3.1.2.6[SRS\_ModeMgm\_09190] The alarm clock service shall** 

*Description:* The alarm clock service shall allow setting an alarm relative to the current

**4.1.3.1.2.7[SRS\_ModeMgm\_09199] The alarm clock service shall** 

while the ECU is leaving the RUN mode (POSTRUN).

**4.1.3.1.2.8 [SRS\_ModeMgm\_09194] The alarm clock service shall** 

*Description:* The alarm clock service shall allow setting an alarm absolute by using an

up the ECU. The SW-Cs are responsible to arm the alarm clock while they

**allow setting an alarm relative to the current time using a** 

time using a time resolution of seconds. There is no access restriction except that is allowed only to use this interface while the ECU is leaving the

**allow setting an alarm absolute by using an absolute time**

absolute time (but relative to start of the timer) with a resolution of seconds. There is no access restriction except that is allowed only to use this interface

32 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01448)

**4.1.3.1.3 Multi Core**

*Type:* valid

*Dependencies:* --

**cores**

*Use Case:* Core specific hardware initialisation

⌋(RS\_BRF\_01160,RS\_BRF\_00206,RS\_BRF\_01448)

further cores.

*Supporting Material:* AUTOSAR Specification of Multi-Core OS Architecture

⌋(RS\_BRF\_01448)

⌈

⌈

33 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* There shall be one instance of the function EcuM\_Init that distinguishes

*Rationale:* The "InitSequence 1" can be core specific. The philosophy of the Multi-Core

*Description:* The alarm clock service shall allow setting the clock. There is no access

**4.1.3.1.2.9[SRS\_ModeMgm\_09277] The ECU State Manager shall** 

application which shall allow the retrieval of clock values

**4.1.3.1.3.1 [SRS\_ModeMgm\_09236] There shall be one instance of the** 

**function EcuM\_Init that distinguishes between the different** 

between the different cores by means of the OS service "GetCoreID".

architecture is to have one binary file, hence "EcuM\_Init" exists only once.

One core starts the other cores while the other cores do not start

**provide an alarm clock service which shall allow the** 

clocks (e.g. received by a GPS receiver). *Rationale:* The SW-Cs shall be able to synchronize the alarm clock with other time

**retrieval of clock values**

*Description:* The ECU State Manager shall provide an alarm clock service to the

*Rationale:* The application might need to read the current clock values.

sources.

restriction. This could be used to synchronize the alarm clock with any other

**4.1.3.1.3.2 [SRS\_ModeMgm\_09237] RTE\_Start shall be called on each** 

by the BswM on the main core through dedicated available actions.

be initialised yet. All the same, it is necessary to avoid a cross core propagation of the RTE, which would increase its complexity and make it

**4.1.3.1.3.3[SRS\_ModeMgm\_09238] State changes shall be ECU global**

existing states shall be reduced/avoided. (at least for R 4.0)

**4.1.3.1.3.4[SRS\_ModeMgm\_09239] To shutdown, ShutdownAllCores**

individual shutdown is not supportded by AUTOSAR R4.0

**shall be called on the master core after synchronizing all** 

make sure that any preparations for shutdown on application and basic software level are completed before calling "ShutdownAllCores". Core

*Description:* State changes shall be ECU global (all cores are switching into a validstate).

*Rationale:* The complexity and problems that would be introduced with multiple parallel

slave cores might request use of modules on the main core which may not

than on the main core, on which much more modules are running, each

Only the entire ECU changes into either "off", "fully functional" or "sleeping"

*Description:* RTE\_Start shall be called locally on each core by means of tasks triggered

much more than a "macro layer" as it now is. *Use Case:* Without coordination, start of RTE on slave cores could happen much earlier

requiring init time.

(halted or set to poll)

*Supporting Material:* AUTOSAR Specification of Multi-Core OS Architecture

⌋(RS\_BRF\_01160,RS\_BRF\_00206,RS\_BRF\_01448)

⌋( RS\_BRF\_01160,RS\_BRF\_00206,RS\_BRF\_01448)

**cores**

*Use Case:* Synchronized shutdown of the whole ECU

⌋(RS\_BRF\_01160,RS\_BRF\_00206,RS\_BRF\_01448)

*Supporting Material:* AUTOSAR Specification of Multi-Core OS Architecture

*Supporting Material:* AUTOSAR Specification of Multi-Core OS Architecture

*Rationale:* It is necessary to coordinate the RTE starts on the cores, as the RTEs on the

**core.**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Use Case:* Every state change

⌈

⌈

⌈

34 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* To go Down (Shutdown the ECU) , ShutdownAllCores shall be called on the master core after synchronizing all cores *Rationale:* It is in the responsibility of the application developer/system integrator to

**4.1.3.1.3.5[SRS\_ModeMgm\_09254] Validation and handling of a** 

*Description:* Validation and handling of a wakeup event shall be done locally on the core where the wakeup is assigned per configuration. *Rationale:* Each wakeup event is configured exactly in the EcuM instance of one

*Use Case:* Wakeup of a core and validation of wakeup event in a multicore architecture.

specific core. The wakeup handling, including its validation, shall be done

**wakeup event shall be done locally**

locally on that core.

*Supporting Material:* Concept EnhancedBSWAllocation

⌈

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01104,RS\_BRF\_01448)

35 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

<span id="page-35-0"></span>**4.2 Watchdog Manager**

<span id="page-35-1"></span>**4.2.1 Functional Overview**

(logical program flow monitoring).

triggering the watchdog hardware.

functions).

<span id="page-35-2"></span>Manager SWS specification [\[3\].](#page-79-2)

**4.2.2.1 Initialization**

⌈

**4.2.2 Functional Requirements**

**initialization service**

behaviour and aliveness.

handled by the Watchdog Interface.

36 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.2.2.1.1 [SRS\_ModeMgm\_09107] The Watchdog Manager shall provide an** 

The Watchdog Manager is a basic software module of the standardized basic software architecture of AUTOSAR (service layer). It is intended to supervise the reliability of application execution with respect to timing constraints (temporal program flow monitoring) and with respect to the correct sequence of execution

Derived from the layered architecture approach, a decoupling between application timing constraints and watchdog hardware timing constraints becomes possible. Based on this decoupling the Watchdog Manager provides temporal program flow monitoring (alive-supervision) of several independent applications as well as logical program flow monitoring (the supervision of the correct execution order) while

- Supervision of multiple individual applications located on the ECU, having independent timing constraints and requiring a special supervision of runtime

- Logical supervision of safety-related tasks and periodic functions (main

- Possibility to switch off supervision of individual applications, without violating

- Triggering of internal or external, standard or window, watchdog, via a watchdog driver. The access to the internal or external watchdog will be

- Selection of the watchdog mode (Off Mode, Slow Mode, Fast Mode)

Much more details about these functionalities can be found in the Watchdog

- Fault-reaction mechanism for each independent supervised entity.

the watchdog triggering (e.g. for inhibited applications).

depending on the ECU state and the hardware capabilities.

The following features are provided by the Watchdog Manager:

This service allows the selection of one of the statically configured Watchdog

whether the Watchdog Manager initialization service and the Watchdog Manager mode selection service allow the disabling of the watchdog or not.

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Rationale:* Basic functionality.

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

**of watchdog**

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

**4.2.2.2 Normal Operation**

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01464,RS\_BRF\_01448)

⌈

⌈

⌈

*Description:* The Watchdog Manager shall provide an initialization service.

**4.2.2.1.2 [SRS\_ModeMgm\_09109] It shall be possible to prohibit the disabling** 

*Description:* It shall be possible to configure, by means of a pre-processor switch,

*Rationale:* Avoid the presence of code sequences in a safety relevant ECU that disable

**4.2.2.2.1 [SRS\_ModeMgm\_09112] The Watchdog Manager shall cyclically check** 

*Rationale:* This requirement is needed by AUTOSAR Software Components requiring a special supervision of runtime behavior and aliveness.

supervised entities, in order to detect aliveness of application.

*Description:* The Watchdog Manager shall cyclically check the periodicity of the

Manager modes.

the watchdog. *Use Case:* Usage within safety relevant systems.

**the periodicity of the supervised entities**

37 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.2.2.2.2 [SRS\_ModeMgm\_09221] The Watchdog Manager shall check the correct sequence of code execution in supervised entities**

*Description:* The Watchdog Manager shall check the correct sequence of code execution

*Use Case:* SW-Cs and BSW modules call logical program flow monitoring in order to

detect the deviation from the correct execution sequence.

in supervised entities.

*Rationale:* To enable to detect if a program runs in an incorrect sequence.

**4.2.2.2.3 [SRS\_ModeMgm\_09125] The Watchdog Manager shall provide a** 

monitoring for the given entity.

⌋(RS\_BRF\_00131,RS\_BRF\_01464,RS\_BRF\_01448)

execution.

⌋( RS\_BRF\_00131,RS\_BRF\_01464,RS\_BRF\_01448)

**indication of failed temporal monitoring**

*Dependencies:* This could also be done via the service in SRS\_ModeMgm\_09222

**4.2.2.2.4 [SRS\_ModeMgm\_09222] The Watchdog Manager shall provide a service allowing the Update logical program flow monitoring**

supervision of execution sequence.

*Description:* The Watchdog Manager shall provide a service allowing SW-Cs and BSW

*Rationale:* This requirement is needed by SW-Cs and BSW modules requiring a special

**service allowing the Update temporal program flow monitoring**

*Description:* The Watchdog Manager shall provide a service allowing supervised entities

*Rationale:* This requirement is needed by AUTOSAR Software Components requiring a special supervision of runtime behavior and aliveness

to forward an alive indication, thus updating the temporal program flow

modules to indicate that they have reached a checkpoint in their code

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

⌋(RS\_BRF\_00131,RS\_BRF\_01448)

38 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.2.2.2.5 [SRS\_ModeMgm\_09160] The Watchdog Manager shall provide the** 

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

⌈

⌈

39 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* The Watchdog Manager shall be able to notify the application when the

*Rationale:* This gives the opportunity to establish some fault-reactions by software

**4.2.2.2.6 [SRS\_ModeMgm\_09225] The Watchdog Manager shall provide the** 

*Description:* The Watchdog Manager shall be able to notify the application when the

*Rationale:* This gives the opportunity to establish some fault-reactions by software

Event Manager).

**indication of failed logical monitoring**

application.

Event Manager).

*Dependencies:* [SRS\_ModeMgm\_09221] Logical program flow monitoring

**4.2.2.2.7 [SRS\_ModeMgm\_09161] The Watchdog Manager shall reset the** 

**triggering condition in the Watchdog Driver in Case of temporal failure**

*Dependencies:* [SRS\_ModeMgm\_09112]

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

monitoring of a supervised entity by temporal program flow monitoring fails. This information shall be forwarded through the RTE in order to allow fault reaction by software. In this case, the information about which supervised

before a watchdog-reset occurs (fault recovery/reporting to the Diagnostic

monitoring of a supervised entity by logical program flow monitoring fails. This information shall be forwarded through the RTE in order to allow fault reaction by software. In this case, the information about which supervised entity ID and which check point has failed shall also be made available to the

before a watchdog-reset occurs (fault recovery/reporting to the Diagnostic

entity has failed shall also be made available to the application.

*Description:* The Watchdog Manager shall reset via the Watchdog Interface the triggering

*Rationale:* This means the monitoring failure is now considered unrecoverable. Then, a

any software recovery possibility).

watchdog reset is the only solution.

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset.

**4.2.2.2.8 [SRS\_ModeMgm\_09226] The Watchdog Manager shall reset reset the** 

*Description:* The Watchdog Manager shall reset via the Watchdog Interface the triggering

*Rationale:* This means the monitoring failure is now considered unrecoverable. Then, a

execution sequence fails.

SRS\_ModeMgm\_09161.

⌋(RS\_BRF\_00131,RS\_BRF\_01464,RS\_BRF\_01448)

**immediately reset the MCU**

watchdog reset is the only solution.

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset. *Supporting Material:* It shall not be possible to configure a number of times similar to

**4.2.2.2.9 [SRS\_ModeMgm\_09169] The Watchdog Manager shall be able to** 

**triggering condition in the Watchdog Driver in Case of logical program** 

condition in the Watchdog Driver (to the value 0) if the monitoring of the

condition in the Watchdog Driver (to the value 0) if the temporal monitoring of a given supervised entity fails continuously during a configurable amount of time (this amount of time can be set to 0 by configuration, thus excluding

*Type:* valid

*Use Case:* --

*Supporting Material:* --

⌈

⌈

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

**flow violation**

*Type:* Valid

*Use Case:* --

40 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* The Watchdog Manager shall be able to immediately reset the MCU when a

*Rationale:* When the Watchdog Manager has detected an unrecoverable fault it will

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset.

**4.2.2.2.10 [SRS\_ModeMgm\_09162] The Watchdog Manager shall be able to** 

*Description:* The Watchdog Manager shall be able to notify the software (BSW and SW-

configurable.

SRS\_ModeMgm\_09162).

be a configurable feature.

⌋(RS\_BRF\_00131,RS\_BRF\_02168,RS\_BRF\_01464,RS\_BRF\_01448)

**notify the software of an upcoming watchdog reset**

*Rationale:* Some applications need to perform some activity before a reset.

*Dependencies:* [SRS\_ModeMgm\_09163] Delay before provoking a watchdog reset.

**4.2.2.2.11 [SRS\_ModeMgm\_09163] It shall be possible to configure a delay** 

*Description:* It shall be possible to configure a delay between the moment the decision

*Rationale:* Giving the time to the whole software to prepare properly to the upcoming

actually resets the triggering condition.

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset

imminent reset.

*Use Case:* Storing of persistent data in the NV-RAM.

**before provoking a watchdog reset**

reset.

temporal or logical program flow monitoring failure is detected, without waiting for the hardware watchdog to expire. This feature shall be

If this feature is enabled, no notification will be sent to the application (see

simply reset the triggering condition of the watchdog(s). A reset will only occur when the first watchdog expires. In some use cases it is necessary to reset the ECU as soon as the unrecoverable fault has been detected. In these cases the WdgM shall perform a reset as soon as possible. This shall

C) when the decision to reset the triggering condition has been taken due to a temporal or logical program flow monitoring failure. This information shall be forwarded through the RTE in order to allow software preparing to the

has been taken to reset the triggering condition due to a temporal or logical program flow monitoring failure and the moment the Watchdog Manager

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Supporting Material:* --

*Type:* valid

*Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

⌈

⌈

41 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.2.2.2.12 [SRS\_ModeMgm\_09143] The Watchdog Manager shall set the** 

*Description:* The Watchdog Manager set the triggering condition in the Watchdog Driver also when no monitoring is active/necessary.

*Use Case:* There are no supervised entities or for all supervised entities monitoring is

**4.2.2.2.13 [SRS\_ModeMgm\_09231] The Watchdog Manager shall periodically set the triggering condition in the Watchdog Driver as long as the** 

*Description:* The Watchdog Manager shall periodically set the triggering condition in the

*Use Case:* The Watchdog Manager sets the triggering condition to a configured value.

watchdog from expiring.

Watchdog Driver (via the Watchdog Interface) as long as the monitoring of the supervised entities has not failed, thus preventing the hardware

decrements the triggering condition. If the triggering condition reaches zero,

The Watchdog Driver triggers the hardware watchdog cyclically and

the Watchdog Driver stops triggering the hardware watchdog. If the Watchdog Manager periodically sets the triggering condition, the hardware watchdog will never expire. Even if the Watchdog Manager fails, it will also

fail to set the triggering condition, and thus cause a watchdog reset.

**triggering condition during inactive monitoring**

*Rationale:* Prevent unintended watchdog resets.

switched off.

⌈

⌈

⌈

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

**monitoring has not failed**

*Rationale:* Basic functionality.

⌋(RS\_BRF\_00131,RS\_BRF\_01448)

42 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.2.2.2.14 [SRS\_ModeMgm\_09110] The watchdog Manager shall provide a service interface, to select a mode of the Watchdog Manager**

*Description:* The watchdog Manager shall provide a service interface, to select a mode of

*Rationale:* The watchdog triggering will be provided by three modes of the watchdog

*Use Case:* Appropriate modes of the watchdog are typically related to the current state

slow to fast, when initialization phase is finished.

**4.2.2.2.15 [SRS\_ModeMgm\_09028] The Watchdog Manager shall support** 

*Description:* The Watchdog Manager shall support multiple watchdog instances. *Rationale:* There are ECUs including both an internal and an external watchdog for

**4.2.2.2.16 [SRS\_ModeMgm\_09233] The Watchdog Manager shall support** 

*Description:* The Watchdog Manager shall support independent triggering condition

*Rationale:* If multiple watchdog instances exist on one platform (e.g. internal and

*Dependencies:* [SRS\_ModeMgm\_09028] Support multiple watchdog instances

**independent triggering condition values for each watchdog instance**

values for each watchdog instance under its control.

to be adapted to the different cycles in the Watchdog Drivers.

*Use Case:* Due to the usage of the same clock, the internal watchdog doesn't recognize

the "hang-up" of a system. To achieve a higher robustness an external

external watchdog) it's very likely, that these watchdogs will come up with different timing constraints. Thus, the values of the triggering condition need

monitoring the system.

watchdog is used too.

*Use Case:* HW-platform with internal and external watchdog

the Watchdog Manager. Each mode corresponds to a watchdog driver

driver (off, slow, fast), which will be related to the length of the time-period before the watchdog expires (no expiration, short time-period and long timeperiod). The decision about which mode is necessary could not be done internally by the Watchdog Manager. Therefore, the Watchdog Manager provides an interface to perform the watchdog driver mode selection.

of the ECU. The ECU State Manager could forward a mode-selection from

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

⌈

⌈

mode.

⌋( RS\_BRF\_01056,RS\_BRF\_01464,RS\_BRF\_01448)

**multiple watchdog instances**

⌋(RS\_BRF\_01464,RS\_BRF\_01296,RS\_BRF\_01448)

43 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.2.2.2.17 [SRS\_ModeMgm\_09232] The Watchdog Manager shall provide a** 

*Description:* The Watchdog Manager shall provide a service that can be used to cause a

*Rationale:* DCM needs to cause a watchdog reset when it switches between application

watchdog reset independent of the monitoring states of supervised entities.

configurable at pre-compile time. The usage of additional configuration

**service to cause a watchdog reset**

and boot loader mode.

**4.2.2.3.1 [SRS\_ModeMgm\_09106] The list of entities supervised by the** 

*Description:* The list of entities supervised by the Watchdog Manager shall be

**4.2.2.3.2 [SRS\_ModeMgm\_09220] It shall be possible to configure all the** 

classes is not restricted

**Watchdog Manager shall be configurable at pre-compile time**

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**4.2.2.3 Configuration**

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Rationale:* Application supervising.

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

**transition relations**

sequence:

⌋(RS\_BRF\_00131,RS\_BRF\_01464,RS\_BRF\_01448)

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

44 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* It shall be possible to configure the transition relations for each supervised

*Rationale:* There are two possibilities to establish logical supervision of the execution

Both of the possibilities shall be supported.

entity and global transitions between supervised entities.

 One global transition relation for the whole ECU One transition relation for each supervised entity.

**4.2.2.3.3 [SRS\_ModeMgm\_09158] The Watchdog Manager shall support Post** 

*Description:* The Watchdog Manager shall support several mode dependent selectable

*Use Case:* - Schedule table switch between STARTUP II and RUN states (see ECU

**4.2.2.3.4 [SRS\_ModeMgm\_09223] The Watchdog Manager shall support Post** 

*Description:* The Watchdog Manager shall support several mode dependent selectable

*Use Case:* Schedule table switch between STARTUP II and RUN states (see ECU

*Rationale:* Adapting logical program flow monitoring to the current schedule.

State Manager SWS).

**temporal or program flow monitoring to DEM**

**build time and mode dependent selectable configuration of transition** 

supervised entity.

*Rationale:* Adapting temporal monitoring to the current schedule.

State Manager SWS).

supervised entity.

⌋(RS\_BRF\_01464,RS\_BRF\_01136,RS\_BRF\_01448)

**Watchdog Manager**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**relations**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-44-0"></span>**4.2.3 Fault Operation**

⌋(RS\_BRF\_01464,RS\_BRF\_01448)

⌈

⌈

⌈

**build time and mode dependent selectable configuration sets for the** 

at runtime (e.g. depending on the current scheduling table).

- Allowing a limp-home mode, having a totally different schedule.

configuration sets on one ECU. These configuration sets shall be post build time configurable and shall include the individual timing constraints of each

It shall also be possible to switch between these different configurations sets

configuration sets on one ECU. These configuration sets shall be post build

It shall also be possible to switch between these different configurations sets

time configurable and shall include the transition relations of each

Allowing a limp-home mode, having a totally different schedule.

at runtime (e.g. depending on the current scheduling table).

45 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.2.3.1.1 [SRS\_ModeMgm\_09159] The Watchdog Manager shall report failure of** 

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

,

*Rationale:* Error tracing, Diagnostics.

⌋( RS\_BRF\_01464,RS\_BRF\_01440,RS\_BRF\_01448)

*Description:* The Watchdog Manager shall report to DEM the failure of temporal or

program flow monitoring (When a failure is detected).

The report to DEM shall be a configurable option of the Watchdog Manager.

46 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

<span id="page-46-0"></span>**4.3 Communication Manager**

<span id="page-46-1"></span>**4.3.1 Functional Overview**

<span id="page-46-2"></span>Manager SWS specification [\[1\].](#page-79-3)

**4.3.2.1 Normal Operation**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01512,RS\_BRF\_01448)

⌈

**4.3.2 Functional Requirements**

47 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

The Communication Manager collects and coordinates the communication access

- Simplifying the usage of the communication protocol stack for the user. This includes the starting and stopping physical channel communication and a

- Temporarily disabling sending of messages to prevent the ECU from (actively)

- Controlling of more than one physical channels of an ECU by implementing a

- Requesting the appropriate communication state to the BusState Manager - Simplifying the resource management by allocating all resources necessary

In order to do so, the Communication Manager defines "communication modes", indicating if a given physical channel is available for the application and how

Much more details about these functionalities can be found in the Communication

**4.3.2.1.1 [SRS\_ModeMgm\_09078] The Communication Manager shall** 

*Description:* The Communication Manager shall coordinate multiple communication

description of the communication modes). *Rationale:* Main functionality of Communication Manager. A SW-C cannot know with

requests for multiple physical channels independently. The rule for

which other SW-C it will share an ECU in a particular configuration. Coordination of communication requests has to be provided by BSW.

coordination is that the highest requested communication mode is the target state of the physical channel (see SRS\_ModeMgm\_09083 for a brief

**coordinate multiple communication requests**

requests from communication requestors (users, see glossary).

The purpose of the Communication Manager is:

waking up the physical channel(s).

simplified network management handling.

state machine for every physical channel.

for the requested communication mode.

(send/receive; only receive, neither send nor receive).

**4.3.2.1.2 [SRS\_ModeMgm\_09246] The communication manager shall arbitrate** 

*Description:* The communication manager shall arbitrate and coordinate requests from users on physical channel and users on PNCs. *Rationale:* PNCs are virtual channel running on physical channels. More than one PNC

**4.3.2.1.3 [SRS\_ModeMgm\_09247] For each configured PNC an independent** 

*Description:* For each configured PNC an independent state machine shall be

*Rationale:* PNC must be able to be activated and deactivated independently of each

**4.3.2.1.4 [SRS\_ModeMgm\_09248] it shall be possible to distinguish between** 

*Description:* When a PNC is in full communication mode, there shall be substates

applciation or from an external PNC activator. *Rationale:* Decision whether to release a PNC or not depends on the origin of the

*Use Case:* A PNC is requested from the ECU local application, as long as this is true,

activation request and therefore it must be taken track of it.

only remain active as long as it is constantly requested.

**internal and external PNC activation requests**

*Use Case:* On a specific physical channel, three PNCs are mapped and each can have a different activation status at any given moment.

communication.

⌋(RS\_BRF\_01664,RS\_BRF\_01680,RS\_BRF\_01448)

**state machine shall be instantiated**

⌋(RS\_BRF\_01664,RS\_BRF\_01696,RS\_BRF\_01448)

the channel has an effect on the PNCs running on it. *Use Case:* A channel is used directly by a single use and indirectly by one or more PNC

**PNCs**

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01664,RS\_BRF\_01448)

⌈

⌈

⌈

**and coordinate requests from users on physical channel and users on** 

can be located on a single physical channel and the communication mode of

users. The channel remains in Full Comm as long as the channel user remains in Full Comm, even in the case all the PNC user have released their

instantiated, in order to keep track of the activation state of each PNC.

other, in the same way physical channels are independent of each other.

indicating whether the activation request is originating from the ECU local

the PNC shall not be deactivated. In case it is required from outside, it shall

48 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

49 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.3.2.1.5 [SRS\_ModeMgm\_00049] The Communication Manager shall initiate** 

*Description:* The Communication Manager controls the Network Management modules

*Rationale:* If the Network Management has set the communication system into sleep

**4.3.2.1.6 [SRS\_ModeMgm\_09080] Each physical channel shall be controlled by** 

*Description:* Each physical channel shall be controlled by an independent communication

*Rationale:* Possibility to have partial networks at physical channel level. Unnecessary physical channels shall not be activated.

**4.3.2.1.7 [SRS\_ModeMgm\_09081] The Communication Manager shall provide** 

*Description:* The Communication Manager shall provide an API allowing collecting

**an API allowing collecting communication requests**

communication requests.

*Rationale:* Means of interaction necessary

assigned to the physical channels according to the target communication

As soon as a user requests communication, the Communication Manager shall initiate the physical channel wake-up by switching the affected physical channel's NM to the AWAKE state (requesting communication for this

mode the Communication Manager shall wake it up again if at least one

Basic functionality, responsibility to initiate physical channel wake-up.

ECU/Application requires physical channel communication.

**the wake-up and keep awake physical channels** 

modes of these physical channels.

physical channel).

**an independent communication mode**

mode.

⌈

⌈

⌈

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01448)

*Dependencies:* [SRS\_ModeMgm\_09087]

⌋(RS\_BRF\_01104,RS\_BRF\_01448)

*Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**mode**

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* --

*Dependencies:* [SRS\_ModeMgm\_09149]

**communication mode**

⌋(RS\_BRF\_01056,RS\_BRF\_01448)

⌋(RS\_BRF\_01664,RS\_BRF\_01448)

⌈

⌈

⌈

⌋(RS\_BRF\_01056,RS\_BRF\_01448)

50 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Rationale:* One user may request more than one communication Channel

**4.3.2.1.10 [SRS\_ModeMgm\_09172] It shall be possible to evaluate the current** 

*Description:* If more than one channel is linked to one user request and the modes of the

**4.3.2.1.8 [SRS\_ModeMgm\_09083] The Communication Manager shall support** 

*Description:* The Communication Manager shall support Two communication modes for each physical channel. Theses modes are:

mode and no communication the "lowest" mode. *Rationale:* Full communication mode should be self explanatory, needed for normal

**4.3.2.1.9 [SRS\_ModeMgm\_09084] The Communication Manager shall provide** 

*Description:* The Communication Manager shall provide an API which allows application to query the current communication mode. *Rationale:* SW-Cs shall have the possibility to query the real mode because it is

**an API which allows application to query the current communication** 

unknown if and when a requested mode is reached. The querying of the requested mode is added for completeness (see SRS\_ModeMgm\_09149).

channels are different, the user shall get always the lowest mode indicated.

full communication (send & receive operations)

no communication (neither send nor receive operations)

The modes have an implicit order with full communication being the "highest"

**two communication modes for each physical channel**

operation of distributed functions.

*Dependencies:* [SRS\_ModeMgm\_09084] ,[SRS\_ModeMgm\_09149]

completeness.

changed.

would hinder performance.

**4.3.2.1.11 [SRS\_ModeMgm\_09149] The Communication Manager shall** 

**provide an API for querying the requested communication mode** 

*Description:* The Communication Manager shall provide an API which allows application to query the requested (target) communication mode.

*Dependencies:* [SRS\_ModeMgm\_09084] API for querying the current communication mode

unknown if and when a requested mode is reached (see

SRS\_ModeMgm\_09084). The querying of the requested mode is added for

*Rationale:* SW-Cs shall have the possibility to query the real mode because it is

**4.3.2.1.12 [SRS\_ModeMgm\_09085] The Communication Manager shall provide an indication of communication mode changes**

*Description:* The Communication Manager shall provide an indication in order to notify

*Rationale:* State changes shall be communicated to affected entities, constant polling

**4.3.2.1.13 [SRS\_ModeMgm\_09168] The Communication Manager shall support users that are connected to no physical channel**

application and DCM when the communication mode of the user has

*Supporting Material:* --

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01448)

⌋(RS\_BRF\_01448,RS\_BRF\_01056)

⌋(RS\_BRF\_01448)

⌈

⌈

⌈

51 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Supporting Material:* --

**channel**

⌈

⌋(RS\_BRF\_01672,RS\_BRF\_01448)

⌈

⌋(RS\_BRF\_01088,RS\_BRF\_01448)

52 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**communication mode limitation, independently for each physical** 

*Description:* The Communication Manager shall support users that are connected to no

*Rationale:* This requirement is necessary to support the AUTOSAR architecture. A SW-

**communication modes independently for each physical channel**

*Description:* It shall be possible to limit communication modes independently for each

until the limitation is revoked.

*Rationale:* This feature is mainly to be used under error conditions, in order to force communication capabilities limitations.

Forcing into no communication mode.

communication and Run shall be requested from EcuM.

If one or more SW-Cs request communication and are connected to the pseudo-channel for local communication, the channel state shall be Full

C description has to be independent of the mapping of SW-Cs to ECUs. Consequently, the service ports to the ComM have to be defined

physical channel. An API shall be provided to set the highest available mode. Limiting communication modes takes effect immediately:

 If the current mode of a physical channel exceeds the selected limit, the Communication Manager shall take action to set down the communication mode to such limit, as soon as possible. This mode reduction will propagate to all users linked to the affected physical

Requests for modes exceeding the selected limit are not satisfied

 Force ECU to sleep because it is assumed that this ECU keeps without reason, the physical channel awake or floods it with junk

Communication mode ordering is described in SRS\_ModeMgm\_09083. Passive wake-up shall always be possible, disregarding of the limitation.

independent of the mapping of the SW-Cs connections being ECU internal

physical channel.

or external.

*Dependencies:* [SRS\_ModeMgm\_09090] User-to-channel relationship.

**4.3.2.1.14 [SRS\_ModeMgm\_09071] It shall be possible to limit** 

channel.

*Use Case:* Prevention of physical channel wake-up.

messages. *Dependencies:* [SRS\_ModeMgm\_09083],[SRS\_ModeMgm\_09157]

**4.3.2.1.15 [SRS\_ModeMgm\_09157] It shall be possible to revoke a** 

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* --

*Supporting Material:* --

⌋(RS\_BRF\_01512,RS\_BRF\_01448)

⌈

⌈

⌋(RS\_BRF\_01672,RS\_BRF\_01448)

*Description:* It shall be possible to revoke a communication mode limitation,

described in SRS\_ModeMgm\_09071.

*Dependencies:* [SRS\_ModeMgm\_09083],[SRS\_ModeMgm\_09071]

**request after wakeup shall be configurable**

for each channel

*Rationale:* This feature is necessary to cancel the effects of the mode limitation service

**4.3.2.1.16 [SRS\_ModeMgm\_09087] The Minimum duration of communication** 

communication channel after communication request

*Rationale:* Safeguard against possible irregularities caused by short time span with no communication request e.g. due to delayed functions. *Use Case: Passive wake-up*: keeping the communication stack awake until the

COMM\_FULL\_COMMUNICATION.

**4.3.2.1.17 [SRS\_ModeMgm\_09089] The Communication Manager shall be** 

*Description:* The Communication Manager shall be able to prevent the host ECU from

*Rationale:* Prevent constant wake-up from an ECU which is triggered by an error.

**able to prevent waking up physical channels**

provided.

*Dependencies:* [SRS\_ModeMgm\_09141]

⌋(RS\_BRF\_01512,RS\_BRF\_01448)

The minimum duration of the FullCom shall be configurable at pre build Time

*Active wake-up*: keeping the communication stack awake for a

waking up physical channels. An API to set the wake-up prevention shall be

toggling between COMM\_NO\_COMMUNICATION and

configured time after application has NoCom requested, to prevent

application is able to forward the first user request.

*Description:* The Communication Manager shall maintain the state Full com of a

independently for each physical channel. An API shall be provided.

53 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.3.2.1.18 [SRS\_ModeMgm\_09155] The Communication Manager shall provide a counter for inhibited communication requests**

*Description:* The Communication Manager shall provide a counter for all rejected "Full

**4.3.2.1.19 [SRS\_ModeMgm\_09156] It shall be provided an API to retrieve the number of inhibited "Full Communication" mode requests** 

*Use Case:* It shall be possible to read out and reset the current status of the counter by

**exchanged with the Network Management by means of User Data** 

*Description:* Communication Manager shall read the User Data in order to get external

provided/required by the Network Management. *Rationale:* Activation requests can be coded in the Network Management User Data,

*Dependencies:* [SRS\_ModeMgm\_09155] Counting of inhibited communication requests.

*Description:* It shall be possible to read out (and reset) the number of "Full

**4.3.2.1.20 [SRS\_ModeMgm\_09250] PNC activation requests shall be** 

Manager API.

a diagnostic service.

*Rationale:* The counter is used for detecting latent software problems relating to unmotivated communication bus wake-up.

*Dependencies:* [SRS\_ModeMgm\_09071],[SRS\_ModeMgm\_09089]

The counter shall be stored in non-volatile memory.

Communication" mode requests, due to communication mode limitations.

Communication" mode requests that were inhibited due to communication mode limitations. This value shall be accessible via a Communication

PNC activation requests and fill User Data in order to forward PNC activation

using in this way already available facilities of the communication stack.

requests according to the specified bit codes. These data are

⌈

⌈

⌈

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Rationale:* --

*Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01088,RS\_BRF\_01448)

⌋(RS\_BRF\_02168,RS\_BRF\_01448)

⌋(RS\_BRF\_02168,RS\_BRF\_01448)

54 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.3.2.1.21 [SRS\_ModeMgm\_09251] PNC communication state shall be** 

*Description:* BswM shall be notified of each change in the communication state of each

*Rationale:* This is needed in order to let BswM operate the necessary actions to allow

**4.3.2.1.22 [SRS\_ModeMgm\_09256]** *PNC Gateway* **Functionality shall consider** 

*Description:* If there are multiple *PNC Gateways* within the system, then mirroring of

requests are forwarded and mirrored on the channel

*Use Case:* The concept shall be designed to avoid every deadlock situation where

**systems with more than one gateways connected to the same network** 

cluster-requests need to be limited to avoid keeping awake each other (forwarding of cluster-requests is unaffected). For this, the following

Channel Connector of *PNC Gateway* is of type "active", then *PNC*

Channel Connector of *PNC Gateway* is of type "passive", then *PNC*

Constraint: If there are multiple *PNC Gateways* within the system, there shall always be one Gateway on top of the *PNC Gateways* hierarchical

the system does not go to sleep (for instance by mirroring back *PNC*

requests are only forwarded, but not mirrored on the channel

*Use Case:* PNC A is deactivated, I-PDU group A, which contains the I-PDUs

configured PNC, meaning with this communication mode and relative

an according operation mode change in the other BSM modules involved.

corresponding to this PNC, is disabled by a corresponding action in the

**forwarded to the BswM**

substate.

BswM configuration.

distinction shall be possible:

**busses that are currently not awake** 

topology.

requests). *Dependencies:* [SRS\_ModeMgm\_09270]

--

⌋ (RS\_BRF\_01184, RS\_BRF\_01664)

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01448)

*Type:* Draft

*Rationale:* --

*Type:* Draft

*Supporting Material:*

⌈

55 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* When *PNCs* need to be forwarded to busses that are currently not

**4.3.2.1.23 [SRS\_ModeMgm\_09257] ComM shall forward PNC-Clusters also to** 

awake the ComM shall wakeup the according busses and forward the

*Learning* mechanism so that new *PNC* routing rules can be learned during run-time. This feature shall be configurable and only available if

For dynamic Extension of *PNC Gateway,* it shall be possible to have

(ECUs) might change, for instance by install/uninstall/relocate software components

**4.3.2.1.24 [SRS\_ModeMgm\_09258] Optional Dynamic Extension of** *PNC* 

*Description:* The *PNC Gateway* shall be extended to support a dynamic *PNC* 

PN-Clusters available that are not mapped to any network

*Rationale:* Dynamic entries to PNC-to-channel-mapping are needed when cluster members

**4.3.2.1.25 [SRS\_ModeMgm\_09259] ComM API shall provide interfaces to** 

*Description:* The API of the ComM shall provide interfaces for the configurable *PNC* 

- to **reset** all entries ("statically" entries will be unaffected)

- to **read** out the current entries (includes "statically" entries) \*

*PNCs*.

⌋ (RS\_BRF\_01184, RS\_BRF\_01664)

enabled.

*Use Case:* Dynamic PNC Mapping

⌋ (RS\_BRF\_01184, RS\_BRF\_01664)

*Use Case:* Dynamic PNC Mapping *Dependencies:* [SRS\_ModeMgm\_09258]

⌋ (RS\_BRF\_01088, RS\_BRF\_01184)

--

--

on adaptive platforms.

**access** *PNC Mapping* **(optional)**

*Mapping* stored in NVRAM…

\* for testing reasons only

*Rationale:* Debug/Test and reset learning routine to default-values

- to **update / add** entries (optional) \*

--

*Gateway*

*Type:* Draft

*Dependencies:* --

*Type:* Draft

*Supporting Material:*

*Supporting Material:*

*Rationale:* -- *Use Case:* -- *Dependencies:* --

*Supporting Material:*

56 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.3.2.1.26 [SRS\_ModeMgm\_09260] ComM API shall provide an interface to start** *PNC Learning* **mechanism for** *PNC Mapping* **(optional)**

**4.3.2.1.27 [SRS\_ModeMgm\_09261] ComM shall forward the information for** 

*Dependencies:* [SRS\_ModeMgm\_09258], [SRS\_ModeMgm\_09262], [SRS\_ModeMgm\_09265]

**4.3.2.1.28 [SRS\_ModeMgm\_09262] ComM shall set all its assigned** *PNC***s when partial networking learning is requested (optional)**

node detection bit shall be cleared.

*Description:* When the bits for partial networking learning and node detection bit are

received with value set, ComM shall request internally the *PNCs* which it wants to communicate to the gateway and transmit them in its NM PDUs on all buses with NM until the bit is cleared. Within this response message the bit for partial networking learning shall be set, but the

Hint: Due to the activation of all its *PNC*s it is ensured that the *PNC-*

Hint: Gateways can also be at the same time normal nodes providing PNC information and should therefore merge their received information

When the bit with value for partial networking learning is received by a *PNC*-Gateway it shall forward this bit to all coordinated channels, but not mirror it back. Hint: This ensures that this bit is always only sent by

*Description:* The API of the ComM shall offer an interface to start the learning process, so that it can be triggered by any specific event.

*Type:* Draft

*Rationale:* --

*Type:* Draft

*Rationale:* --

⌋ (RS\_BRF\_01184)

*Type:* Draft

*Rationale:* --

*Supporting Material:*

*Supporting Material:*

*Use Case:* Dynamic PNC Mapping

⌋ (RS\_BRF\_01088, RS\_BRF\_01184)

--

*Description:* Gateways only:

*Use Case:* Dynamic PNC Mapping

--

*Dependencies:* [SRS\_ModeMgm\_09258] , [SRS\_ModeMgm\_09265]

**Partial Networking Learning (optional)**

one Gateway on one bus.

57 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

with their provider information when sending NM messages.

*member*ship will be provided on the bus by every ECU.

*Use Case:* Dynamic PNC Mapping

phase.

--

⌋ (RS\_BRF\_01088, RS\_BRF\_01184)

mask.

this *PNC*. *Dependencies:* [SRS\_ModeMgm\_09258]

--

⌋ (RS\_BRF\_01088, RS\_BRF\_01184)

/activated by diagnosis. *Dependencies:* [SRS\_ModeMgm\_09258], [SRS\_ModeMgm\_09262]

**configure PN filter mask (optional)**

*Supporting Material:*

⌋ (RS\_BRF\_01184)

*Type:* Draft

*Rationale:* --

*Supporting Material:*

*Type:* Draft

*Rationale:* --

*Supporting Material:*

*Dependencies:* [SRS\_ModeMgm\_09258], [SRS\_ModeMgm\_09261]

Partial Network learning differs between:

detection bit, both are set

**set** *PNC-member***ship on Host-ECU (optional)**

(but node detection bit stays unset)

**4.3.2.1.29 [SRS\_ModeMgm\_09263] ComM API shall provide an interface to** 

*Description:* The API of the ComM shall offer an interface to set the *PNC-*

*Use Case:* Dynamic PNC Mapping: When the PN learning is requested, the ECU /

**4.3.2.1.30 [SRS\_ModeMgm\_09264] ComM API shall provide an interface to** 

*Description:* The API of the ComM shall offer an interface to update the PN filter

*Use Case:* Dynamic PNC Mapping: If the ECU belongs to multiple *PNC*s, and the

only functionality that belongs to a specific *PNC* is disabled, then the PN filter mask shall be set accordingly in order to no longer wakeup on

- request NM PDU, where the bit for partial networking learning and node

- response NM PDU, where only the bit for partial networking learning is set

*member*ship of the Host-ECU in order to answer during PN learning

Gateway shall be aware of all PNCs, of which itself is a member of. This might change dynamically, for example in the case of a Software Component being the only member of a specific PNC but might be de-

58 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.3.2.1.31 [SRS\_ModeMgm\_09265] ComM shall send the information for** 

*Description:* When the start of PN learning procedure is requested ComM shall

for as long as it remains in NmRepeatMessageState.

**4.3.2.1.32 [SRS\_ModeMgm\_09266] ComM shall support communication** 

*Rationale:* A communication channel that acts as an communication slave with wake-up

**4.3.2.1.33 [SRS\_ModeMgm\_09267] ComM shall support communication** 

**channels which act as communication slaves without wake-up** 

*Description:* Communication channels which act as communication slaves without

capability could be requested locally by a user

Transport protocol and network layer services

Protocol specification

communication master.

communication master.

**channels that act as communication slaves with wake-up capability**

wake-up capability are in relation to a communication master. The communication channels which act as communication slaves with

wake-up support are able to wake-up the communication master.

ISO 17987-2:2016 Road vehicles – Local Interconnect Network (LIN) – Part 2:

ISO 17987-3:2016 Road vehicles – Local Interconnect Network (LIN) – Part 3:

wake-up capability in relation to a corresponding communication master. The communication channels which act as communication slaves without wake-up support are not able to wake-up the corresponding communication master. The communication slave will just follow and react on the wake-up request of the corresponding

capability could only be requested remotely (passive wake-up) by its corresponding

*Description:* Communication channels which act as communication slaves with

request to send the bit for partial networking learning via the <Bus>Nms

**Partial Networking Learning (optional)**

*Type:* Draft

*Rationale:* --

*Type:* Draft

*Use Case:* LIN slaves

*Dependencies: Supporting Material:*

⌋ (RS\_BRF\_01184)

*Type:* Draft

**capability**

*Supporting Material:*

*Use Case:* Dynamic PNC Mapping *Dependencies:* [SRS\_ModeMgm\_09258]

⌋ (RS\_BRF\_01184, RS\_BRF\_01664)

--

59 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Rationale:* A communication channel that acts as a communication slave without wake-up

*Use Case:* Ethernet communication channels which use Ethernet hardware that

communication channels which act as communication

**4.3.2.1.34 [SRS\_ModeMgm\_09268] ComM shall support the possibility to** 

**forward the information if the communication request is active or** 

*Description:* It is necessary to distinguish between active and passive

*Rationale:* Active communication requests will end up with a wake-up request on the network,

**4.3.2.1.35 [SRS\_ModeMgm\_09269] The Communication Manager shall** 

*Description:* The ComM of a ECU in the role of a top-level PNC coordinator shall

the PN Information to active coordinated ComMChannels

*Use Case:* Ethernet communication channels which comply to the OPEN

communication requests to the lower layers for communication channels that uses hardware which have the possibility to send wake-

while passive communication requests will end up without wake-up request on the

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

forward PNCs which are detected as released and forward the request

The ComM of a ECU in the role of an intermediate PNC coordinator shall be able to react on received PN shutdown messages and forward

*Dependencies: Supporting Material:*

⌋ (RS\_BRF\_01184)

*Type:* Draft

*Dependencies: Supporting Material:*

⌋ (RS\_BRF\_01184)

*Type:* Draft

2017)

network

2017)

**passive to it's lower layer layer**

up requests on the network.

**support synchronized PNC shutdown**

to Nm per ComMChannel.

ComMChannels.

*Rationale:* An ECU in the role of a top-level PNC coordinator has to transmit a PN shutdown message.

support of OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017) and do NOT using network management. Only single ECU which do NOT maintain an Ethernet switch could have a

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21,

60 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

A receiving ECU in the role of an intermediate PNC coordinator shall react immediately and forward the received PN information of a PN shutdown message as fast as possible on the affected

*Use Case:* Synchronized PNC shutdown of PNCs across the whole PN

**4.3.2.1.36 [SRS\_ModeMgm\_09270] PNC gateway and coordination** 

requests from one channel to the other. *Rationale:* A PNC can span over different buses which are not necessarily all

connected to each involved ECU.

*Description:* Network Management shall be aware of the distribution of each PNC

*Use Case:* ECU A is connected to CAN A and CAN B, ECU B is connected to CAN

know where and how to forward the activation requests.

**4.3.2.2.1 [SRS\_ModeMgm\_09090] Relationship between users and physical** 

**channels shall be configurable at pre compile time**

*Description:* Relationship between users and physical channels (which user

over different buses and shall take care to forward the activation

B and Flexray A, ECU C is connected to Flexray A; as PNC 1 involves SWCs on all these ECUs, the network management on each ECU must

> communicates on which physical channel) are configurable at pre compile time. The usage of additional configuration classes is not restricted.

channels as columns; an entry in this matrix links the user (row) with the

topology

*Dependencies:* SRS\_Nm\_02517

--

**functionality**

--

**4.3.2.2 Configuration**

*Type:* valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01552,RS\_BRF\_01448)

*Supporting Material:*

⌋ (RS\_BRF\_01088)

*Type:* Draft

*Dependencies: Supporting Material:*

⌈

⌋ (RS\_BRF\_01088)

61 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Rationale:* Necessary for physical channel independency; communication shall be only

*Supporting Material:* Note: A possible solution is a 2D matrix with users as rows and physical

corresponding physical channel (column).

activated if communication is needed on this physical channel.

**4.3.2.2.2 [SRS\_ModeMgm\_09133] It shall be possible to assign physical** 

*Description:* Physical channels, which should be handled by the Communication

*Rationale:* The ECU specific implementations of the Communication Manager shall

*Use Case:* The Communication Manager shall cope with individual communication

ECU A : two FlexRay busses, one CAN bus

resources of different ECUs e.g.:

ECU B : one CAN bus, one LIN bus

**4.3.2.2.3 [SRS\_ModeMgm\_09132] It shall be possible to assign Network** 

*Description:* The usage of Network Management shall be assigned to the physical

*Rationale:* The Communication Manager needs the knowledge of the Network

*Use Case:* An ECU with two physical channels (A, B): A is related to powertrain domains, B is related to comfort-components.

**Management to physical channels** 

not restricted.

Network Management).

Manager, shall be assigned to the module by pre compile time configuration.

have knowledge about how many and which physical channels have to be treated by the Communication Manager on the dedicated ECU. This

knowledge is required to enhance the independency of the physical channel management within the Communication Manager. Additionally, it gives flexibility to tailor required data-resources for the specific implementations.

channels by pre compile time configuration. This option shall be provided independently for all physical channels, which are assigned to the

Communication Manager. The usage of additional configuration classes is

Management usage on each physical channel in order to provide each channel with the suitable synchronization-mechanism to the Network Management (handling of additional indications and acknowledges from/to

For physical channels without Network Management, the Communication Manager has to be aware of the simplified handling (no indication or

acknowledges needed to/from Network Management).

- physical channel A does not use Network Management - physical channel B must use Network Management

The usage of additional configuration classes is not restricted.

**channels to the Communication Manager** 

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01552,RS\_BRF\_01448)

⌋(RS\_BRF\_01552,RS\_BRF\_01448)

62 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.3.2.2.4 [SRS\_ModeMgm\_09141] The Communication Manager shall be able to** 

*Description:* The Communication Manager shall be able to prevent wake-up at the level

of physical channels (SRS\_ModeMgm\_09089). This feature shall be configurable at pre compile time or post build time. The usage of additional

**configure the physical channel wake-up prevention** 

configuration classes is not restricted.

*Dependencies:* [SRS\_ModeMgm\_09089] Preventing waking up physical channels.

**4.3.2.2.5 [SRS\_ModeMgm\_09243] The Communication Manager shall be able** 

*Description:* The Communication Manager shall be able to handle Partial Networks spanning on Flexray and CAN physical channels *Rationale:* Partial Network implementation is needed at least on these bus types.

**4.3.2.2.6 [SRS\_ModeMgm\_09244] The number of supported PNCs shall be** 

*Description:* The number of supported PNCs shall be configurable strictly at pre-compile

*Rationale:* Letting complete freedom in configuring the number of PNCs also at Post-

Build time would increase complexity in comparison to the advantages.

**to handle the Partial Networks on Flexray and CAN**

⌋(RS\_BRF\_01680,RS\_BRF\_01704,RS\_BRF\_01752,RS\_BRF\_01448)

**configurable strictly at pre-compile time**

time.

*Rationale:* This feature will not appear in all ECUs.

⌈

⌈

⌈

*Type:* valid

*Use Case:* --

*Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01152,RS\_BRF\_01448)

⌋(RS\_BRF\_01496,RS\_BRF\_01448)

63 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.3.2.2.7 [SRS\_ModeMgm\_09245] Enabling or disabling the Partial Network Cluster management in ComM shall be post-build selectable.**

*Description:* The management of the PNC states shall be post-build activatable.

recompile the code. *Use Case:* Activation and deactivation via diagnostic command

⌋(RS\_BRF\_01680,RS\_BRF\_01696,RS\_BRF\_01152,RS\_BRF\_01448)

*Description:* ComM shall allow for additional bus specific state managers *Rationale:* Allow writing of CDDs as defined in the AUTOSAR architecture

problems:

*Supporting Material:* Covered feature request:

⌋(RS\_BRF\_02288,RS\_BRF\_01448)

CanIf)

*Rationale:* It has to be possible to disable or enable the management without having to

**4.3.2.2.8 [SRS\_ModeMgm\_09207] ComM shall allow for additional bus specific** 

*Use Case:* Use cases for CDDs need not to be given. However, to state some current

only call IOHWA, not a CDD)

validI/O busses besides SPI like USB etc.

CDDs accessing MCAL (e.g. PWM, but call back routines of MCAL

 CDDs accessing PduR (e.g. Debugging; but PduR only interfaces to Com or Dcm), CDDs accessing CanIf (e.g. OSEK NM or XCP, but there exists a parameter to only select PduR, CanTp or CanNm in

o RS\_BRF\_00225 (Enabling CDDs in the BSW architecture)

⌈

⌈

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

**state managers**

*Type:* valid

*Dependencies:* --

64 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

<span id="page-64-0"></span>**4.4 Basic Software Mode Manager**

this group are "Off", "Accessory", "Ignition".

"Diagnostics\_Off" cannot have sub-modes.

The VFB defines and the RTE implements the concept of Mode Declaration Groups. There can be multiple Mode Declaration Groups that are independent of each other. E.g. in [Figure 1](#page-64-2) the Mode Declaration Group is "AMM\_KeySwitch" and the Modes in

A Mode Declaration Group can not contain parallel Modes. Parallel Modes must be implemented by separate Mode Declaration Groups. E.g. diagnostic modes are independent of key switch modes, i.e., they go into a validMode Declaration Group

There is no hierarchy of Modes within a Mode Group. E.g. "Diagnostics\_On" and

<span id="page-64-1"></span>**4.4.1 Functional Overview**

"AMM\_Diagnostics".

65 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**Figure 1 Mode Declaration Groups**

<span id="page-64-2"></span>**4.4.1.1 Interfaces between Mode -Requester, -Manager and -User**

Mode Requester, Mode Manager, and Mode User.

As defined above there are three roles that an SW-C or a BSW module can take:

Mode Switch

66 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

Service and contains a Mode Declaration Group Prototype as a data element.

<sup>2</sup> A Mode Switch Interface is a special kind of Sender-Receiver Interface that is tagged as a local

**Figure 2 Mode Management Roles and Interfaces**

Mode Manager

<span id="page-65-0"></span>The Mode Requester requests a Mode from a Mode Manager by sending some data via a port with a Mode Request interface. As shown in [Figure 2,](#page-65-0) this port can be a Client or a Sender port, in case of a Mode Manager in the BSW even a C function

The Mode Manager receives the incoming information via its Server or Receiver ports or C functions with Mode Request Interfaces, arbitrates the requests and decides upon a resulting mode. It uses a local Sender port with a Mode Switch

To react upon mode changes, Mode Users have a local Receiver port where it receives Mode Switch Notifications. It can either read and evaluate the information directly or via its Software Component Description instruct the RTE to start and stop

Note that in all cases there may be multiple ports with Mode Request and Mode Switch Interfaces attached to the corresponding roles. E.g., one Mode Requester may request Modes from multiple Mode Managers (This requires the use of a sender-receiver-interface). One Mode Manager may receive requests from multiple Mode Requesters. One Mode Manager may switch multiple Mode Declaration Groups each with multiple Mode Users. And one Mode User may receive Mode Switch Notifications from multiple Mode Managers, where one mode machine

Every system contains modes at different levels of granularity. As shown in [Figure 3,](#page-66-0) there are Vehicle Modes and several Applications with modes and ECUs with local

to switch a Mode Declaration Group into the resulting mode.

call. This interface is not standardized.

Mode Request

instance is switched by only one mode manager.

**4.4.1.2 Relation of Modes**

Interface<sup>2</sup>

Mode Requester

BSW Modes.

some of its runnables.

AUTOSAR CP R20-11

Mode User

ECU 2 ECU n

Influence each other Influence each other

67 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

Vice versa, the operational state of certain Applications may cause Vehicle

**Figure 4 Influences between Mode Levels**

Depending on Vehicle Modes, Applications may be active or inactive and thus

**Figure 3 Levels of Modes**

1 2 3

1 2 3

ECU 1

Influence each other

APP A APP B

1 2 3

> 1 2 3

<span id="page-66-0"></span>But all these modes are not really independent: In reality, Modes at all levels

influence each other.

Vehicle Modes

Application Modes

BSW Modes

BSW Modes

Vehicle Modes

Application Modes

<span id="page-66-1"></span>[Figure 4](#page-66-1) shows the following relationships:

Mode changes.

be in different Application Modes.

AUTOSAR CP R20-11

1 2 3

APP X

1 2 3

> 1 2 3

1 2 3

1 2 3

1 2 3

1 2 3

1 2 3

1 2 3

1 2 3

VMM -Manager

<sup>3</sup> APP X

1 2 3

 Depending on Vehicle and Application Modes, the BSW modes may change, e.g. the communication needs of an Application may cause a change in the

 Vice versa, BSW Modes may influence the Modes of Applications and even the whole vehicle, e.g. when a communication network is unavailable, Applications that depend on it may change into a Limp-Home Mode.

There are also cross-dependencies within all levels of Modes through mode relations. These get even more complicated because Applications can be distributed

Influence each other

<sup>3</sup> ECU 1

<sup>3</sup> APP B

1 2

1 2

<sup>3</sup> ECU n

APP A

1 2

1 2

**Figure 5 Influences between Modes**

ECU 2

<span id="page-67-1"></span><span id="page-67-0"></span>[Figure 5](#page-67-1) gives an impression of the resulting network of complex dependencies.

BSW Mode of a communication network.

over several ECUs.

Vehicle Modes

Application Modes

BSW Modes

**4.4.2 Functional Requirements**

**'disable normal Communication'**

**4.4.2.1 Normal Operation**

⌈

68 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.4.2.1.1 [SRS\_ModeMgm\_09174] The BSW Mode Manager shall support the** 

AUTOSAR CP R20-11

1 2 3

> 1 2 3

*Type:* valid

*Supporting Material:* --

*Type:* valid

*Type:* Valid

⌋( RS\_BRF\_01448)

⌈

⌈

groups.

enabled.

communication.

*Dependencies:* [SRS\_ModeMgm\_09175], [SRS\_ModeMgm\_09177]

**Interface to allow Mode Requests of SW-C's**

69 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* The BSW Mode Manager shall provide the possibility to request modes,

*Rationale:* It shall be possible to disable normal communication and at the same time

*Use Case:* Disable normal com, but probably some 'normal' IPDUs shall be still

**4.4.2.1.2 [SRS\_ModeMgm\_09179] The BSW Mode Manager shall provide an** 

*Description:* The BSW Mode Manager shall provide an interface to the RTE. This

requirements for system template and RTE)

**4.4.2.1.3 [SRS\_ModeMgm\_09228] The BSW Mode Manager shall provide an** 

*Description:* The BSW Mode Manager shall provide an interface to the BSW Modules and

**Interface to allow Mode Requests of BSW Modules**

*Rationale:* BSW modules shall be able to request mode changes. *Use Case:* A LIN State Manager tells the switch of its schedule table.

Tables)

have been issued by a SW-C.

*Use Case:* A SW-C tries to Initiate a mode change by telling the request

*Rationale:* SW-C's shall be able to request mode changes

*Dependencies:* SRS\_ModeMgm\_09177 *Supporting Material:* Covered feature request:

⌋(RS\_BRF\_01472,RS\_BRF\_01408,RS\_BRF\_01448)

requests.

⌋(RS\_BRF\_01472,RS\_BRF\_01408,RS\_BRF\_01448)

*Dependencies:* SRS\_ModeMgm\_09177 *Supporting Material:* Covered feature request:

where all IPDU groups are disabled except a configurable set of IPDU

interface will be used to tell the BSW Mode Manager mode requests which

This interface will be accessible by SW-C's of other ECU's (see concept

CDD's. This interface will be used to tell the BSW Mode Manager mode

o RS\_BRF\_00168 (Support of SAE J1939 Protocol Features) o RS\_BRF\_00060 (Control Runtime Changeable LIN Schedule

o RS\_BRF\_00189 (Enable SW-Cs to request dedicated Modes)

keep a predefined set of PDU groups active including diagnostic

**4.4.2.1.4 [SRS\_ModeMgm\_09180] The BSW Mode Manager shall evaluate the** 

*Description:* The BSW Mode Manager shall arbitrate (evaluate) the current mode

Requests)

**performed mode change to all local SW-Cs**

local SW-Cs.

*Supporting Material:* Covered feature request:

⌋(RS\_BRF\_01480,RS\_BRF\_01448)

**4.4.2.1.5 [SRS\_ModeMgm\_09182] The BSW Mode Manager shall propagate a** 

*Description:* The BSW Mode Manager shall propagate a performed mode change to all

*Rationale:* All local SW-C shall get the possibility to react on mode changes

**4.4.2.1.6 [SRS\_ModeMgm\_09184] The mode manager shall be able to use a**

**COM interface to activate, respectively deactivate, I-PDU groups**

a SW-C (the BSW Mode Manager is stateless)

*Rationale:* Each OEM applies specific rules for mode changes.

requests and switch the modes dependant on the result.

calling an appropriate interface of COM)

The resulting state is hold in a state manager like the EcuM, in the RTE or in

independent from its role be a dedicated mode change (it is the requester, it

has requested an other mode, it has no mode change requested).

o RS\_BRF\_00191 (not really in its current version!)

o RS\_BRF\_00103 (The enabling of IPDU groups shall be done by

o RS\_BRF\_00060 (The control of the LIN Schedule tables shall be done by calling an appropriate interface of the LIN interface) o RS\_BRF\_00190 (Configurable BSW internal Evaluation of Mode

**current mode requests**

*Dependencies:* SRS\_ModeMgm\_09177 *Supporting Material:* Covered feature request:

⌋(RS\_BRF\_01472,RS\_BRF\_01528,RS\_BRF\_01448)

*Type:* Valid

*Use Case:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌈

⌈

⌈

70 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Type:* valid

*Use Case:* -- *Dependencies:* --

*Type:* valid

*Use Case:* -- *Dependencies:* --

⌈

⌈

*Supporting Material:* Covered feature request:

initiated.

reconditions.

be avoided.

*Supporting Material:* Technical reason to request that

*Supporting Material:* Covered feature request:

⌋(RS\_BRF\_01072,RS\_BRF\_01448)

**change**

*Type:* valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01528,RS\_BRF\_01448)

71 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* Depending on arbitration the mode manager shall be able to use a COM

*Rationale:* To save resources, like network bandwidth and calculation power, only the

⌋(RS\_BRF\_01680,RS\_BRF\_01408,RS\_BRF\_01424,RS\_BRF\_01448)

**4.4.2.1.7 [SRS\_ModeMgm\_09229] The mode manager shall be able to make** 

*Description:* Depending on arbitration the mode manager shall be able to make generic,

*Rationale:* Dependent on OEM specific modes specific behavior in the BSW will be

**4.4.2.1.8 [SRS\_ModeMgm\_09230] All actions shall only be performed on mode** 

*Description:* There shall be a mechanism which inhibits that the mode manager performs

*Rationale:* A repeated execution of the same actions without a real mode change shall

the configured actions repeatedly without any real change in the

groups which are not mandatory in the active mode.

**generic, configured callouts of void functions to other BSW modules**

configured callouts of void functions to other BSW modules.

interface to activate respectively deactivate I-PDU groups.

minimal needed subset of I-PDU groups shall be active (transmitted and received).That means: there shall be no transmission (reception) of I-PDU

o RS\_BRF\_00103 (Control of Mode dependent IPDU Groups)

o RS\_BRF\_00045 (Support Disable 'normal' Communication) o RS\_BRF\_00060 (The control of the LIN Schedule tables shall be done by calling an appropriate interface of the LIN interface) o RS\_BRF\_00103 (Control of Mode dependent IPDU Groups) o RS\_BRF\_00104 (Mode Dependent Reset of Initial Values)

**4.4.2.1.9 [SRS\_ModeMgm\_09240] ComM shall notify BswM of any PNC** 

communication state change.

**4.4.2.1.10 [SRS\_ModeMgm\_09241] BswM shall be able to request communication modes for existing CommUsers**

*Description:* BswM shall be able to request communication modes for existing CommUsers (i.e. configured in ComM).

(through their mapped users).

*Rationale:* BswM needs be able to modify communication modes of channels or PNCs

**4.4.2.1.11 [SRS\_ModeMgm\_09252] BswM shall be able to directly request communication modes for the available Partial Networks**

*Description:* BswM shall be able to directly request communication modes for the

*Rationale:* BswM needs to be able to modify communication modes of channels or

PNCs in connection to mode requests even without using a Comm User defined for a Partial Network Cluster but directly interacting with the PNC

available Partial Networks.

through the ComM.

*Description:* ComM shall notify BswM, if the last is accordingly configured, of any PNC

over three ECUs. The ECU not hosting the activator SWC receive a request

and must activate locally the required I-PDUs, Runnables etc.

*Rationale:* BswM needs to know communication modes of the PNC in order to de- /activate I-PDU groups, issue mode switches etc. *Use Case:* An SWC requests activation of a VFC which is mapped on a PNC spanning

**communication state change**

*Type:* valid

*Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01512,RS\_BRF\_01448)

⌋(RS\_BRF\_01512,RS\_BRF\_01448)

⌋(RS\_BRF\_01512,RS\_BRF\_01448)

⌈

⌈

⌈

72 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

73 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

**4.4.2.2.2 [SRS\_ModeMgm\_09178] The lists of mode transition specific actions** 

**4.4.2.1.12 [SRS\_ModeMgm\_09253] The BswM shall be able to set the halt** 

*Description:* The BswM shall be able to set for each core a specific halt mode among the

*Rationale:* Depending on the operation mode, it could be necessary to privilege energy

**4.4.2.2.1 [SRS\_ModeMgm\_09177] The rules of the mode arbitration shall be** 

*Description:* The rules of the mode arbitration shall be pre-compile and post-build

*Rationale:* The BSW Mode Manager shall arbitrate mode requests and grant the

Requests)

**shall be pre-compile and post-build configurable**

request only if it is desired and allowed in the current situation.

o RS\_BRF\_00103 (Control of Mode dependent IPDU Groups) o RS\_BRF\_00190 (Configurable BSW internal Evaluation of Mode

ones supported by the OS, by requesting them to the OS.

**mode for each single CPU Core independently**

saving or reaction times.

**pre-compile and post-build configurable**

configurable.

*Supporting Material:* Covered feature request:

⌋(RS\_BRF\_01528,RS\_BRF\_01152,RS\_BRF\_01448)

⌈

⌈

⌈

*Type:* valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**4.4.2.2 Configuration**

*Type:* valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01256,RS\_BRF\_01448)

parameterizations) shall be pre-compile and post-build configurable. The order of the listed actions shall cause the sequence of their execution.

entered mode shall be sent (last function call in each transition specific list)

o RS\_BRF\_00045 (Support Disable 'normal' Communication) o RS\_BRF\_00060 (The control of the LIN Schedule tables shall be done by calling an appropriate interface of the LIN interface) o RS\_BRF\_00103 (Control of Mode dependent IPDU Groups) o RS\_BRF\_00104 (Mode Dependent Reset of Initial Values) o RS\_BRF\_00191 (Propagation of Mode Information)

Actions here are: mode switches, activation/deactivation of I-PDU's, callouts

*Type:* valid

*Dependencies:* --

*Type:* valid

⌋(RS\_BRF\_01448)

⌈

⌈

*Description:* The lists of mode transition specific actions (including their

be performed.

*Supporting Material:* Covered feature request:

⌋(RS\_BRF\_01528,RS\_BRF\_01152,RS\_BRF\_01448)

*Rationale:* Specific for each transition between two modes a specific set of actions shall

*Use Case:* Not until all the actions have been performed, a notification about the

**4.4.2.2.3 [SRS\_ModeMgm\_09175] A configurable Set of Mode dependent** 

groups will be disabled.

delivering the clamp state)

communication).

**enabled I-PDU Groups shall be supported**

*Dependencies:* SRS\_ModeMgm\_09178 *Supporting Material:* Covered feature request:

**enabled and concomitant disabled IPDU groups shall be supported**

mode dependent enabled and concomitant disabled I-PDU groups.

keep a predefined set of I-PDUs active (including diagnostic

It shall be possible to pre-compile, link time and post-build configure a set of I-PDU groups to be enabled in a dedicated mode, while all other I-PDU

o RS\_BRF\_00045 (Support Disable 'normal' Communication)

*Description:* The configurable list of mode transition specific function calls shall support

*Rationale:* It shall be possible to disable normal communication and at the same time to

*Use Case:* Disable normal com, but probably some I-PDUs shall be still active (e.g.

**4.4.2.2.4 [SRS\_ModeMgm\_09176] Configurable Sets of Mode dependent** 

74 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Type:* valid

*Type:* valid

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋(RS\_BRF\_01160,RS\_BRF\_01448)

⌈

⌈

modes.

⌋(RS\_BRF\_01528,RS\_BRF\_01696,RS\_BRF\_01448)

value.

⌋(RS\_BRF\_01616,RS\_BRF\_01696,RS\_BRF\_01448)

*Supporting Material:* Concept EnhancedBSWAllocation

*Dependencies:* SRS\_ModeMgm\_09178 *Supporting Material:* Covered feature request:

*Dependencies:* SRS\_ModeMgm\_09178 *Supporting Material:* Covered feature request:

75 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

*Description:* The configurable list of mode transition specific function calls shall support mode dependent enabled I-PDU groups.

*Rationale:* It shall be possible to enable I-PDU groups dependant on the active mode. *Use Case:* If the engine is on, a set of engine controlling I-PDU shall be active.

**4.4.2.2.5 [SRS\_ModeMgm\_09183] Configurable Mode Activation initiated Reset** 

*Description:* It shall be configurable to reset signal values to their initial values dependent

*Rationale:* In certain power modes, a signal will not be available. To recover quickly,

*Use Case:* A signal becomes available again after the transporting IPDU (group)

**4.4.2.2.6 [SRS\_ModeMgm\_09255] In any partition, there shall be an instance of** 

*Description:* In any partition in which BSW modules are allocated, there shall be an

*Rationale:* Allocating a single BswM instance instead one for each partition would

has been disabled temporarily in a dedicated mode

**of Signals to Initial Values shall be supported**

on mode transitions.

**BswM offering all the needed interfaces**

allocated BSW modules.

communication overload.

It shall be possible to pre-compile, link time and post-build configure sets of I-PDU groups whose activation depends on the activation of dedicated

o RS\_BRF\_00103 (Control of Mode dependent IPDU Groups)

when the signal is available again, it shall be possible to restore an initial

o RS\_BRF\_00104 (Mode Dependent Reset of Initial Values)

instance of BswM offering all the needed interfaces to the core-locally

cause a heavy inter-partition communication at BSW level and hence a big

SRS\_ModeMgm\_09125, SRS\_ModeMgm\_09169, SRS\_ModeMgm\_09220, SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222, SRS\_ModeMgm\_09226,

SRS\_ModeMgm\_09236, SRS\_ModeMgm\_09237,

SRS\_ModeMgm\_09072, SRS\_ModeMgm\_09081, SRS\_ModeMgm\_09084, SRS\_ModeMgm\_09101, SRS\_ModeMgm\_09110, SRS\_ModeMgm\_09126, SRS\_ModeMgm\_09149, SRS\_ModeMgm\_09274, SRS\_ModeMgm\_09275, SRS\_ModeMgm\_09276

SRS\_ModeMgm\_09238, SRS\_ModeMgm\_09239

SRS\_ModeMgm\_09168, SRS\_ModeMgm\_09250

SRS\_ModeMgm\_09104, SRS\_ModeMgm\_09113, SRS\_ModeMgm\_09116, SRS\_ModeMgm\_09120, SRS\_ModeMgm\_09127, SRS\_ModeMgm\_09128, SRS\_ModeMgm\_09234, SRS\_ModeMgm\_09270,

SRS\_ModeMgm\_00049, SRS\_ModeMgm\_09097, SRS\_ModeMgm\_09100, SRS\_ModeMgm\_09145,

SRS\_ModeMgm\_09120, SRS\_ModeMgm\_09147, SRS\_ModeMgm\_09177, SRS\_ModeMgm\_09178, SRS\_ModeMgm\_09244, SRS\_ModeMgm\_09245

SRS\_ModeMgm\_09236, SRS\_ModeMgm\_09237, SRS\_ModeMgm\_09238, SRS\_ModeMgm\_09239,

SRS\_ModeMgm\_09118, SRS\_ModeMgm\_09145

SRS\_ModeMgm\_09231

SRS\_ModeMgm\_09229

SRS\_ModeMgm\_09271

SRS\_ModeMgm\_09254

SRS\_ModeMgm\_09158

SRS\_ModeMgm\_09255

SRS\_ModeMgm\_09253

SRS\_ModeMgm\_09028

<span id="page-75-0"></span>**5 Requirements Tracing**

RS\_BRF\_00131 AUTOSAR shall support

RS\_BRF\_00206 AUTOSAR shall support multi-core MCUs

RS\_BRF\_01056 AUTOSAR BSW modules

interfaces

RS\_BRF\_01072 AUTOSAR BSW shall

RS\_BRF\_01088 AUTOSAR shall offer

code

needs

ECUs

RS\_BRF\_01096 AUTOSAR shall support

RS\_BRF\_01104 AUTOSAR shall support

RS\_BRF\_01136 AUTOSAR shall support

RS\_BRF\_01152 AUTOSAR shall support

RS\_BRF\_01160 AUTOSAR shall support

core MCUs

RS\_BRF\_01184 AUTOSAR shall support

RS\_BRF\_01256 AUTOSAR OS shall offer

RS\_BRF\_01296 AUTOSAR RTE shall

degradation

ECUs and buses

system start-up

reconfiguration

program flow monitoring

shall provide standardized

provide callout functions in order to implement certain functionality in integrator

interfaces which allow to express high level application communication

start-up and shutdown of

sleep and wake-up of

variants of configured BSW data resolved after

limited dynamic

BSW distribution on multi-

different methods of

support to switch off cores

support and handle single and multiple instantiation of Software Components

**Requirement Description Satisfied by**

76 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

SRS\_ModeMgm\_09179, SRS\_ModeMgm\_09184,

SRS\_ModeMgm\_00049, SRS\_ModeMgm\_09001, SRS\_ModeMgm\_09009, SRS\_ModeMgm\_09017, SRS\_ModeMgm\_09028, SRS\_ModeMgm\_09071, SRS\_ModeMgm\_09072, SRS\_ModeMgm\_09078, SRS\_ModeMgm\_09080, SRS\_ModeMgm\_09081, SRS\_ModeMgm\_09083, SRS\_ModeMgm\_09084, SRS\_ModeMgm\_09085, SRS\_ModeMgm\_09087, SRS\_ModeMgm\_09089, SRS\_ModeMgm\_09090, SRS\_ModeMgm\_09097, SRS\_ModeMgm\_09098, SRS\_ModeMgm\_09100, SRS\_ModeMgm\_09101, SRS\_ModeMgm\_09102, SRS\_ModeMgm\_09104, SRS\_ModeMgm\_09106, SRS\_ModeMgm\_09107, SRS\_ModeMgm\_09109, SRS\_ModeMgm\_09110, SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09113, SRS\_ModeMgm\_09114, SRS\_ModeMgm\_09115, SRS\_ModeMgm\_09116, SRS\_ModeMgm\_09118, SRS\_ModeMgm\_09119, SRS\_ModeMgm\_09120, SRS\_ModeMgm\_09122, SRS\_ModeMgm\_09125, SRS\_ModeMgm\_09126, SRS\_ModeMgm\_09127, SRS\_ModeMgm\_09128, SRS\_ModeMgm\_09132, SRS\_ModeMgm\_09133, SRS\_ModeMgm\_09136, SRS\_ModeMgm\_09141, SRS\_ModeMgm\_09143, SRS\_ModeMgm\_09145, SRS\_ModeMgm\_09146, SRS\_ModeMgm\_09147, SRS\_ModeMgm\_09149, SRS\_ModeMgm\_09155, SRS\_ModeMgm\_09156, SRS\_ModeMgm\_09157, SRS\_ModeMgm\_09158, SRS\_ModeMgm\_09159, SRS\_ModeMgm\_09160, SRS\_ModeMgm\_09161, SRS\_ModeMgm\_09162, SRS\_ModeMgm\_09163, SRS\_ModeMgm\_09164, SRS\_ModeMgm\_09165, SRS\_ModeMgm\_09166, SRS\_ModeMgm\_09168, SRS\_ModeMgm\_09169, SRS\_ModeMgm\_09172, SRS\_ModeMgm\_09173, SRS\_ModeMgm\_09174, SRS\_ModeMgm\_09175, SRS\_ModeMgm\_09176, SRS\_ModeMgm\_09177, SRS\_ModeMgm\_09178, SRS\_ModeMgm\_09179, SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09182, SRS\_ModeMgm\_09183, SRS\_ModeMgm\_09184, SRS\_ModeMgm\_09185, SRS\_ModeMgm\_09186, SRS\_ModeMgm\_09187, SRS\_ModeMgm\_09188, SRS\_ModeMgm\_09189, SRS\_ModeMgm\_09190, SRS\_ModeMgm\_09194, SRS\_ModeMgm\_09199, SRS\_ModeMgm\_09207, SRS\_ModeMgm\_09220, SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222, SRS\_ModeMgm\_09223, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09226, SRS\_ModeMgm\_09228, SRS\_ModeMgm\_09229, SRS\_ModeMgm\_09230, SRS\_ModeMgm\_09231, SRS\_ModeMgm\_09232, SRS\_ModeMgm\_09233, SRS\_ModeMgm\_09234,

SRS\_ModeMgm\_09228

SRS\_ModeMgm\_09184

SRS\_ModeMgm\_09159

RS\_BRF\_01408 AUTOSAR shall provide a

RS\_BRF\_01424 AUTOSAR services shall

services

RS\_BRF\_01440 AUTOSAR services shall

RS\_BRF\_01448 AUTOSAR services shall

functionality

management

service layer that is accessible from each

support communication

support system diagnostic

support mode and state

basic software layer

77 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

SRS\_ModeMgm\_09235, SRS\_ModeMgm\_09236, SRS\_ModeMgm\_09237, SRS\_ModeMgm\_09238, SRS\_ModeMgm\_09239, SRS\_ModeMgm\_09240, SRS\_ModeMgm\_09241, SRS\_ModeMgm\_09243, SRS\_ModeMgm\_09244, SRS\_ModeMgm\_09245, SRS\_ModeMgm\_09246, SRS\_ModeMgm\_09247, SRS\_ModeMgm\_09248, SRS\_ModeMgm\_09250, SRS\_ModeMgm\_09251, SRS\_ModeMgm\_09252, SRS\_ModeMgm\_09253, SRS\_ModeMgm\_09254, SRS\_ModeMgm\_09255, SRS\_ModeMgm\_09270, SRS\_ModeMgm\_09271, SRS\_ModeMgm\_09272, SRS\_ModeMgm\_09274, SRS\_ModeMgm\_09275, SRS\_ModeMgm\_09276, SRS\_ModeMgm\_09277

SRS\_ModeMgm\_09028, SRS\_ModeMgm\_09106, SRS\_ModeMgm\_09107, SRS\_ModeMgm\_09109, SRS\_ModeMgm\_09110, SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09125, SRS\_ModeMgm\_09143, SRS\_ModeMgm\_09158, SRS\_ModeMgm\_09159, SRS\_ModeMgm\_09160, SRS\_ModeMgm\_09161, SRS\_ModeMgm\_09162, SRS\_ModeMgm\_09163, SRS\_ModeMgm\_09169, SRS\_ModeMgm\_09220, SRS\_ModeMgm\_09222, SRS\_ModeMgm\_09223, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09226,

SRS\_ModeMgm\_09232, SRS\_ModeMgm\_09233

SRS\_ModeMgm\_09228

SRS\_ModeMgm\_09182

SRS\_ModeMgm\_09272

SRS\_ModeMgm\_09141

SRS\_ModeMgm\_09230

SRS\_ModeMgm\_09179, SRS\_ModeMgm\_09180,

SRS\_ModeMgm\_09001, SRS\_ModeMgm\_09009, SRS\_ModeMgm\_09017, SRS\_ModeMgm\_09072, SRS\_ModeMgm\_09102, SRS\_ModeMgm\_09115, SRS\_ModeMgm\_09116, SRS\_ModeMgm\_09119, SRS\_ModeMgm\_09122, SRS\_ModeMgm\_09128, SRS\_ModeMgm\_09136, SRS\_ModeMgm\_09164, SRS\_ModeMgm\_09165, SRS\_ModeMgm\_09166, SRS\_ModeMgm\_09173, SRS\_ModeMgm\_09235, SRS\_ModeMgm\_09270, SRS\_ModeMgm\_09271,

SRS\_ModeMgm\_09100, SRS\_ModeMgm\_09136,

SRS\_ModeMgm\_09078, SRS\_ModeMgm\_09087, SRS\_ModeMgm\_09089, SRS\_ModeMgm\_09240, SRS\_ModeMgm\_09241, SRS\_ModeMgm\_09252

SRS\_ModeMgm\_09176, SRS\_ModeMgm\_09177, SRS\_ModeMgm\_09178, SRS\_ModeMgm\_09180,

78 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

RS\_BRF\_01464 AUTOSAR services shall

RS\_BRF\_01472 AUTOSAR shall support modes

RS\_BRF\_01480 AUTOSAR shall support

modes

RS\_BRF\_01488 AUTOSAR RTE and BSW

ECU to sleep

RS\_BRF\_01496 AUTOSAR shall

handled

buses

rules

RS\_BRF\_01528 AUTOSAR mode

RS\_BRF\_01512 AUTOSAR mode

support standardized handling of watchdogs

software component local modes, ECU global modes, and system wide

shall support standardized modes for ECU start up, ECU shut down with restart, and for putting an

standardize how events which move an ECU out of the SLEEP mode are

management shall support standardized modes for handling of communication

management shall perform actions based on the evaluation of configured

SRS\_ModeMgm\_09090, SRS\_ModeMgm\_09132,

SRS\_ModeMgm\_09083, SRS\_ModeMgm\_09246,

SRS\_ModeMgm\_09184, SRS\_ModeMgm\_09243, SRS\_ModeMgm\_09245, SRS\_ModeMgm\_09246

SRS\_ModeMgm\_09176, SRS\_ModeMgm\_09183, SRS\_ModeMgm\_09245, SRS\_ModeMgm\_09247

SRS\_ModeMgm\_09155, SRS\_ModeMgm\_09156,

SRS\_ModeMgm\_09247, SRS\_ModeMgm\_09248

SRS\_ModeMgm\_09071, SRS\_ModeMgm\_09157

SRS\_ModeMgm\_09133

SRS\_ModeMgm\_09183

SRS\_ModeMgm\_09243

SRS\_ModeMgm\_09243

SRS\_ModeMgm\_09169

SRS\_ModeMgm\_09207

RS\_BRF\_1096 - SRS\_ModeMgm\_09114, SRS\_ModeMgm\_09235

RS\_BRF\_01552 AUTOSAR communication

functionality

RS\_BRF\_01616 AUTOSAR communication

for signals

RS\_BRF\_01664 AUTOSAR communication

RS\_BRF\_01672 AUTOSAR communication

RS\_BRF\_01680 AUTOSAR communication

RS\_BRF\_01696 AUTOSAR communication

active

RS\_BRF\_01704 AUTOSAR communication

RS\_BRF\_01752 AUTOSAR communication

RS\_BRF\_02168 AUTOSAR diagnostics

conditions

RS\_BRF\_02288 Generic interfaces in

Complex Drivers

access limitation

shall separate bus independent functionality from bus dependent

shall support initial values

shall support a state management of buses

state management shall support dynamic bus

shall support mechanism to keep a bus awake, and to be kept awake by a bus

shall support selective shutdown of nodes while bus communication is

shall support the CAN

shall provide a central classification and handling of abnormal operative

AUTOSAR shall support

communication bus

shall support FlexRay

79 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement

<span id="page-79-0"></span>**6 References**

<span id="page-79-3"></span>[1] Specification of Communication Manager AUTOSAR\_SWS\_COMManager.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_WatchdogManager.pdf

[4] Specification of Communication Stack Types

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_StandardizationTemplate.pdf

[5] General Requirements on Basic Software Modules

[2] Specification of ECU State Manager

<span id="page-79-2"></span>[3] Specification of Watchdog Manager

AUTOSAR\_SRS\_BSWGeneral.pdf

[7] Specification of the Virtual Functional Bus

AUTOSAR\_MMOD\_MetaModel.eap

[9] Software Standardization Template

[10] Specification of System Template AUTOSAR\_TPS\_SystemTemplate.pdf

AUTOSAR\_SWS\_CANDriver.pdf

[13] Specification of Operating System

[14] Requirements on AUTOSAR Features

[11] Requirements on CAN

[12] Requirements on LIN AUTOSAR\_SRS\_LIN.pdf

AUTOSAR\_SWS\_OS.pdf

AUTOSAR\_RS\_Features.pdf

<span id="page-79-1"></span>[6] Layered Software Architecture

AUTOSAR\_EXP\_VFB.pdf

[8] MetaModel

80 of 80 Document ID 69: AUTOSAR\_SRS\_ModeManagement