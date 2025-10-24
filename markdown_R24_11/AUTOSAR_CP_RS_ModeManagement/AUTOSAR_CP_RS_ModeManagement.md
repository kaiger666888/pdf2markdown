• Use case based rework of EcuM

• Added chapter Service Discovery

• Removed "DRAFT"-tag from [\[SRS\\_ModeMgm\\_09249\]](#page-44-0)

SRS\_ModeMgm\_09266 and SRS\_ModeMgm\_09268

• Removed SRS\_ModeMgm\_09252

(BswM shall be able to directly request communication modes for the available

• SRS\_ModeMgm\_09249 (PNC gateway

and coordination functionality)

• Rework of PNC related ComM and NM

requirements

Control for SWCs

• Editorial Changes

• Editorial Changes

• Removed Draft from

Partial Networks)

• Editorial Changes

5

1 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

handling

**Document Title** Requirements on Mode

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 69

Management

**Document Change History**

• Concept "VNSM (Vehicle Network Stage

• Concept "EthernetWakeUpOnDataLine"

• Concept "Rework of PNC related ComM

• changed Document Status from Final to

• Clarification of Network Management

• Introduced Requirements Tracing

• Clarified post-build configurability of

describing the handling of sleep modes /

• Moved former SWS EcuM item

shutdown targets to SRS level

• Updated RS\_BSWandFeature as

• Formal update to comply with the

• Introduced links to feature documents

• Introduced new requirement to implement ECU degradation and

EnhancedBSWAllocation

standard doc template

• Removed Defensive Behavior

and NM handling" incorporated

Manager)" incorporated

incorporated

published

• No content changes

• EcuMFixed is obsolete

• Editorial changes

requirements

information

some requirements

• Enhanced Traceability

• Editorial changes

RS\_Feature

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

5

2 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-03-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

• Extension of BswM in order to implement the mode management relevant parts of

implement the communication mode management relevant parts of the Partial

• The new module BswM (BSW Mode

• The EcuM-Flex (ECU State Manager [\[2\]](#page-73-1) Flexible) which has freely configurable

• New functionality within the EcuM-Flex to support: Multi Core, Alarm Clocks and

Defensive Behaviour of BSWMs

• Extension of the WdgM (Watchdog

• SRS\_ModeMgm\_09173 added for clarification of ECU State Manager [\[2\]](#page-73-1)

• BSW09088 removed due to introduction of Bus-specific State Managers below

• BSW09130 and BSW09131 removed due to direct initialization of the

communication stack by the ECU State

• BSW09170 and BSW09171 added for alive supervision during startup,

• SRS\_ModeMgm\_09172 added for

clarification of Communication Manager

5

the Partial Networks concept.

• Extension of ComM in order to

Networks concept.

Manager [\[1\]](#page-73-0)).

Manager [\[3\]](#page-73-2)) by:

• program flow monitoring

• Legal disclaimer revised

• Legal disclaimer revised

Manager [\[2\]](#page-73-1)

[\[4\]](#page-73-3) behavior

5

3 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

shutdown, and sleep

Communication Manager [\[4\]](#page-73-3)

• windowed watchdogs

behavior

states.

4

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

4 • SRS\_ModeMgm\_09173 added for clarification of ECU State Manager [\[2\]](#page-73-1)

• Rephrased multiple requirements to clarify behavior and configuration

• Document meta information extended

• BSW09075 removed (moved to SRS

• References to OSEK OS replaced with

• Formal adjustments and glossary update

• Small layout adaptations made

SRS\_ModeMgm\_09168 and SRS\_ModeMgm\_09169 created

references to AUTOSAR OS

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

4

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

Administration • Initial Release

4 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

behavior

classes

General)

• New requirements

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-7-0) 8

[2 Conventions to be used](#page-8-0) 9

[3 Acronyms and abbreviations](#page-9-0) 10

[4 Requirements Specification](#page-14-0) 15

[4.1 ECU State Management](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.1 Functional Overview](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.2 Use Cases](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.1.3 Functional Requirements](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [4.1.3.1 Use case 1: Start up ECU](#page-17-1) . . . . . . . . . . . . . . . . 18 [4.1.3.2 Use case 2: Wake up ECU](#page-18-0) . . . . . . . . . . . . . . . 19 [4.1.3.3 Use case 3: Put ECU to sleep](#page-18-1) . . . . . . . . . . . . . . 19 [4.1.3.4 Use case 4: Shutdown and reset ECU](#page-19-0) . . . . . . . . . 20 [4.1.3.5 Use case 5: Keep ECU fully operational \(RUN\)](#page-19-1) . . . . 20

[4.1.3.6 Use case 6: Prepare ECU for Shutdown](#page-20-0)

[4.2 Watchdog Manager](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.2.1 Functional Overview](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.2.2 Functional Requirements](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [4.2.2.1 Initialization](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.2.2.2 Normal Operation](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [4.2.2.3 Configuration](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [4.2.3 Fault Operation](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [4.3 Communication Manager](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [4.3.1 Functional Overview](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36 [4.3.2 Functional Requirements](#page-35-2) . . . . . . . . . . . . . . . . . . . . . 36 [4.3.2.1 Normal Operation](#page-35-3) . . . . . . . . . . . . . . . . . . . . . 36 [4.3.2.2 Configuration](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55

[4.4 Basic Software Mode Manager](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . 58 [4.4.1 Functional Overview](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . 58 [4.4.1.1 Interfaces between Mode -Requester, -Manager and](#page-58-0)

[4.5 Service Discovery Control for SWCs](#page-69-0) . . . . . . . . . . . . . . . . . . . . 70

[5 Requirements Tracing](#page-70-0) 71

6 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

[4.4.1.2 Relation of Modes](#page-59-0) . . . . . . . . . . . . . . . . . . . . 60 [4.4.2 Functional Requirements](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [4.4.2.1 Normal Operation](#page-61-1) . . . . . . . . . . . . . . . . . . . . . 62 [4.4.2.2 Configuration](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67

[4.1.3.7 Use case 9: Activate Bootloader](#page-21-0) . . . . . . . . . . . . 22 [4.1.3.8 Use case 7: Schedule Wake-up Alarms](#page-21-1) . . . . . . . . 22 [4.1.3.9 Use case 8: Provide time since startup](#page-22-0) . . . . . . . . . 23 [4.1.3.10 Common](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23

[\(POST\\_RUN state\)](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21

[-User](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59

**Contents**

[6 References](#page-73-4) 74

[A History of Requirements](#page-74-0) 75

[lease R22-11](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [A.1.1 Added Requirements in R22-11](#page-74-2) . . . . . . . . . . . . . . . . . 75 [A.1.2 Changed Requirements in R22-11](#page-74-3) . . . . . . . . . . . . . . . . 75 [A.1.3 Deleted Requirements in R22-11](#page-75-0) . . . . . . . . . . . . . . . . . 76

[lease R23-11](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [A.2.1 Added Requirements in R23-11](#page-75-2) . . . . . . . . . . . . . . . . . 76 [A.2.2 Changed Requirements in R23-11](#page-75-3) . . . . . . . . . . . . . . . . 76 [A.2.3 Deleted Requirements in R23-11](#page-75-4) . . . . . . . . . . . . . . . . . 76

[lease R24-11](#page-75-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [A.3.1 Added Requirements in R24-11](#page-75-6) . . . . . . . . . . . . . . . . . 76 [A.3.2 Changed Requirements in R24-11](#page-75-7) . . . . . . . . . . . . . . . . 76 [A.3.3 Deleted Requirements in R24-11](#page-76-0) . . . . . . . . . . . . . . . . . 77

[A.1 Requirement History of this Document According to AUTOSAR Re-](#page-74-1)

[A.2 Requirement History of this Document According to AUTOSAR Re-](#page-75-1)

[A.3 Requirement History of this Document According to AUTOSAR Re-](#page-75-5)

7 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

<span id="page-7-0"></span>**1 Scope of Document**

leased;

the ECU.

defined in [REF].

for all modules of the AUTOSAR mode management:

hardware watchdog in a suitable way;

the independent applications.

The goal of this document is to define the functional and non-functional requirements

• ECU State Manager [\[2\]](#page-73-1) (EcuM) which manages startup and shutdown of the ECU. This includes triggering the shutdown when all requests for run are re-

• Watchdog Manager [\[3\]](#page-73-2) (WdgM) which collects the indications of aliveness and correct execution order from the independent applications and relays them to the

• Communication Manager [\[4\]](#page-73-3) (ComM) which coordinates the communication of

• Basic Software Mode Manager (BswM) which organizes mode handling and

All modules are needed if more than one independent software component resides on

The location of these modules within the whole AUTOSAR ECU SW Architecture is

8 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

mode related interaction of SW-Cs and the BSW modules.

<span id="page-8-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

([\[5\]](#page-73-5)).

Traceability ([\[5\]](#page-73-5)).

force of these words.

the specification.

different course.

this label.

provides.)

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

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

9 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

provided from the SW-C itself to the Watchdog Manager [\[3\]](#page-73-2).

standardized by the Mode Managers in the BSW. The scope of an Application Mode is a limited number of SW-Cs that belongs to a logical Application. If a mode only affects one

An Application Mode may be distributed across multiple ECUs or may be local to one ECU depending on the distribution of the SW-C belonging to that application.

not standardized. It collects environmental data and Mode Requests via application-specific (non-standardized) interfaces from other SW-Cs. It can switch Application Modes (that are not controlled and standardized by the Mode Managers in the BSW). It can also request modes from other Mode Managers, specifically from Mode

by the Mode Manager in the BSW. A BSW Mode is always

mode requests via a standardized interface and controls functionality of other BSW modules accordingly. Examples are: LIN Schedule Table Switching, Enabling/Disabling

possible to send/receive, only receive, neither send nor

communication from a given user (e.g. a runnable requiring an operational communication stack). However, it can neither be assumed that the request will be fulfilled within a certain time nor that it will be fulfilled at all. The demander itself has to make sure that communication is indeed established, by using query functions or callbacks.

composition, it is an Application Mode.

Examples: Normal Operation, Limp Home

Examples: EcuM Modes, ComM Modes

Managers in the BSW.

local to one ECU.

I-PDU Groups, ...

receive.

span several atomic SW-Cs. AUTOSAR provides the element of a "composition" to formally group several atomic SW-Cs of an application. A composition is used to structure the description and does not affect the generated code. Note: The atomic SW-Cs in a composition can still be mapped to different ECUs. Application Modes are therefore 'local' to an application but can be 'global' to several ECUs.

<span id="page-9-0"></span>**3 Acronyms and abbreviations**

ment that are not included in the AUTOSAR Glossary [\[6\]](#page-73-6).

Acronym: Description:

The glossary below includes acronyms and abbreviations relevant to Mode Manage-

Alive indication Indication that a supervised SW-C is alive - meaning active -

Application Applications are used synonymous to a SW-C. A SW-C may

Application Mode An Application Mode is a mode that is not controlled and

Application Mode Manager An Application Mode Manager is a SW-C therefore a priori

BSW Mode A BSW Mode is mode, which is controlled and standardized

BSW Mode Manager [\[1\]](#page-73-0) The BSW Mode Manager [\[1\]](#page-73-0) is a BSW module that collects

Communication mode Related to a physical channel or to a user, it indicates if it is

5

10 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

Communication request A communication request indicates a demand for

Active wake-up Wake-up caused by the ECU e.g. by a sensor.

State Manager [\[2\]](#page-73-1). They represent a structured model that extends the power modes of the ECU with states and transitions to support necessary activities of software to

operational, i.e. not running. It comprises all meanings of off, sleeping, frozen, etc. Using this definition is beneficial since

machines that are running in the vehicle that are relevant to a particular entity, e.g. a SW-C, a BSW module, an

In its lifetime, an entity changes between a set of mutually exclusive modes. These changes are triggered by environmental data, e.g. signal reception, operation

Component Template and implemented by the RTE [\[7\]](#page-73-7). A Mode Declaration Group defines a number of mutually exclusive modes. There is no hierarchy of modes within a

Each Mode Declaration Group describes only one aspect of the whole system. All modes of all Mode Declaration Groups on an ECU describe the abstract mode of the ECU. Similarly, all modes of all Mode Declaration Groups in a system describe the abstract mode of all ECUs in the system. (The mode is abstract because it cannot be physically accessed,

There is a standardized set of Mode Declaration Groups defined in the BSW, e.g. ComM, WdgM, EcuM. Each system designer is free to extend the number of Mode Declaration

Only one Mode Manager is allowed to switch the mode of an instance of a Mode Declaration Group. (Limitation in VFB

Examples of Mode Managers are: EcuM, ComM, WdgM and

Note: If a SW-C Mode Manager switches modes directly, the mode arbitration in the BSW Mode Manager [\[1\]](#page-73-0) cannot resolve conflicts. Thus, it is recommended to use multi-level mode arbitration, of SW-C mode Manager and BSW Mode

Groups and define his/her own modes in there.

module (and optionally additionally by an SW-C). The Mode Manager collects requests from Mode Requesters, arbitrates them and switches the mode of its

Mode Declaration Group(s) accordingly.

which contains a Mode Declaration Group.

Note: This is called Mode Port in SWS RTE [\[7\]](#page-73-7) -> To distinguish it from Mode Request Ports, we should call it

enter/leave these power modes.

it has no predefined meaning.

application, a whole vehicle

Mode Declaration Group.

it just exists conceptually).

invocation.

[\[8\]](#page-73-8)) Mode Manager A Mode Manager is a role that can be taken by either a BSW

BswM

Mode Port A Mode Port is port that has a Sender-Receiver Interface

5

11 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

Manager [\[1\]](#page-73-0)

Mode Switch Port

4

ECU state General term to indicate the states managed by the ECU

Inoperation An artificial word to describe the ECU when it is not

Mode A mode is a certain set of states of the various state

Mode Declaration Group A Mode Declaration Group is defined in the Software

Low-power mode All power modes except "on" (full power).

Acronym: Description:

Mode Manager that requests the Mode Manager to switch to

For Mode Managers in the BSW the interface to send a Mode Request is a standardized client-server interface defined by the corresponding Mode Manager. Examples: Client-server interface ComM\_UserRequest with operation

For Application Mode Managers the interface can be any client-server or sender-receiver interface defined by the

requesting a mode from a Mode Manager. It can be a

For Mode Managers in the BSW the Mode Request Port is

Note: For EcuM, ComM and WdgM it is always a Provided

the hardware design, the ECU can or cannot react to passive wake-up in this state (wakeability is not required in

bus or wakeup-line) to the ECU currently in focus.

A Port Group can be used to request all associated communication resources and to inquire their state. Thereby, the Port Group also defines a mapping between Application Ports and Communication Resources. Thus, the purpose of a port group is to have an abstraction of the required communication resources of that functionality

For example, an Application contains normal-operation functionality and limp-home functionality with reduced communication requirements. Then it is useful to define two Port Groups, A and B. A contains the ports that are necessary for the normal-operation functionality and B contains the ports for the limp-home functionality. Thereby, the Application can recognize the condition when the communication resources for normal operation are unavailable but are sufficient for limp home.

Port Groups are defined on SW-C composition level, which means that they may be distributed on several ECUs. The requests and indications for the Port Groups shall however only affect the portion of the Port Group that is local to an ECU. If distributed control of Port Groups is needed it can be handled on "Application Mode Management" level (above the RTE [\[7\]](#page-73-7)) using normal communication features.

be a member of multiple Port Groups.

realize the same functionality in the Application. A port can

Client-Server or a Sender-Receiver Port.

Client-Server Port. For BswM it is a Required

4

a certain mode.

Mode Manager.

standardized.

Mode Manager.

this state).

Sender-Receiver Ports.

RequestComMode(...).

Mode Request A Mode Request is some information communicated to a

Mode Request Port A Mode Request Port is a port with the special semantics of

Mode Requester A Mode Requester is an entity that requests modes from a

Mode User A Mode User is an entity that reacts on mode changes. OFF state ECU state. It denotes the unpowered ECU. Depending on

Passive wake-up Wakeup initiated by another ECU and propagated (e.g. by

5

12 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

PNC bit vector length Represent the length of a PNC bit vector in bytes. PNC bit vector Represent the Partial Network information in a NM frame. Port Group A Port Group is a logical group of ports that are needed to

Mode Switch Port Favored replacement of phrase Mode Port

Acronym: Description:

off, sleep, standby, etc... The last two items can take several forms depending on hardware capabilities (reduced clock,

valid program sequence seen during valid execution of a

initialized and application software components are able to

shutdown. If the SLEEP state supports several sleep modes, the shutdown target shall indicate the chosen sleep mode.

ECU's capabilities. "Sleep mode" is the overall abstracted term for a variety of low-power modes that could exist at different CPU's, which have in common that they currently do

but power is still supplied, and if configured correctly, the ECU is wakeable. The SLEEP state provides a configurable set of sleep modes which typically are a trade off between power consumption and time to restart the ECU.

not perform code-execution, but are still powered.

the monitoring of the Watchdog Manager [\[3\]](#page-73-2). Each supervised entity has exactly one identifier. A supervised entity denotes a collection of checkpoints within a software component or basic software module. There may be zero, one or more supervised entities in a software component or

the Communication Manager [\[4\]](#page-73-3). A user may be a runnable entity, a SW-C/BSW or even a group of SW-Cs/BSWs, which acts as a single unit towards the ECU State Manager [\[2\]](#page-73-1)

standardized by the Mode Managers in the BSW. The scope of a Vehicle Mode is the whole vehicle. If a mode affects

A Vehicle Mode is by definition distributed across the whole

Example: Transport Mode, Power Saving Mode, Ignition On,

or a toggling IO line can be wake-up events. Similarly, the internal SW representation, e.g. an interrupt, may also be

basic software module.

and the Communication Manager [\[4\]](#page-73-3).

multiple compositions, it is a Vehicle Mode.

Mode Manager that switches Vehicle Modes.

4

Power mode Hardware power mode of the ECU. Typically: on (full power),

Program flow monitoring Technique to detect errors that cause a divergence from the

RUN state ECU state. The ECU is fully functional, all BSW modules are

Shutdown target The chosen low-power state (OFF, SLEEP) for the next

Sleep mode The term "mode" is related to the current availability of the

SLEEP state ECU state. It is an energy saving state: no code is executed

Supervised Entity A supervised entity is a software entity which is included in

User Concept for requestors of the ECU State Manager [\[2\]](#page-73-1) and of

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

13 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

program.

run.

peripheral standby, etc.).

Acronym: Description:

State/communication requestor See User.

Abbreviation: Description: BSW Basic Software

BswM Basic Software Mode Manager ComM Communication Manager [\[4\]](#page-73-3)

DEM Diagnostic Event Manager EcuM ECU State Manager [\[2\]](#page-73-1) FiM Function Inhibition Manager

RE Runnable Entity SW-C Software Component WdgM Watchdog Manager [\[3\]](#page-73-2)

DCM Diagnostic Communication Manager [\[4\]](#page-73-3)

**Table 3.2: Abbreviations**

14 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

<span id="page-14-0"></span>**4 Requirements Specification**

ment.

ment;

dling.

<span id="page-14-1"></span>**4.1 ECU State Management**

<span id="page-14-2"></span>**4.1.1 Functional Overview**

• ECU startup,

• ECU sleep,

• ECU shutdown,

• and ECU wake-up

This chapter describes all requirements driving the work to define the Mode Manage-

• the ECU State Manager [\[2\]](#page-73-1), controlling the startup and shutdown phase of

• the Communication Manager [\[4\]](#page-73-3), in charge of the network resource manage-

• the Watchdog Manager [\[3\]](#page-73-2), responsible for triggering the watchdog based on the

• the Basic Software Mode Manager [\[1\]](#page-73-0), responsible for supporting the mode han-

The Mode Management cluster is in charge of four Basic Software modules:

aliveness status and control flow status of application software.

In the following, requirements will be assigned to each of these modules.

[Figure](#page-15-0) [4.1](#page-15-0) shows the high level state machine of the ECU State Management.

15 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The ECU State Management handles basic activities related to

• ECU reset (including activation of the bootloader),

AUTOSAR BSW modules including startup and shutdown of the OS;

<span id="page-15-0"></span>**Figure 4.1: State Machine of the ECU State Management**

After basic initialization of the ECU has been completed, the ECU State Management switches to the normal operation state (UP state). While in normal operation state, the ECU State Management hands over control to the BSW Mode Management (refer to

The ECU State Management will remain in that state until the BSW Mode Management

16 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

indicates, that the ECU should go to sleep or should shutdown.

chapter [4.4\)](#page-57-0).

Applications would typically interface with the BSW Mode Management to request or release the ECU's normal operation mode, because the BSW Mode Management pro-

Alternatively, applications which do not need the flexibility offered by the BSW Mode Management may interface directly with the ECU State Management to request or release the ECU's normal operation mode. For those applications the ECU State Management supports two (sub-)states "RUN" and "POST\_RUN" while in the normal operation state. Specifically legacy applications make use of the standardized states RUN

Additionally, to the above ECU state handling the ECU State Management provides the

The following use case diagram shows the typical use cases of the ECU State Man-

**Figure 4.2: Use cases of ECU State Management**

17 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

vides full flexibility with respect to BSW mode handling (refer to chapter [4.4\)](#page-57-0).

and POST\_RUN and benefit from the simplified mode handling.

time since ECU start-up.

agement and the actors.

<span id="page-16-0"></span>**4.1.2 Use Cases**

• initialize the ECU HW and selected BSW in a configurable

• and hand-over control to BSW Mode Management for initialization of the rest of the BSW and the application.

• and resumes execution of the operating system/schedul-

This use case keeps the ECU alive, while application requests

This use case prepares the ECU for shutdown, if no application

**Use Case Name Use Case Description**

This use case is to

order

This use case is to

ing

off or resets the ECU

Activate Bootloader This use case is to activate the bootloader upon ECU reset Schedule Wake-up Alarms This use case is schedule alarms and to wake up the ECU, when

an alarm expires

last ECU startup

<span id="page-17-2"></span>**[SRS\_ModeMgm\_00001] Initialization of Basic Software modules** d

• and start the operating system

of the BSW and the application.

are pending

• and start the operating system

• validates the wake-up

Put ECU to sleep This use case suspends the operating system/scheduling and puts the ECU HW to sleep Shutdown ECU This use case shuts down the ECU upon request, i.e., switches

request is pending to keep it alive

Provide time since startup This use case is to provide the time that has elapsed since the

When ECU is powered up or woken up, then the ECU State Management shall

• and hand-over control to BSW Mode Management for initialization of the rest

• initialize the ECU HW and selected BSW in a configurable order

18 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

• and initializes selected BSW

Start up ECU

Wake up ECU

(RUN state)

*Description:*

c

(POST\_RUN state)

Keep ECU fully operational

Prepare ECU for shutdown

<span id="page-17-0"></span>**4.1.3 Functional Requirements**

<span id="page-17-1"></span>**4.1.3.1 Use case 1: Start up ECU**

<span id="page-18-0"></span>**4.1.3.2 Use case 2: Wake up ECU**

c

c

c

c

<span id="page-18-5"></span>**[SRS\_ModeMgm\_00005] Reason for last wake-up** d

<span id="page-18-3"></span>**[SRS\_ModeMgm\_00003] Validation of wake-ups** d

shall validate the wake-up event.

<span id="page-18-4"></span>**[SRS\_ModeMgm\_00004] Handling of valid wake-ups** d

<span id="page-18-1"></span>**4.1.3.3 Use case 3: Put ECU to sleep**

<span id="page-18-2"></span>**[SRS\_ModeMgm\_00002] Put ECU to sleep** d

*Description:* When requested by the BSW, then the ECU State Management shall provide the reason/source of the latest validated wake-up.

*Description:* When wake-up event occurs in ECU HW, then the ECU State Management

*Description:* When a valid wake-up event has been successfully validated, then the ECU

*Description:* If supported by HW then, when the SLEEP state is entered, then the ECU State Management shall put the ECU to the selected sleep mode.

19 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

State Management shall re-start the BSW.

When the SHUTDOWN state is entered, then the ECU State Management shall

• and de-initialize selected BSW in a configurable order • and stop the ECU (e.g. MCU reset, watchdog reset).

*Description:* When SHUTDOWN state is entered, then the ECU State Management shall shutdown the ECU synchronously across all cores.

*Description:* When requested by application or the BSW, then the ECU State Management

*Description:* The ECU State Management shall allow to enable or disable the states RUN

*Description:* When the Start-up is finished, then the ECU State Management shall enter fully

20 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

shall provide the reason for the latest shutdown.

<span id="page-19-3"></span>**[SRS\_ModeMgm\_00007] Synchronous shutdown across cores** d

<span id="page-19-0"></span>**4.1.3.4 Use case 4: Shutdown and reset ECU**

shutdown the ECU, i.e. • stop the operating system

<span id="page-19-5"></span>**[SRS\_ModeMgm\_00023] Reason for last shutdown** d

<span id="page-19-1"></span>**4.1.3.5 Use case 5: Keep ECU fully operational (RUN)**

<span id="page-19-4"></span>**[SRS\_ModeMgm\_00008] Enter RUN state after start-up** d

functional state (RUN state).

and POST\_RUN.

<span id="page-19-6"></span>**[SRS\_ModeMgm\_00024] Configure states RUN and POST\_RUN** d

<span id="page-19-2"></span>**[SRS\_ModeMgm\_00006] Shutdown ECU** d

*Description:*

c

c

c

c

c

<span id="page-20-2"></span>**[SRS\_ModeMgm\_00010] Switch to RUN state** d

functional state (RUN state),

<span id="page-20-0"></span>**4.1.3.6 Use case 6: Prepare ECU for Shutdown (POST\_RUN state)**

• ECU is in fully functional state (RUN state)

<span id="page-20-1"></span>**[SRS\_ModeMgm\_00009] Switch to POST\_RUN state** d

(POST\_RUN state).

<span id="page-20-3"></span>**[SRS\_ModeMgm\_00011] Enter SHUTDOWN or SLEEP** d

or enter SLEEP state.

<span id="page-20-4"></span>**[SRS\_ModeMgm\_00012] Select target shutdown state** d

• ECU is in shutdown synchronization state (POST\_RUN state)

• and a configurable user in the application requests to switch to fully

then the ECU State Management shall enter fully functional state (RUN state).

• and no configurable user in the application requests to remain in that state,

then the ECU State Management shall enter synchronization state

• ECU is in shutdown synchronization state (POST\_RUN state)

*Description:* The ECU State Management shall allow to select target state after leaving the

21 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

POST\_RUN state (i.e., SHUTDOWN or SLEEP).

• and no user in the application requests to remain in that state any longer • and no user in the application requests to enter the fully functional state,

then the ECU State Management shall shutdown the ECU (SHUTDOWN state)

If

If

If

*Description:*

*Description:*

*Description:*

c

c

c

c

When requested by application, then the ECU State Management shall switch

Activating the bootloader is only intended for application SW related to

*Description:* When requested by users in the application, then the ECU State Management

shall activate and de-activate a Wake-up Alarm.

*Description:* If ECU is in sleep, when a Wake-up Alarm expires, then the ECU State

*Description:* At wake-up the ECU State Management shall cancel all Wake-up Alarm

*Description:* If ECU is powered, then the ECU State Management shall increment the Alarm

22 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

Management shall wake up the ECU.

<span id="page-21-0"></span>**4.1.3.7 Use case 9: Activate Bootloader**

*Description:*

c

c

c

c

c

<span id="page-21-6"></span>**[SRS\_ModeMgm\_00022] Activate Bootloader** d

to the Bootloader.

<span id="page-21-1"></span>**4.1.3.8 Use case 7: Schedule Wake-up Alarms**

<span id="page-21-3"></span>**[SRS\_ModeMgm\_00017] ECU Wake-up by Alarm** d

<span id="page-21-4"></span>**[SRS\_ModeMgm\_00018] Cancel all Wake-Up Alarms** d

<span id="page-21-5"></span>**[SRS\_ModeMgm\_00019] Increment Alarm Clock** d

Clock (every second).

requests.

**Additional information:**

diagnostics (boot management).

<span id="page-21-2"></span>**[SRS\_ModeMgm\_00016] Start and cancel Wake-up Alarm** d

<span id="page-22-0"></span>**4.1.3.9 Use case 8: Provide time since startup**

<span id="page-22-2"></span>**[SRS\_ModeMgm\_00013] Increment ECU clock** d

<span id="page-22-3"></span>**[SRS\_ModeMgm\_00014] Set ECU clock** d

c

c

c

c

c

*Description:*

<span id="page-22-1"></span>**4.1.3.10 Common**

Clock (every second).

the ECU Clock time.

development.

**Additional information:**

<span id="page-22-4"></span>**[SRS\_ModeMgm\_00015] Provide time since power-up** d

<span id="page-22-6"></span>**[SRS\_ModeMgm\_00021] State changes are global** d

*Description:* If ECU is powered, then ECU State Management shall increment the ECU

ECU State Management shall allow dedicated users in the application to set

Setting the ECU Clock time is only intended for test purposes during

current time since power-up of the ECU (with a resolution of 1 sec).

*Description:* When requested by application, then ECU State Management shall provide

<span id="page-22-5"></span>**[SRS\_ModeMgm\_00020] Execute external code on state transitions** d

*Description:* The ECU State Management shall provide the ability to execute external,

*Description:* When a state change is requested, then the ECU State Management shall switch to the same new ECU state globally across all cores.

23 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

statically configured code at each transition between ECU states.

The Watchdog Manager [\[3\]](#page-73-2) is a basic software module of the standardized basic software architecture of AUTOSAR (service layer). It is intended to supervise the reliability of application execution with respect to timing constraints (temporal program flow monitoring) and with respect to the correct sequence of execution (logical program flow

Derived from the layered architecture approach [\[9\]](#page-73-9), a decoupling between application timing constraints and watchdog hardware timing constraints becomes possible. Based on this decoupling the Watchdog Manager [\[3\]](#page-73-2) provides temporal program flow monitoring (alive-supervision) of several independent applications as well as logical program flow monitoring (the supervision of the correct execution order) while trigger-

• Supervision of multiple individual applications located on the ECU, having independent timing constraints and requiring a special supervision of runtime be-

• Logical supervision of safety-related tasks and periodic functions (main func-

• Possibility to switch off supervision of individual applications, without violating the

• Triggering of internal or external, standard or window, watchdog, via a watchdog driver. The access to the internal or external watchdog will be handled by the

• Selection of the watchdog mode (Off Mode, Slow Mode, Fast Mode) depending

Much more details about these functionalities can be found in the Watchdog Manager

24 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The following features are provided by the Watchdog Manager [\[3\]](#page-73-2):

• Fault-reaction mechanism for each independent supervised entity.

watchdog triggering (e.g. for inhibited applications).

on the ECU state and the hardware capabilities.

<span id="page-23-0"></span>**4.2 Watchdog Manager**

<span id="page-23-1"></span>**4.2.1 Functional Overview**

ing the watchdog hardware.

tions).

[\[3\]](#page-73-2).

haviour and aliveness.

Watchdog Interface.

monitoring).

<span id="page-24-0"></span>**4.2.2 Functional Requirements**

*Rationale:* Basic functionality.

–

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

Manager [\[3\]](#page-73-2) modes.

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

the watchdog. *Use Case:* Usage within safety relevant systems.

–

<span id="page-24-2"></span>**[SRS\_ModeMgm\_09107] The Watchdog Manager shall provide an initialization**

The Watchdog Manager [\[3\]](#page-73-2) shall provide an initialization service.

<span id="page-24-3"></span>**[SRS\_ModeMgm\_09109] It shall be possible to prohibit the disabling of watchdog**

This service allows the selection of one of the statically configured Watchdog

It shall be possible to configure, by means of a pre-processor switch, whether the Watchdog Manager [\[3\]](#page-73-2) initialization service and the Watchdog Manager [\[3\]](#page-73-2)

mode selection service allow the disabling of the watchdog or not.

*Rationale:* Avoid the presence of code sequences in a safety relevant ECU that disable

25 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

<span id="page-24-1"></span>**4.2.2.1 Initialization**

**service**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Use Case:* – *Dependencies:* –

d

c

d

c

<span id="page-25-3"></span>**[SRS\_ModeMgm\_09112] The Watchdog Manager shall cyclically check the peri-**

supervised entities, in order to detect aliveness of application.

*Rationale:* This requirement is needed by AUTOSAR Software Components requiring a special supervision of runtime behavior and aliveness.

<span id="page-25-2"></span>**[SRS\_ModeMgm\_09221] The Watchdog Manager shall check the correct se-**

*Description:* The Watchdog Manager [\[3\]](#page-73-2) shall check the correct sequence of code

*Use Case:* SW-Cs and BSW modules call logical program flow monitoring in order to detect the deviation from the correct execution sequence.

<span id="page-25-1"></span>**[SRS\_ModeMgm\_09125] The Watchdog Manager shall provide a service allowing**

5

26 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The Watchdog Manager [\[3\]](#page-73-2) shall provide a service allowing supervised entities

to forward an alive indication, thus updating the temporal program flow

*Rationale:* To enable to detect if a program runs in an incorrect sequence.

*Upstream requirements:* [RS\\_BRF\\_00131,](#page-70-1) [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

monitoring for the given entity.

execution in supervised entities.

*Description:* The Watchdog Manager [\[3\]](#page-73-2) shall cyclically check the periodicity of the

<span id="page-25-0"></span>**4.2.2.2 Normal Operation**

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

d

c

d

c

d

**odicity of the supervised entities**

–

–

**the Update temporal program flow monitoring**

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

**quence of code execution in supervised entities** *Upstream requirements:* [RS\\_BRF\\_00131,](#page-70-1) [RS\\_BRF\\_01448](#page-71-1)

4

<span id="page-26-0"></span>**[SRS\_ModeMgm\_09222] The Watchdog Manager shall provide a service allowing**

*Rationale:* This requirement is needed by SW-Cs and BSW modules requiring a special

<span id="page-26-1"></span>**[SRS\_ModeMgm\_09160] The Watchdog Manager shall provide the indication of**

entity has failed shall also be made available to the application.

27 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The Watchdog Manager [\[3\]](#page-73-2) shall be able to notify the application when the monitoring of a supervised entity by temporal program flow monitoring fails. This information shall be forwarded through the RTE [\[7\]](#page-73-7) in order to allow fault reaction by software. In this case, the information about which supervised

This gives the opportunity to establish some fault-reactions by software before a watchdog-reset occurs (fault recovery/reporting to the Diagnostic Event

The Watchdog Manager [\[3\]](#page-73-2) shall provide a service allowing SW-Cs and BSW

modules to indicate that they have reached a checkpoint in their code

*Rationale:* This requirement is needed by AUTOSAR Software Components requiring a special supervision of runtime behavior and aliveness

*Dependencies:* This could also be done via the service in SRS\_ModeMgm\_09222

*Upstream requirements:* [RS\\_BRF\\_00131,](#page-70-1) [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

supervision of execution sequence.

*Use Case:* –

–

**the Update logical program flow monitoring**

execution.

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

Manager).

*Dependencies:* [SRS\_ModeMgm\_09112]

–

–

**failed temporal monitoring**

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* –

*Use Case:* – *Dependencies:* –

c

d

c

d

<span id="page-27-1"></span>**[SRS\_ModeMgm\_09225] The Watchdog Manager shall provide the indication of**

<span id="page-27-0"></span>**[SRS\_ModeMgm\_09161] The Watchdog Manager shall reset the triggering con-**

The Watchdog Manager [\[3\]](#page-73-2) shall reset via the Watchdog Interface the triggering condition in the Watchdog Driver (to the value 0) if the temporal monitoring of a given supervised entity fails continuously during a configurable amount of time (this amount of time can be set to 0 by configuration, thus

The Watchdog Manager [\[3\]](#page-73-2) shall be able to notify the application when the monitoring of a supervised entity by logical program flow monitoring fails. This information shall be forwarded through the RTE [\[7\]](#page-73-7) in order to allow fault reaction by software. In this case, the information about which supervised entity ID and which check point has failed shall also be made available to the

This gives the opportunity to establish some fault-reactions by software before a watchdog-reset occurs (fault recovery/reporting to the Diagnostic Event

**failed logical monitoring**

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

–

c

d

c

*Use Case:* –

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

application.

Manager).

–

*Dependencies:* [SRS\_ModeMgm\_09221] Logical program flow monitoring

**dition in the Watchdog Driver in Case of temporal failure**

excluding any software recovery possibility).

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset.

watchdog reset is the only solution.

*Rationale:* This means the monitoring failure is now considered unrecoverable. Then, a

28 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

<span id="page-28-1"></span>**[SRS\_ModeMgm\_09226] The Watchdog Manager shall reset reset the triggering**

The Watchdog Manager [\[3\]](#page-73-2) shall reset via the Watchdog Interface the

triggering condition in the Watchdog Driver (to the value 0) if the monitoring of

It shall not be possible to configure a number of times similar to SRS\_Mode

The Watchdog Manager [\[3\]](#page-73-2) shall be able to immediately reset the MCU when a temporal or logical program flow monitoring failure is detected, without waiting for the hardware watchdog to expire. This feature shall be configurable. If this feature is enabled, no notification will be sent to the application (see

When the Watchdog Manager [\[3\]](#page-73-2) has detected an unrecoverable fault it will simply reset the triggering condition of the watchdog(s). A reset will only occur when the first watchdog expires. In some use cases it is necessary to reset the ECU as soon as the unrecoverable fault has been detected. In these cases the WdgM shall perform a reset as soon as possible. This shall be a configurable

**condition in the Watchdog Driver in Case of logical program flow violation**

*Rationale:* This means the monitoring failure is now considered unrecoverable. Then, a

<span id="page-28-0"></span>**[SRS\_ModeMgm\_09169] The Watchdog Manager shall be able to immediately**

*Upstream requirements:* [RS\\_BRF\\_00131,](#page-70-1) [RS\\_BRF\\_02168,](#page-72-0) [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset.

29 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset.

*Upstream requirements:* [RS\\_BRF\\_00131,](#page-70-1) [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

the execution sequence fails.

SRS\_ModeMgm\_09162).

feature.

–

Mgm\_09161.

watchdog reset is the only solution.

d

c

d

*Description:*

*Supporting Material:*

**reset the MCU**

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* –

*Use Case:* –

<span id="page-29-1"></span>**[SRS\_ModeMgm\_09162] The Watchdog Manager shall be able to notify the soft-**

*Rationale:* Some applications need to perform some activity before a reset.

*Dependencies:* [SRS\_ModeMgm\_09163] Delay before provoking a watchdog reset.

<span id="page-29-2"></span>**[SRS\_ModeMgm\_09163] It shall be possible to configure a delay before provok-**

*Rationale:* Giving the time to the whole software to prepare properly to the upcoming reset.

<span id="page-29-0"></span>**[SRS\_ModeMgm\_09143] The Watchdog Manager shall set the triggering condi-**

*Description:* The Watchdog Manager [\[3\]](#page-73-2) set the triggering condition in the Watchdog Driver

5

30 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

also when no monitoring is active/necessary.

It shall be possible to configure a delay between the moment the decision has been taken to reset the triggering condition due to a temporal or logical program flow monitoring failure and the moment the Watchdog Manager [\[3\]](#page-73-2)

The Watchdog Manager [\[3\]](#page-73-2) shall be able to notify the software (BSW and SW-C) when the decision to reset the triggering condition has been taken due to a temporal or logical program flow monitoring failure. This information shall be forwarded through the RTE [\[7\]](#page-73-7) in order to allow software preparing to the

**ware of an upcoming watchdog reset**

–

–

**tion during inactive monitoring**

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

**ing a watchdog reset**

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

imminent reset.

*Use Case:* Storing of persistent data in the NV-RAM.

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

*Rationale:* Prevent unintended watchdog resets.

actually resets the triggering condition.

*Dependencies:* [SRS\_ModeMgm\_09162] Indication of an upcoming watchdog reset

4

<span id="page-30-0"></span>**[SRS\_ModeMgm\_09231] The Watchdog Manager shall periodically set the triggering condition in the Watchdog Driver as long as the monitoring has not failed**

> The Watchdog Manager [\[3\]](#page-73-2) shall periodically set the triggering condition in the Watchdog Driver (via the Watchdog Interface) as long as the monitoring of the supervised entities has not failed, thus preventing the hardware watchdog from

> The Watchdog Manager [\[3\]](#page-73-2) sets the triggering condition to a configured value.

decrements the triggering condition. If the triggering condition reaches zero, the Watchdog Driver stops triggering the hardware watchdog. If the Watchdog Manager [\[3\]](#page-73-2) periodically sets the triggering condition, the hardware watchdog will never expire. Even if the Watchdog Manager [\[3\]](#page-73-2) fails, it will also fail to set

The watchdog Manager shall provide a service interface, to select a mode of the Watchdog Manager [\[3\]](#page-73-2). Each mode corresponds to a watchdog driver

The Watchdog Driver triggers the hardware watchdog cyclically and

the triggering condition, and thus cause a watchdog reset.

<span id="page-30-1"></span>**[SRS\_ModeMgm\_09110] The watchdog Manager shall provide a service inter-**

5

31 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Use Case:* There are no supervised entities or for all supervised entities monitoring is

switched off.

*Upstream requirements:* [RS\\_BRF\\_00131,](#page-70-1) [RS\\_BRF\\_01448](#page-71-1)

expiring.

*Rationale:* Basic functionality.

–

**face, to select a mode of the Watchdog Manager**

mode.

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-70-2) [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

–

*Dependencies:* –

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

c

d

4

interface to perform the watchdog driver mode selection.

<span id="page-31-0"></span>**[SRS\_ModeMgm\_09028] The Watchdog Manager shall support multiple watch-**

<span id="page-31-1"></span>**[SRS\_ModeMgm\_09233] The Watchdog Manager shall support independent trig-**

*Description:* The Watchdog Manager [\[3\]](#page-73-2) shall support independent triggering condition values for each watchdog instance under its control.

adapted to the different cycles in the Watchdog Drivers.

5

32 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Description:* The Watchdog Manager [\[3\]](#page-73-2) shall support multiple watchdog instances. *Rationale:* There are ECUs including both an internal and an external watchdog for

slow to fast, when initialization phase is finished.

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01296,](#page-70-3) [RS\\_BRF\\_01448](#page-71-1)

monitoring the system.

watchdog is used too.

**gering condition values for each watchdog instance** *Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

*Use Case:* HW-platform with internal and external watchdog

The watchdog triggering will be provided by three modes of the watchdog driver (off, slow, fast), which will be related to the length of the time-period before the watchdog expires (no expiration, short time-period and long time-period). The decision about which mode is necessary could not be done internally by the Watchdog Manager [\[3\]](#page-73-2). Therefore, the Watchdog Manager [\[3\]](#page-73-2) provides an

Appropriate modes of the watchdog are typically related to the current state of the ECU. The ECU State Manager [\[2\]](#page-73-1) could forward a mode-selection from

Due to the usage of the same clock, the internal watchdog doesn't recognize the "hang-up" of a system. To achieve a higher robustness an external

If multiple watchdog instances exist on one platform (e.g. internal and external watchdog) it's very likely, that these watchdogs will come up with different timing constraints. Thus, the values of the triggering condition need to be

*Rationale:*

*Use Case:*

*Supporting Material:*

**dog instances**

*Use Case:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

–

c

d

c

d

*Dependencies:* –

–

4

<span id="page-32-2"></span>**[SRS\_ModeMgm\_09232] The Watchdog Manager shall provide a service to cause**

*Description:* The Watchdog Manager [\[3\]](#page-73-2) shall provide a service that can be used to cause a

<span id="page-32-1"></span>**[SRS\_ModeMgm\_09106] The list of entities supervised by the Watchdog Manager**

33 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The list of entities supervised by the Watchdog Manager [\[3\]](#page-73-2) shall be

configurable at pre-compile time. The usage of additional configuration classes

*Rationale:* DCM needs to cause a watchdog reset when it switches between application

watchdog reset independent of the monitoring states of supervised entities.

*Dependencies:* [SRS\_ModeMgm\_09028] Support multiple watchdog instances

*Supporting Material:*

**a watchdog reset**

*Use Case:* – *Dependencies:* –

<span id="page-32-0"></span>**4.2.2.3 Configuration**

*Supporting Material:*

c

d

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

–

–

**shall be configurable at pre-compile time**

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

is not restricted

*Rationale:* Application supervising.

–

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

and boot loader mode.

<span id="page-33-0"></span>**[SRS\_ModeMgm\_09220] It shall be possible to configure all the transition rela-**

*Description:* It shall be possible to configure the transition relations for each supervised entity and global transitions between supervised entities.

> • One global transition relation for the whole ECU • One transition relation for each supervised entity.

<span id="page-33-1"></span>**[SRS\_ModeMgm\_09158] The Watchdog Manager shall support Post build time and mode dependent selectable configuration sets for the Watchdog Manager**

runtime (e.g. depending on the current scheduling table).

- Allowing a limp-home mode, having a totally different schedule.

34 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The Watchdog Manager [\[3\]](#page-73-2) shall support several mode dependent selectable configuration sets on one ECU. These configuration sets shall be post build time configurable and shall include the individual timing constraints of each

It shall also be possible to switch between these different configurations sets at

- Schedule table switch between STARTUP II and RUN states (see ECU State

Both of the possibilities shall be supported.

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01136,](#page-70-4) [RS\\_BRF\\_01448](#page-71-1)

*Rationale:* Adapting temporal monitoring to the current schedule.

supervised entity.

Manager [\[2\]](#page-73-1) SWS).

There are two possibilities to establish logical supervision of the execution

*Upstream requirements:* [RS\\_BRF\\_00131,](#page-70-1) [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

sequence:

–

**tions**

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

c

d

*Use Case:* – *Dependencies:* –

d

<span id="page-34-2"></span>**[SRS\_ModeMgm\_09223] The Watchdog Manager shall support Post build time**

runtime (e.g. depending on the current scheduling table).

• Allowing a limp-home mode, having a totally different schedule.

<span id="page-34-1"></span>**[SRS\_ModeMgm\_09159] The Watchdog Manager shall report failure of temporal**

program flow monitoring (When a failure is detected).

35 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The Watchdog Manager [\[3\]](#page-73-2) shall report to DEM the failure of temporal or

The report to DEM shall be a configurable option of the Watchdog Manager [\[3\]](#page-73-2).

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01440,](#page-70-5) [RS\\_BRF\\_01448](#page-71-1)

The Watchdog Manager [\[3\]](#page-73-2) shall support several mode dependent selectable configuration sets on one ECU. These configuration sets shall be post build time configurable and shall include the transition relations of each supervised

It shall also be possible to switch between these different configurations sets at

• Schedule table switch between STARTUP II and RUN states (see ECU State

**and mode dependent selectable configuration of transition relations**

*Rationale:* Adapting logical program flow monitoring to the current schedule.

*Upstream requirements:* [RS\\_BRF\\_01464,](#page-71-0) [RS\\_BRF\\_01448](#page-71-1)

Manager [\[2\]](#page-73-1) SWS).

entity.

–

**or program flow monitoring to DEM**

*Rationale:* Error tracing, Diagnostics.

–

d

*Description:*

*Use Case:*

*Supporting Material:*

c

d

c

,

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

<span id="page-34-0"></span>**4.2.3 Fault Operation**

<span id="page-35-0"></span>**4.3 Communication Manager**

The Communication Manager [\[4\]](#page-73-3) collects and coordinates the communication access

• Simplifying the usage of the communication protocol stack for the user. This includes the starting and stopping physical channel communication and a simplified

• Temporarily disabling sending of messages to prevent the ECU from (actively)

• Controlling of more than one physical channels of an ECU by implementing a

• Simplifying the resource management by allocating all resources necessary for

In order to do so, the Communication Manager [\[4\]](#page-73-3) defines "communication modes", indicating if a given physical channel is available for the application and how (send/

Much more details about these functionalities can be found in the Communication Man-

<span id="page-35-4"></span>**[SRS\_ModeMgm\_09078] The Communication Manager shall coordinate multiple**

5

36 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The Communication Manager [\[4\]](#page-73-3) shall coordinate multiple communication requests for multiple physical channels independently. The rule for coordination is that the highest requested communication mode is the target state of the physical channel (see SRS\_ModeMgm\_09083 for a brief description of the

• Requesting the appropriate communication state to the BusState Manager

requests from communication requestors (users, see glossary).

The purpose of the Communication Manager [\[4\]](#page-73-3) is:

network management handling.

waking up the physical channel(s).

state machine for every physical channel.

the requested communication mode.

receive; only receive, neither send nor receive).

*Upstream requirements:* [RS\\_BRF\\_01512,](#page-71-2) [RS\\_BRF\\_01448](#page-71-1)

communication modes).

<span id="page-35-2"></span>**4.3.2 Functional Requirements**

<span id="page-35-3"></span>**4.3.2.1 Normal Operation**

**communication requests**

ager [\[4\]](#page-73-3).

d

*Description:*

<span id="page-35-1"></span>**4.3.1 Functional Overview**

4

<span id="page-36-0"></span>**[SRS\_ModeMgm\_09246] The communication manager shall arbitrate and coor-**

*Description:* The communication manager shall arbitrate and coordinate requests from users on physical channel and users on PNCs.

the channel has an effect on the PNCs running on it.

**dinate requests from users on physical channel and users on PNCs**

*Upstream requirements:* [RS\\_BRF\\_01664,](#page-72-1) [RS\\_BRF\\_01680,](#page-72-2) [RS\\_BRF\\_01448](#page-71-1)

communication.

–

which other SW-C it will share an ECU in a particular configuration. Coordination of communication requests has to be provided by BSW.

Main functionality of Communication Manager [\[4\]](#page-73-3). A SW-C cannot know with

PNCs are virtual channel running on physical channels. More than one PNC can be located on a single physical channel and the communication mode of

A channel is used directly by a single use and indirectly by one or more PNC users. The channel remains in Full Comm as long as the channel user remains

in Full Comm, even in the case all the PNC user have released their

<span id="page-36-1"></span>**[SRS\_ModeMgm\_09247] For each configured PNC an independent state machine**

*Description:* For each configured PNC an independent state machine shall be instantiated, in order to keep track of the activation state of each PNC. *Rationale:* PNC must be able to be activated and deactivated independently of each other, in the same way physical channels are independent of each other.

*Use Case:* On a specific physical channel, three PNCs are mapped and each can have a

5

37 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

different activation status at any given moment.

*Upstream requirements:* [RS\\_BRF\\_01664,](#page-72-1) [RS\\_BRF\\_01696,](#page-72-3) [RS\\_BRF\\_01448](#page-71-1)

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

*Dependencies:* –

**shall be instantiated**

*Dependencies:* –

c

d

*Use Case:* – *Dependencies:* –

–

4

<span id="page-37-1"></span>**[SRS\_ModeMgm\_09248] it shall be possible to distinguish between internal and**

*Rationale:* Decision whether to release a PNC or not depends on the origin of the

remain active as long as it is constantly requested.

activation request and therefore it must be taken track of it.

<span id="page-37-0"></span>**[SRS\_ModeMgm\_00049] The Communication Manager shall initiate the wake-up**

When a PNC is in full communication mode, there shall be substates indicating whether the activation request is originating from the ECU local applciation or

A PNC is requested from the ECU local application, as long as this is true, the PNC shall not be deactivated. In case it is required from outside, it shall only

The Communication Manager [\[4\]](#page-73-3) controls the Network Management modules assigned to the physical channels according to the target communication

As soon as a user requests communication, the Communication Manager [\[4\]](#page-73-3) shall initiate the physical channel wake-up by switching the affected physical channel's NM to the AWAKE state (requesting communication for this physical

If the Network Management has set the communication system into sleep mode the Communication Manager [\[4\]](#page-73-3) shall wake it up again if at least one

Basic functionality, responsibility to initiate physical channel wake-up.

ECU/Application requires physical channel communication.

5

38 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:* –

*Dependencies:* –

c

d

c

d

–

**external PNC activation requests**

–

**and keep awake physical channels**

channel).

*Dependencies:* [SRS\_ModeMgm\_09087]

*Upstream requirements:* [RS\\_BRF\\_01104,](#page-70-6) [RS\\_BRF\\_01448](#page-71-1)

modes of these physical channels.

*Upstream requirements:* [RS\\_BRF\\_01664,](#page-72-1) [RS\\_BRF\\_01448](#page-71-1)

from an external PNC activator.

4

<span id="page-38-1"></span>**[SRS\_ModeMgm\_09080] Each physical channel shall be controlled by an inde-**

*Description:* Each physical channel shall be controlled by an independent communication

*Rationale:* Possibility to have partial networks at physical channel level. Unnecessary

<span id="page-38-0"></span>**[SRS\_ModeMgm\_09081] The Communication Manager shall provide an API al-**

*Description:* The Communication Manager [\[4\]](#page-73-3) shall provide an API allowing collecting

39 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

physical channels shall not be activated.

*Supporting Material:*

c

d

c

d

c

–

**pendent communication mode**

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_01448](#page-71-1)

mode.

–

**lowing collecting communication requests**

*Rationale:* Means of interaction necessary

–

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-70-2) [RS\\_BRF\\_01448](#page-71-1)

communication requests.

<span id="page-39-1"></span>**[SRS\_ModeMgm\_09083] The Communication Manager shall support two com-**

each physical channel. Theses modes are:

• full communication (send & receive operations)

mode and no communication the "lowest" mode. *Rationale:* Full communication mode should be self explanatory, needed for normal

operation of distributed functions.

• no communication (neither send nor receive operations)

<span id="page-39-0"></span>**[SRS\_ModeMgm\_09084] The Communication Manager shall provide an API**

*Description:* The Communication Manager [\[4\]](#page-73-3) shall provide an API which allows application

is added for completeness (see SRS\_ModeMgm\_09149).

40 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

SW-Cs shall have the possibility to query the real mode because it is unknown if and when a requested mode is reached. The querying of the requested mode

**which allows application to query the current communication mode**

to query the current communication mode.

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-70-2) [RS\\_BRF\\_01448](#page-71-1)

The Communication Manager [\[4\]](#page-73-3) shall support Two communication modes for

The modes have an implicit order with full communication being the "highest"

**munication modes for each physical channel**

d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

c

d

c

*Use Case:* – *Dependencies:* –

–

*Dependencies:* [SRS\_ModeMgm\_09149]

–

*Upstream requirements:* [RS\\_BRF\\_01664,](#page-72-1) [RS\\_BRF\\_01448](#page-71-1)

<span id="page-40-2"></span>**[SRS\_ModeMgm\_09172] It shall be possible to evaluate the current communica-**

*Description:* If more than one channel is linked to one user request and the modes of the

<span id="page-40-0"></span>**[SRS\_ModeMgm\_09149] The Communication Manager shall provide an API for**

*Description:* The Communication Manager [\[4\]](#page-73-3) shall provide an API which allows application to query the requested (target) communication mode.

querying of the requested mode is added for completeness.

<span id="page-40-1"></span>**[SRS\_ModeMgm\_09085] The Communication Manager shall provide an indica-**

*Description:* The Communication Manager [\[4\]](#page-73-3) shall provide an indication in order to notify

5

41 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Rationale:* State changes shall be communicated to affected entities, constant polling

would hinder performance.

*Dependencies:* [SRS\_ModeMgm\_09084] API for querying the current communication mode

SW-Cs shall have the possibility to query the real mode because it is unknown if and when a requested mode is reached (see SRS\_ModeMgm\_09084). The

application and DCM when the communication mode of the user has changed.

*Rationale:* One user may request more than one communication Channel

*Dependencies:* [SRS\_ModeMgm\_09084] ,[SRS\_ModeMgm\_09149]

channels are different, the user shall get always the lowest mode indicated.

**tion mode**

*Use Case:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

*Use Case:* – *Dependencies:* –

d

c

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01448](#page-71-1)

–

–

**tion of communication mode changes** *Upstream requirements:* [RS\\_BRF\\_01448](#page-71-1)

**querying the requested communication mode**

*Upstream requirements:* [RS\\_BRF\\_01448,](#page-71-1) [RS\\_BRF\\_01056](#page-70-2)

4

<span id="page-41-0"></span>**[SRS\_ModeMgm\_09168] The Communication Manager shall support users that**

communication and Run shall be requested from EcuM.

<span id="page-41-1"></span>**[SRS\_ModeMgm\_09071] It shall be possible to limit communication modes inde-**

Limiting communication modes takes effect immediately:

5

42 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

It shall be possible to limit communication modes independently for each physical channel. An API shall be provided to set the highest available mode.

• If the current mode of a physical channel exceeds the selected limit, the

• Requests for modes exceeding the selected limit are not satisfied until the

communication mode to such limit, as soon as possible. This mode reduction

Communication Manager [\[4\]](#page-73-3) shall take action to set down the

will propagate to all users linked to the affected physical channel.

Communication mode ordering is described in SRS\_ModeMgm\_09083. Passive wake-up shall always be possible, disregarding of the limitation.

The Communication Manager [\[4\]](#page-73-3) shall support users that are connected to no

This requirement is necessary to support the AUTOSAR architecture. A SW-C

Consequently, the service ports to the ComM have to be defined independent of the mapping of the SW-Cs connections being ECU internal or external.

If one or more SW-Cs request communication and are connected to the pseudo-channel for local communication, the channel state shall be Full

description has to be independent of the mapping of SW-Cs to ECUs.

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c

d

*Use Case:* –

c

d

–

**are connected to no physical channel**

–

**pendently for each physical channel**

*Upstream requirements:* [RS\\_BRF\\_01672,](#page-72-4) [RS\\_BRF\\_01448](#page-71-1)

limitation is revoked.

*Upstream requirements:* [RS\\_BRF\\_01088,](#page-70-7) [RS\\_BRF\\_01448](#page-71-1)

physical channel.

*Dependencies:* [SRS\_ModeMgm\_09090] User-to-channel relationship.

4

<span id="page-42-1"></span>**[SRS\_ModeMgm\_09157] It shall be possible to revoke a communication mode**

*Description:* It shall be possible to revoke a communication mode limitation, independently for each physical channel. An API shall be provided.

*Rationale:* This feature is necessary to cancel the effects of the mode limitation service

<span id="page-42-0"></span>**[SRS\_ModeMgm\_09087] The Minimum duration of communication request after**

communication channel after communication request

*Rationale:* Safeguard against possible irregularities caused by short time span with no communication request e.g. due to delayed functions. 5

43 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The Communication Manager [\[4\]](#page-73-3) shall maintain the state Full com of a

The minimum duration of the FullCom shall be configurable at pre build Time

described in SRS\_ModeMgm\_09071.

*Dependencies:* [SRS\_ModeMgm\_09083],[SRS\_ModeMgm\_09071]

*Upstream requirements:* [RS\\_BRF\\_01512,](#page-71-2) [RS\\_BRF\\_01448](#page-71-1)

for each channel

• Force ECU to sleep because it is assumed that this ECU keeps without reason, the physical channel awake or floods it with junk messages.

*Rationale:* This feature is mainly to be used under error conditions, in order to force

communication capabilities limitations.

*Dependencies:* [SRS\_ModeMgm\_09083],[SRS\_ModeMgm\_09157]

**limitation, independently for each physical channel** *Upstream requirements:* [RS\\_BRF\\_01672,](#page-72-4) [RS\\_BRF\\_01448](#page-71-1)

• Prevention of physical channel wake-up. • Forcing into no communication mode.

*Use Case:*

*Supporting Material:*

*Use Case:* –

*Supporting Material:*

*Description:*

c

d

c

d

–

–

**wakeup shall be configurable**

4

<span id="page-43-0"></span>**[SRS\_ModeMgm\_09089] The Communication Manager shall be able to prevent**

*Rationale:* Prevent constant wake-up from an ECU which is triggered by an error.

<span id="page-43-1"></span>**[SRS\_ModeMgm\_09155] The Communication Manager shall provide a counter**

The counter shall be stored in non-volatile memory.

44 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Rationale:* The counter is used for detecting latent software problems relating to unmotivated communication bus wake-up.

*Dependencies:* [SRS\_ModeMgm\_09071],[SRS\_ModeMgm\_09089]

application is able to forward the first user request.

• Passive wake-up: keeping the communication stack awake until the

• Active wake-up: keeping the communication stack awake for a configured time after application has NoCom requested, to prevent toggling between COMM\_NO\_COMMUNICATION and COMM\_FULL\_COMMUNICATION.

The Communication Manager [\[4\]](#page-73-3) shall be able to prevent the host ECU from waking up physical channels. An API to set the wake-up prevention shall be

The Communication Manager [\[4\]](#page-73-3) shall provide a counter for all rejected "Full Communication" mode requests, due to communication mode limitations.

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

*Use Case:* –

c

d

c

d

c

*Dependencies:* –

–

**waking up physical channels**

*Upstream requirements:* [RS\\_BRF\\_01512,](#page-71-2) [RS\\_BRF\\_01448](#page-71-1)

provided.

*Dependencies:* [SRS\_ModeMgm\_09141]

**for inhibited communication requests**

–

*Upstream requirements:* [RS\\_BRF\\_02168,](#page-72-0) [RS\\_BRF\\_01448](#page-71-1)

–

<span id="page-44-1"></span>**[SRS\_ModeMgm\_09156] It shall be provided an API to retrieve the number of**

value shall be accessible via a Communication Manager [\[4\]](#page-73-3) API.

*Use Case:* It shall be possible to read out and reset the current status of the counter by a

*Dependencies:* [SRS\_ModeMgm\_09155] Counting of inhibited communication requests.

<span id="page-44-0"></span>**[SRS\_ModeMgm\_09249] PNC gateway and coordination functionality**

It shall be possible to read out (and reset) the number of "Full Communication" mode requests that were inhibited due to communication mode limitations. This

Communication Manager [\[4\]](#page-73-3) shall be aware of the distribution of each PNC over different ComM channels (where each channel represents a particular connection to a bus (e.g. CAN, FlexRay) or network (e.g. switched Ethernet network)) and shall take care to forward the activation requests from one channel to the other. The Communication Manager of a PNC gateway can either act per PNC as top-level PNC coordinator or as intermediate PNC coordinator. The top-level PNC coordinator is responsible for the coordinated shutdown of all PNC members, because it is the only node which has the full overview of the states of all PNCs. If the top-level PNC coordinator detects, that a PNC request has been released, then a NM message is transmitted where this PNC is indicated as released. The NM message is forwarded as usual NM message by the intermediate PNC coordinate to the PNC leaf nodes. If the optional feature "synchronized PNC shutdown" is enabled the top-level PNC coordinator transmits a NM message as PN shutdown message. The intermediate PNC coordinator is responsible to forward a PN shutdown message (request for a synchronized PNC shutdown) per channel has fast as

A PNC can span over different buses which are not necessarily connected to each involved ECU. AUTOSAR supports Partial Network topologies, where different PNCs are coordinated by different ECUs in the role of a top-level PNC coordinator. Please note, a PNC can have only one top-level coordinator across a Partial Network. This has to be ensured by a proper Partial Network

5

45 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

**inhibited "Full Communication" mode requests** *Upstream requirements:* [RS\\_BRF\\_02168,](#page-72-0) [RS\\_BRF\\_01448](#page-71-1)

diagnostic service.

–

possible.

communication design.

d

c

d

*Description:*

*Supporting Material:*

*Status:* DRAFT

*Description:*

*Rationale:*

*Rationale:* –

4

synchronized PNC shutdown of PNC1 to network 3

<span id="page-45-0"></span>**[SRS\_ModeMgm\_09250] PNC activation requests shall be exchanged with the**

provided/required by the Network Management.

ECU A is connected to network 1 and 2, ECU B is connected to network 2 and 3, ECU C is connected to network 3; as PNC 1 involves SWCs on all these ECUs, the communication manager on each ECU must know where and how to forward the activation requests. ECU A is acting as top-level PNC coordinator for PNC1. If all ECUs have released PNC1 and optional feature "synchronized PNC shutdown" is enabled, then ECU A transmit a PN shutdown message on network 1 and 2 to start a synchronized PNC shutdown of PNC1. ECU B is acting as intermediate PNC coordinator and forwards the request for a

Communication Manager [\[4\]](#page-73-3) shall provide callback functions get external PNC

activation requests as PNC bit vector and call functions of the Network Management in order to forward PNC activation requests as PNC bit vector according to the specified bit codes. The content of the PNC bit vector is

Internal activation requests are encoded as PNC bit vector and exchanged between Communication Management and Network Management via

External activation requests are received by the Network Management as encoded PNC bit vector and forwarded as PNC bit vector to Communication

The Communication Management and Network Management decode the PNC

ECU A is connected to CAN A and CAN B, ECU B is connected to CAN B and Flexray A, ECU C is connected to Flexray A; as PNC 1 involves SWCs on all these ECUs, the communication manager on each ECU must know where and

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Dependencies:* –

–

**Network Management via a PNC bit vector**

*Upstream requirements:* [RS\\_BRF\\_01088,](#page-70-7) [RS\\_BRF\\_01448](#page-71-1)

dedicated APIs.

bit vector for internal processing.

how to forward the activation requests.

46 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

Manager.

–

<span id="page-46-0"></span>**[SRS\_ModeMgm\_09278] The Communication Manager shall support syn-**

*Description:* ComM shall support to request its configured ComMChannels and / or PNC in

<span id="page-46-1"></span>**[SRS\_ModeMgm\_09279] The Communication Manager shall support a coordi-**

*Description:* ComM shall support to release its configured PNCs in a coordinated manner.

47 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

robustness of PNC handling across the PN topology.

*Use Case:* Reliable and predictable release process of a PNC

A released PNC should stay for a configurable amount of time in active state to avoid toggling between requested and released state. This should support the

a synchronous or asynchronous manner upon an indicated wakeup.

In dependency of the expected behavior upon a indicated wakeup, ComM may need to request all its configured ComMChannels and / or PNCs (synchronous wakeup) or only the given ComChannel or PNC (asynchronous wakeup).

In some cases the network communication design may expect to start all configured PNCs and the affected TX paths to provide any data as soon as

In some cases the network communication design may expect to start the affected channels and postpone the startup of the PNCs until a NM message is received which contain PNC request. Upon the reception, the affected PNCs

**chronous and asynchronous request upon a indicated wakeup**

possible on the network.

are started.

–

*Status:* DRAFT

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

**nated release of PNCs**

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_01088](#page-70-7)

–

*Upstream requirements:* [RS\\_BRF\\_01088](#page-70-7)

<span id="page-47-1"></span>**[SRS\_ModeMgm\_09251] PNC communication state shall be forwarded to the**

*Description:* BswM shall be notified of each change in the communication state of each

*Rationale:* This is needed in order to let BswM operate the necessary actions to allow an

<span id="page-47-0"></span>**[SRS\_ModeMgm\_09256] PNC Gateway Functionality shall consider systems with**

If there are multiple PNC Gateways within the system, then mirroring of cluster-requests need to be limited to avoid keeping awake each other

(forwarding of cluster-requests is unaffected). For this, the following distinction

Channel Connector of PNC Gateway is of type "active", then PNC requests are

Channel Connector of PNC Gateway is of type "passive", then PNC requests

Channel Connector of PNC Gateway is of type "none", then PNC requests are

Constraint: If there are multiple PNC Gateways within the system, there shall always be one Gateway on top of the PNC Gateways hierarchical topology.

system does not go to sleep (for instance by mirroring back PNC requests).

configured PNC, meaning with this communication mode and relative substate.

corresponding to this PNC, is disabled by a corresponding action in the BswM

according operation mode change in the other BSM modules involved.

PNC A is deactivated, I-PDU group A, which contains the I-PDUs

**BswM**

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:* –

–

*Dependencies: Supporting Material:*

c

*Dependencies:* –

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01448](#page-71-1)

configuration.

**more than one gateways connected to the same network**

forwarded and mirrored on the channel

are only forwarded, but not mirrored on the channel

not forwarded and not mirrored back on the channel

*Use Case:* The concept shall be designed to avoid every deadlock situation where the

48 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Upstream requirements:* [RS\\_BRF\\_01184,](#page-70-8) [RS\\_BRF\\_01664](#page-72-1)

shall be possible:

–

*Status:* DRAFT

<span id="page-48-1"></span>**[SRS\_ModeMgm\_09257] ComM shall forward PNC-Clusters also to busses that**

*Description:* When PNCs need to be forwarded to busses that are currently not awake the

<span id="page-48-0"></span>**[SRS\_ModeMgm\_09258] Optional Dynamic Extension of PNC Gateway**

ComM shall wakeup the according busses and forward the PNCs.

The PNC Gateway shall be extended to support a dynamic PNC Learning mechanism so that new PNC routing rules can be learned during run-time. This

For dynamic Extension of PNC Gateway, it shall be possible to have

Dynamic entries to PNC-to-channel-mapping are needed when cluster members (ECUs) might change, for instance by install/uninstall/relocate

feature shall be configurable and only available if enabled.

PN-Clusters available that are not mapped to any network

49 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

software components on adaptive platforms.

**are currently not awake**

*Rationale:* – *Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

d

c

d

*Status:* DRAFT

–

*Status:* DRAFT

*Use Case:* Dynamic PNC Mapping

–

*Upstream requirements:* [RS\\_BRF\\_01184,](#page-70-8) [RS\\_BRF\\_01664](#page-72-1)

*Upstream requirements:* [RS\\_BRF\\_01184,](#page-70-8) [RS\\_BRF\\_01664](#page-72-1)

<span id="page-49-0"></span>**[SRS\_ModeMgm\_09259] ComM API shall provide interfaces to access PNC Map-**

The API of the ComM shall provide interfaces for the configurable PNC

• to read out the current entries (includes "statically" entries) \*

• to reset all entries ("statically" entries will be unaffected)

<span id="page-49-1"></span>**[SRS\_ModeMgm\_09260] ComM API shall provide an interface to start PNC Learn-**

*Description:* The API of the ComM shall offer an interface to start the learning process, so

50 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

that it can be triggered by any specific event.

*Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-48-0), [\[SRS\\_ModeMgm\\_09265\]](#page-51-0)

**ping (optional)**

*Description:*

*Supporting Material:*

c

d

c

d

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_01088,](#page-70-7) [RS\\_BRF\\_01184](#page-70-8)

Mapping stored in NVRAM:

\* for testing reasons only

*Use Case:* Dynamic PNC Mapping *Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-48-0)

–

*Status:* DRAFT

*Use Case:* Dynamic PNC Mapping

–

*Rationale:* –

*Supporting Material:*

**ing mechanism for PNC Mapping (optional)**

*Upstream requirements:* [RS\\_BRF\\_01088,](#page-70-7) [RS\\_BRF\\_01184](#page-70-8)

• to update / add entries (optional) \*

*Rationale:* Debug/Test and reset learning routine to default-values

<span id="page-50-1"></span>**[SRS\_ModeMgm\_09261] ComM shall forward the information for Partial Network-**

When the bit with value for partial networking learning is received by a

When the bit with value for partial networking learning is received by a PNC-Gateway on an passively coordinated channel, it shall forward this bit to

*Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-48-0), [\[SRS\\_ModeMgm\\_09262\]](#page-50-0), [\[SRS\\_ModeMgm\\_09265\]](#page-51-0)

<span id="page-50-0"></span>**[SRS\_ModeMgm\_09262] ComM shall set all its assigned PNCs when partial net-**

Hint: Due to the activation of all its PNCs it is ensured that the PNC-membership will be provided on the bus by every ECU.

5

51 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

provider information when sending NM messages.

*Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-48-0), [\[SRS\\_ModeMgm\\_09261\]](#page-50-1)

PNC-Gateway on an actively coordinated channel, it shall forward this bit to all

Hint: Partial network learning bit must be sent to all nodes in the network but it must not be mirrored back (this must also consider possible circles in the

When the bits for partial networking learning and Repeat Message Request bit are received with value set, ComM shall request internally the PNCs which it wants to communicate to the gateway and transmit them in its NM PDUs on all buses with NM until the bit is cleared. Within this response message the bit for partial networking learning shall be set, but the Repeat Message Request bit

Hint: Gateways can also be at the same time normal nodes providing PNC information and should therefore merge their received information with their

**ing Learning (optional)**

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* –

c

d

*Rationale:* –

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_01184](#page-70-8)

*Use Case:* Dynamic PNC Mapping

–

**working learning is requested (optional)**

shall be cleared.

*Upstream requirements:* [RS\\_BRF\\_01184](#page-70-8)

*Use Case:* Dynamic PNC Mapping

*Status:* DRAFT

Gateways only:

other coordinated channels.

network topologies)."

all other actively coordinated channels.

4

<span id="page-51-1"></span>**[SRS\_ModeMgm\_09263] ComM API shall provide an interface to set PNC-**

*Description:* The API of the ComM shall offer an interface to set the PNC-membership of the Host-ECU in order to answer during PN learning phase.

<span id="page-51-0"></span>**[SRS\_ModeMgm\_09265] ComM shall send the information for Partial Networking**

52 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

When the start of PN learning procedure is requested ComM shall request to send the bit for partial networking learning via the <Bus>Nms for as long as it

Dynamic PNC Mapping: When the PN learning is requested, the ECU / Gateway shall be aware of all PNCs, of which itself is a member of. This might change dynamically, for example in the case of a Software Component being the only member of a specific PNC but might be de-/activated by diagnosis.

(but Repeat Message Request bit stays unset)

• request NM PDU, where the bit for partial networking learning and Repeat

• response NM PDU, where only the bit for partial networking learning is set

Partial Network learning differs between:

Message Request bit, both are set

*Supporting Material:*

**membership on Host-ECU (optional)**

–

*Upstream requirements:* [RS\\_BRF\\_01088,](#page-70-7) [RS\\_BRF\\_01184](#page-70-8)

*Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-48-0), [\[SRS\\_ModeMgm\\_09262\]](#page-50-0)

*Upstream requirements:* [RS\\_BRF\\_01184,](#page-70-8) [RS\\_BRF\\_01664](#page-72-1)

remains in NmRepeatMessageState.

*Status:* DRAFT

*Rationale:* –

**Learning (optional)**

*Rationale:* –

*Description:*

*Supporting Material:*

*Status:* DRAFT

*Use Case:* Dynamic PNC Mapping *Dependencies:* [\[SRS\\_ModeMgm\\_09258\]](#page-48-0)

–

*Use Case:*

*Supporting Material:*

c

d

c

d

c

<span id="page-52-0"></span>**[SRS\_ModeMgm\_09266] ComM shall support communication channels that act**

*Rationale:* A communication channel that acts as an communication slave with wake-up

<span id="page-52-1"></span>**[SRS\_ModeMgm\_09267] ComM shall support communication channels which**

capability could be requested locally by a user

Transport protocol and network layer services

Communication channels which act as communication slaves with wake-up capability are in relation to a communication master. The communication channels which act as communication slaves with wake-up support are able to

ISO 17987-2:2016 Road vehicles - Local Interconnect Network (LIN) - Part 2:

ISO 17987-3:2016 Road vehicles - Local Interconnect Network (LIN) - Part 3:

Communication channels which act as communication slaves without wake-up

communication channels which act as communication slaves without wake-up support are not able to wake-up the corresponding communication master. The communication slave will just follow and react on the wake-up request of the

A communication channel that acts as a communication slave without wake-up

Ethernet communication channels which use Ethernet hardware that support of OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017) and do NOT using network management. Only single ECU which do NOT maintain an Ethernet switch could have a communication channels which act

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

capability in relation to a corresponding communication master. The

capability could only be requested remotely (passive wake-up) by its

53 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

**as communication slaves with wake-up capability**

Protocol specification

**act as communication slaves without wake-up capability**

corresponding communication master.

corresponding communication master.

as communication

wake-up the communication master.

*Upstream requirements:* [RS\\_BRF\\_01184](#page-70-8)

d

*Description:*

*Supporting Material:*

c

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*Use Case:* LIN slaves

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_01184](#page-70-8)

*Dependencies:* –

<span id="page-53-0"></span>**[SRS\_ModeMgm\_09268] ComM shall support the possibility to forward the information if the communication request is active or passive to it's lower layer**

> It is necessary to distinguish between active and passive communication requests to the lower layers for communication channels that uses hardware

> Active communication requests will end up with a wake-up request on the network, while passive communication requests will end up without wake-up

OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

The ComM of a ECU in the role of a top-level PNC coordinator shall forward PNCs which are detected as released and forward the request to Nm per Com

The ComM of a ECU in the role of an intermediate PNC coordinator shall be able to react on received PN shutdown messages and forward the PNC bit

An ECU in the role of a top-level PNC coordinator has to transmit a PN shutdown message. A receiving ECU in the role of an intermediate PNC coordinator shall react immediately and forward the received PNC bit vector of a PN shutdown message as fast as possible on the affected ComMChannels.

which have the possibility to send wake-up requests on the network.

*Use Case:* Ethernet communication channels which comply to the OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017)

<span id="page-53-1"></span>**[SRS\_ModeMgm\_09269] The Communication Manager shall support synchro-**

vector to active coordinated ComMChannels

*Use Case:* Synchronized PNC shutdown of PNCs across the whole PN topology

54 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

**layer**

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

**nized PNC shutdown**

*Status:* DRAFT

*Description:*

*Rationale:*

*Supporting Material:*

c

d

c

d

*Upstream requirements:* [RS\\_BRF\\_01184](#page-70-8)

request on the network

MChannel.

*Dependencies:* [RS\_Nm\_02517]

–

<span id="page-54-1"></span>**[SRS\_ModeMgm\_09090] Relationship between users and physical channels**

additional configuration classes is not restricted.

corresponding physical channel (column).

*Rationale:* Necessary for physical channel independency; communication shall be only activated if communication is needed on this physical channel.

<span id="page-54-2"></span>**[SRS\_ModeMgm\_09133] It shall be possible to assign physical channels to the**

usage of additional configuration classes is not restricted.

55 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

Relationship between users and physical channels (which user communicates on which physical channel) are configurable at pre compile time. The usage of

Note: A possible solution is a 2D matrix with users as rows and physical channels as columns; an entry in this matrix links the user (row) with the

Physical channels, which should be handled by the Communication Manager [\[4\]](#page-73-3), shall be assigned to the module by pre compile time configuration. The

The ECU specific implementations of the Communication Manager [\[4\]](#page-73-3) shall have knowledge about how many and which physical channels have to be treated by the Communication Manager [\[4\]](#page-73-3) on the dedicated ECU. This knowledge is required to enhance the independency of the physical channel management within the Communication Manager [\[4\]](#page-73-3). Additionally, it gives flexibility to tailor required data-resources for the specific implementations.

The Communication Manager [\[4\]](#page-73-3) shall cope with individual communication

<span id="page-54-0"></span>**4.3.2.2 Configuration**

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

*Use Case:* – *Dependencies:* –

**Communication Manager**

**shall be configurable at pre compile time**

*Upstream requirements:* [RS\\_BRF\\_01552,](#page-72-5) [RS\\_BRF\\_01448](#page-71-1)

*Upstream requirements:* [RS\\_BRF\\_01552,](#page-72-5) [RS\\_BRF\\_01448](#page-71-1)

resources of different ECUs e.g.:

ECU B : one CAN bus, one LIN bus

ECU A : two FlexRay busses, one CAN bus

<span id="page-55-0"></span>**[SRS\_ModeMgm\_09132] It shall be possible to assign Network Management to**

The usage of Network Management shall be assigned to the physical channels by pre compile time configuration. This option shall be provided independently for all physical channels, which are assigned to the Communication Manager

Management usage on each physical channel in order to provide each channel with the suitable synchronization-mechanism to the Network Management (handling of additional indications and acknowledges from/to Network

[\[4\]](#page-73-3). The usage of additional configuration classes is not restricted.

The Communication Manager [\[4\]](#page-73-3) needs the knowledge of the Network

For physical channels without Network Management, the Communication Manager [\[4\]](#page-73-3) has to be aware of the simplified handling (no indication or

An ECU with two physical channels (A, B): A is related to powertrain domains,

The Communication Manager [\[4\]](#page-73-3) shall be able to prevent wake-up at the level

of physical channels (SRS\_ModeMgm\_09089). This feature shall be configurable at pre compile time or post build time. The usage of additional

acknowledges needed to/from Network Management).

- physical channel A does not use Network Management - physical channel B must use Network Management

<span id="page-55-1"></span>**[SRS\_ModeMgm\_09141] The Communication Manager shall be able to configure**

B is related to comfort-components.

*Upstream requirements:* [RS\\_BRF\\_01552,](#page-72-5) [RS\\_BRF\\_01448](#page-71-1)

Management).

**physical channels**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

c

d

c

*Dependencies:* –

–

**the physical channel wake-up prevention**

*Upstream requirements:* [RS\\_BRF\\_01496,](#page-71-3) [RS\\_BRF\\_01448](#page-71-1)

*Rationale:* This feature will not appear in all ECUs.

–

configuration classes is not restricted.

*Dependencies:* [SRS\_ModeMgm\_09089] Preventing waking up physical channels.

56 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

d

<span id="page-56-2"></span>**[SRS\_ModeMgm\_09243] The Communication Manager shall be able to handle**

*Upstream requirements:* [RS\\_BRF\\_01680,](#page-72-2) [RS\\_BRF\\_01704,](#page-72-6) [RS\\_BRF\\_01752,](#page-72-7) [RS\\_BRF\\_01448](#page-71-1)

*Description:* The Communication Manager [\[4\]](#page-73-3) shall be able to handle Partial Networks spanning on CAN, Flexray and Ethernet physical channels.

<span id="page-56-0"></span>**[SRS\_ModeMgm\_09244] The number of supported PNCs shall be configurable**

*Description:* The number of supported PNCs shall be configurable strictly at pre-compile

*Rationale:* Letting complete freedom in configuring the number of PNCs also at Post-Build time would increase complexity in comparison to the advantages.

<span id="page-56-1"></span>**[SRS\_ModeMgm\_09245] Enabling or disabling the Partial Network Cluster man-**

*Upstream requirements:* [RS\\_BRF\\_01680,](#page-72-2) [RS\\_BRF\\_01696,](#page-72-3) [RS\\_BRF\\_01152,](#page-70-9) [RS\\_BRF\\_01448](#page-71-1)

*Rationale:* It has to be possible to disable or enable the management without having to

57 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Description:* The management of the PNC states shall be post-build activatable.

*Rationale:* Partial Network implementation is needed at least on these bus types.

**the Partial Networks on Flexray, CAN and Ethernet**

*Upstream requirements:* [RS\\_BRF\\_01152,](#page-70-9) [RS\\_BRF\\_01448](#page-71-1)

**agement in ComM shall be post-build selectable.**

recompile the code.

*Use Case:* Activation and deactivation via diagnostic command

d

c

d

c

d

c

*Use Case:* – *Dependencies:* –

–

time.

–

–

**strictly at pre-compile time**

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

<span id="page-57-2"></span>**[SRS\_ModeMgm\_09207] ComM shall allow for additional bus specific state man-**

Use cases for CDDs need not to be given. However, to state some current

parameter to only select PduR, CanTp or CanNm in CanIf)

• RS\_BRF\_00225 (Enabling CDDs in the BSW architecture)

The VFB [\[8\]](#page-73-8) defines and the RTE [\[7\]](#page-73-7) implements the concept of Mode Declaration

There can be multiple Mode Declaration Groups that are independent of each other. E.g. in Figure 1 the Mode Declaration Group is "AMM\_KeySwitch" and the Modes in

A Mode Declaration Group can not contain parallel Modes. Parallel Modes must be implemented by separate Mode Declaration Groups. E.g. diagnostic modes are independent of key switch modes, i.e., they go into a validMode Declaration Group "AMM\_

There is no hierarchy of Modes within a Mode Group. E.g. "Diagnostics\_On" and

58 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

• CDDs accessing MCAL (e.g. PWM, but call back routines of MCAL only call

• CDDs accessing PduR (e.g. Debugging; but PduR only interfaces to Com or Dcm), CDDs accessing CanIf (e.g. OSEK NM or XCP, but there exists a

*Upstream requirements:* [RS\\_BRF\\_02288,](#page-72-8) [RS\\_BRF\\_01448](#page-71-1)

IOHWA, not a CDD)

Covered feature request:

problems:

<span id="page-57-0"></span>**4.4 Basic Software Mode Manager**

this group are "Off", "Accessory", "Ignition".

"Diagnostics\_Off" cannot have sub-modes.

<span id="page-57-1"></span>**4.4.1 Functional Overview**

*Description:* ComM shall allow for additional bus specific state managers *Rationale:* Allow writing of CDDs as defined in the AUTOSAR architecture

• validI/O busses besides SPI like USB etc.

**agers**

*Use Case:*

*Supporting Material:*

c

Groups.

Diagnostics".

*Dependencies:* –

d

**Figure 4.3: Mode Declaration Groups**

As defined above there are three roles that an SW-C or a BSW module can take: Mode

**Figure 4.4: Mode Management Roles and Interfaces**

The Mode Requester requests a Mode from a Mode Manager by sending some data via a port with a Mode Request interface. As shown in Figure 2, this port can be a Client or a Sender port, in case of a Mode Manager in the BSW even a C function call.

The Mode Manager receives the incoming information via its Server or Receiver ports or C functions with Mode Request Interfaces, arbitrates the requests and decides upon

59 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

<span id="page-58-0"></span>**4.4.1.1 Interfaces between Mode -Requester, -Manager and -User**

Requester, Mode Manager, and Mode User.

This interface is not standardized.

a resulting mode. It uses a local Sender port with a Mode Switch Interface [1](#page-59-1)

To react upon mode changes, Mode Users have a local Receiver port where it receives Mode Switch Notifications. It can either read and evaluate the information directly or via its Software Component Description instruct the RTE [\[7\]](#page-73-7) to start and stop some of

Note that in all cases there may be multiple ports with Mode Request and Mode Switch Interfaces attached to the corresponding roles. E.g., one Mode Requester may request Modes from multiple Mode Managers (This requires the use of a sender-receiverinterface). One Mode Manager may receive requests from multiple Mode Requesters. One Mode Manager may switch multiple Mode Declaration Groups each with multiple Mode Users. And one Mode User may receive Mode Switch Notifications from multiple Mode Managers, where one mode machine instance is switched by only one mode

Every system contains modes at different levels of granularity. As shown in Figure 3, there are Vehicle Modes and several Applications with modes and ECUs with local

**Figure 4.5: Levels of Modes**

But all these modes are not really independent: In reality, Modes at all levels influence

<span id="page-59-1"></span><sup>1</sup>A Mode Switch Interface is a special kind of Sender-Receiver Interface that is tagged as a local

60 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

Service and contains a Mode Declaration Group Prototype as a data element.

a Mode Declaration Group into the resulting mode.

its runnables.

manager.

BSW Modes.

each other.

<span id="page-59-0"></span>**4.4.1.2 Relation of Modes**

AUTOSAR CP R24-11

to switch

<span id="page-60-0"></span>**Figure 4.6: Influences between Mode Levels**

• Depending on Vehicle Modes, Applications may be active or inactive and thus be

• Vice versa, the operational state of certain Applications may cause Vehicle Mode

• Depending on Vehicle and Application Modes, the BSW modes may change, e.g. the communication needs of an Application may cause a change in the BSW

• Vice versa, BSW Modes may influence the Modes of Applications and even the whole vehicle, e.g. when a communication network is unavailable, Applications

There are also cross-dependencies within all levels of Modes through mode relations. These get even more complicated because Applications can be distributed over several

61 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

Figure [4.6](#page-60-0) shows the following relationships:

Mode of a communication network.

that depend on it may change into a Limp-Home Mode.

in different Application Modes.

changes.

ECUs.

<span id="page-61-2"></span>**Figure 4.7: Influences between Modes**

<span id="page-61-3"></span>**[SRS\_ModeMgm\_09174] The BSW Mode Manager shall support the 'disable nor-**

*Description:* The BSW Mode Manager [\[1\]](#page-73-0) shall provide the possibility to request modes,

*Rationale:* It shall be possible to disable normal communication and at the same time keep

*Use Case:* Disable normal com, but probably some 'normal' IPDUs shall be still enabled.

62 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Dependencies:* [SRS\_ModeMgm\_09175], [SRS\_ModeMgm\_09177]

where all IPDU groups are disabled except a configurable set of IPDU groups.

a predefined set of PDU groups active including diagnostic communication.

Figure [4.7](#page-61-2) gives an impression of the resulting network of complex dependencies.

<span id="page-61-0"></span>**4.4.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01448](#page-71-1)

–

<span id="page-61-1"></span>**4.4.2.1 Normal Operation**

**mal Communication'**

d

c

*Supporting Material:*

<span id="page-62-0"></span>**[SRS\_ModeMgm\_09179] The BSW Mode Manager shall provide an Interface to**

The BSW Mode Manager [\[1\]](#page-73-0) shall provide an interface to the RTE [\[7\]](#page-73-7). This interface will be used to tell the BSW Mode Manager [\[1\]](#page-73-0) mode requests which

• RS\_BRF\_00189 (Enable SW-Cs to request dedicated Modes)

requirements for System Template [\[10\]](#page-73-10) and RTE [\[7\]](#page-73-7))

<span id="page-62-1"></span>**[SRS\_ModeMgm\_09228] The BSW Mode Manager shall provide an Interface to**

• RS\_BRF\_00168 (Support of SAE J1939 Protocol Features)

63 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

• RS\_BRF\_00060 (Control Runtime Changeable LIN Schedule Tables)

This interface will be accessible by SW-C's of other ECU's (see concept

The BSW Mode Manager [\[1\]](#page-73-0) shall provide an interface to the BSW Modules and CDD's. This interface will be used to tell the BSW Mode Manager [\[1\]](#page-73-0)

*Upstream requirements:* [RS\\_BRF\\_01472,](#page-71-4) [RS\\_BRF\\_01408,](#page-70-10) [RS\\_BRF\\_01448](#page-71-1)

*Use Case:* A SW-C tries to Initiate a mode change by telling the request

*Upstream requirements:* [RS\\_BRF\\_01472,](#page-71-4) [RS\\_BRF\\_01408,](#page-70-10) [RS\\_BRF\\_01448](#page-71-1)

*Rationale:* BSW modules shall be able to request mode changes. *Use Case:* A LIN State Manager tells the switch of its schedule table.

Covered feature request:

have been issued by a SW-C. *Rationale:* SW-C's shall be able to request mode changes

Covered feature request:

**allow Mode Requests of SW-C's**

*Dependencies:* SRS\_ModeMgm\_09177

**allow Mode Requests of BSW Modules**

*Dependencies:* SRS\_ModeMgm\_09177

mode requests.

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-63-0"></span>**[SRS\_ModeMgm\_09180] The BSW Mode Manager shall evaluate the current**

*Description:* The BSW Mode Manager [\[1\]](#page-73-0) shall arbitrate (evaluate) the current mode requests and switch the modes dependant on the result.

Each OEM applies specific rules for mode changes.

in a SW-C (the BSW Mode Manager [\[1\]](#page-73-0) is stateless)

calling an appropriate interface of the LIN interface)

<span id="page-63-1"></span>**[SRS\_ModeMgm\_09182] The BSW Mode Manager shall propagate a performed**

*Description:* The BSW Mode Manager [\[1\]](#page-73-0) shall propagate a performed mode change to all

an other mode, it has no mode change requested).

• RS\_BRF\_00191 (not really in its current version!)

64 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

The resulting state is hold in a state manager like the EcuM, in the RTE [\[7\]](#page-73-7) or

• RS\_BRF\_00103 (The enabling of IPDU groups shall be done by calling an

• RS\_BRF\_00060 (The control of the LIN Schedule tables shall be done by

• RS\_BRF\_00190 (Configurable BSW internal Evaluation of Mode Requests)

All local SW-C shall get the possibility to react on mode changes independent from its role be a dedicated mode change (it is the requester, it has requested

*Upstream requirements:* [RS\\_BRF\\_01472,](#page-71-4) [RS\\_BRF\\_01528,](#page-71-5) [RS\\_BRF\\_01448](#page-71-1)

**mode requests**

*Rationale:*

*Supporting Material:*

c

d

c

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* –

*Dependencies:* SRS\_ModeMgm\_09177

**mode change to all local SW-Cs**

Covered feature request:

*Upstream requirements:* [RS\\_BRF\\_01480,](#page-71-6) [RS\\_BRF\\_01448](#page-71-1)

Covered feature request:

local SW-Cs.

appropriate interface of COM)

d

<span id="page-64-1"></span>**[SRS\_ModeMgm\_09184] The mode manager shall be able to use a COM interface**

To save resources, like network bandwidth and calculation power, only the minimal needed subset of I-PDU groups shall be active (transmitted and received).That means: there shall be no transmission (reception) of I-PDU

*Upstream requirements:* [RS\\_BRF\\_01680,](#page-72-2) [RS\\_BRF\\_01408,](#page-70-10) [RS\\_BRF\\_01424,](#page-70-11) [RS\\_BRF\\_01448](#page-71-1)

*Description:* Depending on arbitration the mode manager shall be able to use a COM interface to activate respectively deactivate I-PDU groups.

groups which are not mandatory in the active mode.

• RS\_BRF\_00103 (Control of Mode dependent IPDU Groups)

<span id="page-64-0"></span>**[SRS\_ModeMgm\_09229] The mode manager shall be able to make generic, con-**

*Description:* Depending on arbitration the mode manager shall be able to make generic, configured callouts of void functions to other BSW modules.

• RS\_BRF\_00045 (Support Disable 'normal' Communication)

• RS\_BRF\_00103 (Control of Mode dependent IPDU Groups) • RS\_BRF\_00104 (Mode Dependent Reset of Initial Values)

65 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

calling an appropriate interface of the LIN interface)

• RS\_BRF\_00060 (The control of the LIN Schedule tables shall be done by

*Rationale:* Dependent on OEM specific modes specific behavior in the BSW will be

**to activate, respectively deactivate, I-PDU groups**

Covered feature request:

**figured callouts of void functions to other BSW modules**

*Upstream requirements:* [RS\\_BRF\\_01072,](#page-70-12) [RS\\_BRF\\_01448](#page-71-1)

Covered feature request:

initiated.

d

c

d

c

*Rationale:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

<span id="page-65-0"></span>**[SRS\_ModeMgm\_09230] All actions shall only be performed on mode change**

*Description:* There shall be a mechanism which inhibits that the mode manager performs

*Rationale:* A repeated execution of the same actions without a real mode change shall be

<span id="page-65-1"></span>**[SRS\_ModeMgm\_09240] ComM shall notify BswM of any PNC communication**

*Description:* ComM shall notify BswM, if the last is accordingly configured, of any PNC

*Rationale:* BswM needs to know communication modes of the PNC in order to de-/activate

and must activate locally the required I-PDUs, Runnables etc.

<span id="page-65-2"></span>**[SRS\_ModeMgm\_09241] BswM shall be able to request communication modes**

*Description:* BswM shall be able to request communication modes for existing CommUsers

5

66 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Rationale:* BswM needs be able to modify communication modes of channels or PNCs

An SWC requests activation of a VFC which is mapped on a PNC spanning over three ECUs. The ECU not hosting the activator SWC receive a request

the configured actions repeatedly without any real change in the reconditions.

*Upstream requirements:* [RS\\_BRF\\_01528,](#page-71-5) [RS\\_BRF\\_01448](#page-71-1)

Technical reason to request that

*Upstream requirements:* [RS\\_BRF\\_01512,](#page-71-2) [RS\\_BRF\\_01448](#page-71-1)

*Upstream requirements:* [RS\\_BRF\\_01512,](#page-71-2) [RS\\_BRF\\_01448](#page-71-1)

(i.e. configured in ComM).

(through their mapped users).

communication state change.

I-PDU groups, issue mode switches etc.

avoided.

*Use Case:* – *Dependencies:* –

*Supporting Material:*

**state change**

*Use Case:*

*Supporting Material:*

*Dependencies:* –

**for existing CommUsers**

*Use Case:* – *Dependencies:* –

–

d

c

d

c

d

4

<span id="page-66-2"></span>**[SRS\_ModeMgm\_09253] The BswM shall be able to set the halt mode for each**

*Description:* The BswM shall be able to set for each core a specific halt mode among the ones supported by the OS, by requesting them to the OS. *Rationale:* Depending on the operation mode, it could be necessary to privilege energy

<span id="page-66-1"></span>**[SRS\_ModeMgm\_09177] The rules of the mode arbitration shall be pre-compile**

*Upstream requirements:* [RS\\_BRF\\_01528,](#page-71-5) [RS\\_BRF\\_01152,](#page-70-9) [RS\\_BRF\\_01448](#page-71-1)

*Description:* The rules of the mode arbitration shall be pre-compile and post-build

*Rationale:* The BSW Mode Manager [\[1\]](#page-73-0) shall arbitrate mode requests and grant the

request only if it is desired and allowed in the current situation.

• RS\_BRF\_00103 (Control of Mode dependent IPDU Groups)

67 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

• RS\_BRF\_00190 (Configurable BSW internal Evaluation of Mode Requests)

*Supporting Material:*

c

d

c

d

c

–

**single CPU Core independently**

–

*Use Case:* – *Dependencies:* –

<span id="page-66-0"></span>**4.4.2.2 Configuration**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

**and post-build configurable**

configurable.

Covered feature request:

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_01256,](#page-70-13) [RS\\_BRF\\_01448](#page-71-1)

saving or reaction times.

<span id="page-67-0"></span>**[SRS\_ModeMgm\_09178] The lists of mode transition specific actions shall be**

The lists of mode transition specific actions (including their parameterizations) shall be pre-compile and post-build configurable. The order of the listed actions

• RS\_BRF\_00060 (The control of the LIN Schedule tables shall be done by

Actions here are: mode switches, activation/deactivation of I-PDU's, callouts

The configurable list of mode transition specific function calls shall support

It shall be possible to pre-compile, link time and post-build configure a set of I-PDU groups to be enabled in a dedicated mode, while all other I-PDU groups

keep a predefined set of I-PDUs active (including diagnostic communication).

mode dependent enabled and concomitant disabled I-PDU groups.

*Rationale:* It shall be possible to disable normal communication and at the same time to

• RS\_BRF\_00045 (Support Disable 'normal' Communication)

68 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Use Case:* Disable normal com, but probably some I-PDUs shall be still active (e.g.

*Upstream requirements:* [RS\\_BRF\\_01528,](#page-71-5) [RS\\_BRF\\_01152,](#page-70-9) [RS\\_BRF\\_01448](#page-71-1)

shall cause the sequence of their execution.

*Rationale:* Specific for each transition between two modes a specific set of actions shall

*Use Case:* Not until all the actions have been performed, a notification about the entered

calling an appropriate interface of the LIN interface)

• RS\_BRF\_00191 (Propagation of Mode Information)

<span id="page-67-1"></span>**[SRS\_ModeMgm\_09175] A configurable Set of Mode dependent enabled and con-**

mode shall be sent (last function call in each transition specific list)

• RS\_BRF\_00045 (Support Disable 'normal' Communication)

• RS\_BRF\_00103 (Control of Mode dependent IPDU Groups) • RS\_BRF\_00104 (Mode Dependent Reset of Initial Values)

**pre-compile and post-build configurable**

be performed.

Covered feature request:

**comitant disabled IPDU groups shall be supported**

will be disabled.

delivering the clamp state)

Covered feature request:

*Upstream requirements:* [RS\\_BRF\\_01448](#page-71-1)

*Dependencies:* SRS\_ModeMgm\_09178

d

*Description:*

*Supporting Material:*

c

d

*Description:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-68-1"></span>**[SRS\_ModeMgm\_09176] Configurable Sets of Mode dependent enabled I-PDU**

*Rationale:* It shall be possible to enable I-PDU groups dependant on the active mode. *Use Case:* • If the engine is on, a set of engine controlling I-PDU shall be active.

• RS\_BRF\_00103 (Control of Mode dependent IPDU Groups)

<span id="page-68-2"></span>**[SRS\_ModeMgm\_09183] Configurable Mode Activation initiated Reset of Signals**

*Description:* It shall be configurable to reset signal values to their initial values dependent on

*Rationale:* In certain power modes, a signal will not be available. To recover quickly, when

• RS\_BRF\_00104 (Mode Dependent Reset of Initial Values)

5

69 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

*Use Case:* • A signal becomes available again after the transporting IPDU (group) has been disabled temporarily in a dedicated mode

the signal is available again, it shall be possible to restore an initial value.

In any partition in which BSW modules are allocated, there shall be an instance of BswM offering all the needed interfaces to the core-locally allocated BSW

The configurable list of mode transition specific function calls shall support

It shall be possible to pre-compile, link time and post-build configure sets of I-PDU groups whose activation depends on the activation of dedicated modes.

*Upstream requirements:* [RS\\_BRF\\_01528,](#page-71-5) [RS\\_BRF\\_01696,](#page-72-3) [RS\\_BRF\\_01448](#page-71-1)

mode dependent enabled I-PDU groups.

*Upstream requirements:* [RS\\_BRF\\_01616,](#page-72-9) [RS\\_BRF\\_01696,](#page-72-3) [RS\\_BRF\\_01448](#page-71-1)

**Groups shall be supported**

*Dependencies:* SRS\_ModeMgm\_09178

**to Initial Values shall be supported**

*Dependencies:* SRS\_ModeMgm\_09178

mode transitions.

Covered feature request:

*Upstream requirements:* [RS\\_BRF\\_01160,](#page-70-14) [RS\\_BRF\\_01448](#page-71-1)

modules.

Covered feature request:

d

c

d

c

d

*Description:*

*Supporting Material:*

*Supporting Material:*

*Description:*

<span id="page-68-0"></span>**[SRS\_ModeMgm\_09255]**

4

*Description:* Service Discovery shall be controllable by a standardized interface towards Application SWCs both on server and client side.

*Rationale:* Lower complexity by providing a standardized interface instead of designing this interaction every time in a project specific way.

70 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

to get informed about subscriptions/subscribers.

A server SWC wants to indicate the availability of the events it produces, a client SWC wants to indicate the need for events, Client or Server SWCs want

communication overload.

<span id="page-69-0"></span>**4.5 Service Discovery Control for SWCs**

Concept EnhancedBSWAllocation

heavy inter-partition communication at BSW level and hence a big

Allocating a single BswM instance instead one for each partition would cause a

*Rationale:*

*Supporting Material:*

c

d

c

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Use Case:* – *Dependencies:* –

<span id="page-69-1"></span>**[SRS\_ModeMgm\_09281]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00460](#page-72-10)

–

[\[SRS\\_ModeMgm\\_09125\]](#page-25-1) [\[SRS\\_ModeMgm\\_09169\]](#page-28-0) [\[SRS\\_ModeMgm\\_09220\]](#page-33-0) [\[SRS\\_ModeMgm\\_09221\]](#page-25-2) [\[SRS\\_ModeMgm\\_09222\]](#page-26-0) [\[SRS\\_ModeMgm\\_09226\]](#page-28-1)

[\[SRS\\_ModeMgm\\_09081\]](#page-38-0) [\[SRS\\_ModeMgm\\_09084\]](#page-39-0) [\[SRS\\_ModeMgm\\_09110\]](#page-30-1) [\[SRS\\_ModeMgm\\_09149\]](#page-40-0)

[\[SRS\\_ModeMgm\\_09168\]](#page-41-0) [\[SRS\\_ModeMgm\\_09250\]](#page-45-0) [\[SRS\\_ModeMgm\\_09259\]](#page-49-0) [\[SRS\\_ModeMgm\\_09260\]](#page-49-1) [\[SRS\\_ModeMgm\\_09263\]](#page-51-1) [\[SRS\\_ModeMgm\\_09278\]](#page-46-0)

[\[SRS\\_ModeMgm\\_09177\]](#page-66-1) [\[SRS\\_ModeMgm\\_09178\]](#page-67-0) [\[SRS\\_ModeMgm\\_09244\]](#page-56-0) [\[SRS\\_ModeMgm\\_09245\]](#page-56-1)

[\[SRS\\_ModeMgm\\_09256\]](#page-47-0) [\[SRS\\_ModeMgm\\_09257\]](#page-48-1) [\[SRS\\_ModeMgm\\_09258\]](#page-48-0) [\[SRS\\_ModeMgm\\_09259\]](#page-49-0) [\[SRS\\_ModeMgm\\_09260\]](#page-49-1) [\[SRS\\_ModeMgm\\_09261\]](#page-50-1) [\[SRS\\_ModeMgm\\_09262\]](#page-50-0) [\[SRS\\_ModeMgm\\_09263\]](#page-51-1) [\[SRS\\_ModeMgm\\_09265\]](#page-51-0) [\[SRS\\_ModeMgm\\_09266\]](#page-52-0) [\[SRS\\_ModeMgm\\_09267\]](#page-52-1) [\[SRS\\_ModeMgm\\_09268\]](#page-53-0)

[\[SRS\\_ModeMgm\\_09179\]](#page-62-0) [\[SRS\\_ModeMgm\\_09184\]](#page-64-1)

[\[SRS\\_ModeMgm\\_09231\]](#page-30-0)

[\[SRS\\_ModeMgm\\_09229\]](#page-64-0)

[\[SRS\\_ModeMgm\\_09279\]](#page-46-1)

[\[SRS\\_ModeMgm\\_00049\]](#page-37-0)

[\[SRS\\_ModeMgm\\_09158\]](#page-33-1)

[\[SRS\\_ModeMgm\\_09255\]](#page-68-0)

[\[SRS\\_ModeMgm\\_09253\]](#page-66-2)

[\[SRS\\_ModeMgm\\_09028\]](#page-31-0)

[\[SRS\\_ModeMgm\\_09228\]](#page-62-1)

[\[SRS\\_ModeMgm\\_09184\]](#page-64-1)

[\[SRS\\_ModeMgm\\_09159\]](#page-34-1)

<span id="page-70-0"></span>**5 Requirements Tracing**

<span id="page-70-1"></span>**[RS\_BRF\_00131]** AUTOSAR shall support program

<span id="page-70-2"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-70-7"></span>**[RS\_BRF\_01088]** AUTOSAR shall offer interfaces

<span id="page-70-6"></span>**[RS\_BRF\_01104]** AUTOSAR shall support sleep and

<span id="page-70-4"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-70-9"></span>**[RS\_BRF\_01152]** AUTOSAR shall support limited

<span id="page-70-14"></span>**[RS\_BRF\_01160]** AUTOSAR shall support BSW

<span id="page-70-8"></span>**[RS\_BRF\_01184]** AUTOSAR shall support different

<span id="page-70-13"></span>**[RS\_BRF\_01256]** AUTOSAR OS shall offer support to switch off cores

<span id="page-70-3"></span>**[RS\_BRF\_01296]** AUTOSAR RTE shall support and

<span id="page-70-10"></span>**[RS\_BRF\_01408]** AUTOSAR shall provide a service

<span id="page-70-11"></span>**[RS\_BRF\_01424]** AUTOSAR services shall support

<span id="page-70-5"></span>**[RS\_BRF\_01440]** AUTOSAR services shall support

system start-up

<span id="page-70-12"></span>**[RS\_BRF\_01072]** AUTOSAR BSW shall provide callout

flow monitoring

**Requirement Description Satisfied by**

provide standardized interfaces

functions in order to implement certain functionality in integrator code

which allow to express high level application communication needs

wake-up of ECUs and buses

dynamic reconfiguration

methods of degradation

handle single and multiple

basic software layer

communication services

system diagnostic functionality

5

71 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

instantiation of Software Components

layer that is accessible from each

distribution on multi-core MCUs

configured BSW data resolved after

of these.

The following table references the features specified in [\[11\]](#page-73-11) and links to the fulfillments

[\[SRS\\_ModeMgm\\_00049\]](#page-37-0) [\[SRS\\_ModeMgm\\_09028\]](#page-31-0) [\[SRS\\_ModeMgm\\_09071\]](#page-41-1) [\[SRS\\_ModeMgm\\_09078\]](#page-35-4) [\[SRS\\_ModeMgm\\_09080\]](#page-38-1) [\[SRS\\_ModeMgm\\_09081\]](#page-38-0) [\[SRS\\_ModeMgm\\_09083\]](#page-39-1) [\[SRS\\_ModeMgm\\_09084\]](#page-39-0) [\[SRS\\_ModeMgm\\_09085\]](#page-40-1) [\[SRS\\_ModeMgm\\_09087\]](#page-42-0) [\[SRS\\_ModeMgm\\_09089\]](#page-43-0) [\[SRS\\_ModeMgm\\_09090\]](#page-54-1) [\[SRS\\_ModeMgm\\_09106\]](#page-32-1) [\[SRS\\_ModeMgm\\_09107\]](#page-24-2) [\[SRS\\_ModeMgm\\_09109\]](#page-24-3) [\[SRS\\_ModeMgm\\_09110\]](#page-30-1) [\[SRS\\_ModeMgm\\_09112\]](#page-25-3) [\[SRS\\_ModeMgm\\_09125\]](#page-25-1) [\[SRS\\_ModeMgm\\_09132\]](#page-55-0) [\[SRS\\_ModeMgm\\_09133\]](#page-54-2) [\[SRS\\_ModeMgm\\_09141\]](#page-55-1) [\[SRS\\_ModeMgm\\_09143\]](#page-29-0) [\[SRS\\_ModeMgm\\_09149\]](#page-40-0) [\[SRS\\_ModeMgm\\_09155\]](#page-43-1) [\[SRS\\_ModeMgm\\_09156\]](#page-44-1) [\[SRS\\_ModeMgm\\_09157\]](#page-42-1) [\[SRS\\_ModeMgm\\_09158\]](#page-33-1) [\[SRS\\_ModeMgm\\_09159\]](#page-34-1) [\[SRS\\_ModeMgm\\_09160\]](#page-26-1) [\[SRS\\_ModeMgm\\_09161\]](#page-27-0) [\[SRS\\_ModeMgm\\_09162\]](#page-29-1) [\[SRS\\_ModeMgm\\_09163\]](#page-29-2) [\[SRS\\_ModeMgm\\_09168\]](#page-41-0) [\[SRS\\_ModeMgm\\_09169\]](#page-28-0) [\[SRS\\_ModeMgm\\_09172\]](#page-40-2) [\[SRS\\_ModeMgm\\_09174\]](#page-61-3) [\[SRS\\_ModeMgm\\_09175\]](#page-67-1) [\[SRS\\_ModeMgm\\_09176\]](#page-68-1) [\[SRS\\_ModeMgm\\_09177\]](#page-66-1) [\[SRS\\_ModeMgm\\_09178\]](#page-67-0) [\[SRS\\_ModeMgm\\_09179\]](#page-62-0) [\[SRS\\_ModeMgm\\_09180\]](#page-63-0) [\[SRS\\_ModeMgm\\_09182\]](#page-63-1) [\[SRS\\_ModeMgm\\_09183\]](#page-68-2) [\[SRS\\_ModeMgm\\_09184\]](#page-64-1) [\[SRS\\_ModeMgm\\_09207\]](#page-57-2) [\[SRS\\_ModeMgm\\_09220\]](#page-33-0) [\[SRS\\_ModeMgm\\_09221\]](#page-25-2) [\[SRS\\_ModeMgm\\_09222\]](#page-26-0) [\[SRS\\_ModeMgm\\_09223\]](#page-34-2) [\[SRS\\_ModeMgm\\_09225\]](#page-27-1) [\[SRS\\_ModeMgm\\_09226\]](#page-28-1) [\[SRS\\_ModeMgm\\_09228\]](#page-62-1) [\[SRS\\_ModeMgm\\_09229\]](#page-64-0) [\[SRS\\_ModeMgm\\_09230\]](#page-65-0) [\[SRS\\_ModeMgm\\_09231\]](#page-30-0) [\[SRS\\_ModeMgm\\_09232\]](#page-32-2) [\[SRS\\_ModeMgm\\_09233\]](#page-31-1) [\[SRS\\_ModeMgm\\_09240\]](#page-65-1) [\[SRS\\_ModeMgm\\_09241\]](#page-65-2) [\[SRS\\_ModeMgm\\_09243\]](#page-56-2) [\[SRS\\_ModeMgm\\_09244\]](#page-56-0) [\[SRS\\_ModeMgm\\_09245\]](#page-56-1) [\[SRS\\_ModeMgm\\_09246\]](#page-36-0) [\[SRS\\_ModeMgm\\_09247\]](#page-36-1) [\[SRS\\_ModeMgm\\_09248\]](#page-37-1) [\[SRS\\_ModeMgm\\_09250\]](#page-45-0) [\[SRS\\_ModeMgm\\_09251\]](#page-47-1) [\[SRS\\_ModeMgm\\_09253\]](#page-66-2) [\[SRS\\_ModeMgm\\_09255\]](#page-68-0)

[\[SRS\\_ModeMgm\\_09028\]](#page-31-0) [\[SRS\\_ModeMgm\\_09106\]](#page-32-1) [\[SRS\\_ModeMgm\\_09107\]](#page-24-2) [\[SRS\\_ModeMgm\\_09109\]](#page-24-3) [\[SRS\\_ModeMgm\\_09110\]](#page-30-1) [\[SRS\\_ModeMgm\\_09112\]](#page-25-3) [\[SRS\\_ModeMgm\\_09125\]](#page-25-1) [\[SRS\\_ModeMgm\\_09143\]](#page-29-0) [\[SRS\\_ModeMgm\\_09158\]](#page-33-1) [\[SRS\\_ModeMgm\\_09159\]](#page-34-1) [\[SRS\\_ModeMgm\\_09160\]](#page-26-1) [\[SRS\\_ModeMgm\\_09161\]](#page-27-0) [\[SRS\\_ModeMgm\\_09162\]](#page-29-1) [\[SRS\\_ModeMgm\\_09163\]](#page-29-2) [\[SRS\\_ModeMgm\\_09169\]](#page-28-0) [\[SRS\\_ModeMgm\\_09220\]](#page-33-0) [\[SRS\\_ModeMgm\\_09222\]](#page-26-0) [\[SRS\\_ModeMgm\\_09223\]](#page-34-2) [\[SRS\\_ModeMgm\\_09225\]](#page-27-1) [\[SRS\\_ModeMgm\\_09226\]](#page-28-1) [\[SRS\\_ModeMgm\\_09232\]](#page-32-2) [\[SRS\\_ModeMgm\\_09233\]](#page-31-1)

[\[SRS\\_ModeMgm\\_09078\]](#page-35-4) [\[SRS\\_ModeMgm\\_09087\]](#page-42-0) [\[SRS\\_ModeMgm\\_09089\]](#page-43-0) [\[SRS\\_ModeMgm\\_09240\]](#page-65-1)

[\[SRS\\_ModeMgm\\_09176\]](#page-68-1) [\[SRS\\_ModeMgm\\_09177\]](#page-66-1) [\[SRS\\_ModeMgm\\_09178\]](#page-67-0) [\[SRS\\_ModeMgm\\_09180\]](#page-63-0)

[\[SRS\\_ModeMgm\\_09228\]](#page-62-1)

[\[SRS\\_ModeMgm\\_09182\]](#page-63-1)

[\[SRS\\_ModeMgm\\_09141\]](#page-55-1)

[\[SRS\\_ModeMgm\\_09241\]](#page-65-2)

[\[SRS\\_ModeMgm\\_09230\]](#page-65-0)

4

**Requirement Description Satisfied by**

mode and state management

<span id="page-71-1"></span>**[RS\_BRF\_01448]** AUTOSAR services shall support

<span id="page-71-0"></span>**[RS\_BRF\_01464]** AUTOSAR services shall support

<span id="page-71-6"></span>**[RS\_BRF\_01480]** AUTOSAR shall support software

<span id="page-71-3"></span>**[RS\_BRF\_01496]** AUTOSAR shall standardize how

<span id="page-71-2"></span>**[RS\_BRF\_01512]** AUTOSAR mode management shall

<span id="page-71-5"></span>**[RS\_BRF\_01528]** AUTOSAR mode management shall

standardized handling of watchdogs

component local modes, ECU global modes, and system wide modes

events which move an ECU out of the

SLEEP mode are handled

support standardized modes for handling of communication buses

perform actions based on the evaluation of configured rules

<span id="page-71-4"></span>**[RS\_BRF\_01472]** AUTOSAR shall support modes [\[SRS\\_ModeMgm\\_09179\]](#page-62-0) [\[SRS\\_ModeMgm\\_09180\]](#page-63-0)

5

72 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

[\[SRS\\_ModeMgm\\_09090\]](#page-54-1) [\[SRS\\_ModeMgm\\_09132\]](#page-55-0)

[\[SRS\\_ModeMgm\\_09083\]](#page-39-1) [\[SRS\\_ModeMgm\\_09246\]](#page-36-0) [\[SRS\\_ModeMgm\\_09247\]](#page-36-1) [\[SRS\\_ModeMgm\\_09248\]](#page-37-1) [\[SRS\\_ModeMgm\\_09256\]](#page-47-0) [\[SRS\\_ModeMgm\\_09257\]](#page-48-1) [\[SRS\\_ModeMgm\\_09258\]](#page-48-0) [\[SRS\\_ModeMgm\\_09265\]](#page-51-0)

[\[SRS\\_ModeMgm\\_09071\]](#page-41-1) [\[SRS\\_ModeMgm\\_09157\]](#page-42-1)

[\[SRS\\_ModeMgm\\_09184\]](#page-64-1) [\[SRS\\_ModeMgm\\_09243\]](#page-56-2) [\[SRS\\_ModeMgm\\_09245\]](#page-56-1) [\[SRS\\_ModeMgm\\_09246\]](#page-36-0)

[\[SRS\\_ModeMgm\\_09176\]](#page-68-1) [\[SRS\\_ModeMgm\\_09183\]](#page-68-2) [\[SRS\\_ModeMgm\\_09245\]](#page-56-1) [\[SRS\\_ModeMgm\\_09247\]](#page-36-1)

[\[SRS\\_ModeMgm\\_09155\]](#page-43-1) [\[SRS\\_ModeMgm\\_09156\]](#page-44-1)

[\[SRS\\_ModeMgm\\_09133\]](#page-54-2)

[\[SRS\\_ModeMgm\\_09183\]](#page-68-2)

[\[SRS\\_ModeMgm\\_09243\]](#page-56-2)

[\[SRS\\_ModeMgm\\_09243\]](#page-56-2)

[\[SRS\\_ModeMgm\\_09169\]](#page-28-0)

[\[SRS\\_ModeMgm\\_09207\]](#page-57-2)

[\[SRS\\_ModeMgm\\_09281\]](#page-69-1)

4

**Requirement Description Satisfied by**

separate bus independent functionality from bus dependent

support initial values for signals

support a state management of buses

management shall support dynamic

support mechanism to keep a bus awake, and to be kept awake by a bus

support selective shutdown of nodes while bus communication is active

support the CAN communication bus

central classification and handling of abnormal operative conditions

to organize mode management on Application, ECU and System level

**Table 5.1: Requirements Tracing**

73 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

bus access limitation

<span id="page-72-5"></span>**[RS\_BRF\_01552]** AUTOSAR communication shall

<span id="page-72-9"></span>**[RS\_BRF\_01616]** AUTOSAR communication shall

<span id="page-72-1"></span>**[RS\_BRF\_01664]** AUTOSAR communication shall

<span id="page-72-4"></span>**[RS\_BRF\_01672]** AUTOSAR communication state

<span id="page-72-2"></span>**[RS\_BRF\_01680]** AUTOSAR communication shall

<span id="page-72-3"></span>**[RS\_BRF\_01696]** AUTOSAR communication shall

<span id="page-72-6"></span>**[RS\_BRF\_01704]** AUTOSAR communication shall

<span id="page-72-7"></span>**[RS\_BRF\_01752]** AUTOSAR communication shall

<span id="page-72-0"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

<span id="page-72-8"></span>**[RS\_BRF\_02288]** Generic interfaces in AUTOSAR shall

<span id="page-72-10"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

support FlexRay

support Complex Drivers

functionality

<span id="page-73-4"></span>**6 References**

<span id="page-73-0"></span>[1] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_WatchdogManager

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

74 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

AUTOSAR\_CP\_TPS\_SystemTemplate

<span id="page-73-11"></span>[11] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-73-3"></span>[4] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

<span id="page-73-1"></span>[2] Specification of ECU State Manager

<span id="page-73-2"></span>[3] Specification of Watchdog Manager

<span id="page-73-5"></span>[5] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-73-7"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

AUTOSAR\_CP\_EXP\_VFB

<span id="page-73-9"></span>[9] Layered Software Architecture

<span id="page-73-8"></span>[8] Virtual Functional Bus

<span id="page-73-10"></span>[10] System Template

<span id="page-73-6"></span>[6] Glossary

<span id="page-74-0"></span>**A History of Requirements**

**AUTOSAR Release R22-11**

<span id="page-74-2"></span>**A.1.1 Added Requirements in R22-11**

<span id="page-74-3"></span>**A.1.2 Changed Requirements in R22-11**

ModeMgm\_09276] [SRS\_ModeMgm\_09277]

as hyperlinks in the document.

none

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-74-1"></span>**A.1 Requirement History of this Document According to**

[\[SRS\\_ModeMgm\\_00049\]](#page-37-0) [SRS\_ModeMgm\_09009] [SRS\_ModeMgm\_09017] [\[SRS\\_-](#page-31-0) [ModeMgm\\_09028\]](#page-31-0) [\[SRS\\_ModeMgm\\_09078\]](#page-35-4) [\[SRS\\_ModeMgm\\_09081\]](#page-38-0) [\[SRS\\_-](#page-39-1) [ModeMgm\\_09083\]](#page-39-1) [\[SRS\\_ModeMgm\\_09084\]](#page-39-0) [\[SRS\\_ModeMgm\\_09085\]](#page-40-1) [\[SRS\\_-](#page-43-0) [ModeMgm\\_09089\]](#page-43-0) [SRS\_ModeMgm\_09097] [SRS\_ModeMgm\_09098] [SRS\_- ModeMgm\_09101] [SRS\_ModeMgm\_09102] [SRS\_ModeMgm\_09104] [\[SRS\\_-](#page-32-1) [ModeMgm\\_09106\]](#page-32-1) [\[SRS\\_ModeMgm\\_09107\]](#page-24-2) [\[SRS\\_ModeMgm\\_09110\]](#page-30-1) [\[SRS\\_-](#page-25-3) [ModeMgm\\_09112\]](#page-25-3) [SRS\_ModeMgm\_09114] [SRS\_ModeMgm\_09115] [SRS\_- ModeMgm\_09118] [SRS\_ModeMgm\_09119] [SRS\_ModeMgm\_09120] [SRS\_- ModeMgm\_09122] [\[SRS\\_ModeMgm\\_09125\]](#page-25-1) [SRS\_ModeMgm\_09127] [SRS\_- ModeMgm\_09128] [\[SRS\\_ModeMgm\\_09133\]](#page-54-2) [SRS\_ModeMgm\_09136] [\[SRS\\_-](#page-55-1) [ModeMgm\\_09141\]](#page-55-1) [\[SRS\\_ModeMgm\\_09143\]](#page-29-0) [\[SRS\\_ModeMgm\\_09149\]](#page-40-0) [\[SRS\\_-](#page-43-1) [ModeMgm\\_09155\]](#page-43-1) [\[SRS\\_ModeMgm\\_09158\]](#page-33-1) [\[SRS\\_ModeMgm\\_09159\]](#page-34-1) [\[SRS\\_-](#page-26-1) [ModeMgm\\_09160\]](#page-26-1) [\[SRS\\_ModeMgm\\_09161\]](#page-27-0) [\[SRS\\_ModeMgm\\_09162\]](#page-29-1) [SRS\_- ModeMgm\_09165] [SRS\_ModeMgm\_09166] [\[SRS\\_ModeMgm\\_09168\]](#page-41-0) [\[SRS\\_-](#page-28-0) [ModeMgm\\_09169\]](#page-28-0) [\[SRS\\_ModeMgm\\_09172\]](#page-40-2) [\[SRS\\_ModeMgm\\_09174\]](#page-61-3) [\[SRS\\_-](#page-62-0) [ModeMgm\\_09179\]](#page-62-0) [\[SRS\\_ModeMgm\\_09180\]](#page-63-0) [\[SRS\\_ModeMgm\\_09182\]](#page-63-1) [SRS\_- ModeMgm\_09185] [SRS\_ModeMgm\_09186] [SRS\_ModeMgm\_09187] [SRS\_- ModeMgm\_09188] [SRS\_ModeMgm\_09189] [SRS\_ModeMgm\_09190] [SRS\_- ModeMgm\_09194] [SRS\_ModeMgm\_09199] [\[SRS\\_ModeMgm\\_09221\]](#page-25-2) [\[SRS\\_-](#page-26-0) [ModeMgm\\_09222\]](#page-26-0) [\[SRS\\_ModeMgm\\_09223\]](#page-34-2) [\[SRS\\_ModeMgm\\_09225\]](#page-27-1) [\[SRS\\_-](#page-28-1) [ModeMgm\\_09226\]](#page-28-1) [\[SRS\\_ModeMgm\\_09228\]](#page-62-1) [\[SRS\\_ModeMgm\\_09231\]](#page-30-0) [\[SRS\\_-](#page-32-2) [ModeMgm\\_09232\]](#page-32-2) [\[SRS\\_ModeMgm\\_09233\]](#page-31-1) [SRS\_ModeMgm\_09235] [SRS\_- ModeMgm\_09237] [SRS\_ModeMgm\_09238] [SRS\_ModeMgm\_09239] [\[SRS\\_-](#page-56-2) [ModeMgm\\_09243\]](#page-56-2) [\[SRS\\_ModeMgm\\_09249\]](#page-44-0) [SRS\_ModeMgm\_09254] [\[SRS\\_-](#page-53-1) [ModeMgm\\_09269\]](#page-53-1) [SRS\_ModeMgm\_09270] [SRS\_ModeMgm\_09271] [SRS\_- ModeMgm\_09272] [SRS\_ModeMgm\_09274] [SRS\_ModeMgm\_09275] [SRS\_-

75 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

<span id="page-75-0"></span>**A.1.3 Deleted Requirements in R22-11**

**AUTOSAR Release R23-11**

<span id="page-75-2"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-75-3"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-75-4"></span>**A.2.3 Deleted Requirements in R23-11**

**AUTOSAR Release R24-11**

<span id="page-75-6"></span>**A.3.1 Added Requirements in R24-11**

<span id="page-75-7"></span>**A.3.2 Changed Requirements in R24-11**

[\[SRS\\_ModeMgm\\_09256\]](#page-47-0)

<span id="page-75-1"></span>**A.2 Requirement History of this Document According to**

<span id="page-75-5"></span>**A.3 Requirement History of this Document According to**

[\[SRS\\_ModeMgm\\_00001\]](#page-17-2) [\[SRS\\_ModeMgm\\_00002\]](#page-18-2) [\[SRS\\_ModeMgm\\_00003\]](#page-18-3) [\[SRS\\_-](#page-18-4) [ModeMgm\\_00004\]](#page-18-4) [\[SRS\\_ModeMgm\\_00005\]](#page-18-5) [\[SRS\\_ModeMgm\\_00006\]](#page-19-2) [\[SRS\\_-](#page-19-3) [ModeMgm\\_00007\]](#page-19-3) [\[SRS\\_ModeMgm\\_00008\]](#page-19-4) [\[SRS\\_ModeMgm\\_00009\]](#page-20-1) [\[SRS\\_-](#page-20-2) [ModeMgm\\_00010\]](#page-20-2) [\[SRS\\_ModeMgm\\_00011\]](#page-20-3) [\[SRS\\_ModeMgm\\_00012\]](#page-20-4) [\[SRS\\_-](#page-22-2) [ModeMgm\\_00013\]](#page-22-2) [\[SRS\\_ModeMgm\\_00014\]](#page-22-3) [\[SRS\\_ModeMgm\\_00015\]](#page-22-4) [\[SRS\\_-](#page-21-2) [ModeMgm\\_00016\]](#page-21-2) [\[SRS\\_ModeMgm\\_00017\]](#page-21-3) [\[SRS\\_ModeMgm\\_00018\]](#page-21-4) [\[SRS\\_-](#page-21-5) [ModeMgm\\_00019\]](#page-21-5) [\[SRS\\_ModeMgm\\_00020\]](#page-22-5) [\[SRS\\_ModeMgm\\_00021\]](#page-22-6) [\[SRS\\_-](#page-21-6)

76 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement

[ModeMgm\\_00022\]](#page-21-6) [\[SRS\\_ModeMgm\\_00023\]](#page-19-5) [\[SRS\\_ModeMgm\\_00024\]](#page-19-6)

[SRS\_ModeMgm\_09280]

[\[SRS\\_ModeMgm\\_09281\]](#page-69-1)

none

none

<span id="page-76-0"></span>**A.3.3 Deleted Requirements in R24-11**

ModeMgm\_09277]

[SRS\_ModeMgm\_09001] [SRS\_ModeMgm\_09009] [SRS\_ModeMgm\_09017] [SRS\_- ModeMgm\_09072] [SRS\_ModeMgm\_09097] [SRS\_ModeMgm\_09098] [SRS\_- ModeMgm\_09100] [SRS\_ModeMgm\_09101] [SRS\_ModeMgm\_09102] [SRS\_- ModeMgm\_09104] [SRS\_ModeMgm\_09113] [SRS\_ModeMgm\_09114] [SRS\_- ModeMgm\_09115] [SRS\_ModeMgm\_09116] [SRS\_ModeMgm\_09118] [SRS\_- ModeMgm\_09119] [SRS\_ModeMgm\_09120] [SRS\_ModeMgm\_09122] [SRS\_- ModeMgm\_09126] [SRS\_ModeMgm\_09127] [SRS\_ModeMgm\_09128] [SRS\_- ModeMgm\_09136] [SRS\_ModeMgm\_09145] [SRS\_ModeMgm\_09146] [SRS\_- ModeMgm\_09147] [SRS\_ModeMgm\_09164] [SRS\_ModeMgm\_09165] [SRS\_- ModeMgm\_09166] [SRS\_ModeMgm\_09173] [SRS\_ModeMgm\_09185] [SRS\_- ModeMgm\_09186] [SRS\_ModeMgm\_09187] [SRS\_ModeMgm\_09188] [SRS\_- ModeMgm\_09189] [SRS\_ModeMgm\_09190] [SRS\_ModeMgm\_09194] [SRS\_- ModeMgm\_09199] [SRS\_ModeMgm\_09234] [SRS\_ModeMgm\_09235] [SRS\_- ModeMgm\_09236] [SRS\_ModeMgm\_09237] [SRS\_ModeMgm\_09238] [SRS\_- ModeMgm\_09239] [SRS\_ModeMgm\_09254] [SRS\_ModeMgm\_09264] [SRS\_- ModeMgm\_09270] [SRS\_ModeMgm\_09271] [SRS\_ModeMgm\_09272] [SRS\_- ModeMgm\_09274] [SRS\_ModeMgm\_09275] [SRS\_ModeMgm\_09276] [SRS\_-

77 of 77 Document ID 69: AUTOSAR\_CP\_RS\_ModeManagement