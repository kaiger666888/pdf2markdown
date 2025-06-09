**Document Title** Requirements on Mode

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 069

Management

**Document Change History**

• Removed Draft from

functionality) • Editorial Changes

incorporated

incorporated

to published

1 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

• No content changes

• EcuMFixed is obsolete

• Concept

SRS\_ModeMgm\_09266 and SRS\_ModeMgm\_09268

• Removed SRS\_ModeMgm\_09252 (BswM shall be able to directly request communication modes for the available Partial Networks) • SRS\_ModeMgm\_09249 (PNC gateway and coordination

• Concept "VNSM (Vehicle Network Stage Manager)" incorporated

"EthernetWakeUpOnDataLine"

• Concept "Rework of PNC related

• changed Document Status from Final

ComM and NM handling"

• Clarification of Network Management

• Introduced Requirements Tracing

• Clarified post-build configurability of

• Moved former SWS EcuM item describing the handling of sleep modes / shutdown targets to SRS

• Removed Defensive Behavior

• Updated RS\_BSWandFeature as

• Introduced new requirement to implement ECU degradation and

• Formal update to comply with the

• Extension of BswM in order to

• Extension of ComM in order to

Partial Networks concept.

implement the mode management relevant parts of the Partial Networks

implement the communication mode management relevant parts of the

EnhancedBSWAllocation

standard doc template • Introduced links to feature

• Editorial changes

requirements

information

level

some requirements

• Enhanced Traceability

• Editorial changes

RS\_Feature

documents

concept.

2 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-03-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

• The new module BswM (BSW Mode

• The EcuM-Flex (ECU State Manager

EcuM-Flex to support: Multi Core,

• Extension of the WdgM (Watchdog

• SRS\_ModeMgm\_09173 added for clarification of ECU State Manager

[\[2\]](#page-76-1) Flexible) which has freely

Alarm Clocks and Defensive

• New functionality within the

Manager [\[1\]](#page-76-0)).

configurable states.

Behaviour of BSWMs

• program flow monitoring • windowed watchdogs • Legal disclaimer revised

• BSW09088 removed due to

introduction of Bus-specific State Managers below Communication

• BSW09130 and BSW09131 removed due to direct initialization of the communication stack by the ECU

• BSW09170 and BSW09171 added for alive supervision during startup,

• SRS\_ModeMgm\_09172 added for clarification of Communication

• SRS\_ModeMgm\_09173 added for clarification of ECU State Manager

• Rephrased multiple requirements to clarify behavior and configuration

• Document meta information

• Small layout adaptations made

Manager [\[3\]](#page-76-2)) by:

[\[2\]](#page-76-1) behavior

Manager [\[4\]](#page-76-3)

State Manager [\[2\]](#page-76-1)

shutdown, and sleep

Manager [\[4\]](#page-76-3) behavior

[\[2\]](#page-76-1) behavior

classes

extended

3 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

Administration • Legal disclaimer revised

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Administration

Administration

• BSW09075 removed (moved to SRS

SRS\_ModeMgm\_09168 and SRS\_ModeMgm\_09169 created • References to OSEK OS replaced with references to AUTOSAR OS • Formal adjustments and glossary

• Legal disclaimer revised • Release Notes added • "Advice for users" revised • "Revision Information" added

General)

update

Administration • Initial Release

4 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

• New requirements

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-6-0) 7

[2 Conventions to be used](#page-6-1) 7

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-12-0) 13

[4.1 ECU State Manager \(EcuM\)](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.1 Common](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.1.1 Functional Requirements](#page-12-3) . . . . . . . . . . . . . . . 13 [4.1.2 Fixed](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.2.1 Functional Requirements](#page-21-0) . . . . . . . . . . . . . . . 22 [4.1.3 Flex](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.1.3.1 Functional Requirements](#page-27-1) . . . . . . . . . . . . . . . 28

[4.2 Watchdog Manager](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [4.2.1 Functional Overview](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [4.2.2 Functional Requirements](#page-33-2) . . . . . . . . . . . . . . . . . . . . 34 [4.2.2.1 Initialization](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . 34 [4.2.2.2 Normal Operation](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [4.2.2.3 Configuration](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [4.2.3 Fault Operation](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [4.3 Communication Manager](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [4.3.1 Functional Overview](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . 44 [4.3.2 Functional Requirements](#page-43-2) . . . . . . . . . . . . . . . . . . . . 44 [4.3.2.1 Normal Operation](#page-43-3) . . . . . . . . . . . . . . . . . . . . 44 [4.3.2.2 Configuration](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . 60

[4.4 Basic Software Mode Manager](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63 [4.4.1 Functional Overview](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . 63 [4.4.1.1 Interfaces between Mode -Requester, -Manager and](#page-63-0)

[5 Requirements Tracing](#page-73-0) 74

[6 References](#page-76-4) 77

6 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

[4.4.1.2 Relation of Modes](#page-64-0) . . . . . . . . . . . . . . . . . . . 65 [4.4.2 Functional Requirements](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [4.4.2.1 Normal Operation](#page-66-1) . . . . . . . . . . . . . . . . . . . . 67 [4.4.2.2 Configuration](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . 71

[-User](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

**Table of Contents**

<span id="page-6-0"></span>**1 Scope of Document**

leased;

the ECU.

defined in [REF].

Traceability.

for Traceability.

force of these words.

for all modules of the AUTOSAR mode management:

hardware watchdog in a suitable way;

the independent applications.

<span id="page-6-1"></span>**2 Conventions to be used**

document are to be interpreted as follows.

The goal of this document is to define the functional and non-functional requirements

• ECU State Manager [\[2\]](#page-76-1) (EcuM) which manages startup and shutdown of the ECU. This includes triggering the shutdown when all requests for run are re-

• Watchdog Manager [\[3\]](#page-76-2) (WdgM) which collects the indications of aliveness and correct execution order from the independent applications and relays them to the

• Communication Manager [\[4\]](#page-76-3) (ComM) which coordinates the communication of

• Basic Software Mode Manager (BswM) which organizes mode handling and

All modules are needed if more than one independent software component resides on

The location of these modules within the whole AUTOSAR ECU SW Architecture is

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[5\]](#page-76-5), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[5\]](#page-76-5), chapter Support

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

7 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

mode related interaction of SW-Cs and the BSW modules.

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

The glossary below includes acronyms and abbreviations relevant to Mode Manage-

Alive indication Indication that a supervised SW-C is alive - meaning active -

Application Applications are used synonymous to a SW-C. A SW-C may

5

8 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

provided from the SW-C itself to the Watchdog Manager [\[3\]](#page-76-2).

span several atomic SW-Cs. AUTOSAR provides the element of a "composition" to formally group several atomic SW-Cs of an application. A composition is used to structure the description and does not affect the generated code. Note: The atomic SW-Cs in a composition can still be mapped to different ECUs. Application Modes are therefore 'local' to an application but can be 'global' to several ECUs.

Active wake-up Wake-up caused by the ECU e.g. by a sensor.

an absolute requirement of the specification.

another vendor may omit the same item.

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

ment that are not included in the AUTOSAR Glossary [\[6\]](#page-76-6).

Acronym: Description:

the specification.

different course.

this label.

provides.)

Glossary

standardized by the Mode Managers in the BSW. The scope of an Application Mode is a limited number of SW-Cs that belongs to a logical Application. If a mode only affects one

An Application Mode may be distributed across multiple ECUs or may be local to one ECU depending on the distribution of the SW-C belonging to that application.

not standardized. It collects environmental data and Mode Requests via application-specific (non-standardized) interfaces from other SW-Cs. It can switch Application Modes (that are not controlled and standardized by the Mode Managers in the BSW). It can also request modes from other Mode Managers, specifically from Mode

by the Mode Manager in the BSW. A BSW Mode is always

mode requests via a standardized interface and controls functionality of other BSW modules accordingly. Examples are: LIN Schedule Table Switching, Enabling/Disabling

possible to send/receive, only receive, neither send nor

communication from a given user (e.g. a runnable requiring an operational communication stack). However, it can neither be assumed that the request will be fulfilled within a certain time nor that it will be fulfilled at all. The demander itself has to make sure that communication is indeed established, by using query functions or callbacks.

State Manager [\[2\]](#page-76-1). They represent a structured model that extends the power modes of the ECU with states and transitions to support necessary activities of software to

operational, i.e. not running. It comprises all meanings of off, sleeping, frozen, etc. Using this definition is beneficial since

machines that are running in the vehicle that are relevant to a particular entity, e.g. a SW-C, a BSW module, an

In its lifetime, an entity changes between a set of mutually exclusive modes. These changes are triggered by environmental data, e.g. signal reception, operation

enter/leave these power modes.

it has no predefined meaning.

application, a whole vehicle

invocation.

5

9 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

composition, it is an Application Mode.

Examples: Normal Operation, Limp Home

Examples: EcuM Modes, ComM Modes

Managers in the BSW.

local to one ECU.

I-PDU Groups, ...

receive.

4

Application Mode An Application Mode is a mode that is not controlled and

Application Mode Manager An Application Mode Manager is a SW-C therefore a priori

BSW Mode A BSW Mode is mode, which is controlled and standardized

BSW Mode Manager [\[1\]](#page-76-0) The BSW Mode Manager [\[1\]](#page-76-0) is a BSW module that collects

Communication mode Related to a physical channel or to a user, it indicates if it is

ECU state General term to indicate the states managed by the ECU

Inoperation An artificial word to describe the ECU when it is not

Mode A mode is a certain set of states of the various state

Low-power mode All power modes except "on" (full power).

Communication request A communication request indicates a demand for

Acronym: Description:

Component Template and implemented by the RTE [\[7\]](#page-76-7). A Mode Declaration Group defines a number of mutually exclusive modes. There is no hierarchy of modes within a

Each Mode Declaration Group describes only one aspect of the whole system. All modes of all Mode Declaration Groups on an ECU describe the abstract mode of the ECU. Similarly, all modes of all Mode Declaration Groups in a system describe the abstract mode of all ECUs in the system. (The mode is abstract because it cannot be physically accessed,

There is a standardized set of Mode Declaration Groups defined in the BSW, e.g. ComM, WdgM, EcuM. Each system designer is free to extend the number of Mode Declaration

Only one Mode Manager is allowed to switch the mode of an instance of a Mode Declaration Group. (Limitation in VFB

Examples of Mode Managers are: EcuM, ComM, WdgM and

Note: If a SW-C Mode Manager switches modes directly, the mode arbitration in the BSW Mode Manager [\[1\]](#page-76-0) cannot resolve conflicts. Thus, it is recommended to use multi-level mode arbitration, of SW-C mode Manager and BSW Mode

Groups and define his/her own modes in there.

module (and optionally additionally by an SW-C). The Mode Manager collects requests from Mode Requesters, arbitrates them and switches the mode of its

Mode Declaration Group(s) accordingly.

which contains a Mode Declaration Group.

Note: This is called Mode Port in SWS RTE [\[7\]](#page-76-7) -> To distinguish it from Mode Request Ports, we should call it

Mode Manager that requests the Mode Manager to switch to

For Mode Managers in the BSW the interface to send a Mode Request is a standardized client-server interface defined by the corresponding Mode Manager. Examples: Client-server interface ComM\_UserRequest with operation

For Application Mode Managers the interface can be any client-server or sender-receiver interface defined by the

requesting a mode from a Mode Manager. It can be a

For Mode Managers in the BSW the Mode Request Port is

Note: For EcuM, ComM and WdgM it is always a Provided

Client-Server or a Sender-Receiver Port.

Client-Server Port. For BswM it is a Required

Mode Declaration Group.

it just exists conceptually).

[\[8\]](#page-76-8)) Mode Manager A Mode Manager is a role that can be taken by either a BSW

BswM

Mode Port A Mode Port is port that has a Sender-Receiver Interface

Mode Request A Mode Request is some information communicated to a

Mode Request Port A Mode Request Port is a port with the special semantics of

5

10 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

Manager [\[1\]](#page-76-0)

Mode Switch Port

a certain mode.

Mode Manager.

standardized.

Sender-Receiver Ports.

RequestComMode(...).

4

Mode Declaration Group A Mode Declaration Group is defined in the Software

Acronym: Description:

the hardware design, the ECU can or cannot react to passive wake-up in this state (wakeability is not required in

bus or wakeup-line) to the ECU currently in focus.

A Port Group can be used to request all associated communication resources and to inquire their state. Thereby, the Port Group also defines a mapping between Application Ports and Communication Resources. Thus, the purpose of a port group is to have an abstraction of the required communication resources of that functionality

For example, an Application contains normal-operation functionality and limp-home functionality with reduced communication requirements. Then it is useful to define two Port Groups, A and B. A contains the ports that are necessary for the normal-operation functionality and B contains the ports for the limp-home functionality. Thereby, the Application can recognize the condition when the communication resources for normal operation are unavailable but are sufficient for limp home.

Port Groups are defined on SW-C composition level, which means that they may be distributed on several ECUs. The requests and indications for the Port Groups shall however only affect the portion of the Port Group that is local to an ECU. If distributed control of Port Groups is needed it can be handled on "Application Mode Management" level (above the RTE [\[7\]](#page-76-7)) using normal communication features.

off, sleep, standby, etc... The last two items can take several forms depending on hardware capabilities (reduced clock,

valid program sequence seen during valid execution of a

initialized and application software components are able to

shutdown. If the SLEEP state supports several sleep modes, the shutdown target shall indicate the chosen sleep mode.

ECU's capabilities. "Sleep mode" is the overall abstracted term for a variety of low-power modes that could exist at different CPU's, which have in common that they currently do

but power is still supplied, and if configured correctly, the ECU is wakeable. The SLEEP state provides a configurable set of sleep modes which typically are a trade off between power consumption and time to restart the ECU.

not perform code-execution, but are still powered.

be a member of multiple Port Groups.

realize the same functionality in the Application. A port can

4

Mode Requester A Mode Requester is an entity that requests modes from a

Mode User A Mode User is an entity that reacts on mode changes. OFF state ECU state. It denotes the unpowered ECU. Depending on

Passive wake-up Wakeup initiated by another ECU and propagated (e.g. by

Port Group A Port Group is a logical group of ports that are needed to

Power mode Hardware power mode of the ECU. Typically: on (full power),

Program flow monitoring Technique to detect errors that cause a divergence from the

RUN state ECU state. The ECU is fully functional, all BSW modules are

Shutdown target The chosen low-power state (OFF, SLEEP) for the next

Sleep mode The term "mode" is related to the current availability of the

SLEEP state ECU state. It is an energy saving state: no code is executed

5

11 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

program.

run.

peripheral standby, etc.).

Mode Switch Port Favored replacement of phrase Mode Port

Mode Manager.

this state).

Acronym: Description:

the monitoring of the Watchdog Manager [\[3\]](#page-76-2). Each supervised entity has exactly one identifier. A supervised entity denotes a collection of checkpoints within a software component or basic software module. There may be zero, one or more supervised entities in a software component or

the Communication Manager [\[4\]](#page-76-3). A user may be a runnable entity, a SW-C/BSW or even a group of SW-Cs/BSWs, which acts as a single unit towards the ECU State Manager [\[2\]](#page-76-1)

standardized by the Mode Managers in the BSW. The scope of a Vehicle Mode is the whole vehicle. If a mode affects

A Vehicle Mode is by definition distributed across the whole

Example: Transport Mode, Power Saving Mode, Ignition On,

or a toggling IO line can be wake-up events. Similarly, the internal SW representation, e.g. an interrupt, may also be

basic software module.

and the Communication Manager [\[4\]](#page-76-3).

multiple compositions, it is a Vehicle Mode.

Mode Manager that switches Vehicle Modes.

4

Supervised Entity A supervised entity is a software entity which is included in

User Concept for requestors of the ECU State Manager [\[2\]](#page-76-1) and of

vehicle.

Ignition Off

last wake-up.

called a wake-up event.

events is called a wake-up source.

Vehicle Mode A Vehicle Mode is a mode that is not controlled and

Vehicle Mode Manager A Vehicle Mode Manager is a special kind of Application

Wake-up event A physical event which causes a wake-up. A CAN message

Wake-up reason The wake-up event being actually the cause of the current/

Wake-up source The peripheral or ECU component which deals with wake-up

**Table 3.1: Acronyms**

**Table 3.2: Abbreviations**

12 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

Acronym: Description: State/communication requestor See User.

Abbreviation: Description: BSW Basic Software

BswM Basic Software Mode Manager ComM Communication Manager [\[4\]](#page-76-3)

DEM Diagnostic Event Manager EcuM ECU State Manager [\[2\]](#page-76-1) FiM Function Inhibition Manager

RE Runnable Entity SW-C Software Component WdgM Watchdog Manager [\[3\]](#page-76-2)

DCM Diagnostic Communication Manager [\[4\]](#page-76-3)

Abbreviations

<span id="page-12-0"></span>**4 Requirements Specification**

modules including startup of the OS;

<span id="page-12-1"></span>**4.1 ECU State Manager (EcuM)**

and the transitions between these states.

<span id="page-12-3"></span>**4.1.1.1 Functional Requirements**

**4.1.1.1.1 Configuration (Common)**

ification>.

ment;

dling.

<span id="page-12-2"></span>**4.1.1 Common**

*Description:*

This chapter describes all requirements driving the work to define the <Name of Spec-

• the ECU State Manager [\[2\]](#page-76-1), controlling the startup phase of AUTOSAR BSW

• the Communication Manager [\[4\]](#page-76-3), in charge of the network resource manage-

• the Watchdog Manager [\[3\]](#page-76-2), responsible for triggering the watchdog based on the

• the Basic Software Mode Manager, responsible for supporting the mode han-

The ECU State Manager [\[2\]](#page-76-1) is a basic software module that manages the ECU states

It manages all wake-up events and configures the ECU for SLEEP when requested.

power-consumption, thus allowing efficient energy management for the ECU.

The ECU State Manager [\[2\]](#page-76-1) shall support individual preparation-activities and transitions to bring up the ECU or put it into a decreased power mode (low-power mode, e.g. sleep / standby). By a well defined usage of ECU State Manager [\[2\]](#page-76-1) features and capabilities, this module can then be used to perform a pre-defined strategy of

<span id="page-12-4"></span>**[SRS\_ModeMgm\_09122] Configuration of users of the ECU State Manager [\[2\]](#page-76-1)** d

5

13 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

Requests from unknown sources are ignored.

Users, indicating the operational needs of individual software components, shall be pre compile time configurable attributes of the ECU State Manager [\[2\]](#page-76-1).

The Mode Management cluster is in charge of four Basic Software modules:

aliveness status and control flow status of application software.

In the following, requirements will be assigned to each of these modules.

4

This requirement supports static administration of (known) state requestors on

It shall be possible to configure in pre-compile time which wake-up sources are relevant in which sleep mode, provided that they can be actually assigned to a sleep mode (i.e. they will be enabled when the ECU enters that particular sleep

All users are known and configured at compile-time.

the ECU; it supports also testing and documentation.

<span id="page-13-1"></span>**[SRS\_ModeMgm\_09100] Selection of wake-up sources shall be configurable** d

*Rationale:* Wake-up sources cannot be standardized in detail. Their mapping to use cases cannot be standardized neither. Therefore this flexibility is needed.

<span id="page-13-0"></span>**[SRS\_ModeMgm\_09104] ECU State Manager [\[2\]](#page-76-1) shall take over control after OS**

5

14 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

- Provide services after OS-shutdown.

- Startup/shutdown symmetry.

After OS shutdown, additional shutdown activities shall be taken like preparing hardware for the next wake-up. Finally the ECU has to be switched off or put into a sleep mode. This shall be the task of the ECU State Manager [\[2\]](#page-76-1).

• reception of a CAN frame,

• either CAN frames or direct inputs,

• direct input(s),

configuration parameter.

c*[\(RS\\_BRF\\_01496,](#page-75-1) [RS\\_BRF\\_01104,](#page-73-1) [RS\\_BRF\\_01448\)](#page-74-0)*

• etc.

–

**4.1.1.1.2 Normal Operation (Common)**

Depending on the ECU, the allowed wake-up source may vary:

Which wake-up source has to be activated in which sleep mode, is then a

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

**shutdown** d

*Description:*

*Rationale:*

*Dependencies:* –

*Use Case:* –

*Dependencies:* Requesting and releasing states.

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

mode).

4

<span id="page-14-1"></span>**[SRS\_ModeMgm\_09128] Several shutdown targets shall be supported** d

The ECU State Manager [\[2\]](#page-76-1) shall offer the following targets for shutting down

The default target shall be defined by configuration. It can be overridden by an

Several Sleep Modes may be supported (SRS\_ModeMgm\_09119)

*Rationale:* Allow trade off between energy consumption and time to wake-up/startup the

<span id="page-14-0"></span>**[SRS\_ModeMgm\_09270] The ECU State Manager [\[2\]](#page-76-1) shall provide a service for**

<span id="page-14-2"></span>**[SRS\_ModeMgm\_09271] The ECU State Manager [\[2\]](#page-76-1) shall provide a service for**

15 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide a service for the selection of the

*Rationale:* The application needs to control which shutdown target shall be used.

*Use Case:* – *Dependencies:* –

–

c*[\(RS\\_BRF\\_01096,](#page-73-2) [RS\\_BRF\\_01448\)](#page-74-0)*

the ECU: Power Off Reset of ECU Sleep Modes

API-service.

*Dependencies:* [SRS\_ModeMgm\_09119], [SRS\_ModeMgm\_09118]

shutdown target to the application.

c*[\(RS\\_BRF\\_01096,](#page-73-2) [RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

c*[\(RS\\_BRF\\_01096,](#page-73-2) [RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

**the retrieval of the current shutdown target** d

ECU.

–

**the selection of the shutdown target** d

–

*Supporting Material:*

*Description:*

*Use Case:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide a service for the retrieval of the

*Rationale:* The application might need to check whether the appropriate shutdown target

current shutdown target to the application.

<span id="page-15-1"></span>**[SRS\_ModeMgm\_09119] Several sleep modes shall be available** d

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall be able to handle a pre-defined (either pre-compile or link-time configuration) set of sleep modes.

*Rationale:* Support portability of system-strategies according to increased inoperation

- The hardware has to support several sleep modes.

<span id="page-15-0"></span>**[SRS\_ModeMgm\_09102] API for selecting the sleep mode shall be provided** d

which will be chosen for next ECU shutdown.

The ECU State Manager [\[2\]](#page-76-1) shall provide an API to select the sleep mode

Application needs a way to select the next shutdown target. However, the decision to start the shutdown process will be totally independent from the call

to choose the actual target sleep mode of the shutdown process.

<span id="page-15-2"></span>**[SRS\_ModeMgm\_09272] The ECU State Manager [\[2\]](#page-76-1) shall provide a service for**

16 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

Whenever a decision to go to sleep is taken (which is independent from the use of this API; see rather SRS\_ModeMgm\_09072, SRS\_ModeMgm\_09115, SRS\_ ModeMgm\_09165, SRS\_ModeMgm\_09166, SRS\_ModeMgm\_09114 and SRS\_ModeMgm\_09116), the current active sleep mode selection shall be used

is selected

c*[\(RS\\_BRF\\_01096,](#page-73-2) [RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

- Interface of MCU-driver.

mechanism.

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

of this API.

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

**the retrieval of the last sleep targets** d

–

*Use Case:* – *Dependencies:* –

*Use Case:* –

*Dependencies:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide a service for the retrieval of the last

*Rationale:* The application might execute different actions depending on the last shutdown

The ECU State Manager [\[2\]](#page-76-1) shall provide the means (explicit API or procedure) to force starting the shutdown process SRS\_ModeMgm\_09114. This feature

shall not be available to the application, but only accessible by BSW.

*Use Case:* Force ECU to shutdown because it is assumed that this ECU does not work properly. Putting it into defined testing condition. *Dependencies:* [SRS\_ModeMgm\_09114] Starting/invoking the shutdown process.

<span id="page-16-1"></span>**[SRS\_ModeMgm\_09017] The ECU State Manager [\[2\]](#page-76-1) shall provide an API to query**

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide an API to query the current ECU

*Rationale:* Basic functionality. SW may behave differently depending on current ECU state.

<span id="page-16-2"></span>**[SRS\_ModeMgm\_09136] The ECU State Manager [\[2\]](#page-76-1) shall be the receiver of all**

propagate the information to other concerned components. 5

17 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The ECU State Manager [\[2\]](#page-76-1) shall be the receiver of all wake-up events which

occur on its ECU; it shall react appropriately (e.g. ECU wake-up) and

sleep targets to the application.

<span id="page-16-0"></span>**[SRS\_ModeMgm\_09072] ECU shutdown shall be forced** d

*Rationale:* Controlled de-initialization of basic software.

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01056,](#page-73-3) [RS\\_BRF\\_01448\)](#page-74-0)*

target.

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

–

state.

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

**the current ECU state** d

*Use Case:* – *Dependencies:* –

**wake-up events** d

*Description:*

*Supporting Material:*

4

<span id="page-17-1"></span>**[SRS\_ModeMgm\_09098] Storing the wake-up reasons shall be available** d

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall be able to store the current wake-up reason. *Rationale:* Storing the wake-up reason in one module and give every module (BSWs and SWCs) the possibility to query the wake-up reason.

<span id="page-17-0"></span>**[SRS\_ModeMgm\_09097] The ECU State Manager [\[2\]](#page-76-1) module shall start a timeout**

The ECU State Manager [\[2\]](#page-76-1) module shall start a timeout

If a valid message is received before the timeout expires, the timer

ECU State Manager [\[2\]](#page-76-1) shall enable the hardware devices (Controller,

bus system by an extra callout function and shall poll the bus driver

but not forwarded to the upper layer before wakeup validation.

5

18 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

wake-up indication from the bus driver

(ComMChannel) wake-up.

Transceiver) of the

Retrieve the last wake-up reason by means of an external diagnostic tool.

Some behaviors (Application mode management may be triggered by the wake

(T\_wake\_up\_timeout greater than zero, statically configurable) after receiving a

shall be stopped and the ECU State Manager [\[2\]](#page-76-1) module indicates a system

if a valid message is received. Messages shall be received by the bus driver

The ECU State Manager [\[2\]](#page-76-1) module shall indicate a system channel wake-up

first wake-up indication from the bus driver is confirmed by a subsequent 5

*Rationale:* Unambiguous and defined behavior at wake-up events.

*Dependencies:* [SRS\_ModeMgm\_09113], [SRS\_ModeMgm\_09097]

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01496,](#page-75-1) [RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* –

–

up

–

**after receiving a wake-up indication** d

channel

only if the

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

4

validation, again by an extra callout function.

ECU State Manager [\[2\]](#page-76-1)

is immediately confirmed.

meaningless signals

wake-up

wake-up

–

c*[\(RS\\_BRF\\_01104,](#page-73-1) [RS\\_BRF\\_01448\)](#page-74-0)*

*Rationale:* For diagnostics purposes.

–

c*[\(RS\\_BRF\\_01056,](#page-73-3) [RS\\_BRF\\_01448\)](#page-74-0)*

**the retrieval of the selected reset modality** d

selected

the wake-up reason.

*Rationale:*

*Supporting Material:*

**vided** d

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

4 valid message within T\_wake\_up\_timeout. In case no validation is possible,

module shall disable the hardware devices, which have been enabled for

If T\_wake\_up\_timeout is set to 0, validation process is disabled and the

Avoiding wake-up because of erroneous signals (e.g. spikes). If a wake-up occurs but no succeeding activity can be detected on the physical channel, the wake-up is not considered, in order to save power. Communication items are

forwarded only after validation, in order not to forward inconsistent or

<span id="page-18-0"></span>**[SRS\_ModeMgm\_09126] An API for querying the wake-up reason shall be pro-**

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide an API for querying the wake-up

*Use Case:* At initialization, application needs to perform different treatments depending on

<span id="page-18-1"></span>**[SRS\_ModeMgm\_09274] The ECU State Manager [\[2\]](#page-76-1) shall provide a service for**

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide a service for the retrieval of the

*Rationale:* The application might need to check if the appropriate shutdown target is

5

19 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

selected reset modality to the application.

event causing the last ECU wake-up.

4

<span id="page-19-0"></span>**[SRS\_ModeMgm\_09101] An API to query the reset reason shall be provided** d

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide an API to query the reason of the

reset was intentional or unintentional.

the selection of the boot target.

previous resets to the application.

*Rationale:* This feature is needed for setting up different startup scenarios depending if the

<span id="page-19-2"></span>**[SRS\_ModeMgm\_09276] The ECU State Manager [\[2\]](#page-76-1) shall provide a service al-**

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide a service to the application allowing

*Rationale:* The application might need to initiate a reset and make the system branch into

<span id="page-19-1"></span>**[SRS\_ModeMgm\_09275] The ECU State Manager [\[2\]](#page-76-1) shall provide a service for**

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide a service for querying the time of

*Rationale:* The application might need to track the reset time for diagnostic purposes.

20 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Supporting Material:*

–

c*[\(RS\\_BRF\\_01056,](#page-73-3) [RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* Reset loop detection.

–

c*[\(RS\\_BRF\\_01056,](#page-73-3) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01056,](#page-73-3) [RS\\_BRF\\_01448\)](#page-74-0)*

**querying the time of previous resets** d

–

c*[\(RS\\_BRF\\_01056,](#page-73-3) [RS\\_BRF\\_01448\)](#page-74-0)*

**lowing the selection of the boot target** d

the bootloader.

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

last reset.

<span id="page-20-2"></span>**[SRS\_ModeMgm\_09127] The ECU State Manager [\[2\]](#page-76-1) shall de-initialize Basic Soft-**

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall de-initialize Basic Software modules where

<span id="page-20-1"></span>**[SRS\_ModeMgm\_09116] Requesting and releasing the RUN state shall be pro-**

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide services to request and release the

further proceed with the shutdown process.

*Dependencies:* [SRS\_ModeMgm\_09115] Evaluate condition to stay in the RUN state.

Please note that the Specification of ECU State Manager [\[2\]](#page-76-1) with fixed state machine

The ECU State Manager [\[2\]](#page-76-1) Fixed is a variant of the EcuM which has a fixed set of states: OFF, RUN, SLEEP and transient states: STARTUP, WAKEUP, SHUTDOWN).

21 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The decision to hold an ECU in the RUN state is always related to the application context, which cannot be standardized. Therefore the ECU State Manager [\[2\]](#page-76-1) needs to get "user-requests" from application perspective to be aware of the current situation. It is recommended that independent applications

(SWCs), having independent RUN state needs, shall control their "user request" by usage of the provided interface of the ECU State Manager [\[2\]](#page-76-1).

A wake-up event (e.g. door contact) related with a preheating functionality of the catalytic exhaust system occurs on the ECU which covers and controls this feature by software. With this wake-up event, a request to enter the RUN state on this ECU shall be established at the ECU State Manager [\[2\]](#page-76-1). As soon as the preheating is finished, the preheating functionality shall release its demand to stay in the RUN state. If no other application software components on this ECU are requesting to stay in the RUN state, the ECU State Manager [\[2\]](#page-76-1) will

**ware modules where appropriate during the shutdown process** d

appropriate during the shutdown process.

*Rationale:* Coordinated ECU shutdown.

*Dependencies:* [SRS\_ModeMgm\_09147]

–

c*[\(RS\\_BRF\\_01096,](#page-73-2) [RS\\_BRF\\_01448\)](#page-74-0)*

–

is not part of this Release anymore.

In detail, the ECU State Manager [\[2\]](#page-76-1) Fixed:

c*[\(RS\\_BRF\\_01096,](#page-73-2) [RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

RUN state.

*Use Case:* –

*Supporting Material:*

**vided** d

*Rationale:*

*Use Case:*

*Supporting Material:*

<span id="page-20-0"></span>**4.1.2 Fixed**

• is responsible for the initialization and de-initialization of all basic software mod-

• cooperates with the so-called Resource Managers (e.g. the Communication Man-

.

<span id="page-21-2"></span>**[SRS\_ModeMgm\_09120] Configuration of initialization process of Basic Soft-**

The ECU State Manager [\[2\]](#page-76-1) shall have knowledge about the

<span id="page-21-3"></span>**[SRS\_ModeMgm\_09147] Configuration of de-initialization process of Basic Soft-**

5

<span id="page-21-1"></span><sup>1</sup>This mechanism is intended to wake-up the ECU after a certain time-period automatically, if no other wake-up reasons have occurred, in order to transfer the ECU into another sleep mode, which may be

22 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The Basic Software modules with their de-initialization routines and their de-initialization order shall be pre-compile time configurable attributes of the

initialization demands of the Basic Software modules.

Display driver, into the startup sequence.

The Basic Software modules with their initialization routines and their

initialization order shall be pre-compile time configurable attributes of the ECU

initialization-routines from Basic Software modules and their predecessors and successor relationships. However, it shall be possible to adapt the concrete initialization process of the ECU State Manager [\[2\]](#page-76-1) to the project specific

System A requires the initialization of the watchdog driver as soon as possible to monitor the system startup whereas in system B the watchdog driver shall be

initialized last, in order to avoid resets based on long lasting hardware initializations. Integration of supplier specific driver (complex driver), e.g.

ules, including OS and RTE [\[7\]](#page-76-7);

• Time triggered increased inoperation [1](#page-21-1)

State Manager [\[2\]](#page-76-1).

c*[\(RS\\_BRF\\_01096,](#page-73-2) [RS\\_BRF\\_01152,](#page-73-4) [RS\\_BRF\\_01448\)](#page-74-0)*

ECU State Manager [\[2\]](#page-76-1).

related to further decreased capabilities and power-consumption.

<span id="page-21-0"></span>**4.1.2.1 Functional Requirements**

**ware modules shall be available** d

–

**ware modules shall be provided** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

**4.1.2.1.1 Configuration (EcuM Fixed)**

ager [\[4\]](#page-76-3)) to shut down the ECU when needed;

4

de-initialization demands of the Basic Software modules.

<span id="page-22-1"></span>**[SRS\_ModeMgm\_09146] Configuration of time triggered increased inoperation**

*Rationale:* Making this feature configurable will save resources on ECUs which do not

<span id="page-22-0"></span>**[SRS\_ModeMgm\_09001] The number and names of main states and the transi-**

*Description:* The number and names of main states and the transitions between main states

<span id="page-22-2"></span>**[SRS\_ModeMgm\_09173] A Run State shall have a minimum duration** d

23 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The ECU State Manager [\[2\]](#page-76-1) shall have knowledge about the

de-initialization-routines from Basic Software modules and their predecessors and successor relationships. However, it shall be possible to adapt the concrete de-initialization process of the ECU State Manager [\[2\]](#page-76-1) to the project specific

It shall be possible to enable or disable the time triggered increased inoperation

at pre compile time. This feature shall stay of course disabled if the time triggered increased inoperation is not supported by the hardware (the wake-up/ sleep capability and several sleep modes should be available on the ECU; see

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

**shall be provided** d

*Use Case:* valid

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

–

c*[\(RS\\_BRF\\_01152,](#page-73-4) [RS\\_BRF\\_01448\)](#page-74-0)*

SRS\_ModeMgm\_09118

*Dependencies:* [SRS\_ModeMgm\_09119] ,[SRS\_ModeMgm\_09118]

need it.

**4.1.2.1.2 Normal Operation (EcuM Fixed)**

**tions between main states shall be standardized.** d

shall be standardized.

*Rationale:* The state machine is standardized. *Use Case:* Relocatability of software components.

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

–

After entering the Run state, the ECU State Manager [\[2\]](#page-76-1) shall maintain this state for a minimum amount of time. The minimum duration to stay in Run state

The ECU State Manager [\[2\]](#page-76-1) has to stay in Run state for a period of time in order to avoid immediate shutdown and to give users the chance/time to

After the release of the last request for RUN state OR if the BSW forces the shutdown, the ECU State Manager [\[2\]](#page-76-1) shall leave the RUN state and start /

The ECU State Manager [\[2\]](#page-76-1) is the BSW module controlling the states of the ECU. Therefore the ECU State Manager [\[2\]](#page-76-1) is responsible to initiate the state

The ECU State Manager [\[2\]](#page-76-1) shall initialize the Basic Software modules. When the init process has finished, the RUN state shall be entered. Nevertheless, the ECU State Manager [\[2\]](#page-76-1) is not responsible for the initialization of the application

<span id="page-23-1"></span>**[SRS\_ModeMgm\_09114] Starting/invoking the shutdown process shall be pro-**

Defined responsibility to initiate the shutdown process.

<span id="page-23-0"></span>**[SRS\_ModeMgm\_09113] Initialization of Basic Software modules shall be done** d

software components; this responsibility lies with the RTE [\[7\]](#page-76-7).

24 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Rationale:* Organize the initialization process of the BSW modules and give SWCs the

possibility to request the RUN state.

*Dependencies:* [SRS\_ModeMgm\_09120], [SRS\_ModeMgm\_09173]

*Use Case:* Defined initialization process of the basic software architecture.

*Description:*

*Rationale:*

*Supporting Material:*

**vided** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

*Use Case:* –

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

transitions.

–

c*[\(RS\\_BRF\\_1096,](#page-76-9) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01096,](#page-73-2) [RS\\_BRF\\_01448\)](#page-74-0)*

shall be configurable.

request RUN themselves

*Dependencies:* [SRS\_ModeMgm\_09113] ,[SRS\_ModeMgm\_09114]

invoke the shutdown process.

*Dependencies:* [SRS\_ModeMgm\_09072] ,[SRS\_ModeMgm\_09173]

<span id="page-24-1"></span>**[SRS\_ModeMgm\_09009] The ECU State Manager [\[2\]](#page-76-1) shall provide the ability to execute external, statically-configured code at each transition between ECU**

*Use Case:* Launching initialization/de-initialization routines when entering/leaving the RUN

<span id="page-24-0"></span>**[SRS\_ModeMgm\_09118] The ECU State Manager [\[2\]](#page-76-1) shall provide a mechanism**

It shall be a configurable feature of the ECU State Manager [\[2\]](#page-76-1)

several sleep modes are available on the ECU.

the ECU, while the ECU is not needed in the system.

user-requests are detected on this unit.

*Dependencies:* [SRS\_ModeMgm\_09119] ,[SRS\_ModeMgm\_09146]

The ECU State Manager [\[2\]](#page-76-1) shall provide the ability to execute external, statically-configured code at each transition between ECU states.

This will be likely implemented by a callback when entering/leaving ECU states.

The ECU State Manager [\[2\]](#page-76-1) shall provide a mechanism to enter a step by step decreasing power mode (sleep modes), based on timeouts. This mechanism can only be available if the wake-up/sleep capability is available on the ECU;

If the ECU provides a set of different sleep modes, it should be possible to define a time-triggered sequence to change the sleep modes without additional interaction from outside of the ECU. It is assumed that the different sleep modes represent a different level of low-power consumption. The change of sleep mode should lead into a step by step decreasing power-consumption of

If the car is left for a longer time - e.g. 3 days typically - more and more systems are shut off to save energy. The saving effect can be increased by shutting off more and more resources of the ECU itself: PLLs, clocks, sensors, etc. The aliveness of a comfort-body unit (ECU), for example, is not needed the whole time, because the user doesn't place any requests on the functionality of

this unit (e.g. pressing a button) while the system is running. After a

using the time triggered increased inoperation mechanism, while no

immediately before. The longer the system is not in usage, the

25 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

(configurable) period of time this unit could reduce its power consumption by entering a given sleep mode. Further it goes down in power-consumption by

Build up a system strategy with shortened startup, if the system was in usage

power-consumption is reduced by means of the time triggered increased inoperation, but as a consequence also the time for startup increases.

**states** d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

–

c*[\(RS\\_BRF\\_01184,](#page-73-5) [RS\\_BRF\\_01448\)](#page-74-0)*

*Dependencies:* –

*Rationale:* Basic Functionality.

state.

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

**to enter a step by step decreasing power mode** d

<span id="page-25-0"></span>**[SRS\_ModeMgm\_09115] The ECU State Manager [\[2\]](#page-76-1) shall include a mechanism**

*Dependencies:* [SRS\_ModeMgm\_09116] Requesting and releasing the RUN state.

is decreased (i.e. Stop of RTE [\[7\]](#page-76-7); Stop of OS).

*Use Case:* A digital filter algorithm that does not have the knowledge when its functionality is needed but needs to perform activities to prepare for shutdown.

*Dependencies:* [SRS\_ModeMgm\_09001], [SRS\_ModeMgm\_09116], [SRS\_ModeMgm\_09165],

<span id="page-25-2"></span>**[SRS\_ModeMgm\_09165] The ECU State Manager [\[2\]](#page-76-1) shall provide services to**

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide services to request and release the

5

26 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

<span id="page-25-1"></span>**[SRS\_ModeMgm\_09164] Shutdown synchronization for SW-Components shall**

When leaving the RUN state, the ECU State Manager [\[2\]](#page-76-1) shall provide a synchronization point for SWCs shutdown by defining a POST-RUN state. In

This state can only be entered when all users have released their RUN request. It is expected that the users release their POST-RUN request after finalization

This state will be requested by SWCs needing shutdown synchronization to perform shutdown activities that are required before their access to resources

this state, BSW and the underlying hardware are still fully functional.

of their shutdown preparation activities, thus allowing the subsequent

The ECU State Manager [\[2\]](#page-76-1) shall include a mechanism to evaluate the condition to stay in the RUN state, derived from current demands of the

The ECU State Manager [\[2\]](#page-76-1) is responsible for managing the ECU states. Therefore, it is necessary to evaluate the condition to stay in the RUN state, which has to be in relationship with the needs of the application software

**to evaluate the condition to stay in the RUN state** d

application on the ECU.

de-initialization of BSW.

[SRS\_ModeMgm\_09166]

components.

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

**request and release the POST-RUN state** d

POST-RUN state.

*Description:*

*Rationale:*

*Supporting Material:*

**be supported** d

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

4

<span id="page-26-1"></span>**[SRS\_ModeMgm\_09166] The ECU State Manager [\[2\]](#page-76-1) shall evaluate the condition**

*Dependencies:* [SRS\_ModeMgm\_09164] ,[SRS\_ModeMgm\_09116], [SRS\_ModeMgm\_09165]

The ECU State Manager [\[2\]](#page-76-1) shall support a sequence consisting of:

without OS context. This behaviour will be called "wake-sleep operation" in the

A cyclic wake-up by a timer-event, which should only do a short check of system wake-up conditions of non wakeable-sources (standard IO-ports) or

execute a cyclic alive-feedback to customer, like i.e. a blinking LED.

5

27 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

<span id="page-26-0"></span>**[SRS\_ModeMgm\_09145] Wake-sleep operation shall be supported** d

context of the ECU State Manager [\[2\]](#page-76-1).

• execution of limited jobs (see use case)

The ECU State Manager [\[2\]](#page-76-1) shall include a mechanism to evaluate the condition to stay in the POST-RUN state, derived from current demands of the

The ECU State Manager [\[2\]](#page-76-1) is responsible for managing the ECU states. Therefore, it is necessary to evaluate the condition to stay in the POST-RUN state, which has to be in relationship with the needs of the application software

*Dependencies:* [SRS\_ModeMgm\_09164],[SRS\_ModeMgm\_09166]

application on the ECU.

• partial startup

• quick shutdown

components.

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

*Rationale:* Energy saving.

The decision to hold an ECU in the POST-RUN state is always related to the application context, which cannot be standardized. Therefore the ECU State Manager [\[2\]](#page-76-1) needs to get "user-requests" from application perspective to be aware of the current situation. It is recommended that independent applications (SWCs), having independent POST-RUN state needs, shall control their "user request" by usage of the provided interface of the ECU State Manager [\[2\]](#page-76-1).

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Dependencies:* –

*Use Case:* –

*Use Case:* –

–

c*[\(RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

**to stay in the POST-RUN state** d

4

The ECU State Manager [\[2\]](#page-76-1) Flex is a variant of the EcuM which can control the ECUstates in a very flexible way (partial run of BSW and Applications). This provides the basis to implement project specific energy saving strategies. To do so, it make use of

<span id="page-27-2"></span>**[SRS\_ModeMgm\_09234] The EcuM shall handle the initialization of Basic Soft-**

<span id="page-27-3"></span>**[SRS\_ModeMgm\_09235] The ECU State Manager [\[2\]](#page-76-1) shall offer two targets for**

*Rationale:* Allow trade off between energy consumption and time to wake-up/startup the

5

28 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The ECU State Manager [\[2\]](#page-76-1) shall offer at least the following targets for shutting

The default target shall be defined by configuration. There shall be an interface

*Description:* The EcuM handles initialization until the mode management by the BswM

*Use Case:* Defined initialization process of the basic software architecture.

*Supporting Material:*

<span id="page-27-0"></span>**4.1.3 Flex**

**ware modules** d

*Supporting Material:*

*Description:*

–

the BswM (Basic Software Mode Manager).

**4.1.3.1.1 Normal Operation (EcuM Flexible)**

starts.

*Dependencies:* [SRS\_ModeMgm\_09120]

–

c*[\(RS\\_BRF\\_01096,](#page-73-2) [RS\\_BRF\\_01448\)](#page-74-0)*

down the ECU: • Power Off • ECU Reset

to change the target.

ECU.

**shutting down the ECU** d

*Rationale:* Organize the initialization process of the BSW.

<span id="page-27-1"></span>**4.1.3.1 Functional Requirements**

c*[\(RS\\_BRF\\_01104,](#page-73-1) [RS\\_BRF\\_01184,](#page-73-5) [RS\\_BRF\\_01448\)](#page-74-0)*

4

<span id="page-28-0"></span>**[SRS\_ModeMgm\_09185] A persistent Alarm Clock used by local SW-Cs shall be**

*Rationale:* Allow internal wakeup requests based on time to leave a sleep state instead of

<span id="page-28-1"></span>**[SRS\_ModeMgm\_09186] Alarm Clock shall be active while the ECU is powered** d

*Rationale:* It is whether possible to estimate passed time while the ECU has been not

29 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

powered nor to initiate any action in this case.

The used time base shall count time while the ECU is powered.

Each (re-) connect to a power supply shall reset the internal time to Zero, cancel all former active alarms and restart the time counting immediately.

It is not necessary to keep armed alarms in memory during a powerless phase.

The ECU State Manager [\[2\]](#page-76-1) shall provide a persistent alarm clock that tracks time and remains "active" even during sleep and allows for wakeup services to be requested based on a future time to guarantee the ECU is in a RUN state if

Persistence does not mean non volatile during a powerless phase, but it shall be persistent while the ECU is in any sleep mode and still connected to a power

valid shutdown after error, valid shutdown for flashing

c*[\(RS\\_BRF\\_1096,](#page-76-9) [RS\\_BRF\\_01488,](#page-75-0) [RS\\_BRF\\_01448\)](#page-74-0)*

requested by a local SW-C.

only external I/O events.

Covered feature request:

• RS\_BRF\_00196 (Alarm Clock)

*Dependencies:* SRS\_ModeMgm\_09186

supply.

*Use Case:*

*Supporting Material:*

**provided** d

*Description:*

*Supporting Material:*

*Use Case:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Description:*

*Supporting Material:*

*Dependencies:* –

**4.1.3.1.2 Alarm Clock**

–

<span id="page-29-0"></span>**[SRS\_ModeMgm\_09187] In Case of wakeup, all the alarm clock shall be canceled**

*Description:* When the ECU is waking up, all alarms of the alarm clock shall be canceled.

<span id="page-29-1"></span>**[SRS\_ModeMgm\_09188] In Case of startup, all the alarm clock shall be canceled**

*Description:* When the ECU is going through a power on reset, all alarms of the alarm clock

<span id="page-29-2"></span>**[SRS\_ModeMgm\_09189] Consecutive requests shall honor the earliest expiring**

<span id="page-29-3"></span>**[SRS\_ModeMgm\_09190] The alarm clock service shall allow setting an alarm rel-**

30 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Description:* Consecutive requests shall honor the earliest expiring alarm only.

**ative to the current time using a time resolution of seconds** d

This avoids undesired behavior in case of unexpected events which wakes up the ECU. The SW-Cs are responsible to arm the alarm clock while they are

This avoids undesired behavior in case of unexpected events which wakes up the ECU. The SW-Cs are responsible to arm the alarm clock while they are

This avoids undesired behavior in case of unexpected events which wakes up the ECU. The SW-Cs are responsible to arm the alarm clock while they are

d

d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**alarm only** d

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

executed.

shall be canceled.

executed.

executed.

–

–

–

The alarm clock service shall allow setting an alarm relative to the current time using a time resolution of seconds. There is no access restriction except that is allowed only to use this interface while the ECU is leaving the RUN mode

<span id="page-30-1"></span>**[SRS\_ModeMgm\_09199] The alarm clock service shall allow setting an alarm ab-**

while the ECU is leaving the RUN mode (POSTRUN).

<span id="page-30-0"></span>**[SRS\_ModeMgm\_09194] The alarm clock service shall allow setting the clock** d

<span id="page-30-2"></span>**[SRS\_ModeMgm\_09277] The ECU State Manager [\[2\]](#page-76-1) shall provide an alarm clock**

31 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

clocks (e.g. received by a GPS receiver).

**service which shall allow the retrieval of clock values** d

*Rationale:* The SW-Cs shall be able to synchronize the alarm clock with other time

The alarm clock service shall allow setting the clock. There is no access restriction. This could be used to synchronize the alarm clock with any other

The alarm clock service shall allow setting an alarm absolute by using an absolute time (but relative to start of the timer) with a resolution of seconds. There is no access restriction except that is allowed only to use this interface

**solute by using an absolute time with a resolution of seconds** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

(POSTRUN).

–

–

sources.

–

*Rationale:* The SW-Cs shall be able to set an alarm

*Rationale:* The SW-Cs shall be able to set an alarm

*Description:* The ECU State Manager [\[2\]](#page-76-1) shall provide an alarm clock service to the application which shall allow the retrieval of clock values

<span id="page-31-0"></span>**[SRS\_ModeMgm\_09236] There shall be one instance of the function EcuM\_Init**

between the different cores by means of the OS service "GetCoreID".

architecture is to have one binary file, hence "EcuM\_Init" exists only once.

• One core starts the other cores while the other cores do not start further

*Description:* There shall be one instance of the function EcuM\_Init that distinguishes

• Core specific hardware initialisation

<span id="page-31-1"></span>**[SRS\_ModeMgm\_09237] RTE [\[7\]](#page-76-7)\_Start shall be called on each core.** d

much more than a "macro layer" as it now is.

AUTOSAR Specification of Multi-Core OS Architecture

32 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Rationale:* The "InitSequence 1" can be core specific. The philosophy of the Multi-Core

AUTOSAR Specification of Multi-Core OS Architecture

*Description:* RTE [\[7\]](#page-76-7)\_Start shall be called locally on each core by means of tasks triggered

by the BswM on the main core through dedicated available actions.

It is necessary to coordinate the RTE [\[7\]](#page-76-7) starts on the cores, as the RTE [\[7\]](#page-76-7)s on the slave cores might request use of modules on the main core which may not be initialised yet. All the same, it is necessary to avoid a cross core propagation of the RTE [\[7\]](#page-76-7), which would increase its complexity and make it

Without coordination, start of RTE [\[7\]](#page-76-7) on slave cores could happen much earlier than on the main core, on which much more modules are running, each

*Rationale:* The application might need to read the current clock values.

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

**4.1.3.1.3 Multi Core**

–

**that distinguishes between the different cores** d

cores.

c*[\(RS\\_BRF\\_01160,](#page-73-6) [RS\\_BRF\\_00206,](#page-73-7) [RS\\_BRF\\_01448\)](#page-74-0)*

requiring init time.

c*[\(RS\\_BRF\\_01160,](#page-73-6) [RS\\_BRF\\_00206,](#page-73-7) [RS\\_BRF\\_01448\)](#page-74-0)*

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

<span id="page-32-0"></span>**[SRS\_ModeMgm\_09238] State changes shall be ECU global** d

(halted or set to poll)

c*[\(RS\\_BRF\\_01160,](#page-73-6) [RS\\_BRF\\_00206,](#page-73-7) [RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* Synchronized shutdown of the whole ECU

**master core after synchronizing all cores** d

core.

c*[\(RS\\_BRF\\_01104,](#page-73-1) [RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* Every state change

State changes shall be ECU global (all cores are switching into a validstate). Only the entire ECU changes into either "off", "fully functional" or "sleeping"

It is in the responsibility of the application developer/system integrator to make sure that any preparations for shutdown on application and basic software level are completed before calling "ShutdownAllCores". Core individual shutdown is

Each wakeup event is configured exactly in the EcuM instance of one specific core. The wakeup handling, including its validation, shall be done locally on that

assignment of a specific interrupt source to a core, location of integration code

Where the wakeup occurs typically depends on hardware. E.g. on the

*Rationale:* The complexity and problems that would be introduced with multiple parallel existing states shall be reduced/avoided. (at least for R 4.0)

AUTOSAR Specification of Multi-Core OS Architecture

<span id="page-32-1"></span>**[SRS\_ModeMgm\_09239] To shutdown, ShutdownAllCores shall be called on the**

*Description:* To go Down (Shutdown the ECU) , ShutdownAllCores shall be called on the

<span id="page-32-2"></span>AUTOSAR Specification of Multi-Core OS Architecture

c*[\(RS\\_BRF\\_01160,](#page-73-6) [RS\\_BRF\\_00206,](#page-73-7) [RS\\_BRF\\_01448\)](#page-74-0)* **[SRS\_ModeMgm\_09254] Val-**

*Description:* Validation and handling of a wakeup event shall be done locally on the core where the wakeup is assigned per configuration.

*Use Case:* Wakeup of a core and validation of wakeup event in a multicore architecture.

33 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

master core after synchronizing all cores

not supportded by AUTOSAR R4.0

**idation and handling of a wakeup event shall be done locally** d

which polls wakeup sources.

Concept EnhancedBSWAllocation

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Dependencies:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

The Watchdog Manager [\[3\]](#page-76-2) is a basic software module of the standardized basic software architecture of AUTOSAR (service layer). It is intended to supervise the reliability of application execution with respect to timing constraints (temporal program flow monitoring) and with respect to the correct sequence of execution (logical program flow

Derived from the layered architecture approach [\[9\]](#page-76-10), a decoupling between application timing constraints and watchdog hardware timing constraints becomes possible. Based on this decoupling the Watchdog Manager [\[3\]](#page-76-2) provides temporal program flow monitoring (alive-supervision) of several independent applications as well as logical program flow monitoring (the supervision of the correct execution order) while trigger-

• Supervision of multiple individual applications located on the ECU, having independent timing constraints and requiring a special supervision of runtime be-

• Logical supervision of safety-related tasks and periodic functions (main func-

• Possibility to switch off supervision of individual applications, without violating the

• Triggering of internal or external, standard or window, watchdog, via a watchdog driver. The access to the internal or external watchdog will be handled by the

• Selection of the watchdog mode (Off Mode, Slow Mode, Fast Mode) depending

Much more details about these functionalities can be found in the Watchdog Manager

<span id="page-33-4"></span>**[SRS\_ModeMgm\_09107] The Watchdog Manager [\[3\]](#page-76-2) shall provide an initializa-**

34 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The following features are provided by the Watchdog Manager [\[3\]](#page-76-2):

• Fault-reaction mechanism for each independent supervised entity.

watchdog triggering (e.g. for inhibited applications).

on the ECU state and the hardware capabilities.

<span id="page-33-0"></span>**4.2 Watchdog Manager**

<span id="page-33-1"></span>**4.2.1 Functional Overview**

ing the watchdog hardware.

tions).

[\[3\]](#page-76-2).

haviour and aliveness.

Watchdog Interface.

<span id="page-33-2"></span>**4.2.2 Functional Requirements**

<span id="page-33-3"></span>**4.2.2.1 Initialization**

**tion service** d

monitoring).

The Watchdog Manager [\[3\]](#page-76-2) shall provide an initialization service.

<span id="page-34-2"></span>**[SRS\_ModeMgm\_09109] It shall be possible to prohibit the disabling of watchdog**

*Rationale:* Avoid the presence of code sequences in a safety relevant ECU that disable

<span id="page-34-3"></span>**[SRS\_ModeMgm\_09112] The Watchdog Manager [\[3\]](#page-76-2) shall cyclically check the**

supervised entities, in order to detect aliveness of application.

*Rationale:* This requirement is needed by AUTOSAR Software Components requiring a special supervision of runtime behavior and aliveness.

<span id="page-34-1"></span>**[SRS\_ModeMgm\_09221] The Watchdog Manager [\[3\]](#page-76-2) shall check the correct se-**

35 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Description:* The Watchdog Manager [\[3\]](#page-76-2) shall cyclically check the periodicity of the

mode selection service allow the disabling of the watchdog or not.

Manager [\[3\]](#page-76-2) modes.

*Rationale:* Basic functionality.

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

**periodicity of the supervised entities** d

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

**quence of code execution in supervised entities** d

<span id="page-34-0"></span>**4.2.2.2 Normal Operation**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

the watchdog. *Use Case:* Usage within safety relevant systems.

This service allows the selection of one of the statically configured Watchdog

It shall be possible to configure, by means of a pre-processor switch, whether the Watchdog Manager [\[3\]](#page-76-2) initialization service and the Watchdog Manager [\[3\]](#page-76-2)

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

d

*Use Case:* – *Dependencies:* –

*Description:* The Watchdog Manager [\[3\]](#page-76-2) shall check the correct sequence of code

*Use Case:* SW-Cs and BSW modules call logical program flow monitoring in order to detect the deviation from the correct execution sequence.

<span id="page-35-0"></span>**[SRS\_ModeMgm\_09125] The Watchdog Manager [\[3\]](#page-76-2) shall provide a service al-**

*Rationale:* This requirement is needed by AUTOSAR Software Components requiring a special supervision of runtime behavior and aliveness

<span id="page-35-1"></span>**[SRS\_ModeMgm\_09222] The Watchdog Manager [\[3\]](#page-76-2) shall provide a service al-**

*Rationale:* This requirement is needed by SW-Cs and BSW modules requiring a special

<span id="page-35-2"></span>**[SRS\_ModeMgm\_09160] The Watchdog Manager [\[3\]](#page-76-2) shall provide the indication**

36 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Dependencies:* This could also be done via the service in SRS\_ModeMgm\_09222

The Watchdog Manager [\[3\]](#page-76-2) shall provide a service allowing supervised entities

The Watchdog Manager [\[3\]](#page-76-2) shall provide a service allowing SW-Cs and BSW

modules to indicate that they have reached a checkpoint in their code

to forward an alive indication, thus updating the temporal program flow

*Rationale:* To enable to detect if a program runs in an incorrect sequence.

execution in supervised entities.

**lowing the Update temporal program flow monitoring** d

monitoring for the given entity.

c*[\(RS\\_BRF\\_00131,](#page-73-8) [RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

**lowing the Update logical program flow monitoring** d

c*[\(RS\\_BRF\\_00131,](#page-73-8) [RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

supervision of execution sequence.

execution.

–

**of failed temporal monitoring** d

*Dependencies:* –

–

c*[\(RS\\_BRF\\_00131,](#page-73-8) [RS\\_BRF\\_01448\)](#page-74-0)*

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* –

The Watchdog Manager [\[3\]](#page-76-2) shall be able to notify the application when the monitoring of a supervised entity by temporal program flow monitoring fails. This information shall be forwarded through the RTE [\[7\]](#page-76-7) in order to allow fault reaction by software. In this case, the information about which supervised

This gives the opportunity to establish some fault-reactions by software before a watchdog-reset occurs (fault recovery/reporting to the Diagnostic Event

entity has failed shall also be made available to the application.

<span id="page-36-1"></span>**[SRS\_ModeMgm\_09225] The Watchdog Manager [\[3\]](#page-76-2) shall provide the indication**

<span id="page-36-0"></span>**[SRS\_ModeMgm\_09161] The Watchdog Manager [\[3\]](#page-76-2) shall reset the triggering**

The Watchdog Manager [\[3\]](#page-76-2) shall reset via the Watchdog Interface the triggering condition in the Watchdog Driver (to the value 0) if the temporal monitoring of a given supervised entity fails continuously during a configurable amount of time (this amount of time can be set to 0 by configuration, thus

The Watchdog Manager [\[3\]](#page-76-2) shall be able to notify the application when the monitoring of a supervised entity by logical program flow monitoring fails. This information shall be forwarded through the RTE [\[7\]](#page-76-7) in order to allow fault reaction by software. In this case, the information about which supervised entity ID and which check point has failed shall also be made available to the

This gives the opportunity to establish some fault-reactions by software before a watchdog-reset occurs (fault recovery/reporting to the Diagnostic Event

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:* –

*Use Case:* –

*Use Case:* –

Manager).

application.

Manager).

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

*Dependencies:* [SRS\_ModeMgm\_09221] Logical program flow monitoring

**condition in the Watchdog Driver in Case of temporal failure** d

watchdog reset is the only solution.

excluding any software recovery possibility).

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset.

*Rationale:* This means the monitoring failure is now considered unrecoverable. Then, a

5

37 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Dependencies:* [SRS\_ModeMgm\_09112]

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

**of failed logical monitoring** d

4

<span id="page-37-1"></span>**[SRS\_ModeMgm\_09226] The Watchdog Manager [\[3\]](#page-76-2) shall reset reset the triggering condition in the Watchdog Driver in Case of logical program flow violation**

*Rationale:* This means the monitoring failure is now considered unrecoverable. Then, a

<span id="page-37-0"></span>**[SRS\_ModeMgm\_09169] The Watchdog Manager [\[3\]](#page-76-2) shall be able to immediately**

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset.

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset.

c*[\(RS\\_BRF\\_00131,](#page-73-8) [RS\\_BRF\\_02168,](#page-76-11) [RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

<span id="page-37-2"></span>**[SRS\_ModeMgm\_09162] The Watchdog Manager [\[3\]](#page-76-2) shall be able to notify the**

38 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

the execution sequence fails.

Mgm\_09161.

c*[\(RS\\_BRF\\_00131,](#page-73-8) [RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

SRS\_ModeMgm\_09162).

feature.

**software of an upcoming watchdog reset** d

–

watchdog reset is the only solution.

The Watchdog Manager [\[3\]](#page-76-2) shall reset via the Watchdog Interface the

triggering condition in the Watchdog Driver (to the value 0) if the monitoring of

It shall not be possible to configure a number of times similar to SRS\_Mode

The Watchdog Manager [\[3\]](#page-76-2) shall be able to immediately reset the MCU when a temporal or logical program flow monitoring failure is detected, without waiting for the hardware watchdog to expire. This feature shall be configurable. If this feature is enabled, no notification will be sent to the application (see

When the Watchdog Manager [\[3\]](#page-76-2) has detected an unrecoverable fault it will simply reset the triggering condition of the watchdog(s). A reset will only occur when the first watchdog expires. In some use cases it is necessary to reset the ECU as soon as the unrecoverable fault has been detected. In these cases the WdgM shall perform a reset as soon as possible. This shall be a configurable

*Supporting Material:*

*Description:*

*Supporting Material:*

**reset the MCU** d

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

*Use Case:* –

d

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

The Watchdog Manager [\[3\]](#page-76-2) shall be able to notify the software (BSW and SW-C) when the decision to reset the triggering condition has been taken due to a temporal or logical program flow monitoring failure. This information shall be forwarded through the RTE [\[7\]](#page-76-7) in order to allow software preparing to the

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

*Dependencies:* –

*Supporting Material:*

**failed** d

imminent reset.

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

**dition during inactive monitoring** d

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

*Rationale:* Prevent unintended watchdog resets.

switched off.

**ing a watchdog reset** d

*Use Case:* Storing of persistent data in the NV-RAM.

*Rationale:* Some applications need to perform some activity before a reset.

actually resets the triggering condition.

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset

*Dependencies:* [SRS\_ModeMgm\_09163] Delay before provoking a watchdog reset.

<span id="page-38-2"></span>**[SRS\_ModeMgm\_09163] It shall be possible to configure a delay before provok-**

*Rationale:* Giving the time to the whole software to prepare properly to the upcoming reset.

<span id="page-38-1"></span>**[SRS\_ModeMgm\_09143] The Watchdog Manager [\[3\]](#page-76-2) shall set the triggering con-**

*Description:* The Watchdog Manager [\[3\]](#page-76-2) set the triggering condition in the Watchdog Driver

<span id="page-38-0"></span>**[SRS\_ModeMgm\_09231] The Watchdog Manager [\[3\]](#page-76-2) shall periodically set the triggering condition in the Watchdog Driver as long as the monitoring has not**

39 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Use Case:* There are no supervised entities or for all supervised entities monitoring is

also when no monitoring is active/necessary.

It shall be possible to configure a delay between the moment the decision has been taken to reset the triggering condition due to a temporal or logical program flow monitoring failure and the moment the Watchdog Manager [\[3\]](#page-76-2)

The Watchdog Manager [\[3\]](#page-76-2) shall periodically set the triggering condition in the Watchdog Driver (via the Watchdog Interface) as long as the monitoring of the supervised entities has not failed, thus preventing the hardware watchdog from

The Watchdog Manager [\[3\]](#page-76-2) sets the triggering condition to a configured value.

decrements the triggering condition. If the triggering condition reaches zero, the Watchdog Driver stops triggering the hardware watchdog. If the Watchdog Manager [\[3\]](#page-76-2) periodically sets the triggering condition, the hardware watchdog will never expire. Even if the Watchdog Manager [\[3\]](#page-76-2) fails, it will also fail to set

The watchdog Manager shall provide a service interface, to select a mode of the Watchdog Manager [\[3\]](#page-76-2). Each mode corresponds to a watchdog driver

The watchdog triggering will be provided by three modes of the watchdog driver (off, slow, fast), which will be related to the length of the time-period before the watchdog expires (no expiration, short time-period and long time-period). The decision about which mode is necessary could not be done internally by the Watchdog Manager [\[3\]](#page-76-2). Therefore, the Watchdog Manager [\[3\]](#page-76-2) provides an

Appropriate modes of the watchdog are typically related to the current state of the ECU. The ECU State Manager [\[2\]](#page-76-1) could forward a mode-selection from

The Watchdog Driver triggers the hardware watchdog cyclically and

the triggering condition, and thus cause a watchdog reset.

<span id="page-39-0"></span>**[SRS\_ModeMgm\_09110] The watchdog Manager shall provide a service inter-**

interface to perform the watchdog driver mode selection.

<span id="page-39-1"></span>**[SRS\_ModeMgm\_09028] The Watchdog Manager [\[3\]](#page-76-2) shall support multiple**

5

40 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Description:* The Watchdog Manager [\[3\]](#page-76-2) shall support multiple watchdog instances. *Rationale:* There are ECUs including both an internal and an external watchdog for

slow to fast, when initialization phase is finished.

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

**watchdog instances** d

*Dependencies:* –

expiring.

*Rationale:* Basic functionality.

–

c*[\(RS\\_BRF\\_00131,](#page-73-8) [RS\\_BRF\\_01448\)](#page-74-0)*

mode.

–

**face, to select a mode of the Watchdog Manager [\[3\]](#page-76-2)** d

c*[\(RS\\_BRF\\_01056,](#page-73-3) [RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

monitoring the system.

4

<span id="page-40-3"></span>**[SRS\_ModeMgm\_09233] The Watchdog Manager [\[3\]](#page-76-2) shall support independent**

*Description:* The Watchdog Manager [\[3\]](#page-76-2) shall support independent triggering condition values for each watchdog instance under its control.

adapted to the different cycles in the Watchdog Drivers.

<span id="page-40-2"></span>**[SRS\_ModeMgm\_09232] The Watchdog Manager [\[3\]](#page-76-2) shall provide a service to**

*Description:* The Watchdog Manager [\[3\]](#page-76-2) shall provide a service that can be used to cause a

<span id="page-40-1"></span>**[SRS\_ModeMgm\_09106] The list of entities supervised by the Watchdog Man-**

41 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Rationale:* DCM needs to cause a watchdog reset when it switches between application

watchdog reset independent of the monitoring states of supervised entities.

watchdog is used too.

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01296,](#page-73-9) [RS\\_BRF\\_01448\)](#page-74-0)*

**triggering condition values for each watchdog instance** d

*Use Case:* HW-platform with internal and external watchdog

and boot loader mode.

**ager [\[3\]](#page-76-2) shall be configurable at pre-compile time** d

*Dependencies:* [SRS\_ModeMgm\_09028] Support multiple watchdog instances

Due to the usage of the same clock, the internal watchdog doesn't recognize the "hang-up" of a system. To achieve a higher robustness an external

If multiple watchdog instances exist on one platform (e.g. internal and external watchdog) it's very likely, that these watchdogs will come up with different timing constraints. Thus, the values of the triggering condition need to be

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

–

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

**cause a watchdog reset** d

*Use Case:* – *Dependencies:* –

<span id="page-40-0"></span>**4.2.2.3 Configuration**

*Supporting Material:*

The list of entities supervised by the Watchdog Manager [\[3\]](#page-76-2) shall be

<span id="page-41-0"></span>**[SRS\_ModeMgm\_09220] It shall be possible to configure all the transition rela-**

There are two possibilities to establish logical supervision of the execution

*Description:* It shall be possible to configure the transition relations for each supervised entity and global transitions between supervised entities.

Both of the possibilities shall be supported.

• One global transition relation for the whole ECU • One transition relation for each supervised entity.

<span id="page-41-1"></span>**[SRS\_ModeMgm\_09158] The Watchdog Manager [\[3\]](#page-76-2) shall support Post build time and mode dependent selectable configuration sets for the Watchdog Manager [\[3\]](#page-76-2)**

runtime (e.g. depending on the current scheduling table).

- Allowing a limp-home mode, having a totally different schedule.

5

42 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The Watchdog Manager [\[3\]](#page-76-2) shall support several mode dependent selectable configuration sets on one ECU. These configuration sets shall be post build time configurable and shall include the individual timing constraints of each

It shall also be possible to switch between these different configurations sets at

- Schedule table switch between STARTUP II and RUN states (see ECU State

configurable at pre-compile time. The usage of additional configuration classes

*Description:*

*Supporting Material:*

**tions** d

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Dependencies:* –

d

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

is not restricted

*Rationale:* Application supervising.

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

sequence:

–

c*[\(RS\\_BRF\\_00131,](#page-73-8) [RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

supervised entity.

Manager [\[2\]](#page-76-1) SWS).

*Rationale:* Adapting temporal monitoring to the current schedule.

4

<span id="page-42-2"></span>**[SRS\_ModeMgm\_09223] The Watchdog Manager [\[3\]](#page-76-2) shall support Post build time**

runtime (e.g. depending on the current scheduling table).

<span id="page-42-1"></span>**[SRS\_ModeMgm\_09159] The Watchdog Manager [\[3\]](#page-76-2) shall report failure of tem-**

43 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

program flow monitoring (When a failure is detected).

The Watchdog Manager [\[3\]](#page-76-2) shall report to DEM the failure of temporal or

The report to DEM shall be a configurable option of the Watchdog Manager [\[3\]](#page-76-2).

The Watchdog Manager [\[3\]](#page-76-2) shall support several mode dependent selectable configuration sets on one ECU. These configuration sets shall be post build time configurable and shall include the transition relations of each supervised

It shall also be possible to switch between these different configurations sets at

• Schedule table switch between STARTUP II and RUN states (see ECU

• Allowing a limp-home mode, having a totally different schedule.

**and mode dependent selectable configuration of transition relations** d

*Rationale:* Adapting logical program flow monitoring to the current schedule.

State Manager [\[2\]](#page-76-1) SWS).

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

,

*Use Case:* – *Dependencies:* –

*Dependencies:* –

<span id="page-42-0"></span>**4.2.3 Fault Operation**

–

entity.

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01448\)](#page-74-0)*

**poral or program flow monitoring to DEM** d

*Rationale:* Error tracing, Diagnostics.

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01440,](#page-74-1) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01464,](#page-75-2) [RS\\_BRF\\_01136,](#page-73-10) [RS\\_BRF\\_01448\)](#page-74-0)*

<span id="page-43-0"></span>**4.3 Communication Manager**

The Communication Manager [\[4\]](#page-76-3) collects and coordinates the communication access

• Simplifying the usage of the communication protocol stack for the user. This includes the starting and stopping physical channel communication and a simplified

• Temporarily disabling sending of messages to prevent the ECU from (actively)

• Controlling of more than one physical channels of an ECU by implementing a

• Simplifying the resource management by allocating all resources necessary for

In order to do so, the Communication Manager [\[4\]](#page-76-3) defines "communication modes", indicating if a given physical channel is available for the application and how (send/

Much more details about these functionalities can be found in the Communication Man-

<span id="page-43-4"></span>**[SRS\_ModeMgm\_09078] The Communication Manager [\[4\]](#page-76-3) shall coordinate mul-**

The Communication Manager [\[4\]](#page-76-3) shall coordinate multiple communication requests for multiple physical channels independently. The rule for coordination is that the highest requested communication mode is the target state of the physical channel (see SRS\_ModeMgm\_09083 for a brief description of the

Main functionality of Communication Manager [\[4\]](#page-76-3). A SW-C cannot know with

which other SW-C it will share an ECU in a particular configuration. Coordination of communication requests has to be provided by BSW.

5

44 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

• Requesting the appropriate communication state to the BusState Manager

requests from communication requestors (users, see glossary).

The purpose of the Communication Manager [\[4\]](#page-76-3) is:

network management handling.

waking up the physical channel(s).

state machine for every physical channel.

the requested communication mode.

receive; only receive, neither send nor receive).

communication modes).

<span id="page-43-2"></span>**4.3.2 Functional Requirements**

**tiple communication requests** d

<span id="page-43-3"></span>**4.3.2.1 Normal Operation**

ager [\[4\]](#page-76-3).

*Description:*

*Rationale:*

*Use Case:* –

<span id="page-43-1"></span>**4.3.1 Functional Overview**

4

<span id="page-44-0"></span>**[SRS\_ModeMgm\_09246] The communication manager shall arbitrate and coor-**

PNCs are virtual channel running on physical channels. More than one PNC can be located on a single physical channel and the communication mode of

A channel is used directly by a single use and indirectly by one or more PNC users. The channel remains in Full Comm as long as the channel user remains

in Full Comm, even in the case all the PNC user have released their

<span id="page-44-1"></span>**[SRS\_ModeMgm\_09247] For each configured PNC an independent state machine**

*Description:* For each configured PNC an independent state machine shall be instantiated, in order to keep track of the activation state of each PNC. *Rationale:* PNC must be able to be activated and deactivated independently of each other, in the same way physical channels are independent of each other.

*Use Case:* On a specific physical channel, three PNCs are mapped and each can have a

<span id="page-44-2"></span>**[SRS\_ModeMgm\_09248] it shall be possible to distinguish between internal and**

5

45 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

When a PNC is in full communication mode, there shall be substates indicating whether the activation request is originating from the ECU local applciation or

different activation status at any given moment.

*Description:* The communication manager shall arbitrate and coordinate requests from users on physical channel and users on PNCs.

the channel has an effect on the PNCs running on it.

**dinate requests from users on physical channel and users on PNCs** d

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01512,](#page-75-3) [RS\\_BRF\\_01448\)](#page-74-0)*

communication.

c*[\(RS\\_BRF\\_01664,](#page-75-4) [RS\\_BRF\\_01680,](#page-75-5) [RS\\_BRF\\_01448\)](#page-74-0)*

c*[\(RS\\_BRF\\_01664,](#page-75-4) [RS\\_BRF\\_01696,](#page-76-12) [RS\\_BRF\\_01448\)](#page-74-0)*

from an external PNC activator.

–

–

**external PNC activation requests** d

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

**shall be instantiated** d

*Dependencies:* –

*Supporting Material:*

*Description:*

4

activation request and therefore it must be taken track of it.

<span id="page-45-0"></span>**[SRS\_ModeMgm\_00049] The Communication Manager [\[4\]](#page-76-3) shall initiate the wake-**

ECU/Application requires physical channel communication.

<span id="page-45-1"></span>**[SRS\_ModeMgm\_09080] Each physical channel shall be controlled by an inde-**

*Description:* Each physical channel shall be controlled by an independent communication

*Rationale:* Possibility to have partial networks at physical channel level. Unnecessary

46 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

physical channels shall not be activated.

modes of these physical channels.

A PNC is requested from the ECU local application, as long as this is true, the PNC shall not be deactivated. In case it is required from outside, it shall only

The Communication Manager [\[4\]](#page-76-3) controls the Network Management modules assigned to the physical channels according to the target communication

As soon as a user requests communication, the Communication Manager [\[4\]](#page-76-3) shall initiate the physical channel wake-up by switching the affected physical channel's NM to the AWAKE state (requesting communication for this physical

If the Network Management has set the communication system into sleep mode the Communication Manager [\[4\]](#page-76-3) shall wake it up again if at least one

Basic functionality, responsibility to initiate physical channel wake-up.

*Rationale:* Decision whether to release a PNC or not depends on the origin of the

remain active as long as it is constantly requested.

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Supporting Material:*

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01664,](#page-75-4) [RS\\_BRF\\_01448\)](#page-74-0)*

**up and keep awake physical channels** d

channel).

*Dependencies:* [SRS\_ModeMgm\_09087]

–

c*[\(RS\\_BRF\\_01104,](#page-73-1) [RS\\_BRF\\_01448\)](#page-74-0)*

**pendent communication mode** d

mode.

–

<span id="page-46-0"></span>**[SRS\_ModeMgm\_09081] The Communication Manager [\[4\]](#page-76-3) shall provide an API**

<span id="page-46-2"></span>**[SRS\_ModeMgm\_09083] The Communication Manager [\[4\]](#page-76-3) shall support two**

• full communication (send & receive operations)

<span id="page-46-1"></span>**[SRS\_ModeMgm\_09084] The Communication Manager [\[4\]](#page-76-3) shall provide an API**

*Description:* The Communication Manager [\[4\]](#page-76-3) shall provide an API which allows application

is added for completeness (see SRS\_ModeMgm\_09149).

47 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

**which allows application to query the current communication mode** d

to query the current communication mode.

• no communication (neither send nor receive operations)

each physical channel. Theses modes are:

mode and no communication the "lowest" mode. *Rationale:* Full communication mode should be self explanatory, needed for normal

operation of distributed functions.

The Communication Manager [\[4\]](#page-76-3) shall support Two communication modes for

The modes have an implicit order with full communication being the "highest"

SW-Cs shall have the possibility to query the real mode because it is unknown if and when a requested mode is reached. The querying of the requested mode

*Description:* The Communication Manager [\[4\]](#page-76-3) shall provide an API allowing collecting

**allowing collecting communication requests** d

*Rationale:* Means of interaction necessary

–

c*[\(RS\\_BRF\\_01056,](#page-73-3) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01664,](#page-75-4) [RS\\_BRF\\_01448\)](#page-74-0)*

*Dependencies:* [SRS\_ModeMgm\_09149]

–

c*[\(RS\\_BRF\\_01056,](#page-73-3) [RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

*Use Case:* – *Dependencies:* –

communication requests.

**communication modes for each physical channel** d

<span id="page-47-3"></span>**[SRS\_ModeMgm\_09172] It shall be possible to evaluate the current communica-**

<span id="page-47-0"></span>**[SRS\_ModeMgm\_09149] The Communication Manager [\[4\]](#page-76-3) shall provide an API**

*Description:* The Communication Manager [\[4\]](#page-76-3) shall provide an API which allows application to query the requested (target) communication mode.

querying of the requested mode is added for completeness.

<span id="page-47-2"></span>**[SRS\_ModeMgm\_09085] The Communication Manager [\[4\]](#page-76-3) shall provide an indi-**

*Description:* The Communication Manager [\[4\]](#page-76-3) shall provide an indication in order to notify

<span id="page-47-1"></span>**[SRS\_ModeMgm\_09168] The Communication Manager [\[4\]](#page-76-3) shall support users**

48 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Rationale:* State changes shall be communicated to affected entities, constant polling

*Dependencies:* [SRS\_ModeMgm\_09084] API for querying the current communication mode

channels are different, the user shall get always the lowest mode indicated.

SW-Cs shall have the possibility to query the real mode because it is unknown if and when a requested mode is reached (see SRS\_ModeMgm\_09084). The

application and DCM when the communication mode of the user has changed.

*Description:* If more than one channel is linked to one user request and the modes of the

*Rationale:* One user may request more than one communication Channel

*Dependencies:* [SRS\_ModeMgm\_09084] ,[SRS\_ModeMgm\_09149]

**for querying the requested communication mode** d

**tion mode** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Supporting Material:*

*Use Case:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

–

–

c*[\(RS\\_BRF\\_01448,](#page-74-0) [RS\\_BRF\\_01056\)](#page-73-3)*

–

**that are connected to no physical channel** d

**cation of communication mode changes** d

would hinder performance.

The Communication Manager [\[4\]](#page-76-3) shall support users that are connected to no

This requirement is necessary to support the AUTOSAR architecture. A SW-C

Consequently, the service ports to the ComM have to be defined independent of the mapping of the SW-Cs connections being ECU internal or external.

If one or more SW-Cs request communication and are connected to the pseudo-channel for local communication, the channel state shall be Full

description has to be independent of the mapping of SW-Cs to ECUs.

communication and Run shall be requested from EcuM.

<span id="page-48-0"></span>**[SRS\_ModeMgm\_09071] It shall be possible to limit communication modes inde-**

Limiting communication modes takes effect immediately:

*Rationale:* This feature is mainly to be used under error conditions, in order to force

• Prevention of physical channel wake-up. • Forcing into no communication mode.

<span id="page-48-1"></span>**[SRS\_ModeMgm\_09157] It shall be possible to revoke a communication mode**

49 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

It shall be possible to limit communication modes independently for each physical channel. An API shall be provided to set the highest available mode.

Communication Manager [\[4\]](#page-76-3) shall take action to set down the communication mode to such limit, as soon as possible. This mode reduction will propagate to all users linked to the affected physical

Communication mode ordering is described in SRS\_ModeMgm\_09083. Passive wake-up shall always be possible, disregarding of the limitation.

• If the current mode of a physical channel exceeds the selected limit, the

• Requests for modes exceeding the selected limit are not satisfied until

• Force ECU to sleep because it is assumed that this ECU keeps without reason, the physical channel awake or floods it with junk messages.

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

–

c*[\(RS\\_BRF\\_01672,](#page-75-6) [RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* –

–

c*[\(RS\\_BRF\\_01088,](#page-73-11) [RS\\_BRF\\_01448\)](#page-74-0)*

**pendently for each physical channel** d

channel.

the limitation is revoked.

communication capabilities limitations.

*Dependencies:* [SRS\_ModeMgm\_09083],[SRS\_ModeMgm\_09157]

**limitation, independently for each physical channel** d

physical channel.

*Dependencies:* [SRS\_ModeMgm\_09090] User-to-channel relationship.

*Description:* It shall be possible to revoke a communication mode limitation, independently for each physical channel. An API shall be provided.

*Rationale:* This feature is necessary to cancel the effects of the mode limitation service

<span id="page-49-0"></span>**[SRS\_ModeMgm\_09087] The Minimum duration of communication request after**

communication channel after communication request

*Rationale:* Safeguard against possible irregularities caused by short time span with no communication request e.g. due to delayed functions.

application is able to forward the first user request.

<span id="page-49-1"></span>**[SRS\_ModeMgm\_09089] The Communication Manager [\[4\]](#page-76-3) shall be able to pre-**

50 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Rationale:* Prevent constant wake-up from an ECU which is triggered by an error.

The Communication Manager [\[4\]](#page-76-3) shall maintain the state Full com of a

The minimum duration of the FullCom shall be configurable at pre build Time

• Passive wake-up: keeping the communication stack awake until the

• Active wake-up: keeping the communication stack awake for a configured time after application has NoCom requested, to prevent toggling between COMM\_NO\_COMMUNICATION and COMM\_FULL\_

The Communication Manager [\[4\]](#page-76-3) shall be able to prevent the host ECU from waking up physical channels. An API to set the wake-up prevention shall be

described in SRS\_ModeMgm\_09071.

*Dependencies:* [SRS\_ModeMgm\_09083],[SRS\_ModeMgm\_09071]

*Use Case:* –

–

c*[\(RS\\_BRF\\_01672,](#page-75-6) [RS\\_BRF\\_01448\)](#page-74-0)*

for each channel

COMMUNICATION.

**wakeup shall be configurable** d

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01512,](#page-75-3) [RS\\_BRF\\_01448\)](#page-74-0)*

**vent waking up physical channels** d

provided.

*Dependencies:* [SRS\_ModeMgm\_09141]

–

c*[\(RS\\_BRF\\_01512,](#page-75-3) [RS\\_BRF\\_01448\)](#page-74-0)*

<span id="page-50-0"></span>**[SRS\_ModeMgm\_09155] The Communication Manager [\[4\]](#page-76-3) shall provide a**

<span id="page-50-1"></span>**[SRS\_ModeMgm\_09156] It shall be provided an API to retrieve the number of**

value shall be accessible via a Communication Manager [\[4\]](#page-76-3) API.

*Use Case:* It shall be possible to read out and reset the current status of the counter by a

*Dependencies:* [SRS\_ModeMgm\_09155] Counting of inhibited communication requests.

<span id="page-50-2"></span>**[SRS\_ModeMgm\_09249] PNC gateway and coordination functionality** d

how to forward the activation requests.

c*[\(RS\\_BRF\\_01680,](#page-75-5) [RS\\_BRF\\_01688,](#page-76-13) [RS\\_BRF\\_01696,](#page-76-12) [RS\\_BRF\\_01448\)](#page-74-0)*

*Rationale:* A PNC can span over different buses which are not necessarily all connected to

51 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The counter shall be stored in non-volatile memory.

*Rationale:* The counter is used for detecting latent software problems relating to unmotivated communication bus wake-up.

*Dependencies:* [SRS\_ModeMgm\_09071],[SRS\_ModeMgm\_09089]

The Communication Manager [\[4\]](#page-76-3) shall provide a counter for all rejected "Full Communication" mode requests, due to communication mode limitations.

It shall be possible to read out (and reset) the number of "Full Communication" mode requests that were inhibited due to communication mode limitations. This

Communication Manager [\[4\]](#page-76-3) shall be aware of the distribution of each PNC over different buses and shall take care to forward the activation requests from

ECU A is connected to CAN A and CAN B, ECU B is connected to CAN B and Flexray A, ECU C is connected to Flexray A; as PNC 1 involves SWCs on all these ECUs, the communication manager on each ECU must know where and

**counter for inhibited communication requests** d

**inhibited "Full Communication" mode requests** d

diagnostic service.

one channel to the other.

each involved ECU.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Rationale:* –

*Use Case:* –

–

c*[\(RS\\_BRF\\_02168,](#page-76-11) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_02168,](#page-76-11) [RS\\_BRF\\_01448\)](#page-74-0)*

–

<span id="page-51-0"></span>**[SRS\_ModeMgm\_09250] PNC activation requests shall be exchanged with the**

provided/required by the Network Management.

Communication Manager [\[4\]](#page-76-3) shall provide callback functions get external PNC

activation requests as PNC bit vector and call functions of the Network Management in order to forward PNC activation requests as PNC bit vector according to the specified bit codes. The content of the PNC bit vector is

Internal activation requests are encoded as PNC bit vector and exchanged between Communication Management and Network Management via

External activation requests are received by the Network Management as encoded PNC bit vector and forwarded as PNC bit vector to Communication

The Communication Management and Network Management decode the PNC

ECU A is connected to CAN A and CAN B, ECU B is connected to CAN B and Flexray A, ECU C is connected to Flexray A; as PNC 1 involves SWCs on all these ECUs, the communication manager on each ECU must know where and

**Network Management via a PNC bit vector** d

dedicated APIs.

bit vector for internal processing.

how to forward the activation requests.

**synchronous and asynchronous request upon a indicated wakeup** d

possible on the network.

are started.

–

**coordinated release of PNCs** d

<span id="page-51-1"></span>**[SRS\_ModeMgm\_09278]**{DRAFT} **The Communication Manager shall support**

*Description:* ComM shall support to request its configured ComMChannels and / or PNC in

<span id="page-51-2"></span>**[SRS\_ModeMgm\_09279]**{DRAFT} **The Communication Manager shall support a**

52 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

a synchronous or asynchronous manner upon an indicated wakeup.

In dependency of the expected behavior upon a indicated wakeup, ComM may need to request all its configured ComMChannels and / or PNCs (synchronous wakeup) or only the given ComChannel or PNC (asynchronous wakeup).

In some cases the network communication design may expect to start all configured PNCs and the affected TX paths to provide any data as soon as

In some cases the network communication design may expect to start the affected channels and postpone the startup of the PNCs until a NM message is received which contain PNC request. Upon the reception, the affected PNCs

Manager.

–

c*[\(RS\\_BRF\\_01088,](#page-73-11) [RS\\_BRF\\_01448\)](#page-74-0)*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01088\)](#page-73-11)*

*Dependencies:* –

*Description:* ComM shall support to release its configured PNCs in a coordinated manner.

<span id="page-52-0"></span>**[SRS\_ModeMgm\_09280]**{DRAFT} **The Communication Manager shall support to**

robustness of PNC handling across the PN topology.

*Use Case:* Reliable and predictable release process of a PNC

A released PNC should stay for a configurable amount of time in active state to avoid toggling between requested and released state. This should support the

ComM shall support to act as top-level PNC coordinator per PNC. The top-level

Please note, a PNC could have only one top-level coordinator across a Partial Network. This has to be ensured by a proper Partial Network communication

autonomously. Therefore, more than one top-level PNC coordinator could exist

configured PNC, meaning with this communication mode and relative substate.

corresponding to this PNC, is disabled by a corresponding action in the BswM

according operation mode change in the other BSM modules involved.

PNC A is deactivated, I-PDU group A, which contains the I-PDUs

PNC coordinator is responsible for the coordinated shutdown of all PNC members, because it is the only node which has the full overview of the states

AUTOSAR support Partial Network topologies, were different PNCs are coordinated by different ECUs in the role of a top-level PNC coordinator.

A Partial Network consists of partly independent parts, which act

in the same Partial Network which coordinate different PNCs.

<span id="page-52-1"></span>**[SRS\_ModeMgm\_09251] PNC communication state shall be forwarded to the**

*Description:* BswM shall be notified of each change in the communication state of each

*Rationale:* This is needed in order to let BswM operate the necessary actions to allow an

53 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**BswM** d

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01088\)](#page-73-11)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01088\)](#page-73-11)*

–

**act as a top-level PNC coordinator per PNC** d

of all PNCs.

design.

–

configuration.

–

<span id="page-53-1"></span>**[SRS\_ModeMgm\_09256]**{DRAFT} **PNC Gateway Functionality shall consider**

If there are multiple PNC Gateways within the system, then mirroring of cluster-requests need to be limited to avoid keeping awake each other

(forwarding of cluster-requests is unaffected). For this, the following distinction

Channel Connector of PNC Gateway is of type "active", then PNC requests are

Channel Connector of PNC Gateway is of type "passive", then PNC requests

Channel Connector of PNC Gateway is of type "none", then PNC requests are

Constraint: If there are multiple PNC Gateways within the system, there shall always be one Gateway on top of the PNC Gateways hierarchical topology.

system does not go to sleep (for instance by mirroring back PNC requests).

**systems with more than one gateways connected to the same network** d

are only forwarded, but not mirrored on the channel

not forwarded and not mirrored back on the channel

*Use Case:* The concept shall be designed to avoid every deadlock situation where the

<span id="page-53-2"></span>**[SRS\_ModeMgm\_09257]**{DRAFT} **ComM shall forward PNC-Clusters also to**

*Description:* When PNCs need to be forwarded to busses that are currently not awake the

<span id="page-53-0"></span>**[SRS\_ModeMgm\_09258]**{DRAFT} **Optional Dynamic Extension of PNC Gateway**

feature shall be configurable and only available if enabled.

PN-Clusters available that are not mapped to any network 5

54 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

The PNC Gateway shall be extended to support a dynamic PNC Learning mechanism so that new PNC routing rules can be learned during run-time. This

For dynamic Extension of PNC Gateway, it shall be possible to have

ComM shall wakeup the according busses and forward the PNCs.

forwarded and mirrored on the channel

shall be possible:

*Description:*

*Rationale:* –

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

d

*Supporting Material:*

*Dependencies:* [\[SRS\\_ModeMgm\\_09270\]](#page-14-0)

–

c*[\(RS\\_BRF\\_01184,](#page-73-5) [RS\\_BRF\\_01664\)](#page-75-4)*

**busses that are currently not awake** d

–

c*[\(RS\\_BRF\\_01184,](#page-73-5) [RS\\_BRF\\_01664\)](#page-75-4)*

4

<span id="page-54-1"></span>**[SRS\_ModeMgm\_09259]**{DRAFT} **ComM API shall provide interfaces to access**

The API of the ComM shall provide interfaces for the configurable PNC

• to read out the current entries (includes "statically" entries) \*

• to reset all entries ("statically" entries will be unaffected)

<span id="page-54-2"></span>**[SRS\_ModeMgm\_09260]**{DRAFT} **ComM API shall provide an interface to start**

*Description:* The API of the ComM shall offer an interface to start the learning process, so

<span id="page-54-0"></span>**[SRS\_ModeMgm\_09261]**{DRAFT} **ComM shall forward the information for Partial**

55 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

that it can be triggered by any specific event.

software components on adaptive platforms.

• to update / add entries (optional) \*

Mapping stored in NVRAM:

\* for testing reasons only

**PNC Learning mechanism for PNC Mapping (optional)** d

*Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-53-0), [\[SRS\\_ModeMgm\\_09265\]](#page-56-0)

*Rationale:* Debug/Test and reset learning routine to default-values

Dynamic entries to PNC-to-channel-mapping are needed when cluster members (ECUs) might change, for instance by install/uninstall/relocate

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Supporting Material:*

*Dependencies:* –

*Use Case:* Dynamic PNC Mapping

–

c*[\(RS\\_BRF\\_01184,](#page-73-5) [RS\\_BRF\\_01664\)](#page-75-4)*

*Use Case:* Dynamic PNC Mapping *Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-53-0)

–

c*[\(RS\\_BRF\\_01088,](#page-73-11) [RS\\_BRF\\_01184\)](#page-73-5)*

*Use Case:* Dynamic PNC Mapping

–

c*[\(RS\\_BRF\\_01088,](#page-73-11) [RS\\_BRF\\_01184\)](#page-73-5)*

**Networking Learning (optional)** d

**PNC Mapping (optional)** d

When the bit with value for partial networking learning is received by a

When the bit with value for partial networking learning is received by a PNC-Gateway on an passively coordinated channel, it shall forward this bit to

*Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-53-0), [\[SRS\\_ModeMgm\\_09262\]](#page-55-0), [\[SRS\\_ModeMgm\\_09265\]](#page-56-0)

<span id="page-55-0"></span>**[SRS\_ModeMgm\_09262]**{DRAFT} **ComM shall set all its assigned PNCs when**

Hint: Due to the activation of all its PNCs it is ensured that the PNC-membership will be provided on the bus by every ECU.

provider information when sending NM messages.

Repeat Message Request bit, both are set

set (but Repeat Message Request bit stays unset)

<span id="page-55-1"></span>**[SRS\_ModeMgm\_09263]**{DRAFT} **ComM API shall provide an interface to set**

56 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-53-0), [\[SRS\\_ModeMgm\\_09261\]](#page-54-0)

Partial Network learning differs between:

PNC-Gateway on an actively coordinated channel, it shall forward this bit to all

Hint: Partial network learning bit must be sent to all nodes in the network but it must not be mirrored back (this must also consider possible circles in the

When the bits for partial networking learning and Repeat Message Request bit are received with value set, ComM shall request internally the PNCs which it wants to communicate to the gateway and transmit them in its NM PDUs on all buses with NM until the bit is cleared. Within this response message the bit for partial networking learning shall be set, but the Repeat Message Request bit

Hint: Gateways can also be at the same time normal nodes providing PNC information and should therefore merge their received information with their

• request NM PDU, where the bit for partial networking learning and

• response NM PDU, where only the bit for partial networking learning is

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01184\)](#page-73-5)*

*Rationale:* –

*Rationale:* –

c*[\(RS\\_BRF\\_01184\)](#page-73-5)*

Gateways only:

other coordinated channels.

network topologies)."

**partial networking learning is requested (optional)** d

shall be cleared.

*Use Case:* Dynamic PNC Mapping

**PNC-membership on Host-ECU (optional)** d

*Use Case:* Dynamic PNC Mapping

–

all other actively coordinated channels.

*Description:* The API of the ComM shall offer an interface to set the PNC-membership of the Host-ECU in order to answer during PN learning phase.

<span id="page-56-1"></span>**[SRS\_ModeMgm\_09264]**{DRAFT} **ComM API shall provide an interface to con-**

Dynamic PNC Mapping: If the ECU belongs to multiple PNCs, and the only functionality that belongs to a specific PNC is disabled, then the PN filter mask

When the start of PN learning procedure is requested ComM shall request to send the bit for partial networking learning via the <Bus>Nms for as long as it

shall be set accordingly in order to no longer wakeup on this PNC.

<span id="page-56-0"></span>**[SRS\_ModeMgm\_09265]**{DRAFT} **ComM shall send the information for Partial**

<span id="page-56-2"></span>**[SRS\_ModeMgm\_09266] ComM shall support communication channels that act**

57 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

remains in NmRepeatMessageState.

*Description:* The API of the ComM shall offer an interface to update the PN filter mask.

*Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-53-0), [\[SRS\\_ModeMgm\\_09262\]](#page-55-0)

Dynamic PNC Mapping: When the PN learning is requested, the ECU / Gateway shall be aware of all PNCs, of which itself is a member of. This might change dynamically, for example in the case of a Software Component being the only member of a specific PNC but might be de-/activated by diagnosis.

*Rationale:* –

*Rationale:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

–

c*[\(RS\\_BRF\\_01088,](#page-73-11) [RS\\_BRF\\_01184\)](#page-73-5)*

**figure PN filter mask (optional)** d

*Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-53-0)

–

c*[\(RS\\_BRF\\_01088,](#page-73-11) [RS\\_BRF\\_01184\)](#page-73-5)*

**Networking Learning (optional)** d

*Use Case:* Dynamic PNC Mapping *Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-53-0)

–

c*[\(RS\\_BRF\\_01184,](#page-73-5) [RS\\_BRF\\_01664\)](#page-75-4)*

**as communication slaves with wake-up capability** d

*Use Case:*

*Supporting Material:*

Communication channels which act as communication slaves with wake-up capability are in relation to a communication master. The communication channels which act as communication slaves with wake-up support are able to

ISO 17987-2:2016 Road vehicles - Local Interconnect Network (LIN) - Part 2:

ISO 17987-3:2016 Road vehicles - Local Interconnect Network (LIN) - Part 3:

Communication channels which act as communication slaves without wake-up

communication channels which act as communication slaves without wake-up support are not able to wake-up the corresponding communication master. The communication slave will just follow and react on the wake-up request of the

A communication channel that acts as a communication slave without wake-up

Ethernet communication channels which use Ethernet hardware that support of OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017) and do NOT using network management. Only single ECU which do NOT maintain an Ethernet switch could have a communication channels which act

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

It is necessary to distinguish between active and passive communication requests to the lower layers for communication channels that uses hardware

which have the possibility to send wake-up requests on the network.

capability in relation to a corresponding communication master. The

capability could only be requested remotely (passive wake-up) by its

<span id="page-57-1"></span>**[SRS\_ModeMgm\_09268] ComM shall support the possibility to forward the information if the communication request is active or passive to it's lower layer layer**

5

58 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

wake-up the communication master.

Protocol specification

*Rationale:* A communication channel that acts as an communication slave with wake-up

<span id="page-57-0"></span>**[SRS\_ModeMgm\_09267]**{DRAFT} **ComM shall support communication channels**

capability could be requested locally by a user

Transport protocol and network layer services

**which act as communication slaves without wake-up capability** d

corresponding communication master.

corresponding communication master.

as communication

*Description:*

*Supporting Material:*

*Use Case:* LIN slaves

*Dependencies:* –

c*[\(RS\\_BRF\\_01184\)](#page-73-5)*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

d

*Dependencies:* –

c*[\(RS\\_BRF\\_01184\)](#page-73-5)*

4

<span id="page-58-0"></span>**[SRS\_ModeMgm\_09269]**{DRAFT} **The Communication Manager [\[4\]](#page-76-3) shall support**

Information to active coordinated ComMChannels

*Use Case:* Synchronized PNC shutdown of PNCs across the whole PN topology

**[SRS\_ModeMgm\_09270]**{DRAFT} **PNC gateway and coordination functionality** d

*Rationale:* A PNC can span over different buses which are not necessarily all connected to

59 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

Network Management shall be aware of the distribution of each PNC over different buses and shall take care to forward the activation requests from one

ECU A is connected to CAN A and CAN B, ECU B is connected to CAN B and Flexray A, ECU C is connected to Flexray A; as PNC 1 involves SWCs on all these ECUs, the network management on each ECU must know where and

*Use Case:* Ethernet communication channels which comply to the OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

request on the network

Active communication requests will end up with a wake-up request on the network, while passive communication requests will end up without wake-up

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

The ComM of a ECU in the role of a top-level PNC coordinator shall forward PNCs which are detected as released and forward the request to Nm per Com

The ComM of a ECU in the role of an intermediate PNC coordinator shall be able to react on received PN shutdown messages and forward the PN

An ECU in the role of a top-level PNC coordinator has to transmit a PN shutdown message. A receiving ECU in the role of an intermediate PNC coordinator shall react immediately and forward the received PN information of a PN shutdown message as fast as possible on the affected ComMChannels.

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01188\)](#page-73-12)*

c*[\(RS\\_BRF\\_01188\)](#page-73-12)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01184\)](#page-73-5)*

**synchronized PNC shutdown** d

*Dependencies:* [SRS\_Nm\_02517]

–

–

channel to the other.

each involved ECU.

how to forward the activation requests.

MChannel.

<span id="page-59-1"></span>**[SRS\_ModeMgm\_09090] Relationship between users and physical channels**

additional configuration classes is not restricted.

corresponding physical channel (column).

resources of different ECUs e.g.:

ECU B : one CAN bus, one LIN bus

ECU A : two FlexRay busses, one CAN bus

*Rationale:* Necessary for physical channel independency; communication shall be only activated if communication is needed on this physical channel.

<span id="page-59-3"></span>**[SRS\_ModeMgm\_09133] It shall be possible to assign physical channels to the**

usage of additional configuration classes is not restricted.

<span id="page-59-2"></span>**[SRS\_ModeMgm\_09132] It shall be possible to assign Network Management to**

60 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

Relationship between users and physical channels (which user communicates on which physical channel) are configurable at pre compile time. The usage of

Note: A possible solution is a 2D matrix with users as rows and physical channels as columns; an entry in this matrix links the user (row) with the

Physical channels, which should be handled by the Communication Manager [\[4\]](#page-76-3), shall be assigned to the module by pre compile time configuration. The

The ECU specific implementations of the Communication Manager [\[4\]](#page-76-3) shall have knowledge about how many and which physical channels have to be treated by the Communication Manager [\[4\]](#page-76-3) on the dedicated ECU. This knowledge is required to enhance the independency of the physical channel management within the Communication Manager [\[4\]](#page-76-3). Additionally, it gives flexibility to tailor required data-resources for the specific implementations.

The Communication Manager [\[4\]](#page-76-3) shall cope with individual communication

<span id="page-59-0"></span>**4.3.2.2 Configuration**

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

**physical channels** d

–

c*[\(RS\\_BRF\\_01552,](#page-75-7) [RS\\_BRF\\_01448\)](#page-74-0)*

*Use Case:* – *Dependencies:* –

**shall be configurable at pre compile time** d

c*[\(RS\\_BRF\\_01552,](#page-75-7) [RS\\_BRF\\_01448\)](#page-74-0)*

**Communication Manager [\[4\]](#page-76-3)** d

The usage of Network Management shall be assigned to the physical channels by pre compile time configuration. This option shall be provided independently for all physical channels, which are assigned to the Communication Manager

Management usage on each physical channel in order to provide each channel with the suitable synchronization-mechanism to the Network Management (handling of additional indications and acknowledges from/to Network

[\[4\]](#page-76-3). The usage of additional configuration classes is not restricted.

The Communication Manager [\[4\]](#page-76-3) needs the knowledge of the Network

For physical channels without Network Management, the Communication Manager [\[4\]](#page-76-3) has to be aware of the simplified handling (no indication or

An ECU with two physical channels (A, B): A is related to powertrain domains,

The Communication Manager [\[4\]](#page-76-3) shall be able to prevent wake-up at the level

of physical channels (SRS\_ModeMgm\_09089). This feature shall be configurable at pre compile time or post build time. The usage of additional

acknowledges needed to/from Network Management).

- physical channel A does not use Network Management - physical channel B must use Network Management

<span id="page-60-0"></span>**[SRS\_ModeMgm\_09141] The Communication Manager [\[4\]](#page-76-3) shall be able to con-**

<span id="page-60-1"></span>**[SRS\_ModeMgm\_09243] The Communication Manager [\[4\]](#page-76-3) shall be able to handle**

5

61 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Description:* The Communication Manager [\[4\]](#page-76-3) shall be able to handle Partial Networks spanning on CAN, Flexray and Ethernet physical channels.

*Rationale:* Partial Network implementation is needed at least on these bus types.

B is related to comfort-components.

configuration classes is not restricted.

*Dependencies:* [SRS\_ModeMgm\_09089] Preventing waking up physical channels.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

*Use Case:* –

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01552,](#page-75-7) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01496,](#page-75-1) [RS\\_BRF\\_01448\)](#page-74-0)*

**figure the physical channel wake-up prevention** d

*Rationale:* This feature will not appear in all ECUs.

**the Partial Networks on Flexray, CAN and Ethernet** d

Management).

4

<span id="page-61-0"></span>**[SRS\_ModeMgm\_09244] The number of supported PNCs shall be configurable**

*Description:* The number of supported PNCs shall be configurable strictly at pre-compile

*Rationale:* Letting complete freedom in configuring the number of PNCs also at Post-Build time would increase complexity in comparison to the advantages.

<span id="page-61-1"></span>**[SRS\_ModeMgm\_09245] Enabling or disabling the Partial Network Cluster man-**

*Rationale:* It has to be possible to disable or enable the management without having to

<span id="page-61-2"></span>**[SRS\_ModeMgm\_09207] ComM shall allow for additional bus specific state man-**

5

62 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Description:* The management of the PNC states shall be post-build activatable.

c*[\(RS\\_BRF\\_01680,](#page-75-5) [RS\\_BRF\\_01696,](#page-76-12) [RS\\_BRF\\_01152,](#page-73-4) [RS\\_BRF\\_01448\)](#page-74-0)*

*Description:* ComM shall allow for additional bus specific state managers *Rationale:* Allow writing of CDDs as defined in the AUTOSAR architecture

c*[\(RS\\_BRF\\_01680,](#page-75-5) [RS\\_BRF\\_01704,](#page-76-14) [RS\\_BRF\\_01752,](#page-76-15) [RS\\_BRF\\_01448\)](#page-74-0)*

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

**agers** d

*Supporting Material:*

–

time.

–

c*[\(RS\\_BRF\\_01152,](#page-73-4) [RS\\_BRF\\_01448\)](#page-74-0)*

–

**agement in ComM shall be post-build selectable.** d

recompile the code.

*Use Case:* Activation and deactivation via diagnostic command

**strictly at pre-compile time** d

*Supporting Material:*

4

• validI/O busses besides SPI like USB etc.

call IOHWA, not a CDD)

Covered feature request:

Use cases for CDDs need not to be given. However, to state some current

• CDDs accessing MCAL (e.g. PWM, but call back routines of MCAL only

• CDDs accessing PduR (e.g. Debugging; but PduR only interfaces to Com or Dcm), CDDs accessing CanIf (e.g. OSEK NM or XCP, but there exists a parameter to only select PduR, CanTp or CanNm in CanIf)

• RS\_BRF\_00225 (Enabling CDDs in the BSW architecture)

The VFB [\[8\]](#page-76-8) defines and the RTE [\[7\]](#page-76-7) implements the concept of Mode Declaration

There can be multiple Mode Declaration Groups that are independent of each other. E.g. in Figure 1 the Mode Declaration Group is "AMM\_KeySwitch" and the Modes in

A Mode Declaration Group can not contain parallel Modes. Parallel Modes must be implemented by separate Mode Declaration Groups. E.g. diagnostic modes are independent of key switch modes, i.e., they go into a validMode Declaration Group "AMM\_

There is no hierarchy of Modes within a Mode Group. E.g. "Diagnostics\_On" and

63 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Use Case:*

*Supporting Material:*

Groups.

Diagnostics".

*Dependencies:* –

problems:

c*[\(RS\\_BRF\\_02288,](#page-76-16) [RS\\_BRF\\_01448\)](#page-74-0)*

<span id="page-62-1"></span>**4.4.1 Functional Overview**

<span id="page-62-0"></span>**4.4 Basic Software Mode Manager**

this group are "Off", "Accessory", "Ignition".

"Diagnostics\_Off" cannot have sub-modes.

**Figure 4.1: Mode Declaration Groups**

As defined above there are three roles that an SW-C or a BSW module can take: Mode

**Figure 4.2: Mode Management Roles and Interfaces**

The Mode Requester requests a Mode from a Mode Manager by sending some data via a port with a Mode Request interface. As shown in Figure 2, this port can be a Client or a Sender port, in case of a Mode Manager in the BSW even a C function call.

The Mode Manager receives the incoming information via its Server or Receiver ports or C functions with Mode Request Interfaces, arbitrates the requests and decides upon

64 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

<span id="page-63-0"></span>**4.4.1.1 Interfaces between Mode -Requester, -Manager and -User**

Requester, Mode Manager, and Mode User.

This interface is not standardized.

a resulting mode. It uses a local Sender port with a Mode Switch Interface [2](#page-64-1)

To react upon mode changes, Mode Users have a local Receiver port where it receives Mode Switch Notifications. It can either read and evaluate the information directly or via its Software Component Description instruct the RTE [\[7\]](#page-76-7) to start and stop some of

Note that in all cases there may be multiple ports with Mode Request and Mode Switch Interfaces attached to the corresponding roles. E.g., one Mode Requester may request Modes from multiple Mode Managers (This requires the use of a sender-receiverinterface). One Mode Manager may receive requests from multiple Mode Requesters. One Mode Manager may switch multiple Mode Declaration Groups each with multiple Mode Users. And one Mode User may receive Mode Switch Notifications from multiple Mode Managers, where one mode machine instance is switched by only one mode

Every system contains modes at different levels of granularity. As shown in Figure 3, there are Vehicle Modes and several Applications with modes and ECUs with local

**Figure 4.3: Levels of Modes**

But all these modes are not really independent: In reality, Modes at all levels influence

<span id="page-64-1"></span><sup>2</sup>A Mode Switch Interface is a special kind of Sender-Receiver Interface that is tagged as a local

65 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

Service and contains a Mode Declaration Group Prototype as a data element.

a Mode Declaration Group into the resulting mode.

its runnables.

manager.

BSW Modes.

each other.

<span id="page-64-0"></span>**4.4.1.2 Relation of Modes**

AUTOSAR CP R21-11

to switch

<span id="page-65-0"></span>**Figure 4.4: Influences between Mode Levels**

• Depending on Vehicle Modes, Applications may be active or inactive and thus be

• Vice versa, the operational state of certain Applications may cause Vehicle Mode

• Depending on Vehicle and Application Modes, the BSW modes may change, e.g. the communication needs of an Application may cause a change in the BSW

• Vice versa, BSW Modes may influence the Modes of Applications and even the whole vehicle, e.g. when a communication network is unavailable, Applications

There are also cross-dependencies within all levels of Modes through mode relations. These get even more complicated because Applications can be distributed over several

66 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

Figure [4.4](#page-65-0) shows the following relationships:

Mode of a communication network.

that depend on it may change into a Limp-Home Mode.

in different Application Modes.

changes.

ECUs.

<span id="page-66-2"></span>**Figure 4.5: Influences between Modes**

<span id="page-66-4"></span>**[SRS\_ModeMgm\_09174] The BSW Mode Manager [\[1\]](#page-76-0) shall support the 'disable**

where all IPDU groups are disabled except a configurable set of IPDU groups.

a predefined set of PDU groups active including diagnostic communication.

The BSW Mode Manager [\[1\]](#page-76-0) shall provide an interface to the RTE [\[7\]](#page-76-7). This interface will be used to tell the BSW Mode Manager [\[1\]](#page-76-0) mode requests which

*Description:* The BSW Mode Manager [\[1\]](#page-76-0) shall provide the possibility to request modes,

*Rationale:* It shall be possible to disable normal communication and at the same time keep

*Use Case:* Disable normal com, but probably some 'normal' IPDUs shall be still enabled.

<span id="page-66-3"></span>**[SRS\_ModeMgm\_09179] The BSW Mode Manager [\[1\]](#page-76-0) shall provide an Interface**

5

67 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Dependencies:* [SRS\_ModeMgm\_09175], [SRS\_ModeMgm\_09177]

have been issued by a SW-C.

Figure [4.5](#page-66-2) gives an impression of the resulting network of complex dependencies.

<span id="page-66-0"></span>**4.4.2 Functional Requirements**

–

**to allow Mode Requests of SW-C's** d

<span id="page-66-1"></span>**4.4.2.1 Normal Operation**

**normal Communication'** d

*Supporting Material:*

*Description:*

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

4

requirements for System Template [\[10\]](#page-76-17) and RTE [\[7\]](#page-76-7))

<span id="page-67-0"></span>**[SRS\_ModeMgm\_09228] The BSW Mode Manager [\[1\]](#page-76-0) shall provide an Interface**

• RS\_BRF\_00189 (Enable SW-Cs to request dedicated Modes)

This interface will be accessible by SW-C's of other ECU's (see concept

The BSW Mode Manager [\[1\]](#page-76-0) shall provide an interface to the BSW Modules and CDD's. This interface will be used to tell the BSW Mode Manager [\[1\]](#page-76-0)

• RS\_BRF\_00168 (Support of SAE J1939 Protocol Features)

<span id="page-67-1"></span>**[SRS\_ModeMgm\_09180] The BSW Mode Manager [\[1\]](#page-76-0) shall evaluate the current**

*Description:* The BSW Mode Manager [\[1\]](#page-76-0) shall arbitrate (evaluate) the current mode requests and switch the modes dependant on the result.

Each OEM applies specific rules for mode changes.

in a SW-C (the BSW Mode Manager [\[1\]](#page-76-0) is stateless)

5

68 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

• RS\_BRF\_00060 (Control Runtime Changeable LIN Schedule Tables)

The resulting state is hold in a state manager like the EcuM, in the RTE [\[7\]](#page-76-7) or

*Rationale:* SW-C's shall be able to request mode changes

Covered feature request:

c*[\(RS\\_BRF\\_01472,](#page-75-8) [RS\\_BRF\\_01408,](#page-74-2) [RS\\_BRF\\_01448\)](#page-74-0)*

**to allow Mode Requests of BSW Modules** d

mode requests.

*Dependencies:* SRS\_ModeMgm\_09177

*Dependencies:* SRS\_ModeMgm\_09177

*Rationale:* BSW modules shall be able to request mode changes. *Use Case:* A LIN State Manager tells the switch of its schedule table.

Covered feature request:

c*[\(RS\\_BRF\\_01472,](#page-75-8) [RS\\_BRF\\_01408,](#page-74-2) [RS\\_BRF\\_01448\)](#page-74-0)*

*Dependencies:* SRS\_ModeMgm\_09177

*Supporting Material:*

*Description:*

*Supporting Material:*

**mode requests** d

*Use Case:* –

*Rationale:*

*Use Case:* A SW-C tries to Initiate a mode change by telling the request

4

<span id="page-68-2"></span>**[SRS\_ModeMgm\_09182] The BSW Mode Manager [\[1\]](#page-76-0) shall propagate a per-**

*Description:* The BSW Mode Manager [\[1\]](#page-76-0) shall propagate a performed mode change to all

• RS\_BRF\_00191 (not really in its current version!)

<span id="page-68-1"></span>**[SRS\_ModeMgm\_09184] The mode manager shall be able to use a COM interface**

To save resources, like network bandwidth and calculation power, only the minimal needed subset of I-PDU groups shall be active (transmitted and received).That means: there shall be no transmission (reception) of I-PDU

• RS\_BRF\_00103 (Control of Mode dependent IPDU Groups)

<span id="page-68-0"></span>**[SRS\_ModeMgm\_09229] The mode manager shall be able to make generic, con-**

69 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Description:* Depending on arbitration the mode manager shall be able to use a COM interface to activate respectively deactivate I-PDU groups.

groups which are not mandatory in the active mode.

c*[\(RS\\_BRF\\_01680,](#page-75-5) [RS\\_BRF\\_01408,](#page-74-2) [RS\\_BRF\\_01424,](#page-74-3) [RS\\_BRF\\_01448\)](#page-74-0)*

an other mode, it has no mode change requested).

an appropriate interface of COM)

• RS\_BRF\_00103 (The enabling of IPDU groups shall be done by calling

• RS\_BRF\_00060 (The control of the LIN Schedule tables shall be done

• RS\_BRF\_00190 (Configurable BSW internal Evaluation of Mode

All local SW-C shall get the possibility to react on mode changes independent from its role be a dedicated mode change (it is the requester, it has requested

by calling an appropriate interface of the LIN interface)

Covered feature request:

Requests)

c*[\(RS\\_BRF\\_01472,](#page-75-8) [RS\\_BRF\\_01528,](#page-75-9) [RS\\_BRF\\_01448\)](#page-74-0)*

Covered feature request:

**to activate, respectively deactivate, I-PDU groups** d

Covered feature request:

**figured callouts of void functions to other BSW modules** d

**formed mode change to all local SW-Cs** d

c*[\(RS\\_BRF\\_01480,](#page-75-10) [RS\\_BRF\\_01448\)](#page-74-0)*

local SW-Cs.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Description:* Depending on arbitration the mode manager shall be able to make generic, configured callouts of void functions to other BSW modules.

• RS\_BRF\_00045 (Support Disable 'normal' Communication)

by calling an appropriate interface of the LIN interface) • RS\_BRF\_00103 (Control of Mode dependent IPDU Groups) • RS\_BRF\_00104 (Mode Dependent Reset of Initial Values)

<span id="page-69-0"></span>**[SRS\_ModeMgm\_09230] All actions shall only be performed on mode change** d

*Description:* There shall be a mechanism which inhibits that the mode manager performs

*Rationale:* A repeated execution of the same actions without a real mode change shall be

<span id="page-69-1"></span>**[SRS\_ModeMgm\_09240] ComM shall notify BswM of any PNC communication**

*Rationale:* BswM needs to know communication modes of the PNC in order to de-/activate

and must activate locally the required I-PDUs, Runnables etc.

<span id="page-69-2"></span>**[SRS\_ModeMgm\_09241] BswM shall be able to request communication modes**

70 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

An SWC requests activation of a VFC which is mapped on a PNC spanning over three ECUs. The ECU not hosting the activator SWC receive a request

*Description:* ComM shall notify BswM, if the last is accordingly configured, of any PNC

• RS\_BRF\_00060 (The control of the LIN Schedule tables shall be done

the configured actions repeatedly without any real change in the reconditions.

*Rationale:* Dependent on OEM specific modes specific behavior in the BSW will be

initiated.

c*[\(RS\\_BRF\\_01072,](#page-73-13) [RS\\_BRF\\_01448\)](#page-74-0)*

avoided.

c*[\(RS\\_BRF\\_01528,](#page-75-9) [RS\\_BRF\\_01448\)](#page-74-0)*

–

c*[\(RS\\_BRF\\_01512,](#page-75-3) [RS\\_BRF\\_01448\)](#page-74-0)*

**for existing CommUsers** d

Technical reason to request that

communication state change.

I-PDU groups, issue mode switches etc.

Covered feature request:

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

**state change** d

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

*Description:* BswM shall be able to request communication modes for existing CommUsers

<span id="page-70-2"></span>**[SRS\_ModeMgm\_09253] The BswM shall be able to set the halt mode for each**

<span id="page-70-1"></span>**[SRS\_ModeMgm\_09177] The rules of the mode arbitration shall be pre-compile**

request only if it is desired and allowed in the current situation.

71 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

• RS\_BRF\_00103 (Control of Mode dependent IPDU Groups)

• RS\_BRF\_00190 (Configurable BSW internal Evaluation of Mode

*Description:* The rules of the mode arbitration shall be pre-compile and post-build

*Rationale:* The BSW Mode Manager [\[1\]](#page-76-0) shall arbitrate mode requests and grant the

*Description:* The BswM shall be able to set for each core a specific halt mode among the ones supported by the OS, by requesting them to the OS. *Rationale:* Depending on the operation mode, it could be necessary to privilege energy

*Rationale:* BswM needs be able to modify communication modes of channels or PNCs

(i.e. configured in ComM).

saving or reaction times.

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

<span id="page-70-0"></span>**4.4.2.2 Configuration**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

**and post-build configurable** d

configurable.

Covered feature request:

Requests)

c*[\(RS\\_BRF\\_01528,](#page-75-9) [RS\\_BRF\\_01152,](#page-73-4) [RS\\_BRF\\_01448\)](#page-74-0)*

*Supporting Material:*

–

c*[\(RS\\_BRF\\_01512,](#page-75-3) [RS\\_BRF\\_01448\)](#page-74-0)*

**single CPU Core independently** d

–

c*[\(RS\\_BRF\\_01256,](#page-73-14) [RS\\_BRF\\_01448\)](#page-74-0)*

*Supporting Material:*

(through their mapped users).

<span id="page-71-0"></span>**[SRS\_ModeMgm\_09178] The lists of mode transition specific actions shall be**

*Rationale:* Specific for each transition between two modes a specific set of actions shall

*Use Case:* Not until all the actions have been performed, a notification about the entered

mode shall be sent (last function call in each transition specific list)

• RS\_BRF\_00045 (Support Disable 'normal' Communication)

by calling an appropriate interface of the LIN interface) • RS\_BRF\_00103 (Control of Mode dependent IPDU Groups) • RS\_BRF\_00104 (Mode Dependent Reset of Initial Values)

• RS\_BRF\_00191 (Propagation of Mode Information)

<span id="page-71-1"></span>**[SRS\_ModeMgm\_09175] A configurable Set of Mode dependent enabled and**

*Rationale:* It shall be possible to disable normal communication and at the same time to

<span id="page-71-2"></span>**[SRS\_ModeMgm\_09176] Configurable Sets of Mode dependent enabled I-PDU**

72 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Use Case:* Disable normal com, but probably some I-PDUs shall be still active (e.g.

• RS\_BRF\_00060 (The control of the LIN Schedule tables shall be done

Actions here are: mode switches, activation/deactivation of I-PDU's, callouts

The configurable list of mode transition specific function calls shall support

It shall be possible to pre-compile, link time and post-build configure a set of I-PDU groups to be enabled in a dedicated mode, while all other I-PDU groups

keep a predefined set of I-PDUs active (including diagnostic communication).

• RS\_BRF\_00045 (Support Disable 'normal' Communication)

mode dependent enabled and concomitant disabled I-PDU groups.

shall cause the sequence of their execution.

The lists of mode transition specific actions (including their parameterizations) shall be pre-compile and post-build configurable. The order of the listed actions

**pre-compile and post-build configurable** d

be performed.

Covered feature request:

c*[\(RS\\_BRF\\_01528,](#page-75-9) [RS\\_BRF\\_01152,](#page-73-4) [RS\\_BRF\\_01448\)](#page-74-0)*

will be disabled.

*Dependencies:* SRS\_ModeMgm\_09178

**concomitant disabled IPDU groups shall be supported** d

delivering the clamp state)

Covered feature request:

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01448\)](#page-74-0)*

**Groups shall be supported** d

*Dependencies:* –

The configurable list of mode transition specific function calls shall support

It shall be possible to pre-compile, link time and post-build configure sets of I-PDU groups whose activation depends on the activation of dedicated modes.

• RS\_BRF\_00103 (Control of Mode dependent IPDU Groups)

the signal is available again, it shall be possible to restore an initial value.

mode dependent enabled I-PDU groups.

*Rationale:* It shall be possible to enable I-PDU groups dependant on the active mode. *Use Case:* • If the engine is on, a set of engine controlling I-PDU shall be active.

<span id="page-72-1"></span>**[SRS\_ModeMgm\_09183] Configurable Mode Activation initiated Reset of Signals**

*Description:* It shall be configurable to reset signal values to their initial values dependent on

*Rationale:* In certain power modes, a signal will not be available. To recover quickly, when

has been disabled temporarily in a dedicated mode

• RS\_BRF\_00104 (Mode Dependent Reset of Initial Values)

In any partition in which BSW modules are allocated, there shall be an instance of BswM offering all the needed interfaces to the core-locally allocated BSW

Allocating a single BswM instance instead one for each partition would cause a

heavy inter-partition communication at BSW level and hence a big

73 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

*Use Case:* • A signal becomes available again after the transporting IPDU (group)

*Description:*

*Supporting Material:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Dependencies:* SRS\_ModeMgm\_09178

**to Initial Values shall be supported** d

*Dependencies:* SRS\_ModeMgm\_09178

modules.

c*[\(RS\\_BRF\\_01160,](#page-73-6) [RS\\_BRF\\_01448\)](#page-74-0)*

<span id="page-72-0"></span>**[SRS\_ModeMgm\_09255]** d

Covered feature request:

c*[\(RS\\_BRF\\_01528,](#page-75-9) [RS\\_BRF\\_01696,](#page-76-12) [RS\\_BRF\\_01448\)](#page-74-0)*

mode transitions.

Covered feature request:

c*[\(RS\\_BRF\\_01616,](#page-75-11) [RS\\_BRF\\_01696,](#page-76-12) [RS\\_BRF\\_01448\)](#page-74-0)*

communication overload.

Concept EnhancedBSWAllocation

[\[SRS\\_ModeMgm\\_09125\]](#page-35-0) [\[SRS\\_ModeMgm\\_09169\]](#page-37-0) [\[SRS\\_ModeMgm\\_09220\]](#page-41-0) [\[SRS\\_ModeMgm\\_09221\]](#page-34-1) [\[SRS\\_ModeMgm\\_09222\]](#page-35-1) [\[SRS\\_ModeMgm\\_09226\]](#page-37-1)

[\[SRS\\_ModeMgm\\_09236\]](#page-31-0) [\[SRS\\_ModeMgm\\_09237\]](#page-31-1) [\[SRS\\_ModeMgm\\_09238\]](#page-32-0) [\[SRS\\_ModeMgm\\_09239\]](#page-32-1)

[\[SRS\\_ModeMgm\\_09072\]](#page-16-0) [\[SRS\\_ModeMgm\\_09081\]](#page-46-0) [\[SRS\\_ModeMgm\\_09084\]](#page-46-1) [\[SRS\\_ModeMgm\\_09101\]](#page-19-0) [\[SRS\\_ModeMgm\\_09110\]](#page-39-0) [\[SRS\\_ModeMgm\\_09126\]](#page-18-0) [\[SRS\\_ModeMgm\\_09149\]](#page-47-0) [\[SRS\\_ModeMgm\\_09274\]](#page-18-1) [\[SRS\\_ModeMgm\\_09275\]](#page-19-1) [\[SRS\\_ModeMgm\\_09276\]](#page-19-2)

[\[SRS\\_ModeMgm\\_09168\]](#page-47-1) [\[SRS\\_ModeMgm\\_09250\]](#page-51-0) [\[SRS\\_ModeMgm\\_09259\]](#page-54-1) [\[SRS\\_ModeMgm\\_09260\]](#page-54-2) [\[SRS\\_ModeMgm\\_09263\]](#page-55-1) [\[SRS\\_ModeMgm\\_09264\]](#page-56-1) [\[SRS\\_ModeMgm\\_09278\]](#page-51-1) [\[SRS\\_ModeMgm\\_09279\]](#page-51-2)

[\[SRS\\_ModeMgm\\_09104\]](#page-13-0) [\[SRS\\_ModeMgm\\_09113\]](#page-23-0) [\[SRS\\_ModeMgm\\_09116\]](#page-20-1) [\[SRS\\_ModeMgm\\_09120\]](#page-21-2) [\[SRS\\_ModeMgm\\_09127\]](#page-20-2) [\[SRS\\_ModeMgm\\_09128\]](#page-14-1) [\[SRS\\_ModeMgm\\_09234\]](#page-27-2) [\[SRS\\_ModeMgm\\_09270\]](#page-14-0)

[\[SRS\\_ModeMgm\\_00049\]](#page-45-0) [\[SRS\\_ModeMgm\\_09097\]](#page-17-0) [\[SRS\\_ModeMgm\\_09100\]](#page-13-1) [\[SRS\\_ModeMgm\\_09145\]](#page-26-0)

[\[SRS\\_ModeMgm\\_09120\]](#page-21-2) [\[SRS\\_ModeMgm\\_09147\]](#page-21-3) [\[SRS\\_ModeMgm\\_09177\]](#page-70-1) [\[SRS\\_ModeMgm\\_09178\]](#page-71-0) [\[SRS\\_ModeMgm\\_09244\]](#page-61-0) [\[SRS\\_ModeMgm\\_09245\]](#page-61-1)

[\[SRS\\_ModeMgm\\_09236\]](#page-31-0) [\[SRS\\_ModeMgm\\_09237\]](#page-31-1) [\[SRS\\_ModeMgm\\_09238\]](#page-32-0) [\[SRS\\_ModeMgm\\_09239\]](#page-32-1)

[\[SRS\\_ModeMgm\\_09118\]](#page-24-0) [\[SRS\\_ModeMgm\\_09145\]](#page-26-0) [\[SRS\\_ModeMgm\\_09256\]](#page-53-1) [\[SRS\\_ModeMgm\\_09257\]](#page-53-2) [\[SRS\\_ModeMgm\\_09258\]](#page-53-0) [\[SRS\\_ModeMgm\\_09259\]](#page-54-1) [\[SRS\\_ModeMgm\\_09260\]](#page-54-2) [\[SRS\\_ModeMgm\\_09261\]](#page-54-0) [\[SRS\\_ModeMgm\\_09262\]](#page-55-0) [\[SRS\\_ModeMgm\\_09263\]](#page-55-1) [\[SRS\\_ModeMgm\\_09264\]](#page-56-1) [\[SRS\\_ModeMgm\\_09265\]](#page-56-0) [\[SRS\\_ModeMgm\\_09266\]](#page-56-2) [\[SRS\\_ModeMgm\\_09267\]](#page-57-0)

[\[SRS\\_ModeMgm\\_09231\]](#page-38-0)

[\[SRS\\_ModeMgm\\_09229\]](#page-68-0)

[\[SRS\\_ModeMgm\\_09280\]](#page-52-0)

[\[SRS\\_ModeMgm\\_09271\]](#page-14-2)

[\[SRS\\_ModeMgm\\_09254\]](#page-32-2)

[\[SRS\\_ModeMgm\\_09158\]](#page-41-1)

[\[SRS\\_ModeMgm\\_09255\]](#page-72-0)

[\[SRS\\_ModeMgm\\_09268\]](#page-57-1)

[\[SRS\\_ModeMgm\\_09253\]](#page-70-2)

[\[SRS\\_ModeMgm\\_09028\]](#page-39-1)

<span id="page-73-0"></span>**5 Requirements Tracing**

<span id="page-73-8"></span>**[RS\_BRF\_00131]** AUTOSAR shall support program

<span id="page-73-7"></span>**[RS\_BRF\_00206]** AUTOSAR shall support multi-core MCUs

<span id="page-73-13"></span>**[RS\_BRF\_01072]** AUTOSAR BSW shall provide callout

<span id="page-73-2"></span>**[RS\_BRF\_01096]** AUTOSAR shall support start-up and

<span id="page-73-1"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and

<span id="page-73-10"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-73-4"></span>**[RS\_BRF\_01152]** AUTOSAR shall support limited

<span id="page-73-6"></span>**[RS\_BRF\_01160]** AUTOSAR shall support BSW

<span id="page-73-5"></span>**[RS\_BRF\_01184]** AUTOSAR shall support different

<span id="page-73-14"></span>**[RS\_BRF\_01256]** AUTOSAR OS shall offer support to switch off cores

<span id="page-73-9"></span>**[RS\_BRF\_01296]** AUTOSAR RTE shall support and

system start-up

dynamic reconfiguration

methods of degradation

handle single and multiple

instantiation of Software Components

distribution on multi-core MCUs

<span id="page-73-12"></span>**[RS\_BRF\_01188]** No description [\[SRS\\_ModeMgm\\_09269\]](#page-58-0) [\[SRS\\_ModeMgm\\_09270\]](#page-14-0)

5

74 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

shutdown of ECUs

wake-up of ECUs and buses

configured BSW data resolved after

<span id="page-73-11"></span>**[RS\_BRF\_01088]** AUTOSAR shall offer interfaces

<span id="page-73-3"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

flow monitoring

**Requirement Description Satisfied by**

provide standardized interfaces

functions in order to implement certain functionality in integrator code

which allow to express high level application communication needs

of these.

The following table references the features specified in [\[11\]](#page-77-0) and links to the fulfillments

[\[SRS\\_ModeMgm\\_09179\]](#page-66-3) [\[SRS\\_ModeMgm\\_09184\]](#page-68-1)

[\[SRS\\_ModeMgm\\_00049\]](#page-45-0) [\[SRS\\_ModeMgm\\_09001\]](#page-22-0) [\[SRS\\_ModeMgm\\_09009\]](#page-24-1) [\[SRS\\_ModeMgm\\_09017\]](#page-16-1) [\[SRS\\_ModeMgm\\_09028\]](#page-39-1) [\[SRS\\_ModeMgm\\_09071\]](#page-48-0) [\[SRS\\_ModeMgm\\_09072\]](#page-16-0) [\[SRS\\_ModeMgm\\_09078\]](#page-43-4) [\[SRS\\_ModeMgm\\_09080\]](#page-45-1) [\[SRS\\_ModeMgm\\_09081\]](#page-46-0) [\[SRS\\_ModeMgm\\_09083\]](#page-46-2) [\[SRS\\_ModeMgm\\_09084\]](#page-46-1) [\[SRS\\_ModeMgm\\_09085\]](#page-47-2) [\[SRS\\_ModeMgm\\_09087\]](#page-49-0) [\[SRS\\_ModeMgm\\_09089\]](#page-49-1) [\[SRS\\_ModeMgm\\_09090\]](#page-59-1) [\[SRS\\_ModeMgm\\_09097\]](#page-17-0) [\[SRS\\_ModeMgm\\_09098\]](#page-17-1) [\[SRS\\_ModeMgm\\_09100\]](#page-13-1) [\[SRS\\_ModeMgm\\_09101\]](#page-19-0) [\[SRS\\_ModeMgm\\_09102\]](#page-15-0) [\[SRS\\_ModeMgm\\_09104\]](#page-13-0) [\[SRS\\_ModeMgm\\_09106\]](#page-40-1) [\[SRS\\_ModeMgm\\_09107\]](#page-33-4) [\[SRS\\_ModeMgm\\_09109\]](#page-34-2) [\[SRS\\_ModeMgm\\_09110\]](#page-39-0) [\[SRS\\_ModeMgm\\_09112\]](#page-34-3) [\[SRS\\_ModeMgm\\_09113\]](#page-23-0) [\[SRS\\_ModeMgm\\_09114\]](#page-23-1) [\[SRS\\_ModeMgm\\_09115\]](#page-25-0) [\[SRS\\_ModeMgm\\_09116\]](#page-20-1) [\[SRS\\_ModeMgm\\_09118\]](#page-24-0) [\[SRS\\_ModeMgm\\_09119\]](#page-15-1) [\[SRS\\_ModeMgm\\_09120\]](#page-21-2) [\[SRS\\_ModeMgm\\_09122\]](#page-12-4) [\[SRS\\_ModeMgm\\_09125\]](#page-35-0) [\[SRS\\_ModeMgm\\_09126\]](#page-18-0) [\[SRS\\_ModeMgm\\_09127\]](#page-20-2) [\[SRS\\_ModeMgm\\_09128\]](#page-14-1) [\[SRS\\_ModeMgm\\_09132\]](#page-59-2) [\[SRS\\_ModeMgm\\_09133\]](#page-59-3) [\[SRS\\_ModeMgm\\_09136\]](#page-16-2) [\[SRS\\_ModeMgm\\_09141\]](#page-60-0) [\[SRS\\_ModeMgm\\_09143\]](#page-38-1) [\[SRS\\_ModeMgm\\_09145\]](#page-26-0) [\[SRS\\_ModeMgm\\_09146\]](#page-22-1) [\[SRS\\_ModeMgm\\_09147\]](#page-21-3) [\[SRS\\_ModeMgm\\_09149\]](#page-47-0) [\[SRS\\_ModeMgm\\_09155\]](#page-50-0) [\[SRS\\_ModeMgm\\_09156\]](#page-50-1) [\[SRS\\_ModeMgm\\_09157\]](#page-48-1) [\[SRS\\_ModeMgm\\_09158\]](#page-41-1) [\[SRS\\_ModeMgm\\_09159\]](#page-42-1) [\[SRS\\_ModeMgm\\_09160\]](#page-35-2) [\[SRS\\_ModeMgm\\_09161\]](#page-36-0) [\[SRS\\_ModeMgm\\_09162\]](#page-37-2) [\[SRS\\_ModeMgm\\_09163\]](#page-38-2) [\[SRS\\_ModeMgm\\_09164\]](#page-25-1) [\[SRS\\_ModeMgm\\_09165\]](#page-25-2) [\[SRS\\_ModeMgm\\_09166\]](#page-26-1) [\[SRS\\_ModeMgm\\_09168\]](#page-47-1) [\[SRS\\_ModeMgm\\_09169\]](#page-37-0) [\[SRS\\_ModeMgm\\_09172\]](#page-47-3) [\[SRS\\_ModeMgm\\_09173\]](#page-22-2) [\[SRS\\_ModeMgm\\_09174\]](#page-66-4) [\[SRS\\_ModeMgm\\_09175\]](#page-71-1) [\[SRS\\_ModeMgm\\_09176\]](#page-71-2) [\[SRS\\_ModeMgm\\_09177\]](#page-70-1) [\[SRS\\_ModeMgm\\_09178\]](#page-71-0) [\[SRS\\_ModeMgm\\_09179\]](#page-66-3) [\[SRS\\_ModeMgm\\_09180\]](#page-67-1) [\[SRS\\_ModeMgm\\_09182\]](#page-68-2) [\[SRS\\_ModeMgm\\_09183\]](#page-72-1) [\[SRS\\_ModeMgm\\_09184\]](#page-68-1) [\[SRS\\_ModeMgm\\_09185\]](#page-28-0) [\[SRS\\_ModeMgm\\_09186\]](#page-28-1) [\[SRS\\_ModeMgm\\_09187\]](#page-29-0) [\[SRS\\_ModeMgm\\_09188\]](#page-29-1) [\[SRS\\_ModeMgm\\_09189\]](#page-29-2) [\[SRS\\_ModeMgm\\_09190\]](#page-29-3) [\[SRS\\_ModeMgm\\_09194\]](#page-30-0) [\[SRS\\_ModeMgm\\_09199\]](#page-30-1) [\[SRS\\_ModeMgm\\_09207\]](#page-61-2) [\[SRS\\_ModeMgm\\_09220\]](#page-41-0) [\[SRS\\_ModeMgm\\_09221\]](#page-34-1) [\[SRS\\_ModeMgm\\_09222\]](#page-35-1) [\[SRS\\_ModeMgm\\_09223\]](#page-42-2) [\[SRS\\_ModeMgm\\_09225\]](#page-36-1) [\[SRS\\_ModeMgm\\_09226\]](#page-37-1) [\[SRS\\_ModeMgm\\_09228\]](#page-67-0) [\[SRS\\_ModeMgm\\_09229\]](#page-68-0) [\[SRS\\_ModeMgm\\_09230\]](#page-69-0) [\[SRS\\_ModeMgm\\_09231\]](#page-38-0) [\[SRS\\_ModeMgm\\_09232\]](#page-40-2) [\[SRS\\_ModeMgm\\_09233\]](#page-40-3) [\[SRS\\_ModeMgm\\_09234\]](#page-27-2) [\[SRS\\_ModeMgm\\_09235\]](#page-27-3) [\[SRS\\_ModeMgm\\_09236\]](#page-31-0) [\[SRS\\_ModeMgm\\_09237\]](#page-31-1) [\[SRS\\_ModeMgm\\_09238\]](#page-32-0) [\[SRS\\_ModeMgm\\_09239\]](#page-32-1) [\[SRS\\_ModeMgm\\_09240\]](#page-69-1) [\[SRS\\_ModeMgm\\_09241\]](#page-69-2) [\[SRS\\_ModeMgm\\_09243\]](#page-60-1) [\[SRS\\_ModeMgm\\_09244\]](#page-61-0) [\[SRS\\_ModeMgm\\_09245\]](#page-61-1) [\[SRS\\_ModeMgm\\_09246\]](#page-44-0) [\[SRS\\_ModeMgm\\_09247\]](#page-44-1) [\[SRS\\_ModeMgm\\_09248\]](#page-44-2) [\[SRS\\_ModeMgm\\_09249\]](#page-50-2) 5

[\[SRS\\_ModeMgm\\_09228\]](#page-67-0)

[\[SRS\\_ModeMgm\\_09184\]](#page-68-1)

[\[SRS\\_ModeMgm\\_09159\]](#page-42-1)

4

5

75 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

**Requirement Description Satisfied by**

basic software layer

communication services

system diagnostic functionality

mode and state management

layer that is accessible from each

<span id="page-74-2"></span>**[RS\_BRF\_01408]** AUTOSAR shall provide a service

<span id="page-74-3"></span>**[RS\_BRF\_01424]** AUTOSAR services shall support

<span id="page-74-1"></span>**[RS\_BRF\_01440]** AUTOSAR services shall support

<span id="page-74-0"></span>**[RS\_BRF\_01448]** AUTOSAR services shall support

4 [\[SRS\\_ModeMgm\\_09250\]](#page-51-0) [\[SRS\\_ModeMgm\\_09251\]](#page-52-1) [\[SRS\\_ModeMgm\\_09253\]](#page-70-2) [\[SRS\\_ModeMgm\\_09254\]](#page-32-2) [\[SRS\\_ModeMgm\\_09255\]](#page-72-0) [\[SRS\\_ModeMgm\\_09270\]](#page-14-0) [\[SRS\\_ModeMgm\\_09271\]](#page-14-2) [\[SRS\\_ModeMgm\\_09272\]](#page-15-2) [\[SRS\\_ModeMgm\\_09274\]](#page-18-1) [\[SRS\\_ModeMgm\\_09275\]](#page-19-1) [\[SRS\\_ModeMgm\\_09276\]](#page-19-2) [\[SRS\\_ModeMgm\\_09277\]](#page-30-2)

[\[SRS\\_ModeMgm\\_09028\]](#page-39-1) [\[SRS\\_ModeMgm\\_09106\]](#page-40-1) [\[SRS\\_ModeMgm\\_09107\]](#page-33-4) [\[SRS\\_ModeMgm\\_09109\]](#page-34-2) [\[SRS\\_ModeMgm\\_09110\]](#page-39-0) [\[SRS\\_ModeMgm\\_09112\]](#page-34-3) [\[SRS\\_ModeMgm\\_09125\]](#page-35-0) [\[SRS\\_ModeMgm\\_09143\]](#page-38-1) [\[SRS\\_ModeMgm\\_09158\]](#page-41-1) [\[SRS\\_ModeMgm\\_09159\]](#page-42-1) [\[SRS\\_ModeMgm\\_09160\]](#page-35-2) [\[SRS\\_ModeMgm\\_09161\]](#page-36-0) [\[SRS\\_ModeMgm\\_09162\]](#page-37-2) [\[SRS\\_ModeMgm\\_09163\]](#page-38-2) [\[SRS\\_ModeMgm\\_09169\]](#page-37-0) [\[SRS\\_ModeMgm\\_09220\]](#page-41-0) [\[SRS\\_ModeMgm\\_09222\]](#page-35-1) [\[SRS\\_ModeMgm\\_09223\]](#page-42-2) [\[SRS\\_ModeMgm\\_09225\]](#page-36-1) [\[SRS\\_ModeMgm\\_09226\]](#page-37-1) [\[SRS\\_ModeMgm\\_09232\]](#page-40-2) [\[SRS\\_ModeMgm\\_09233\]](#page-40-3)

[\[SRS\\_ModeMgm\\_09001\]](#page-22-0) [\[SRS\\_ModeMgm\\_09009\]](#page-24-1) [\[SRS\\_ModeMgm\\_09017\]](#page-16-1) [\[SRS\\_ModeMgm\\_09072\]](#page-16-0) [\[SRS\\_ModeMgm\\_09102\]](#page-15-0) [\[SRS\\_ModeMgm\\_09115\]](#page-25-0) [\[SRS\\_ModeMgm\\_09116\]](#page-20-1) [\[SRS\\_ModeMgm\\_09119\]](#page-15-1) [\[SRS\\_ModeMgm\\_09122\]](#page-12-4) [\[SRS\\_ModeMgm\\_09128\]](#page-14-1) [\[SRS\\_ModeMgm\\_09136\]](#page-16-2) [\[SRS\\_ModeMgm\\_09164\]](#page-25-1) [\[SRS\\_ModeMgm\\_09165\]](#page-25-2) [\[SRS\\_ModeMgm\\_09166\]](#page-26-1) [\[SRS\\_ModeMgm\\_09173\]](#page-22-2) [\[SRS\\_ModeMgm\\_09235\]](#page-27-3) [\[SRS\\_ModeMgm\\_09270\]](#page-14-0) [\[SRS\\_ModeMgm\\_09271\]](#page-14-2)

[\[SRS\\_ModeMgm\\_09100\]](#page-13-1) [\[SRS\\_ModeMgm\\_09136\]](#page-16-2)

[\[SRS\\_ModeMgm\\_09078\]](#page-43-4) [\[SRS\\_ModeMgm\\_09087\]](#page-49-0) [\[SRS\\_ModeMgm\\_09089\]](#page-49-1) [\[SRS\\_ModeMgm\\_09240\]](#page-69-1)

[\[SRS\\_ModeMgm\\_09176\]](#page-71-2) [\[SRS\\_ModeMgm\\_09177\]](#page-70-1) [\[SRS\\_ModeMgm\\_09178\]](#page-71-0) [\[SRS\\_ModeMgm\\_09180\]](#page-67-1)

[\[SRS\\_ModeMgm\\_09090\]](#page-59-1) [\[SRS\\_ModeMgm\\_09132\]](#page-59-2)

[\[SRS\\_ModeMgm\\_09083\]](#page-46-2) [\[SRS\\_ModeMgm\\_09246\]](#page-44-0) [\[SRS\\_ModeMgm\\_09247\]](#page-44-1) [\[SRS\\_ModeMgm\\_09248\]](#page-44-2) [\[SRS\\_ModeMgm\\_09256\]](#page-53-1) [\[SRS\\_ModeMgm\\_09257\]](#page-53-2) [\[SRS\\_ModeMgm\\_09258\]](#page-53-0) [\[SRS\\_ModeMgm\\_09265\]](#page-56-0)

[\[SRS\\_ModeMgm\\_09071\]](#page-48-0) [\[SRS\\_ModeMgm\\_09157\]](#page-48-1)

[\[SRS\\_ModeMgm\\_09184\]](#page-68-1) [\[SRS\\_ModeMgm\\_09243\]](#page-60-1) [\[SRS\\_ModeMgm\\_09245\]](#page-61-1) [\[SRS\\_ModeMgm\\_09246\]](#page-44-0)

[\[SRS\\_ModeMgm\\_09228\]](#page-67-0)

[\[SRS\\_ModeMgm\\_09182\]](#page-68-2)

[\[SRS\\_ModeMgm\\_09272\]](#page-15-2)

[\[SRS\\_ModeMgm\\_09141\]](#page-60-0)

[\[SRS\\_ModeMgm\\_09241\]](#page-69-2)

[\[SRS\\_ModeMgm\\_09230\]](#page-69-0)

[\[SRS\\_ModeMgm\\_09133\]](#page-59-3)

[\[SRS\\_ModeMgm\\_09183\]](#page-72-1)

[\[SRS\\_ModeMgm\\_09249\]](#page-50-2)

4

<span id="page-75-8"></span>**[RS\_BRF\_01472]** AUTOSAR shall support modes [\[SRS\\_ModeMgm\\_09179\]](#page-66-3) [\[SRS\\_ModeMgm\\_09180\]](#page-67-1)

**Requirement Description Satisfied by**

standardized handling of watchdogs

component local modes, ECU global modes, and system wide modes

support standardized modes for ECU start up, ECU shut down with restart, and for putting an ECU to sleep

events which move an ECU out of the

SLEEP mode are handled

support standardized modes for handling of communication buses

perform actions based on the evaluation of configured rules

separate bus independent functionality from bus dependent

support initial values for signals

support a state management of buses

management shall support dynamic

support mechanism to keep a bus awake, and to be kept awake by a bus

5

76 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

bus access limitation

<span id="page-75-2"></span>**[RS\_BRF\_01464]** AUTOSAR services shall support

<span id="page-75-10"></span>**[RS\_BRF\_01480]** AUTOSAR shall support software

<span id="page-75-0"></span>**[RS\_BRF\_01488]** AUTOSAR RTE and BSW shall

<span id="page-75-1"></span>**[RS\_BRF\_01496]** AUTOSAR shall standardize how

<span id="page-75-3"></span>**[RS\_BRF\_01512]** AUTOSAR mode management shall

<span id="page-75-9"></span>**[RS\_BRF\_01528]** AUTOSAR mode management shall

functionality

<span id="page-75-7"></span>**[RS\_BRF\_01552]** AUTOSAR communication shall

<span id="page-75-11"></span>**[RS\_BRF\_01616]** AUTOSAR communication shall

<span id="page-75-4"></span>**[RS\_BRF\_01664]** AUTOSAR communication shall

<span id="page-75-6"></span>**[RS\_BRF\_01672]** AUTOSAR communication state

<span id="page-75-5"></span>**[RS\_BRF\_01680]** AUTOSAR communication shall

[\[SRS\\_ModeMgm\\_09176\]](#page-71-2) [\[SRS\\_ModeMgm\\_09183\]](#page-72-1) [\[SRS\\_ModeMgm\\_09245\]](#page-61-1) [\[SRS\\_ModeMgm\\_09247\]](#page-44-1)

[\[SRS\\_ModeMgm\\_09155\]](#page-50-0) [\[SRS\\_ModeMgm\\_09156\]](#page-50-1)

[\[SRS\\_ModeMgm\\_09249\]](#page-50-2)

[\[SRS\\_ModeMgm\\_09249\]](#page-50-2)

[\[SRS\\_ModeMgm\\_09243\]](#page-60-1)

[\[SRS\\_ModeMgm\\_09243\]](#page-60-1)

[\[SRS\\_ModeMgm\\_09169\]](#page-37-0)

[\[SRS\\_ModeMgm\\_09207\]](#page-61-2)

4

<span id="page-76-9"></span>**[RS\_BRF\_1096]** No description [\[SRS\\_ModeMgm\\_09114\]](#page-23-1) [\[SRS\\_ModeMgm\\_09235\]](#page-27-3) **Table 5.1: RequirementsTracing**

**Requirement Description Satisfied by**

support to put buses synchronously

support selective shutdown of nodes while bus communication is active

support the CAN communication bus

central classification and handling of abnormal operative conditions

<span id="page-76-13"></span>**[RS\_BRF\_01688]** AUTOSAR communication shall

<span id="page-76-12"></span>**[RS\_BRF\_01696]** AUTOSAR communication shall

<span id="page-76-14"></span>**[RS\_BRF\_01704]** AUTOSAR communication shall

<span id="page-76-15"></span>**[RS\_BRF\_01752]** AUTOSAR communication shall

<span id="page-76-11"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

<span id="page-76-16"></span>**[RS\_BRF\_02288]** Generic interfaces in AUTOSAR shall

<span id="page-76-4"></span>**6 References**

support FlexRay

support Complex Drivers

<span id="page-76-0"></span>[1] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager

<span id="page-76-1"></span>[2] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager

<span id="page-76-2"></span>[3] Specification of Watchdog Manager

<span id="page-76-5"></span>[5] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-76-7"></span>[7] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-76-10"></span>[9] Layered Software Architecture

AUTOSAR\_TPS\_SystemTemplate

<span id="page-76-8"></span>[8] Virtual Functional Bus AUTOSAR\_EXP\_VFB

<span id="page-76-17"></span>[10] System Template

<span id="page-76-6"></span>[6] Glossary

AUTOSAR\_SWS\_WatchdogManager

<span id="page-76-3"></span>[4] Specification of Communication Manager AUTOSAR\_SWS\_COMManager

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

77 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

to sleep

<span id="page-77-0"></span>[11] Requirements on AUTOSAR Features

78 of 78 Document ID 069: AUTOSAR\_SRS\_ModeManagement

AUTOSAR\_RS\_Features