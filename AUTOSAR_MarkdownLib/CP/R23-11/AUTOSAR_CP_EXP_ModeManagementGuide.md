**Document Title** Guide to Mode Management

**Document Change History**

• Service Discovery Control for

• Provide Interface to Ecu Mode Handling

• Added explanatory content for rework of PNC related ComM and NM handling

• Added chapter on PduR routing path

• Concept "EthernetWakeUpOnDataLine"

• Updated PPorts, ProvidedModeDeclarationGroupPrototypes and Configurable

• Changed Document Status from Final to

ModeSwitchPorts section

• No content changes

• EcuMFixed removed

• Clarified rules of initialization

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

Application Software

via BswM

• Editorial Changes

group switching

• Editorial Changes

incorporated

published

5

1 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

**Document Identification No** 440

• Explanation of multicore BswM

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Description of wakeup handling on

• Description of inter-partition mode

• Clarified LIN Schedule Table Switching

• Extended diagnostic related mode

• Fixed inconsistencies with BswM

• Added section about Pretended

• Changes regarding J1939 Network

• Introduction of J1939 Diagnostic Mode

interaction

multiple cores

communication

"EcuMFixedMC"

management

Networking

Management

Management

• Initial release

2 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

• Incorporation of Concept

• Clarified Wakeup Handling

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1

2011-12-22 4.0.3

3 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Overall mechanisms and concepts](#page-8-0) 9

[3 Configuration of the Basic Software Modemanager](#page-16-0) 17

[3.1 Process how to configure and integrate a BswM](#page-16-1) . . . . . . . . . . . . . . 17 [3.2 Semantics of BswM Configuration: Interfaces and behavioral aspects](#page-17-0) . . 18 [3.2.1 Interface of the BswM](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [3.2.1.1 Mode Requests](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . 18 [3.2.1.2 Available Actions](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [3.2.2 Definition of the interface in pseudo code](#page-19-0) . . . . . . . . . . . . 20 [3.2.2.1 Mode switch and mode request interfaces](#page-19-1) . . . . . . . 20

[3.2.2.2 ModeRequestPorts defined by the standardized in-](#page-21-0)

5 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

[3.2.2.3 Configurable ModeRequestPorts](#page-28-0) . . . . . . . . . . . . 29 [3.2.2.4 Configurable ModeSwitchPorts](#page-29-0) . . . . . . . . . . . . . 30 [3.2.3 Configuration of the BswM behavior](#page-29-1) . . . . . . . . . . . . . . . 30 [3.3 ECU state management](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.3.1 ECU Mode Handling](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.3.1.1 Startup](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [3.3.1.2 Running](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [3.3.1.3 Shutdown and Sleep](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [3.3.2 Default States Of Ecu Mode Handling](#page-33-1) . . . . . . . . . . . . . . 34 [3.3.2.1 Example for BswM Configuration](#page-36-0) . . . . . . . . . . . . 37 [3.3.3 Startup](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [3.3.4 Run](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [3.3.5 Shutdown](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [3.3.6 Sleep](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [3.3.7 Wakeup](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [3.3.8 Reset of partitions](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [3.4 Communication Management](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . 44 [3.4.1 Startup and Shutdown](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [3.4.2 Partial Network Cluster](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . 45

[terface of the BswM](#page-21-0) . . . . . . . . . . . . . . . . . . . 22

[1.1 Further Work](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Declaration of modes](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Mode managers and mode users](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . 10 [2.3 Modes in the RTE](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.4 Modes in the Basic Software Scheduler](#page-11-0) . . . . . . . . . . . . . . . . . . 12 [2.5 Communication of modes](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.5.1 Mode switch](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.5.2 Mode request](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.5.3 Conformance of mode switches and mode requests](#page-13-0) . . . . . . 14 [2.5.4 Mode proxies](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.5.5 Mode communication on multi core ECUs](#page-14-0) . . . . . . . . . . . . 15

**Contents**

[3.4.2.1 Aggregation of internal and external Partial Network](#page-45-0)

[3.4.9 PduR routing path group switching](#page-60-0) . . . . . . . . . . . . . . . . 61 [3.4.10 Service Discovery Control](#page-63-0) . . . . . . . . . . . . . . . . . . . . . 64 [3.5 Diagnostics](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [3.5.1 Diagnostic Session Control](#page-67-0) . . . . . . . . . . . . . . . . . . . . 68 [3.5.2 ECU Reset](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [3.5.3 Rapid Power Shutdown](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [3.5.4 Communciation Control diagnostic service](#page-70-0) . . . . . . . . . . . 71 [3.5.5 Control DTC Setting](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . 74 [3.5.6 Roe Status](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [3.6 BswM to BswM interaction on multicore ECUs](#page-74-1) . . . . . . . . . . . . . . . 75 [3.7 Inter-partition Actions](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [3.8 Inter-partition Requests/Indications](#page-75-1) . . . . . . . . . . . . . . . . . . . . . 76

[4 Acronyms and abbreviations](#page-77-0) 78

6 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

[4.1 Technical Terms](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78

[3.4.2.2 Aggregation of external Partial Network Cluster](#page-46-0) . . . . 47 [3.4.2.3 Synchronized PNC shutdown](#page-46-1) . . . . . . . . . . . . . . 47 [3.4.3 Scheduling of main functions](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [3.4.4 I-PDU Group Switching](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . 49 [3.4.4.1 Channel related I-PDU Group Handling](#page-48-1) . . . . . . . . 49 [3.4.4.2 PNC related I-PDU Group Handling](#page-50-0) . . . . . . . . . . 51 [3.4.5 J1939 Networkmanagement](#page-53-0) . . . . . . . . . . . . . . . . . . . 54 [3.4.6 J1939 diagnostic mode management](#page-55-0) . . . . . . . . . . . . . . 56 [3.4.7 LIN Schedule Table Switch](#page-55-1) . . . . . . . . . . . . . . . . . . . . 56 [3.4.8 Ethernet switch port group switching](#page-57-0) . . . . . . . . . . . . . . . 58 [3.4.8.1 Ethernet switch port group switching with wake-up](#page-58-0)

[Cluster](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[request](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 59

**References**

<span id="page-6-1"></span>[2] Meta Model

<span id="page-6-5"></span>[6] Glossary

<span id="page-6-0"></span>[1] Software Component Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_MMOD\_MetaModel

<span id="page-6-2"></span>[3] Basic Software Module Description Template

<span id="page-6-3"></span>[4] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-6-4"></span>[5] Specification of Diagnostic Communication Manager

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_CP\_SWS\_DiagnosticCommunicationManager

7 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

This document is a general introduction to AUTOSAR mode management for the Release 4.0.3 onwards. Its main purpose is to give users as well as developers of AUTOSAR an detailed overview of the different aspects of AUTOSAR mode management based on examples, which are explained in context. The code listings in this

Chapter [2](#page-8-0) explains the basic mode management concepts e.g. modes in general, how mode switches are implemented, roles of mode managers and mode users etc. It secondly gives an introduction to Application Mode management and the dependencies to

The Basic Software Modemanager is the central mode management module in AUTOSAR R4.0. It is configurable to a high degree. How this configuration can be

Due to complexity and broad scope of this topic there are still some uses cases which are not yet described here in full detail. These issues will be enhanced in further

• Communication management for Lin (including schedule table switching)

8 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

document together form the configuration of a sample ECU.

Basic Software Mode management, which are closely related.

<span id="page-7-0"></span>**1 Introduction**

achieved is the topic of chapter [3.](#page-16-0)

<span id="page-7-1"></span>**1.1 Further Work**

• ECUs as Gateways

• DCM Routing path groups

• Communication management for FlexRay

• Communication management for Ethernet

• BSWM configuration for multicore ECUs

releases.

<span id="page-8-0"></span>**2 Overall mechanisms and concepts**

vated.

1

<span id="page-8-1"></span>**2.1 Declaration of modes**

POST\_RUN, SLEEP.

This chapter gives an overview of the concept of modes and a short definition of states in AUTOSAR. Defintions of the terms mode and state can be found in chapter [4.1](#page-77-1) A mode can be seen as the current state of an ECU[1](#page-8-2) wide, global variable, which is maintained by the RTE respectively the Schedule Manager. The possible assignments of a mode are defined in ModeDeclarationGroups, which are defined in the AUTOSAR Software Component Template [\[1\]](#page-6-0). Modes can be used for different purposes. First of all modes are used to synchronize Software Components and Basic Software Modules. Via modes specified triggers can be enabled and disabled, and consequently the activation of ExecutableEntitys can be prevented. Also ExecutableEntitys can be triggered explicitely during a Mode Switch. On the other hand mode switches can explicitly trigger executable entities during transition from one mode to another. For example the RTE can activate an OnEntry ExecutableEntity to initialize a certain resource before entering a specific mode. In this mode the triggers of this ExecutableEntity are activated. If the mode is left the OnExit ExecutableEntity is called, which could execute some cleanup code and the triggers would be deacti-

The Software Component Template [\[1\]](#page-6-0) defines a generic mechanism for describing modes in AUTOSAR. Modes are defined via ModeDeclarations. A ModeDeclaration represents a possible assignment of the current state of a global variable. E.g in ECU state management there may exist the ModeDeclarations STARTUP, RUN,

A ModeDeclarationGroup groups several ModeDeclarations in a similar way as an enumeration groups literals. In the given example this could be the ModeDeclarationGroup ECUMODE. For each ModeDeclarationGroup an InitialMode has to be defined, which is assigned to the variable at startup. Figure [2.1](#page-9-1) shows an excerpt of the AUTOSAR Metamodel [\[2\]](#page-6-1) with the relationships of ModeDeclarations,

9 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

ModeDeclarationGroups and ExecutableEntitys.

<span id="page-8-2"></span>In R4.0 this is limited to a single partition

ARElement AtpBlueprint AtpBlueprintable AtpType

SwComponentType

AtpStructureElement Identifiable

+disabledMode 0..\*

AtpStructureElement Referrable

+exitedMode 0..1

AtpStructureElement ExecutableEntity RunnableEntity

«atpVariation,atpSplitable» +runnable 0..\*

InternalBehavior

ModeDeclaration

ModeSwitchedAckEvent

«instanceRef,atpSplitable»

InternalBehavior and Runnables

+internalBehavior 0..1

«atpVariation,atpSplitable»

SwcInternalBehavior

+startOnEvent 0..1

AbstractEvent AtpStructureElement RTEEvent

«atpVariation,atpSplitable» +event 0..\*

SwcModeSwitchEvent

0..\*

0..1

+enteredMode 0..1

«instanceRef» +mode 0..2 {ordered}

Interface

+providedRequiredInterface

«isOfType»

0..1 {redefines atpType}

+providedInterface

«isOfType»

0..1 {redefines atpType}

AtpBlueprintable AtpPrototype PortPrototype

AbstractProvidedPortPrototype AbstractRequiredPortPrototype

PRPortPrototype

+port 0..\*

ARElement AtpBlueprint AtpBlueprintable AtpType

{redefines atpType}

ModeDeclarationGroupPrototype

0..1

+modeGroup 0..1

ModeSwitchInterface

PortInterface

AtpPrototype

ARElement AtpBlueprint AtpBlueprintable AtpType

«isOfType»

0..1 {redefines atpType}

UploadableDesignElement ModeDeclarationGroup

<span id="page-9-0"></span>**2.2 Mode managers and mode users**

«isOfType» +type

+modeTransition 0..\*

sponding Mode manager.

ModeDeclaration

+modeDeclaration

+initialMode

«atpVariation,atpSplitable»

ModeTransition

<span id="page-9-1"></span>**Figure 2.1: Excerpt of Metamodel regarding Modes**

In mode management there are two parties involved: *Mode managers* and *mode users*. Responsible for switching modes are *Mode managers*, which are the only instances able to change the value of the global variable. A mode manager is either a Software Component, which provides a ModeRequestPort or a *Basic Software Module*, which either provides also a ModeRequestPort in its Software Component Description or a ModeDeclarationGroup in its Basic Software Module Description. Mode users are informed of Mode switches via well-defined mechanisms and have the possibility to read the currently active mode at any time. If a Mode user wants to change into a different mode it can request a Mode switch from the corre-

10 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

Component and Port

«atpVariation,atpSplitable»

PPortPrototype RPortPrototype AtomicSwComponentType

+requiredInterface

basic software mode manager

mode switch port

mode request port

basic software mode user

mode request

mode switch port

<span id="page-10-0"></span>**2.3 Modes in the RTE**

mode switch port

**chineInstance**

modes.

mode request port

the respective ModeDeclarationGroup.

The AUTOSAR Runtime Environment implements the concept of modes. For this purposes it creates for each ModeDeclarationGroupPrototype of an Atomic Software Component a so called ModeMachineInstance. A ModeMachineInstance is a state machine whose states are defined by the ModeDeclarations of

Figure [2.2](#page-10-1) depicts the interaction of ModeDeclarationGroupPrototypes Mode managers and Mode users. Note that the mode switch ports of the mode users are not directly connected to the corresponding PPortPrototypes of the mode managers but instead are connected to the mode machine instances of the RTE. This is

Runtime Environment

port

mode switch port

port mode request

System Services

<span id="page-10-1"></span>**Figure 2.2: The RTE instantiates for each ModeDeclarationGroupPrototype a Modema-**

Previous versions of the Basic Software Modules especially the ECU state manager module have differentiated between ECU states and ECU modes. ECU modes were longer lasting operational ECU states that were visible to applications i.e. starting up, shutting down, going to sleep and waking up. The ECU Manager states were generally continuous sequences of ECU Manager module operations terminated by waiting until external conditions were fulfilled. Startup1, for example, contained all BSW initialization before the OS was started and terminated when the OS returned control to the ECU Manager module. With flexible ECU management the ECU state machine is implemented as general modes under the control of the BSW Mode Manager module. To overcame this terminology problem states are used only internally and are not visible to the application. For interaction with the application the basic software has to use

11 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

important to understand the mechanism of mode switching inside the RTE.

application mode manager application mode user basic software mode user

mode switch port

mode request port

mode machine Instance

<span id="page-11-0"></span>**2.4 Modes in the Basic Software Scheduler**

Software Modules.

agers.

<span id="page-11-2"></span>**2.5.1 Mode switch**

by a Mode Switch Event (see also [\[3\]](#page-6-2)).

<span id="page-11-1"></span>**2.5 Communication of modes**

modes on multi core ECUs is given.

munication between Mode managers and Mode users.

Mode Users and decide which mode he will enter.

eDeclarationGroup. One of these is defined as the initial mode.

The Basic Software Scheduler provides for Basic Software Modules a similar mechanism for mode communication as the RTE provides it for Software Components. If a Basic Software Module provides a ModeDeclarationGroupPrototype as providedModeGroup in its Basic Software Module Description the Basic Software Scheduler instatiates a ModeMachineInstance. Consequently for this Basic Software Module a SchM\_Switch API is provided, which enables this module to initiate a Mode switch. Mode users have to reference the ModeDeclarationGroupPrototype as requiredModeGroup and will get a SchM\_- Mode API to read the mode, which is currently active. Mode requests between Basic Software Modules can be comunicated directly via function calls, as Basic

Another possibility for a Basic Software Module acting as a Mode user to get informed about mode switches, is to register a BSW Module Entry, which is triggered

The Software Component Template differs the following distinctive types of mode com-

• Mode Switch: A Mode Switch is the communication of a current mode transition from one mode to another. Mode Switches are always initiated by Mode Man-

• Mode Request: A Mode Request is the request of a mode user to the Mode Manager to enter a certain mode. Note that it is not guaranteed that the Mode Manager will enter this mode. Moreover he has to arbitrate all requests from the

Furthermore, the concept of Mode Proxies and information about communication of

As every other communication between Software Components or between Software Components and Basic Software Modules, Modes are communicated via PortPrototypes. Each PortPrototype has to be typed by a PortInterface. In case of mode communication there exist so called mode switch interfaces, which are PortInterfaces. These are shown in Figure [2.3.](#page-12-1) Each ModeSwitchInterface has exactly one ModeDeclarationGroupPrototype which consists of multiple ModeDeclarations. Any ModeDeclaration represents one mode of the Mod-

12 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

AtpStructureElement Identifiable

ModeDeclaration + value: PositiveInteger [0..1]

ModeSwitchInterface

ARElement AtpBlueprint AtpBlueprintable AtpType --- 

<span id="page-12-1"></span>**Figure 2.3: mode switch interface**

These Mode switches are necessary because Software Components need to be capable of reacting to state changes initiated by a ModeManager. Depending on the configuration there are two mechanisms available how a Software Component can

1. A ModeSwitchEvent can trigger a OnExtry, OnTransition or OnEntry-

2. An RTEEvent can be disabled in a certain mode and consequently prevent the

Mode requests are distributed on the way from the mode requester (Mode Arbitration SWC or a generic SWC) to the [mode manager](#page-77-2). The [mode manager](#page-77-2)s on each ECU then have to decide and initiate the local mode switch. Thus the arbitration result is

For [mode request](#page-77-3)s, the communication of modes works slightly differently as for

The request of modes is done via standard SenderReceiverInterfaces. Contrarily to ModeSwitchInterfaces the requested mode is not given by a ModeDeclarationGroup but by a VariableDataPrototype that has to contain an enumeration. This enumeration consists of a set which contains the modes that can be requested.

Mode requests can be distributed in the whole system. For application and vehicle modes, the requests of the mode requester have to be distributed to all affected ECUs. This implies a 1:n-connection between the mode requester and the mode Managers. In AUTOSAR this is only possible with Sender-Receiver Communication. The mode manager only requires the information about the requested mode and not the mode switch from the mode requester. The [mode manager](#page-77-2) has one Sender-Receiver port for each mode requester. To actually transmit the signal, COM shall use a periodic signal with signal timeout notification to RTE. The [mode manager](#page-77-2) will use the data

13 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

communicated only locally on each ECU using RTE mode switch mechanism.

+modeGroup 0..1

-

 -

«atpVariation,atpSplitable»

 -

 

+modeDeclaration

+initialMode

0..\*

0..1

AtpPrototype

UploadableDesignElement

{redefines atpType}

execution of accordant ExecutableEntities.

mode switches: without ModeDeclarationGroups.

element outdated event to release a mode request.

ModeDeclarationGroup

ModeDeclarationGroupPrototype + swCalibrationAccess: SwCalibrationAccessEnum [0..1]

> «isOfType» +type

0..1

+ onTransitionValue: PositiveInteger [0..1]

react on a mode change.

Runnable.

<span id="page-12-0"></span>**2.5.2 Mode request**

AUTOSAR CP R23-11

PortInterface

<span id="page-13-0"></span>**2.5.3 Conformance of mode switches and mode requests**

ableDataPrototypes containing enumerations.

AUTOSAR Release 4.0. Figure [2.4](#page-14-1) depicts this concept.

available in the other one.

<span id="page-13-1"></span>**2.5.4 Mode proxies**

As stated above, the ModeSwitchInterfaces work with ModeDeclarationGroups whereas mode request interfaces takes parameters via Vari-

The configuration utility is in duty to ensure with respect to consistency the equivalence of represented data in both representations. That means that the elements of the enumeration must precisely match the elements of the ModeDeclarationGroup. Or formulated another way: All modes available in one of the interfaces must also be

Currently AUTOSAR has a constraint that only local software components are allowed to communicate with ServiceComponents. So it is not possible that a SoftwareComponent can request modes from a remote e.g Basic Software Mode Manager. To overcome this limitation so called ServiceProxySwComponentType were introduced in

For the application software and the RTE a ServiceProxySoftwareComponentType behaves like a "normal" AtomicSwComponentType, but it is actually a proxy for an AUTOSAR Service. This means that on the one side it has to communicate over service ports with the ECU-local ServiceSwComponentType it represents. On the other side it has to offer the corresponding PortPrototypes to the ApplicationSwComponentTypes. In the meta-model, the ServiceProxySwComponentType does not differ from an ApplicationSwComponentType except by its class. It is up to the implementer to meet the restrictions imposed by the semantics as a proxy. The main difference between a ServiceProxySwComponentType and an Application-SwComponentType is on system level: A prototype of a ServiceProxySwComponentType can be mapped to several ECUs even if it appears only once in the VFB system, because such a prototype is required on each ECU, where it has to address a local ServiceSwComponentType. As a result of this, a ServiceProxySwComponentType can only receive but not send signals over the network. (see also [\[1\]](#page-6-0)).

14 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

SWC3

System Services

basic software mode user

mode request port

mode switch port

mode request port

Runtime Environment

basic software mode manager

mode switch port

service proxy software component

<span id="page-14-1"></span>ECU1 ECU2

**Figure 2.4: Communication via ServiceProxySwComponents**

The RTE is able to synchronize ModeMachineInstances over different partitions of an ECU. This enables configurations where one ModeDeclarationGroupPrototype of a provide port is connected to ModeDeclarationGroupPrototypes of require ports from more than one partition. Consequently the ModeUsers of a ModeDeclarationGroup-

Runtime Environment

Core1 Core2 **Figure 2.5: Example configuration**

According to [SWS\_Rte\_02665] a ModeMachineInstance executes a sequence of 10

15 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

SWC1

Runtime Environment

SWC2

mode machine Instance

mode request port

basic software mode manager

mode switch port

System Services

<span id="page-14-0"></span>**2.5.5 Mode communication on multi core ECUs**

Prototype can be distributed on several partitions.

mode request port

System Services

mode switch port

mode switch port

basic software mode user

basic software mode manager

mode request port

steps during a mode transition:

1. Activation of mode disablings

2. Wait until ExecutableEntities which are impacted by ModeDisablingDependencys

9. Deactivation of mode disabling of the previous and activation of the mode dis-

The steps 1 to 9 can be executed in parallel on each CPU core, respectively for the mode users distributed on the corresponding core. Step 10 is only executed if the other steps have been finished for the whole ModeMachineInstance. Nevertheless some application-specific use cases might require a higher degree of synchronization w. r. t. steps 1 to 9, e. g. the execution of all OnExit ExecutableEntities before the OnTransition ExecutableEntities. For this reason the RTE offers the opportunity to configure synchronization points (see [ECUC\_Rte\_09127], [ECUC\_Rte\_09128] and

ModeMachineInstances which has mode users on different partitions cannot be reinitialized to default mode in case of a partition restart. This would interfere with other still running partitions. Therefore the only applicable strategy to handle the restart of the partition is modeManagerErrorBehavior.errorReactionPolicy set to lastMode, which

16 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

of the next mode are terminated

3. Execution of OnExit ExecutableEntities

5. Execution of OnTransition ExecutableEntities

7. Execution of OnEntry ExecutableEntities

abling of the current mode

[ECUC\_Rte\_09129] for further details).

specifies that the mode users keep their last known mode.

10. Triggering of ModeSwitchAckEvents

4. Wait until all OnExit ExecutableEntities are terminated

6. Wait until all OnTransition ExecutableEntities are terminated

8. Wait until all OnEntry ExecutableEntities are terminated

<span id="page-16-0"></span>**3 Configuration of the Basic Software Modemanager**

The BSW Mode Manager is the module that implements the part of the Vehicle Mode Management and Application Mode Management concept that resides in the BSW. Its responsibility is to arbitrate mode requests from application layer Software Components or other Basic Software Modules based on rules, and perform actions based on

From an functional point view the BswM is responsible to put the Basic Software in a state so that the Basic Software can run properly and meet the functional requirements.

The configuration of the BswM is very project- and ECU- specific. Therefore it can not be standardized by AUTOSAR. Nevertheless it is expected that a BswM implementation behaves in specific situations in a certain way . This chapter starts with an introduction on the general concept of the BswM, which is more or less a execution environment for rules described by the user. Afterwards typical scenarios in the lifecycle of an ECU are described and examples are given how the BswM could be configured.

The configuration and integration of a BswM into an ECU project consists of the same steps as for other Basic Software Modules. Nevertheless it is described for a better understanding of the next steps. In general the following actions have to be taken:

1. Create a ECUC configuration of the module. For the BswM this configuration

2. The configuration is used as input for the module generator, which creates

(a) a SoftwareComponentDescription of the AUTOSAR Interface,

<span id="page-16-2"></span><sup>1</sup>This documents assumes that the Implementation of the BswM is generated to a large extend.

17 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

.

3. The last step is to integrate the Module into the ECU by connecting the ports of the Software Components with the corresponding ports of the BswM.

<span id="page-16-1"></span>**3.1 Process how to configure and integrate a BswM**

(a) the necessary ModeRequestSources,

(c) a description of the Rules and ActionLists.

(b) the provided ModeSwitchPorts,

(b) the implementation of the module[1](#page-16-2)

the arbitration result.

contains:

<span id="page-17-0"></span>**3.2 Semantics of BswM Configuration: Interfaces and behavioral**

In general the BswM can be seen as a state machine, which is defined by its interface and a behavioral description. The input actions of this state machine are mode requests. Each mode request is described in the ECU configuration of the BswM as a BswMModeRequestSource. These mode requests can be of different types (C-API calls, mode requests via RTE, mode notifications via RTE, etc.) but internally they are

If a mode is requested the internal mirror of this BswMModeRequestSource is updated and depending on the configuration a rule evaluation is triggered, which results in the execution of predefined action lists. Action lists group Actions. Typically an action is a triggering of a mode switch in the RTE or Schedule Manager, but there are also

The interface is defined by the BswMModeRequestSource and the BswMAction-

BswMModeRequestSource is a ChoiceContainer, which can be of the following

1. C-APIs, which are defined in the specification of the BswM. BasicSoftware-Modules can directly call C-APIs from the BswM, who will translate them inter-

is to be mapped to different ModeRequestPorts depending on the parameter Network, which identifies the channel on which the event occurred. The parameter CurrentState then contains the mode which is requested. The mode requests, which are defined by the standardized interface of the BswM are de-

2. RPorts typed by a SenderReceiverInterface. BswMSwcModeRequest: For each container of this type the BswM has to create a corresponding RPort

3. RPorts typed by a ModeSwitchInterface. BswMSwcModeNotification: For each container of this type the BswM has to create a corresponding RPort in

18 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

CanSM\_BswMCurrentStateType CurrentState

nally into a ModeRequest. For example a call to the API

NetworkHandleType Network,

predefined actions which change the status of some Basic Software Module.

**aspects**

treated in the same way.

<span id="page-17-1"></span>**3.2.1 Interface of the BswM**

ListItem containers.

<span id="page-17-2"></span>**3.2.1.1 Mode Requests**

BswM\_CanSM\_CurrentState(

scribed in more detailed in [3.2.2.2](#page-21-0)

in its Service Component Description.

kinds:

)

its Service Component Description. As it is typed by a ModeSwitchInterface the BswM acts as a mode user of this ModeMachineInstance and is informed

4. ModeDeclarationGroupPrototypes BswMBswModeNotification: For each container of this type the BswM has to create a corresponding ModeDeclarationGroupPrototype in the role ModeDeclarationGroupPrototype in its Basic Software Module Description. In this case the BswM also acts as a mode user, but the ModeMachineInstance is maintained by the Schedule Manager. The BswM therefore gets informed if the mode manager e.g. another

1. C-APIs from other BswM Modules, which are called directly during the execution

19 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if the mode manager performs an rte\_switch.

BswMActionListItems can be of the following kinds:

<span id="page-18-0"></span>**3.2.1.2 Available Actions**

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

Basic Software Module performs a SchM\_Switch call.

2. PPorts typed by a ModeSwitchInterface. BswMSwitchPort: For each container of this type the BswM has to create a corresponding PPort in its Service Component Description if a certain configuration condition is met (see BswM

3. ModeDeclarationGroupPrototypes SwitchPort: For each container of this type the BswM has to create a corresponding ModeDeclarationGroup-Prototype in the role providedModeGroup in its Basic Software Module Description if a certain configuration condition is met (see BswM SWS). In this case the BswM also acts as a mode manager, but the ModeMachineInstance is

The following paragraphs define the interface of the BswM in pseudo code.

An example of the BswM configuration of ModeSwitchInterfaces is shown in Listing [3.1.](#page-19-2) There is a ModeDeclarationGroup and a ModeSwitchInterface created. The ModeSwitchInterface uses the defined ModeDeclarationGroup as prototype where exampleModes is the short name of the ModeSwitchInterface.

**Listing 3.1: Mode switch interface for the overall mode of a ECU**

A configuration of a mode request interface that corresponds to the ModeSwitchInterface of Listing [3.1](#page-19-2) is shown as example in Listing [3.2.](#page-19-3) Out of this BswM configuration an Arxml description will be created which includes the mode

**Listing 3.2: Declaration of a mode request interface**

20 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

declarations and interfaces. An excerpt of that arxml is shown in [3.3.](#page-20-0)

interface senderReceiver exampleModeRequestPort { data ENUM\_ApplicationsModes exampleModeRequest

SWS).

maintained by the Schedule Manager.

<span id="page-19-0"></span>**3.2.2 Definition of the interface in pseudo code**

<span id="page-19-1"></span>**3.2.2.1 Mode switch and mode request interfaces**

interface modeSwitch MSIF\_ApplicationModes { mode MDG\_ApplicationModes appMode

<span id="page-19-2"></span>modeGroup MDG\_ApplicationModes {

<span id="page-19-3"></span>enum ENUM\_ApplicationModes{

APP\_ACTIVE, APP\_STARTING, APP\_INACTIVE

}

}

}

}

ModeA, ModeB, ModeC

<span id="page-20-0"></span>**<SENDER-RECEIVER-INTERFACE>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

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

**</SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**<!-- ... -->**

**</DATA-ELEMENTS>**

**<!-- ... -->**

**<!-- ... -->**

**<COMPU-METHOD>**

**<COMPU-SCALES> <COMPU-SCALE>**

> **<COMPU-CONST> <VT>**ModeA**</VT> </COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

> **<COMPU-CONST> <VT>**ModeB**</VT> </COMPU-CONST> </COMPU-SCALE> <COMPU-SCALE>**

> **<COMPU-CONST> <VT>**ModeC**</VT> </COMPU-CONST> </COMPU-SCALE>**

**<IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**exampleModeRequestPort**</SHORT-NAME>**

**<SHORT-NAME>**exampleModeRequest**</SHORT-NAME>**

ENUM\_ApplicationModes**</TYPE-TREF>**

**<SHORT-NAME>**ENUM\_ApplicationModes**</SHORT-NAME>**

**<SHORT-NAME>**ENUM\_ApplicationModes\_def**</SHORT-NAME>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**0**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**1**</UPPER-LIMIT>**

**<LOWER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</LOWER-LIMIT> <UPPER-LIMIT INTERVAL-TYPE=**"CLOSED"**>**2**</UPPER-LIMIT>**

21 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**ENUM\_ApplicationModes\_def**</**

**</COMPU-SCALES>**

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

**Modes:** modeGroup ComM\_ModeType

**Signature:** void BswM\_ComM\_CurrentMode(

The ECU modes can be set by BswM using the EcuM\_SetState API.

**Purpose:** Via this interface BswM sets the current state of the EcuM.

**Listing 3.3: Excerpt of the mode request interface's ARXML description**

Every mode request to the BswM has to be mapped to an restricted set of values,

<span id="page-21-0"></span>**3.2.2.2 ModeRequestPorts defined by the standardized interface of the BswM**

In the BswM configuration, the mode request sources have to be defined. The following ModeRequestPorts are implicitly defined by API of the BswM. This subsection

The following ModeDeclarationGroups are defined in the particular SWS documents of the AUTOSAR specification as C-Enums. Nevertheless they are referenced here in form of BswM configurations which act as a base for the rest of this document. Refer to the definition of C-Enums in the SWS documents for the definition of modes.

> NetworkHandleType Network, ComM\_ModeType RequestedMode

initialValue COMM\_NO\_COM\_NO\_PENDING\_REQUEST

22 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

**Purpose:** Function called by ComM to indicate its current state.

**Example:** request ComMIndication ComM\_Mode\_Channel1 { processing IMMEDIATE

source MyComM.ComMChannel1

**Note:** This ModeRequestSource has to be created once for each ComM-

**Purpose:** Function called by ComM to indicate the current state of a partial

ComM\_PncModeType CurrentPncMode

Channel identified by the Network parameter.

PNCHandleType PNC,

initialValue PNC\_NO\_COMMUNICATION

initialValue PNC\_NO\_COMMUNICATION

initialValue PNC\_NO\_COMMUNICATION

**Note:** This ModeRequestSource has to be created once for each partial

**Purpose:** Function called by DCM to indicate the current state of Communica-

NetworkHandleType Network,

BswM\_Dcm\_CommunicationMode\_CurrentState {

23 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

initialValue DCM\_ENABLE\_RX\_TX\_NORM

Dcm\_CommunicationModeType RequestedMode

**Signature:** void BswM\_Dcm\_CommunicationMode\_CurrentState(

**3.2.2.2.2 BswMComMPncRequest**

)

}

}

}

network.

**3.2.2.2.3 BswMDcmComModeRequest**

)

tionControl.

**Example:** request DcmComModeRequest

**Modes:** modeGroup Dcm\_CommunicationModeType

processing IMMEDIATE

network "network1"

network.

**Modes:** modeGroup ComM\_PncModeType

**Example:** request ComMPncRequest PNC1 {

processing IMMEDIATE

source MyComM.ComMPnc1

source MyComM.ComMPnc2

source MyComM.ComMPnc3

request ComMPncRequest PNC2 { processing IMMEDIATE

request ComMPncRequest PNC3 { processing IMMEDIATE

**Signature:** void BswM\_ComM\_CurrentPNCMode(

}

**3.2.2.2.4 BswMCanSMIndication**

)

}

}

**3.2.2.2.5 BswMEthSMIndication**

)

}

**3.2.2.2.6 BswMFrSMIndication**

channel.

channel.

**Signature:** void BswM\_EthSM\_CurrentState(

**Modes:** modeGroup EthSM\_NetworkModeStateType

**Example:** request EthSMIndication EthSM\_Network1 { processing IMMEDIATE

source MyComM.EthSmNetwork

**Purpose:** Function called by CanSM to indicate its current state.

NetworkHandleType Network,

initialValue CANSM\_BSWM\_NO\_COMMUNICATION

initialValue CANSM\_BSWM\_NO\_COMMUNICATION

**Note:** This ModeRequestSource has to be created once for each CAN

request CanSMIndication CanSM\_Can2 {

**Purpose:** Function called by EthSM to indicate its current state.

NetworkHandleType Network,

initialValue ETHSM\_NO\_COMMUNICATION

**Note:** This ModeRequestSource has to be created once for each ethernet

24 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

EthSM\_NetworkModeStateType CurrentState

CanSM\_BswMCurrentStateType CurrentState

**Signature:** void BswM\_CanSM\_CurrentState(

**Modes:** modeGroup CanSM\_BswMCurrentStateType

**Example:** request CanSMIndication CanSM\_Can1 { processing IMMEDIATE

source MyComM.CanNet1

processing IMMEDIATE

source MyComM.CanNet2

**Purpose:** Function called by FrSM to indicate its current state.

**Example:** request FrSMIndication FrSM\_BswM\_StateType { processing IMMEDIATE

> initialValue FRSM\_BSWM\_READY source MyComM.EthSmNetwork

**Purpose:** Function called by LinSM to indicate its current state.

**Example:** request LinSMIndication LinSM\_CurrentState { processing IMMEDIATE initialValue LINSM\_NO\_COM source MyComM.LinSMChannel

NetworkHandleType Network, LinSM\_ModeType CurrentState

**Note:** This ModeRequestSource has to be created once for each Lin chan-

**Purpose:** Via this interface EcuM requests a state from BswM based on the

EcuM\_RunStatusType CurrentStatus)

25 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

result of the RUN Request Protocol.

EcuM\_StateType State,

ECUM\_STATE\_APP\_RUN, ECUM\_STATE\_APP\_POST\_RUN

**Signature:** void BswM\_LinSM\_CurrentState(

NetworkHandleType Network,

**Note:** This ModeRequestSource has to be created once for each FlexRay

FrSM\_BswM\_StateType CurrentState

**Signature:** void BswM\_FrSM\_CurrentState(

**Modes:** modeGroup FrSM\_BswM\_StateType

)

}

**3.2.2.2.7 BswMLinSMIndication**

)

}

nel.

**3.2.2.2.8 BswMEcuMRequestedState**

**Signature:** BswM\_EcuM\_RequestState(

**Modes:** modeGroup EcuM\_StateType {

}

**Modes:** modeGroup LinSM\_ModeType

cluster.

**Parameter:** EcuM\_RunStatusType {

}

**3.2.2.2.9 BswMEcuMCurrentState**

**3.2.2.2.10 BswMEcuMWakeupSource**

)

}

)

}

source.

**3.2.2.2.11 BswMLinScheduleIndication**

wakeup sources.

**Signature:** void BswM\_EcuM\_CurrentWakeup(

**Modes:** modeGroup EcuM\_WakeupStatusType

**Example:** request EcuMWakeupSource EcuM\_WakeupSource { processing IMMEDIATE

table for a specific LIN channel.

**Signature:** void BswM\_LinSM\_CurrentSchedule(

processing IMMEDIATE initialValue TBD

source MyLinSM.LinSMChannel

Statemanager.

initialValue ECUM\_WKSTATUS\_NONE source MyEcuM.EcuMWakeupSource1

ECUM\_RUNSTATUS\_UNKNOWN, ECUM\_RUNSTATUS\_REQUESTED, ECUM\_RUNSTATUS\_RELEASED

**Signature:** BswM\_EcuM\_CurrentState(EcuM\_StateType CurrentState)

**Purpose:** Function called by the ECUM to indicate the current state of the

**Note:** This ModeRequestSource has to be created once for each Wakeup

**Purpose:** Function called by LinSM to indicate the currently active schedule

NetworkHandleType Network,

**Modes:** The reported modes depend on the configured schedules in the Lin

26 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

**Example:** request LinScheduleIndication LinSM1\_CurrentSchedule {

LinIf\_SchHandleType CurrentSchedule

EcuM\_WakeupSourceType source, EcuM\_WakeupStatusType state

**3.2.2.2.12 BswMLinTpModeRequest**

) **Modes:** modeGroup LinTp\_Mode

}

)

}

}

**3.2.2.2.14 BswMNvMRequest**

**3.2.2.2.13 BswMNvMJobModeIndication**

NvmWriteAll.

**Signature:** void BswM\_NvM\_CurrentJobMode(

**Modes:** modeGroup NvM\_RequestResultType

service WriteAll

service ReadAll

of the specified block.

**Signature:** void BswM\_NvM\_CurrentBlockMode(

processing IMMEDIATE

processing IMMEDIATE

uint8 ServiceId,

**Example:** request NvMJobModeIndication NvMWriteAllJobMode {

initialValue NVM\_BLK\_NOT\_OK

initialValue NVM\_BLK\_NOT\_OK

NvM\_BlockIdType Block,

table that should be used.

**Example:** request LinTpModeRequest LinTp\_Mode { processing IMMEDIATE

**Signature:** void BswM\_LinTp\_RequestMode(

**Purpose:** Function called by LinTP to request a mode for the corresponding

NetworkHandleType Network, LinTp\_Mode LinTpRequestedMode

initialValue LINTP\_APPLICATIVE\_SCHEDULE source MyLinIF.config0.LinIFChannel

**Purpose:** Indicates the current status of the multiblock job. The job is iden-

NvM\_RequestResultType CurrentJobMode

request NvMJobModeIndication NvMReadAllJobMode {

**Purpose:** Via this Mode Request Source the NvM indicates the current status

27 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

tified via BswMNvmService, e.g. 0x0c for NvmReadAll, 0x0d for

LIN channel. The LinTp\_Mode mainly correlates to the LIN schedule

NvM\_RequestResultType CurrentBlockMode

)

<span id="page-27-0"></span>**3.2.2.2.15 BswMJ1939NmIndication**

)

}

)

}

ule.

**3.2.2.2.17 BswMJ1939DcmBroadcastStatus**

**Modes:** modeGroup Nm\_StateType

**Modes:** modeGroup NvM\_RequestResultType

uint8 Node,

network "Channel1"

processing IMMEDIATE

**Signature:** void BswM\_WdgM\_RequestPartitionReset(

processing IMMEDIATE

source MyEcuC.eCucPartition

node "Node1"

**3.2.2.2.16 BswMWdgMRequestPartitionReset**

**Modes:** modeGroup WdgM\_PartitionResetType

**Signature:** void BswM\_J1939Nm\_StateChangeNotification(

**Example:** request BswMJ1939NmIndication J1939NmState {

initialValue NM\_STATE\_UNINIT

Nm\_StateType nmCurrentState

NetworkHandleType nmNetworkHandle,

**Note:** This ModeRequestSource has to be configured for each channel

quest Source is currently not supported by ARText.

ApplicationType Application

initialValue WDGM\_PARTITION\_RESET\_NOTREQUESTED

for which a reset can be requested by the Watchdog Manager mod-

**Example:** request WdgMRequestPartitionReset WdgM\_RequestResetPart1 {

**Note:** This ModeRequestSource has to be created once for each partition

28 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

managed by J1939 network management. This type of Mode Re-

**Signature:** void BswM\_J1939DcmBroadcastStatus( uint16 networkMask

**Modes:** modeGroup J1939DcmBroadcastStatusType

processing IMMEDIATE

source MyComM.CanNet1

J1939BroadcastStatusChannel1 {

initialValue NETWORK\_DISABLED

**Note:** This is a notification of the desired broadcast status per network, trig-

Besides the interface, which is defined by the standardized interface of the BswM,

E.g it is necessary for the interaction with applications, that an application software component at least notifies the BswM about it's current state. This can be achieved by definition of a ModeRequestPort as shown in Listing [3.4.](#page-28-1) The BswM will than create

**Listing 3.4: Application ModeRequestPort**

Note that the reference to a ModeDeclarationGroupPrototype can be misleading. The meaning is that the BswM creates a SenderReceiverInterface containing a VariableDataPrototype. The SwDataDefProps of this VariableDataPrototype refer to a CompuMethod, which defines an enumeration corresponding die to the

**Listing 3.5: Application ModeNotification**

Listing [3.5](#page-28-2) shows the declaration of a mode notification port. Note that in contrast to [3.4](#page-28-1) the BswM will generate a RPort typed by a ModeSwitchInterface in this case. The BswM then gets informed via a ModeSwitchNotification if the mode

29 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

additional mode request ports can be defined via the configuration parameters.

a corresponding RPort typed by a SenderReceiverInterface.

**Example:** request BswMJ1939DcmBroadcastStatus

gered via DM13.

<span id="page-28-0"></span>**3.2.2.3 Configurable ModeRequestPorts**

<span id="page-28-1"></span>request SwcModeRequest App1ModeRequest { source MSIF\_ApplicationModes.appMode

referred ModeDeclarationGroupPrototype.

source MSIF\_ApplicationModes.appMode

<span id="page-28-2"></span>request SwcModeNotification App1ModeNotification {

processing IMMEDIATE initialValue ModeA

processing IMMEDIATE initialValue ModeA

manager initiates a mode switch.

}

}

)

}

<span id="page-29-2"></span>request BswModeNotification EcuMode {

<span id="page-29-0"></span>**3.2.2.4 Configurable ModeSwitchPorts**

modeSwitchinterface MSIF\_EcuMode

<span id="page-29-1"></span>**3.2.3 Configuration of the BswM behavior**

**Listing 3.6: BasicSoftwareModeNotification**

Listing [3.6](#page-29-2) shows the declaration of a mode notification port. If such a port is configured, the BswM configuration tool will create a requiredModeGroup ModeDeclarationGroupPrototype, so that the BswM gets informed of mode switches via the Schedule Manager, if the corresponding mode manager initiates a mode switch with a

The BswM can send mode switches through a configured BswMSwitchPort. For a configured BswMSwitchPort the BswM may generate a PPortPrototype, a providedModeGroups.ModeDeclarationGroupPrototype or both of them, depending on the configuration (see BswM SWS). [3.7](#page-29-3) shows an example for a BswMSwitch-

**Listing 3.7: Example for a configurable mode switch port**

The behavior of the BswM is specified via rules and action lists. A rule is a logical expression, which combines the current values of ModeRequestTypeMaps. The evaluation of each rule either results in the execution of its true or false action lists.

The ModeControlContainer contains these ActionLists. An ActionList can consist of a set of atomic actions, other "nested" ActionLists or it can reference

The following example shows a simple rule, which activates the IPDU Groups of a dedicated CAN channel. According to this rule, the BswM has to provide a ModeRequestPort of type CanSMIndication named Can1\_Indication. This is a ModeRequest from a basic software module in this case from the Can State manager. In code this ModeRequestPorts corresponds to the API BswM\_CanSM\_CurrentState as described in [SWS\_BswM\_00049] in [\[4\]](#page-6-3). The source parameter identifies the network to which this ModeRequestSourcePort belongs to. It's up to the configuration tool of the BswM to allocate the right parameters

30 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

(nested) rules which are then evaluated in the context of this Actionlist.

for the API corresponding to the referenced ECUC Container.

source MSIF\_EcuMode.ecuMode

initialValue ECU\_STARTUP\_ONE

processing IMMEDIATE

call to SchM\_Switch API.

<span id="page-29-3"></span>switchport EcuMode {

}

Port.

}

The value of the ModeRequestSourcePort initially is

processing immediate means that every evaluation rule, which refers to this ModeRequestSourcePort shall immediately be processed. Every immediate mode request will trigger the evaluation of the referring rules. If this parameter would be deferred in case of a mode request, the evaluation of rules would be delayed until the next run of the main function of the BSWM. The BSWM does not support queued evaluation of deferred mode requests. As a result, deferred mode requests will have "last-is-best" semantics. Only the last mode request made before the execution of the BSWM'S

The following example shows an arbitration rule called canIPDUActivation. The overall content is rather self explanatory. The initial parameters specifies that the

**Listing 3.8: Example for a rule**

At which point in time a rule is executed, after an event has occurred depends on the parameter BswMActionListExecution. Either it is executed every time the rule is evaluated with the corresponding result, or only when the evaluation result has changed from the previous evaluation. This is called triggered respectively condi-

Table [3.1](#page-30-0) gives an overview in which situations an ActionList is executed or not. Triggered ActionLists are executed (triggered) if the result of the rule evaluation changes. Conditional ActionLists depend only on the current result (condition) of

TrueActionList CONDITION - - TRIGGERED/

**Table 3.1: Execution of Action Lists depending on parameter BswMActionListExecu-**

31 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

true -> true true -> false false ->

TRIGGERED/

CONDITION CONDITION -

false false -> true

CONDITION

if ( App1ModeRequest == MDG\_ApplicationModes.ModeA && EcuMode ==

CAN\_SM\_BswM\_NO\_COMMUNICATION.

initial result of the rule evaluation is false. rule checkApp1Request initially false {

ComMAllowCom MyComM.CanNet1 true SchMSwitch EcuMode : ECU\_RUN

actionlist checkApp1RequestTrueActions

the evaluation independent if it has changed or not.

actions checkApp1RequestTrueActions on condition {

main function will be used.

MDG\_EcuMode.ECU\_RUN) {

tional execution.

<span id="page-30-0"></span>eval. result (*old*) -> (*new*)

**tion**

FalseActionList -

} }

}

<span id="page-31-0"></span>**3.3 ECU state management**

interface modeSwitch MSIF\_EcuMode { mode MDG\_EcuMode ecuMode

<span id="page-31-1"></span>**3.3.1 ECU Mode Handling**

POST\_RUN.

rule arbitration.

ECU\_RUN, ECU\_APP\_RUN, ECU\_APP\_POST\_RUN, ECU\_GO\_SLEEP, ECU\_GO\_OFF\_ONE, ECU\_SLEEP, ECU\_GO\_OFF\_TWO, ECU\_STARTUP\_ONE, ECU\_STARTUP\_TWO, ECU\_RESET\_READY

}

}

modeGroup MDG\_EcuMode {

During startup and shutdown the task of the BswM is to initialize all basic software modules in a similar way as it is done by the ECUM in older AUTOSAR releases. To achieve this the following ModeDeclarationGroup is defined, which indicates the overall state of the ECU to application software components and is used for internal

**Listing 3.9: ModeDeclarationGroup for overall ECU state management**

ECU Mode Handling is introduced with AUTOSAR 4.2.1 in BSW modules ECU State Manager with flexible state machine and BSW Mode Manager. ECU State Manager provides a common interface to SW-Cs to request and release the Modes RUN and

The ECU State Manager (EcuM) does not contain an own state machine. It shall

**Purpose:** Via this interface EcuM notifies BswM about the current Mode of ECU

32 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

The initial mode of this ModeDeclarationGroup is ECU\_STARTUP\_ONE.

receive state notifications from BswM and propagate these to the RTE.

The following API is provided for ECU Mode Handling:

ECUM\_STATE\_STARTUP, ECUM\_STATE\_APP\_RUN, ECUM\_STATE\_APP\_POST\_RUN, ECUM\_STATE\_SHUTDOWN, ECUM\_STATE\_SLEEP

Mode.

}

**Modes:** modeGroup EcuM\_StateType {

**EcuM\_CurrentState:** Set by EcuM using the interface BswM\_EcuM\_CurrentState

**RUNRequested:** Set by EcuM using the interface BswM\_EcuM\_RequestedState() depending on the result of the RUN Request Protocol.

**POSTRUNRequested:** Set by EcuM using the interface BswM\_EcuM\_Requested-

The following BswM rules show an example regarding the interaction between EcuM and BswM for ECU Mode Handling. Note that the following BswM rules are not sufficient for a complete system. Further BswM rules will be needed to cover NvM, Wakeup Handling and Diagnostics for example. See chapter [3.3.2](#page-33-1) for a complete example.

The Mode STARTUP is applied during startup of RTE. After all drivers are initialized,

When all EcuM users have released the RUN Mode, EcuM sets the RUNRequested

33 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if (EcuM\_CurrentState==RUN && RUNRequested == RELEASED) {

<span id="page-32-0"></span>**3.3.1.1 Startup**

} }

}

} }

}

the RUN Mode is set:

custom "Rte\_Start()"

<span id="page-32-1"></span>**3.3.1.2 Running**

Mode to RELEASED.

rule SwitchToStartup initially false { if (EcuMode == ECUM\_STARTUP) { actionlist SwitchToStartup

actions SwitchToStartup on condition { custom "EcuM\_DriverInitListTwo()"

custom "EcuM\_DriverInitListThree()" custom "ComM\_CommunicationAllowed(TRUE)" custom "EcuM\_SetState(ECUM\_STATE\_APP\_RUN)"

Rule SwitchToPostRun initially false {

actions SwitchToPostRun on condition { custom "CommunicationAllowed(FALSE)"

custom "EcuM\_SetState(ECUM\_STATE\_APP\_POST\_RUN)"

actionlist SwitchToPostRun

(). This state is set by EcuM when the RTE has given its feedback.

State() depending on the result of the RUN Request Protocol.

SWCs can request RUN Mode during POST\_RUN. The following BswM rule switches

back to RUN Mode in case at least one EcuM user has requested the RUN Mode.

if (EcuM\_CurrentState==POST\_RUN && RUNRequested == REQUESTED &&

The BswM rules below illustrate only the switch to SLEEP Mode.

if (EcuM\_CurrentState==POST\_RUN && RUNRequested == RELEASED &&

Note that further BswM rules are needed for a complete running system.

which implements the behavior of the EcuM with a fixed state machine.

This chapter describes a setup to use software components, which are designed to work with the "ECU State Manager (EcuM) with fixed state machine" which is not a part of current AUTOSAR specifications anymore. Anyhow this approach is still widely used and benefits from standard interfaces (e.g. RUN request protocol). This means that a setup based on EcuM with flexible state machines and the BswM is described

An overview of the architectural solution is shown in Figure [3.1.](#page-34-0) To use software components, which are designed to work with the "ECU State Manager with fixed state machine" the option "ECU Mode Handling" has to be activated. A so called Compati-

34 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

rule SwitchBackToRunMode initially false {

actions SwitchBackToRunMode on condition { custom "ComM\_CommunicationAllowed(TRUE)" custom "EcuM\_SetState(ECUM\_STATE\_APP\_RUN)"

rule SwitchToShutdownMode initially false {

actions SwitchToShutdownMode on condition { custom "EcuM\_SetState(ECUM\_STATE\_SLEEP)"

<span id="page-33-1"></span>**3.3.2 Default States Of Ecu Mode Handling**

bility SWC is not necessary to realize this behavior.

POSTRUNRequested == RELEASED) { actionlist SwitchToShutdownMode

POSTRUNRequested == RELEASED) { actionlist SwitchBackToRunMode

<span id="page-33-0"></span>**3.3.1.3 Shutdown and Sleep**

}

}

}

}

SWC 2

EcuM Mode

EcuM BswM

Rte\_Switch\_currentMode

BswM\_EcuM\_RequestedState

EcuM\_SetState

**Figure 3.1: Default States in EcuM Flex make it possible to reuse legacy SWCs**

Figure [3.2](#page-35-0) depicts the behavioral aspects of the proposal. The small boxes represent the states of fixed EcuM. The green boxes mark the phases of the EcuM flexible. Ap-

35 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

<span id="page-34-0"></span>RUN Request Protocol

SWC 1 EcuM User

> State Machine

plication software will only notice changes during the UP phase.

EcuM\_StateRequest

RTE

<span id="page-35-0"></span>**Figure 3.2: Mapping: Phases of fixed EcuM to flexible EcuM**

The result is that all states of the fixed EcuM in the UP phase have to be emulated using the BswM and the software component introduced for this scenario. This software component has to map modes reported by the BswM to modes defined in the interface

36 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

of the EcuM with fixed statemachine.

<span id="page-36-0"></span>**3.3.2.1 Example for BswM Configuration**

to realize this behavior by BswM rules.

<span id="page-36-1"></span>rule InitBlockII initially false {

custom "Port\_Init(null)" custom "Dio\_Init(null)" custom "Adc\_Init(null)" custom "Spi\_Init(null)" custom "Eep\_Init(null)" custom "Fls\_Init(null)" custom "NvM\_Init(null)"

custom "NvM\_ReadAll()"

ECU\_STARTUP\_TWO) {

actionlist InitBlockIITrueActions

actions InitBlockIITrueActions on condition {

custom "EcuM\_SetState(ECU\_STARTUP\_TWO)"

rule NvMReadAllFinished initially false {

custom "CanTrcv\_Init(null)" custom "Can\_Init(null)" custom "CanIf\_Init(null)" custom "CanSM\_Init(null)" custom "CanTp\_Init(null)" custom "Lin\_Init(null)" custom "LinIf\_Init(null)" custom "LinSM\_Init(null)"

actionlist NvMReadAllFinishedTrueActions

actions NvMReadAllFinishedTrueActions on condition {

The changed BswM rules can be seen in Listing [3.10.](#page-36-1)

if ( EcuMode == MDG\_EcuMode.ECU\_STARTUP\_ONE ) {

**3.3.2.1.1 Startup**

} }

}

} }

EcuM are omitted by BswM.

The system designer has to make sure that all pre- and post-conditions are met when setting a state of the ECU State Manager. As the EcuM shall remain flexible, there is no validation of the sequence the states are switched by BswM. When the sequence of states shall be compatible to the sequence of EcuMFixed, the system designer has

During startup phase the same BSW modules shall be initialized as the fixed EcuM does. This is implemented via BswM rules which are executed after initialization of EcuM and initialize these modules. The modules which are already initialized by flexible

if ( NvMReadAllJobMode != NVM\_REQ\_PENDING && EcuMode == MDG\_EcuMode.

37 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

custom "LinTp\_Init(null)" custom "FrTrcv\_Init(null)" custom "Fr\_Init(null)" custom "FrIf\_Init(null)" custom "FrSM\_Init(null)" custom "FrTp\_Init(null)" custom "PduR\_Init(null)" custom "CANNM\_Init(null)" custom "FrNM\_Init(null)" custom "NmIf\_Init(null)" custom "IpduM\_Init(null)" custom "COM\_Init(null)" custom "DCM\_Init(null)" custom "StartRte()" custom "ComM\_Init(null)" custom "DEM\_Init(null)" custom "FIM\_Init(null)"

custom "EcuM\_SetState(ECU\_RUN)"

*EcuM\_On<Mode>()* as it would happen with a fixed EcuM.

if ( EcuMode == MDG\_EcuMode.ECU\_APP\_POST\_RUN) {

if ( EcuMode == MDG\_EcuMode.ECU\_APP\_RUN) {

ComMAllowCom MyComM.CanNet1 false

rule GoBackToRun initially false {

actionlist GoBackToRunActions

rule PrepShutdown initially false {

MDG\_EcuMode.ECU\_APP\_POST\_RUN) { actionlist PrepShutdownActions

actions GoBackToRunActions on condition { custom "EcuM\_SetState(ECU\_APP\_RUN)"

custom "EcuM\_SetState(ECU\_APP\_POST\_RUN)"

<span id="page-37-0"></span>rule checkEcuMCompatibilityModeRequest initially false {

actionlist checkEcuMCompatibilityModeRequestActions

actions checkEcuMCompatibilityModeRequestActions on condition {

if ( ComM\_Mode\_Channel1 == COMM\_NO\_COM\_REQUEST\_PENDING && EcuMode ==

38 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

**Listing 3.10: BswM configuration for fixed EcuM compatible startup**

For that shutdown mechanism the BswM configuration of Listing [3.11](#page-37-0) is responsible. The listed rules coordinate the post-run phase, deinitialize the modules and put the ECU into shut down or sleep. These rules execute the same callouts

}

} }

}

} }

}

**3.3.2.1.2 Shutdown**

} }

}

} }

}

} }

}

{

} }

}

} }

actions PrepShutdownActions on condition {

if ( ComM\_Mode\_Channel1 == COMM\_NO\_COM\_REQUEST\_PENDING && EcuMode ==

if ( ComM\_Mode\_Channel1 == COMM\_NO\_COM\_REQUEST\_PENDING && EcuMode ==

if ( NvMWriteAllJobMode != NVM\_REQ\_PENDING && EcuMode == MDG\_EcuMode.

if ( NvMWriteAllJobMode == NVM\_BLK\_OK && EcuMode == MDG\_EcuMode.

39 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

custom "EcuM\_SetState(ECU\_GO\_SLEEP)" custom "EcuM\_SetState(ECU\_GO\_OFF\_ONE)"

custom "Dem\_Shutdown(null)"

rule GoSleep initially false {

custom "NvM\_WriteAll()"

rule GoOff initially false {

custom "Rte\_stop(null)" custom "ComM\_DeInit(null)"

custom "NvM\_WriteAll()"

custom "EcuM\_GoHalt()"

ECU\_GO\_OFF\_TWO) {

rule GoOff2 initially false {

actionlist GoOff2Actions

actions GoOff2Actions on condition {

ECU\_SLEEP)

MDG\_EcuMode.ECU\_GO\_SLEEP) { actionlist GoSleepActions

actions GoSleepActions on condition {

MDG\_EcuMode.ECU\_GO\_OFF\_ONE) { actionlist GoOffActions

actions GoOffActions on condition {

custom "EcuM\_SetState(ECU\_GO\_OFF\_TWO)"

rule GoSleepNvMWriteAllFinished initially false {

actionlist GoSleepNvMWriteAllFinishedActions

actions GoSleepNvMWriteAllFinishedActions on condition {

custom "EcuM\_SetState(ECU\_STARTUP\_TWO)"

custom "EcuM\_GoDown()"

no modifications to be done.

list will never be invoked again.

custom "Spi\_Init(null)" custom "Eep\_Init(null)" custom "Fls\_Init(null)" custom "NvM\_Init(null)"

custom "NvM\_ReadAll()"

} }

}

rule InitBlockII initially false {

actionlist InitBlockIIActions

actions InitBlockIIActions on condition {

SchMSwitch EcuMode : ECU\_STARTUP\_TWO

**3.3.2.1.3 Wakeup**

<span id="page-39-0"></span>**3.3.3 Startup**

**Listing 3.11: BswM configuration for fixed EcuM compatible shutdown**

The functionality for correct wakeup from sleep mode has to be fully configured in the BswM. But as it does not need any adjustments for backward compatibility, there are

The ECUM starts the operating system and afterwards its *post OS sequence* starts the Schedule Manager (SchM\_Start()), initializes the BswM (BswM\_Init()) and afterwards finishes the initilization of the SchM (SchM\_Init() and SchM\_StartTiming()). The BswM after its initialization has to take care, that all necessary init routines of the basic software modules are called and that the RTE is started (First Rte\_Start(), then Rte\_Init() and at last Rte\_StartTiming()).

In this scenario it is expected that the BswM has the following ModeDeclarationGroup. The purpose of this modeGroup is to track the current state/mode of the ECU similar to the states of the ECU State manager in previous AUTOSAR releases.

Rule InitBlockII specifies the initialization of basic drivers to access the NVRAM and initiates NvM\_ReadAll. As the EcuMode source has the processing attribute set to DEFERRED this rule will be evaluated every time the main function of the BswM is called. After the first run it sets the EcuMode to ECU\_STARTUP\_TWO so that the action

If the NvMReadAll job is finsihed the NvMReadAllFinished rule is triggered, which

40 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

initiates the remaining initialization and switches the EcuMode to ECU\_RUN.

if ( EcuMode == MDG\_EcuMode.ECU\_STARTUP\_ONE ) {

}

rule NvMReadAllFinished initially false {

actionlist NvMReadAllFinishedActions

actions NvMReadAllFinishedActions on condition {

ECU\_STARTUP\_TWO) {

custom "Can\_Init(null)" custom "CanIf\_Init(null)" custom "CanSM\_Init(null)" custom "CanTp\_Init(null)" custom "Lin\_Init(null)" custom "LinIf\_Init(null)" custom "LinSM\_Init(null)" custom "LinTp\_Init(null)" custom "Fr\_Init(null)" custom "FrIf\_Init(null)" custom "FrSM\_Init(null)" custom "FrTp\_Init(null)" custom "PduR\_Init(null)" custom "CANNM\_Init(null)" custom "FrNM\_Init(null)" custom "NmIf\_Init(null)" custom "IpduM\_Init(null)" custom "COM\_Init(null)" custom "DCM\_Init(null)" custom "ComM\_Init(null)" custom "DEM\_Init(null)" custom "StartRte()"

SchMSwitch EcuMode : ECU\_RUN

quests as long as it is not initialized.

MDG\_EcuMode.ECU\_RUN) {

mode is requested the BswM shall not shutdown the ECU.

actionlist checkApp1RequestTrueActions

actions checkApp1RequestTrueActions on condition {

if ( App1ModeRequest == MDG\_ApplicationModes.ModeA && EcuMode ==

rule checkApp1Request initially false {

} }

}

} }

if ( NvMReadAllJobMode == NVM\_REQ\_OK && EcuMode == MDG\_EcuMode.

**Listing 3.12: Rules and ActionLists for Startup**

In order to ensure that the RTE is properly initialized before runnables in service modules call RTE API functions, those runnables can be disabled by a mode disabling dependency deactivating the runnable in all modes except EcuM mode RUN. For server runnables - which cannot be disabled - the Rte will ignore incoming client server re-

When the RTE is started the runnables will be started. Now it is up to the application to keep the ECU running. To achieve this the BswM can for example provide a ModeRequestPort as depicted in example [3.4.](#page-28-1) For the further reading is is expected, that the application software requests the mode APP1\_ACTIVE from the BswM. If this

41 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

ComMAllowCom MyComM.CanNet1 true SchMSwitch EcuMode : ECU\_RUN

initiates the shutdown sequence.

MDG\_EcuMode.ECU\_RUN) {

combined to a single expression.

custom "Dem\_Shutdown(null)"

custom "Rte\_Stop()"

rule InitiateShutdown initially false {

MDG\_EcuMode.ECU\_APP\_POST\_RUN) { actionlist InitiateShutdownActions

actions InitiateShutdownActions on condition {

<span id="page-41-2"></span>rule checkApp1Request initially false {

actionlist checkApp1RequestActions

SchMSwitch EcuMode : ECU\_APP\_POST\_RUN

actions checkApp1RequestActions on condition {

ComMAllowCom ArMmExample.EcuC.MyComM.ComMChannel1 false

**Listing 3.13: Application runs, enable communication**

As the BswM is a highly flexible module it depends to a high extend to the integrator, how it is determined if an ECU shall shut down or not. Many different variants are conceivable. This document proposes an approach, which is quite similar to the concept of the ECUM in AUTOSAR R3.1. The general concept is, that a ECU keeps running as

The information if an application can be shut down in a certain mode has to be provided by the software component developer. Example [3.14](#page-41-2) shows a simplified rule for an ECU with one software component. If switches its mode to INACTIVE the BswM

if ( App1ModeRequest == MDG\_ApplicationModes.APP\_INACTIVE && EcuMode ==

**Listing 3.14: Initiate shutdown, if no application wants to run any more**

In state ECU\_APP\_POST\_RUN the BswM waits until all channels report, that no requests are pending any more. The rule in listing [3.14](#page-41-2) is triggered every time the mode of a ComM channel changes. If there are mmultiple ComM channels, they have to be

if ( ComM\_Mode\_Channel1 == COMM\_NO\_COM\_REQUEST\_PENDING && EcuMode ==

42 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

long as at least one application software component requests the run state.

}

<span id="page-41-0"></span>**3.3.4 Run**

} }

}

} }

<span id="page-41-1"></span>**3.3.5 Shutdown**

custom "ComM\_DeInit()"

custom "NvM\_WriteAll()"

ECU\_GO\_OFF\_ONE) {

}

} }

}

<span id="page-42-0"></span>**3.3.6 Sleep**

<span id="page-42-1"></span>**3.3.7 Wakeup**

shut down.

} else {

} }

}

SchMSwitch EcuMode : ECU\_GO\_OFF\_ONE

rule NvMWriteAllFinished initially false {

custom "EcuM\_GoDown(MODULE\_ID)"

<span id="page-42-2"></span>rule InitBlockII initially false {

ECUM\_WKSTATUS\_VALIDATED) {

custom "Spi\_Init(null)" custom "Eep\_Init(null)" custom "Fls\_Init(null)" custom "NvM\_Init(null)"

custom "NvM\_ReadAll()"

actionlist InitBlockIITrueActions

actionlist InitBlockIIFalseActions

actions InitBlockIITrueActions on condition {

SchMSwitch EcuMode : ECU\_STARTUP\_TWO

actionlist NvMWriteAllFinishedTrueActions

actions NvMWriteAllFinishedTrueActions on condition {

custom "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_ECU\_STATE)"

===================================================

EcuM\_GoHalt resp. EcuM\_GoPoll is called instead of EcuM\_GoDown.

if ( NvMWriteAllJobMode == NVM\_BLK\_OK && EcuMode == MDG\_EcuMode.

**Listing 3.15: Shutdown sequence**

Note that the in the configuration of the ECUM the module id of the BswM has to be added as a valid user to EcuMFlexUserConfig.

Entering a sleep state is similar to the shutdown sequence [3.14](#page-41-2) except that

Example [3.16](#page-42-2) shows a rule which starts the ECU only, if a certain wakeup event, identified by EcuM\_WakeupSource has occured. Otherwise the ECU will be immediately

43 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if ( EcuMode == MDG\_EcuMode.ECU\_STARTUP\_ONE && EcuM\_WakeupSource ==

actions InitBlockIIFalseActions on condition {

**Listing 3.16: start sequence with wakeup check**

In the case that an error occurred in a particular partition and it has to be restarted, the BSW Modules which are partitioned to the partition have to be reinitialized. In order to determine the partition which has been restarted, the Mode Request Source

&& BSWM\_BSW\_MODE\_REQUEST\_API\_CALLED(BswMPartitionRestarted) ) {

// Initialize only the modules partitioned to the corresponding core, e.g

**Listing 3.17: reset sequence of partition**

Besides parts of the ECU state management, the BswM is also responsible for parts of the communication management. This section describes the functionality of the

44 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

actionlist NvMReadAllFinished4PartitionActions

actions NvMReadAllFinished4PartitionActions on condition {

custom "EcuM\_GoDown(MODULE\_ID)"

BswMPartitionRestarted can be utilized. rule InitBlockII initially false {

actionlist InitBlockIIActions

custom "Spi\_Init(null)" custom "Eep\_Init(null)" custom "Fls\_Init(null)" custom "NvM\_Init(null)"

custom "NvM\_ReadAll()"

custom "Can\_Init(null)" custom "CanIf\_Init(null)" custom "CanSM\_Init(null)" custom "CanTp\_Init(null)"

actions InitBlockIIActions on condition {

custom "EcuM\_SetState(ECU\_STARTUP\_TWO)"

rule NvMReadAllFinished initially false { if ( NvMReadAllJobMode == NVM\_REQ\_OK && EcuMode == MDG\_EcuMode.ECU\_STARTUP\_TWO

<span id="page-43-1"></span>**3.4 Communication Management**

if ( EcuMode == MDG\_EcuMode.ECU\_STARTUP\_ONE ) {

<span id="page-43-0"></span>**3.3.8 Reset of partitions**

}

} }

}

} }

.

...

}

BswM, which is related to the Communication Stack of AUTOSAR. This covers but is

• Diagnostic use cases which influence the communication of an ECU. e.g. it might be necessary to set the FlexRay State manager to passive mode via

Besides the initialization of the communication stack the BswM can be configured to initialize further modules or execute customs actions depending on the ECU's needs. Due to the flexibility of the BswM it is also possible, that after a wake up event only a

Analogue to Startup, it is possible to configure additional actions to be executed on

A Partial Network Cluster (PNC) is a (logical) group of ECUs which have to be active at the same time to realize some distributed functionality. A PNC can be assigned to one or multiple users (configuration in ComM) and specific software components can request or release communication for a PNC by requesting the communication mode of a user mapped to the PNC. ComM implements a state machine for each partial network cluster (PNC) and each PNC has its own state. For a simple mapping, the

The status of all PNCs on the nodes of a system channel is exchanged within the

Each PNC uses a dedicated bit position within a bit vector (PNC bit vector) transferred by a NM message on CAN, FlexRay and Ethernet. If a PNC is requested by a local ComM user on the node, the node sets the corresponding PNC bit in the PNC bit vector

45 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

so-called PNC bit vector via a network management message (NM message).

FrSm\_SetEcuPassive() when requested by an application.

To fulfill the requested functionality the BswM has ModeRequestSources to

not restricted to the following uses cases.

• the Communication Manager

• the bus state managers

<span id="page-44-0"></span>**3.4.1 Startup and Shutdown**

<span id="page-44-1"></span>**3.4.2 Partial Network Cluster**

part of the communication stack is started.

PNC state definitions are related to the states of ComM.

• AUTOSAR COM

• Service Discovery

shutdown.

• Partial Networking

• Starting and stopping of IPDU Groups in general

• Service Discovery Control for Appplication SWCs

to 1. If the PNC is not requested anymore; the node sets the corresponding PNC bit in the PNC bit vector to 0. (Please note: If the optional feature "Synchronized PNC shutdown" is used and a PN shutdown messages has to be transmitted, the PNC bits are set to 1 for the PNCs which are released and the remaining PNC bits are set to 0). The <Bus>Nm extract the PNC bit vector from a received NM-PDU and forward the PNC bit vector to the NM interface. The Nm interface module collects and aggregates

Each PNC uses the same bit position in the PNC bit vector on every system channel within the NM message. ComM uses 3 types of PNC bit vector named **E**xternal and **I**nternal **R**equest **A**rray (EIRA), **E**xternal **R**equest **A**rray (ERA) and **I**nternal **R**equest **A**rray (IRA) to exchange PNC status information with NM interface and <Bus>Nms.

Partial networking is supported on the bus types CAN, FlexRay and Ethernet. Activation and deactivation of the I-PDU groups of the PNCs on a CAN, FlexRay and Ethernet node is required to control the communication capabilities considering the current state of the PNC and to avoid false timeouts in the system. Starting and stopping of I-PDU groups in COM are handled in BswM. I-PDU-Groups shall be started if the corresponding PNC is internally or externally requested. As soon as a PNC is neither internally nor externally requested, the corresponding I-PDU-Group shall be stopped. Internal PNC requests indicate communication needs locally on the ECU and are also called "active PNC request". External PNC requests indicate communication needs of a remote ECU in the network and are also called "passive PNC request". The logic to control I-PDU-Groups is handled as interaction between ComM and BswM. ComM indicates the current state of a particular PNC state machine to BswM. The BswM controls the corresponding I-PDU groups by means of mode arbitration and mode control. Please

The PNC Gateway feature is used to span (logical) partial network clusters across bus / communication channel boundaries, "gatewaying" PNC requests from one bus/network to the others. The PNC Gateway collects PNC requests from all of its multiple active channels (which are called active since it actively keeps them awake, if required) and aggregates them. The PNC Gateway sends the aggregated PNC state in the network to all its active channels, which causes all nodes to have the same view on the global PNC request state as the gateway. If the PNC Gateway is not the topmost PNC Gateway in the network hierarchy, the PNC Gateway will also send the aggregated PNC request state of all subordinate nodes, plus its own internal request state, to its superior PNC coordinator, which is connected via the so-called connector type "passive". The superior PNC coordinators will aggregate the subordinate coordinators PNC request states, so the top-level coordinator will know about all active PNC requests in

note, deactivation of single FlexRay ECUs is not possible.

the network, and send that info to the subordinate nodes.

<span id="page-45-0"></span>**3.4.2.1 Aggregation of internal and external Partial Network Cluster**

This feature is used by every ECU that is member of a Partial Network Cluster (PNC). Active PNC requests are forwarded by the ComM via the Nm to the <Bus>Nms. Pas-

46 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

PNC requests.

sive PNC requests are received by the <Bus>Nms and forwarded to the Nm. Nm handles received PNC request with respect to a so-called PN filter mask. The PN filter mask define which of the received PNC requests are relevant. Nm collects and maintains internal and external PNC requests. The aggregation of internal and external requested PNCs is called "External Internal Request Array (EIRA)". Changes of the EIRA are forwarded by Nm to ComM. ComM needs this information to handle changes

The provided information of a request change (PNC request changed from requested to released and vice versa) to ComM at (almost) the same time on every ECU, results to switch the I-PDU-Groups synchronously on all direct connected ECUs. Therefore the Nm maintain timers (so-called PNC reset timer) of each PNC request in the EIRA. The PNC reset timer is restarted every time the corresponding PNC is requested within received PNC bit vector and every time the corresponding PNC request is transmitted.

This feature is used by the ECUs where the PNC Gateway functionality is enabled to collect the external PNC requests per channel. The external PNC requests have to be coordinated across all affected channels. The logic of the PNC coordination is provided by ComM. There, for each channel it is configured if it is actively or passively coordinated. On actively coordinated channels, external PNC requests are mirrored back to the channel where the PNC request was received and also forwarded to all other coordinated channels (either passively or actively coordinated) where this PNC is assigned to. On passive coordinated channels external PNC requests are forwarded to other actively coordinated channels where this PNC is assigned to without mirroring back on the channel from where the external PNC request was received. This avoids endless mirroring of partial network cluster requests, if 2 ECUs have PNC Gateway functionality enabled and are connected to the same channel. The Nm module provides the information if PNCs are externally requested or released to ComM and manages the PNC timer handling for each relevant PNC and per channel. The aggregated state of

in the corresponding PNC state machines.

<span id="page-46-1"></span>**3.4.2.3 Synchronized PNC shutdown**

<span id="page-46-0"></span>**3.4.2.2 Aggregation of external Partial Network Cluster**

the external requested PNCs is called "External Request Array" (ERA).

In order to avoid timeout failure on application level, the PNC shall shutdown in a synchronized way (all nodes in the PNC will shutdown at the same point in time). The synchronized PNC shutdown is a functionality which is a cooperation of ComM, Nm and <Bus>Nm to ensure a synchronized PNC shutdown at almost the same point in time across the whole PN topology. A synchronized PNC shutdown is handled by ECUs in role of a top-level PNC coordinator or intermediate PNC coordinator if the PNC Gateway is enabled. If the ComM of an ECU in the role of a top-level PNC coordinator detects that a PNC is released (PNC is no longer internally or externally requested), the ComM requests a synchronized PNC shutdown. The Nm module stores all re-

47 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

quests and handles them in the context of the Nm\_Mainfunction. The Nm module indicates the affected <Bus>Nms regarding an activated PNC shutdown process. The <Bus>Nms call the Nm module to provide the aggregated requests for a synchronized PNC shutdown as PNC bit vector per given NM-Channel. The <Bus>Nms use the provided PNC bit vector to assemble a NM-PDU as PN shutdown message and transmit this message on the according NM channel. If a PN shutdown message is received by an ECU in the role of an intermediate PNC coordinator, the <Bus>Nms extract the PNC bit vector from the received PN shutdown message and forwards the information by calling the callback function Nm\_ForwardSynchronizedPncShutdown. The callback function will immediately forward the indication to ComM by calling ComM\_Nm\_ForwardSynchronizedPncShutdown. ComM will immediately request a synchronized PNC shutdown of all actively PNC coordinated (coordinated by a PNC gateway) ComMChannels. The requests for a synchronized PNC shutdown are forwarded to the Nm module per NM-Channel and handled in the same way as described in the previous section. If a PNC leaf node receives a PN shutdown message, then it will handle the message as a usual NM message (update the local PN info and reset

Since state changes of communication channels or PNCs are generally processed in the context of the main processing functions, it is important to properly consider the scheduling and the order of execution for the main processing functions for the modules involved in the communication and network management (ComM, Nm, <Bus>Nms). ComM generally coordinates the activities considering the events in the system and triggers the required actions (by calling the relevant APIs) of the lower layers. Events in the system causing specific actions required to be triggered by ComM can be internal requests of users (internal requests for channels or PNCs), passive/external requests for channels or PNCs or synchronized PNC shutdown messages received on the bus. External events may be caused by wakeup events, reception of cyclic NM messages or synchronized shutdown messages. ComM receives and processes all internal and external requests and triggers required actions that will lead to state changes in the state machines for communication and network management modules and consequently the transmission of cyclic NM messages or synchronized shutdown messages on the bus. During integration of the modules, it must be considered that the processing of specific requests is done asynchronously in the basic software (e.g. transmission requests, some requests from the application) and also that specific actions may be processed decoupled in the context of the main processing cycle of the involved modules (e.g. transmission in the <Bus>Nms, processing of timers, state changes and notifications

48 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

PN reset time).

to upper layers).

<span id="page-47-0"></span>**3.4.3 Scheduling of main functions**

<span id="page-48-0"></span>**3.4.4 I-PDU Group Switching**

this I-PDU is active.

**dling**

be started.

For the I-PDU group switching it is expected that dedicated I-PDU groups for outgoing and incoming I-PDUs in COM exist for each channel or partial network. AUTOSAR COM takes care that an I-PDU is active (started) if at least one I-PDU group containing

Please note that the handling of the I-PDU Groups is highly project specific and certain use cases must be considered in the scope of the project (e.g. usage of <Bus>Sm states instead of ComM modes or usage of both <Bus>Sm states AND ComM modes).

To illustrate how the I-PDUs of an ECU can be managed the following simplified scenario is created to describe the handling. The exemplary ECU shall have two CAN channels and three partial networks. The mode request ports for the channels are named ComM\_Mode\_Channel1 and ComM\_Mode\_Channel2, the request sources for the partial networks are named PNC1, PNC2 and PNC3. I-PDUs of PNC1 shall be communicated only over Channel1. I-PDUs of PNC2 shall be communicated over Channel1 and Channel2. I-PDUs of PNC3 shall be communicated only over Channel2.

If a communication channel is requested, then the corresponding I-PDU Groups should

49 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if ( ComM\_Mode\_Channel1 == COMM\_FULL\_COMMUNICATION ) {

actionlist channel1requestedActions

I-PDU Groups used in this example are defined in the tables below.

**I-PDU Groups PNC Direction Channel** PNC1PDUS\_TX PNC1 TX Channel1 PNC1PDUS\_RX PNC1 RX Channel1 PNC2PDUS\_CH1\_TX PNC2 TX Channel1 PNC2PDUS\_CH1\_RX PNC2 RX Channel1 PNC2PDUS\_CH2\_TX PNC2 TX Channel2 PNC2PDUS\_CH2\_RX PNC2 RX Channel2 PNC3PDUS\_TX PNC3 TX Channel2 PNC3PDUS\_RX PNC3 RX Channel2 **Table 3.2: I-PDUGroupsPNC handling**

**I-PDU Groups PNC Direction Channel** CAN1IPDUS\_TX n/a TX Channel1 CAN1IPDUS\_RX n/a RX Channel1 CAN2IPDUS\_TX n/a TX Channel2 CAN2IPDUS\_RX n/a RX Channel2 **Table 3.3: I-PDU Groups controlled by Channel han-**

<span id="page-48-1"></span>**3.4.4.1 Channel related I-PDU Group Handling**

rule channel1requested initially false {

}

}

}

}

stopped.

}

}

}

}

}

}

}

PduGroupSwitch { init true

PduGroupSwitch { init true

PduGroupSwitch { init true

PduGroupSwitch { init true

actions channel1requestedActions on condition {

rule channel2requested initially false {

rule channel1silentcom initially false {

rule channel2silentcom initially false {

actionlist channel1silentcomActions

actions channel1silentcomActions on condition {

actionlist channel2silentcomActions

actions channel2silentcomActions on condition {

enable ArMmExample.EcuC.MyCom.CAN1IPDUS\_TX,

ArMmExample.EcuC.MyCom.CAN1IPDUS\_RX

if ( ComM\_Mode\_Channel2 == COMM\_FULL\_COMMUNICATION ) {

enable ArMmExample.EcuC.MyCom.CAN2IPDUS\_TX,

ArMmExample.EcuC.MyCom.CAN2IPDUS\_RX

if ( ComM\_Mode\_Channel1 == COMM\_SILENT\_COMMUNICATION ) {

disable ArMmExample.EcuC.MyCom.CAN1IPDUS\_TX

disable ArMmExample.EcuC.MyCom.CAN2IPDUS\_TX

50 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if ( ComM\_Mode\_Channel2 == COMM\_SILENT\_COMMUNICATION ) {

**Listing 3.18: ComM reports FULL\_COMMUNICATION**

If a communication channel is released and the channel state machine enters COMM\_SILENT\_COMMUNICATION, then the corresponding TX I-PDU Group should be

actionlist channel2requestedActions

actions channel2requestedActions on condition {

}

}

}

}

**Listing 3.19: ComM reports SILENT\_COMMUNICATION**

If a communication channel is released and the channel state machine enters COMM\_NO\_COMMUNICATION, then the corresponding RX I-PDU Group should be

if ( ComM\_Mode\_Channel1 == COMM\_NO\_COMMUNICATION ) {

disable ArMmExample.EcuC.MyCom.CAN1IPDUS\_RX

if ( ComM\_Mode\_Channel2 == COMM\_NO\_COMMUNICATION ) {

disable ArMmExample.EcuC.MyCom.CAN2IPDUS\_RX

**Listing 3.20: ComM reports NO\_COMMUNICATION**

If a partial network is requested, either actively or passively, then the corresponding

51 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if ( PNC1 == PNC\_REQUESTED || PNC1 == PNC\_READY\_SLEEP ) {

enable ArMmExample.EcuC.MyCom.PNC1IPDUS\_TX,

ArMmExample.EcuC.MyCom.PNC1IPDUS\_RX

}

stopped.

}

}

}

}

}

}

}

}

}

}

}

}

rule channel1nocom initially false {

rule channel2nocom initially false {

PduGroupSwitch { init true

PduGroupSwitch { init true

I-PDU Group should be started.

PduGroupSwitch { init true

rule pnc1requested initially false {

actionlist channel1nocomActions

actionlist channel2nocomActions

actions channel2nocomActions on condition {

<span id="page-50-0"></span>**3.4.4.2 PNC related I-PDU Group Handling**

actionlist pnc1requestedActions

actions pnc1requestedActions on condition {

actions channel1nocomActions on condition {

rule pnc2requested initially false {

rule pnc3requested initially false {

PNC\_NO\_COMMUNICATION is reached. rule pnc1preparesleep initially false { if (PNC1 == PNC\_PREPARE\_SLEEP) {

actionlist pnc1preparesleepActions

enable ArMmExample.EcuC.MyCom.PNC1IPDUS\_TX,

disable ArMmExample.EcuC.MyCom.PNC1IPDUS\_RX

ArMmExample.EcuC.MyCom.PNC1IPDUS\_RX

52 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

actions pnc1preparesleepActions on condition {

actionlist pnc3requestedActions

actions pnc3requestedActions on condition {

PduGroupSwitch { init true

PduGroupSwitch { init true

PduGroupSwitch { init true

DeadlineMonitoring {

rule pnc2preparesleep initially false {

}

}

}

}

}

}

}

}

}

}

}

}

}

actionlist pnc2requestedActions

actions pnc2requestedActions on condition {

if ( PNC2 == PNC\_REQUESTED || PNC2 == PNC\_READY\_SLEEP ) {

enable ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH1\_TX,

if ( PNC3 == PNC\_REQUESTED || PNC3 == PNC\_READY\_SLEEP ) {

enable ArMmExample.EcuC.MyCom.PNC3IPDUS\_TX,

ArMmExample.EcuC.MyCom.PNC3IPDUS\_RX

**Listing 3.21: ComM reports PNC\_REQUESTED or PNC\_READY\_SLEEP**

If a partial network is released and the PNC state machine enters PNC\_PREPARE\_SLEEP, then the deadline monitoring of the corresponding PNC should be deactivated. I-PDUs are still transmitted until the state

ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH1\_RX, ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH2\_TX, ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH1\_RX

if (PNC2 == PNC\_PREPARE\_SLEEP ) {

}

}

}

}

}

}

stopped.

}

}

}

}

}

}

}

PduGroupSwitch { init true

DeadlineMonitoring {

PduGroupSwitch { init true

DeadlineMonitoring {

rule pnc1nocom initially false {

.PNC1IPDUS\_RX

PduGroupSwitch { init true

if ( PNC1 == PNC\_NO\_COMMUNICATION ) { actionlist pnc1nocomTrueActions

actions pnc1nocomTrueActions on condition {

rule pnc3preparesleep initially false { if (PNC3 == PNC\_PREPARE\_SLEEP ) {

actionlist pnc3preparesleepActions

enable ArMmExample.EcuC.MyCom.PNC3IPDUS\_TX,

disable ArMmExample.EcuC.MyCom.PNC3IPDUS\_RX

ArMmExample.EcuC.MyCom.PNC3IPDUS\_RX

**Listing 3.22: ComM reports PNC\_PREPARE\_SLEEP**

If a partial network is released and the PNC state machine enters PNC\_NO\_COMMUNICATION, then the corresponding I-PDU Group should be

disable ArMmExample.EcuC.MyCom.PNC1IPDUS\_TX, ArMmExample.EcuC.MyCom

53 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

actions pnc3preparesleepActions on condition {

}

actionlist pnc2preparesleepActions

enable ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH1\_TX,

disable ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH1\_RX,

ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH2\_RX, ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH2\_TX, ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH2\_RX

ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH2\_RX

actions pnc2preparesleepActions on condition {

rule pnc2nocom initially false {

rule pnc3nocom initially false {

.PNC3IPDUS\_RX

<span id="page-53-0"></span>**3.4.5 J1939 Networkmanagement**

to each node represented by an ECU.

PduGroupSwitch { init true

PduGroupSwitch { init true

}

}

}

}

address.

(see also [3.2.2.2.15\)](#page-27-0).

quest handling of the J1939Rm.

}

}

}

}

if ( PNC2 == PNC\_NO\_COMMUNICATION ) { actionlist pnc2nocomTrueActions

actions pnc2nocomTrueActions on condition {

if ( PNC3 == PNC\_NO\_COMMUNICATION ) { actionlist pnc3nocomTrueActions

actions pnc3nocomTrueActions on condition {

disable ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH1\_TX,

ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH1\_RX, ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH2\_TX, ArMmExample.EcuC.MyCom.PNC2IPDUS\_CH2\_RX

disable ArMmExample.EcuC.MyCom.PNC3IPDUS\_TX, ArMmExample.EcuC.MyCom

**Listing 3.23: ComM reports PNC\_NO\_COMMUNICATION**

In contrast to current AUTOSAR network management, the task of J1939 network management is not to handle sleep and wake-up of ECUs, but to assign unique addresses

This is achieved by sending the AddressClaimed (AC, 0x0EE00) parameter group at start-up, which announces the desired address. If another node claims the same address, and has higher priority, the node has to go silent after sending the Cannot-ClaimAddress parameter group (AC with null address as SA), or try to use another

To support this use case the BswM is extended to accept state change indications from the J1939Nm via the API function BswM\_J1939Nm\_StateChangeNotification()

Depending on the state indicated by the network management the BswM needs to switch ComIPduGroups of COM, PduRRoutingPathGroups of PduR, and general re-

54 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

The first two actions are realized via BswMPduGroupSwitch- and BswMPduRouter-Control -actions. The J1939 Request Manager shall be switched using the

COM is expected to have IPDU groups containing all locally received and transmitted I-PDUs for each network. The PduR shall be configured in the same way, having RoutingPathGroups for all locally received and transmitted IPDUs for each channel, excluding the received I-PDU for the Request message forwarded to the J1939Rm.

The BswM must then be configured to switch on and off the aforementioned IPDU groups and PduRRoutingPathGroups depending on the reported NM states, as well as general request handling of the J1939 Request Manager. The following rule shows the

actions of the BswM depending on the NM states. [2](#page-54-0)

actionlist J1939NormalOperationActions

rule J1939\_nm\_normal\_operation initially false {

actions J1939NormalOperationActions on condition {

enable ArMmExample.EcuC.MyCom.J1939IPDUS

custom "J1939Rm\_SetState(J1939RM\_STATE\_ONLINE)" custom "Xcp\_SetTransmissionMode(CHANNEL1,XCP\_TX\_ON)"

if ( J1939NmState != NM\_STATE\_NORMAL\_OPERATION ) {

PduRoute enable J1939\_RoutingPath

rule J1939\_nm\_offline initially false {

actionlist J1939OfflineActions

PduRoute disable J1939\_RoutingPath

actions J1939OfflineActions on condition {

disable ArMmExample.EcuC.MyCom.J1939IPDUS

custom " J1939Rm\_SetState(J1939RM\_STATE\_OFFLINE)" custom "Xcp\_SetTransmissionMode(CHANNEL1,XCP\_TX\_OFF)"

are only used in this listing as they are not supported in the current ARText version.

**Listing 3.24: Rule to implement network management according to J1939**

<span id="page-54-0"></span>It is recommended to use the BswMJ1939Rm action instead of the custom calls. The custom calls

55 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if ( J1939NmState == NM\_STATE\_NORMAL\_OPERATION ) {

BswMJ1939Rm action.

PduGroupSwitch { init true

PduGroupSwitch {

} }

}

} }

}

2

}

}

<span id="page-55-0"></span>**3.4.6 J1939 diagnostic mode management**

nel, which contains the broadcast messages of this ECU. rule J1939\_broadcast\_management initially false {

actionlist J1939ActivateBroadcastActions

actionlist J1939DeactivateBroadcastActions

actions J1939ActivateBroadcastActions on condition {

enable ArMmExample.EcuC.MyCom.J1939BroadcastIPDUS

actions J1939DeactivateBroadcastActions on condition {

disable ArMmExample.EcuC.MyCom.J1939BroadcastIPDUS

if ( BswMJ1939DcmBroadcastStatus == NETWORK\_ENABLED) {

cast destination address) of one network.

} else {

PduGroupSwitch { init true

PduGroupSwitch {

Application SWCs.

Schedule1, Schedule2

}

<span id="page-55-1"></span>**3.4.7 LIN Schedule Table Switch**

modeGroup MDG\_LinScheduleTables {

terface between BswM and SWC.

} }

} }

} }

In addition to address assignment the BswM has also to supervise the sending of broadcast messages in a J1939 environment. Each IPDU group represents the broadcast messages (J1939 PGs with PDU2 format PGN or PDU1 format PGN and broad-

For this purpose it is also expected that COM contains one IPDU group for each chan-

**Listing 3.25: Rule to implement broadcast management according to J1939**

The BswM is able to switch the schedule tables LIN channels based on requests from

The SWC requests a LIN schedule table from the BswM in form of an application mode.

In the following, an example for this behavior is shown. At first, a ModeDeclarationGroup is needed which is used by the Application SWCs to request a certain

An enumeration containing the same values is needed for the SenderReceiverIn-

56 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

After the successful switch the BswM switches to the requested mode.

schedule to which the LIN channel shall be switched.

enum ENUM\_LinScheduleTables {

interface modeSwitch LinScheduleMode {

mode MDG\_LinScheduleTables LinScheduleMode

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

A ModeSwitchInterface is necessary to switch the application mode after the LIN

Also a SenderReceiverInterface which uses the previously defined enumeration is needed. It can be used by the application SWC to request a mode that should lead

The following BswM rule switches the schedule table of a LIN channel when the appli-

The following BswM rule switches the application mode to the mode which was previously requested by the application. It is triggered when the LinSM notifies the BswM

And finally the corresponding rules for the LIN schedule table LinSchedule2:

57 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

interface senderReceiver LinChannel1ScheduleTableRequestPort {

Schedule1, Schedule2

schedule table was set.

to a LIN schedule table switch.

}

}

}

{

} }

{

} }

{

} }

{

} }

<span id="page-57-0"></span>**3.4.8 Ethernet switch port group switching**

and EthIfSwtPortGroup2) configured:

rule pnc1requested initially false { if ( PNC1 == COMM\_PNC\_REQUESTED || PNC1 == COMM\_PNC\_READY\_SLEEP || PNC1 == COMM\_PNC\_PREPARE\_SLEEP ){ actionlist pnc1requestedActions

actions pnc1requestedActions on condition {

EthIfSwitchPortGroupRequestMode {

rule pnc2requested initially false { if ( PNC2 == COMM\_PNC\_REQUESTED || PNC2 == COMM\_PNC\_READY\_SLEEP || PNC2 == COMM\_PNC\_PREPARE\_SLEEP ){ actionlist pnc2requestedActions

enable EthIfSwtPortGroup1

switched on.

init false

} }

} }

EthSwtPortGroup1 and ETH\_MODE\_ACTIV

EthSwtPortGroup1 and ETH\_MODE\_DOWN

EthSwtPortGroup2 and ETH\_MODE\_ACTIVE

EthSwtPortGroup2 and ETH\_MODE\_DOWN

For Ethernet switch port switching it is expected that EthSwtPorts are condensed to EthIfSwitchPortGroups. EthIfSwitchGroups could be derived from the SystemDescriptionExtract. According to the modelling each EthSwitchPortGroup is mapped to at least one PNC. The switching of EthIfSwitchPortGroup is realized with particular BswM rules. Therefore, ComM reports the current mode of a PNC via BswM\_ComM\_CurrentPNCMode. The mapping between PNCs and Eth-SwitchPortGroup is known by the BswM. Thus, the BswM forward the reported current mode of a PNC to the EthIf by calling EthIf\_SwitchPortGroupRequestMode with corresponding EthIfSwitchPortGroup. According to the given PortMode (either ETH\_MODE\_DOWN or ETH\_MODE\_ACTIVE) the EthIf manages the requests for EthIfSwitchPortGroups and decides to switch off or switch on EthSwtPorts. To illustrate how the switching of EthIfSwitchPortGroups can be managed the following scenario is created. The exemplary ECU shall have two partial networks (named PNC1 and PNC2) and two according EthIfSwtPortGroups (named EthIfSwtPortGroup1

• If PNC1 is requested,than EthIf\_SwitchPortGroupRequestMode is called with

• If PNC1 is released, than EthIf\_SwitchPortGroupRequestMode is called with

• If PNC2 is requested, than EthIf\_SwitchPortGroupRequestMode is called with

• If PNC2 is released,than EthIf\_SwitchPortGroupRequestMode is called with

If a partial network is requested than the corresponding EthSwtPortGroup is

58 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

} }

} }

off.

} }

} }

} }

} }

init false

init true

init true

actions pnc2requestedActions on condition {

**Listing 3.26: ComM reports the transition to COMM\_PNC\_FULL\_COMMUNICATION**

If a partial network is released than the corresponding EthSwtPortGroup is switched

**Listing 3.27: ComM reports COMM\_PNC\_NO\_COMMUNICATION**

AUTOSAR supports the handling for OA TC10 compatible Ethernet hardware to sleep/wake-up over dataline. In combination with PNC handling and the Ethernet switch port group switching, the ComM indicate the BswM for an active PNC request with a wake-up request by reporting COMM\_PNC\_REQUESTED\_WITH\_WAKEUP\_REQUEST. The BswM forwards the active PNC to the EthIf by calling EthIf\_SwitchPortGroupRequestMode with the corresponding EthIfSwtPortGroup and the corresponding Eth\_ModeType

59 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

<span id="page-58-0"></span>**3.4.8.1 Ethernet switch port group switching with wake-up request**

EthIfSwitchPortGroupRequestMode {

enable EthIfSwtPortGroup2

rule pnc1released initially false {

disable EthIfSwtPortGroup1

rule pnc2released initially false {

disable EthIfSwtPortGroup2

actionlist pnc2releasedActions

actionlist pnc1releasedActions

if ( PNC1 == COMM\_PNC\_NO\_COMMUNICATION) {

actions pnc1releasedActions on condition { EthIfSwitchPortGroupRequestMode {

if ( PNC2 == COMM\_PNC\_NO\_COMMUNICATION) {

actions pnc2releasedActions on condition { EthIfSwitchPortGroupRequestMode {

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST. Based on the exemplary configuration in chapter [3.4.8](#page-57-0) Ethernet switch port group switching, the following example

• If PNC1 is requested, than EthIf\_SwitchPortGroupRequestMode is called with EthSwtPortGroup1 and ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST

• If PNC2 is requested, than EthIf\_SwitchPortGroupRequestMode is called with EthSwtPortGroup2 and ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST

If a partial network is requested and the Ethernet hardware supports and uses the wake-up on dataline, than the corresponding EthSwtPortGroup is switched on and the request for a wake-up over dataline is reported by the Eth\_ModeType

illustrates the Ethernet switch port switching with wake-up on dataline request:

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.

EthIfSwitchPortGroupRequestMode {

EthIfSwitchPortGroupRequestMode {

**wake-up request for wake-up over dataline**

enable EthIfSwtPortGroup1

nection of the dataline,... a.s.o.).

enable EthIfSwtPortGroup1

} }

} }

} }

} }

{

init false

init false

{

rule pnc1requested\_with\_wakeup\_request initially false { if ( PNC1 == COMM\_PNC\_REQUESTED\_WITH\_WAKEUP\_REQUEST){ actionlist pnc1requested\_with\_wakeup\_request\_Actions

rule pnc2requested\_with\_wakeup\_request initially false { if ( PNC2 == COMM\_PNC\_REQUESTED\_WITH\_WAKEUP\_REQUEST){ actionlist pnc2requested\_with\_wakeup\_request\_Actions

actions pnc2requested\_with\_wakeup\_request\_Actions on condition

**Listing 3.28: ComM reports the transition to COMM\_PNC\_FULL\_COMMUNICATION with**

Besides the management of requests for EthIfSwitchPortGroup switching, the EthIf supervises the accumulated link state per EthSwitchPortGroup. If the EthIf detects an unexpected change of the accumulated link state of the EthIfSwitchPortGroup, the EthIf indicates this link state change by calling BswM\_EthIf\_PortGroupLinkStateChg of the affected EthIfSwitchPortGroup. This indication could be forwarded to the application via a ModeSwitch to react on such communication errors scenarios (e.g. Ethernet switch port hardware error, loose con-

60 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

actions pnc1requested\_with\_wakeup\_request\_Actions on condition

<span id="page-60-0"></span>**3.4.9 PduR routing path group switching**

routing path groups (similar to I-PDU groups in Com).

as it is provided by Com.

path group id>).

path groups).

Please note:

} }

}

}

path groups.

VLANs and three partial network clusters.

check, which partial network clusters are requested.

actions activeWakeupVlan1Actions on condition{ rule pnc1requested rule pnc2requested

actionlist activeWakeupVlan2Actions

if ( EthSM\_Vlan1 == ETHSM\_BSWM\_FULL\_COMMUNICATION){

if ( EthSM\_Vlan2 == ETHSM\_BSWM\_FULL\_COMMUNICATION &&

rule activeWakeupVlan1 initially false {

rule activeWakeupVlan2 initially false{

PNC2 != PNC\_REQUESTED && PNC3 != PNC\_REQUESTED ) {

actionlist activeWakeupVlan1Actions

PduR routing path group switching is used to switch routing path of I-PDUs which are not assigned to a Com I-PDU group (see chapter [3.4.4](#page-48-0) I-PDU Group Switching), e.g. I-PDUs transmitted via LdCom. LdCom has not the capability to control I-PDU groups

Therefore it is possible to control the affected PudR routing paths by configured PduR

The PduR routing path groups are controlled via the following API: PduR\_EnableRouting(<routing path group id>) and PduR\_DisableRouting(<routing

The APIs could be called by BswM based on particular BswM rules. This enable the switching of PduR routing path groups in combination with partial networking, e.g. ComM indicate the current PNC state to BswM, BswM evaluate the trigger conditions of the dedicated BswM rules and trigger the BswM action (control the PduR routing

• If I-PDUs should be controlled, then it is recommended to control Com I-PDUs via Com I-PDU groups and the remaining I-PDUs via switching of PduR routing

The following scenarios illustrate how PduR routing path groups of an ECU can be managed. The exemplary ECU shall have one physical Ethernet channel with two

The mode request ports for the VLANs are named EthSM\_Vlan1 and EthSM\_Vlan2, the request sources for the partial network clusters are named PNC1, PNC2 and PNC3. I-PDUs of PNC1 shall be communicated only over Vlan1. I-PDUs of PNC2 shall be communicated over Vlan1 and Vlan2. I-PDUs of PNC3 shall be communicated only over Vlan2. In case of an indication by a bus state manager the BswM shall

61 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

}

}

}

}

} }

} }

} }

} }

actions activeWakeupVlan2Actions on condition{ rule pnc2requested rule pnc3requested

if (EthSM\_Vlan1 == ETHSM\_BSWM\_NO\_COMMUNICATION){

if ( EhtSM\_Can2 == CANSM\_BSWM\_NO\_COMMUNICATION ) {

whole partial network has to be disabled. rule offlineVlan1 initially false {

actionlist offlineVlan1Actions }

.PNC2\_IPDU\_ROUTING\_PATHS }

rule offlineVlan2 initially false {

PduRRoutingPathGroupSwitch {

actionlist offlineVlan2Actions

actions offlineVlan2Actions on condition {

MyPduR.PNC3\_IPDU\_ROUTING\_PATHS

representing this network has to be disabled.

if ( PNC1 == PNC\_NO\_COMMUNICATION ) { actionlist pnc1nocomTrueActions

actions pnc1nocomActions on condition {

rule pnc1nocom initially false {

PduRRoutingPathGroupSwitch {

rule pnc2nocom initially false {

PduRRoutingPathGroupSwitch{

actions offlineVlan1Actions on condition {

**Listing 3.29: Active wakeup on channel**

If the bus state manager reports that a VLAN is going offline the BswM disable the corresponding I-PDU routing path groups. If the channel is part of a partial network the

init true disable ArMmExample.EcuC.MyPduR.VLAN1\_IPDU\_ROUTING\_PATHS,

ArMmExample.EcuC.MyPduR.PNC1\_IPDU\_ROUTING\_PATHS, ArMmExample.EcuC.MyPduR

init true disable ArMmExample.EcuC.MyPduR.VLAN2\_IPDU\_ROUTING\_PATHS, ArMmExample.EcuC.MyPduR. PNC2\_IPDU\_ROUTING\_PATHS, ArMmExample.EcuC.

**Listing 3.30: EthSM reports NO\_COMMUNICATION**

In case that a single partial network cluster is released the I-PDU routing path group

init true disable ArMmExample.EcuC.MyPduR.PNC1\_IPDU\_ROUTING\_PATHS

62 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if ( PNC2 == PNC\_NO\_COMMUNICATION ) { actionlist pnc2nocomTrueActions

actions pnc2nocomActions on condition {

if ( PNC3 == PNC\_NO\_COMMUNICATION ) {

actions pnc3nocomActions on condition {

rule pnc1requested initially false {

{ actionlist pnc1requestedActions }

rule pnc2requested initially false {

{ actionlist pnc2requestedActions }

rule pnc3requested initially false

actions pnc1requestedActions on condition {

actions pnc2requestedActions on condition {

actions pnc3requestedActions on condition

if ( PNC1 == PNC\_REQUESTED || PNC1 == PNC\_READY\_SLEEP )

PduRRoutingPathGroupSwitch

if ( PNC2 == PNC\_REQUESTED || PNC2 == PNC\_READY\_SLEEP )

PduRRoutingPathGroupSwitch

pnc3requestedActions }

init true disable ArMmExample.EcuC.MyPduR.PNC2\_IPDU\_ROUTING\_PATHS

init true disable ArMmExample.EcuC.MyPduR.PNC3\_IPDU\_ROUTING\_PATHS

**Listing 3.31: PNC reports NO\_COMMUNICATION**

If a partial network cluster is requested the corresponding I-PDU routing path groups

{ init true enable ArMmExample.EcuC.MyPduR.PNC1\_IPDU\_ROUTING\_PATHS }

{ init true enable ArMmExample.EcuC.MyPduR.PNC2\_IPDU\_ROUTING\_PATHS }

{ if ( PNC3 == PNC\_REQUESTED || PNC3 == PNC\_READY\_SLEEP ) { actionlist

63 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

PduRRoutingPathGroupSwitch {

rule pnc3nocom initially false {

PduRRoutingPathGroupSwitch {

actionlist pnc3nocomActions

} }

} }

} }

} }

}

}

}

}

}

are enabled.

{ PduRRoutingPathGroupSwitch { init true enable ArMmExample.EcuC.MyPduR.

**Listing 3.32: PNC reports PNC\_REQUESTED or PNC\_READY\_SLEEP**

AUTOSAR offers a standard mean to control Service Oriented Communication by Application Software Components. It makes use of the generic means to do mode man-

To achieve a standard interface and behavior, the Mode Request Ports and Mode Switch Interfaces are standardized together with a configuration description for the BswM (see [\[4\]](#page-6-3) Specification of Basic Software Mode Manager, chapter 7.8). This way

The configuration description is meant to be used for the tooling to generate a matching

Both auto-offer/auto-subscribe as well as an own project-specific approach can be used in parallel. Only exception is, that if auto-offer/auto-subscribe is used, no applica-

Figure [3.3](#page-64-0) shows an overview of the entities involved in standardize Service Discovery

64 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

not only the interfaces but also the expected behavior is well defined.

set of rules and actionlists to provide the actual control of service discovery.

tive control is possible for the same service instance on the same ECU.

PNC2\_IPDU\_ROUTING\_PATHS }

<span id="page-63-0"></span>**3.4.10 Service Discovery Control**

agement with BswM.

Control.

}

<span id="page-64-0"></span>**Figure 3.3: Service Discovery Control Flow Overview**

In order to be able to use the standard means for Service Discovery control, it has to

While the fact that the use cases are required must be known at design time, the actual

**Figure 3.4: Example Port Connections involved in the BswM interations**

65 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

interfaces are completely agnostic to which SOA technology they will be applied.

be taken into account already at design time of the Application-SWCs.

For a SWC to be able to request the subscription to one or more events a corresponding

The fact that this port shall be used to interact with ServiceDiscovery is expressed by

The kind of interaction is determined by the RoleBasedDataAssignment which could

The mapping to the actual payload ports (i.e. events/methods) is provided by referencing all Event-/Method-Ports relevant for this request/notification in RepresentedPort-

**Figure 3.5: Mapping between ModeRequestPorts and corresponding Event/Method (pay-**

The mapping is done at design time. The granularity of the mapping can be chosen to be 1:1 or one request port for the whole service instance or anything in between. In case of Service Discovery with Some-IP it could for example be made to match the mapping of events to event groups. Therefore the BswM rules will cope with that and the corresponding rules and action lists will realize a highest wins (for requests) and

66 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

S/R-port is needed.

be one of

Group.

**load data)**

setting ServiceNeedsKind to BswMgrNeeds.

• ClientEventSubscriptionStatus

• ServerEventSubscriptionStatus

• ClientEventSubscription

• ServerServiceOffer

lowest wins (for the indications back) in case one port at the SWC maps to more than

Since all informations necessary to build these BswM rules are available via Ecu-Extract and EcuC the configuration tool can generate the complete BswM configuration building up the respective request and notification behavior. For more details see [\[4\]](#page-6-3) Specification of Basic Software Mode Manager. The generation of the necessary rules

Figure [3.6](#page-66-1) shows an example of how a generated configuration could look like. All

<span id="page-66-1"></span>**Figure 3.6: Example for a generated BswM configuration**

In AUTOSAR release 4.0.3 onwards the DCM is the overall mode manager for all diagnostic use cases. The BswM is responsible to change the state of the other basic

67 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

and action lists is described in chapter 7.8.2 - 7.8.5 of [\[4\]](#page-6-3).

white boxes are expected to be generated by the configuration tool.

one event/method.

<span id="page-66-0"></span>**3.5 Diagnostics**

software modules accordingly.

<span id="page-67-0"></span>**3.5.1 Diagnostic Session Control**

ExtendedDiagnosticSession, SafetySystemDiagnosticSession,

the current diagnostic session.

initialValue DefaultSession

processing IMMEDIATE

<span id="page-67-1"></span>**3.5.2 ECU Reset**

modeGroup DcmDiagnosticSessionControl {

interface modeSwitch MSIF\_DcmDiagnosticSessionControl {

<span id="page-67-2"></span>request BswModeNotification DiagnosticSessionControl {

1. prepare the ECU to execute a specific reset.

2. to explicitly execute this reset.

<span id="page-67-3"></span>modeGroup DcmEcuReset{

JUMPTOBOOTLOADER,

mode DcmDiagnosticSessionControl diagnosticSessionControl

shows just an example.

DefaultSession, ProgrammingSession,

AllSessionLevel

}

}

}

to

NONE, HARD, KEYONOFF, SOFT,

For session control [SWS\_Dcm\_00777] in SWS\_DiagnosticCommunicationManager [\[5\]](#page-6-4) defines the following ModeDeclarationGroup as providedModeGroup. Note: The mode names and values are derived from the Dcm configuration. This guide

**Listing 3.33: ModeGroup for session control service of the DCM**

The DCM acting as a [mode manager](#page-77-2) can inform other BSW modules about the current mode of the session control service and if needed set the basic software in the corresponding mode. Listing [3.34](#page-67-2) shows the corresponding mode switch interface.

Note that the same interface can also be used to inform the application software about

**Listing 3.34: ModeRequestPort for session control service of the DCM**

In case of ECU Reset, the interaction between DCM and BswM is more complex. The Specification of the Diagnostic Communication Manager [\[5\]](#page-6-4) specifies for this purpose the interface as described in listing [3.35.](#page-67-3) Via this interface the DCM signals the BswM

68 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

source MSIF\_DcmDiagnosticSessionControl.diagnosticSessionControl

JUMPTOSYSSUPPLIERBOOTLOADER ,

mode DcmEcuReset ecureset

ECU and to to perform the reset.

<span id="page-68-0"></span>rule DcmEcuResetHard initially false {

actionlist DcmEcuResetHardActions

SchMSwitch EcuMode : ECU\_RESET\_READY

rule DcmEcuResetKeyOnOff initially false {

SchMSwitch EcuMode : ECU\_RESET\_READY

rule DcmEcuResetSoft initially false {

actionlist DcmEcuResetKeyOnOffActions

if ( DcmEcuResetMode == DcmEcuReset.HARD) {

actions DcmEcuResetHardActions on condition {

custom "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

if ( DcmEcuResetMode == DcmEcuReset.KEYONOFF) {

actions DcmEcuResetKeyOnOffActions on condition {

custom "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

custom "EcuM\_SelectShutdownTarget(ECU\_RESET, ECUM\_RESET\_IO)"

custom "EcuM\_SelectShutdownTarget(ECU\_RESET,ECUM\_RESET\_IO)"

69 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

interface modeSwitch MSIF\_DcmEcuReset {

**Listing 3.35: Mode switch interface for ECU reset diagnostic service**

[SWS\_Dcm\_00373] states that on reception of a request for UDS Service with the sub functions other than enableRapidPowerShutDown (0x04) or disableRapidPower-ShutDown (0x05), the DCM module shall switch the ModeDeclarationGroupPrototype DcmEcuReset to the received resetType. After the mode switch is requested the DCM

According to [SWS\_Dcm\_00594] on the transmit confirmation (call to Dcm\_TpTxConfirmation) of the positive response, the DCM module shall trigger the mode switch of ModeDeclarationGroupPrototype DcmEcuReset to EXE-CUTE. By this final mode switch the DCM request the BswM to finally shutdown the

Listing [3.36](#page-68-0) depicts how the different reset scenarios specified in the DCM can be configured in the DCM. Note that in the running example of this document the overall EcuMode is used to signal to the DCM that the ECU is ready to be reset. Depending on the diagnostic service the DCM shall wait for this acknowledgment or switch immediately to the EXECUTE mode, which will cause the BswM to invoke EcuM\_GoDown.

triggers the start of the positive response message transmission.

EXECUTE

}

}

} }

}

} }

}

if ( DcmEcuResetMode == DcmEcuReset.SOFT) {

actions DcmEcuResetSoftActions on condition {

rule DcmEcuResetBootLoader initially false {

actionlist DcmEcuResetBootLoaderActions

actions DcmEcuResetBootLoaderActions on condition {

custom "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

rule DcmEcuResetSupplierBootloader initially false {

actionlist DcmEcuResetSupplierBootloaderActions

custom "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

if ( DcmEcuResetMode == DcmEcuReset.EXECUTE ) {

actions DcmEcuResetSupplierBootloaderActions on condition {

custom "EcuM\_SelectShutdownTarget(ECU\_RESET, ECUM\_RESET\_MCU)"

custom "EcuM\_SelectBootTarget(ECUM\_BOOT\_TARGET\_SYS\_BOOTLOADER)"

**Listing 3.36: Ruleset to implement different reset scenarios**

On reception of a request for UDS Service with the sub functions enableRapidPower-Shutdown (0x04) or disableRapidPowerShutdown (0x05), the DCM module triggers

70 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

custom "EcuM\_SelectShutdownCause(ECUM\_CAUSE\_DCM)"

if ( DcmEcuResetMode == DcmEcuReset.JUMPTOBOOTLOADER) {

custom "EcuM\_SelectShutdownTarget(ECU\_RESET, ECUM\_RESET\_MCU)"

custom "EcuM\_SelectShutdownTarget(ECU\_RESET, ECUM\_RESET\_MCU)"

custom "EcuM\_SelectBootTarget(ECUM\_BOOT\_TARGET\_OEM\_BOOTLOADER)"

if ( DcmEcuResetMode == DcmEcuReset.JUMPTOSYSSUPPLIERBOOTLOADER ) {

actionlist DcmEcuResetSoftActions

SchMSwitch EcuMode : ECU\_RESET\_READY

SchMSwitch EcuMode : ECU\_RESET\_READY

SchMSwitch EcuMode : ECU\_RESET\_READY

rule DcmEcuReset initially false {

actionlist DcmEcuResetActions

custom "EcuM\_GoDown(MODULE\_ID)"

<span id="page-69-0"></span>**3.5.3 Rapid Power Shutdown**

actions DcmEcuResetActions on condition {

} }

}

}

}

} }

}

} }

} }

the mode switch of ModeDeclarationGroupPrototype DcmRapidPowerShut-

In most use cases this is information is interpreted by the application to reduce overrun times. Nevertheless it also can be provided to the BswM (listing [3.37\)](#page-70-1) if different

**Listing 3.37: Mode switch interface for rapid power shutdown**

If the DCM reports to the BswM that a specified communication control mode is entered, the BswM has to enable resp. disable the corresponding IPDU groups as shown

Down ENABLE\_RAPIDPOWERSHUTDOWN or DISABLE\_RAPIDPOWERSHUTDOWN.

shutdown sequences shall be realized by the BswM.

interface modeSwitch MSIF\_RapidPowerShutdown { mode DcmRapidPowerShutDown powerShutDown

<span id="page-70-0"></span>**3.5.4 Communciation Control diagnostic service**

enable ArMmExample.EcuC.MyCom.CAN1IPDUS

enable ArMmExample.EcuC.MyCom.CAN1RXIPDUS disable ArMmExample.EcuC.MyCom.CAN1TXIPDUS

<span id="page-70-2"></span>rule communicationcontrol1 initially false on condition {

if (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_TX\_NORM )

actionlist communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NORM

actions communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NORM on trigger {

//----------------------------------------------------------------

if (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM )

actionlist communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM

actions communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM on trigger {

//----------------------------------------------------------------

71 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

rule communicationcontrol3 initially false on condition {

rule communicationcontrol2 initially false on condition {

<span id="page-70-1"></span>modeGroup DcmRapidPowerShutDown { ENABLE\_RAPIDPOWERSHUTDOWN, DISABLE\_RAPIDPOWERSHUTDOWN

}

}

in listing [3.38.](#page-70-2)

PduGroupSwitch { init true

PduGroupSwitch { init true

{

} }

} }

{

} }

} }

if (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM )

actionlist communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM

actions communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM on trigger {

//----------------------------------------------------------------

if (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_TX\_NORMAL )

actionlist communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NORMAL

actions communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NORMAL on trigger {

//----------------------------------------------------------------

if (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_TX\_NM )

rule communicationcontrol6 initially false on condition {

actionlist communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NM

actions communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NM on trigger {

rule communicationcontrol7 initially false on condition {

enable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS disable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS

//----------------------------------------------------------------

actionlist communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NM

actions communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NM on trigger {

//----------------------------------------------------------------

72 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_DISABLE\_TX\_NM )

rule communicationcontrol5 initially false on condition {

enable ArMmExample.EcuC.MyCom.CAN1TXIPDUS disable ArMmExample.EcuC.MyCom.CAN1RXIPDUS

disable ArMmExample.EcuC.MyCom.CAN1IPDUS

enable ArMmExample.EcuC.MyCom.CAN1NMIPDUS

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

} }

PduGroupSwitch { init true

PduGroupSwitch { init true

PduGroupSwitch { init true

PduGroupSwitch { init true

rule communicationcontrol8 initially false on condition {

enable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS disable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS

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

PduGroupSwitch { init true

PduGroupSwitch { init true

PduGroupSwitch { init true

PduGroupSwitch { init true

CAN1NMTXIPDUS

CAN1NMTXIPDUS

if (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_ENABLE\_TX\_NM )

actionlist communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NM

actions communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NM on trigger {

//----------------------------------------------------------------

if (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_TX\_NM )

rule communicationcontrol9 initially false on condition {

actionlist communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NM

actions communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NM on trigger {

//----------------------------------------------------------------

if (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_TX\_NORM\_NM )

actionlist communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NORM\_NM

actions communicationcontrol\_DCM\_ENABLE\_RX\_TX\_NORM\_NM on trigger {

//----------------------------------------------------------------

rule communicationcontrol11 initially false on condition {

enable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.MyCom.

if (Dcm\_Communication\_Control\_CAN1 == DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM\_NM )

actionlist communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM\_NM

actions communicationcontrol\_DCM\_ENABLE\_RX\_DISABLE\_TX\_NORM\_NM on trigger {

73 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

rule communicationcontrol10 initially false on condition {

disable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.MyCom.

enable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.MyCom.

disable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS, ArMmExample.EcuC.MyCom.

if (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM\_NM )

actionlist communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM\_NM

actions communicationcontrol\_DCM\_DISABLE\_RX\_ENABLE\_TX\_NORM\_NM on trigger {

enable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS, ArMmExample.EcuC.MyCom.

disable ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.MyCom.

//----------------------------------------------------------------

//----------------------------------------------------------------

actionlist communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NORM\_NM

actions communicationcontrol\_DCM\_DISABLE\_RX\_TX\_NORM\_NM on trigger {

//----------------------------------------------------------------

disable ArMmExample.EcuC.MyCom.CAN1NMTXIPDUS,ArMmExample.EcuC.MyCom. CAN1TXIPDUS, ArMmExample.EcuC.MyCom.CAN1NMRXIPDUS, ArMmExample.EcuC.

**Listing 3.38: Ruleset for diagnostic communication control**

**Listing 3.39: Mode switch interface for Control of DTC setting**

74 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

if (Dcm\_Communication\_Control\_CAN1 == DCM\_DISABLE\_RX\_TX\_NORM\_NM )

rule communicationcontrol13 initially false on condition {

rule communicationcontrol12 initially false on condition {

CAN1RXIPDUS

CAN1TXIPDUS

PduGroupSwitch { init true

CAN1TXIPDUS

CAN1RXIPDUS

PduGroupSwitch { init true

MyCom.CAN1RXIPDUS

<span id="page-73-0"></span>**3.5.5 Control DTC Setting**

ENABLEDTCSETTING, DISABLEDTCSETTING

modeGroup DcmControlDTCSetting {

interface modeSwitch MSIF\_DcmControlDtcSetting {

mode DcmControlDTCSetting dtcSetting

} }

{

} }

} }

{

} }

} }

}

}

The Dcm will switch the current status of the Roe per configured Roe Event via a mode switch of ModeDeclarationGroupPrototype DcmResponseOnEvent\_<RoeEventID> switching the mode to EVENT\_STARTED, EVENT\_STOPPED and EVENT\_CLEARED. The information is necessary mainly for applications that need to interact with the Dcm if

**Listing 3.40: Mode switch interface for Roe Status**

This chapter describes configuration and integration guidelines related to BswM usage

The BswM mainly interacts with the state managers of the functional clusters, e.g. with the ComM, and should therefore be locally available on the same partition in order to

Therefore, the BswM can be distributed over multiple partitions containing BSW modules. These independent BswMs have partition specific configuration sets. The synchronization of the different partition local BswM instances can be accomplished by normal mode-communication (mode request, mode switch) between BswM service

If a partition of the ECU contains BSW modules running inside the partition, the parti-

A partition local BswM is responsible for the complete initialization of the BSW Modules within its partition. As the initialization sequence largely depends on the distribution of the modules in different partitions, this has a big impact on the configuration of all

Each partition local BswM has the job of coordinating the initialization of the BSW

Each instance of the BswM will then take care of the correct initialization and deinitialization of the partition local BSW modules, so that the following scenarios can be

75 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

<span id="page-74-0"></span>**3.5.6 Roe Status**

EVENT\_STARTED, EVENT\_STOPPED, EVENT\_CLEARED

in multi partition ECUs.

components.

realized:

partition local BswMs.

}

}

the events shall be triggered from external.

ModeGroup DcmResponseOnEvent\_<RoeEventID> {

interface modeSwitch MSIF\_DcmResponseOnEvent{

limit inter-core communication as much as possible.

tion would also have a partition local BswM.

modules which are running in its partition.

<span id="page-74-1"></span>**3.6 BswM to BswM interaction on multicore ECUs**

mode DcmResponseOnEvent currentMode

Startup up: After startup of the OS, each EcuM will hand over control to the partition local BswM, which then takes care of the initialization of the other partition local BSW Modules. Afterwards, the partition local BswM signals the readiness of the partition to the other BswM instances running in other partitions. This signalling is done using

Shutdown: The partition local BswM determines via its ModeRequestSources, whether it can be shut down or not. If this is the case, it signals its current state to the other BswM instances running in other partitions. This signalling is done using normal modecommunication between the BswM service components. The BswM placed inside the partition of the Master EcuM can then decide on this information whether it initiates a

Deinitialization: The BswM (on the partition where the Master EcuM is running inside) can signal the other BswMs that it wants to shutdown the ECU. This signalling is done using normal mode-communication between the BswM service components. The other BwsMs can then deinitialize the modules running inside their partition in order to enable

Restart of a partition: If a partition is restarted, the local BswM signals to the other BswM instances that it is in a restart mode. This signalling is done using normal modecommunication between the BswM service components. Then, the other BswMs can determine if local applications need to be informed or potentially restarted, and how to

The BswM does not implement mechanisms to prevent the execution of actions which affect modules residing on another partition. The configurator of the BswM needs to be aware of this during the configuration of BswM actions. Generally, the BswM can safely execute actions which affect its own partition, but special consideration on the part of the configurator must be given when configuring a BswM action which affects another partition. When configuring a cross-partition action, care must be taken to ensure that the cross-partition action (in implementation, a function call to another partition) can be executed safely and without endangering system performance or stability. If necessary, the implementor of a function needs to state limitations with respect to its usage(e.g. 'not prepared to be called cross-partition with memory protection enabled'). Among other things, the following issues need to be considered on the part of the configurator of cross-partition actions: memory protection, stopping/restarting of partitions, and

proper preparation of the callee's (i.e. the recipient of the action) partition.

If the BswM is integrated in a multi-partition ECU, mode requests and/or mode indications could possibly be sent across partition boundaries to the BswM. In the case of

76 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

<span id="page-75-1"></span>**3.8 Inter-partition Requests/Indications**

normal mode-communication between the BswM service components.

shutdown of the ECU.

a clean shutdown.

synchronize them to the newly started partition.

<span id="page-75-0"></span>**3.7 Inter-partition Actions**

a mode request/indication which crosses a partition via the Rte (e.g. BswMSwcModeRequest), the configurator does not need to take special considerations regarding system stability or data consistency, the Rte handles the communication of this type of cross-partition mode request/indication. However, if the cross-partition mode request/indication comes directly from a BSW module (e.g. BswMComMIndication) or from a generic source (e.g. BswMGenericRequest), the configurator must take special

1. When the configurator uses memory protection, memory sections which are involved in cross-partition mode requests/indications (e.g. BswM-internal status

2. Cross-partition Mode requests/indications which are configured with IMMEDIATE processing may also trigger an immediately executed actionlist. The resultant actions will be executed in the context of the caller (e.g. a BSW module in another partition). For these IMMEDIATE cross-partition mode requests/indication, the same issues as in chapter "Inter-partition Actions" also need to be considered.

77 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

flags) need to be configured to allow such cross-partition access.

considerations, for example:

<span id="page-77-0"></span>**4 Acronyms and abbreviations**

**Term Description**

All technical terms used throughout this document – except the ones listed here – can be found in the official AUTOSAR glossary [\[6\]](#page-6-5) or the Software Component Template

whole vehicle

AUTOSAR Methodology.

eSwitchInterface.

mode request interface A AUTOSAR SenderReceiverInterfaces, which carries the

Manager. See also section [2.2.](#page-9-0)

face is called a mode request.

78 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

standardized.

fication.

requested mode in a VariableDataPrototype..

A Mode is a certain set of states of the various state machines (not only of the ECU State Manager) that are running in the vehicle and are relevant to a particular entity, an application or the

States are internal to their respective BSW component and thus not visible to the application. So they are only used by the BSW's internal state machine. The States inside the ECU State Man-

A logical or temporal assembly of ECU Manager's actions and events, e.g. STARTUP, UP, SHUTDOWN, SLEEP, etc. Phases can consist of Sub-Phases which are often called Sequences if they above all exist to group sequences of executed actions into logical units. Phases in this context are not the phases of the

The port for receiving (or sending) a mode switch notification. For this purpose, a mode switch portis typed by a Mod-

An AUTOSAR SW-C or AUTOSAR Basic Software Module that depends on modes by SwcModeSwitchEvent, BswModeSwitchEvent, or simply by reading the current state of a mode is called a [mode user](#page-77-4). A mode user is defined by having a require mode switch port or a requiredModeGroup Mod-

Entering and leaving modes is initiated by a mode manager. A mode manager is defined by having a provide [mode switch](#page-77-5) [port](#page-77-5) or a providedModeGroup ModeDeclarationGroup-Prototype. A mode manager might be either an [appli](#page-77-6)[cation mode manager](#page-77-6) or a Basic Software Module that provides a service including mode switches, like the ECU State

An application mode manager is a AUTOSAR softwarecomponent that provides the service of switching modes. The modes of a [application mode manager](#page-77-6) do not have to be

The communication of a mode request from the [mode user](#page-77-4) to the [mode manager](#page-77-2) using either the SenderReceiverInter-

The communication of a mode switch from the [mode manager](#page-77-2) to the [mode user](#page-77-4) using either the ModeSwitchInterface or providedModeGroup and requiredModeGroup ModeDeclarationGroupPrototype is called mode switch noti-

eDeclarationGroupPrototype. See also section [2.](#page-8-0)

ager build the phases and therefore handle the modes.

<span id="page-77-1"></span>**4.1 Technical Terms**

Specification [\[1\]](#page-6-0).

mode

state

phase

<span id="page-77-5"></span>mode switch port

<span id="page-77-4"></span>mode user

<span id="page-77-2"></span>mode manager

<span id="page-77-3"></span>mode request

<span id="page-77-6"></span>application mode manager

mode switch notification

The instances of mode machines or ModeDeclarationGroups are defined by the ModeDeclarationGroupPrototypes of

Since a mode switch is not executed instantaneously, the RTE or Basic Software Scheduler has to maintain it's own states. For each [mode manager](#page-77-2)s ModeDeclarationGroupPrototype, RTE or Basic Software Scheduler has one state machine. This state machine is called [mode machine instance](#page-78-0). For all [mode user](#page-77-4)s of the same [mode manager](#page-77-2)s ModeDeclarationGroupPrototype RTE and Basic Software Scheduler uses the same mode machine instance. See also section

A "common mode machine instance" is a special "mode machine instance" shared by BSW Modules and SW-Cs: The RTE Generator creates only one [mode machine instance](#page-78-0) if a ModeDeclarationGroupPrototype instantiated in a port of a softwarecomponent is synchronized synchronizedModeGroup of a

An RTEEvent and BswEvent that starts a RunnableEntity respectively a Basic Software Schedulable Entity can contain a disabledMode or disabledInMode association which references a ModeDeclaration. This association is

A mode disabling dependent RunnableEntity or a Basic Software Schedulable Entity is triggered by an RTEEvent respectively a BswEvent with a ModeDisablingDependency. RTE and Basic Software Scheduler prevent the start of those RunnableEntity or Basic Software Schedulable Entity by the RTEEvent / BswEvent, when the corresponding [mode disabling](#page-78-1) is active. See also section

When a 'mode disabling' is active, RTE and Basic Software Scheduler disables the start of [mode disabling depen](#page-78-2)[dent ExecutableEntitys](#page-78-2). The 'mode disabling' is active during the mode that is referenced in the mode disabling dependency and during the transitions that enter and leave this mode.

A RunnableEntity or a Basic Software Schedulable Entity that is triggered by a SwcModeSwitchEvent respectively a BswModeSwitchEvent with ModeActivationKind 'entry' is triggered on entering the mode. It is called OnEntry

A RunnableEntity or a Basic Software Schedulable Entity that is triggered by a SwcModeSwitchEvent respectively a BswModeSwitchEvent with ModeActivationKind 'exit' is triggered on exiting the mode. It is called OnExit Exe-

A RunnableEntity or a Basic Software Schedulable Entity that is triggered by a SwcModeSwitchEvent respectively a BswModeSwitchEvent with ModeActivationKind 'transition' is triggered on a transition between the two specified modes. It is called OnTransition ExecutableEntity. See

ExecutableEntity. See also section [2.2.](#page-9-0)

cutableEntity. See also section [2.2.](#page-9-0)

called ModeDisablingDependency in this document.

the [mode manager](#page-77-2)

[2.2.](#page-9-0)

[2.2.](#page-9-0)

See also section [2.2.](#page-9-0)

also section [2.2.](#page-9-0)

79 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

<span id="page-78-0"></span>mode machine instance

common mode machine in-

Mode Disabling Dependency

<span id="page-78-2"></span>mode disabling dependent Exe-

stance

cutableEntity

<span id="page-78-1"></span>mode disabling

OnEntry ExecutableEntity

OnExit ExecutableEntity

OnTransition ExecutableEntity

A RunnableEntity or a Basic Software Schedulable Entity that is triggered by a SwcModeSwitchEvent respectively a BswModeSwitchedAckEvent connected to the [mode](#page-77-2) [manager](#page-77-2)'s ModeDeclarationGroupPrototype. It is called mode switch acknowledge ExecutableEntity. See also

A server that is triggered by an OperationInvokedEvent. It has a mixed behavior between a runnable and a function call. In certain situations, RTE can implement the client server commu-

The activation of a runnable is linked to the RTEEvent that leads to the execution of the runnable. It is defined as the incident that

E.g., for a timing event, the corresponding runnable is activated, when the timer expires, and for a data received event, the runnable is activated when the data is received by the RTE.

The activation of a Basic Software Schedulable Entity is defined as the activation of the task that contains the Basic Software Schedulable Entity and eventually includes setting a flag that tells the glue code in the task which Basic Software Schedulable Entity is to be executed.

A Basic Software Schedulable Entity is started by the calling the C-function that implements the Basic Software

A Trigger Source administrate the particular Trigger and informs the RTE or Basic Software Scheduler if the Trigger is raised. A Trigger Source has dedicated provide [trigger port](#page-79-0)s or / and releasedTrigger Triggers to

A Trigger Sink relies on the activation of Runnable Entities or Basic Software Schedulable Entities if a particular Trigger is raised. A Trigger Sink has a dedicated require [trigger port](#page-79-0)s or / and requiredTrigger Triggers

A Runnable Entity or a Basic Software Schedulable Entity that is triggered at least by one ExternalTriggerOccurredEvent / BswExternalTriggerOccurredEvent or InternalTriggerOccurredEvent / BswInternalTriggerOccurredEvent. In particular cases, the Trigger Event Communication or the Inter Runnable Triggering is implemented by RTE or Basic Software Scheduler as a direct function call of the triggered ExecutableEntity by the

A Runnable Entity that is triggered at least by one ExternalTriggerOccurredEvent or InternalTriggerOccurredEvent. In particular cases, the Trigger Event Communication or the Inter Runnable Triggering is implemented by RTE as a direct function call of the triggered runnable

mode switch acknowledge Exe-

Basic Software Schedulable En-

Basic Software Schedulable En-

section [2.2.](#page-9-0)

nication as a simple function call.

is referred to by the RTEEvent.

Runnable start A runnable is started by the calling the C-function that imple-

ments the runnable from within a started task.

communicate to the [Trigger Sink](#page-79-1)s.

to communicate to the [Trigger Source](#page-79-2)s.

<span id="page-79-0"></span>Trigger port A PortPrototype which is typed by an TriggerInterface

triggering ExecutableEntity.

by the triggering runnable.

80 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

Schedulable Entity from within a started task.

cutableEntity

server runnable

runnable activation

tity activation

tity start

<span id="page-79-2"></span>Trigger Source

<span id="page-79-1"></span>Trigger Sink

triggered ExecutableEntity

triggered runnable

A Basic Software Schedulable Entity that is triggered at least by one BswExternalTriggerOccurredEvent or BswInternalTriggerOccurredEvent. In particular cases, the Trigger Event Communication or the Inter Basic Software Schedulable Entity Triggering is implemented by Basic Software Scheduler as a direct function call of the triggered ExecutableEntity by the trigger-

An execution-instance of a ExecutableEntity is one instance or call context of an ExecutableEntity with respect to con-

The communication within one ECU but between different partitions, represented by different OS applications, is called [in](#page-80-1)[ter-partition](#page-80-1) communication in this document. It typically involves the use of OS mechanisms like IOC or trusted function calls. The partitions can be located on different cores or use dif-

The communication within one partition of one ECU is called [intra-partition](#page-80-2) communication. In this case, RTE can make

The communication within one ECU is called [intra-ECU](#page-80-3) communication in this document. It is a super set of [inter-parti](#page-80-1)[tion](#page-80-1) communication and [intra-partition](#page-80-2) communication.

use of internal buffers and queues for communication.

ing ExecutableEntity.

<span id="page-80-0"></span>inter-ECU communication The communication between ECUs, typically using COM is called

ferent memory sections of the ECU.

81 of 81 Document ID 440: AUTOSAR\_CP\_EXP\_ModeManagementGuide

[inter-ECU](#page-80-0)communication in this document.

current execution.

triggered Basic Software

<span id="page-80-1"></span>inter-partition communication

<span id="page-80-2"></span>intra-partition communication

<span id="page-80-3"></span>intra-ECU communication

Schedulable Entity

execution-instance