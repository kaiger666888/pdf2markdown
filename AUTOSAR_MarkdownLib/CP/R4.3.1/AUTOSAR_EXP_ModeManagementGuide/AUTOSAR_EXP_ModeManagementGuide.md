**Document Title** Guide to Mode Management

**Document Change History**

• Clarified rules of initialization • Minor corrections / clarifications /

• Explanation of multicore BswM

• Minor corrections / clarifications /

• Description of wakeup handling on

• Description of inter-partition mode

interaction

multiple cores

communication

"EcuMFixedMC"

Switching

management

Networking

— AUTOSAR CONFIDENTIAL —

• Incorporation of Concept

• Clarified LIN Schedule Table

• Clarified Wakeup Handling

• Extended diagnostic related mode

• Fixed inconsistencies with BswM

• Added section about Pretended

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 440

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Changes regarding J1939 Network

• Introduction of J1939 Diagnostic

Management

• Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

Mode Management

2013-03-15 4.1.1

2011-12-22 4.0.3

2 of 70

AUTOSAR Release Management

AUTOSAR Release Management

3 of 70

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 70

writing from the publisher.

**Table of Contents**

5 of 70

[1 Introduction](#page-7-0) 8

[2 Overall mechanisms and concepts](#page-8-0) 9

[3 Configuration of the Basic Software Modemanager](#page-17-0) 18

[3.1 Process how to configure and integrate a BswM](#page-17-1) . . . . . . . . . . . . . 18 [3.2 Semantics of BswM Configuration: Interfaces and behavioral aspects](#page-18-0) . 19 [3.2.1 Interface of the BswM](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . 19 [3.2.1.1 Mode Requests](#page-18-2) . . . . . . . . . . . . . . . . . . . . . 19 [3.2.1.2 Available Actions](#page-19-0) . . . . . . . . . . . . . . . . . . . . 20 [3.2.2 Definition of the interface in pseudo code](#page-20-0) . . . . . . . . . . . 21 [3.2.2.1 Mode switch and mode request interfaces](#page-20-1) . . . . . . 21

[3.2.2.2 ModeRequestPorts defined by the standardized in-](#page-22-0)

— AUTOSAR CONFIDENTIAL —

[3.2.2.3 Configurable ModeRequestPorts](#page-29-0) . . . . . . . . . . . 30 [3.2.2.4 Configurable ModeSwitchPorts](#page-30-0) . . . . . . . . . . . . 31 [3.2.3 Configuration of the BswM behavior](#page-31-0) . . . . . . . . . . . . . . 32 [3.3 ECU state management](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [3.3.1 ECU Mode Handling](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [3.3.1.1 Startup](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [3.3.1.2 Running](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.3.1.3 Shutdown and Sleep](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [3.3.2 Startup](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [3.3.3 Run](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [3.3.4 Shutdown](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.3.5 Sleep](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.3.6 Wakeup](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.3.7 Reset of partitions](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . 39 [3.4 Communication Management](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [3.4.1 Startup and Shutdown](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [3.4.2 I-PDU Group Switching](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [3.4.3 J1939 Networkmanagement](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [3.4.4 J1939 diagnostic mode management](#page-46-0) . . . . . . . . . . . . . 47

[terface of the BswM](#page-22-0) . . . . . . . . . . . . . . . . . . 23

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

[1.1 Further Work](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Declaration of modes](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Mode managers and mode users](#page-10-0) . . . . . . . . . . . . . . . . . . . . . 11 [2.3 Modes in the RTE](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.4 Modes in the Basic Software Scheduler](#page-11-0) . . . . . . . . . . . . . . . . . 12 [2.5 Communication of modes](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.5.1 Mode switch](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.5.2 Mode request](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.5.3 Conformance of mode switches and mode requests](#page-13-1) . . . . . 14 [2.5.4 Mode proxies](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.5.5 Mode communication on multi core ECUs](#page-14-0) . . . . . . . . . . . 15

[3.4.5 Pretended Networking](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . 47 [3.4.5.1 Activation of Pretended Networking](#page-46-2) . . . . . . . . . . 47 [3.4.5.2 Deactivation of Pretended Networking](#page-47-0) . . . . . . . . 48 [3.4.6 LIN Schedule Table Switch](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [3.5 Diagnostics](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [3.5.1 Diagnostic Session Control](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [3.5.2 ECU Reset](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [3.5.3 Rapid Power Shutdown](#page-52-0) . . . . . . . . . . . . . . . . . . . . . 53 [3.5.4 Communciation Control diagnostic service](#page-53-0) . . . . . . . . . . 54 [3.5.5 Control DTC Setting](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [3.5.6 Roe Status](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [3.6 BswM to BswM interaction on multicore ECUs](#page-57-1) . . . . . . . . . . . . . . 58 [3.7 Inter-partition Actions](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [3.8 Inter-partition Requests/Indications](#page-58-1) . . . . . . . . . . . . . . . . . . . . 59

[4 Backward Compatibility](#page-60-0) 61

[5 Acronyms and abbreviations](#page-66-0) 67

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

6 of 70

[5.1 Technical Terms](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67

[4.1 Example for BswM Configuration](#page-62-0) . . . . . . . . . . . . . . . . . . . . . 63 [4.1.1 Startup](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [4.1.2 Shutdown](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [4.1.3 Wakeup](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

**Bibliography**

<span id="page-6-2"></span>[3] Meta Model

<span id="page-6-6"></span>[7] Glossary

7 of 70

<span id="page-6-0"></span>[1] Specification of ECU State Manager with fixed state machine

AUTOSAR\_SWS\_ECUStateManagerFixed

<span id="page-6-3"></span>[4] Basic Software Module Description Template

<span id="page-6-4"></span>[5] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-6-5"></span>[6] Specification of Diagnostic Communication Manager AUTOSAR\_SWS\_DiagnosticCommunicationManager

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

<span id="page-6-1"></span>[2] Software Component Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_MMOD\_MetaModel

This document is a general introduction to AUTOSAR mode management for the Release 4.0.3 onwards. Its main purpose is to give users as well as developers of AUTOSAR an detailed overview of the different aspects of AUTOSAR mode management based on examples, which are explained in context. The code listings in this

Chapter [2](#page-8-0) explains the basic mode management concepts e.g. modes in general, how mode switches are implemented, roles of mode managers and mode users etc. It secondly gives an introduction to Application Mode management and the dependencies to

The Basic Software Modemanager is the central mode management module in AUTOSAR R4.0. It is configurable to a high degree. How this configuration can be

Chapter [4](#page-60-0) than deals with migration strategies from fixed ECU Management as it was

Due to complexity and broad scope of this topic there are still some uses cases which are not yet described here in full detail. These issues will be enhanced in further

• Communication management for Lin (including schedule table switching)

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

to the new approach of ECU management of AUTOSAR 4.0

document together form the configuration of a sample ECU.

Basic Software Mode management, which are closely related.

<span id="page-7-0"></span>**1 Introduction**

achieved is the topic of chapter [3.](#page-17-0)

used in AUTOSAR R3.1 [1](#page-7-2)

<span id="page-7-1"></span>**1.1 Further Work**

• ECUs as Gateways

• DCM Routing path groups

• Communication management for FlexRay

• Communication management for Ethernet

• BSWM configuration for multicore ECUs

<span id="page-7-2"></span><sup>1</sup>and in R4.0 with the ECU Statemanager with fixed state machine[\[1\]](#page-6-0)

releases.

<span id="page-8-0"></span>**2 Overall mechanisms and concepts**

vated.

1

9 of 70

<span id="page-8-1"></span>**2.1 Declaration of modes**

POST\_RUN, SLEEP.

This chapter gives an overview of the concept of modes and a short definition of states in AUTOSAR. Defintions of the terms mode and state can be found in chapter [5.1](#page-66-1) A mode can be seen as the current state of an ECU[1](#page-8-2) wide, global variable, which is maintained by the RTE respectively the Schedule Manager. The possible assignments of a mode are defined in ModeDeclarationGroups, which are defined in the AUTOSAR Software Component Template [\[2\]](#page-6-1). Modes can be used for different purposes. First of all modes are used to synchronize Software Components and Basic Software Modules. Via modes specified triggers can be enabled and disabled, and consequently the activation of ExecutableEntitys can be prevented. Also ExecutableEntitys can be triggered explicitely during a Mode Switch. On the other hand mode switches can explicitly trigger executable entities during transition from one mode to another. For example the RTE can activate an OnEntry ExecutableEntity to initialize a certain resource before entering a specific mode. In this mode the triggers of this ExecutableEntity are activated. If the mode is left the OnExit ExecutableEntity is called, which could execute some cleanup code and the triggers would be deacti-

The Software Component Template [\[2\]](#page-6-1) defines a generic mechanism for describing modes in AUTOSAR. Modes are defined via ModeDeclarations. A ModeDeclaration represents a possible assignment of the current state of a global variable. E.g in ECU state management there may exist the ModeDeclarations STARTUP, RUN,

A ModeDeclarationGroup groups several ModeDeclarations in a similar way as an enumeration groups literals. In the given example this could be the ModeDeclarationGroup ECUMODE. For each ModeDeclarationGroup an InitialMode has to be defined, which is assigned to the variable at startup. Figure [2.1](#page-9-0) shows an excerpt of the AUTOSAR Metamodel [\[3\]](#page-6-2) with the relationships of ModeDeclarations,

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

ModeDeclarationGroups and ExecutableEntitys.

<span id="page-8-2"></span>In R4.0 this is limited to a single partition

> ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

InternalBehavior and Runnables

+internalBehavior 0..1

«atpVariation,atpSplitable»

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

SwcInternalBehavior

«atpVariation» Tags: vh.latestBindingTime = preCompileTime

> +startOnEvent 0..1

AbstractEvent AtpStructureElement RTEEvent

+event \*

«atpVariation,atpSplitable»

SwcModeSwitchEvent

«instanceRef» +mode

1..2 {ordered}

1

AtpStructureElement Identifiable

+disabledMode 0..\*

AtpStructureElement Referrable

AtpStructureElement ExecutableEntity RunnableEntity

+runnable 0..\*

«atpVariation,atpSplitable»

InternalBehavior

ModeDeclaration

+enteredMode 1 +exitedMode 1

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

ModeSwitchedAckEvent

«instanceRef»

Interface

1 {redefines atpType}

+providedRequiredInterface

«isOfType»

+providedInterface

1 {redefines atpType}

AtpBlueprintable AtpPrototype PortPrototype

+port

AbstractProvidedPortPrototype AbstractRequiredPortPrototype

PRPortPrototype

«isOfType»

ARElement AtpBlueprint AtpBlueprintable AtpType

{redefines atpType}

ModeDeclarationGroupPrototype

+modeGroup 1

ModeSwitchInterface

PortInterface

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

ModeDeclarationGroup

+modeTransition 0..\*

10 of 70

«isOfType» +type 1

ModeDeclaration

+modeDeclaration «atpVariation» 1..\*

+initialMode

ModeTransition

<span id="page-9-0"></span>**Figure 2.1: Excerpt of Metamodel regarding Modes**

— AUTOSAR CONFIDENTIAL —

Component and Port

0..\* «atpVariation,atpSplitable»

PPortPrototype RPortPrototype AtomicSwComponentType

«isOfType»

+requiredInterface

1 {redefines atpType}

<span id="page-10-0"></span>**2.2 Mode managers and mode users**

sponding Mode manager.

<span id="page-10-1"></span>**2.3 Modes in the RTE**

mode switch port

**chineInstance**

11 of 70

mode request port

the respective ModeDeclarationGroup.

stand the mechanism of mode switching inside the RTE.

mode request port

mode machine Instance

application mode manager application mode user basic software mode user

mode switch port

In mode management there are two parties involved: *Mode managers* and *mode users*. Responsible for switching modes are *Mode managers*, which are the only instances able to change the value of the global variable. A mode manager is either a Software Component, which provides a ModeRequestPort or a *Basic Software Module*, which either provides also a ModeRequestPort in its Software Component Description or a ModeDeclarationGroup in its Basic Software Module Description. Mode users are informed of Mode switches via well-defined mechanisms and have the possibility to read the currently active mode at any time. If a Mode user wants to change into a different mode it can request a Mode switch from the corre-

The AUTOSAR Runtime Environment implements the concept of modes. For this purposes it creates for each ModeDeclarationGroupPrototype of an Atomic Software Component a so called ModeMachineInstance. A ModeMachineInstance is a state machine whose states are defined by the ModeDeclarations of

Figure [2.2](#page-10-2) depicts the interaction of ModeDeclarationGroupPrototypes Mode managers and Mode users. Note that the mode switch ports of the mode users are not directly connected to the corresponding PPorts of the mode managers but instead are connected to the mode machine instances of the RTE. This is important to under-

Runtime Environment

port

mode switch port

port mode request

System Services

<span id="page-10-2"></span>**Figure 2.2: The RTE instantiates for each ModeDeclarationGroupPrototype a Modema-**

— AUTOSAR CONFIDENTIAL —

basic software mode manager

mode switch port

mode request port

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

basic software mode user

mode request

mode switch port

Previous versions of the Basic Software Modules especially the ECU state manager module have differentiated between ECU states and ECU modes. ECU modes were longer lasting operational ECU states that were visible to applications i.e. starting up, shutting down, going to sleep and waking up. The ECU Manager states were generally continuous sequences of ECU Manager module operations terminated by waiting until external conditions were fulfilled. Startup1, for example, contained all BSW initialization before the OS was started and terminated when the OS returned control to the ECU Manager module. With flexible ECU management the ECU state machine is implemented as general modes under the control of the BSW Mode Manager module. To overcame this terminology problem states are used only internally and are not visible to the application. For interaction with the application the basic software has to use

The Basic Software Scheduler provides for Basic Software Modules a similar mechanism for mode communication as the RTE provides it for Software Components. If a Basic Software Module provides a ModeDeclarationGroupPrototype as providedModeGroup in its Basic Software Module Description the Basic Software Scheduler instatiates a ModeMachine-Instance. Consequently for this Basic Software Module a SchM\protect \T1\textunderscore Switch API is provided, which enables this module to initiate a Mode switch. Mode users have to reference the ModeDeclarationGroupPrototype as requiredModeGroup and will get a SchM\protect \T1\textunderscore Mode API to read the mode, which is currently active. Mode requests between Basic Software Modules can be comunicated directly via

Another possibility for a Basic Software Module acting as a Mode user to get informed about mode switches, is to register a BSW Module Entry, which is triggered

The Software Component Template differs the following distinctive types of mode com-

• Mode Switch: A Mode Switch is the communication of a current mode transition from one mode to another. Mode Switches are always initiated by Mode Man-

• Mode Request: A Mode Request is the request of a mode user to the Mode Manager to enter a certain mode. Note that it is not guaranteed that the Mode Manager will enter this mode. Moreover he has to arbitrate all requests from the

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

<span id="page-11-0"></span>**2.4 Modes in the Basic Software Scheduler**

function calls, as Basic Software Modules.

munication between Mode managers and Mode users.

Mode Users and decide which mode he will enter.

by a Mode Switch Event (see also [\[4\]](#page-6-3)).

<span id="page-11-1"></span>**2.5 Communication of modes**

agers.

12 of 70

modes.

> AtpStructureElement Identifiable

ModeDeclaration + value :PositiveInteger [0..1]

«atpVariation» Tags: vh.latestBindingTime = blueprintDerivationTim

+modeDeclaration «atpVariation» 1..\*

+initialMode

1

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

e

Furthermore, the concept of Mode Proxies and information about communication of

As every other communication between Software Components or between Software Components and Basic Software Modules, Modes are communicated via PortPrototypes. Each PortPrototype has to be typed by a PortInterface. In case of mode communication there exist so called mode switch interfaces, which are PortInterfaces. These are shown in Figure [2.3.](#page-12-1) Each ModeSwitchInterface has exactly one ModeDeclarationGroupPrototype which consists of multiple ModeDeclarations. Any ModeDeclaration represents one mode of the Mod-

eDeclarationGroup. One of these is defined as the initial mode.

PortInterface

ARElement AtpBlueprint AtpBlueprintable AtpType

<span id="page-12-1"></span>**Figure 2.3: mode switch interface**

These Mode switches are necessary because Software Components need to be capable of reacting to state changes initiated by a ModeManager. Depending on the configuration there are two mechanisms available how a Software Component can

1. A ModeSwitchEvent can trigger a OnExtry, OnTransition or OnEntry-

2. An RTEEvent can be disabled in a certain mode and consequently prevent the

— AUTOSAR CONFIDENTIAL —

{redefines atpType}

execution of accordant ExecutableEntities.

AtpPrototype

ModeDeclarationGroup

ModeDeclarationGroupPrototype + swCalibrationAccess :SwCalibrationAccessEnum [0..1]

+modeGroup 1

«isOfType» +type 1

ModeSwitchInterface

+ onTransitionValue :PositiveInteger [0..1]

react on a mode change.

Runnable.

13 of 70

modes on multi core ECUs is given.

<span id="page-12-0"></span>**2.5.1 Mode switch**

Mode requests are distributed on the way from the mode requester (Mode Arbitration SWC or a generic SWC) to the [mode manager](#page-66-2). The [mode manager](#page-66-2)s on each ECU then have to decide and initiate the local mode switch. Thus the arbitration result is

For [mode request](#page-66-3)s, the communication of modes works slightly differently as for

The request of modes is done via standard SenderReceiverInterfaces. Contrarily to ModeSwitchInterfaces the requested mode is not given by a ModeDeclarationGroup but by a VariableDataPrototype that has to contain an enumeration. This enumeration consists of a set which contains the modes that can be requested.

Mode requests can be distributed in the whole system. For application and vehicle modes, the requests of the mode requester have to be distributed to all affected ECUs. This implies a 1:n-connection between the mode requester and the mode Managers. In AUTOSAR this is only possible with Sender-Receiver Communication. The mode manager only requires the information about the requested mode and not the mode switch from the mode requester. The [mode manager](#page-66-2) has one Sender-Receiver port for each mode requester. To actually transmit the signal, COM shall use a periodic signal with signal timeout notification to RTE. The [mode manager](#page-66-2) will use the data

As stated above, the ModeSwitchInterfaces work with ModeDeclarationGroups whereas mode request interfaces takes parameters via Vari-

The configuration utility is in duty to ensure with respect to consistency the equivalence of represented data in both representations. That means that the elements of the enumeration must precisely match the elements of the ModeDeclarationGroup. Or formulated another way: All modes available in one of the interfaces must also be

Currently AUTOSAR has a constraint that only local software components are allowed to communicate with ServiceComponents. So it is not possible that a SoftwareComponent can request modes from a remote e.g Basic Software Mode Manager. To overcome this limitation so called ServiceProxyComponentType were introduced

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

communicated only locally on each ECU using RTE mode switch mechanism.

mode switches: without ModeDeclarationGroups.

element outdated event to release a mode request.

ableDataPrototypes containing enumerations.

in AUTOSAR Release 4.0. Figure [2.4](#page-14-1) depicts this concept.

available in the other one.

<span id="page-13-2"></span>**2.5.4 Mode proxies**

14 of 70

<span id="page-13-1"></span>**2.5.3 Conformance of mode switches and mode requests**

<span id="page-13-0"></span>**2.5.2 Mode request**

System Services

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

mode request port

Runtime Environment

basic software mode manager

mode switch port

SWC3

service proxy software component

<span id="page-14-1"></span>ECU1 ECU2

**Figure 2.4: Communication via ServiceProxySwComponents**

The RTE is able to synchronize ModeMachineInstances over different partitions of an ECU. This enables configurations where one ModeDeclarationGroupPrototype of a provide port is connected to ModeDeclarationGroupPrototypes of require ports from more than one partition. Consequently the ModeUsers of a ModeDeclarationGroup-

— AUTOSAR CONFIDENTIAL —

SWC1

Runtime Environment

SWC2

mode machine Instance

mode request port

basic software mode manager

mode switch port

15 of 70

System Services

<span id="page-14-0"></span>**2.5.5 Mode communication on multi core ECUs**

Prototype can be distributed on several partitions.

For the application software and the RTE a ServiceProxySoftwareComponentType behaves like a "normal" AtomicSwComponentType, but it is actually a proxy for an AUTOSAR Service. This means that on the one side it has to communicate over service ports with the ECU-local ServiceSwComponentType it represents. On the other side it has to offer the corresponding PortPrototypes to the ApplicationSwComponentTypes. In the meta-model, the ServiceProxySwComponentType does not differ from an ApplicationSwComponentType except by its class. It is up to the implementer to meet the restrictions imposed by the semantics as a proxy. The main difference between a ServiceProxySwComponentType and an Application-SwComponentType is on system level: A prototype of a ServiceProxySwComponentType can be mapped to several ECUs even if it appears only once in the VFB system, because such a prototype is required on each ECU, where it has to address a local ServiceSwComponentType. As a result of this, a ServiceProxySwComponentType can only receive but not send signals over the network. (see also [\[2\]](#page-6-1)).

basic software mode user

mode request port

mode switch port

System Services

mode switch port

mode switch port

basic software mode user

mode request port

basic software mode manager

4. Wait until all OnExit ExecutableEntities are terminated

6. Wait until all OnTransition ExecutableEntities are terminated

8. Wait until all OnEntry ExecutableEntities are terminated

mode request port

steps during a mode transition:

1. Activation of mode disablings

of the next mode are terminated

3. Execution of OnExit ExecutableEntities

5. Execution of OnTransition ExecutableEntities

7. Execution of OnEntry ExecutableEntities

abling of the current mode

[ECUC\_Rte\_09129] for further details).

16 of 70

10. Triggering of ModeSwitchAckEvents

Runtime Environment

Core1 Core2 **Figure 2.5: Example configuration**

According to [SWS\_Rte\_02665] a ModeMachineInstance executes a sequence of 10

2. Wait until ExecutableEntities which are impacted by ModeDisablingDependencys

9. Deactivation of mode disabling of the previous and activation of the mode dis-

The steps 1 to 9 can be executed in parallel on each CPU core, respectively for the mode users distributed on the corresponding core. Step 10 is only executed if the other steps have been finished for the whole ModeMachineInstance. Nevertheless some application-specific use cases might require a higher degree of synchronization w. r. t. steps 1 to 9, e. g. the execution of all OnExit ExecutableEntities before the OnTransition ExecutableEntities. For this reason the RTE offers the opportunity to configure synchronization points (see [ECUC\_Rte\_09127], [ECUC\_Rte\_09128] and

ModeMachineInstances which has mode users on different partitions cannot be reinitialized to default mode in case of a partition restart. This would interfere with other still running partitions. Therefore the only applicable strategy to handle the restart of

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

the partition is modeManagerErrorBehavior.errorReactionPolicy set to lastMode, which

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

specifies that the mode users keep their last known mode.

<span id="page-17-0"></span>**3 Configuration of the Basic Software Modemanager**

The BSW Mode Manager is the module that implements the part of the Vehicle Mode Management and Application Mode Management concept that resides in the BSW. Its responsibility is to arbitrate mode requests from application layer Software Components or other Basic Software Modules based on rules, and perform actions based on

From an functional point view the BswM is responsible to put the Basic Software in a state so that the Basic Software can run properly and meet the functional requirements.

The configuration of the BswM is very project- and ECU- specific. Therefore it can not be standardized by AUTOSAR. Nevertheless it is expected that a BswM implementation behaves in specific situations in a certain way . This chapter starts with an introduction on the general concept of the BswM, which is more or less a execution environment for rules described by the user. Afterwards typical scenarios in the lifecycle of an ECU are described and examples are given how the BswM could be configured.

The configuration and integration of a BswM into an ECU project consists of the same steps as for other Basic Software Modules. Nevertheless it is described for a better understanding of the next steps. In general the following actions have to be taken:

1. Create a ECUC configuration of the module. For the BswM this configuration

2. The configuration is used as input for the module generator, which creates

(a) a SoftwareComponentDescription of the AUTOSAR Interface,

<span id="page-17-2"></span><sup>1</sup>This documents assumes that the Implementation of the BswM is generated to a large extend.

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

.

3. The last step is to integrate the Module into the ECU by connecting the ports of the Software Components with the corresponding ports of the BswM.

<span id="page-17-1"></span>**3.1 Process how to configure and integrate a BswM**

(a) the necessary ModeRequestSources,

(c) a description of the Rules and ActionLists.

(b) the provided ModeSwitchPorts,

(b) the implementation of the module[1](#page-17-2)

the arbitration result.

contains:

<span id="page-18-0"></span>**3.2 Semantics of BswM Configuration: Interfaces and behavioral**

In general the BswM can be seen as a state machine, which is defined by its interface and a behavioral description. The input actions of this state machine are mode requests. Each mode request is described in the ECU configuration of the BswM as a BswMModeRequestSource. These mode requests can be of different types (C-API calls, mode requests via RTE, mode notifications via RTE, etc.) but internally they are

If a mode is requested the internal mirror of this BswMModeRequestSource is updated and depending on the configuration a rule evaluation is triggered, which results in the execution of predefined action lists. Action lists group Actions. Typically an action is a triggering of a mode switch in the RTE or Schedule Manager, but there are also

The interface is defined by the BswMModeRequestSource and the BswMAction-

BswMModeRequestSource is a ChoiceContainer, which can be of the following

1. C-APIs, which are defined in the specification of the BswM. BasicSoftware-Modules can directly call C-APIs from the BswM, who will translate them inter-

is to be mapped to different ModeRequestPorts depending on the parameter Network, which identifies the channel on which the event occurred. The parameter CurrentState then contains the mode which is requested. The mode requests, which are defined by the standardized interface of the BswM are de-

2. RPorts typed by a SenderReceiverInterface. BswMSwcModeRequest: For each container of this type the BswM has to create a corresponding RPort

3. RPorts typed by a ModeSwitchInterface. BswMSwcModeNotification: For each container of this type the BswM has to create a corresponding RPort in

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

— AUTOSAR CONFIDENTIAL —

CanSM\_BswMCurrentStateType CurrentState

nally into a ModeRequest. For example a call to the API

NetworkHandleType Network,

predefined actions which change the status of some Basic Software Module.

**aspects**

treated in the same way.

<span id="page-18-1"></span>**3.2.1 Interface of the BswM**

ListItem containers.

<span id="page-18-2"></span>**3.2.1.1 Mode Requests**

BswM\_CanSM\_CurrentState(

scribed in more detailed in [3.2.2.2](#page-22-0)

in its Service Component Description.

kinds:

)

its Service Component Description. As it is typed by a ModeSwitchInterface the BswM acts as a mode user of this ModeMachineInstance and is informed

4. RequiredModeDeclarationGroupPrototypes BswMBswModeNotification: For each container of this type the BswM has to create a corresponding RequiredModeDeclarationGroupPrototype in the role required-ModeDeclarationGroup in its Basic Software Module Description. In this case the BswM also acts as a mode user, but the ModeMachineInstance is maintained by the Schedule Manager. The BswM therefore gets informed if the mode manager e.g. another Basic Software Module performs a SchM\_Switch call.

1. C-APIs from other BswM Modules, which are called directly during the execution

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

if the mode manager performs an rte\_switch.

BswMActionListItems can be of the following kinds:

<span id="page-19-0"></span>**3.2.1.2 Available Actions**

of an ActionList.

• BswMComMAllowCom

• BswMComMModeLimitation

• BswMDeadlineMonitoringControl

• BswMEcuMSelectShutdownTarget

• BswMComMModeSwitch

• BswMEcuMGoDown

• BswMEcuMStateSwitch

• BswMLinScheduleSwitch

• BswMPduGroupSwitch

• BswMPduRouterControl

• BswMSwitchIPduMode

• BswMTriggerIPduSend

• BswMJ1939Rm

• BswMNMControl

• BswMRteSwitch

• BswMSchMSwitch

• BswMUserCallout

2. PPorts typed by a ModeSwitchInterface: SwitchPort For each container of this type the BswM has to create a corresponding PPort in its Service Com-

3. ProvidedModeDeclarationGroupPrototypes SwitchPort: For each container of this type the BswM has to create a corresponding ProvidedModeDeclarationGroupPrototype in the role providedModeGroup in its Basic Software Module Description if the SwitchPort is referenced by a SchMSwitch action. In this case the BswM also acts as a mode manager, but the ModeMa-

ponent Description if it is referenced by a RteSwitch action.

chineInstance is maintained by the Schedule Manager.

The following paragraphs define the interface of the BswM in pseudo code.

An example of the BswM configuration of ModeSwitchInterfaces is shown in Listing [3.1.](#page-20-2) There is a ModeDeclarationGroup and a ModeSwitchInterface created. The ModeSwitchInterface uses the defined ModeDeclarationGroup as prototype where exampleModes is the short name of the ModeSwitchInterface.

**Listing 3.1: Mode switch interface for the overall mode of a ECU**

A configuration of a mode request interface that corresponds to the ModeSwitchInterface of Listing [3.1](#page-20-2) is shown as example in Listing [3.2.](#page-20-3) Out of this BswM configuration an Arxml description will be created which includes the mode

**Listing 3.2: Declaration of a mode request interface**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

<span id="page-20-3"></span>declarations and interfaces. An excerpt of that arxml is shown in [3.3.](#page-21-0)

<span id="page-20-0"></span>**3.2.2 Definition of the interface in pseudo code**

<span id="page-20-1"></span>**3.2.2.1 Mode switch and mode request interfaces**

interface modeSwitch MSIF\_ApplicationModes { mode MDG\_ApplicationModes appMode

interface senderReceiver exampleModeRequestPort { data ENUM\_ApplicationsModes exampleModeRequest

<span id="page-20-2"></span>modeGroup MDG\_ApplicationModes {

enum ENUM\_ApplicationModes{

APP\_ACTIVE, APP\_STARTING, APP\_INACTIVE

}

}

}

}

21 of 70

ModeA, ModeB, ModeC

**Listing 3.3: Excerpt of the mode request interface's ARXML description**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**ENUM\_ApplicationModes

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**ENUM\_ApplicationModes\_def**</**

<span id="page-21-0"></span>**<SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</TYPE-TREF> </VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**COMPU-METHOD-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**TEXTTABLE**</CATEGORY>**

**<COMPU-INTERNAL-TO-PHYS>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

...

...

...

**<COMPU-METHOD>**

**<COMPU-SCALES> <COMPU-SCALE>**

> **<COMPU-CONST> <VT>**ModeA**</VT> </COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

> **<COMPU-CONST> <VT>**ModeB**</VT> </COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

> **<COMPU-CONST> <VT>**ModeC**</VT>**

22 of 70

**<IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**exampleModeRequestPort**</SHORT-NAME>**

**<SHORT-NAME>**exampleModeRequest**</SHORT-NAME>**

**<SHORT-NAME>**ENUM\_ApplicationModes**</SHORT-NAME>**

**<SHORT-NAME>**ENUM\_ApplicationModes\_def**</SHORT-NAME>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</UPPER-LIMIT>**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**</COMPU-CONST> </COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-METHOD>**

**</COMPU-INTERNAL-TO-PHYS>**

which allows the integrator the define the arbitration rules.

**Signature:** EcuM\_SetState(EcuM\_StateType State)

ECUM\_STATE\_STARTUP, ECUM\_STATE\_APP\_RUN, ECUM\_STATE\_APP\_POST\_RUN, ECUM\_STATE\_SHUTDOWN, ECUM\_STATE\_SLEEP

**Modes:** modeGroup EcuM\_StateType {

}

summarizes the port interface.

**3.2.2.2.1 BswMComMIndication**

)

}

23 of 70

**Modes:** modeGroup ComM\_ModeType

**Signature:** void BswM\_ComM\_CurrentMode(

The ECU modes can be set by BswM using the EcuM\_SetState API.

**Purpose:** Via this interface BswM sets the current state of the EcuM.

Every mode request to the BswM has to be mapped to an restricted set of values,

<span id="page-22-0"></span>**3.2.2.2 ModeRequestPorts defined by the standardized interface of the BswM**

In the BswM configuration, the mode request sources have to be defined. The following ModeRequestPorts are implicitly defined by API of the BswM. This subsection

The following ModeDeclarationGroups are defined in the particular SWS documents of the AUTOSAR specification as C-Enums. Nevertheless they are referenced here in form of BswM configurations which act as a base for the rest of this document. Refer to the definition of C-Enums in the SWS documents for the definition of modes.

> NetworkHandleType Network, ComM\_ModeType RequestedMode

**initialValue** COMM\_NO\_COM\_NO\_PENDING\_REQUEST

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**Purpose:** Function called by ComM to indicate its current state.

**Example: request** ComMIndication ComM\_Mode\_Channel1 { **processing** IMMEDIATE

**source** MyComM.ComMChannel1

**Note:** This ModeRequestSource has to be created once for each ComM-

**Purpose:** Function called by ComM to indicate the current state of a partial

ComM\_PncModeType CurrentPncMode

Channel identified by the Network parameter.

PNCHandleType PNC,

**initialValue** PNC\_NO\_COMMUNICATION

**initialValue** PNC\_NO\_COMMUNICATION

**initialValue** PNC\_NO\_COMMUNICATION

**Note:** This ModeRequestSource has to be created once for each partial

**Purpose:** Function called by DCM to indicate the current state of Communica-

NetworkHandleType Network,

BswM\_Dcm\_CommunicationMode\_CurrentState {

— AUTOSAR CONFIDENTIAL —

**initialValue** DCM\_ENABLE\_RX\_TX\_NORM

Dcm\_CommunicationModeType RequestedMode

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**Signature:** void BswM\_Dcm\_CommunicationMode\_CurrentState(

**3.2.2.2.2 BswMComMPncRequest**

)

}

}

}

network.

**3.2.2.2.3 BswMDcmComModeRequest**

)

24 of 70

tionControl.

**Example: request** DcmComModeRequest

**Modes:** modeGroup Dcm\_CommunicationModeType

**processing** IMMEDIATE

network "network1"

network.

**Modes:** modeGroup ComM\_PncModeType

**Example: request** ComMPncRequest PNC1 {

**processing** IMMEDIATE

**source** MyComM.ComMPnc1

**source** MyComM.ComMPnc2

**source** MyComM.ComMPnc3

**request** ComMPncRequest PNC2 { **processing** IMMEDIATE

**request** ComMPncRequest PNC3 { **processing** IMMEDIATE

**Signature:** void BswM\_ComM\_CurrentPNCMode(

}

**3.2.2.2.4 BswMCanSMIndication**

)

}

}

**3.2.2.2.5 BswMEthSMIndication**

)

}

25 of 70

channel.

channel.

**Signature:** void BswM\_EthSM\_CurrentState(

**Modes:** modeGroup EthSM\_NetworkModeStateType

**Example: request** EthSMIndication EthSM\_Network1 { **processing** IMMEDIATE

**source** MyComM.EthSmNetwork

**Purpose:** Function called by CanSM to indicate its current state.

NetworkHandleType Network,

**initialValue** CANSM\_BSWM\_NO\_COMMUNICATION

**initialValue** CANSM\_BSWM\_NO\_COMMUNICATION

**Note:** This ModeRequestSource has to be created once for each CAN

**request** CanSMIndication CanSM\_Can2 {

**Purpose:** Function called by EthSM to indicate its current state.

NetworkHandleType Network,

**initialValue** ETHSM\_NO\_COMMUNICATION

**Note:** This ModeRequestSource has to be created once for each ethernet

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

EthSM\_NetworkModeStateType CurrentState

CanSM\_BswMCurrentStateType CurrentState

**Signature:** void BswM\_CanSM\_CurrentState(

**Modes:** modeGroup CanSM\_BswMCurrentStateType

**Example: request** CanSMIndication CanSM\_Can1 { **processing** IMMEDIATE

**source** MyComM.CanNet1

**processing** IMMEDIATE

**source** MyComM.CanNet2

**3.2.2.2.6 BswMFrSMIndication**

)

}

**3.2.2.2.7 BswMLinSMIndication**

)

}

nel.

**3.2.2.2.8 BswMEcuMRequestedState**

**Signature:** BswM\_EcuM\_RequestState(

**Modes:** modeGroup EcuM\_StateType {

26 of 70

**Modes:** modeGroup LinSM\_ModeType

cluster.

**Purpose:** Function called by FrSM to indicate its current state.

**Example: request** FrSMIndication FrSM\_BswM\_StateType { **processing** IMMEDIATE

> **initialValue** FRSM\_BSWM\_READY **source** MyComM.EthSmNetwork

**Purpose:** Function called by LinSM to indicate its current state.

**Example: request** LinSMIndication LinSM\_CurrentState { **processing** IMMEDIATE **initialValue** LINSM\_NO\_COM **source** MyComM.LinSMChannel

NetworkHandleType Network, LinSM\_ModeType CurrentState

**Note:** This ModeRequestSource has to be created once for each Lin chan-

**Purpose:** Via this interface EcuM requests a state from BswM based on the

EcuM\_RunStatusType CurrentStatus)

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

result of the RUN Request Protocol.

EcuM\_StateType State,

ECUM\_STATE\_APP\_RUN,

**Signature:** void BswM\_LinSM\_CurrentState(

NetworkHandleType Network,

**Note:** This ModeRequestSource has to be created once for each FlexRay

FrSM\_BswM\_StateType CurrentState

**Signature:** void BswM\_FrSM\_CurrentState(

**Modes:** modeGroup FrSM\_BswM\_StateType

ECUM\_STATE\_APP\_POST\_RUN

ECUM\_RUNSTATUS\_UNKNOWN, ECUM\_RUNSTATUS\_REQUESTED, ECUM\_RUNSTATUS\_RELEASED

**Signature:** BswM\_EcuM\_CurrentState(EcuM\_StateType CurrentState)

**Purpose:** Function called by the ECUM with fixed state machine to indicate its

**Purpose:** Function called by the ECUM to indicate the current state of the

**Note:** This ModeRequestSource has to be created once for each Wakeup

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

EcuM\_WakeupSourceType source, EcuM\_WakeupStatusType state

EcuM\_StateType CurrentState

**initialValue** ECUM\_STATE\_STARTUP

}

}

**3.2.2.2.9 BswMEcuMCurrentState**

**3.2.2.2.10 BswMEcuMIndication**

)

}

)

}

27 of 70

source.

**3.2.2.2.11 BswMEcuMWakeupSource**

wakeup sources.

**Signature:** void BswM\_EcuM\_CurrentWakeup(

**Modes:** modeGroup EcuM\_WakeupStatusType

**Example: request** EcuMWakeupSource EcuM\_WakeupSource { **processing** IMMEDIATE

> **initialValue** ECUM\_WKSTATUS\_NONE **source** MyEcuM.EcuMWakeupSource1

current state.

**Modes:** modeGroup EcuM\_StateType

**Signature:** void BswM\_EcuM\_CurrentState(

**Example: request** EcuMIndication EcuM\_State { **processing** IMMEDIATE

**Parameter:** EcuM\_RunStatusType {

**3.2.2.2.12 BswMLinScheduleIndication**

)

}

**3.2.2.2.13 BswMLinTpModeRequest**

)

}

)

28 of 70

**3.2.2.2.14 BswMNvMJobModeIndication**

NvmWriteAll.

**Signature:** void BswM\_NvM\_CurrentJobMode(

**Modes:** modeGroup NvM\_RequestResultType

uint8 ServiceId,

**Modes:** modeGroup LinTp\_Mode

**Purpose:** Function called by LinSM to indicate the currently active schedule

NetworkHandleType Network,

**Modes:** The reported modes depend on the configured schedules in the Lin

**Purpose:** Function called by LinTP to request a mode for the corresponding

NetworkHandleType Network, LinTp\_Mode LinTpRequestedMode

**initialValue** LINTP\_APPLICATIVE\_SCHEDULE **source** MyLinIF.config0.LinIFChannel

**Purpose:** Indicates the current status of the multiblock job. The job is iden-

NvM\_RequestResultType CurrentJobMode

— AUTOSAR CONFIDENTIAL —

tified via BswMNvmService, e.g. 0x0c for NvmReadAll, 0x0d for

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

LIN channel. The LinTp\_Mode mainly correlates to the LIN schedule

**Example: request** LinScheduleIndication LinSM1\_CurrentSchedule {

LinIf\_SchHandleType CurrentSchedule

table for a specific LIN channel.

**Signature:** void BswM\_LinSM\_CurrentSchedule(

**processing** IMMEDIATE **initialValue** TBD

table that should be used.

**Example: request** LinTpModeRequest LinTp\_Mode { **processing** IMMEDIATE

**Signature:** void BswM\_LinTp\_RequestMode(

**source** MyLinSM.LinSMChannel

Statemanager.

**Example: request** NvMJobModeIndication NvMWriteAllJobMode {

**request** NvMJobModeIndication NvMReadAllJobMode {

**Purpose:** Via this Mode Request Source the NvM indicates the current status

NvM\_RequestResultType CurrentBlockMode

**initialValue** NVM\_BLK\_NOT\_OK

**initialValue** NVM\_BLK\_NOT\_OK

NvM\_BlockIdType Block,

**Signature:** void BswM\_J1939Nm\_StateChangeNotification(

**Example: request** BswMJ1939NmIndication J1939NmState {

**initialValue** NM\_STATE\_UNINIT

Nm\_StateType nmCurrentState

NetworkHandleType nmNetworkHandle,

**Note:** This ModeRequestSource has to be configured for each channel

quest Source is currently not supported by ARText.

— AUTOSAR CONFIDENTIAL —

managed by J1939 network management. This type of Mode Re-

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

service WriteAll

service ReadAll

of the specified block.

**Signature:** void BswM\_NvM\_CurrentBlockMode(

**Modes:** modeGroup NvM\_RequestResultType

uint8 Node,

network "Channel1"

**processing** IMMEDIATE

node "Node1"

}

}

**3.2.2.2.15 BswMNvMRequest**

)

<span id="page-28-0"></span>**3.2.2.2.16 BswMJ1939NmIndication**

)

}

29 of 70

**Modes:** modeGroup Nm\_StateType

**processing** IMMEDIATE

**processing** IMMEDIATE

**3.2.2.2.17 BswMWdgMRequestPartitionReset**

**Modes:** modeGroup WdgM\_PartitionResetType

)

}

ule.

)

}

**3.2.2.2.18 BswMJ1939DcmBroadcastStatus**

**Signature:** void BswM\_J1939DcmBroadcastStatus( uint16 networkMask

**Modes:** modeGroup J1939DcmBroadcastStatusType

**processing** IMMEDIATE

**source** MyComM.CanNet1

J1939BroadcastStatusChannel1 {

**initialValue** NETWORK\_DISABLED

**Note:** This is a notification of the desired broadcast status per network, trig-

Besides the interface, which is defined by the standardized interface of the BswM,

E.g it is necessary for the interaction with applications, that an application software component at least notifies the BswM about it's current state. This can be achieved by definition of a ModeRequestPort as shown in Listing [3.4.](#page-29-1) The BswM will than create

**Listing 3.4: Application ModeRequestPort**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

additional mode request ports can be defined via the configuration parameters.

<span id="page-29-1"></span>a corresponding RPort typed by a SenderReceiverInterface.

**Example: request** BswMJ1939DcmBroadcastStatus

gered via DM13.

<span id="page-29-0"></span>**3.2.2.3 Configurable ModeRequestPorts**

**request** SwcModeRequest App1ModeRequest { **source** MSIF\_ApplicationModes.appMode

30 of 70

**Signature:** void BswM\_WdgM\_RequestPartitionReset(

**processing** IMMEDIATE

**source** MyEcuC.eCucPartition

ApplicationType Application

**initialValue** WDGM\_PARTITION\_RESET\_NOTREQUESTED

for which a reset can be requested by the Watchdog Manager mod-

**Example: request** WdgMRequestPartitionReset WdgM\_RequestResetPart1 {

**Note:** This ModeRequestSource has to be created once for each partition

**processing** IMMEDIATE **initialValue** ModeA

**processing** IMMEDIATE **initialValue** ModeA

<span id="page-30-2"></span>manager initiates a mode switch.

**source** MSIF\_EcuMode.ecuMode

**initialValue** ECU\_STARTUP\_ONE

**processing** IMMEDIATE

call to SchM\_Switch API.

switchport EcuMode {

}

31 of 70

**request** BswModeNotification EcuMode {

<span id="page-30-0"></span>**3.2.2.4 Configurable ModeSwitchPorts**

<span id="page-30-3"></span>an example for a [mode switch port](#page-66-4).

modeSwitchinterface MSIF\_EcuMode

<span id="page-30-1"></span>referred ModeDeclarationGroupPrototype.

**source** MSIF\_ApplicationModes.appMode

**request** SwcModeNotification App1ModeNotification {

Note that the reference to a ModeDeclarationGroupPrototype can be misleading. The meaning is that the BswM creates a SenderReceiverInterface containing a VariableDataPrototype. The SwDataDefProps of this VariableDataPrototype refer to a CompuMethod, which defines an enumeration corresponding die to the

**Listing 3.5: Application ModeNotification**

Listing [3.5](#page-30-1) shows the declaration of a mode notification port. Note that in contrast to [3.4](#page-29-1) the BswM will generate a RPort typed by a ModeSwitchInterface in this case. The BswM then gets informed via a ModeSwitchNotification if the mode

**Listing 3.6: BasicSoftwareModeNotification**

Listing [3.6](#page-30-2) shows the declaration of a mode notification port. If such a port is configured, the BswM configuration tool will create a requiredModeGroup ModeDeclarationGroupPrototype, so that the BswM gets informed of mode switches via the Schedule Manager, if the corresponding mode manager initiates a mode switch with a

In the configuration of the BswM contains BswMSwitchPorts. These containers contain references to mode switch interfaces. If a BswMSwitchPorts is referenced by a BswMSchMSwitch action the module generator of the BswM shall create a providedModeGroup ModeDeclarationGroupPrototype. If a BswMSwitch-Ports is referenced by a BswMRteSwitch action the module generator of the BswM shall create a PPort typed by the corresponding ModeSwitchInterface. [3.7](#page-30-3) show

**Listing 3.7: Example for a configurable mode switch port**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

}

}

}

<span id="page-31-0"></span>**3.2.3 Configuration of the BswM behavior**

The behavior of the BswM is specified via rules and action lists. A rule is a logical expression, which combines the current values of ModeRequestPorts. The evaluation

The ModeControlContainer contains these ActionLists. An ActionList can consist of a set of atomic actions, other "nested" ActionLists or it can reference

The following example shows a simple rule, which activates the IPDU Groups of a dedicated CAN channel. According to this rule, the BswM has to provide a ModeRequestPort of type CanSMIndication named Can1\_Indication. This is a ModeRequest from a basic software module in this case from the Can State manager. In code this ModeRequestPorts corresponds to the API BswM\_CanSM\_CurrentState as described in [SWS\_BswM\_00049] in [\[5\]](#page-6-4). The source parameter identifies the network to which this ModeRequestSourcePort belongs to. It's up to the configuration tool of the BswM to allocate the right parameters

The value of the ModeRequestSourcePort initially is

processing immediate means that every evaluation rule, which refers to this ModeRequestSourcePort shall immediately be processed. Every immediate mode request will trigger the evaluation of the referring rules. If this parameter would be deferred in case of a mode request, the evaluation of rules would be delayed until the next run of the main function of the BSWM. The BSWM does not support queued evaluation of deferred mode requests. As a result, deferred mode requests will have "last-is-best" semantics. Only the last mode request made before the execution of the BSWM'S

The following example shows an arbitration rule called canIPDUActivation. The overall content is rather self explanatory. The initial parameters specifies that the

**Listing 3.8: Example for a rule**

At which point in time a rule is executed, after an event has occurred depends on the parameter BswMActionListExecution. Either it is executed every time the

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**if** ( App1ModeRequest == MDG\_ApplicationModes.ModeA && EcuMode ==

of each rule either results in the execution of its true or false action lists.

(nested) rules which are then evaluated in the context of this Actionlist.

for the API corresponding to the referenced ECUC Container.

CAN\_SM\_BswM\_NO\_COMMUNICATION.

initial result of the rule evaluation is false.

**rule** checkApp1Request **initially false** {

**ComMAllowCom** MyComM.CanNet1 **true SchMSwitch** EcuMode : ECU\_RUN

**actionlist** checkApp1RequestTrueActions

**actions** checkApp1RequestTrueActions **on condition** {

main function will be used.

MDG\_EcuMode.ECU\_RUN) {

} }

}

false false -> true

CONDITION

rule is evaluated with the corresponding result, or only when the evaluation result has changed from the previous evaluation. This is called triggered respectively condi-

Table [3.1](#page-32-1) gives an overview in which situations an ActionList is executed or not. Triggered ActionLists are executed (triggered) if the result of the rule evaluation changes. Conditional ActionLists depend only on the current result (condition) of

TrueActionList CONDITION - - TRIGGERED/

**Table 3.1: Execution of Action Lists depending on parameter BswMActionListExecu-**

During startup and shutdown the task of the BswM is to initialize all basic software modules in a similar way as it is done by the ECUM in older AUTOSAR releases. To achieve this the following ModeDeclarationGroup is defined, which indicates the overall state of the ECU to application software components and is used for internal

The modes of this ModeDeclarationGroup are named similar to the states of the ECUM with fixed state machine. Nevertheless they have due to several reasons not

**Listing 3.9: ModeDeclarationGroup for overall ECU state management**

The initial mode of this ModeDeclarationGroup is ECU\_STARTUP\_ONE.

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

true -> true true -> false false ->

TRIGGERED/

CONDITION CONDITION -

tional execution.

<span id="page-32-1"></span>eval. result (*old*) -> (*new*)

rule arbitration.

ECU\_RUN, ECU\_APP\_RUN, ECU\_APP\_POST\_RUN, ECU\_GO\_SLEEP, ECU\_GO\_OFF\_ONE, ECU\_SLEEP, ECU\_GO\_OFF\_TWO, ECU\_STARTUP\_ONE, ECU\_STARTUP\_TWO, ECU\_RESET\_READY

}

}

33 of 70

exactly the same semantics.

modeGroup MDG\_EcuMode {

interface modeSwitch MSIF\_EcuMode { mode MDG\_EcuMode ecuMode

**tion**

FalseActionList -

<span id="page-32-0"></span>**3.3 ECU state management**

the evaluation independent if it has changed or not.

<span id="page-33-0"></span>**3.3.1 ECU Mode Handling**

POST\_RUN.

ECU Mode Handling is introduced with AUTOSAR 4.2.1 in BSW modules ECU State Manager with flexible state machine and BSW Mode Manager. ECU State Manager provides a common interface to SW-Cs to request and release the Modes RUN and

The ECU State Manager (EcuM) does not contain an own state machine. It shall

**Purpose:** Via this interface EcuM notifies BswM about the current Mode of ECU

**EcuM\_CurrentState:** Set by EcuM using the interface

**RUNRequested:** Set by EcuM using the interface BswM\_EcuM\_RequestedState() depending on the result of the RUN Request Protocol.

**POSTRUNRequested:** Set by EcuM using the interface

The following BswM rules show an example regarding the interaction between EcuM and BswM for ECU Mode Handling. Note that the following BswM rules are not sufficient for a complete system. Further BswM rules will be needed to cover NvM, Wakeup

The Mode STARTUP is applied during startup of RTE. After all drivers are initialized,

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

Handling and Diagnostics for example. See chapter [4](#page-60-0) for a complete example.

when the RTE has given its feedback.

BswM\_EcuM\_CurrentState(). This state is set by EcuM

BswM\_EcuM\_RequestedState() depending on the result of

receive state notifications from BswM and propagate these to the RTE.

The following API is provided for ECU Mode Handling:

ECUM\_STATE\_STARTUP, ECUM\_STATE\_APP\_RUN, ECUM\_STATE\_APP\_POST\_RUN, ECUM\_STATE\_SHUTDOWN, ECUM\_STATE\_SLEEP

the RUN Request Protocol.

Mode.

}

<span id="page-33-1"></span>**3.3.1.1 Startup**

} }

34 of 70

the RUN Mode is set:

**rule** SwitchToStartup **initially false** { **if** (EcuMode == ECUM\_STARTUP) { **actionlist** SwitchToStartup

**actions** SwitchToStartup **on condition** { **custom** "EcuM\_DriverInitListTwo()"

**Modes:** modeGroup EcuM\_StateType {

**custom** "Rte\_Start()"

<span id="page-34-0"></span>**3.3.1.2 Running**

Mode to RELEASED.

}

} }

}

}

}

}

}

35 of 70

**custom** "EcuM\_DriverInitListThree()" **custom** "ComM\_CommunicationAllowed(TRUE)" **custom** "EcuM\_SetState(ECUM\_STATE\_APP\_RUN)"

**Rule** SwitchToPostRun **initially false** {

**actions** SwitchToPostRun **on condition** { **custom** "CommunicationAllowed(FALSE)"

**rule** SwitchBackToRunMode **initially false** {

**actions** SwitchBackToRunMode **on condition** { **custom** "ComM\_CommunicationAllowed(TRUE)" **custom** "EcuM\_SetState(ECUM\_STATE\_APP\_RUN)"

**rule** SwitchToShutdownMode **initially false** {

**actions** SwitchToShutdownMode **on condition** { **custom** "EcuM\_SetState(ECUM\_STATE\_SLEEP)"

POSTRUNRequested == RELEASED) { **actionlist** SwitchToShutdownMode

POSTRUNRequested == RELEASED) { **actionlist** SwitchBackToRunMode

<span id="page-34-1"></span>**3.3.1.3 Shutdown and Sleep**

**custom** "EcuM\_SetState(ECUM\_STATE\_APP\_POST\_RUN)"

**actionlist** SwitchToPostRun

When all EcuM users have released the RUN Mode, EcuM sets the RUNRequested

SWCs can request RUN Mode during POST\_RUN. The following BswM rule switches

back to RUN Mode in case at least one EcuM user has requested the RUN Mode.

**if** (EcuM\_CurrentState==POST\_RUN && RUNRequested == REQUESTED &&

The BswM rules below illustrate only the switch to SLEEP Mode.

**if** (EcuM\_CurrentState==POST\_RUN && RUNRequested == RELEASED &&

Note that further BswM rules are needed for a complete running system.

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**if** (EcuM\_CurrentState==RUN && RUNRequested == RELEASED) {

The ECUM starts the operating system and afterwards its *post OS sequence* starts the Schedule Manager (SchM\_Start()), initializes the BswM (BswM\_Init()) and afterwards finishes the initilization of the SchM (SchM\_Init() and SchM\_StartTiming()). The BswM after its initialization has to take care, that all necessary init routines of the basic software modules are called and that the RTE is started (First Rte\_Start(), then Rte\_Init() and at last Rte\_StartTiming()).

In this scenario it is expected that the BswM has the following providedModeGroup. The purpose of this modeGroup is to track the current state/mode of the ECU similar

Rule InitBlockII specifies the initialization of basic drivers to access the NVRAM and initiates NvM\_ReadAll. As the EcuMode source has the processing attribute set to DEFERRED this rule will be evaluated every time the main function of the BswM is called. After the first run it sets the EcuMode to ECU\_STARTUP\_TWO so that the action

If the NvMReadAll job is finsihed the NvMReadAllFinished rule is triggered, which

**Listing 3.10: Rules and ActionLists for Startup**

initiates the remaining initialization and switches the EcuMode to ECU\_RUN.

**if** ( NvMReadAllJobMode == NVM\_REQ\_OK && EcuMode == MDG\_EcuMode.

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

to the states of the ECU State manager in previous AUTOSAR releases.

<span id="page-35-0"></span>**3.3.2 Startup**

list will never be invoked again.

**custom** "Spi\_Init(null)" **custom** "Eep\_Init(null)" **custom** "Fls\_Init(null)" **custom** "NvM\_Init(null)"

**custom** "NvM\_ReadAll()"

ECU\_STARTUP\_TWO) {

**custom** "Can\_Init(null)" **custom** "CanIf\_Init(null)" **custom** "CanSM\_Init(null)" **custom** "CanTp\_Init(null)" **custom** "Lin\_Init(null)" **custom** "LinIf\_Init(null)"

} }

}

} }

36 of 70

**rule** InitBlockII **initially false** {

**actionlist** InitBlockIIActions

**actions** InitBlockIIActions **on condition** {

**SchMSwitch** EcuMode : ECU\_STARTUP\_TWO

**rule** NvMReadAllFinished **initially false** {

**actionlist** NvMReadAllFinishedActions

**actions** NvMReadAllFinishedActions **on condition** {

**if** ( EcuMode == MDG\_EcuMode.ECU\_STARTUP\_ONE ) {

**custom** "LinSM\_Init(null)" **custom** "LinTp\_Init(null)" **custom** "Fr\_Init(null)" **custom** "FrIf\_Init(null)" **custom** "FrSM\_Init(null)" **custom** "FrTp\_Init(null)" **custom** "PduR\_Init(null)" **custom** "CANNM\_Init(null)" **custom** "FrNM\_Init(null)" **custom** "NmIf\_Init(null)" **custom** "IpduM\_Init(null)" **custom** "COM\_Init(null)" **custom** "DCM\_Init(null)" **custom** "ComM\_Init(null)" **custom** "DEM\_Init(null)" **custom** "StartRte()"

**SchMSwitch** EcuMode : ECU\_RUN

quests as long as it is not initialized.

mode is requested the BswM shall not shutdown the ECU.

**rule** checkApp1Request **initially false** {

**ComMAllowCom** MyComM.CanNet1 **true SchMSwitch** EcuMode : ECU\_RUN

**actionlist** checkApp1RequestTrueActions

**actions** checkApp1RequestTrueActions **on condition** {

MDG\_EcuMode.ECU\_RUN) {

In order to ensure that the RTE is properly initialized before runnables in service modules call RTE API functions, those runnables can be disabled by a mode disabling dependency deactivating the runnable in all modes except EcuM mode RUN. For server runnables - which cannot be disabled - the Rte will ignore incoming client server re-

When the RTE is started the runnables will be started. Now it is up to the application to keep the ECU running. To achieve this the BswM can for example provide a ModeRequestPort as depicted in example [3.4.](#page-29-1) For the further reading is is expected, that the application software requests the mode APP1\_ACTIVE from the BswM. If this

**Listing 3.11: Application runs, enable communication**

As the BswM is a highly flexible module it depends to a high extend to the integrator, how it is determined if an ECU shall shut down or not. Many different variants are conceivable. This document proposes an approach, which is quite similar to the concept

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**if** ( App1ModeRequest == MDG\_ApplicationModes.ModeA && EcuMode ==

}

} }

}

<span id="page-36-0"></span>**3.3.3 Run**

of the ECUM in AUTOSAR R3.1. The general concept is, that a ECU keeps running as

The information if an application can be shut down in a certain mode has to be provided by the software component developer. Example [3.12](#page-37-1) shows a simplified rule for an ECU with one software component. If switches its mode to INACTIVE the BswM

**Listing 3.12: Initiate shutdown, if no application wants to run any more**

**if** ( App1ModeRequest == MDG\_ApplicationModes.APP\_INACTIVE && EcuMode ==

In state ECU\_APP\_POST\_RUN the BswM waits until all channels report, that no requests are pending any more. The rule in listing [3.12](#page-37-1) is triggered every time the mode of a ComM channel changes. If there are mmultiple ComM channels, they have to be

**Listing 3.13: Shutdown sequence**

**if** ( ComM\_Mode\_Channel1 == COMM\_NO\_COM\_REQUEST\_PENDING && EcuMode ==

**if** ( NvMWriteAllJobMode == NVM\_BLK\_OK && EcuMode == MDG\_EcuMode.

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

long as at least one application software component requests the run state.

<span id="page-37-1"></span>initiates the shutdown sequence.

MDG\_EcuMode.ECU\_RUN) {

combined to a single expression.

**custom** "Dem\_Shutdown(null)"

**custom** "Rte\_Stop()" **custom** "ComM\_DeInit()"

**custom** "NvM\_WriteAll()"

ECU\_GO\_OFF\_ONE) {

**rule** InitiateShutdown **initially false** {

**SchMSwitch** EcuMode : ECU\_GO\_OFF\_ONE

**rule** NvMWriteAllFinished **initially false** {

**actionlist** NvMWriteAllFinishedTrueActions

MDG\_EcuMode.ECU\_APP\_POST\_RUN) { **actionlist** InitiateShutdownActions

**actions** InitiateShutdownActions **on condition** {

} }

}

} }

}

} }

38 of 70

<span id="page-37-0"></span>**3.3.4 Shutdown**

**rule** checkApp1Request **initially false** {

**actionlist** checkApp1RequestActions

**SchMSwitch** EcuMode : ECU\_APP\_POST\_RUN

**actions** checkApp1RequestActions **on condition** {

**ComMAllowCom** ArMmExample.EcuC.MyComM.ComMChannel1 **false**

**actions** NvMWriteAllFinishedTrueActions **on condition** {

**custom** "EcuM\_GoDown(MODULE\_ID)"

**rule** InitBlockII **initially false** {

ECUM\_WKSTATUS\_VALIDATED) {

**custom** "Spi\_Init(null)" **custom** "Eep\_Init(null)" **custom** "Fls\_Init(null)" **custom** "NvM\_Init(null)"

**custom** "NvM\_ReadAll()"

<span id="page-38-2"></span>**3.3.7 Reset of partitions**

**actionlist** InitBlockIITrueActions

**actionlist** InitBlockIIFalseActions

**actions** InitBlockIITrueActions **on condition** {

**actions** InitBlockIIFalseActions **on condition** {

**SchMSwitch** EcuMode : ECU\_STARTUP\_TWO

**custom** "EcuM\_GoDown(MODULE\_ID)"

BswMPartitionRestarted can be utilized.

added as a valid user to EcuMFlexUserConfig.

}

<span id="page-38-0"></span>**3.3.5 Sleep**

<span id="page-38-1"></span>**3.3.6 Wakeup**

<span id="page-38-3"></span>shut down.

} **else** {

} }

}

}

39 of 70

**custom** "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_ECU\_STATE)"

EcuM\_GoHalt resp. EcuM\_GoPoll is called instead of EcuM\_GoDown.

Note that the in the configuration of the ECUM the module id of the BswM has to be

Entering a sleep state is similar to the shutdown sequence [3.12](#page-37-1) except that

Example [3.14](#page-38-3) shows a rule which starts the ECU only, if a certain wakeup event, identified by EcuM\_WakeupSource has occured. Otherwise the ECU will be immediately

**Listing 3.14: start sequence with wakeup check**

In the case that an error occurred in a particular partition and it has to be restarted, the BSW Modules which are partitioned to the partition have to be reinitialized. In order to determine the partition which has been restarted, the Mode Request Source

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**if** ( EcuMode == MDG\_EcuMode.ECU\_STARTUP\_ONE && EcuM\_WakeupSource ==

**Listing 3.15: reset sequence of partition**

&& BSWM\_BSW\_MODE\_REQUEST\_API\_CALLED(BswMPartitionRestarted) ) {

// Initialize only the modules partitioned to the corresponding core, e.g

Besides parts of the ECU state management, the BswM is also responsible for parts of the communication management. This section describes the functionality of the BswM, which is related to the Communication Stack of AUTOSAR. This covers but is

• Diagnostic use cases which influence the communication of an ECU. e.g. it might be necessary to set the FlexRay State manager to passive mode via

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

FrSm\_SetEcuPassive() when requested by an application.

To fulfill the requested functionality the BswM has ModeRequestSources to

**actionlist** NvMReadAllFinished4PartitionActions

**actions** NvMReadAllFinished4PartitionActions **on condition** {

**rule** InitBlockII **initially false** {

**custom** "Spi\_Init(null)" **custom** "Eep\_Init(null)" **custom** "Fls\_Init(null)" **custom** "NvM\_Init(null)"

**custom** "NvM\_ReadAll()"

**custom** "Can\_Init(null)" **custom** "CanIf\_Init(null)" **custom** "CanSM\_Init(null)" **custom** "CanTp\_Init(null)"

} }

}

} }

.

...

40 of 70

}

**actionlist** InitBlockIIActions

**actions** InitBlockIIActions **on condition** {

**custom** "EcuM\_SetState(ECU\_STARTUP\_TWO)"

**rule** NvMReadAllFinished **initially false** { **if** ( NvMReadAllJobMode == NVM\_REQ\_OK && EcuMode == MDG\_EcuMode.ECU\_STARTUP\_TWO

<span id="page-39-0"></span>**3.4 Communication Management**

not restricted to the following uses cases.

• the Communication Manager

• the bus state managers

• Partial Networking

• Starting and stopping of IPDU Groups in general

**if** ( EcuMode == MDG\_EcuMode.ECU\_STARTUP\_ONE ) {

• AUTOSAR COM

shutdown.

is active.

} }

}

41 of 70

<span id="page-40-0"></span>**3.4.1 Startup and Shutdown**

<span id="page-40-1"></span>**3.4.2 I-PDU Group Switching**

nicated only over Channel2.

**rule** activeWakeupChannel1 **initially false** {

**rule** activeWakeupChannel2 **initially false** {

PNC2 != PNC\_REQUESTED &&

**if** ( CanSM\_Can1 == CANSM\_BSWM\_FULL\_COMMUNICATION) { **actionlist** activeWakeupChannel1Actions

**if** ( CanSM\_Can2 == CANSM\_BSWM\_FULL\_COMMUNICATION &&

**actions** activeWakeupChannel1Actions **on condition** {

networks are requested.

**rule** pnc1requested **rule** pnc2requested **rule** pnc3requested

part of the communication stack is started.

Besides the initialization of the communication stack the BswM can be configured to initialize further modules or execute customs actions depending on the ECU's needs. Due to the flexibility of the BswM it is also possible, that after a wake up event only a

Analogue to Startup, it is possible to configure additional actions to be executed on

For the I-PDU group switching it is expected that there exists for each channel a dedicated I-PDU group for outgoing and incoming I-PDUs in COM. AUTOSAR COM takes care that an I-PDU is active(started) if at least one I-PDU group containing this I-PDU

To illustrate how the I-PDUs of an ECU can be managed the following scenario is created. The examplary ECU shall have two CAN channels and three partial networks. The mode request ports for the channels are named CanSM\_Can1 and CanSM\_Can2,

I-PDUs of PNC1 shall be communicated only over Channel1. I-PDUs of PNC3 shall be communicated over Channel1 and Channel2. I-PDUs of PNC3 shall be commu-

In case of an indication by a bus state manager the BswM shall check, which partial

**Listing 3.16: Active wakeup on channel**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

the request sources for the partial networks are named PNC1, PNC2 and PNC3.

PNC3 != PNC\_REQUESTED

**rule** pnc1requested **rule** pnc2requested **rule** pnc3requested

network has to be stopped.

**rule** stopComChannel1 **initially false** {

**rule** stopChannel2 **initially false** {

**actionlist** stopChannel2Actions

**actions** stopChannel2Actions **on condition** {

**actionlist** stopComChannel1Actions

**actions** stopComChannel1Actions **on condition** {

**actionlist** activeWakeupChannel2Actions

**actions** activeWakeupChannel2Actions **on condition** {

**if** ( CanSM\_Can1 == CANSM\_BSWM\_SILENT\_COMMUNICATION || CanSM\_Can1 == CANSM\_BSWM\_NO\_COMMUNICATION

PNC1IPDUS, ArMmExample.EcuC.MyCom.PNC2IPDUS

**if** ( CanSM\_Can2 == CANSM\_BSWM\_SILENT\_COMMUNICATION || CanSM\_Can2 == CANSM\_BSWM\_NO\_COMMUNICATION

PNC2IPDUS, ArMmExample.EcuC.MyCom.PNC3IPDUS

If a bus state manager reports that the bus is going silent the BswM stop the corresponding I-PDU groups. If the channel is part of a partial network the whole partial

**Listing 3.17: CanSM reports SILENT\_COMMUNICATION or NO\_COMMUNICATION**

disable ArMmExample.EcuC.MyCom.CAN1IPDUS, ArMmExample.EcuC.MyCom.

disable ArMmExample.EcuC.MyCom.CAN2IPDUS, ArMmExample.EcuC.MyCom.

In case that a single partial network is going down the IPDU group representing this

**Listing 3.18: PNC reports NO\_COMMUNICATION**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

) {

) {

**PduGroupSwitch** { init **true**

) {

**PduGroupSwitch** { init **true**

network has to be switched off.

**rule** pnc1nocom **initially false** {

}

}

} }

42 of 70

}

}

} }

}

}

}

**if** ( PNC1 == PNC\_NO\_COMMUNICATION ) { **actionlist** pnc1nocomTrueActions

**actions** pnc1nocomActions **on condition** {

disable ArMmExample.EcuC.MyCom.PNC1IPDUS

disable ArMmExample.EcuC.MyCom.PNC1IPDUS

disable ArMmExample.EcuC.MyCom.PNC2IPDUS

disable ArMmExample.EcuC.MyCom.PNC2IPDUS

disable ArMmExample.EcuC.MyCom.PNC3IPDUS

disable ArMmExample.EcuC.MyCom.PNC3IPDUS

If a partial network is requested the IPDU group is turned on.

**Listing 3.19: PNC reports PNC\_REQUESTED or PNC\_READY\_SLEEP**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

} }

}

} }

} }

}

}

} }

}

} }

}

43 of 70

}

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

**DeadlineMonitoring** {

**DeadlineMonitoring** {

**rule** pnc3nocom **initially false** {

**actionlist** pnc3nocomActions

**if** ( PNC3 == PNC\_NO\_COMMUNICATION ) {

**actions** pnc3nocomActions **on condition** {

**rule** pnc1requested **initially false** { **if** ( PNC1 == PNC\_REQUESTED ||

> PNC1 == PNC\_READY\_SLEEP ) { **actionlist** pnc1requestedActions

**DeadlineMonitoring** {

**rule** pnc2nocom **initially false** {

**if** ( PNC2 == PNC\_NO\_COMMUNICATION ) { **actionlist** pnc2nocomTrueActions

**actions** pnc2nocomActions **on condition** {

}

} }

} }

} }

} }

} }

{

} }

44 of 70

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

**actions** pnc1requestedActions **on condition** {

PNC2 == PNC\_READY\_SLEEP ) { **actionlist** pnc2requestedActions

**actions** pnc2requestedActions **on condition** {

enable ArMmExample.EcuC.MyCom.PNC2IPDUS

**rule** pnc2requested **initially false** { **if** ( PNC2 == PNC\_REQUESTED ||

**rule** pnc3requested **initially false** { **if** ( PNC3 == PNC\_REQUESTED ||

> PNC3 == PNC\_READY\_SLEEP ) { **actionlist** pnc3requestedActions

**actions** pnc3requestedActions **on condition** {

**rule** pnc1preparesleep **initially false** {

**actionlist** pnc1preparesleepActions

**actions** pnc1preparesleepActions **on condition** {

enable ArMmExample.EcuC.MyCom.PNC1IPDUS

disable ArMmExample.EcuC.MyCom.PNC1IPDUS

**if** (PNC1 == PNC\_PREPARE\_SLEEP)

init **true**

**PduGroupSwitch** {

} **DeadlineMonitoring** {

}

enable ArMmExample.EcuC.MyCom.PNC3IPDUS

In case of an indication that the partial network statemachine has switched to the prepare sleep state only the deadline monitoring of the corresponding IPDU groups shall be turned off but the IPDUs are still transmitted until the state PNC\_OFF is reached.

**Listing 3.20: PNC reports PNC\_PREPARE\_SLEEP**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

enable ArMmExample.EcuC.MyCom.PNC1IPDUS

}

{

} }

}

{

} }

}

address.

45 of 70

(see also [3.2.2.2.16\)](#page-28-0).

**rule** pnc2preparesleep **initially false** { **if** (PNC2 == PNC\_PREPARE\_SLEEP )

**actionlist** pnc2preparesleepActions

**rule** pnc3preparesleep **initially false** { **if** (PNC3 == PNC\_PREPARE\_SLEEP )

**actionlist** pnc3preparesleepActions

**PduGroupSwitch** {init **true**

<span id="page-44-0"></span>**3.4.3 J1939 Networkmanagement**

to each node represented by an ECU.

} **DeadlineMonitoring** {

}

**actions** pnc3preparesleepActions **on condition** {

**PduGroupSwitch** {init **true**

} **DeadlineMonitoring** {

}

**actions** pnc2preparesleepActions **on condition** {

enable ArMmExample.EcuC.MyCom.PNC2IPDUS

disable ArMmExample.EcuC.MyCom.PNC2IPDUS

enable ArMmExample.EcuC.MyCom.PNC3IPDUS

disable ArMmExample.EcuC.MyCom.PNC3IPDUS

In contrast to current AUTOSAR network management, the task of J1939 network management is not to handle sleep and wake-up of ECUs, but to assign unique addresses

This is achieved by sending the AddressClaimed (AC, 0x0EE00) parameter group at start-up, which announces the desired address. If another node claims the same address, and has higher priority, the node has to go silent after sending the Cannot-ClaimAddress parameter group (AC with null address as SA), or try to use another

To support this use case the BswM is extended to accept state change indications from the J1939Nm via the API function BswM\_J1939Nm\_StateChangeNotification()

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

Depending on the state indicated by the network management the BswM needs to switch ComIPduGroups of COM, PduRRoutingPathGroups of PduR, and general re-

The first two actions are realized via BswMPduGroupSwitch- and BswMPduRouterControl -actions. The J1939 Request Manager shall be switched

COM is expected to have IPDU groups containing all locally received and transmitted I-PDUs for each network. The PduR shall be configured in the same way, having RoutingPathGroups for all locally received and transmitted IPDUs for each channel, excluding the received I-PDU for the Request message forwarded to the J1939Rm.

The BswM must then be configured to switch on and off the aforementioned IPDU groups and PduRRoutingPathGroups depending on the reported NM states, as well as general request handling of the J1939 Request Manager. The following rule shows the

**Listing 3.21: Rule to implement network management according to J1939**

quest handling of the J1939Rm.

using the BswMJ1939Rm action.

} }

}

} }

}

2

46 of 70

}

}

**PduGroupSwitch** { init **true**

**PduGroupSwitch** {

actions of the BswM depending on the NM states. [2](#page-45-0)

**rule** J1939\_nm\_normal\_operation **initially false** {

**actions** J1939NormalOperationActions **on condition** {

enable ArMmExample.EcuC.MyCom.J1939IPDUS

**custom** "J1939Rm\_SetState(J1939RM\_STATE\_ONLINE)" **custom** "Xcp\_SetTransmissionMode(CHANNEL1,XCP\_TX\_ON)"

**if** ( J1939NmState != NM\_STATE\_NORMAL\_OPERATION ) {

PduRoute enable J1939\_RoutingPath

**rule** J1939\_nm\_offline **initially false** {

**actionlist** J1939OfflineActions

PduRoute disable J1939\_RoutingPath

**actions** J1939OfflineActions **on condition** {

disable ArMmExample.EcuC.MyCom.J1939IPDUS

**custom** " J1939Rm\_SetState(J1939RM\_STATE\_OFFLINE)" **custom** "Xcp\_SetTransmissionMode(CHANNEL1,XCP\_TX\_OFF)"

are only used in this listing as they are not supported in the current ARText version.

<span id="page-45-0"></span>It is recommended to use the BswMJ1939Rm action instead of the custom calls. The custom calls

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

— AUTOSAR CONFIDENTIAL —

**actionlist** J1939NormalOperationActions

**if** ( J1939NmState == NM\_STATE\_NORMAL\_OPERATION ) {

<span id="page-46-0"></span>**3.4.4 J1939 diagnostic mode management**

nel, which contains the broadcast messages of this ECU.

**rule** J1939\_broadcast\_management **initially false** {

**actionlist** J1939ActivateBroadcastActions

**actionlist** J1939DeactivateBroadcastActions

**actions** J1939ActivateBroadcastActions **on condition** {

enable ArMmExample.EcuC.MyCom.J1939BroadcastIPDUS

**actions** J1939DeactivateBroadcastActions **on condition** {

disable ArMmExample.EcuC.MyCom.J1939BroadcastIPDUS

**if** ( BswMJ1939DcmBroadcastStatus == NETWORK\_ENABLED) {

cast destination address) of one network.

} **else** {

**PduGroupSwitch** { init **true**

**PduGroupSwitch** {

have to be considered:

<span id="page-46-1"></span>**3.4.5 Pretended Networking**

<span id="page-46-2"></span>**3.4.5.1 Activation of Pretended Networking**

} }

} }

} }

ing.

47 of 70

In addition to address assignment the BswM has also to supervise the sending of broadcast messages in a J1939 environment. Each IPDU group represents the broadcast messages (J1939 PGs with PDU2 format PGN or PDU1 format PGN and broad-

For this purpose it is also expected that COM contains one IPDU group for each chan-

**Listing 3.22: Rule to implement broadcast management according to J1939**

When implementing the Pretended Networking concept, the BswM should be userconfigured to support the mode management requirements. The following subchapters contain recommendations regarding the BswM configuration for Pretended Network-

For the configuration of the activation of Pretended Networking the following aspects

BswM, the request with the lowest ICOM Configuration ID should be used.

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

• The BswM should be configured to arbitrate the Mode Request. If there are different ICOM Mode Requests received during the same arbitration cycle of the

• The BswM should be configured to request FULL\_COM in ComM in order to prevent ComM from deactivating the CAN transceiver when switching to Pretended

• Pretended Networking needs to be supported by the BswM on a per channel basis. For this, the BswM should be configured with separate sets of Request-

• BswM should switch to Pretended Networking if and only if all SWCs affected by activation of Pretended Networking have requested a switch to Pretended Net-

• The configured rules in the BswM should only take action on valid requested ICOM Configuration IDs. Therefore the BSW configurator should setup rules and actions which only react to valid ICOM IDs, such as in the following pseudo code

• BswM should be configured to stop all I-PDU groups for a channel to be switched

• BswM should be configured to request activation of Pretended Networking in

• BswM should be configured to handle a notification from <bus>SM (e.g. CanSm calls Bswm\_CanSm\_CurrentIComConfiguration) if activation of Pretended Networking was successful. This can be performed by means of the ModeRequest-

• The BswM should notify the affected SWCs when an ICOM configuration has been changed. In order to ensure this, the BswM should be configured to perform

• Errors in case of failures in changing the ICOM configuration should be configured based on a sub state via a BswM action list. The error occured can be accessed by evaluation of the BswMModeRequestSource "BswMCanSMIco-

For the configuration of the deactivation of Pretended Networking the following aspects

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

when Pretended Networking is deactivated for this channel.

• The BswM should be configured to start the I-PDU groups assigned to a channel

Networking (transceiver stays in CANTRCV\_NORMAL).

s/Rules/Actions for each channel.

sample:

working by a ModeRequest for this channel.

if(IcomConfigId == 0) doActionList1; if(IcomConfigId == 1) doActionList2; //ignore all other IcomConfigIds

Source "BswMCanSMIcomIndication".

<span id="page-47-0"></span>**3.4.5.2 Deactivation of Pretended Networking**

<bus>SM by calling <bus>SM\_SetIcomConfiguration.

to Pretended Networking.

mode switch indications.

mIndication".

have to be considered:

• The BswM should be configured to call <bus>SM to deactivate Pretended Net-

• The BswM should be configured to report an error to DEM in case a deactivation

• The BswM should be configured to request new ICOM configurations from

• The BswM should notify the affected SWCs when an ICOM configuration has been changed. In order to ensure this, the BswM should be configured to perform

• Errors in case of failures in changing the ICOM configuration should be configured based on a sub state via a BswM action list. The error occured can be accessed by evaluation of the BswMModeRequestSource "BswMCanSMIco-

The BswM is able to switch the schedule tables LIN channels based on requests from

The SWC requests a LIN schedule table from the BswM in form of an application mode.

In the following, an example for this behavior is shown. At first, a ModeDeclarationGroup is needed which is used by the Application SWCs to request a certain

An enumeration containing the same values is needed for the SenderReceiverIn-

A ModeSwitchInterface is necessary to switch the application mode after the LIN

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

After the successful switch the BswM switches to the requested mode.

schedule to which the LIN channel shall be switched.

working after the I-PDU groups have been started.

of Pretended Networking was not possible.

<bus>SM.

mIndication".

Application SWCs.

Schedule1, Schedule2

Schedule1, Schedule2

schedule table was set.

}

}

}

49 of 70

mode switch indications.

<span id="page-48-0"></span>**3.4.6 LIN Schedule Table Switch**

modeGroup MDG\_LinScheduleTables {

terface between BswM and SWC.

interface modeSwitch LinScheduleMode {

mode MDG\_LinScheduleTables LinScheduleMode

enum ENUM\_LinScheduleTables {

Also a SenderReceiverInterface which uses the previously defined enumeration is needed. It can be used by the application SWC to request a mode that should lead

The following BswM rule switches the schedule table of a LIN channel when the appli-

The following BswM rule switches the application mode to the mode which was previously requested by the application. It is triggered when the LinSM notifies the BswM

And finally the corresponding rules for the LIN schedule table LinSchedule2:

In AUTOSAR release 4.0.3 onwards the DCM is the overall mode manager for all diagnostic use cases. The BswM is responsible to change the state of the other basic

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

interface senderReceiver LinChannel1ScheduleTableRequestPort {

data ENUM\_LinScheduleTables LinScheduleMode

rule LinChannel1Schedule1Request initially false {

rule LinChannel1Schedule1Switched initially false {

rule LinChannel1Schedule2Request initially false {

rule LinChannel2Schedule1Switched initially false {

RteSwitch(LinScheduleMode, LinSchedule2)

if (LinChannel1ScheduleTableRequestPort == Schedule2)

if (LinChannel1ScheduleTableRequestPort == Schedule1)

cation SWC request another application mode.

LinScheduleSwitch(LinSchedule1)

that a LIN schedule table switch occurred.

LinScheduleSwitch(LinSchedule2)

if (LinSM\_CurrentState == Schedule2)

if (LinSM\_CurrentState == LinSchedule1)

RteSwitch(LinScheduleMode, Schedule1)

to a LIN schedule table switch.

}

{

} }

{

} }

{

} }

{

} }

50 of 70

<span id="page-49-0"></span>**3.5 Diagnostics**

software modules accordingly.

<span id="page-50-0"></span>**3.5.1 Diagnostic Session Control**

modeGroup DcmDiagnosticSessionControl {

interface modeSwitch MSIF\_DcmDiagnosticSessionControl {

**request** BswModeNotification DiagnosticSessionControl {

1. prepare the ECU to execute a specific reset.

<span id="page-50-3"></span>2. to explicitly execute this reset.

modeGroup DcmEcuReset{

NONE, HARD, KEYONOFF,

51 of 70

mode DcmDiagnosticSessionControl diagnosticSessionControl

ExtendedDiagnosticSession, SafetySystemDiagnosticSession,

<span id="page-50-2"></span>the current diagnostic session.

**processing** IMMEDIATE

<span id="page-50-1"></span>**3.5.2 ECU Reset**

**initialValue** DefaultSession

shows just an example.

DefaultSession, ProgrammingSession,

AllSessionLevel

}

}

}

to

For session control [SWS\_Dcm\_00777] in SWS\_DiagnosticCommunicationManager [\[6\]](#page-6-5) defines the following ModeDeclarationGroup as providedModeGroup. Note: The mode names and values are derived from the Dcm configuration. This guide

**Listing 3.23: ModeGroup for session control service of the DCM**

The DCM acting as a [mode manager](#page-66-2) can inform other BSW modules about the current mode of the session control service and if needed set the basic software in the corresponding mode. Listing [3.24](#page-50-2) shows the corresponding mode switch interface.

Note that the same interface can also be used to inform the application software about

**Listing 3.24: ModeRequestPort for session control service of the DCM**

In case of ECU Reset, the interaction between DCM and BswM is more complex. The Specification of the Diagnostic Communication Manager [\[6\]](#page-6-5) specifies for this purpose the interface as described in listing [3.25.](#page-50-3) Via this interface the DCM signals the BswM

**Listing 3.25: Mode switch interface for ECU reset diagnostic service**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**source** MSIF\_DcmDiagnosticSessionControl.diagnosticSessionControl

SOFT,

EXECUTE

}

}

} }

}

} }

52 of 70

JUMPTOBOOTLOADER,

JUMPTOSYSSUPPLIERBOOTLOADER ,

mode DcmEcuReset ecureset

the ECU and to to perform the reset.

<span id="page-51-0"></span>**rule** DcmEcuResetHard **initially false** {

**actionlist** DcmEcuResetHardActions

**SchMSwitch** EcuMode : ECU\_RESET\_READY

**rule** DcmEcuResetKeyOnOff **initially false** {

**SchMSwitch** EcuMode : ECU\_RESET\_READY

**actionlist** DcmEcuResetKeyOnOffActions

**if** ( DcmEcuResetMode == DcmEcuReset.HARD) {

**actions** DcmEcuResetHardActions **on condition** {

**custom** "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

**if** ( DcmEcuResetMode == DcmEcuReset.KEYONOFF) {

**actions** DcmEcuResetKeyOnOffActions **on condition** {

**custom** "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

interface modeSwitch MSIF\_DcmEcuReset {

[SWS\_Dcm\_00373] states that on reception of a request for UDS Service with the sub functions other than enableRapidPowerShutDown (0x04) or disableRapidPower-ShutDown (0x05), the DCM module shall switch the ModeDeclarationGroupPrototype DcmEcuReset to the received resetType. After the mode switch is requested the DCM

According to [SWS\_Dcm\_00594] on the transmit confirmation (call to Dcm\_TpTxConfirmation) of the positive response, the DCM module shall trigger the mode switch of ModeDeclarationGroupPrototype DcmEcuReset to EXECUTE. By this final mode switch the DCM request the BswM to finally shutdown

Listing [3.26](#page-51-0) depicts how the different reset scenarios specified in the DCM can be configured in the DCM. Note that in the running example of this document the overall EcuMode is used to signal to the DCM that the ECU is ready to be reset. Depending on the diagnostic service the DCM shall wait for this acknowledgment or switch immediately to the EXECUTE mode, which will cause the BswM to invoke EcuM\_GoDown.

**Listing 3.26: Ruleset to implement different reset scenarios**

**custom** "EcuM\_SelectShutdownTarget(ECU\_RESET, ECUM\_RESET\_IO)"

**custom** "EcuM\_SelectShutdownTarget(ECU\_RESET,ECUM\_RESET\_IO)"

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

triggers the start of the positive response message transmission.

}

}

}

}

} }

53 of 70

}

} }

} }

} }

**rule** DcmEcuResetSoft **initially false** {

**actionlist** DcmEcuResetSoftActions

**SchMSwitch** EcuMode : ECU\_RESET\_READY

**SchMSwitch** EcuMode : ECU\_RESET\_READY

**SchMSwitch** EcuMode : ECU\_RESET\_READY

**rule** DcmEcuReset **initially false** {

**actionlist** DcmEcuResetActions

**custom** "EcuM\_GoDown(MODULE\_ID)"

<span id="page-52-0"></span>**3.5.3 Rapid Power Shutdown**

**actions** DcmEcuResetActions **on condition** {

**if** ( DcmEcuResetMode == DcmEcuReset.SOFT) {

**actions** DcmEcuResetSoftActions **on condition** {

**rule** DcmEcuResetBootLoader **initially false** {

**actionlist** DcmEcuResetBootLoaderActions

**actions** DcmEcuResetBootLoaderActions **on condition** {

**custom** "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

**rule** DcmEcuResetSupplierBootloader **initially false** {

**actionlist** DcmEcuResetSupplierBootloaderActions

**custom** "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

**if** ( DcmEcuResetMode == DcmEcuReset.EXECUTE ) {

**actions** DcmEcuResetSupplierBootloaderActions **on condition** {

**custom** "EcuM\_SelectShutdownTarget(ECU\_RESET, ECUM\_RESET\_MCU)"

**custom** "EcuM\_SelectBootTarget(ECUM\_BOOT\_TARGET\_SYS\_BOOTLOADER)"

On reception of a request for UDS Service with the sub functions enableRapidPower-Shutdown (0x04) or disableRapidPowerShutdown (0x05), the DCM module triggers the

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**custom** "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

**if** ( DcmEcuResetMode == DcmEcuReset.JUMPTOBOOTLOADER) {

**custom** "EcuM\_SelectShutdownTarget(ECU\_RESET, ECUM\_RESET\_MCU)"

**custom** "EcuM\_SelectShutdownTarget(ECU\_RESET, ECUM\_RESET\_MCU)"

**custom** "EcuM\_SelectBootTarget(ECUM\_BOOT\_TARGET\_OEM\_BOOTLOADER)"

**if** ( DcmEcuResetMode == DcmEcuReset.JUMPTOSYSSUPPLIERBOOTLOADER ) {

mode switch of ModeDeclarationGroupPrototype DcmRapidPowerShutDown

In most use cases this is information is interpreted by the application to reduce overrun times. Nevertheless it also can be provided to the BswM (listing [3.27\)](#page-53-1) if different

**Listing 3.27: Mode switch interface for rapid power shutdown**

If the DCM reports to the BswM that a specified communication control mode is entered, the BswM has to enable resp. disable the corresponding IPDU groups as shown

**Listing 3.28: Ruleset for diagnostic communication control**

ENABLE\_RAPIDPOWERSHUTDOWN or DISABLE\_RAPIDPOWERSHUTDOWN.

<span id="page-53-1"></span>shutdown sequences shall be realized by the BswM.

interface modeSwitch MSIF\_RapidPowerShutdown { mode DcmRapidPowerShutDown powerShutDown

<span id="page-53-0"></span>**3.5.4 Communciation Control diagnostic service**

enable ArMmExample.EcuC.MyCom.CAN1IPDUS

enable ArMmExample.EcuC.MyCom.CAN1RXIPDUS disable ArMmExample.EcuC.MyCom.CAN1TXIPDUS

**rule** communicationcontrol1 **initially false on condition** {

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_TX\_NORM )

**actionlist** communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NORM

**actions** communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NORM **on trigger** {

//----------------------------------------------------------------

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM )

**actionlist** communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM

**actions** communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM **on trigger** {

//----------------------------------------------------------------

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**rule** communicationcontrol2 **initially false on condition** {

modeGroup DcmRapidPowerShutDown { ENABLE\_RAPIDPOWERSHUTDOWN, DISABLE\_RAPIDPOWERSHUTDOWN

}

}

<span id="page-53-2"></span>in listing [3.28.](#page-53-2)

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

{

} }

} }

{

} }

} }

**rule** communicationcontrol3 **initially false on condition** {

enable ArMmExample.EcuC.MyCom.CAN1TXIPDUS disable ArMmExample.EcuC.MyCom.CAN1RXIPDUS

disable ArMmExample.EcuC.MyCom.CAN1IPDUS

enable ArMmExample.EcuC.MyCom.CAN1NMIPDUS

enable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS disable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS

{

} }

} }

{

} }

} }

{

} }

} }

{

} }

}

55 of 70

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM )

**actionlist** communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM

**actions** communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM **on trigger** {

//----------------------------------------------------------------

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_TX\_NORMAL )

**actionlist** communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NORMAL

**actions** communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NORMAL **on trigger** {

//----------------------------------------------------------------

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_TX\_NM )

**rule** communicationcontrol6 **initially false on condition** {

**actionlist** communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NM

**actions** communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NM **on trigger** {

**rule** communicationcontrol7 **initially false on condition** {

//----------------------------------------------------------------

**actionlist** communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NM

**actions** communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NM **on trigger** {

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_DISABLE\_TX\_NM )

**rule** communicationcontrol5 **initially false on condition** {

//----------------------------------------------------------------

**actionlist** communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NM

**actions** communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NM **on trigger** {

//----------------------------------------------------------------

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_TX\_NM )

**rule** communicationcontrol9 **initially false on condition** {

**actionlist** communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NM

**actions** communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NM **on trigger** {

//----------------------------------------------------------------

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_TX\_NORM\_NM )

**actionlist** communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NORM\_NM

**actions** communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NORM\_NM **on trigger** {

//----------------------------------------------------------------

**rule** communicationcontrol11 **initially false on condition** {

enable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.MyCom.

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM\_NM )

**actionlist** communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM\_NM

**actions** communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM\_NM **on trigger** {

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**rule** communicationcontrol10 **initially false on condition** {

disable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.MyCom.

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_ENABLE\_TX\_NM )

**rule** communicationcontrol8 **initially false on condition** {

enable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS disable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS

}

{

} }

} }

{

} }

} }

{

} }

} }

{

} }

56 of 70

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

**PduGroupSwitch** { init **true**

**PduGroupSwitch** {

CAN1NMTXIPDUS

CAN1NMTXIPDUS

enable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.MyCom.

disable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS, ArMmExample.EcuC.MyCom.

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM\_NM )

**actionlist** communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM\_NM

**actions** communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM\_NM **on trigger** {

enable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS, ArMmExample.EcuC.MyCom.

disable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.MyCom.

//----------------------------------------------------------------

//----------------------------------------------------------------

**actionlist** communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NORM\_NM

**actions** communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NORM\_NM **on trigger** {

//----------------------------------------------------------------

disable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS,ArMmExample.EcuC.MyCom. CAN1TXIPDUS, ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.

**Listing 3.29: Mode switch interface for Control of DTC setting**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**if** (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_TX\_NORM\_NM )

**rule** communicationcontrol13 **initially false on condition** {

**rule** communicationcontrol12 **initially false on condition** {

init **true**

} }

{

} }

} }

{

} }

} }

}

}

57 of 70

CAN1RXIPDUS

CAN1TXIPDUS

**PduGroupSwitch** { init **true**

CAN1TXIPDUS

CAN1RXIPDUS

**PduGroupSwitch** { init **true**

MyCom.CAN1RXIPDUS

<span id="page-56-0"></span>**3.5.5 Control DTC Setting**

ENABLEDTCSETTING, DISABLEDTCSETTING

modeGroup DcmControlDTCSetting {

interface modeSwitch MSIF\_DcmControlDtcSetting {

mode DcmControlDTCSetting dtcSetting

The Dcm will switch the current status of the Roe per configured Roe Event via a mode switch of ModeDeclarationGroupPrototype DcmResponseOnEvent\_<RoeEventID> switching the mode to EVENT\_STARTED, EVENT\_STOPPED and EVENT\_CLEARED. The information is necessary mainly for applications that need to interact with the Dcm

**Listing 3.30: Mode switch interface for Roe Status**

This chapter describes configuration and integration guidelines related to BswM usage

The BswM mainly interacts with the state managers of the functional clusters, e.g. with the ComM, and should therefore be locally available on the same partition in order to

Therefore, the BswM can be distributed over multiple partitions containing BSW modules. These independent BswMs have partition specific configuration sets. The synchronization of the different partition local BswM instances can be accomplished by normal mode-communication (mode request, mode switch) between BswM service

If a partition of the ECU contains BSW modules running inside the partition, the parti-

A partition local BswM is responsible for the complete initialization of the BSW Modules within its partition. As the initialization sequence largely depends on the distribution of the modules in different partitions, this has a big impact on the configuration of all

Each partition local BswM has the job of coordinating the initialization of the BSW

Each instance of the BswM will then take care of the correct initialization and deinitialization of the partition local BSW modules, so that the following scenarios can be

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

<span id="page-57-0"></span>**3.5.6 Roe Status**

EVENT\_STARTED, EVENT\_STOPPED, EVENT\_CLEARED

in multi partition ECUs.

components.

realized:

58 of 70

partition local BswMs.

}

}

if the events shall be triggered from external.

ModeGroup DcmResponseOnEvent\_<RoeEventID> {

interface modeSwitch MSIF\_DcmResponseOnEvent{

limit inter-core communication as much as possible.

tion would also have a partition local BswM.

modules which are running in its partition.

<span id="page-57-1"></span>**3.6 BswM to BswM interaction on multicore ECUs**

mode DcmResponseOnEvent currentMode

Startup up: After startup of the OS, each EcuM will hand over control to the partition local BswM, which then takes care of the initialization of the other partition local BSW Modules. Afterwards, the partition local BswM signals the readiness of the partition to the other BswM instances running in other partitions. This signalling is done using

Shutdown: The partition local BswM determines via its ModeRequestSources, whether it can be shut down or not. If this is the case, it signals its current state to the other BswM instances running in other partitions. This signalling is done using normal modecommunication between the BswM service components. The BswM placed inside the partition of the Master EcuM can then decide on this information whether it initiates a

Deinitialization: The BswM (on the partition where the Master EcuM is running inside) can signal the other BswMs that it wants to shutdown the ECU. This signalling is done using normal mode-communication between the BswM service components. The other BwsMs can then deinitialize the modules running inside their partition in order to enable

Restart of a partition: If a partition is restarted, the local BswM signals to the other BswM instances that it is in a restart mode. This signalling is done using normal modecommunication between the BswM service components. Then, the other BswMs can determine if local applications need to be informed or potentially restarted, and how to

The BswM does not implement mechanisms to prevent the execution of actions which affect modules residing on another partition. The configurator of the BswM needs to be aware of this during the configuration of BswM actions. Generally, the BswM can safely execute actions which affect its own partition, but special consideration on the part of the configurator must be given when configuring a BswM action which affects another partition. When configuring a cross-partition action, care must be taken to ensure that the cross-partition action (in implementation, a function call to another partition) can be executed safely and without endangering system performance or stability. If necessary, the implementor of a function needs to state limitations with respect to its usage(e.g. 'not prepared to be called cross-partition with memory protection enabled'). Among other things, the following issues need to be considered on the part of the configurator of cross-partition actions: memory protection, stopping/restarting of partitions, and

proper preparation of the callee's (i.e. the recipient of the action) partition.

If the BswM is integrated in a multi-partition ECU, mode requests and/or mode indications could possibly be sent across partition boundaries to the BswM. In the case of

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

<span id="page-58-1"></span>**3.8 Inter-partition Requests/Indications**

normal mode-communication between the BswM service components.

shutdown of the ECU.

a clean shutdown.

59 of 70

synchronize them to the newly started partition.

<span id="page-58-0"></span>**3.7 Inter-partition Actions**

a mode request/indication which crosses a partition via the Rte (e.g. BswMSwcModeRequest), the configurator does not need to take special considerations regarding system stability or data consistency, the Rte handles the communication of this type of cross-partition mode request/indication. However, if the cross-partition mode request/indication comes directly from a BSW module (e.g. BswMComMIndication) or from a generic source (e.g. BswMGenericRequest), the configurator must take special

1. When the configurator uses memory protection, memory sections which are involved in cross-partition mode requests/indications (e.g. BswM-internal status

2. Cross-partition Mode requests/indications which are configured with IMMEDIATE processing may also trigger an immediately executed actionlist. The resultant actions will be executed in the context of the caller (e.g. a BSW module in another partition). For these IMMEDIATE cross-partition mode requests/indication, the same issues as in chapter "Inter-partition Actions" also need to be considered.

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

flags) need to be configured to allow such cross-partition access.

considerations, for example:

SWC 2

EcuM Mode

<span id="page-60-0"></span>**4 Backward Compatibility**

SWC 1 EcuM User

> State Machine

plication software will only notice changes during the UP phase.

EcuM\_StateRequest

state machine.

61 of 70

<span id="page-60-1"></span>RUN Request Protocol

This chapter describes a setup to reuse software components (legacy SWCs), which are designed to work with the "ECU State Manager (EcuM) with fixed state machine" [\[1\]](#page-6-0). This means that a setup based on EcuM with flexible state machines and the BswM is described described which emulates the behavior of the EcuM with a fixed

An overview of the architectural solution is shown in Figure [4.1.](#page-60-1) To reuse software components (legacy SWCs), which are designed to work with the "ECU State Manager with fixed state machine" the option "ECU Mode Handling" has to be activated. A so

EcuM BswM

Rte\_Switch\_currentMode

BswM\_EcuM\_RequestedState

EcuM\_SetState

**Figure 4.1: Default States in EcuM Flex make it possible to reuse legacy SWCs**

Figure [4.2](#page-61-0) depicts the behavioral aspects of the proposal. The small boxes represent the states of fixed EcuM. The green boxes mark the phases of the EcuM flexible. Ap-

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

RTE

called Compatibility SWC is not necessary to realize this behavior.

<span id="page-61-0"></span>**Figure 4.2: Mapping: Phases of fixed EcuM to flexible EcuM**

The result is that all states of the fixed EcuM in the UP phase have to be emulated using the BswM and the software component introduced for this scenario. This software component has to map modes reported by the BswM to modes defined in the interface

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

of the EcuM with fixed statemachine.

<span id="page-62-0"></span>**4.1 Example for BswM Configuration**

<span id="page-62-2"></span>The changed BswM rules can be seen in Listing [4.1.](#page-62-2)

**if** ( EcuMode == MDG\_EcuMode.ECU\_STARTUP\_ONE ) {

to realize this behavior by BswM rules.

**rule** InitBlockII **initially false** {

**custom** "Port\_Init(null)" **custom** "Dio\_Init(null)" **custom** "Adc\_Init(null)" **custom** "Spi\_Init(null)" **custom** "Eep\_Init(null)" **custom** "Fls\_Init(null)" **custom** "NvM\_Init(null)"

**custom** "NvM\_ReadAll()"

ECU\_STARTUP\_TWO) {

**actionlist** InitBlockIITrueActions

**actions** InitBlockIITrueActions **on condition** {

**custom** "EcuM\_SetState(ECU\_STARTUP\_TWO)"

**rule** NvMReadAllFinished **initially false** {

**custom** "CanTrcv\_Init(null)" **custom** "Can\_Init(null)" **custom** "CanIf\_Init(null)" **custom** "CanSM\_Init(null)" **custom** "CanTp\_Init(null)" **custom** "Lin\_Init(null)" **custom** "LinIf\_Init(null)"

**actionlist** NvMReadAllFinishedTrueActions

**actions** NvMReadAllFinishedTrueActions **on condition** {

<span id="page-62-1"></span>**4.1.1 Startup**

} }

}

} }

63 of 70

EcuM are omitted by BswM.

The system designer has to make sure that all pre- and post-conditions are met when setting a state of the ECU State Manager. As the EcuM shall remain flexible, there is no validation of the sequence the states are switched by BswM. When the sequence of states shall be compatible to the sequence of EcuMFixed, the system designer has

During startup phase the same BSW modules shall be initialized as the fixed EcuM does. This is implemented via BswM rules which are executed after initialization of EcuM and initialize these modules. The modules which are already initialized by flexible

**Listing 4.1: BswM configuration for fixed EcuM compatible startup**

**if** ( NvMReadAllJobMode != NVM\_REQ\_PENDING && EcuMode == MDG\_EcuMode.

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**custom** "LinSM\_Init(null)" **custom** "LinTp\_Init(null)" **custom** "FrTrcv\_Init(null)" **custom** "Fr\_Init(null)" **custom** "FrIf\_Init(null)" **custom** "FrSM\_Init(null)" **custom** "FrTp\_Init(null)" **custom** "PduR\_Init(null)" **custom** "CANNM\_Init(null)" **custom** "FrNM\_Init(null)" **custom** "NmIf\_Init(null)" **custom** "IpduM\_Init(null)" **custom** "COM\_Init(null)" **custom** "DCM\_Init(null)" **custom** "StartRte()" **custom** "ComM\_Init(null)" **custom** "DEM\_Init(null)" **custom** "FIM\_Init(null)"

**custom** "EcuM\_SetState(ECU\_RUN)"

<span id="page-63-1"></span>it would happen with a fixed EcuM.

**ComMAllowCom** MyComM.CanNet1 **false**

**rule** GoBackToRun **initially false** {

**actionlist** GoBackToRunActions

**rule** PrepShutdown **initially false** {

**actions** GoBackToRunActions **on condition** { **custom** "EcuM\_SetState(ECU\_APP\_RUN)"

**custom** "EcuM\_SetState(ECU\_APP\_POST\_RUN)"

**if** ( EcuMode == MDG\_EcuMode.ECU\_APP\_POST\_RUN) {

For that shutdown mechanism the BswM configuration of Listing [4.2](#page-63-1) is responsible. The listed rules coordinate the post-run phase, deinitialize the modules and put the ECU into shut down or sleep. These rules execute the same callouts *EcuM\_On<Mode>()* as

**Listing 4.2: BswM configuration for fixed EcuM compatible shutdown**

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**rule** checkEcuMCompatibilityModeRequest **initially false** {

**actionlist** checkEcuMCompatibilityModeRequestActions

**actions** checkEcuMCompatibilityModeRequestActions **on condition** {

**if** ( EcuMode == MDG\_EcuMode.ECU\_APP\_RUN) {

}

} }

}

} }

}

64 of 70

<span id="page-63-0"></span>**4.1.2 Shutdown**

**if** ( ComM\_Mode\_Channel1 == COMM\_NO\_COM\_REQUEST\_PENDING && EcuMode ==

**if** ( ComM\_Mode\_Channel1 == COMM\_NO\_COM\_REQUEST\_PENDING && EcuMode ==

**if** ( ComM\_Mode\_Channel1 == COMM\_NO\_COM\_REQUEST\_PENDING && EcuMode ==

**if** ( NvMWriteAllJobMode != NVM\_REQ\_PENDING && EcuMode == MDG\_EcuMode.

**if** ( NvMWriteAllJobMode == NVM\_BLK\_OK && EcuMode == MDG\_EcuMode.

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

MDG\_EcuMode.ECU\_APP\_POST\_RUN) { **actionlist** PrepShutdownActions

**actions** PrepShutdownActions **on condition** {

**custom** "EcuM\_SetState(ECU\_GO\_SLEEP)" **custom** "EcuM\_SetState(ECU\_GO\_OFF\_ONE)"

**custom** "Dem\_Shutdown(null)"

**rule** GoSleep **initially false** {

**custom** "NvM\_WriteAll()"

**rule** GoOff **initially false** {

**custom** "Rte\_stop(null)" **custom** "ComM\_DeInit(null)"

**custom** "NvM\_WriteAll()"

**custom** "EcuM\_GoHalt()"

ECU\_GO\_OFF\_TWO) {

**rule** GoOff2 **initially false** {

**actionlist** GoOff2Actions

ECU\_SLEEP)

MDG\_EcuMode.ECU\_GO\_SLEEP) { **actionlist** GoSleepActions

**actions** GoSleepActions **on condition** {

MDG\_EcuMode.ECU\_GO\_OFF\_ONE) { **actionlist** GoOffActions

**actions** GoOffActions **on condition** {

**custom** "EcuM\_SetState(ECU\_GO\_OFF\_TWO)"

**rule** GoSleepNvMWriteAllFinished **initially false** {

**actionlist** GoSleepNvMWriteAllFinishedActions

**actions** GoSleepNvMWriteAllFinishedActions **on condition** {

**custom** "EcuM\_SetState(ECU\_STARTUP\_TWO)"

} }

}

} }

}

} }

}

{

} }

}

}

}

}

**actions** GoOff2Actions **on condition** {

The functionality for correct wakeup from sleep mode has to be fully configured in the BswM. But as it does not need any adjustments for backward compatibility, there are

— AUTOSAR CONFIDENTIAL —

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

**custom** "EcuM\_GoDown()"

no modifications to be done.

<span id="page-65-0"></span>**4.1.3 Wakeup**

<span id="page-66-0"></span>**5 Acronyms and abbreviations**

**Term Description**

All technical terms used throughout this document – except the ones listed here – can be found in the official AUTOSAR glossary [\[7\]](#page-6-6) or the Software Component Template

whole vehicle

AUTOSAR Methodology.

eSwitchInterface.

mode request interface A AUTOSAR SenderReceiverInterfaces, which carries the

type. See also section [2.](#page-8-0)

Manager. See also section [2.2.](#page-10-0)

face is called a mode request.

— AUTOSAR CONFIDENTIAL —

standardized.

requested mode in a VariableDataPrototype..

A Mode is a certain set of states of the various state machines (not only of the ECU State Manager) that are running in the vehicle and are relevant to a particular entity, an application or the

States are internal to their respective BSW component and thus not visible to the application. So they are only used by the BSW's internal state machine. The States inside the ECU State Man-

A logical or temporal assembly of ECU Manager's actions and events, e.g. STARTUP, UP, SHUTDOWN, SLEEP, etc. Phases can consist of Sub-Phases which are often called Sequences if they above all exist to group sequences of executed actions into logical units. Phases in this context are not the phases of the

The port for receiving (or sending) a mode switch notification. For this purpose, a mode switch portis typed by a Mod-

An AUTOSAR SW-C or AUTOSAR Basic Software Module that depends on modes by ModeDisablingDependency, SwcModeSwitchEvent, BswModeSwitchEvent, or simply by reading the current state of a mode is called a [mode user](#page-66-5). A mode user is defined by having a require mode switch port or a requiredModeGroup ModeDeclarationGroupProto-

Entering and leaving modes is initiated by a mode manager. A mode manager is defined by having a provide [mode switch](#page-66-4) [port](#page-66-4) or a providedModeGroup ModeDeclarationGroup-Prototype. A mode manager might be either an [appli](#page-66-6)[cation mode manager](#page-66-6) or a Basic Software Module that provides a service including mode switches, like the ECU State

An application mode manager is a AUTOSAR softwarecomponent that provides the service of switching modes. The modes of a [application mode manager](#page-66-6) do not have to be

The communication of a mode request from the [mode user](#page-66-5) to the [mode manager](#page-66-2) using either the SenderReceiverInter-

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

ager build the phases and therefore handle the modes.

<span id="page-66-1"></span>**5.1 Technical Terms**

Specification [\[2\]](#page-6-1).

mode

state

phase

<span id="page-66-4"></span>mode switch port

<span id="page-66-5"></span>mode user

<span id="page-66-2"></span>mode manager

<span id="page-66-3"></span>mode request

67 of 70

<span id="page-66-6"></span>application mode manager

The communication of a mode switch from the [mode manager](#page-66-2) to the [mode user](#page-66-5) using either the ModeSwitchInterface or providedModeGroup and requiredModeGroup ModeDeclarationGroupPrototype is called mode switch noti-

The instances of mode machines or ModeDeclarationGroups are defined by the ModeDeclarationGroupPrototypes of

Since a mode switch is not executed instantaneously, the RTE or Basic Software Scheduler has to maintain it's own states. For each [mode manager](#page-66-2)s ModeDeclarationGroupPrototype, RTE or Basic Software Scheduler has one state machine. This state machine is called [mode machine instance](#page-67-0). For all [mode user](#page-66-5)s of the same [mode manager](#page-66-2)s ModeDeclarationGroupPrototype RTE and Basic Software Scheduler uses the same mode machine instance. See also section

A "common mode machine instance" is a special "mode machine instance" shared by BSW Modules and SW-Cs: The RTE Generator creates only one [mode machine instance](#page-67-0) if a ModeDeclarationGroupPrototype instantiated in a port of a softwarecomponent is synchronized synchronizedModeGroup of a

An RTEEvent and BswEvent that starts a RunnableEntity respectively a Basic Software Schedulable Entity can contain a disabledMode or disabledInMode association which references a ModeDeclaration. This association is

A mode disabling dependent RunnableEntity or a Basic Software Schedulable Entity is triggered by an RTEEvent respectively a BswEvent with a ModeDisablingDependency. RTE and Basic Software Scheduler prevent the start of those RunnableEntity or Basic Software Schedulable Entity by the RTEEvent / BswEvent, when the corresponding [mode disabling](#page-67-1) is active. See also section

When a 'mode disabling' is active, RTE and Basic Software Scheduler disables the start of [mode disabling depen](#page-67-2)[dent ExecutableEntity](#page-67-2)s. The 'mode disabling' is active during the mode that is referenced in the mode disabling dependency and during the transitions that enter and leave this mode.

A Runnable Entity or a Basic Software Schedulable Entity that is triggered by a SwcModeSwitchEvent respectively a BswModeSwitchEvent with ModeActivationKind 'entry' is triggered on entering the mode. It is called OnEntry

A RunnableEntity or a Basic Software Schedulable Entity that is triggered by a SwcModeSwitchEvent respectively a BswModeSwitchEvent with ModeActivationKind 'exit' is triggered on exiting the mode. It is called OnExit Exe-

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

ExecutableEntity. See also section [2.2.](#page-10-0)

cutableEntity. See also section [2.2.](#page-10-0)

— AUTOSAR CONFIDENTIAL —

called ModeDisablingDependency in this document.

fication.

[2.2.](#page-10-0)

[2.2.](#page-10-0)

See also section [2.2.](#page-10-0)

the [mode manager](#page-66-2)

mode switch notification

<span id="page-67-0"></span>mode machine instance

common mode machine in-

Mode Disabling Dependency

<span id="page-67-2"></span>mode disabling dependent Exe-

stance

cutableEntity

<span id="page-67-1"></span>mode disabling

OnEntry ExecutableEntity

OnExit ExecutableEntity

A RunnableEntity or a Basic Software Schedulable Entity that is triggered by a SwcModeSwitchEvent respectively a BswModeSwitchEvent with ModeActivationKind 'transition' is triggered on a transition between the two specified modes. It is called OnTransition ExecutableEntity. See

A RunnableEntity or a Basic Software Schedulable Entity that is triggered by a SwcModeSwitchedAckEvent respectively a BswModeSwitchedAckEvent connected to the [mode manager](#page-66-2)'s ModeDeclarationGroupPrototype. It is called mode switch acknowledge ExecutableEntity.

A server that is triggered by an OperationInvokedEvent. It has a mixed behavior between a runnable and a function call. In certain situations, RTE can implement the client server commu-

The activation of a runnable is linked to the RTEEvent that leads to the execution of the runnable. It is defined as the incident that

E.g., for a timing event, the corresponding runnable is activated, when the timer expires, and for a data received event, the runnable is activated when the data is received by the RTE.

The activation of a Basic Software Schedulable Entity is defined as the activation of the task that contains the Basic Software Schedulable Entity and eventually includes setting a flag that tells the glue code in the task which Basic Software Schedulable Entity is to be executed.

A Basic Software Schedulable Entity is started by the calling the C-function that implements the Basic Software

A Trigger Source administrate the particular Trigger and informs the RTE or Basic Software Scheduler if the Trigger is raised. A Trigger Source has dedicated provide [trigger port](#page-68-0)s or / and releasedTrigger Triggers to

A Trigger Sink relies on the activation of Runnable Entities or Basic Software Schedulable Entities if a particular Trigger is raised. A Trigger Sink has a dedicated require [trigger port](#page-68-0)s or / and requiredTrigger Triggers

A Runnable Entity or a Basic Software Schedulable Entity that is triggered at least by one ExternalTriggerOccurredEvent / BswExternalTriggerOccurredEvent or InternalTriggerOccurredEvent / BswInternalTriggerOccurredEvent. In particular cases, the Trigger Event Communication or the Inter Runnable Triggering is implemented by RTE or Basic Software Scheduler as a direct function call of the triggered ExecutableEntity by the

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

also section [2.2.](#page-10-0)

See also section [2.2.](#page-10-0)

nication as a simple function call.

is referred to by the RTEEvent.

Runnable start A runnable is started by the calling the C-function that imple-

ments the runnable from within a started task.

communicate to the [Trigger Sink](#page-68-1)s.

to communicate to the [Trigger Source](#page-68-2)s.

<span id="page-68-0"></span>Trigger port A PortPrototype which is typed by an TriggerInterface

triggering ExecutableEntity.

— AUTOSAR CONFIDENTIAL —

Schedulable Entity from within a started task.

OnTransition ExecutableEntity

mode switch acknowledge Exe-

Basic Software Schedulable En-

Basic Software Schedulable En-

cutableEntity

server runnable

runnable activation

tity activation

tity start

<span id="page-68-2"></span>Trigger Source

<span id="page-68-1"></span>Trigger Sink

69 of 70

triggered ExecutableEntity

A Runnable Entity that is triggered at least by one ExternalTriggerOccurredEvent or InternalTriggerOccurredEvent. In particular cases, the Trigger Event Communication or the Inter Runnable Triggering is implemented by RTE as a direct function call of the triggered runnable

A Basic Software Schedulable Entity that is triggered at least by one BswExternalTriggerOccurredEvent or BswInternalTriggerOccurredEvent. In particular cases, the Trigger Event Communication or the Inter Basic Software Schedulable Entity Triggering is implemented by Basic Software Scheduler as a direct function call of the triggered ExecutableEntity by the trigger-

An execution-instance of a ExecutableEntity is one instance or call context of an ExecutableEntity with respect to con-

The communication within one ECU but between different partitions, represented by different OS applications, is called [inter](#page-69-1)[partition](#page-69-1) communication in this document. It typically involves the use of OS mechanisms like IOC or trusted function calls. The partitions can be located on different cores or use different mem-

The communication within one partition of one ECU is called [intra-partition](#page-69-2) communication. In this case, RTE can make

The communication within one ECU is called [intra-ECU](#page-69-3) communication in this document. It is a super set of [inter](#page-69-1)[partition](#page-69-1) communication and [intra-partition](#page-69-2) communi-

Document ID 440: AUTOSAR\_EXP\_ModeManagementGuide

use of internal buffers and queues for communication.

by the triggering runnable.

ing ExecutableEntity.

<span id="page-69-0"></span>inter-ECU communication The communication between ECUs, typically using COM is called

ory sections of the ECU.

— AUTOSAR CONFIDENTIAL —

cation.

[inter-ECU](#page-69-0)communication in this document.

current execution.

triggered runnable

Schedulable Entity

execution-instance

triggered Basic Software

<span id="page-69-1"></span>inter-partition communication

<span id="page-69-2"></span>intra-partition communication

<span id="page-69-3"></span>intra-ECU communication