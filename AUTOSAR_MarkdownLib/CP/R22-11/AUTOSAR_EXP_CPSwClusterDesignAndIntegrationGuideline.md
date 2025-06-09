• Minor corrections / clarifications /

• Minor corrections / clarifications /

editorial changes

editorial changes

Initial release

Explanation of CP Software

Guideline

**Document Change History**

1 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Cluster Design And Integration

**Document Title**

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 975

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 Acronyms and abbreviations](#page-5-0) 6

[3 Related Documentation](#page-9-0) 10

[4 Software Clusters in Classic Platform](#page-10-0) 11

[5 Software Clusters Example](#page-23-0) 24

[6 Limitations and Restrictions](#page-36-0) 37

[A Example listings](#page-41-0) 42

3 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

[A.1 DOC\\_SwCluC\\_SwcAnton\\_SWCD.arxml](#page-41-1) . . . . . . . . . . . . . . . . . 42 [A.2 DOC\\_SwCluC\\_SwcBernd\\_SWCD.arxml](#page-45-0) . . . . . . . . . . . . . . . . . 46

[6.1 Out of scope topics](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [6.1.1 Securing the Binary Objects](#page-36-2) . . . . . . . . . . . . . . . . . . 37 [6.1.2 Standardization of hypervisor solutions](#page-36-3) . . . . . . . . . . . . 37 [6.1.3 Mere build time optimization](#page-36-4) . . . . . . . . . . . . . . . . . . 37 [6.1.4 Easy deactivation of Software Clusters](#page-36-5) . . . . . . . . . . . . 37 [6.2 Utilization of RTE features](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [6.3 Constraints on feasible decoupling](#page-37-1) . . . . . . . . . . . . . . . . . . . . 38 [6.4 Basic Software integration in an Application Software Cluster](#page-38-0) . . . . . 39 [6.5 Functional restrictions](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [6.6 Flashing and Compatibility](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [6.6.1 Severe incompatibilities](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41 [6.6.2 Severe Connection Errors](#page-40-1) . . . . . . . . . . . . . . . . . . . . 41

[5.1 Overview of the example system](#page-23-1) . . . . . . . . . . . . . . . . . . . . . 24 [5.2 Example Extract of Software Clusters](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [5.3 Example Configuration of ECUC](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [5.4 ECUC Configuration of Os High Proxy](#page-26-1) . . . . . . . . . . . . . . . . . . 27 [5.5 File overview](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [5.6 From model to code](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[4.1 Software Clusters in a nutshell](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Design Philosophy, Goals and Non-Goals](#page-13-0) . . . . . . . . . . . 14 [4.2 Relation to EcucPartitions](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3 Assumption on the applicable target ECUs](#page-15-0) . . . . . . . . . . . . . . . . 16 [4.4 Assumption on safety mechanisms](#page-15-1) . . . . . . . . . . . . . . . . . . . . 16 [4.5 Assumption on the to-be-clustered SW system](#page-15-2) . . . . . . . . . . . . . 16 [4.6 Assigning Memory to Software Clusters](#page-16-0) . . . . . . . . . . . . . . . . . 17 [4.7 Assigning Run-time to Software Clusters](#page-18-0) . . . . . . . . . . . . . . . . . 19 [4.8 Service Oriented Communication in Software Clusters](#page-20-0) . . . . . . . . . 21 [4.9 Design hints for clustered systems](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22

[1.1 Objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Scope](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

[A.3 DOC\\_SwCluC\\_SwcHugo\\_SWCD.arxml](#page-53-0) . . . . . . . . . . . . . . . . . 54 [A.4 DOC\\_SwCluC\\_SwcCeline\\_SWCD.arxml](#page-60-0) . . . . . . . . . . . . . . . . . 61 [A.5 DOC\\_SwCluC\\_SwcClaus\\_SWCD.arxml](#page-68-0) . . . . . . . . . . . . . . . . . 69 [A.6 DOC\\_SwCluC\\_SwcCompoAHB\\_SWCD.arxml](#page-77-0) . . . . . . . . . . . . . . 78 [A.7 DOC\\_SwCluC\\_SwcCompoHost\\_SWCD.arxml](#page-88-0) . . . . . . . . . . . . . . 89 [A.8 DOC\\_SwCluC\\_Sys\\_TopLvl\\_SWCD.arxml](#page-97-0) . . . . . . . . . . . . . . . . 98 [A.9 DOC\\_SwCluC\\_Sys\\_SwClusters.arxml](#page-99-0) . . . . . . . . . . . . . . . . . . 100 [A.10 DOC\\_SwCluC\\_Sys\\_Descr\\_TopLvl.arxml](#page-100-0) . . . . . . . . . . . . . . . . . 101 [A.11 DOC\\_SwCluC\\_Sys\\_HWT.arxml](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . 108 [A.12 DOC\\_SwCluC\\_Sys\\_ResPoolCommunicationResources.arxml](#page-108-0) . . . . . 109 [A.13 DOC\\_SwCluC\\_Sys\\_ResPoolServiceResources.arxml](#page-109-0) . . . . . . . . . 110 [A.14 DOC\\_SwCluC\\_Sys\\_ResPoolServiceResourceNeeds.arxml](#page-114-0) . . . . . . 115 [A.15 DOC\\_SwCluC\\_Sys\\_Extr\\_Host.arxml](#page-116-0) . . . . . . . . . . . . . . . . . . . 117 [A.16 DOC\\_SwCluC\\_Sys\\_Extr\\_TopLvl\\_SWCD\\_Host.arxml](#page-122-0) . . . . . . . . . . 123 [A.17 DOC\\_SwCluC\\_Sys\\_Extr\\_AHB.arxml](#page-123-0) . . . . . . . . . . . . . . . . . . . 124 [A.18 DOC\\_SwCluC\\_Sys\\_Extr\\_TopLvl\\_SWCD\\_AHB.arxml](#page-129-0) . . . . . . . . . . 130 [A.19 DOC\\_SwCluC\\_Ecuc\\_EcuC\\_AHB.arxml](#page-130-0) . . . . . . . . . . . . . . . . . 131 [A.20 DOC\\_SwCluC\\_Ecuc\\_Os\\_AHB.arxml](#page-131-0) . . . . . . . . . . . . . . . . . . . 132 [A.21 DOC\\_SwCluC\\_Ecuc\\_SwCluC\\_AHB.arxml](#page-133-0) . . . . . . . . . . . . . . . . 134

[B Referenced Meta Classes](#page-159-0) 160

[C Referenced ECUC Configuration Parameters](#page-185-0) 186

4 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

[C.1 BswM](#page-185-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [C.1.1 BswMRule](#page-185-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [C.1.2 BswMLogicalExpression](#page-187-0) . . . . . . . . . . . . . . . . . . . . 188 [C.1.3 BswMModeRequestPort](#page-189-0) . . . . . . . . . . . . . . . . . . . . . 190 [C.1.4 BswMActionList](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . . . . 191 [C.1.5 BswMAction](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 192 [C.1.6 BswMSwitchPort](#page-191-1) . . . . . . . . . . . . . . . . . . . . . . . . . 192

This explanatory provides additional information to [Software Clusters](#page-5-1) of the AU-

• provide an overview about the technical approach [Software Clusters](#page-5-1)

• explain the utilization of [Software Clusters](#page-5-1) in AUTOSAR Classic Platform

This document discusses only [Software Clusters](#page-5-1) in the **AUTOSAR Classic Plat-**

5 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-4-0"></span>**1 Introduction**

TOSAR Standard.

<span id="page-4-1"></span>**1.1 Objectives**

<span id="page-4-2"></span>**1.2 Scope**

**form**!

The goal of this document is to

• provide some examples

• lists design and feature restrictions

relevant to deploy software on a machine. The full definition is

• connect the [Binary Objects](#page-5-3) deployed on the same

• substitute not locally-available BSW modules in an [Ap](#page-5-5)[plication Software Cluster](#page-5-5), whose interfaces are required for the integrated SW, by so called [Proxy Mod-](#page-6-0)

• implement the VFB communication features between [Software Clusters](#page-5-1) together with RTE with the means

microcontroller cores, memory or peripheral (e.g. communication) devices - and has the ability to execute software applications. The representation of a [machine](#page-5-4) in the AUTOSAR Classic Platform could be done with an [EcuInstance](#page-168-0), but note that this semantic is currently in clarification. Further information is given

data. This binary executable code and data will not be modified

[Software Cluster](#page-5-1)'s [Binary Object](#page-5-3), providing the meta information of a resources and information - so called handles - to

nents, and only selected BSW modules (e.g. a Service module,

the BSW, and especially the micro controller dependent lower

resources of other [Software Clusters](#page-5-1) for bug fixing purpose.

again, before programming it on the target ECU.

of an [RTE Implementation Plug-In](#page-6-1)

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

SwCluC [Software Cluster Connection](#page-5-2)

**Abbreviation / Acronym: Description:**

**Terms: Description:**

binary-identical Bit for Bit identical

The glossary below includes acronyms and abbreviations relevant to Requirements on Software Cluster Connection that are not included in the AUTOSAR Glossary [\[1\]](#page-9-1).

**Table 2.1: Acronyms and Abbreviations**

<span id="page-5-1"></span>Software Cluster A [Software Cluster](#page-5-1) groups all AUTOSAR artifacts that are

<span id="page-5-2"></span>Software Cluster Connection The [Software Cluster Connection](#page-5-2) is the BSW module that provides the features to

<span id="page-5-4"></span>machine A [machine](#page-5-4) consists of a set of computing resources - such as

<span id="page-5-3"></span>Binary Object A set of files, which contains the binary executable code and

<span id="page-5-6"></span>Binary Manifest The [Binary Manifest](#page-5-6) is the well-defined interface of the

<span id="page-5-7"></span>Host Software Cluster The single [Software Cluster](#page-5-1) that contains the major part of

Substitution Software Cluster The single [Software Cluster](#page-5-1) that can override the provided

6 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

layer BSW Modules, e.g. OS and MCAL.

<span id="page-5-5"></span>access such a resource. Application Software Cluster A [Software Cluster](#page-5-1) that mainly contains software compo-

transformers, e.t.c.)

given in document [\[1\]](#page-9-1)

[machine](#page-5-4)

[ules](#page-6-0).

in document [\[1\]](#page-9-1).

[Software Cluster](#page-5-5). A Proxy module itself is split into [High](#page-6-2) [Proxy Module](#page-6-2) and [Low Proxy Module](#page-6-3). The [High Proxy](#page-6-2) [Module](#page-6-2) provides dedicated interfaces for modules in higher layers or same layer, and the functionality to connect them via the [Binary Manifest](#page-5-6) to the [Low Proxy Module](#page-6-3) in the [Host](#page-5-7)

ules to the NVRAM Manager in the [Host Software Clus-](#page-5-7)

implementation, which is not provided by the RTE Generator, but from an additional source (e.g. a Plug-In Generator or a manually

A [Local Software Cluster Communication Plug-In](#page-6-4) is an [RTE Implementation Plug-In](#page-6-1), which handles the communication locally inside a [Software Cluster](#page-5-1). This includes the Transformer handling, if a [DataMapping](#page-168-1) exist for the accord-

A [Cross Software Cluster Communication Plug-In](#page-6-6) is an [RTE Implementation Plug-In](#page-6-1) that handles the communication towards other [Software Clusters](#page-5-1). This includes the Transformer handling, if intra ECU transformation is configured.

[Interface](#page-177-0)s, instantiated in [PortPrototype](#page-178-0)s which are connected to each other; or the sum of all accesses from [BswMod](#page-163-0)[uleEntity](#page-163-0)s to interface elements in a [BswModuleDescrip-](#page-160-0)

[type](#page-184-1)s instantiated in [PortPrototype](#page-178-0)s, which are connected to each other; or the sum of all [VariableAccess](#page-184-0)es to [Vari](#page-184-1)[ableDataPrototype](#page-184-1)s in the [InternalBehavior](#page-172-0); or the sum of all [BswVariableAccess](#page-164-0)es to [VariableDataPrototype](#page-184-1)s

The sum of all [ParameterAccess](#page-176-0)es to [ParameterDataPro](#page-176-1)[totype](#page-176-1)s instantiated in [PortPrototype](#page-178-0)s, which are connected to each other; or the sum of all [ParameterAccess](#page-176-0)es to [ParameterDataPrototype](#page-176-1)s in the [InternalBehavior](#page-172-0).

The sum of all [ServerCallPoint](#page-182-0)s to [operation](#page-165-0)s instantiated in [PortPrototype](#page-178-0)s, which are connected to each other, includ-

stantiated in [PortPrototype](#page-178-0)s, which are connected to each

other, including the associated [triggered runnable](#page-8-0).

in [BswModuleDescription](#page-160-0)s connected to each other.

**Terms: Description:**

<span id="page-6-4"></span>Local Software Cluster Commu-

<span id="page-6-6"></span>Cross Software Cluster Commu-

Parameter Communication

Client Server Communication

nication Plug-In

nication Plug-In

Graph

Graph

<span id="page-6-0"></span>Proxy Module A Proxy Module substitutes a BSW module in an [Application](#page-5-5)

<span id="page-6-7"></span><span id="page-6-3"></span>Os High Proxy A type of Proxy Module implementing Os APIs in the [Applica](#page-5-5)[tion Software Cluster](#page-5-5). Os Low Proxy A type of proxy Module implementing an Os abstraction in the [Host Software Cluster](#page-5-7). NvM High Proxy A type of Proxy Module substituting the NVRAM Manager in the

NvM Low Proxy A type of Proxy Module connecting the NvM High Proxy Mod-

<span id="page-6-1"></span>RTE Implementation Plug-In A [RTE Implementation Plug-In](#page-6-1) is a part of the overall RTE

implemented source code).

ing [Communication Graph](#page-6-5)

<span id="page-6-5"></span>Communication Graph The sum of all [AbstractAccessPoint](#page-159-1)s to elements of [Port-](#page-177-0)

<span id="page-6-8"></span>[tion](#page-160-0)s connected to each other. Data Communication Graph The sum of all [VariableAccess](#page-184-0)es to [VariableDataProto-](#page-184-1)

ing the associated server runnable.

Trigger Communication Graph The sum of all [ExternalTriggeringPoint](#page-171-0)s for [trigger](#page-183-0)s in-

7 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

[Application Software Cluster](#page-5-5).

<span id="page-6-2"></span>[Software Cluster](#page-5-7). High Proxy Module The part of the Proxy Module residing in an [Application](#page-5-5) [Software Cluster](#page-5-5). Low Proxy Module The part of the Proxy Module residing in the [Host Software](#page-5-7)

[Cluster](#page-5-7).

[ter](#page-5-7).

[ModeDeclarationGroupPrototype](#page-174-1)s instantiated in [Port-](#page-178-0)[Prototype](#page-178-0)s, which are connected to each other; or the sum of all [managedModeGroup](#page-164-1)s and [accessedModeGroup](#page-163-1)s to [Mod](#page-174-1)[eDeclarationGroupPrototype](#page-174-1)s in [BswModuleDescrip-](#page-160-0)

*mode manager* is either a software component that provides a p-port typed by a [ModeSwitchInterface](#page-175-1), or a BSW module that defines in its [BswModuleDescription](#page-160-0) a [ModeDeclara](#page-174-1)[tionGroupPrototype](#page-174-1) in the role [providedModeGroup](#page-161-0).

to the [mode user](#page-7-1), using either the [ModeSwitchInterface](#page-175-1) or [providedModeGroup](#page-161-0) and [requiredModeGroup](#page-162-0) [ModeDec-](#page-174-1)

For this purpose, a [mode switch port](#page-7-2) is typed by a [Mod-](#page-175-1)

that depends on modes, is called a mode user. The dependency can occur through a [SwcModeSwitchEvent](#page-183-1)/[BswMod](#page-159-2)[eSwitchEvent](#page-159-2), a [ModeAccessPoint](#page-174-0) for a provided/required [mode switch port](#page-7-2), or a [accessedModeGroup](#page-163-1) for a [providedModeGroup](#page-161-0)/[requiredModeGroup](#page-162-0) [ModeDeclara-](#page-174-1)

[eSwitchEvent](#page-183-1) with *ModeActivationKind* 'entry'; or a [BswSchedulableEntity](#page-164-2) that is triggered by a [BswMod-](#page-159-2)

[eSwitchEvent](#page-183-1) with *ModeActivationKind* 'exit'; or a [BswSchedulableEntity](#page-164-2) that is triggered by a [BswMod-](#page-159-2)

[eSwitchEvent](#page-183-1) with *ModeActivationKind* 'transition'; or a [BswSchedulableEntity](#page-164-2) that is triggered by a [BswMod-](#page-159-2)

[BswSchedulableEntity](#page-164-2), if a particular [Trigger](#page-183-3) is raised. A *trigger sink* has a dedicated require [trigger port](#page-7-3)(s) and / or [requiredTrigger](#page-162-1) [Trigger](#page-183-3)(s) to communicate to the [trig-](#page-7-4)

forms the RTE or *Basic Software Scheduler* if the [Trigger](#page-183-3) is raised. A *trigger source* has dedicated provide [trigger](#page-7-3) [port](#page-7-3)(s) and / or [releasedTrigger](#page-162-2) [Trigger](#page-183-3)(s) to communi-

[eSwitchEvent](#page-159-2) with *ModeActivationKind* 'entry'.

[eSwitchEvent](#page-159-2) with *ModeActivationKind* 'exit'.

[eSwitchEvent](#page-159-2) with *ModeActivationKind* 'transition'.

**Terms: Description:**

Mode Communication Graph The sum of all [ModeAccessPoint](#page-174-0)s and [ModeSwitchPoint](#page-175-0)s to

<span id="page-7-0"></span>[tion](#page-160-0)s connected to each other. mode manager Entering and leaving modes is initiated by a *mode manager*. A

mode switch notification The communication of a mode switch from the [mode manager](#page-7-0)

<span id="page-7-2"></span>[larationGroupPrototype](#page-174-1)s. mode switch port The port for receiving (or sending) a mode switch notification.

<span id="page-7-1"></span>[eSwitchInterface](#page-175-1). mode user An *AUTOSAR SW-C* or *AUTOSAR Basic Software Module*

[tionGroupPrototype](#page-174-1). on-entry ExecutableEntity A [RunnableEntity](#page-179-0) that is triggered by a [SwcMod-](#page-183-1)

on-exit ExecutableEntity A [RunnableEntity](#page-179-0) that is triggered by a [SwcMod-](#page-183-1)

on-transition ExecutableEntity A [RunnableEntity](#page-179-0) that is triggered by a [SwcMod-](#page-183-1)

<span id="page-7-5"></span><span id="page-7-3"></span>trigger port A [PortPrototype](#page-178-0), which is typed by an [TriggerInterface](#page-183-2) trigger sink A *trigger sink* relies on the activation of [RunnableEntity](#page-179-0) or a

<span id="page-7-4"></span>trigger source A *trigger source* administrates the particular [Trigger](#page-183-3), and in-

cate to the [trigger sink](#page-7-5)(s).

8 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

[ger source](#page-7-4)(s).

[BswExternalTriggerOccurredEvent](#page-159-3) or [BswInternal-](#page-159-4)[TriggerOccurredEvent](#page-159-4). In particular cases, the *Trigger Event Communication* or the *Inter Basic Software Schedulable Entity Triggering* is implemented by the *Basic Software Scheduler* as a direct or trusted function call of the [triggered Exe](#page-8-1)[cutableEntity](#page-8-1), by the triggering [ExecutableEntity](#page-170-0).

[TriggerOccurredEvent](#page-171-1) / [InternalTriggerOccurredE](#page-174-2)[vent](#page-174-2); or a [BswSchedulableEntity](#page-164-2) that is triggered by at least one [BswExternalTriggerOccurredEvent](#page-159-3)/ [BswInternal-](#page-159-4)[TriggerOccurredEvent](#page-159-4). In particular cases, the Trigger Event Communication or the *Inter Runnable Triggering* is implemented by RTE or *Basic Software Scheduler* as a direct or trusted function call of the [triggered ExecutableEntity](#page-8-1),

[TriggerOccurredEvent](#page-171-1) or [InternalTriggerOccurredE](#page-174-2)[vent](#page-174-2). In particular cases, the Trigger Event Communication or the *Inter Runnable Triggering* is implemented by RTE as a direct or trusted function call of the *triggered runnable*, by the triggering

vice instance to an ECU using this service instance (Publish/Sub-

message sent by an ECU implementing a service instance to an ECU using this service instance. An ECU can be in the role of the provider (offer a Method) and/or in the role of the consumer

specification of interface and behavior, involving a contract between the provider of the capability and the potential clients.

**Terms: Description:**

triggered BswSchedulableEntity A [BswSchedulableEntity](#page-164-2) that is triggered at least by one

<span id="page-8-1"></span>triggered ExecutableEntity A [RunnableEntity](#page-179-0) that is triggered by at least one [External-](#page-171-1)

<span id="page-8-0"></span>triggered runnable A [RunnableEntity](#page-179-0) that is triggered at least by one [External-](#page-171-1)

<span id="page-8-2"></span>SomeIPEvent SomeIPEvent - a message sent by an ECU implementing a ser-

<span id="page-8-3"></span>SomeIPMethod SomeIPMethod - a remote function which can be invoked via a

(invoke a remote Method). SomeIPService A SomeIPService is a type of operation that has a published

**Table 2.2: Terms**

9 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

runnable.

scribe).

by the triggering [ExecutableEntity](#page-170-0).

<span id="page-9-0"></span>**3 Related Documentation**

AUTOSAR\_TR\_Glossary

<http://www.iso.org>

<span id="page-9-2"></span>[2] Specification of Memory Mapping

<span id="page-9-4"></span>[4] Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

AUTOSAR\_SWS\_MemoryMapping

<span id="page-9-3"></span>[3] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

10 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-9-1"></span>[1] Glossary

<span id="page-10-0"></span>**4 Software Clusters in Classic Platform**

This section provides a compact overview about the general solution approach. Please apologize that further details are only given in the section where the detailed solutions

The approach of [Software Clusters](#page-5-1) in the AUTOSAR Classic Platform, is considering the fact that several ECUs have an inner structure, which is crucial for the SW

<span id="page-10-2"></span>**Figure 4.1: Hierarchy of ECUs, Machines and Software Clusters in a vehicle topology**

11 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

system. This is illustrated in figure [4.1,](#page-10-2) which shows the conceptual meta model:

<span id="page-10-1"></span>**4.1 Software Clusters in a nutshell**

are elaborated.

The topology of a vehicle has several ECUs. One ECU can have 1 to N microcontrollers. Since microprocessors are in scope of AUTOSAR Adaptive Platform, they are not considered here. On one micro controller, 1 to N Machines are hosted. In case of N > 1, those are virtual and share the resources of the micro controller. Furthermore, each Machine owns one BSW Stack, e.g. from AUTOSAR perspective it is an instance

This is considered as state of the art, even if the AUTOSAR Methodology might not be able to describe all details of such setups - not to mention that hypervisors are not

With [Software Clusters](#page-5-1), the overall software of a Classic Platform Architecture is split into independent parts. Each [Software Cluster](#page-5-1) is an independent Build Unit,

12 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

and the result of the cluster specific build processes are the [Binary Objects](#page-5-3).

of a Classic Platform Architecture!

standardized by AUTOSAR.

<span id="page-12-0"></span>**Figure 4.2: Software Cluster Connection in AUTOSAR Layered Software Architecture**

As shown in figure [4.2,](#page-12-0) in a clustered software system the existing Layered Architecture gets extended by one new building block, the Software Cluster Connection.

The [Binary Manifests](#page-5-6) provide the means to connect the [Binary Objects](#page-5-3) de-

13 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

This Software Cluster Connection in turn has three major sub-blocks:

• The [Binary Manifest](#page-5-6)

• The [Proxy Modules](#page-6-0)

ployed on the same machine.

• The Cross Cluster Communication

The Cross Cluster Communication provides the VFB communication features between [Software Clusters](#page-5-1). Note that service interfaces are out of scope, since

The [High Proxy Modules](#page-6-2) substitute non-local BSW modules in [Application](#page-5-5) [Software Clusters](#page-5-5), and implement the connection to the [Low Proxy Modules](#page-6-3) in the [Host Software Cluster](#page-5-7), which then connect to the real BSW Modules. The

The [Host Software Cluster](#page-5-7) contains the major part of the BSW Stack, especially micro controller dependent modules, including the Operating System. This implies that the dynamic behavior of the machine is mainly determined by the [Host Software](#page-5-7) [Cluster](#page-5-7), which implements the scheduling. However, the implementation of the [Application Software Clusters](#page-5-5) needs to conform to the scheduling strategy

In an [Application Software Cluster](#page-5-5), Application Software Components and BSW modules (with strong limitations) can be integrated. Basic Software Modules that are no available locally in an [Application Software Cluster](#page-5-5), but whose interfaces are required for the integrated software, are substituted by [Proxy Modules](#page-6-0).

Some RTE features might be restricted, since the implementations of those features do not scale, or may have unintended side effects to other [Software Clusters](#page-5-1). For instance, synchronous client server calls cross [Software Clusters](#page-5-1) require full context decoupling, where the impact to overall schedule is hard to foresee in a single

The BSW Software is still reachable by synchronous client server calls. The implementation of the Multi Core Basic Software distribution concept is considered as prerequisite for scalability and good performance for SW systems applying [Software](#page-5-1)

The goal of [Software Clusters](#page-5-1) is to provide flexibility for design and implementation of an AUTOSAR system and, by modularization, make it possible to localize the impact of a change in one cluster. Some architectural changes can be introduced step wise, and certain implementation changes no longer require a rebuild of the complete software. It is explicitly not the goal, to support every possible usecase and solve every

While [Software Clusters](#page-5-1) make it possible to reduce the rate of change, it is still possible to rebuild every [Software Cluster](#page-5-1), including the [Host Software](#page-5-7) [Cluster](#page-5-7). Some usecases will be solved only partially by this concept (or not at all), and still require a change to the BSW and a rebuild of the [Host Software Cluster](#page-5-7). The features in this concept will make changes to the BSW easier, so it might even be that the [Host Software Cluster](#page-5-7) is rebuilt more often than before. But instead of

rare, large changes to the BSW, the concept enables frequent, smaller changes.

14 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

[High Proxy Modules](#page-6-2) exposes the same interface as the real BSW Module.

the access to BSW modules is provided via the [Proxy Modules](#page-6-0).

of the [Host Software Cluster](#page-5-7).

[Software Cluster](#page-5-1) scope.

<span id="page-13-0"></span>**4.1.1 Design Philosophy, Goals and Non-Goals**

possible problem, or to reinvent the Adaptive Platform.

[Clusters](#page-5-1).

The [Software Cluster](#page-5-1) concept targets microcontrollers, which typically are very resource constrained. Therefore, it is important that this concept adds as little overhead as possible. Simply put: you only pay for what you use, but you also only get what you pay for. The relation between [Software Clusters](#page-5-1) and EcucPartitions is one

EcucPartitions offer the possibility to separate functions. Since they are implemented using OSApplications, separation of memory accesses and of runtime behavior can be achieved to a certain degree. On the other hand, the execution of multiple OSApplications also causes a relatively large overhead, requiring task switches (which can take hundreds of processor cycles) and additional administrative overhead (depending on the current and next task, it might be required to change the execution level, reconfigure the MPU, etc.). With a growing number of EcucPartitions, this overhead can become significant. Therefore, it is possible to reuse one EcucParti-

At the same time, a system designer wants to combine functions from different Ecuc-Partitions inside one cluster. This might be the case with large features, where some parts carry different ASIL requirements, or if OBD relevant parts should be separated from those that are not OBD relevant. For example, a brake function cluster might contain functions from different ASIL levels. Some actuate the brake and are safety relevant, but others, like a function that evaluates how smooth the ride is, are not safety relevant. Therefore, one [Software Cluster](#page-5-1) can contain multiple Ecuc-

To fulfill both of these requirements, it is possible to have multiple EcucPartitions in one [Software Cluster](#page-5-1) and to share an EcucPartitions between several [Soft-](#page-5-1)

If an EcucPartition is shared between [Software Clusters](#page-5-1), at runtime there is no way to enforce the separation between the Software Components from different [Software Clusters](#page-5-1) it contains. But there is still a slight benefit, because the [Software Clusters](#page-5-1) are separated logically and by memory address regions. Some violations could be detected not at runtime, but by static checks outside the ECU. For a given piece of code, the range of allowed memory regions and used features is much smaller. If static check tools would take this into account, it would make static checks

If the constrained resources allow, it is preferable not to share EcucPartitions between [Software Clusters](#page-5-1), since this provides a better separation between [Soft](#page-5-1)[ware Clusters](#page-5-1). Unfortunately, in practice this often cannot be avoided, so the goal

15 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-14-0"></span>**4.2 Relation to EcucPartitions**

tion in multiple [Software Clusters](#page-5-1).

[ware Clusters](#page-5-1) (n:m relation).

or proofs about the software easier.

should be to minimize this sharing as much as possible.

area where this is evident.

Partitions.

<span id="page-15-0"></span>**4.3 Assumption on the applicable target ECUs**

this usually uses rare resources of micro controller.

<span id="page-15-1"></span>**4.4 Assumption on safety mechanisms**

hardware (ECC RAM, suitable FID rates, etc.)

methods to ensure such separation.

constrains to the elaborated specifications.

shall aim for loose coupling.

considered by the standardized solution.

tecture or higher.

Clustering a Classic Platform architecture shall work with state-of-the-art micro controllers. This means on one hand that enough resources especially w.r.t. RAM, ROM and CPU-Cores and their calculation power exist. This might also imply a 32-bit archi-

On the other hand, a utilization of the concepts and features on today's existing platforms are in scope, supporting various optimizations. For instance, a general software separation of [Software Clusters](#page-5-1) by hardware features should be avoided since

Targets with Memory Management Units are out of scope or at least are not especially

The AUTOSAR CP Architecture assumes that communication local to an ECU utilizing RAM is safe. Therefore, the communication between [Software Clusters](#page-5-1) on the same machine is also considered as safe. Integrity of machine local communication is ensured by the usage of partitions (with memory protection) and sufficiently reliable

This means spatial and temporal separation of software needs to be implemented on the target microcontroller, based on the already introduced concept of partitions in the AUTOSAR Classic Platform architecture. This concept does not introduce additional

Note: The numbers given in this chapter shall only express the rough magnitude to indicate a certain complexity. This framework was used in the concept development to prioritize sub-features, optimization capabilities, and to discuss acceptable restrictions of the solution. Nevertheless, in case of accepted restrictions, those will be part as

The Software Components, which are mapped to different [Software Clusters](#page-5-1),

'In computing and systems design, a loosely coupled system is one in which each of its components has, or makes use of, little or no knowledge of the definitions of other separate components. Subareas include the coupling of classes, interfaces, data, and

The concept assumes that the number of interfaces across [Software Clusters](#page-5-1) is much smaller than the total number of interfaces between Software Components.

16 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

services.' (See Wikipedia 'Loose coupling is the opposite of tight coupling.')

<span id="page-15-2"></span>**4.5 Assumption on the to-be-clustered SW system**

This could be condensed into some rough estimate that the interface data of [Soft](#page-5-1)[ware Clusters](#page-5-1) should be at least a factor of 10 smaller than the internal data flow (approx. 3k/machine). Preferably, interfaces should be well defined and rather stable, nevertheless a change of interfaces during the development time is explicitly supported

Beside the static interfaces, the different [Software Clusters](#page-5-1) shall have only have loose timing dependencies. Basically, the same design goals as for the parallelization

In general, a system designer has to keep in mind that any dependency between

• required execution orders needs to be agreed between [Software Cluster](#page-5-1) providers and ensured during the [Software Cluster](#page-5-1) integration on a machine

• required execution order needs to be ensured by the [Software Cluster](#page-5-1) inte-

But those cross [Software Cluster](#page-5-1) dependencies are contradicting the goals of in-

The number of [Software Clusters](#page-5-1) on a physical microcontroller shall be in the area of 2 to 20. But with a growing number of [Software Clusters](#page-5-1) - considering the absence of virtual memory (MMU) - the fragmentation of memory will increase. This fragmentation depends only on the number of [Software Clusters](#page-5-1) and their required partitions, regardless of the number of machines. In any case, the precise

number needs to be crosschecked with the capabilities of the physical hardware.

The software inside an [Application Software Cluster](#page-5-5) does not use or imple-

It is assumed to be mainly control loop SW - usually time driven, but may also react on

Typically, the overall memory of microcontrollers is composed out of different memory types each serving for a specific purpose (e.g. RAM, FLASH program ROM, FLASH data ROM)). In addition, a specific segment of a memory type may have different performance for different use cases (e.g. access speed might be different for different microcontroller cores.) Splitting a monolithic CP software architecture into individual

17 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

by this concept.

and multi-core designs apply. E.g.

• avoid synchronous interactions

• interfaces need to be negotiated

• avoid strict executions orders between Software Clusters

[Software Clusters](#page-5-1) has to be solved at a higher level. E.g.

dependent development, test and release of Software Clusters!

<span id="page-16-0"></span>**4.6 Assigning Memory to Software Clusters**

• avoid strict sequences

gration on a machine

a limited number of sporadic events.

ment interrupts.

buildable units requires that each [Software Cluster](#page-5-1) provider has a clear notion which memory can be used for which purpose. Since microcontrollers typically do not support memory virtualization, it is not only required to agree on the amount of

The machine architect splits the overall memory into logical memory slots and belonging directions for which purpose such memory slot can be used. Those directions correspond to the physical properties of such memory slots (e.g. .RAM or FLASH) but also to the software partitioning (e.g. spatial separation by MPU), functional grouping

<span id="page-17-0"></span>**Figure 4.3: Assignment of memory to Software Clusters**

The figure [4.3](#page-17-0) illustrates the principle how different memory gets assigned to the Soft-

Each [Software Clusters](#page-5-1) gets now different memory slots assigned depending on the predicted memory consumption of the contained functionality and the required type of memories. Such an assignment can be directly transferred to a link-locate file and an initial configuration of the AUTOSAR Memory Mapping. The [Software Clus](#page-5-1)[ter](#page-5-1) specific link-locate file ensures, that the [Software Cluster](#page-5-1) specific build only

18 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

memory, but also on the specific address ranges.

The suggested methodology works as following:

ware Clusters.

(e.g. memory of calibration data set) and performance goals.

allocates memory which is reserved for this Software Cluster. The initial configuration of the AUTOSAR Memory Mapping in turn can define the MemMapAddressing-ModeSets with the configuration of pragmas controlling the assignment of code and

In addition to the static memory usage, the stack usage needs to be considered. Please note that a [Host Software Cluster](#page-5-7) calls the 'Proxy' OS Tasks of the [Applica](#page-5-5)[tion Software Cluster](#page-5-5) which in turn can invoke functions of BSW in the [Host](#page-5-7) [Software Cluster](#page-5-7). Due to this common call graph a stack estimation and dimensioning has to consider the software architecture of [Host Software Cluster](#page-5-7) and

First of all, please be aware that the use case 'freedom from unintended side effects' in a clustered system is different from 'freedom from interference' as a safety goal of ISO26262 [\[3\]](#page-9-3). The safety considerations usually assume first a design for coexistence and later apply measures to avoid interference, or at least to have a safe detection and

With the native means of an AUTOSAR OS, it is almost impossible to create a schedule, which guarantees a complete 'freedom from unintended side effects' between various software sub systems. In a pure priority-based scheduling, it is always possible to occupy more calculation time on a given priority level, than is acceptable for other functionalities on the same or a lower priority. This can only be strictly avoided, by assigning a distinct set of OS Tasks on a dedicated core to each software sub system,

Consequently, managing a distributed development with [Software Clusters](#page-5-1) requires the upfront design of an overall schedule, and the management of calculation time budgets in such a schedule. In practical use, it is also required to maintain such a design over the development time, in order to react to changing scheduling demands

With the concept of proxy tasks, an [Application Software Cluster](#page-5-5) has already well-defined entry points, called dispatch entry points. Those dispatch entry points need to be qualified by timing properties, like trigger conditions (e.g. a periodic occurrence), *jitter*, or *maximum execution time*. Since those dispatch entry points can be described with the AUTOSAR Timing Extensions [\[4\]](#page-9-4), a formal description of such

With this approach, it is possible to give a dynamic framework architecture to the different [Software Cluster](#page-5-1) providers, against which they can prove their integration. This proof can be done by static code analyses, and real runtime measurements. A run-time estimation based on static code analysis has the advantage that a first proof

19 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

variables to linker sections.

Further details can be found in document [\[2\]](#page-9-2).

failure reaction in case of interference.

or identified problems.

timing properties is possible.

the individual [Application Software Cluster](#page-5-5) in common.

<span id="page-18-0"></span>**4.7 Assigning Run-time to Software Clusters**

which very likely is not affordable in terms of resources.

of dynamic architecture boundaries (e.g. the time budget of proxy task) can be already

The online monitoring of those runtime budgets is currently not standardized in AU-

Nonetheless, if software gets integrated in a common AUTOSAR OS schedule, the software design and implementation need to support this coexistence. For example, the maximum runtime of [RunnableEntity](#page-179-0)s shall be smaller than the expected mini-

Additionally to the aspect of software scheduling, the functional impact of communication behavior needs to be taken into consideration. Depending on the executed algorithm, it might have severe impact on the output, whether the input signals from the actual calculation (N), or the ones from the previous calculation (N-1) are taken. Worst-case, the behavior even fluctuates between these two cases, which in turn can

In a clustered system (assuming that the task system is shared), the total runtime of OS Tasks, and also the exact point of time when a specific Runnable is executed in an OS Task, frequently changes with each integration of new [Software Cluster](#page-5-1) versions. This jeopardizes the approach to localize the functional impact to the changed Software

The Logical Execution Time (LET) can support to ensure a stable software behavior, by abstracting the physical execution. In brief, the concept of LET splits the overall schedule into so called Logical Execution Time frames. A LET frame starts with its release point, and ends with its termination point. The communication of software located to different LET frames is executed only at the terminate point of the sending

<span id="page-19-0"></span>**Figure 4.4: LET based communication versus classical communication**

Figure [4.4](#page-19-0) illustrates a simple data flow between two Runnables Rp and Rr. For simplicity, it is assumed that both are executed on OS Tasks executed on different cores, but similar situations can also occur in preemptive systems on the same core. The

20 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

TOSAR, but could be implemented as vendor-specific functionality with CDDs.

done without any running software.

add jitter to the calculated output.

Cluster.

mum response time in a non-preemptive schedule.

LET frame and the release point of the receiving LET frame.

point in time, at which they finish executing, jitters, which is shown by the hatched area. In Scenario 1, Rp is executed after Rr. Hence, Rc observes the values from Rp's execution N-1 (also called backward data flow). In Scenario 2, Rp is executed before Rr. Hence, Rc observes the values from Rp's actual execution N (also called forward data flow). With the application of LET, for both scenarios a deterministic backward

Changing requirements or general software rework may require a [Software Clus](#page-5-1)[ter](#page-5-1) to offer- and or consume additional or different [SomeIPEvent](#page-8-2)s or [SomeIP-](#page-8-3)[Method](#page-8-3)s. In contrast to conventional signal based communication, the PDUs which contain the serialized [SomeIPEvent](#page-8-2)s / [SomeIPMethod](#page-8-3)-arguments respectively return values are actively controlled by mode management. This means that only after requesting a service, the PDU is actually transported from- and to the application SW-C via the BSW stack. Changes in the set of [SomeIPEvent](#page-8-2)s or [SomeIPMethod](#page-8-3)s that a [Software Cluster](#page-5-1) provides or consumes hence require changes in the mode management. When it is not possible or desirable to build a new version of the [Host](#page-5-7) [Software Cluster](#page-5-7), changes can also brought in by a mix of pre-prepared configuration elements and post-build configuration of the [Host Software Cluster](#page-5-7). Since the general pattern in mode management is identical for all service oriented communication, parts can be re-used. Configuration elements that have to be created already

• A set of wildcard BswMModeRequest- and BswMSwitchPort for new [SomeIPEvent](#page-8-2)s or [SomeIPMethod](#page-8-3)s. These ports exist to already have the possibility to issue- and receive mode changes. Initially, they are not used. Later on, modes bound to specific [SomeIPEvent](#page-8-2)s or [SomeIPMethod](#page-8-3)s are assigned

• The [BswMRule](#page-185-3)s and [BswMLogicalExpression](#page-187-1)s which evaluate the modes

• All potential [BswMAction](#page-191-2)s to request- and release the Sd [SomeIPEvent](#page-8-2) or

• The BswM mode declaration groups relevant for service oriented communication

The actual modification is a post-build modification of the [BswMActionList](#page-190-1)s. Here

21 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

• bind a mode change to one of the wildcard [BswMSwitchPort](#page-191-3)s

<span id="page-20-0"></span>**4.8 Service Oriented Communication in Software Clusters**

data flow is guaranteed.

during initial configuration(pre-compile) are:

[SomeIPMethod](#page-8-3) states.

set by the wildcard [BswMModeRequestPort](#page-189-1)

BswM actions can be added- and/or removed that:

• request [SomeIPEvent](#page-8-2)s or [SomeIPMethod](#page-8-3)s.

to them.

<span id="page-21-0"></span>**4.9 Design hints for clustered systems**

behavior.

ing resource.

[isMandatory](#page-168-3) is not set.

Component.

introducing them adds only few additional design considerations.

Since the [Software Cluster](#page-5-1) concept builds on existing technologies and concepts,

If a cross cluster interface cannot be connected, the RTE method call (for example Rte\_IRead) will return RTE\_E\_UNCONNECTED and the output value will be the Com-

The notion that required ports might not be connected, already exists in systems that do not use Software Clusters. However, in some domains, this behavior is not used and some developers might assume that the interfaces they require are always present. It is therefore important to evaluate the impact of unconnected interfaces on those

1. The SW-C is not affected, if the input value is the init value. In this case, the SW-C can be used as-is. Example: the init value is a reserved value with neutral

2. The SW-C can function with the input value, but has to distinguish between the init value and other values. In this case, the SW-C should react to the RTE\_E\_UNCONNECTED return value. Example: the init value is a maximum value

3. The SW-C cannot function without the input value. In this case, the attribute [Cp-](#page-168-2)[SoftwareClusterResource](#page-168-2).[isMandatory](#page-168-3) should be set for the correspond-

In the last case, [SWS\_SwCluC\_00050] specifies that, if a single mandatory interface on a Software Component cannot be connected, the whole cluster containing that Software Component will stay unconnected. This avoids situations, in which the Software Components integrated in a [Software Cluster](#page-5-1) work with partly alive interfaces. It also avoids consecutive faults, for example if the reading Software Component calculates a faulty output value that is then read by another Software

The [CpSoftwareClusterResource](#page-168-2).[isMandatory](#page-168-3) attribute is set at system design time, when assigning Software Components to Clusters. It might also be required to convey this information at component design or implementation time. To indicate this, [VariableAccess](#page-184-0).[scope](#page-184-2) can be set to communicationIntraPartition.

It is recommended that architecture tools warn, if [VariableAccess](#page-184-0).[scope](#page-184-2) is set to communicationIntraPartition, but [CpSoftwareClusterResource](#page-168-2)[.](#page-168-3)

Sidenote: Since [Software Clusters](#page-5-1) can share EcucPartitions, it is possible that some cross cluster communication happens within the same partition (crosscluser, but intra-partition). Therefore, there is a slight semantic difference between cross partition and cross cluster. However, due to the flexibility introduced by software

22 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Spec.initValue (for example [NonqueuedSenderComSpec](#page-175-2).[initValue](#page-175-3)).

Software Components, who participate in cross cluster communication.

There are three ways, in which this can affect a Software Component:

and the component should not use this value in its calculations.

clusters, it is generally not possible to assure that a cross cluster interface will never cross a partition border. So it should be assumed that cross cluster communication might potentially also be cross partition. Therefore, it was decided to use the existing value communicationIntraPartition, instead of introducing a special value for

23 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

communication within a cluster.

**Compo\_Cluster Host**

IF\_Hugo

**Claus Celine**

<span id="page-23-2"></span>AUTOSAR Concept CONC\_670 Classic Platform Flexibility 31 Mar 2020 2

<span id="page-23-0"></span>**5 Software Clusters Example**

<span id="page-23-1"></span>**5.1 Overview of the example system**

**Compo\_ClusterAHB Anton Hugo**

IF\_Anton

**Bernd**

OsTask\_50ms OsTask\_10ms

The example consists of 2 Software Compositions:

• SwClu\_AHB, which contains Compo\_AHB

• SwClu\_Host, which contains Compo\_Host

Disp\_50ms\_Ph1 Disp\_50ms\_Ph2 Disp\_10ms\_Ph1 Disp\_10ms\_Ph2

folder of Concept-670.

OS-Hi-Proxy

OS-Low-Proxy

Top-Level view.

There are 2 [Software Clusters](#page-5-1):

ProxyT\_50ms ProxyT\_10ms

OsBaseSocket\_AHB

Cluster Definition

The system model, coresponding to this example, can be found in the supplementary

**TopLvl**

IF\_Bernd IF\_Celine

**Figure 5.1: Overview of the example model**

Each of them have Providing and Requiring Ports, some of which are connected on

They are described separately, based on the neccessary System Elements. Of course, in a real system, a cluster would usually contain several Software Compositions.

24 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

As shown in figure [5.1,](#page-23-2) the 2 [Software Clusters](#page-5-1) have the following interfaces:

• IF\_Celine; ports connected from SwClu\_Host to SwClu\_AHB

• IF\_Bernd; ports connected from SwClu\_AHB to SwClu\_Host

• Compo\_AHB, with 3 Software Components: Anton, Hugo and Bernd

• Compo\_Host, with 2 Software Components: Claus and Celine

• IF\_Hugo; open requiring port on SwClu\_Host

• IF\_Anton; open providing port on SwClu\_AHB

[ware Cluster](#page-5-1) AHB.

[ware Clusters](#page-5-5):

• OsTask\_10ms:

• OsTask\_50ms:

mapped to these 2 proxy tasks.

[Cluster](#page-5-1) AHB.

folder of Concept-670.

Figure [5.1](#page-23-2) also shows the relevant service dependencies, through which a properly configured [Host Software Cluster](#page-5-7) and its operating system can run the [Soft-](#page-5-1)

For the required Os Services, the proxy pattern for Os is used. In that example, the base configuration consists of 2 OsTasks: OsTask\_50ms and OsTask\_10ms. Each of the tasks has 2 entry-points for the so called dispatchers in the [Application Soft-](#page-5-5)

In the [Software Cluster](#page-5-1) AHB, there is a local implementation for the Os, following the [Os High Proxy](#page-6-7) pattern, with the 2 proxy tasks: ProxyT\_10ms and ProxyT\_50ms. The matching timing events, from the Software Component's TimingEvents, are

Not shown in the picture [5.1,](#page-23-2) is the OsBaseSocket\_AHB and BaseConfigCheck\_AHB. The OsBaseSocket\_AHB is used for initial setup of the [Software Cluster](#page-5-1)'s AHB local OsProxy. The BaseConfigCheck\_AHB is used to ensure that the configuration, implemented by the [Host Software Cluster](#page-5-7), fulfills the needs of the [Software](#page-5-1)

All dependencies between the [Software Clusters](#page-5-1) are described in the RessourcePool. In this example, there are Communication-Ressources based on the S/R

With all these settings, the system design for this example is complete. As mentioned in the beginning, the coresponding system model can be found in the supplementary

Based on the example system Model, it is possible to generate a cluster extract of the two [Software Clusters](#page-5-1) SwClu\_Host and SwClu\_AHB. Through this step, the

25 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**–** Disp\_10ms\_Ph1 (Dispatcher for 10ms Task, phase 1)

**–** Disp\_10ms\_Ph2 (Dispatcher for 10ms Task, phase 2)

**–** Disp\_50ms\_Ph1 (Dispatcher for 50ms Task, phase 1)

**–** Disp\_50ms\_Ph2 (Dispatcher for 50ms Task, phase 2)

Ports, Service-Ressources for the Os and configuration dependencies.

<span id="page-24-0"></span>**5.2 Example Extract of Software Clusters**

system will be split into two separate parts:

**ClusterView\_Host**

**Claus**

AUTOSAR Concept CONC\_670 Classic Platform Flexibility 31 Mar 2020 3

**Figure 5.2: Overview of the Software Cluster Extract**

Similar to the EcuExtract mechanism, each [Software Cluster](#page-5-1) will be extracted from the system, and described on its own. In addition to that, the dependencies are referenced from the common RessourcePool. The main parts of such an extract

with their corresponding mappings. The first three items are already present for an

This concept uses the analogy to the EcuExtract mechanism, as the task is basically the same. The aim was that it should be possible to reuse the currently available tools

In the example model, you can find ARXML-examples for each [Software Cluster](#page-5-1).

26 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

How to come to a Cluster Extract?

**ClusterView\_AHB**

**Hugo**

**Bernd**

• Software Components

• Software Compositions

• Software Clusters

• COM-Ressources

• Service-Needs

• Toplevel Root Composition

• CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE

EcuExtract, while the rest is specific to [Software Clusters](#page-5-1).

and toolchains for configuration and generation, with only minor changes.

**Anton**

are:

Integration Guideline AUTOSAR CP R22-11

**Celine**

<span id="page-26-0"></span>**5.3 Example Configuration of ECUC**

<span id="page-26-1"></span>**5.4 ECUC Configuration of Os High Proxy**

implementated via RIPS-plugin.

To enable the generation and implementation of the service layer of a [Software](#page-5-1) [Cluster](#page-5-1), also new ECU Configuration elements (EcuC) are introduced with this concept. In this example, the configuration describes the settings of the [Os High Proxy](#page-6-7) and the BinaryManifest, as well as the attributes of the [Software Clusters](#page-5-1) itself. Such attributes could be: the type of the [Software Clusters](#page-5-1), its connection settings, or settings needed by the build environment, like compiler flags. It also configures the Software Cluster Communications Layer, e.g. whether or not it is

The example ARXMLs show a basic configuration of the [Os High Proxy](#page-6-7), which consists of the Os Task configuration for the proxy-tasks ProxyT\_10ms and ProxyT\_50ms, and their settings for Priority, Period, Schedule and Activation. Also, an OsApplication

27 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

"Core1QM" is configured there, to define the same context for both tasks.

Component

PlatformBase\_Types.arxml x x x x Platform\_Types.arxml x x x x

[DOC\\_SwCluC\\_Sys\\_HWT.arxml](#page-107-1) x x x

[DOC\\_SwCluC\\_SwcAnton\\_SWCD.arxml](#page-41-2) x x x x [DOC\\_SwCluC\\_SwcBernd\\_SWCD.arxml](#page-45-1) x x x x [DOC\\_SwCluC\\_SwcHugo\\_SWCD.arxml](#page-53-1) x x x x [DOC\\_SwCluC\\_SwcCeline\\_SWCD.arxml](#page-60-1) x x x x [DOC\\_SwCluC\\_SwcClaus\\_SWCD.arxml](#page-68-1) x x x x [DOC\\_SwCluC\\_SwcCompoAHB\\_SWCD.arxml](#page-77-1) x x x x [DOC\\_SwCluC\\_SwcCompoHost\\_SWCD.arxml](#page-88-1) x x x x [DOC\\_SwCluC\\_Sys\\_TopLvl\\_SWCD.arxml](#page-97-1) x x x x [DOC\\_SwCluC\\_Sys\\_SwClusters.arxml](#page-99-1) x x x

[DOC\\_SwCluC\\_Sys\\_Descr\\_TopLvl.arxml](#page-100-1) x

[DOC\\_SwCluC\\_Sys\\_Extr\\_Host.arxml](#page-116-1) x

[DOC\\_SwCluC\\_Sys\\_Extr\\_AHB.arxml](#page-123-1) x

[DOC\\_SwCluC\\_Ecuc\\_EcuC\\_AHB.arxml](#page-130-1) x [DOC\\_SwCluC\\_Ecuc\\_Os\\_AHB.arxml](#page-131-1) x [DOC\\_SwCluC\\_Ecuc\\_SwCluC\\_AHB.arxml](#page-133-1) x

[DOC\\_SwCluC\\_Sys\\_ResPoolCommunicationResources.arxml](#page-108-1) x x x x [DOC\\_SwCluC\\_Sys\\_ResPoolServiceResources.arxml](#page-109-1) x x x x [DOC\\_SwCluC\\_Sys\\_ResPoolServiceResourceNeeds.arxml](#page-114-1) x x x x

[DOC\\_SwCluC\\_Sys\\_Extr\\_TopLvl\\_SWCD\\_Host.arxml](#page-122-1) x

[DOC\\_SwCluC\\_Sys\\_Extr\\_TopLvl\\_SWCD\\_AHB.arxml](#page-129-1) x

AUTOSAR\_MOD\_ECUConfigurationParameters.arxml x x x x x

**Table 5.1: Mapping of files to methodology steps**

28 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Resource

 Pool ECU\_SYSTEM\_DESCRIPTION

SW\_CLUSTER\_SYSTEM\_DESCRIPTION

SW\_CLUSTER\_SYSTEM\_DESCRIPTION

ECU

configuration

 AHB

 AHB

 Host

 Models

To ease the creation and maintenance of the example, the model is split into several files. In addition, this file split is used to compose the mode to the different steps in the methodology. The table describes which files have to be used to get the complete

<span id="page-27-0"></span>**5.5 File overview**

model of a methodology step.

This section shall illustrate how the AUTOSAR model of a [Software Cluster](#page-5-1) is

As previously described, three Software Components are integrated in the [Software](#page-5-1)

All are instantiated in the [CompositionSwComponentType](#page-165-1) SwcCompoAHB ([DOC\\_-](#page-77-1) [SwCluC\\_SwcCompoAHB\\_SWCD.arxml](#page-77-1) ) that is used to describe the application software of AHB. A [CpSoftwareCluster](#page-167-0).[swComponentAssignment](#page-167-1) exists for

For each [dataElement](#page-182-1), a [CpSoftwareClusterCommunicationResource](#page-167-2) [\(](#page-109-1) [DOC\\_SwCluC\\_Sys\\_ResPoolServiceResources.arxml](#page-109-1)) describes the [Software](#page-5-1)

In the ECU\_SYSTEM\_DESCRIPTION System\_TopLvl ([DOC\\_SwCluC\\_-](#page-100-1) [Sys\\_Descr\\_TopLvl.arxml](#page-100-1)), the according [dataElement](#page-182-1) instances are mapped via a [PortElementToCommunicationResourceMapping](#page-176-2). In the ECU\_SYSTEM\_DESCRIPTION System\_TopLvl, the mapping is consistently defined at the [PPortPrototype](#page-176-3) side, if a [PPortPrototype](#page-176-3) is available in a [Data Commu-](#page-6-8)

Please note [dataElement](#page-182-1) Celine, mapped at PP\_Celine of SwcCompoHost.

In the SW\_CLUSTER\_SYSTEM\_DESCRIPTION AHB ([DOC\\_SwCluC\\_Sys\\_Extr\\_-](#page-116-1) [Host.arxml](#page-116-1)) - which is an extract of ECU\_SYSTEM\_DESCRIPTION System\_TopLvl - the mappings are transformed to the [PortPrototype](#page-178-0)s, which are available in the

Please note [dataElement](#page-182-1) Celine, mapped now at RP\_Celine of SwcCompoAHB.

In the ECU configuration phase of [Software Cluster](#page-5-1) AHB, the [Data Communi](#page-6-8)[cation Graphs](#page-6-8) of the [dataElement](#page-182-1)s Celine, Bernd, and Anton are assigned to

29 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

the [Cross Software Cluster Communication Plug-In](#page-6-6) Gr8Xcc.

handled over the different methodology steps, and finally processed in the code.

• SwcAnton ([DOC\\_SwCluC\\_SwcAnton\\_SWCD.arxml](#page-41-2))

• SwcBernd ([DOC\\_SwCluC\\_SwcBernd\\_SWCD.arxml](#page-45-1))

• SwcHugo ([DOC\\_SwCluC\\_SwcHugo\\_SWCD.arxml](#page-53-1))

SwClu\_AHB ([DOC\\_SwCluC\\_Sys\\_SwClusters.arxml](#page-99-1)).

• RP\_Celine, [dataElement](#page-182-1) Celine

• PP\_Bernd, [dataElement](#page-182-1) Bernd

• PP\_Anton, [dataElement](#page-182-1) Anton

are delegated by SwcCompoAHB.

scope of [Software Cluster](#page-5-1) AHB.

[Cluster](#page-5-1) related properties.

[nication Graph](#page-6-8).

From these Software Components, three [dataElement](#page-182-1)s in the ports

<span id="page-28-0"></span>**5.6 From model to code**

[Cluster](#page-5-1) AHB:

Due to this configuration, the according RTE APIs are using the RTE Implementation Plug-In Services, when communication cross Cross Software Clus-

<sup>1</sup> Std\_ReturnType Rte\_Write\_SwcAnton\_PP\_Anton\_Anton(Type\_Anton data)

<sup>5</sup> /\* write to Software Cluster local communication buffer \*/

<sup>9</sup> status = Rte\_Rips\_Gr8Xcc\_Write\_SwcAnton\_CGI\_Anton(data);

<sup>1</sup> Type\_Celine Rte\_DRead\_SwcBernd\_RP\_Celine\_Celine(void)

<sup>3</sup> return Rte\_Rips\_Gr8Xcc\_DRead\_SwcBernd\_CGI\_Celine();

The Gr8Xcc [Cross Software Cluster Communication Plug-In](#page-6-6) can imple-

Rte\_Rips\_Write in [Cross Software Cluster Communication Plug-In](#page-6-6)

ment the related RTE Implementation Plug-In Services as follows:

<sup>1</sup> Std\_ReturnType Rte\_Rips\_Gr8Xcc\_Write\_SwcAnton\_CGI\_Anton(

<sup>5</sup> /\* sendIndication = none, no indication of send operations \*/

30 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Rte\_Rips\_GlobalCopy\_CGI\_Anton\_Type data)

ters.

**Example 5.1**

<sup>2</sup> {

4

7

10

or

<sup>12</sup> }

**Example 5.2**

<sup>2</sup> {

<sup>4</sup> }

**Example 5.3**

Gr8Xcc:

<sup>2</sup> {

4

Rte\_Write in software component SwcAnton:

<sup>3</sup> Std\_ReturnType status = RTE\_E\_OK;

<sup>6</sup> Rte\_Buffer\_000000\_Anton = data;

Rte\_DRead in software component SwcBernd:

<sup>3</sup> Std\_ReturnType status = RTE\_E\_OK;

<sup>6</sup> SwCluC\_Xcc\_Buffer\_Anton = data;

<sup>8</sup> return status;

<sup>7</sup> /\* writing data is always successful \*/

<sup>8</sup> /\* write to Xcc Plug-In \*/

<sup>11</sup> return status;

The Rte\_Rips\_Write updates the data buffer used for cross cluster communication:

<sup>1</sup> Rte\_Rips\_GlobalCopy\_CGI\_Bernd\_Type SwCluC\_Xcc\_Buffer\_Bernd = 123u;

In case of reading the data, the relation to the [Binary Manifest](#page-5-6) becomes also visi-

Rte\_Rips\_DRead in [Cross Software Cluster Communication Plug-In](#page-6-6)

SwCluC\_BManif\_GetHandle\_rXccBasicSR\_Celine\_dataBuffer());

Please note that Rte\_Rips\_DRead just takes the data reference from [Binary Man](#page-5-6)[ifest](#page-5-6), without checking if the related Resource Entry in the [Binary Manifest](#page-5-6)

This is possible, since the [Cross Software Cluster Communication Plug-In](#page-6-6) creates a default data instance, and puts this as a default data value into the [Binary](#page-5-6)

Default data instance [Cross Software Cluster Communication Plug-In](#page-6-6)

<sup>1</sup> const Rte\_Rips\_GlobalCopy\_CGI\_Celine\_Type SwCluC\_Xcc\_Default\_Celine =

Therefore, the SwCluC\_BManif\_GetHandle API either returns the reference to the data buffer in the connected [Software Cluster](#page-5-1), or the reference to the default data instance of the own [Software Cluster](#page-5-1) AHB, in case no connection was possible.

It is the task of the [Cross Software Cluster Communication Plug-In](#page-6-6) functionality, to configure the Resource Entrys needed in the [Binary Manifest](#page-5-6), so that the Cross Software Cluster Communication works. Such a configuration

31 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**Example 5.4**

**Example 5.5**

Gr8Xcc:

<sup>2</sup> {

<sup>4</sup> }

[Manifest](#page-5-6).

**Example 5.6**

**Example 5.7**

42;

Gr8Xcc:

ble in the source code:

<sup>1</sup> Rte\_Rips\_GlobalCopy\_CGI\_Celine\_Type

is connected to another [Software Cluster](#page-5-1).

is shown in [DOC\\_SwCluC\\_Ecuc\\_SwCluC\\_AHB.arxml](#page-133-1).

• Send/Receive Ports Anton, Bernd, Celine,

Interface Descriptor Table for

Rte\_Rips\_Gr8Xcc\_DRead\_SwcBernd\_CGI\_Celine()

<sup>3</sup> return \*((Rte\_Rips\_GlobalCopy\_CGI\_Celine\_Type \*)

• OsTasks OsTask\_10ms, OsTask\_50ms

<sup>2</sup> {

<sup>10</sup> }; 11

<sup>14</sup> {

<sup>22</sup> }; 23

<sup>25</sup> {

<sup>33</sup> }; 34

\*/

\*/

\*/

\*/

x0500000a \*/

x05000008 \*/

x05000004 \*/

x05000003 \*/

GID = 0x0500000a \*/

GID = 0x05000008 \*/

x0500000a \*/

x05000008 \*/

• dispatchers for OsTask\_10ms, OsTask\_50ms <sup>1</sup> const SwCluC\_BManif\_ResourcePropertiesType

SWCLUC\_BMANIF\_NO\_OF\_DESCRIPTORS] =

<sup>12</sup> /\* descriptor table column for resource type Ids \*/

SwCluC\_BManif\_ResourceTypeIdDescriptorColumn[

<sup>15</sup> 0x01u, /\* PROVIDED (Anton), N/A, S/R, GID = 0xDA1A0001 \*/ <sup>16</sup> 0x01u, /\* PROVIDED (Bernd), N/A, S/R, GID = 0xDA1A0002 \*/ <sup>17</sup> 0x01u, /\* REQUIRED (Celine), N/A, S/R, GID = 0xDA1A0003 \*/

SwCluC\_BManif\_GlobalResourceIdDescriptorColumn[

<sup>13</sup> const SwCluC\_BManif\_ResourceTypeIdType

SWCLUC\_BMANIF\_NO\_OF\_DESCRIPTORS] =

<sup>24</sup> const SwCluC\_BManif\_GlobalResourceIdType

SWCLUC\_BMANIF\_NO\_OF\_DESCRIPTORS] =

SwCluC\_BManif\_ResourcePropertiesDescriptorColumn[

<sup>3</sup> 0x80, /\* PROVIDED (Anton), N/A, S/R, GID = 0xDA1A0001 \*/ <sup>4</sup> 0x80, /\* PROVIDED (Bernd), N/A, S/R, GID = 0xDA1A0002 \*/ <sup>5</sup> 0x00, /\* REQUIRED (Celine), N/A, S/R, GID = 0xDA1A0003 \*/

<sup>6</sup> 0x40, /\* REQUIRED (OsTask\_10ms), MANDATORY, OsTask, GID = 0x05000004

<sup>7</sup> 0x40, /\* REQUIRED (OsTask\_50ms), MANDATORY, OsTask, GID = 0x05000003

<sup>8</sup> 0x40, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

<sup>9</sup> 0x40 /\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

<sup>18</sup> 0x03u, /\* REQUIRED (OsTask\_10ms), MANDATORY, OsTask, GID = 0x05000004

<sup>19</sup> 0x03u, /\* REQUIRED (OsTask\_50ms), MANDATORY, OsTask, GID = 0x05000003

<sup>20</sup> 0x04u, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

<sup>21</sup> 0x04u /\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

 0xDA1A0001, /\* PROVIDED (Anton), N/A, S/R, GID = 0xDA1A0001 \*/ 0xDA1A0002, /\* PROVIDED (Bernd), N/A, S/R, GID = 0xDA1A0002 \*/ 0xDA1A0003, /\* REQUIRED (Celine), N/A, S/R, GID = 0xDA1A0003 \*/ 0x05000004, /\* REQUIRED (OsTask\_10ms), MANDATORY, OsTask, GID = 0

<sup>30</sup> 0x05000003, /\* REQUIRED (OsTask\_50ms), MANDATORY, OsTask, GID = 0

<sup>31</sup> 0x0500000a, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY, OsDispatcher,

<sup>32</sup> 0x05000008 /\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY, OsDispatcher,

32 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<sup>35</sup> const SwCluC\_BManif\_ResourceGuardValueType

SWCLUC\_BMANIF\_NO\_OF\_DESCRIPTORS] =

x05000004 \*/

x05000003 \*/

xDA1A0001 \*/

xDA1A0002 \*/

xDA1A0003 \*/

= 0x0500000a \*/

= 0x05000008 \*/

<sup>46</sup> const SwCluC\_BManif\_TableIndexType

SWCLUC\_BMANIF\_NO\_OF\_DESCRIPTORS] =

OsTask, GID = 0x05000004 \*/

OsTask, GID = 0x05000003 \*/

<sup>57</sup> const SwCluC\_BManif\_HandleIndexType

OsDispatcher, GID = 0x0500000a \*/

OsDispatcher, GID = 0x05000008 \*/

SWCLUC\_BMANIF\_NO\_OF\_DESCRIPTORS] =

<sup>36</sup> {

<sup>44</sup> }; 45

<sup>47</sup> {

<sup>55</sup> }; 56

<sup>58</sup> {

<sup>66</sup> }; 67

\*/

\*/

x0500000a \*/

x05000008 \*/

SwCluC\_BManif\_ResourceGuardValueDescriptorColumn[

 0x0001DD21, /\* PROVIDED (Anton), N/A, S/R, GID = 0xDA1A0001 \*/ 0x0001E2FD, /\* PROVIDED (Bernd), N/A, S/R, GID = 0xDA1A0002 \*/ 0x19D1C26F, /\* REQUIRED (Celine), N/A, S/R, GID = 0xDA1A0003 \*/ 0x0006F83F, /\* REQUIRED (OsTask\_10ms), MANDATORY, OsTask, GID = 0

<sup>41</sup> 0x0006F855, /\* REQUIRED (OsTask\_50ms), MANDATORY, OsTask, GID = 0

SwCluC\_BManif\_OfferedInterfaceIndexDescriptorColumn[

<sup>42</sup> 0x0006F83F, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY, OsDispatcher, GID

<sup>43</sup> 0x0006F855 /\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY, OsDispatcher, GID

<sup>48</sup> 0, /\* PROVIDED (Anton), N/A, S/R, GID = 0

<sup>49</sup> 1, /\* PROVIDED (Bernd), N/A, S/R, GID = 0

<sup>50</sup> SWCLUC\_BMANIF\_NO\_TABLE\_ENTRY, /\* REQUIRED (Celine), N/A, S/R, GID = 0

<sup>51</sup> SWCLUC\_BMANIF\_NO\_TABLE\_ENTRY, /\* REQUIRED (OsTask\_10ms), MANDATORY,

<sup>52</sup> SWCLUC\_BMANIF\_NO\_TABLE\_ENTRY, /\* REQUIRED (OsTask\_50ms), MANDATORY,

<sup>53</sup> 2, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY,

<sup>54</sup> 3 /\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY,

SwCluC\_BManif\_OfferedInterfaceNoOfHandlesDescriptorColumn[

<sup>62</sup> 0x00u, /\* REQUIRED (OsTask\_10ms), MANDATORY, OsTask, GID = 0x05000004

<sup>63</sup> 0x00u, /\* REQUIRED (OsTask\_50ms), MANDATORY, OsTask, GID = 0x05000003

<sup>64</sup> 0x01u, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

<sup>65</sup> 0x01u /\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

33 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<sup>59</sup> 0x01u, /\* PROVIDED (Anton), N/A, S/R, GID = 0xDA1A0001 \*/ <sup>60</sup> 0x01u, /\* PROVIDED (Bernd), N/A, S/R, GID = 0xDA1A0002 \*/ <sup>61</sup> 0x00u, /\* REQUIRED (Celine), N/A, S/R, GID = 0xDA1A0003 \*/

<sup>68</sup> const SwCluC\_BManif\_TableIndexType

xDA1A0001 \*/

xDA1A0002 \*/

xDA1A0003 \*/

<sup>69</sup> {

<sup>77</sup> }; 78

<sup>80</sup> {

<sup>88</sup> }; 89

<sup>91</sup> {

<sup>99</sup> };

\*/

\*/

\*/

\*/

x0500000a \*/

x05000008 \*/

x0500000a \*/

x05000008 \*/

<sup>90</sup> const SwCluC\_BManif\_HandleIndexType

SWCLUC\_BMANIF\_NO\_OF\_DESCRIPTORS] =

SWCLUC\_BMANIF\_NO\_OF\_DESCRIPTORS] =

OsTask, GID = 0x05000004 \*/

OsTask, GID = 0x05000003 \*/

<sup>79</sup> const SwCluC\_BManif\_HandleIndexType

OsDispatcher, GID = 0x0500000a \*/

OsDispatcher, GID = 0x05000008 \*/

SWCLUC\_BMANIF\_NO\_OF\_DESCRIPTORS] =

SwCluC\_BManif\_SubscribedInterfaceIndexDescriptorColumn[

<sup>70</sup> SWCLUC\_BMANIF\_NO\_TABLE\_ENTRY, /\* PROVIDED (Anton), N/A, S/R, GID = 0

<sup>71</sup> SWCLUC\_BMANIF\_NO\_TABLE\_ENTRY, /\* PROVIDED (Bernd), N/A, S/R, GID = 0

<sup>72</sup> 0x00u, /\* REQUIRED (Celine), N/A, S/R, GID = 0

<sup>73</sup> 0x01u, /\* REQUIRED (OsTask\_10ms), MANDATORY,

<sup>74</sup> 0x02u, /\* REQUIRED (OsTask\_50ms), MANDATORY,

<sup>75</sup> SWCLUC\_BMANIF\_NO\_TABLE\_ENTRY, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY,

<sup>76</sup> SWCLUC\_BMANIF\_NO\_TABLE\_ENTRY /\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY,

SwCluC\_BManif\_SubscribedInterfaceNoOfHandlesDescriptorColumn[

<sup>84</sup> 0x01, /\* REQUIRED (OsTask\_10ms), MANDATORY, OsTask, GID = 0x05000004

<sup>85</sup> 0x01, /\* REQUIRED (OsTask\_50ms), MANDATORY, OsTask, GID = 0x05000003

<sup>86</sup> 0x00, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

<sup>87</sup> 0x00 /\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

SwCluC\_BManif\_SubscribedInterfaceNoOfHandleSetsDescriptorColumn[

<sup>95</sup> 0x00, /\* REQUIRED (OsTask\_10ms), MANDATORY, OsTask, GID = 0x05000004

<sup>96</sup> 0x00, /\* REQUIRED (OsTask\_50ms), MANDATORY, OsTask, GID = 0x05000003

<sup>97</sup> 0x00, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

<sup>98</sup> 0x00 /\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

34 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<sup>81</sup> 0x00, /\* PROVIDED (Anton), N/A, S/R, GID = 0xDA1A0001 \*/ <sup>82</sup> 0x00, /\* PROVIDED (Bernd), N/A, S/R, GID = 0xDA1A0001 \*/ <sup>83</sup> 0x01, /\* REQUIRED (Celine), N/A, S/R, GID = 0xDA1A0003 \*/

<sup>92</sup> 0x00, /\* PROVIDED (Anton), N/A, S/R, GID = 0xDA1A0001 \*/ <sup>93</sup> 0x00, /\* PROVIDED (Bernd), N/A, S/R, GID = 0xDA1A0002 \*/ <sup>94</sup> 0x00, /\* REQUIRED (Celine), N/A, S/R, GID = 0xDA1A0003 \*/

Please note the addressing of the Interface Descriptor Table into the related row of the Offered Interface Table and Subscribed Interface Table.

**–** has one handle in the OfferedInterface (line 59), which occupies the first row in the Offered Interface Table (line 48, OfferedInterfaceIndex = 0)

**–** has no handle in the Subscribed interface (SubscribedInterfaceNoOfHandles = 0, line 81, and SubscribedInterfaceIndex =

**–** has no handle in the OfferedInterface (OfferedInterfaceNoOfHandles = 0, line 61, and OfferedInterfaceIndex =

**–** has one handle in the SubscribedInterface (line 83), which occupies the first

Offered Interface Table for Anton, Bernd, dispatcher for OsTask\_10ms, and

<sup>3</sup> { .dptr = (void \*) &SwCluC\_Xcc\_Buffer\_Anton }, /\* PROVIDED (Anton),

<sup>4</sup> { .dptr = (void \*) &SwCluC\_Xcc\_Buffer\_Bernd }, /\* PROVIDED (Bernd),

<sup>5</sup> { .fptr = (SwCluC\_BManif\_VoidFncPtrType) SwCluC\_OsProxy\_ProxyT\_10ms

<sup>6</sup> { .fptr = (SwCluC\_BManif\_VoidFncPtrType) SwCluC\_OsProxy\_ProxyT\_50ms }

In the Offered Interface Table, the data buffers for Anton and Bernd are of-

Subscribed Interface Table for Celine, OsTask\_10ms, and OsTask\_50ms

35 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

}, /\* REQUIRED (Disp\_10ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

/\* REQUIRED (Disp\_50ms\_Ph1), MANDATORY, OsDispatcher, GID = 0

**–** is provided (line 3), and of type Sender/Receiver (line 15)

SWCLUC\_BMANIF\_NO\_TABLE\_ENTRY, line 70).

SWCLUC\_BMANIF\_NO\_TABLE\_ENTRY, line 50)

SwCluC\_BManif\_OfferedInterfaceHandleColumn[ SWCLUC\_BMANIF\_NO\_OF\_OFFERED\_HANDLES] =

N/A, S/R, GID = 0xDA1A0001 \*/

N/A, S/R, GID = 0xDA1A0002 \*/

**–** is required (line 5), and of type Sender/Receiver (line 17)

row in the Subscribed Interface Table (line 72).

In this example:

• Resource Anton

• Resource Celine

dispatcher for OsTask\_50ms

<sup>1</sup> const SwCluC\_BManif\_HandleType

x0500000a \*/

x05000008 \*/

fered for other [Software Clusters](#page-5-1).

**Example 5.8**

<sup>2</sup> {

<sup>7</sup> };

**Example 5.9**

<sup>1</sup> const SwCluC\_BManif\_HandleType

<sup>8</sup> const SwCluC\_BManif\_HandleType

<sup>2</sup> {

<sup>6</sup> }; 7

<sup>9</sup> {

<sup>13</sup> }; 14

<sup>16</sup> {

<sup>20</sup> };

Cluster is possible.

SwCluC\_BManif\_SubscribedInterfaceDefaultHandleColumn[

<sup>3</sup> { .dptr = (void \*) &SwCluC\_Xcc\_Default\_Celine }, /\* REQUIRED (Celine

<sup>10</sup> { .dptr = (void \*) &SwCluC\_Xcc\_Default\_Celine }, /\* REQUIRED (Celine

SwCluC\_BManif\_SubscribedInterfaceConnectedSwClusterIdColumn[

<sup>17</sup> SWCLUC\_BMANIF\_SWCL\_ID\_UNCONNECTED, /\* REQUIRED (Celine), N/A, S/R,

In the Subscribed Interface Table, the default data instance for Celine is set. This ensures that the inital value is read, in case no connection to another Software

36 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<sup>18</sup> SWCLUC\_BMANIF\_SWCL\_ID\_UNCONNECTED, /\* REQUIRED (OsTask\_10ms),

<sup>19</sup> SWCLUC\_BMANIF\_SWCL\_ID\_UNCONNECTED /\* REQUIRED (OsTask\_50ms),

SwCluC\_OsProxy\_ActivateTaskDefault }, /\* REQUIRED (OsTask\_10ms),

SwCluC\_OsProxy\_ActivateTaskDefault } /\* REQUIRED (OsTask\_50ms),

SwCluC\_OsProxy\_ActivateTaskDefault }, /\* REQUIRED (OsTask\_10ms),

SwCluC\_OsProxy\_ActivateTaskDefault } /\* REQUIRED (OsTask\_50ms),

SWCLUC\_BMANIF\_NO\_OF\_SUBSCRIBED\_HANDLES] =

MANDATORY, OsTask, GID = 0x05000004 \*/

MANDATORY, OsTask, GID = 0x05000003 \*/

SwCluC\_BManif\_SubscribedInterfaceHandleColumn[ SWCLUC\_BMANIF\_NO\_OF\_SUBSCRIBED\_HANDLES] =

MANDATORY, OsTask, GID = 0x05000004 \*/

MANDATORY, OsTask, GID = 0x05000003 \*/

SWCLUC\_BMANIF\_NO\_OF\_SUBSCRIBED\_HANDLES] =

MANDATORY, OsTask, GID = 0x05000004 \*/

MANDATORY, OsTask, GID = 0x05000003 \*/

), N/A, S/R, GID = 0xDA1A0003 \*/ <sup>4</sup> { .fptr = (SwCluC\_BManif\_VoidFncPtrType)

<sup>5</sup> { .fptr = (SwCluC\_BManif\_VoidFncPtrType)

), N/A, S/R, GID = 0xDA1A0003 \*/ <sup>11</sup> { .fptr = (SwCluC\_BManif\_VoidFncPtrType)

<sup>12</sup> { .fptr = (SwCluC\_BManif\_VoidFncPtrType)

<sup>15</sup> const SwCluC\_BManif\_SwClusterIdType

GID = 0xDA1A0003 \*/

<span id="page-36-0"></span>**6 Limitations and Restrictions**

**Rationale:** This is not in scope of CP platform in general.

**Rationale:** There are already existing solutions on the market.

dynamic dependencies between them, is not considered.

<span id="page-36-5"></span>**6.1.4 Easy deactivation of Software Clusters**

• separate name spaces for compiler / linker

• different lib versions

<span id="page-36-3"></span>**6.1.2 Standardization of hypervisor solutions**

Securing the Binary Objects against unauthorized modification (e.g. signature checks

Standardization of hypervisor solutions to implement multiple machines one micro con-

The concept does not target projects that just want to do build time optimization. While it is possible to use the concept to reuse already built parts and thereby reduce build times, it is not designed with this usecase in mind. The scenario that a local integration just uses Software Clusters as independent build units, but keeps the full static and

The build time reduction will be accompanied by some overhead in memory consumption and runtime, since the concept has to solve the additional requirements for a distributed and independent development and integration. If the flexibility introduced by Software Clusters is not required, and the goal is just to reuse parts of a build, other solutions can be designed that have less (or maybe even no) overhead at run time.

The solution of AUTOASR to support Software Clusters in the Classic Platform is not designed in a way that clustering can be disabled, or that a clustered system can easily

37 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

To summarize: Using the concept in this way is possible, but not recommended.

be turned back into a non-clustered system. Simply put: there is no off switch.

**Rationale:** This is not possible since separate build units support:

<span id="page-36-1"></span>**6.1 Out of scope topics**

during flash).

troller.

<span id="page-36-2"></span>**6.1.1 Securing the Binary Objects**

<span id="page-36-4"></span>**6.1.3 Mere build time optimization**

• multi instances of regular BSW modules (e.g. Dem/Dcm/Fim)

No Blocking APIs of RTE can be used by SWCs in a Software Clusters.

No synchronous client server calls between Application Software Clusters.

avoid blocking of the schedule by a single Software Cluster.

<span id="page-37-1"></span>**6.3 Constraints on feasible decoupling**

force a strict separation between different Software Clusters.

share partitions between Application Software Clusters.

technically not possible.

version.

the whole ECU.

mechanism!

concrete software.

<span id="page-37-0"></span>**6.2 Utilization of RTE features**

If such benefits are used, a simple fall back to a common large-scale integration is

Example: If a project uses different versions of a library in different clusters, the project can no longer be compiled and linked as a single build unit, since the single definition rule is violated. If such a project were to be turned back into an unclustered system, it would first be neccessary to consolidate the different library versions to a single

Nonetheless, by setting the bit SWCLUC\_BMANIF\_DISABLE\_ON\_ECU\_CONNECTION, defined in [SWS\_SwCluC\_00056], on the Host Software Cluster, it is possible to freeze the Software Cluster Connection for all clusters. After setting the bit, it is no longer possible to flash single clusters. Reprogramming can only be done for

**Rationale:** Several software clusters share the same Basic Software including the operating system. This requires a 'gentle' behavior of the Software Clusters in order to

**Rationale:** Software Clusters are built independently from each other. It is almost impossible to create a software function, which can be called from a completely unknow context. A solution to this problem would involve a complex and blocking RPC

Please note that Software Clusters in any case do not use run-time measures to en-

This design decision considers the fact that run-time protection requires certain hardware support (for example MPU regions) and CPU performance, whose availability is limited on real existing microcontrollers. To reach specific safety-goals or other separation goals of an ECU, Software Clusters support the existing separation mechanisms, based on Partitions. However, to avoid unnecessary overhead, it is also possible to

Nevertheless, it is up to the concrete project to decide, where which kind of separation is required, desirable and affordable on the selected target microcontroller for the

38 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Very likely, reaching the goal of independent homologation / certification requires the

**Rationale:** Different Application Software Clusters share the same BSW Stack and execution environment. Therefore, it will be hard to formally prove that these Software

The decision, whether virtual machines (where each of them contains its own BSW Stack) or software clusters are used to split the overall SW System into independent units, is a trade of between complete independence of the SW units and required

The current concept setup focuses on a rather lean approach for software clusters, supporting independent development. Use cases that require hard separation are bet-

<span id="page-38-0"></span>**6.4 Basic Software integration in an Application Software Cluster**

Even if the solution in AUTOSAR basically supports the integration of BSW modules, it does not provide a generic solution for any flexible BSW module distribution and separation. The standardized solution focuses on the independent usage of RTE, Trans-

The basic motivation for BSW integration in an [Application Software Cluster](#page-5-5) is either to localize integration decisions, when integrated software components depend on BSW services, or to improve performance by avoidance of cross cluster inter-

An additional motivation is the possible scenario to put an independent set of Diagnosis Modules (Dcm, Dem, Fim) into an Application Software Cluster. In doing so, BSW modules existing in the [Host Software Cluster](#page-5-7) may also exist as an additional

But adding BSW modules to multiple [Software Clusters](#page-5-1) leads to a significant in-

This concept excludes the use case to move any arbitrary BSW module into a software cluster. It also excludes the objective to enable the independent update of single or smaller sets of BSW modules. The BSW module implementation has to support the integration into an [Application Software Cluster](#page-5-5), which provides only a limited

• Hardware interrupts are not available (ISR tables reside in [Host Software](#page-5-7)

• Direct HW access is not supported and strongly discouraged. This excludes any

39 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

instance in one or several [Application Software Clusters](#page-5-5)

creases in the overall BSW resource need.

driver with hardware access!

usage of virtual machines.

formers and Libraries.

face crossing.

environment:

[Cluster](#page-5-7))

Clusters are free from unintended side effects!

resources (RAM, ROM, Runtime, etc.)

**Virtual machines versus software clusters in classic platform**

ter suited to virtual machines with independent BSW Stacks.

• In general, interfaces of other BSW modules will not be available and it will not be possible to call other BSW modules. The only exception are interfaces provided by [Proxy Modules](#page-6-0) and other local BSW modules inside the same cluster.

• Usage of BSW Modules inside a [Software Cluster](#page-5-1) may not easily be distributable to several cores (or only with some performance penalty), since the low-level mechanisms for partition / core passing are only available in the [Host](#page-5-7)

**Rationale:** BSW Modules in the AUTOSAR Architecture have strong configuration

In the current release of AUTOSAR, the usage of features by Software Clusters in general, but especially by Application Software Clusters is restricted to a basic set. This section lists the most prominent not supported functionalities. Nevertheless, it

• Postbuild variability for [Software Cluster](#page-5-1) interfaces is currently out of scope

• intra ECU signal based communciation by an Application Software Cluster is not

• Access to BSW Services by an Application Software Cluster is not supported, with the exception of OS and NvM (e.g. Dem, FiM, Dcm, WdgM, BswM, e.t.c. are

• SOME/IP communciation by an Application Software Cluster is not supported

One of the goals of this concept is to allow changing and updating single clusters, without having to rebuild and reflash the complete software. This, of course, has some influence on the flashing process. Since flash programming is usually out of scope of the AUTOSAR Classic Platform, these points are not mentioned in the specification

40 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Some of those restrictions might be removed in furture AUTOSAR releases.

document. Nevertheless, some hints are given in this section.

A typical programming session usually consist of the following steps:

dependencies, which hard to break up into different SW units.

of this concept and will not be supported.

[Software Cluster](#page-5-7)!

<span id="page-39-0"></span>**6.5 Functional restrictions**

claims not to be complete.

supported

not supported)

• check readiness

• start flash routine

• check compatibility

<span id="page-39-1"></span>**6.6 Flashing and Compatibility**

In non clustered projects, the compatibility check is required to ensure that the new data fits on a certain ECU. Without this check, it would be possible to flash software

Such a check is also required for clustered software. A cluster can be totally incompatible to the rest of the software, especially to the [Host Software Cluster](#page-5-7). For example, if the cluster hex is built for a different memory layout, flashing it might overwrite addresses that are assigned to other clusters, leaving the system in an undefined state. There are many other examples, like using a compiler with a different calling

To handle these severe incompatibilities, the specification document defines the Software Cluster Base Configuration Check. This uses a guard value calculated from two parts. One part, SwCluCAutoBaseConfigDescriptor, is calculated, and should be implemented to cover incompatibilities that can be detected automatically (e.g. changed memory layout). The other part, SwCluCUserBaseConfigDescriptor, is maintained manually. It should be changed, whenever an incompatiblity is

In case of a severe incompatiblity, the flash process should be aborted, before the new

In case the connection is done on-Board, a new connection phase has to be done after programming. During this phase, incompatibilities can surface. The section 'Errors during software cluster connection' of the specification document lists errors, which cause an abort of the connection phase. In such a case, the newly programmed cluster will not be started. This can lead to knock-on effects on other clusters, and in some cases might lead to a system that can no longer start. In such a case, the system should, if possible, roll back to the previous state, or enter a state that allows diagnosing

41 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

introduced that cannot be detected manually (e.g. a new compiler).

• upload new data to the ECU

• write new data to flash

<span id="page-40-0"></span>**6.6.1 Severe incompatibilities**

that does not run on the given ECU.

• restart ECU

convention.

data is uploaded.

<span id="page-40-1"></span>**6.6.2 Severe Connection Errors**

this problem and flashing a corrected cluster.

<span id="page-41-0"></span>**A Example listings**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

schema/r4.0 AUTOSAR\_00048.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<SHORT-NAME>**SwcAnton**</SHORT-NAME>**

<span id="page-41-2"></span><span id="page-41-1"></span>**A.1 DOC\_SwCluC\_SwcAnton\_SWCD.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

**<SHORT-NAME>**SwcAnton**</SHORT-NAME>**

**<SHORT-NAME>**PP\_Anton**</SHORT-NAME>**

**<SHORT-NAME>**IB\_SwcAnton**</SHORT-NAME>**

**START-ON-EVENT-REF> <PERIOD>**0.01**</PERIOD>**

SET"**>**/AUTOSAR/CONC\_670/SwcAnton/

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcAnton/

PortInterfaces/IF\_Anton**</PROVIDED-INTERFACE-**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-

**<SHORT-NAME>**TE\_SwcAnton\_10ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/ AUTOSAR/CONC\_670/SwcAnton/SwComponentTypes /SwcAnton/IB\_SwcAnton/RE\_SwcAnton\_10ms**</**

**<SHORT-NAME>**RE\_SwcAnton\_10ms**</SHORT-NAME>**

DataTypeMappingSets/DTMS\_SwcAnton**</DATA-TYPE**

**<APPLICATION-SW-COMPONENT-TYPE>**

**<P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS>**

**<EVENTS>**

**</EVENTS> <RUNNABLES>**

**<SWC-INTERNAL-BEHAVIOR>**

**<DATA-TYPE-MAPPING-REFS>**

**-MAPPING-REF> </DATA-TYPE-MAPPING-REFS>**

**<TIMING-EVENT>**

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

42 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<CAN-BE-INVOKED-CONCURRENTLY>**false**</CAN-BE-**

**<SHORT-NAME>**DSP\_Anton\_0**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcAnton/SwComponentTypes/SwcAnton /PP\_Anton**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"

VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcAnton/PortInterfaces/ IF\_Anton/Anton**</TARGET-DATA-**

**INVOKED-CONCURRENTLY>**

**<ACCESSED-VARIABLE>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**</ACCESSED-VARIABLE>**

**<SYMBOL>**RE\_SwcAnton\_10ms**</SYMBOL>**

**<SUPPORTS-MULTIPLE-INSTANTIATION>**false**</SUPPORTS-**

**<SHORT-LABEL>**AutosarEngineeringObject**</SHORT-**

**</VARIABLE-ACCESS> </DATA-SEND-POINTS>**

**MULTIPLE-INSTANTIATION>**

**<SHORT-NAME>**SwcImplementations**</SHORT-NAME>**

**<SHORT-NAME>**IMPL\_SwcAnton**</SHORT-NAME>**

**<SHORT-NAME>**Code**</SHORT-NAME>**

**<AUTOSAR-ENGINEERING-OBJECT>**

**<CATEGORY>**SWSRC**</CATEGORY> </AUTOSAR-ENGINEERING-OBJECT>**

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/AUTOSAR/ CONC\_670/SwcAnton/SwComponentTypes/SwcAnton/

**<ARTIFACT-DESCRIPTORS>**

**LABEL>**

**</ARTIFACT-DESCRIPTORS>**

IB\_SwcAnton**</BEHAVIOR-REF>**

43 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<SWC-IMPLEMENTATION>**

**<CODE>**

**</CODE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**</CODE-DESCRIPTORS>**

**</SWC-IMPLEMENTATION>**

**<CODE-DESCRIPTORS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DATA-SEND-POINTS> <VARIABLE-ACCESS>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SHORT-NAME>**PortInterfaces**</SHORT-NAME>**

**<SHORT-NAME>**IF\_Anton**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Anton**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcAnton/

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

44 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Anton**</TYPE-TREF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcAnton/CompuMethods/Identical**</**

**<SW-DATA-DEF-PROPS-VARIANTS>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**DataTypeMappingSets**</SHORT-NAME>**

**<SHORT-NAME>**DTMS\_SwcAnton**</SHORT-NAME>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670/SwcAnton/

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<DATA-TYPE-MAPPING-SET>**

**</DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<SHORT-NAME>**No\_Unit**</SHORT-NAME>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

**<SHORT-NAME>**Identical**</SHORT-NAME> <CATEGORY>**IDENTICAL**</CATEGORY>**

Units/No\_Unit**</UNIT-REF>**

45 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <UNIT>**

**</UNIT> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**<COMPU-METHOD>**

**</COMPU-METHOD>**

ImplementationDataTypes/uint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcAnton/ApplicationDataTypes/Type\_Anton**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcAnton/ImplementationDataTypes/Type\_Anton**</**

**Listing A.1: DOC\_SwCluC\_SwcAnton\_SWCD.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

**<SHORT-NAME>**SwcBernd**</SHORT-NAME>**

**<SHORT-NAME>**PP\_Bernd**</SHORT-NAME>**

**<SHORT-NAME>**RP\_Anton**</SHORT-NAME>**

**<SHORT-NAME>**RP\_Celine**</SHORT-NAME>**

46 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcBernd/

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcBernd/

PortInterfaces/IF\_Anton**</REQUIRED-INTERFACE-**

PortInterfaces/IF\_Bernd**</PROVIDED-INTERFACE-**

**<APPLICATION-SW-COMPONENT-TYPE>**

**<SDG GID=**"Master"**> <SD>**true**</SD>**

**<P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

<span id="page-45-1"></span><span id="page-45-0"></span>**A.2 DOC\_SwCluC\_SwcBernd\_SWCD.arxml**

schema/r4.0 AUTOSAR\_00048.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<SHORT-NAME>**SwcBernd**</SHORT-NAME>**

**<ADMIN-DATA> <SDGS>**

**</SDG> </SDGS> </ADMIN-DATA>**

**<PORTS>**

**</AR-PACKAGE> </AR-PACKAGES>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**</AUTOSAR>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcBernd/

**<SHORT-NAME>**IB\_SwcBernd**</SHORT-NAME>**

**START-ON-EVENT-REF> <PERIOD>**0.01**</PERIOD>**

**START-ON-EVENT-REF> <PERIOD>**0.05**</PERIOD>**

**INVOKED-CONCURRENTLY>**

**<ACCESSED-VARIABLE>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**</ACCESSED-VARIABLE>**

**</VARIABLE-ACCESS> </DATA-SEND-POINTS>**

47 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

SET"**>**/AUTOSAR/CONC\_670/SwcBernd/

**TREF> </R-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS>**

**<EVENTS>**

**<SWC-INTERNAL-BEHAVIOR>**

**<DATA-TYPE-MAPPING-REFS>**

**-MAPPING-REF> </DATA-TYPE-MAPPING-REFS>**

**<TIMING-EVENT>**

**</TIMING-EVENT> <TIMING-EVENT>**

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

**<DATA-SEND-POINTS> <VARIABLE-ACCESS>**

**</EVENTS> <RUNNABLES>**

**</PORTS>**

PortInterfaces/IF\_Celine**</REQUIRED-INTERFACE-**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-

**<SHORT-NAME>**TE\_SwcBernd\_10ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/ AUTOSAR/CONC\_670/SwcBernd/SwComponentTypes /SwcBernd/IB\_SwcBernd/RE\_SwcBernd\_10ms**</**

**<SHORT-NAME>**TE\_SwcBernd\_50ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/ AUTOSAR/CONC\_670/SwcBernd/SwComponentTypes /SwcBernd/IB\_SwcBernd/RE\_SwcBernd\_50ms**</**

**<SHORT-NAME>**RE\_SwcBernd\_10ms**</SHORT-NAME> <CAN-BE-INVOKED-CONCURRENTLY>**false**</CAN-BE-**

**<SHORT-NAME>**DSP\_Bernd\_0**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/SwComponentTypes/SwcBernd /PP\_Bernd**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"

VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcBernd/PortInterfaces/ IF\_Bernd/Bernd**</TARGET-DATA-**

DataTypeMappingSets/DTMS\_SwcBernd**</DATA-TYPE**

**<SYMBOL>**RE\_SwcBernd\_10ms**</SYMBOL>**

**<DATA-RECEIVE-POINT-BY-ARGUMENTS>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**</DATA-RECEIVE-POINT-BY-ARGUMENTS> <DATA-RECEIVE-POINT-BY-VALUES>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**<SUPPORTS-MULTIPLE-INSTANTIATION>**false**</SUPPORTS-**

**</ACCESSED-VARIABLE>**

**</DATA-RECEIVE-POINT-BY-VALUES> <SYMBOL>**RE\_SwcBernd\_50ms**</SYMBOL>**

**</VARIABLE-ACCESS>**

**MULTIPLE-INSTANTIATION>**

**<SHORT-NAME>**SwcImplementations**</SHORT-NAME>**

48 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**IMPL\_SwcBernd**</SHORT-NAME>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<SWC-IMPLEMENTATION>**

**<CODE-DESCRIPTORS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**DRPV\_Celine\_0**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/SwComponentTypes/SwcBernd /RP\_Celine**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"

VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcBernd/PortInterfaces/ IF\_Celine/Celine**</TARGET-DATA-**

**</ACCESSED-VARIABLE>**

**<ACCESSED-VARIABLE>**

**</VARIABLE-ACCESS>**

**<VARIABLE-ACCESS>**

**<SHORT-NAME>**RE\_SwcBernd\_50ms**</SHORT-NAME>**

**<SHORT-NAME>**DRPA\_Anton\_0**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/SwComponentTypes/SwcBernd /RP\_Anton**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"

VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcBernd/PortInterfaces/ IF\_Anton/Anton**</TARGET-DATA-**

**</RUNNABLE-ENTITY> <RUNNABLE-ENTITY>**

**<VARIABLE-ACCESS>**

**<ACCESSED-VARIABLE>**

**<SHORT-LABEL>**AutosarEngineeringObject**</SHORT-**

**<CODE>**

**</CODE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</CODE-DESCRIPTORS>**

**</SWC-IMPLEMENTATION>**

**<SHORT-NAME>**Code**</SHORT-NAME>**

**<AUTOSAR-ENGINEERING-OBJECT>**

**<CATEGORY>**SWSRC**</CATEGORY> </AUTOSAR-ENGINEERING-OBJECT>**

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/AUTOSAR/ CONC\_670/SwcBernd/SwComponentTypes/SwcBernd/

**<ARTIFACT-DESCRIPTORS>**

**LABEL>**

**</ARTIFACT-DESCRIPTORS>**

IB\_SwcBernd**</BEHAVIOR-REF>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**Type\_Hugo**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME>**

49 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcBernd/CompuMethods/Identical**</**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcBernd/CompuMethods/Identical**</**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <UNIT>**

**</UNIT> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<COMPU-METHOD>**

**</COMPU-METHOD>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

**<SHORT-NAME>**Identical**</SHORT-NAME> <CATEGORY>**IDENTICAL**</CATEGORY>**

Units/No\_Unit**</UNIT-REF>**

**<SHORT-NAME>**No\_Unit**</SHORT-NAME>**

**<SHORT-NAME>**DataTypeMappingSets**</SHORT-NAME>**

50 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<DATA-TYPE-MAPPING-SET>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670/SwcBernd/

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcBernd/CompuMethods/Identical**</**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcBernd/CompuMethods/Identical**</**

**<SHORT-NAME>**DTMS\_SwcBernd**</SHORT-NAME>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

51 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/ApplicationDataTypes/Type\_Anton**</**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/ApplicationDataTypes/Type\_Hugo**</**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/ApplicationDataTypes/Type\_Bernd**</**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/ApplicationDataTypes/Type\_Celine**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/ImplementationDataTypes/Type\_Anton**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/ImplementationDataTypes/Type\_Hugo**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/ImplementationDataTypes/Type\_Bernd**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcBernd/ImplementationDataTypes/Type\_Celine**</**

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

> **</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

> **</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

> **</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Hugo**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint8**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/sint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**PortInterfaces**</SHORT-NAME>**

52 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint32**</ IMPLEMENTATION-DATA-TYPE-REF>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<SENDER-RECEIVER-INTERFACE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

ImplementationDataTypes/uint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SHORT-NAME>**IF\_Anton**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_Hugo**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_Bernd**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

53 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Anton**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcBernd/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Anton**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcBernd/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Bernd**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Hugo**</TYPE-TREF>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Anton**</TYPE-TREF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Bernd**</TYPE-TREF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcBernd/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Celine**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcBernd/

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Celine**</TYPE-TREF>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**Listing A.2: DOC\_SwCluC\_SwcBernd\_SWCD.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

54 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>**IF\_Celine**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-53-1"></span><span id="page-53-0"></span>**A.3 DOC\_SwCluC\_SwcHugo\_SWCD.arxml**

schema/r4.0 AUTOSAR\_00048.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<AR-PACKAGES> <AR-PACKAGE>**

> > > **<ELEMENTS>**

**<PORTS>**

**</PORTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<SHORT-NAME>**SwcHugo**</SHORT-NAME>**

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

**<SHORT-NAME>**PP\_Hugo**</SHORT-NAME>**

**<SHORT-NAME>**RP\_Anton**</SHORT-NAME>**

**<SHORT-NAME>**IB\_SwcHugo**</SHORT-NAME>**

SET"**>**/AUTOSAR/CONC\_670/SwcHugo/

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcHugo/

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcHugo/

PortInterfaces/IF\_Anton**</REQUIRED-INTERFACE-**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-

**<SHORT-NAME>**TE\_SwcHugo\_10ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/ AUTOSAR/CONC\_670/SwcHugo/SwComponentTypes/ SwcHugo/IB\_SwcHugo/RE\_SwcHugo\_10ms**</START-**

**<SHORT-NAME>**RE\_SwcHugo\_10ms**</SHORT-NAME> <CAN-BE-INVOKED-CONCURRENTLY>**false**</CAN-BE-**

**<SHORT-NAME>**DRPV\_Anton\_0**</SHORT-NAME>**

**INVOKED-CONCURRENTLY> <DATA-RECEIVE-POINT-BY-VALUES>**

**<ACCESSED-VARIABLE>**

**<VARIABLE-ACCESS>**

55 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

DataTypeMappingSets/DTMS\_SwcHugo**</DATA-TYPE-**

PortInterfaces/IF\_Hugo**</PROVIDED-INTERFACE-**

**<APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**SwcHugo**</SHORT-NAME>**

**<P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS>**

**<EVENTS>**

**</EVENTS> <RUNNABLES>**

**<SWC-INTERNAL-BEHAVIOR>**

**<DATA-TYPE-MAPPING-REFS>**

**MAPPING-REF> </DATA-TYPE-MAPPING-REFS>**

> **ON-EVENT-REF> <PERIOD>**0.01**</PERIOD>**

**<TIMING-EVENT>**

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcHugo/SwComponentTypes/SwcHugo/ RP\_Anton**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"

VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcHugo/PortInterfaces/ IF\_Anton/Anton**</TARGET-DATA-**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**<SHORT-NAME>**DSP\_Hugo\_0**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcHugo/SwComponentTypes/SwcHugo/ PP\_Hugo**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"

IF\_Hugo/Hugo**</TARGET-DATA-**

VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcHugo/PortInterfaces/

**</ACCESSED-VARIABLE>**

**<ACCESSED-VARIABLE>**

**</DATA-RECEIVE-POINT-BY-VALUES>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**<SUPPORTS-MULTIPLE-INSTANTIATION>**false**</SUPPORTS-**

**<SHORT-LABEL>**AutosarEngineeringObject**</SHORT-**

**</ACCESSED-VARIABLE>**

**<SYMBOL>**RE\_SwcHugo\_10ms**</SYMBOL>**

**</VARIABLE-ACCESS> </DATA-SEND-POINTS>**

**MULTIPLE-INSTANTIATION>**

**<SHORT-NAME>**SwcImplementations**</SHORT-NAME>**

**<SHORT-NAME>**IMPL\_SwcHugo**</SHORT-NAME>**

**<SHORT-NAME>**Code**</SHORT-NAME>**

**<AUTOSAR-ENGINEERING-OBJECT>**

**<CATEGORY>**SWSRC**</CATEGORY> </AUTOSAR-ENGINEERING-OBJECT>**

**<ARTIFACT-DESCRIPTORS>**

**LABEL>**

56 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<SWC-IMPLEMENTATION>**

**<CODE>**

**<CODE-DESCRIPTORS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</VARIABLE-ACCESS>**

**<DATA-SEND-POINTS> <VARIABLE-ACCESS>**

**</ARTIFACT-DESCRIPTORS>**

IB\_SwcHugo**</BEHAVIOR-REF>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<COMPU-METHOD>**

**</COMPU-METHOD>**

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**Type\_Hugo**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

/No\_Unit**</UNIT-REF>**

**<SHORT-NAME>**Identical**</SHORT-NAME> <CATEGORY>**IDENTICAL**</CATEGORY>**

57 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670/SwcHugo/Units

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcHugo/CompuMethods/Identical**</**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcHugo/CompuMethods/Identical**</**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/AUTOSAR/ CONC\_670/SwcHugo/SwComponentTypes/SwcHugo/

**</CODE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</CODE-DESCRIPTORS>**

**</SWC-IMPLEMENTATION>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <UNIT>**

**</UNIT> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<DATA-TYPE-MAPPING-SET>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

**<SHORT-NAME>**No\_Unit**</SHORT-NAME>**

**<SHORT-NAME>**DataTypeMappingSets**</SHORT-NAME>**

**<SHORT-NAME>**DTMS\_SwcHugo**</SHORT-NAME>**

**DATA-TYPE-REF>**

**DATA-TYPE-REF>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

58 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/SwcHugo /ApplicationDataTypes/Type\_Anton**</APPLICATION-**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcHugo/ImplementationDataTypes/Type\_Anton**</**

PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/SwcHugo /ApplicationDataTypes/Type\_Hugo**</APPLICATION-**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcHugo/ImplementationDataTypes/Type\_Hugo**</**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Hugo**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**PortInterfaces**</SHORT-NAME>**

**<SHORT-NAME>**IF\_Anton**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_Hugo**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

59 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**Hugo**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Anton**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcHugo/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Anton**</TYPE-TREF>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint32**</ IMPLEMENTATION-DATA-TYPE-REF>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Hugo**</TYPE-TREF>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcHugo/

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<CLIENT-SERVER-OPERATION>**

**<SHORT-NAME>**IF\_OpHugo**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**OpHugo**</SHORT-NAME>**

uint8**</TYPE-TREF> <DIRECTION>**IN**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>**

uint16**</TYPE-TREF> <DIRECTION>**IN**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>**

uint16**</TYPE-TREF> <DIRECTION>**OUT**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE>**

**<SHORT-NAME>**ArgIn\_8**</SHORT-NAME>**

**<SHORT-NAME>**ArgIn\_16**</SHORT-NAME>**

**<SHORT-NAME>**ArgOut\_16**</SHORT-NAME>**

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<ARGUMENT-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE> <CLIENT-SERVER-INTERFACE>**

**</DATA-ELEMENTS>**

**<OPERATIONS>**

**<ARGUMENTS>**

**</ARGUMENTS>**

**</CLIENT-SERVER-INTERFACE>**

**</OPERATIONS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**</CLIENT-SERVER-OPERATION>**

**Listing A.3: DOC\_SwCluC\_SwcHugo\_SWCD.arxml**

60 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-60-1"></span><span id="page-60-0"></span>**A.4 DOC\_SwCluC\_SwcCeline\_SWCD.arxml**

schema/r4.0 AUTOSAR\_00046.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<ADMIN-DATA> <SDGS>**

**</SDG> </SDGS> </ADMIN-DATA>**

**<PORTS>**

**</PORTS>**

**<SHORT-NAME>**SwcCeline**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

**<SHORT-NAME>**SwcCeline**</SHORT-NAME>**

**<SHORT-NAME>**PP\_Celine**</SHORT-NAME>**

**<SHORT-NAME>**RP\_Hugo**</SHORT-NAME>**

**<SHORT-NAME>**IB\_SwcCeline**</SHORT-NAME>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcCeline/

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcHugo/

PortInterfaces/IF\_Hugo**</REQUIRED-INTERFACE-**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-

DataTypeMappingSets/DTMS\_SwcCeline**</DATA-**

SET"**>**/AUTOSAR/CONC\_670/SwcCeline/

PortInterfaces/IF\_Celine**</PROVIDED-INTERFACE-**

**<APPLICATION-SW-COMPONENT-TYPE>**

**<SDG GID=**"Master"**> <SD>**true**</SD>**

**<P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS>**

**<EVENTS>**

**<SWC-INTERNAL-BEHAVIOR>**

**<TIMING-EVENT>**

**<DATA-TYPE-MAPPING-REFS>**

61 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**TYPE-MAPPING-REF> </DATA-TYPE-MAPPING-REFS>**

**<SHORT-NAME>**TE\_SwcCeline\_10ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/

**<SHORT-NAME>**TE\_SwcCeline\_50ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/

SwComponentTypes/SwcCeline/IB\_SwcCeline/ RE\_SwcCeline\_10ms**</START-ON-EVENT-REF>**

SwComponentTypes/SwcCeline/IB\_SwcCeline/ RE\_SwcCeline\_50ms**</START-ON-EVENT-REF>**

AUTOSAR/CONC\_670/SwcCeline/

AUTOSAR/CONC\_670/SwcCeline/

**<SHORT-NAME>**IIRV\_Celine**</SHORT-NAME>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/SwcCeline/ ApplicationDataTypes/Type\_Celine**</TYPE-**

**<SHORT-NAME>**RE\_SwcCeline\_10ms**</SHORT-NAME> <CAN-BE-INVOKED-CONCURRENTLY>**false**</CAN-BE-**

**<SHORT-NAME>**DWA\_Celine**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcCeline/SwComponentTypes/ SwcCeline/PP\_Celine**</PORT-**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"

**<SHORT-NAME>**RLV\_IIRV\_Celine**</SHORT-NAME>**

VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcCeline/PortInterfaces/ IF\_Celine/Celine**</TARGET-DATA-**

**<PERIOD>**1.0**</PERIOD>**

**<PERIOD>**0.5**</PERIOD>**

**<VARIABLE-DATA-PROTOTYPE>**

**</VARIABLE-DATA-PROTOTYPE>**

**<DATA-WRITE-ACCESSS> <VARIABLE-ACCESS>**

**</IMPLICIT-INTER-RUNNABLE-VARIABLES>**

**INVOKED-CONCURRENTLY>**

**<ACCESSED-VARIABLE>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**</ACCESSED-VARIABLE>**

**<ACCESSED-VARIABLE>**

**</VARIABLE-ACCESS> </DATA-WRITE-ACCESSS> <READ-LOCAL-VARIABLES> <VARIABLE-ACCESS>**

62 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<IMPLICIT-INTER-RUNNABLE-VARIABLES>**

**</TIMING-EVENT> <TIMING-EVENT>**

**</TIMING-EVENT>**

**TREF>**

**<RUNNABLE-ENTITY>**

**</EVENTS>**

**<RUNNABLES>**

**<LOCAL-VARIABLE-REF DEST=**"VARIABLE-DATA -PROTOTYPE"**>**/AUTOSAR/CONC\_670/

**VARIABLE-REF> </ACCESSED-VARIABLE>**

**<SYMBOL>**RE\_SwcCeline\_10ms**</SYMBOL>**

**<SHORT-NAME>**RE\_SwcCeline\_50ms**</SHORT-NAME>**

**<SHORT-NAME>**RLV\_IIRV\_Celine**</SHORT-NAME>**

**<SHORT-NAME>**WLV\_IIRV\_Celine**</SHORT-NAME>**

**<LOCAL-VARIABLE-REF DEST=**"VARIABLE-DATA -PROTOTYPE"**>**/AUTOSAR/CONC\_670/

SwcCeline/SwComponentTypes/SwcCeline /IB\_SwcCeline/IIRV\_Celine**</LOCAL-**

**<LOCAL-VARIABLE-REF DEST=**"VARIABLE-DATA -PROTOTYPE"**>**/AUTOSAR/CONC\_670/

SwcCeline/SwComponentTypes/SwcCeline /IB\_SwcCeline/IIRV\_Celine**</LOCAL-**

**</VARIABLE-ACCESS> </READ-LOCAL-VARIABLES>**

**<READ-LOCAL-VARIABLES> <VARIABLE-ACCESS>**

**</VARIABLE-ACCESS> </READ-LOCAL-VARIABLES>**

**</VARIABLE-ACCESS> </WRITTEN-LOCAL-VARIABLES>**

**MULTIPLE-INSTANTIATION>**

**<SHORT-NAME>**SwcImplementations**</SHORT-NAME>**

**<SHORT-NAME>**IMPL\_SwcCeline**</SHORT-NAME>**

**<SHORT-NAME>**Code**</SHORT-NAME>**

**<AUTOSAR-ENGINEERING-OBJECT>**

**<ARTIFACT-DESCRIPTORS>**

63 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<SWC-IMPLEMENTATION>**

**<CODE>**

**<CODE-DESCRIPTORS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<WRITTEN-LOCAL-VARIABLES> <VARIABLE-ACCESS>**

**<ACCESSED-VARIABLE>**

**VARIABLE-REF> </ACCESSED-VARIABLE>**

**<SUPPORTS-MULTIPLE-INSTANTIATION>**false**</SUPPORTS-**

**<ACCESSED-VARIABLE>**

**VARIABLE-REF> </ACCESSED-VARIABLE>**

**<SYMBOL>**RE\_SwcCeline\_50ms**</SYMBOL>**

**</RUNNABLE-ENTITY> <RUNNABLE-ENTITY>**

SwcCeline/SwComponentTypes/SwcCeline /IB\_SwcCeline/IIRV\_Celine**</LOCAL-**

**<SHORT-LABEL>**AutosarEngineeringObject**</SHORT-**

**LABEL>**

**</ARTIFACT-DESCRIPTORS>**

IB\_SwcCeline**</BEHAVIOR-REF>**

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**Type\_Hugo**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

64 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCeline/CompuMethods/Identical**</**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCeline/CompuMethods/Identical**</**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</CODE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</CODE-DESCRIPTORS>**

**</SWC-IMPLEMENTATION>**

**<CATEGORY>**SWSRC**</CATEGORY> </AUTOSAR-ENGINEERING-OBJECT>**

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/AUTOSAR/ CONC\_670/SwcCeline/SwComponentTypes/SwcCeline/

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCeline/CompuMethods/Identical**</**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

**<SHORT-NAME>**Identical**</SHORT-NAME> <CATEGORY>**IDENTICAL**</CATEGORY>**

Units/No\_Unit**</UNIT-REF>**

**<SHORT-NAME>**No\_Unit**</SHORT-NAME>**

**<SHORT-NAME>**DataTypeMappingSets**</SHORT-NAME>**

65 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**DTMS\_SwcCeline**</SHORT-NAME>**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<DATA-TYPE-MAPPING-SET>**

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670/SwcCeline/

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCeline/CompuMethods/Identical**</**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <UNIT>**

**</UNIT> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<COMPU-METHOD>**

**</COMPU-METHOD>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCeline/ApplicationDataTypes/Type\_Anton**</**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCeline/ApplicationDataTypes/Type\_Hugo**</**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCeline/ApplicationDataTypes/Type\_Bernd**</**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCeline/ApplicationDataTypes/Type\_Celine**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCeline/ImplementationDataTypes/Type\_Anton**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCeline/ImplementationDataTypes/Type\_Hugo**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCeline/ImplementationDataTypes/Type\_Bernd**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCeline/ImplementationDataTypes/Type\_Celine**<**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

66 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**/IMPLEMENTATION-DATA-TYPE-REF>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Hugo**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint8**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/sint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**PortInterfaces**</SHORT-NAME>**

**<SHORT-NAME>**IF\_Anton**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

67 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint32**</ IMPLEMENTATION-DATA-TYPE-REF>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_Hugo**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_Bernd**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

68 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**<SHORT-NAME>**Anton**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcCeline/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Anton**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcCeline/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Bernd**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Hugo**</TYPE-TREF>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Anton**</TYPE-TREF>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Bernd**</TYPE-TREF>**

**>**/AUTOSAR/CONC\_670/SwcCeline/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Celine**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcCeline/

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Celine**</TYPE-TREF>**

**</VARIABLE-DATA-PROTOTYPE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**Listing A.4: DOC\_SwCluC\_SwcCeline\_SWCD.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

69 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>**IF\_Celine**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-68-1"></span><span id="page-68-0"></span>**A.5 DOC\_SwCluC\_SwcClaus\_SWCD.arxml**

schema/r4.0 AUTOSAR\_00046.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS>**

**<SHORT-NAME>**SwcClaus**</SHORT-NAME>**

**<ADMIN-DATA> <SDGS>**

**</SDG> </SDGS> </ADMIN-DATA>**

**<PORTS>**

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

**<SHORT-NAME>**SwcClaus**</SHORT-NAME>**

**<SHORT-NAME>**RP\_Celine**</SHORT-NAME>**

**<SHORT-NAME>**RP\_Bernd**</SHORT-NAME>**

**<SHORT-NAME>**PP\_OpClaus**</SHORT-NAME>**

**<SHORT-NAME>**IB\_SwcClaus**</SHORT-NAME>**

**START-ON-EVENT-REF>**

**<PERIOD>**1.0**</PERIOD>**

70 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

SET"**>**/AUTOSAR/CONC\_670/SwcClaus/

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcClaus/

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcClaus/

**<PROVIDED-INTERFACE-TREF DEST=**"CLIENT-SERVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcClaus/

PortInterfaces/IF\_Bernd**</REQUIRED-INTERFACE-**

PortInterfaces/IF\_OpClaus**</PROVIDED-INTERFACE-**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-

**<SHORT-NAME>**TE\_SwcClaus\_10ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/ AUTOSAR/CONC\_670/SwcClaus/SwComponentTypes /SwcClaus/IB\_SwcClaus/RE\_SwcClaus\_10ms**</**

DataTypeMappingSets/DTMS\_SwcClaus**</DATA-TYPE**

PortInterfaces/IF\_Celine**</REQUIRED-INTERFACE-**

**<APPLICATION-SW-COMPONENT-TYPE>**

**<SDG GID=**"Master"**> <SD>**true**</SD>**

**<R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS>**

**<EVENTS>**

**<SWC-INTERNAL-BEHAVIOR>**

**<DATA-TYPE-MAPPING-REFS>**

**-MAPPING-REF> </DATA-TYPE-MAPPING-REFS>**

**<TIMING-EVENT>**

**</PORTS>**

**</TIMING-EVENT>**

**<OPERATION-INVOKED-EVENT>**

**<OPERATION-IREF>**

**</OPERATION-IREF> </OPERATION-INVOKED-EVENT>**

**<DATA-READ-ACCESSS> <VARIABLE-ACCESS>**

**<RUNNABLE-ENTITY>**

**</EVENTS> <RUNNABLES>**

**START-ON-EVENT-REF>**

**CONTEXT-P-PORT-REF>**

**INVOKED-CONCURRENTLY>**

**<ACCESSED-VARIABLE>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**</ACCESSED-VARIABLE>**

71 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**DRA\_Bernd\_0**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/SwComponentTypes/SwcClaus /RP\_Bernd**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"

VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcClaus/PortInterfaces/ IF\_Bernd/Bernd**</TARGET-DATA-**

**</ACCESSED-VARIABLE>**

**<ACCESSED-VARIABLE>**

**</VARIABLE-ACCESS> <VARIABLE-ACCESS>**

**<SHORT-NAME>**OIE\_OpClaus**</SHORT-NAME>**

**>**/AUTOSAR/CONC\_670/SwcClaus/

**<SHORT-NAME>**RE\_SwcClaus\_10ms**</SHORT-NAME> <CAN-BE-INVOKED-CONCURRENTLY>**false**</CAN-BE-**

**<SHORT-NAME>**DRA\_Celine**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/SwComponentTypes/SwcClaus /RP\_Celine**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"

VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcClaus/PortInterfaces/ IF\_Celine/Celine**</TARGET-DATA-**

**<START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/ AUTOSAR/CONC\_670/SwcClaus/SwComponentTypes /SwcClaus/IB\_SwcClaus/RE\_SwcClaus\_Claus**</**

**<CONTEXT-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"

**<TARGET-PROVIDED-OPERATION-REF DEST=**"CLIENT -SERVER-OPERATION"**>**/AUTOSAR/CONC\_670/ SwcClaus/PortInterfaces/IF\_OpClaus/ OpClaus**</TARGET-PROVIDED-OPERATION-REF>**

SwComponentTypes/SwcClaus/PP\_OpClaus**</**

**</VARIABLE-ACCESS> </DATA-READ-ACCESSS>**

**MULTIPLE-INSTANTIATION>**

**<SHORT-NAME>**SwcImplementations**</SHORT-NAME>**

**<SHORT-NAME>**IMPL\_SwcClaus**</SHORT-NAME>**

**<SHORT-NAME>**Code**</SHORT-NAME>**

**<AUTOSAR-ENGINEERING-OBJECT>**

**<CATEGORY>**SWSRC**</CATEGORY> </AUTOSAR-ENGINEERING-OBJECT>**

**<PROGRAMMING-LANGUAGE>**C**</PROGRAMMING-LANGUAGE>**

**<BEHAVIOR-REF DEST=**"SWC-INTERNAL-BEHAVIOR"**>**/AUTOSAR/ CONC\_670/SwcClaus/SwComponentTypes/SwcClaus/

**<ARTIFACT-DESCRIPTORS>**

**LABEL>**

**</ARTIFACT-DESCRIPTORS>**

IB\_SwcClaus**</BEHAVIOR-REF>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**Type\_Claus**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

72 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcClaus/CompuMethods/Identical**</**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</RUNNABLE-ENTITY> <RUNNABLE-ENTITY>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**<SWC-IMPLEMENTATION>**

**<CODE>**

**</CODE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</CODE-DESCRIPTORS>**

**</SWC-IMPLEMENTATION>**

**<CODE-DESCRIPTORS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SYMBOL>**RE\_SwcClaus\_10ms**</SYMBOL>**

**<SYMBOL>**RE\_SwcClaus\_Claus**</SYMBOL>**

**<SHORT-NAME>**RE\_SwcClaus\_Claus**</SHORT-NAME>**

**<SUPPORTS-MULTIPLE-INSTANTIATION>**false**</SUPPORTS-**

**<SHORT-LABEL>**AutosarEngineeringObject**</SHORT-**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**Type\_Hugo**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

73 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcClaus/CompuMethods/Identical**</**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcClaus/CompuMethods/Identical**</**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcClaus/CompuMethods/Identical**</**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<COMPU-METHOD>**

**</COMPU-METHOD>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <UNIT>**

**</UNIT> </ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**Identical**</SHORT-NAME> <CATEGORY>**IDENTICAL**</CATEGORY>**

Units/No\_Unit**</UNIT-REF>**

**<SHORT-NAME>**No\_Unit**</SHORT-NAME>**

**<SHORT-NAME>**DataTypeMappingSets**</SHORT-NAME>**

**<SHORT-NAME>**DTMS\_SwcClaus**</SHORT-NAME>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/ApplicationDataTypes/Type\_Claus**</**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/ApplicationDataTypes/Type\_Hugo**</**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/ApplicationDataTypes/Type\_Bernd**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/ImplementationDataTypes/Type\_Claus**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/ImplementationDataTypes/Type\_Hugo**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/ImplementationDataTypes/Type\_Bernd**</**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<DATA-TYPE-MAPPING-SET>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

74 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670/SwcClaus/

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/ApplicationDataTypes/Type\_Celine**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcClaus/ImplementationDataTypes/Type\_Celine**</**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**IMPLEMENTATION-DATA-TYPE-REF>**

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**<SHORT-NAME>**Type\_Claus**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Hugo**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint8**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

75 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint32**</ IMPLEMENTATION-DATA-TYPE-REF>**

**</DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/sint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**PortInterfaces**</SHORT-NAME>**

**<SHORT-NAME>**IF\_Claus**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_Hugo**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

76 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Claus**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcClaus/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Claus**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Claus**</TYPE-TREF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Hugo**</TYPE-TREF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcClaus/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Bernd**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcClaus/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Celine**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcClaus/

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Celine**</TYPE-TREF>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Bernd**</TYPE-TREF>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_Bernd**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_OpClaus**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

77 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SENDER-RECEIVER-INTERFACE> <CLIENT-SERVER-INTERFACE>**

**<SHORT-NAME>**IF\_Celine**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<OPERATIONS>**

**<ARGUMENTS>**

**</ARGUMENTS>**

**</CLIENT-SERVER-INTERFACE>**

**</OPERATIONS>**

<span id="page-77-1"></span><span id="page-77-0"></span>**A.6 DOC\_SwCluC\_SwcCompoAHB\_SWCD.arxml**

schema/r4.0 autosar\_00044.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**</CLIENT-SERVER-OPERATION>**

**Listing A.5: DOC\_SwCluC\_SwcClaus\_SWCD.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

78 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<CLIENT-SERVER-OPERATION>**

**<SHORT-NAME>**OpClaus**</SHORT-NAME>**

uint8**</TYPE-TREF> <DIRECTION>**IN**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>**

uint16**</TYPE-TREF> <DIRECTION>**IN**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>**

uint16**</TYPE-TREF> <DIRECTION>**OUT**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE>**

**<SHORT-NAME>**ArgIn\_8**</SHORT-NAME>**

**<SHORT-NAME>**ArgIn\_16**</SHORT-NAME>**

**<SHORT-NAME>**ArgOut\_16**</SHORT-NAME>**

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<ARGUMENT-DATA-PROTOTYPE>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<SHORT-NAME>**SwcCompoAHB**</SHORT-NAME>**

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

**<SHORT-NAME>**SwcCompoAHB**</SHORT-NAME>**

**ELEMENT-REF>**

**<SHORT-NAME>**RP\_Celine**</SHORT-NAME>**

**<NONQUEUED-RECEIVER-COM-SPEC>**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-

**<HANDLE-OUT-OF-RANGE>**NONE**</HANDLE-OUT-OF-**

**<HANDLE-DATA-STATUS>**false**</HANDLE-DATA-STATUS**

**<HANDLE-NEVER-RECEIVED>**false**</HANDLE-NEVER-**

**<HANDLE-TIMEOUT-TYPE>**NONE**</HANDLE-TIMEOUT-**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670 /SwcCompoAHB/Units/No\_Unit**</UNIT-REF**

**<APPLICATION-VALUE-SPECIFICATION> <CATEGORY>**VALUE**</CATEGORY>**

**</APPLICATION-VALUE-SPECIFICATION>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ PortInterfaces/IF\_Celine**</REQUIRED-INTERFACE-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ PortInterfaces/IF\_Bernd/Bernd**</DATA-**

**<ALIVE-TIMEOUT>**0.0**</ALIVE-TIMEOUT>**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ PortInterfaces/IF\_Celine/Celine**</DATA-**

**<COMPOSITION-SW-COMPONENT-TYPE>**

**<REQUIRED-COM-SPECS>**

**RANGE>**

**RECEIVED>**

**<SW-VALUE-CONT>**

**<SW-VALUES-PHYS> <V>**42**</V> </SW-VALUES-PHYS> </SW-VALUE-CONT>**

**</NONQUEUED-RECEIVER-COM-SPEC>**

**<SHORT-NAME>**PP\_Bernd**</SHORT-NAME>**

**<NONQUEUED-SENDER-COM-SPEC>**

**ELEMENT-REF>**

79 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**>**

**</INIT-VALUE>**

**</REQUIRED-COM-SPECS>**

**<PROVIDED-COM-SPECS>**

**TREF> </R-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**TYPE> <INIT-VALUE>**

**>**

**<R-PORT-PROTOTYPE>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS>**

**<PORTS>**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670 /SwcCompoAHB/Units/No\_Unit**</UNIT-REF**

**<HANDLE-OUT-OF-RANGE>**NONE**</HANDLE-OUT-OF-**

**<APPLICATION-VALUE-SPECIFICATION>**

**</APPLICATION-VALUE-SPECIFICATION>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ PortInterfaces/IF\_Bernd**</PROVIDED-INTERFACE-**

**<DATA-ELEMENT-REF DEST=**"VARIABLE-DATA-

**<HANDLE-OUT-OF-RANGE>**NONE**</HANDLE-OUT-OF-**

**<APPLICATION-VALUE-SPECIFICATION>**

**</APPLICATION-VALUE-SPECIFICATION>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ PortInterfaces/IF\_Anton**</PROVIDED-INTERFACE-**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ PortInterfaces/IF\_Bernd/Bernd**</DATA-**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670 /SwcCompoAHB/Units/No\_Unit**</UNIT-REF**

**RANGE> <INIT-VALUE>**

**</INIT-VALUE>**

**</PROVIDED-COM-SPECS>**

**<PROVIDED-COM-SPECS>**

**RANGE> <INIT-VALUE>**

**</INIT-VALUE>**

**</PROVIDED-COM-SPECS>**

**<SW-COMPONENT-PROTOTYPE>**

80 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**TREF> </P-PORT-PROTOTYPE>**

**</PORTS> <COMPONENTS>**

**TREF> </P-PORT-PROTOTYPE> <P-PORT-PROTOTYPE>**

**<SW-VALUE-CONT>**

**<SW-VALUES-PHYS> <V>**123**</V> </SW-VALUES-PHYS> </SW-VALUE-CONT>**

**</NONQUEUED-SENDER-COM-SPEC>**

**<SHORT-NAME>**PP\_Anton**</SHORT-NAME>**

**<NONQUEUED-SENDER-COM-SPEC>**

**<SW-VALUE-CONT>**

**<SW-VALUES-PHYS> <V>**456**</V> </SW-VALUES-PHYS> </SW-VALUE-CONT>**

**</NONQUEUED-SENDER-COM-SPEC>**

**<SHORT-NAME>**CPT\_SwcAnton**</SHORT-NAME>**

**>**

**ELEMENT-REF>**

**>**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ AUTOSAR/CONC\_670/SwcAnton/SwComponentTypes/

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ AUTOSAR/CONC\_670/SwcBernd/SwComponentTypes/

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ AUTOSAR/CONC\_670/SwcHugo/SwComponentTypes/

ASC\_CPT\_SwcAnton\_PP\_Anton\_CPT\_SwcHugo\_RP\_Anton

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ SwComponentTypes/SwcCompoAHB/CPT\_SwcAnton**</**

AUTOSAR/CONC\_670/SwcAnton/SwComponentTypes/

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ SwComponentTypes/SwcCompoAHB/CPT\_SwcHugo**</**

ASC\_CPT\_SwcAnton\_PP\_Anton\_CPT\_SwcBernd\_RP\_Anton

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ SwComponentTypes/SwcCompoAHB/CPT\_SwcAnton**</**

AUTOSAR/CONC\_670/SwcAnton/SwComponentTypes/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

SwcAnton/PP\_Anton**</TARGET-P-PORT-REF>**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/ AUTOSAR/CONC\_670/SwcHugo/SwComponentTypes/

SwcHugo/RP\_Anton**</TARGET-R-PORT-REF>**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

SwcAnton/PP\_Anton**</TARGET-P-PORT-REF>**

SwcAnton**</TYPE-TREF>**

SwcBernd**</TYPE-TREF>**

SwcHugo**</TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

**<SHORT-NAME>**CPT\_SwcBernd**</SHORT-NAME>**

**<SHORT-NAME>**CPT\_SwcHugo**</SHORT-NAME>**

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**<ASSEMBLY-SW-CONNECTOR>**

**</SHORT-NAME> <PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR> <ASSEMBLY-SW-CONNECTOR>**

**</SHORT-NAME> <PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

81 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**

**<SHORT-NAME>**

**</COMPONENTS> <CONNECTORS>**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

SwcBernd/RP\_Anton**</TARGET-R-PORT-REF>**

**<SHORT-NAME>**DSC\_RP\_Celine\_CPT\_SwcBernd\_RP\_Celine**<**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/ AUTOSAR/CONC\_670/SwcBernd/SwComponentTypes /SwcBernd/RP\_Celine**</TARGET-R-PORT-REF>**

**<OUTER-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcCompoAHB/SwComponentTypes/ SwcCompoAHB/RP\_Celine**</OUTER-PORT-REF>**

**<SHORT-NAME>**DSC\_PP\_Bernd\_CPT\_SwcBernd\_PP\_Bernd**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/ AUTOSAR/CONC\_670/SwcBernd/SwComponentTypes /SwcBernd/PP\_Bernd**</TARGET-P-PORT-REF>**

**<OUTER-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcCompoAHB/SwComponentTypes/ SwcCompoAHB/PP\_Bernd**</OUTER-PORT-REF>**

**<SHORT-NAME>**DSC\_PP\_Anton\_CPT\_SwcAnton\_PP\_Antone**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ SwComponentTypes/SwcCompoAHB/CPT\_SwcAnton**<**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ SwComponentTypes/SwcCompoAHB/CPT\_SwcBernd**<**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ SwComponentTypes/SwcCompoAHB/CPT\_SwcBernd**<**

**<R-PORT-IN-COMPOSITION-INSTANCE-REF>**

**/CONTEXT-COMPONENT-REF>**

**</R-PORT-IN-COMPOSITION-INSTANCE-REF>**

**<P-PORT-IN-COMPOSITION-INSTANCE-REF>**

**/CONTEXT-COMPONENT-REF>**

**</P-PORT-IN-COMPOSITION-INSTANCE-REF>**

**<P-PORT-IN-COMPOSITION-INSTANCE-REF>**

**/CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR> <DELEGATION-SW-CONNECTOR>**

**/SHORT-NAME> <INNER-PORT-IREF>**

**</INNER-PORT-IREF>**

**SHORT-NAME> <INNER-PORT-IREF>**

**</INNER-PORT-IREF>**

**SHORT-NAME> <INNER-PORT-IREF>**

**</DELEGATION-SW-CONNECTOR> <DELEGATION-SW-CONNECTOR>**

82 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</DELEGATION-SW-CONNECTOR> <DELEGATION-SW-CONNECTOR>**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/ SwComponentTypes/SwcCompoAHB/CPT\_SwcBernd**</**

AUTOSAR/CONC\_670/SwcBernd/SwComponentTypes/

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/ AUTOSAR/CONC\_670/SwcAnton/SwComponentTypes /SwcAnton/PP\_Anton**</TARGET-P-PORT-REF>**

**<OUTER-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcCompoAHB/SwComponentTypes/ SwcCompoAHB/PP\_Anton**</OUTER-PORT-REF>**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"

DataTypeMappingSets/DTMS\_SwcCompoAHB**</DATA-TYPE-**

**>**/AUTOSAR/CONC\_670/SwcCompoAHB/

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**/COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**Type\_Hugo**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**/COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME>**

83 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCompoAHB/CompuMethods/Identical**<**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCompoAHB/CompuMethods/Identical**<**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</P-PORT-IN-COMPOSITION-INSTANCE-REF>**

**</INNER-PORT-IREF>**

**<DATA-TYPE-MAPPING-REFS>**

**MAPPING-REF> </DATA-TYPE-MAPPING-REFS> </COMPOSITION-SW-COMPONENT-TYPE>**

**</CONNECTORS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</DELEGATION-SW-CONNECTOR>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**/COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**/COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

**<SHORT-NAME>**Identical**</SHORT-NAME> <CATEGORY>**IDENTICAL**</CATEGORY>**

**<SHORT-NAME>**DataTypeMappingSets**</SHORT-NAME>**

**<SHORT-NAME>**DTMS\_SwcCompoAHB**</SHORT-NAME>**

**APPLICATION-DATA-TYPE-REF>**

84 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Units/No\_Unit**</UNIT-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670/SwcCompoAHB/

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoAHB/ApplicationDataTypes/Type\_Hugo**</**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCompoAHB/CompuMethods/Identical**<**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCompoAHB/CompuMethods/Identical**<**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<COMPU-METHOD>**

**</COMPU-METHOD>**

**<DATA-TYPE-MAPPING-SET>**

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoAHB/ImplementationDataTypes/Type\_Hugo**<**

SwcCompoAHB/ApplicationDataTypes/Type\_Bernd**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoAHB/ImplementationDataTypes/Type\_Bernd

SwcCompoAHB/ApplicationDataTypes/Type\_Celine**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

SwcCompoAHB/ApplicationDataTypes/Type\_Anton**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoAHB/ImplementationDataTypes/Type\_Anton

Type\_Celine**</IMPLEMENTATION-DATA-TYPE-REF>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

SwcCompoAHB/ImplementationDataTypes/

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**/IMPLEMENTATION-DATA-TYPE-REF>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**<SHORT-NAME>**Type\_Anton**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

85 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</IMPLEMENTATION-DATA-TYPE-REF>**

**</IMPLEMENTATION-DATA-TYPE-REF>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**Type\_Hugo**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint8**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/sint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**PortInterfaces**</SHORT-NAME>**

**<SHORT-NAME>**IF\_Hugo**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

86 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Claus**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint32**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_Bernd**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

87 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**IF\_Celine**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**>**/AUTOSAR/CONC\_670/SwcCompoAHB/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Bernd**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**>**/AUTOSAR/CONC\_670/SwcCompoAHB/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Celine**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**>**/AUTOSAR/CONC\_670/SwcCompoAHB/

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Celine**</TYPE-TREF>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Bernd**</TYPE-TREF>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Hugo**</TYPE-TREF>**

**</SENDER-RECEIVER-INTERFACE> <CLIENT-SERVER-INTERFACE>**

**<OPERATIONS>**

**<ARGUMENTS>**

**</ARGUMENTS>**

**</CLIENT-SERVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</OPERATIONS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**</ELEMENTS>**

**</CLIENT-SERVER-OPERATION>**

**<SHORT-NAME>**IF\_Anton**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

88 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>**IF\_OpHugo**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**OpHugo**</SHORT-NAME>**

uint8**</TYPE-TREF> <DIRECTION>**IN**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>**

uint16**</TYPE-TREF> <DIRECTION>**IN**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>**

uint16**</TYPE-TREF> <DIRECTION>**OUT**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE>**

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Anton**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**>**/AUTOSAR/CONC\_670/SwcCompoAHB/

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Anton**</TYPE-TREF>**

**<SHORT-NAME>**ArgIn\_8**</SHORT-NAME>**

**<SHORT-NAME>**ArgIn\_16**</SHORT-NAME>**

**<SHORT-NAME>**ArgOut\_16**</SHORT-NAME>**

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<ARGUMENT-DATA-PROTOTYPE>**

**<CLIENT-SERVER-OPERATION>**

**</AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <UNIT>**

**</UNIT> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<SHORT-NAME>**No\_Unit**</SHORT-NAME>**

**Listing A.6: DOC\_SwCluC\_SwcCompoAHB\_SWCD.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

<span id="page-88-1"></span><span id="page-88-0"></span>**A.7 DOC\_SwCluC\_SwcCompoHost\_SWCD.arxml**

schema/r4.0 AUTOSAR\_00044.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<PORTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<SHORT-NAME>**SwcCompoHost**</SHORT-NAME>**

**<P-PORT-PROTOTYPE>**

**TREF> </P-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

**<SHORT-NAME>**SwcCompoHost**</SHORT-NAME>**

**<SHORT-NAME>**PP\_Celine**</SHORT-NAME>**

**<SHORT-NAME>**RP\_Bernd**</SHORT-NAME>**

89 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcCompoHost/ PortInterfaces/IF\_Celine**</PROVIDED-INTERFACE-**

**<COMPOSITION-SW-COMPONENT-TYPE>**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcCompoHost/ PortInterfaces/IF\_Bernd**</REQUIRED-INTERFACE-**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/AUTOSAR/CONC\_670/SwcCompoHost/ PortInterfaces/IF\_Hugo**</REQUIRED-INTERFACE-**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ AUTOSAR/CONC\_670/SwcClaus/SwComponentTypes/

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/ AUTOSAR/CONC\_670/SwcCeline/SwComponentTypes/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

**<SHORT-NAME>**DSC\_PP\_Celine\_CPT\_SwcCeline\_PP\_Celine

**<P-PORT-IN-COMPOSITION-INSTANCE-REF>**

**/CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

ASC\_CPT\_SwcCeline\_PP\_Celine\_CPT\_SwcClaus\_RP\_Celine

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoHost/ SwComponentTypes/SwcCompoHost/CPT\_SwcCeline**<**

AUTOSAR/CONC\_670/SwcCeline/SwComponentTypes/ SwcCeline/PP\_Celine**</TARGET-P-PORT-REF>**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoHost/ SwComponentTypes/SwcCompoHost/CPT\_SwcClaus**</**

AUTOSAR/CONC\_670/SwcClaus/SwComponentTypes/ SwcClaus/RP\_Celine**</TARGET-R-PORT-REF>**

**<SHORT-NAME>**RP\_Hugo**</SHORT-NAME>**

**<SHORT-NAME>**CPT\_SwcClaus**</SHORT-NAME>**

**<SHORT-NAME>**CPT\_SwcCeline**</SHORT-NAME>**

**TREF> </R-PORT-PROTOTYPE> <R-PORT-PROTOTYPE>**

**TREF> </R-PORT-PROTOTYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**<ASSEMBLY-SW-CONNECTOR>**

**</SHORT-NAME> <PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR> <DELEGATION-SW-CONNECTOR>**

**</SHORT-NAME> <INNER-PORT-IREF>**

90 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**

SwcClaus**</TYPE-TREF>**

SwcCeline**</TYPE-TREF>**

**</PORTS> <COMPONENTS>**

**</COMPONENTS> <CONNECTORS>**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoHost/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

CPT\_SwcCeline**</CONTEXT-COMPONENT-REF> <TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

SwComponentTypes/SwcCeline/PP\_Celine**</**

**<OUTER-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcCompoHost/SwComponentTypes/ SwcCompoHost/PP\_Celine**</OUTER-PORT-REF>**

**<SHORT-NAME>**DSC\_RP\_Bernd\_CPT\_SwcClaus\_RP\_Bernd**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/ AUTOSAR/CONC\_670/SwcClaus/SwComponentTypes /SwcClaus/RP\_Bernd**</TARGET-R-PORT-REF>**

**<OUTER-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcCompoHost/SwComponentTypes/ SwcCompoHost/RP\_Bernd**</OUTER-PORT-REF>**

**<SHORT-NAME>**DSC\_RP\_Hugo\_CPT\_SwcCeline\_RP\_Hugo**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-

CPT\_SwcCeline**</CONTEXT-COMPONENT-REF> <TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

**<OUTER-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/SwcCompoHost/SwComponentTypes/ SwcCompoHost/RP\_Hugo**</OUTER-PORT-REF>**

SwComponentTypes/SwcCompoHost/

AUTOSAR/CONC\_670/SwcCeline/

**</R-PORT-IN-COMPOSITION-INSTANCE-REF>**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoHost/

SwComponentTypes/SwcCeline/RP\_Hugo**</TARGET**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/SwcCompoHost/ SwComponentTypes/SwcCompoHost/CPT\_SwcClaus

SwComponentTypes/SwcCompoHost/

AUTOSAR/CONC\_670/SwcCeline/

**</P-PORT-IN-COMPOSITION-INSTANCE-REF>**

**<R-PORT-IN-COMPOSITION-INSTANCE-REF>**

**</CONTEXT-COMPONENT-REF>**

**</R-PORT-IN-COMPOSITION-INSTANCE-REF>**

**<R-PORT-IN-COMPOSITION-INSTANCE-REF>**

**TARGET-P-PORT-REF>**

**</INNER-PORT-IREF>**

**SHORT-NAME> <INNER-PORT-IREF>**

**</INNER-PORT-IREF>**

**SHORT-NAME> <INNER-PORT-IREF>**

**</INNER-PORT-IREF>**

**<DATA-TYPE-MAPPING-REFS>**

**</CONNECTORS>**

**</DELEGATION-SW-CONNECTOR>**

91 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</DELEGATION-SW-CONNECTOR> <DELEGATION-SW-CONNECTOR>**

**-R-PORT-REF>**

**</DELEGATION-SW-CONNECTOR> <DELEGATION-SW-CONNECTOR>**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"

DataTypeMappingSets/DTMS\_SwcCompoHost**</DATA-TYPE**

**>**/AUTOSAR/CONC\_670/SwcCompoHost/

**<SHORT-NAME>**ApplicationDataTypes**</SHORT-NAME>**

**<SHORT-NAME>**Type\_Claus**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**</COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**</COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**</COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCompoHost/CompuMethods/Identical

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

92 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCompoHost/CompuMethods/Identical

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCompoHost/CompuMethods/Identical

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**-MAPPING-REF> </DATA-TYPE-MAPPING-REFS> </COMPOSITION-SW-COMPONENT-TYPE>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE> <APPLICATION-PRIMITIVE-DATA-TYPE> <SHORT-NAME>**Type\_Hugo**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS>**

**</COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

**<SHORT-NAME>**Identical**</SHORT-NAME> <CATEGORY>**IDENTICAL**</CATEGORY>**

**<SHORT-NAME>**DataTypeMappingSets**</SHORT-NAME>**

**<SHORT-NAME>**DTMS\_SwcCompoHost**</SHORT-NAME>**

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**APPLICATION-DATA-TYPE-REF>**

93 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Units/No\_Unit**</UNIT-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

**<UNIT-REF DEST=**"UNIT"**>**/AUTOSAR/CONC\_670/SwcCompoHost/

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

SwcCompoHost/ImplementationDataTypes/ Type\_Claus**</IMPLEMENTATION-DATA-TYPE-REF>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

SwcCompoHost/ApplicationDataTypes/Type\_Claus**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

SwcCompoHost/ApplicationDataTypes/Type\_Bernd**</**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/AUTOSAR/ CONC\_670/SwcCompoHost/CompuMethods/Identical

**<CATEGORY>**VALUE**</CATEGORY>**

**</SW-DATA-DEF-PROPS>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<COMPU-METHOD>**

**</COMPU-METHOD>**

**<DATA-TYPE-MAPPING-SET>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

SwcCompoHost/ApplicationDataTypes/Type\_Celine**<**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

SwcCompoHost/ApplicationDataTypes/Type\_Hugo**</**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoHost/ImplementationDataTypes/Type\_Hugo

SwcCompoHost/ImplementationDataTypes/ Type\_Bernd**</IMPLEMENTATION-DATA-TYPE-REF>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

SwcCompoHost/ImplementationDataTypes/ Type\_Celine**</IMPLEMENTATION-DATA-TYPE-REF>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/AUTOSAR/CONC\_670/

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**/APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**APPLICATION-DATA-TYPE-REF> <IMPLEMENTATION-DATA-TYPE-REF DEST=**"

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint8**</ IMPLEMENTATION-DATA-TYPE-REF>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**<SHORT-NAME>**Type\_Bernd**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Celine**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/sint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

94 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</IMPLEMENTATION-DATA-TYPE-REF>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Claus**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint16**</ IMPLEMENTATION-DATA-TYPE-REF>**

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

IMPLEMENTATION-DATA-TYPE"**>**/AUTOSAR\_Platform/

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**Type\_Hugo**</SHORT-NAME> <CATEGORY>**TYPE\_REFERENCE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**PortInterfaces**</SHORT-NAME>**

**<SHORT-NAME>**IF\_Claus**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

95 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Claus**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**>**/AUTOSAR/CONC\_670/SwcCompoHost/

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Claus**</TYPE-TREF>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"

ImplementationDataTypes/uint32**</ IMPLEMENTATION-DATA-TYPE-REF>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE> <IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<SENDER-RECEIVER-INTERFACE>**

**<DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**IF\_Bernd**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<CLIENT-SERVER-OPERATION>**

**<SHORT-NAME>**IF\_OpClaus**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**OpClaus**</SHORT-NAME>**

**<SHORT-NAME>**ArgIn\_8**</SHORT-NAME>**

**<ARGUMENT-DATA-PROTOTYPE>**

96 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SENDER-RECEIVER-INTERFACE> <CLIENT-SERVER-INTERFACE>**

**<SHORT-NAME>**IF\_Celine**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Bernd**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**>**/AUTOSAR/CONC\_670/SwcCompoHost/

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**<SHORT-NAME>**Celine**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**>**/AUTOSAR/CONC\_670/SwcCompoHost/

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Celine**</TYPE-TREF>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Bernd**</TYPE-TREF>**

**</SENDER-RECEIVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**<OPERATIONS>**

**<ARGUMENTS>**

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

**<TYPE-TREF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_Platform/ImplementationDataTypes/

uint8**</TYPE-TREF> <DIRECTION>**IN**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>**

uint16**</TYPE-TREF> <DIRECTION>**IN**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE> <ARGUMENT-DATA-PROTOTYPE>**

uint16**</TYPE-TREF> <DIRECTION>**OUT**</DIRECTION> </ARGUMENT-DATA-PROTOTYPE>**

**<SERVICE-KIND>**VENDOR-SPECIFIC**</SERVICE-KIND>**

**</ARGUMENTS>**

**</CLIENT-SERVER-INTERFACE> <SENDER-RECEIVER-INTERFACE>**

**</OPERATIONS>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <UNIT>**

**</UNIT> </ELEMENTS>**

**</CLIENT-SERVER-OPERATION>**

**<SHORT-NAME>**IF\_Hugo**</SHORT-NAME> <IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**<SHORT-NAME>**No\_Unit**</SHORT-NAME>**

97 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SENDER-RECEIVER-INTERFACE>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<SHORT-NAME>**Hugo**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**>**/AUTOSAR/CONC\_670/SwcHugo/

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**CALIBRATION-ACCESS> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"

ApplicationDataTypes/Type\_Hugo**</TYPE-TREF>**

**<SHORT-NAME>**ArgIn\_16**</SHORT-NAME>**

**<SHORT-NAME>**ArgOut\_16**</SHORT-NAME>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-97-1"></span><span id="page-97-0"></span>**A.8 DOC\_SwCluC\_Sys\_TopLvl\_SWCD.arxml**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<COMPONENTS>**

**</COMPONENTS> <CONNECTORS>**

**<SHORT-NAME>**PCT\_TopLvl**</SHORT-NAME>**

schema/r4.0 AUTOSAR\_00046.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**Listing A.7: DOC\_SwCluC\_SwcCompoHost\_SWCD.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

SwcCompoAHB**</TYPE-TREF>**

/SwcCompoHost**</TYPE-TREF>**

**<SHORT-NAME>**CPT\_SwcCompoAHB**</SHORT-NAME>**

**<SHORT-NAME>**CPT\_SwcCompoHost**</SHORT-NAME>**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ AUTOSAR/CONC\_670/SwcCompoAHB/SwComponentTypes/

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ AUTOSAR/CONC\_670/SwcCompoHost/SwComponentTypes

**<SHORT-NAME>**ASC\_PP\_Celine\_RP\_Celine**</SHORT-NAME>**

**<COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>**TopLvl**</SHORT-NAME>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**<ASSEMBLY-SW-CONNECTOR>**

98 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<PROVIDER-IREF>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoHost**</**

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoAHB**</**

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

**<SHORT-NAME>**ASC\_PP\_Bernd\_RP\_Bernd**</SHORT-NAME>**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoAHB**</**

**<TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoHost**</**

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

SwComponentTypes/SwcCompoHost/RP\_Bernd**</**

AUTOSAR/CONC\_670/SwcCompoHost/

SwComponentTypes/SwcCompoAHB/PP\_Bernd**</**

SwComponentTypes/SwcCompoAHB/RP\_Celine**</**

SwComponentTypes/SwcCompoHost/PP\_Celine**</**

AUTOSAR/CONC\_670/SwcCompoHost/

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**CONTEXT-COMPONENT-REF>**

**TARGET-R-PORT-REF>**

**TARGET-P-PORT-REF>**

AUTOSAR/CONC\_670/SwcCompoAHB/

**TARGET-R-PORT-REF>**

AUTOSAR/CONC\_670/SwcCompoAHB/

**TARGET-P-PORT-REF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR> <ASSEMBLY-SW-CONNECTOR>**

**<PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

99 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</CONNECTORS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**Listing A.8: DOC\_SwCluC\_Sys\_TopLvl\_SWCD.arxml**

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance" **xsi:schemaLocation=**

**<SHORT-NAME>**CpSoftwareClusters**</SHORT-NAME>**

**<SHORT-NAME>**SwClu\_Host**</SHORT-NAME>**

**COMPOSITION-REF>**

**<SHORT-NAME>**SwClu\_AHB**</SHORT-NAME> <CATEGORY>**APPLICATION\_SOFTWARE\_CLUSTER**</CATEGORY>**

**<SW-COMPONENT-PROTOTYPE-ASSIGNMENT>**

**TARGET-COMPONENT-REF>**

**</SW-COMPONENT-PROTOTYPE-ASSIGNMENT>**

**<SW-COMPONENT-PROTOTYPE-ASSIGNMENT>**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ PCFG\_SYS/Systems/System/CPT\_TopLvl**</CONTEXT-**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoHost**</**

"http://autosar.org/schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<SHORT-NAME>**PCFG\_SYS**</SHORT-NAME>**

**<CP-SOFTWARE-CLUSTER>**

**<CATEGORY>**HOST\_SOFTWARE\_CLUSTER**</CATEGORY> <SW-COMPONENT-ASSIGNMENTS>**

**<SW-COMPONENT-IREF>**

**</SW-COMPONENT-IREF>**

**</SW-COMPONENT-ASSIGNMENTS>**

**<SW-COMPONENT-IREF>**

100 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</CP-SOFTWARE-CLUSTER> <CP-SOFTWARE-CLUSTER>**

**<SW-COMPONENT-ASSIGNMENTS>**

<span id="page-99-1"></span><span id="page-99-0"></span>**A.9 DOC\_SwCluC\_Sys\_SwClusters.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0"

**<USED-LANGUAGES></USED-LANGUAGES>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**</AUTOSAR>**

**<ADMIN-DATA>**

**</ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<AR-PACKAGES> <AR-PACKAGE>**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-

**COMPOSITION-REF>**

**</SW-COMPONENT-IREF>**

**</SW-COMPONENT-ASSIGNMENTS>**

**Listing A.9: DOC\_SwCluC\_Sys\_SwClusters.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**</CP-SOFTWARE-CLUSTER>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-100-1"></span><span id="page-100-0"></span>**A.10 DOC\_SwCluC\_Sys\_Descr\_TopLvl.arxml**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<MAPPINGS>**

**<SHORT-NAME>**PCT\_TopLvl**</SHORT-NAME>**

**<SYSTEM-MAPPING>**

**>**

**<SHORT-NAME>**Systems**</SHORT-NAME>**

**<SHORT-NAME>**System\_TopLvl**</SHORT-NAME> <CATEGORY>**ECU\_SYSTEM\_DESCRIPTION**</CATEGORY>**

101 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**Sys\_TopLvl\_Maps**</SHORT-NAME> <PORT-ELEMENT-TO-COM-RESOURCE-MAPPINGS>**

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

schema/r4.0 AUTOSAR\_00044.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS> <SYSTEM>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**TARGET-COMPONENT-REF>**

**</SW-COMPONENT-PROTOTYPE-ASSIGNMENT>**

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ PCFG\_SYS/Systems/System/CPT\_TopLvl**</CONTEXT-**

PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoAHB**</**

**<SHORT-NAME>**Res\_Map\_DE\_Anton**</SHORT-NAME> <COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

ComResourcePool/Anton**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoAHB**<**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

AUTOSAR/CONC\_670/SwcCompoAHB/

/PCT\_TopLvl/Systems/System\_TopLvl/ Sys\_TopLvl**</CONTEXT-COMPOSITION-REF> <CONTEXT-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

SwComponentTypes/SwcCompoAHB/PP\_Anton**</**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoAHB/PortInterfaces/IF\_Anton/ Anton**</TARGET-DATA-PROTOTYPE-REF>**

CpSoftwareClusterResourcePools/

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**CONTEXT-PORT-REF>**

**</VARIABLE-DATA-PROTOTYPE-IREF>**

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**CONTEXT-PORT-REF>**

**</VARIABLE-DATA-PROTOTYPE-IREF>**

**MAPPING>**

102 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

**/CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**MAPPING>**

**>**

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

ComResourcePool/Bernd**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoAHB**<**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

AUTOSAR/CONC\_670/SwcCompoAHB/

/PCT\_TopLvl/Systems/System\_TopLvl/ Sys\_TopLvl**</CONTEXT-COMPOSITION-REF> <CONTEXT-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

SwComponentTypes/SwcCompoAHB/PP\_Bernd**</**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoAHB/PortInterfaces/IF\_Bernd/ Bernd**</TARGET-DATA-PROTOTYPE-REF>**

**<SHORT-NAME>**Res\_Map\_DE\_Bernd**</SHORT-NAME> <COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**/CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

**<SHORT-NAME>**Res\_Map\_DE\_Celine**</SHORT-NAME> <COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

ComResourcePool/Celine**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoHost

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

AUTOSAR/CONC\_670/SwcCompoHost/

/PCT\_TopLvl/Systems/System\_TopLvl/ Sys\_TopLvl**</CONTEXT-COMPOSITION-REF> <CONTEXT-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoHost/PortInterfaces/IF\_Celine/ Celine**</TARGET-DATA-PROTOTYPE-REF>**

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

SwComponentTypes/SwcCompoHost/PP\_Celine**<**

CpSoftwareClusterResourcePools/

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**/CONTEXT-PORT-REF>**

**</VARIABLE-DATA-PROTOTYPE-IREF>**

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**CONTEXT-PORT-REF>**

**</VARIABLE-DATA-PROTOTYPE-IREF>**

103 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**MAPPING>**

**>**

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

ComResourcePool/Celine**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoHost

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

AUTOSAR/CONC\_670/SwcCompoHost/

**</TARGET-DATA-PROTOTYPE-REF>**

/PCT\_TopLvl/Systems/System\_TopLvl/ Sys\_TopLvl**</CONTEXT-COMPOSITION-REF> <CONTEXT-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

SwComponentTypes/SwcCompoHost/RP\_Hugo**</**

SwcCompoHost/PortInterfaces/IF\_Hugo/Hugo

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/

**<SHORT-NAME>**Res\_Map\_DE\_Hugo**</SHORT-NAME> <COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**>**

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

**<CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <SHORT-NAME>**Res\_Map\_BaseConfigCheck\_AHB**</**

**<L-2 L=**"EN"**>**Software Cluster resource

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

mapping Base Config Check AHB for the

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

SwClusCResourcePool/BaseConfigCheck\_AHB**</**

**<SHORT-NAME>**Res\_Map\_XccBaseSocket\_AHB**</SHORT-**

**<L-2 L=**"EN"**>**Software Cluster resource mapping Xcc Base Socket AHB for the

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

SwClusCResourcePool/XccBaseSocket\_AHB**</**

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

**</PORT-ELEMENT-TO-COM-RESOURCE-MAPPINGS> <SOFTWARE-CLUSTER-TO-RESOURCE-MAPPINGS>**

complete ECU**</L-2>**

CONC\_670/SysResPool/

**SERVICE-RESOURCE-REF>**

complete ECU**</L-2>**

CONC\_670/SysResPool/

**SERVICE-RESOURCE-REF>**

AUTOSAR/CONC\_670/PCFG\_SYS/

AUTOSAR/CONC\_670/PCFG\_SYS/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

AUTOSAR/CONC\_670/PCFG\_SYS/

AUTOSAR/CONC\_670/PCFG\_SYS/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**MAPPING>**

**<DESC>**

**</DESC>**

**REF> <REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

**NAME>**

**<DESC>**

**</DESC>**

**REF> <REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

104 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**SHORT-NAME>**

**<SHORT-NAME>**Res\_Map\_OsBaseSocket\_AHB**</SHORT-**

**<L-2 L=**"EN"**>**Software Cluster resource mapping Xcc Base Socket AHB for the

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

OsResourcePool/OsBaseSocket\_AHB**</SERVICE-**

**<SHORT-NAME>**Res\_Map\_OsTask\_50ms**</SHORT-NAME>**

mapping OsTask\_50ms for the complete ECU

**<L-2 L=**"EN"**>**Software Cluster resource

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

AUTOSAR/CONC\_670/PCFG\_SYS/

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

**</L-2>**

105 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DESC>**

**</DESC>**

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/ OsResourcePool/OsTask\_50ms**</SERVICE-**

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<SHORT-NAME>**Res\_Map\_OsTask\_10ms**</SHORT-NAME>**

mapping OsTask\_10ms for the complete ECU

**<L-2 L=**"EN"**>**Software Cluster resource

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

complete ECU**</L-2>**

CONC\_670/SysResPool/

**RESOURCE-REF>**

**</L-2>**

**<DESC>**

**</DESC>**

**REF> <REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

AUTOSAR/CONC\_670/PCFG\_SYS/

AUTOSAR/CONC\_670/PCFG\_SYS/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**NAME>**

**<DESC>**

**</DESC>**

**REF> <REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

AUTOSAR/CONC\_670/PCFG\_SYS/

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

ECU**</L-2>**

**> <DESC>**

**</DESC>**

**REF> <REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/ OsResourcePool/OsTask\_10ms**</SERVICE-**

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<SHORT-NAME>**Res\_Map\_Disp\_50ms\_Ph1**</SHORT-NAME**

mapping Disp\_50ms\_Ph1 for the complete

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

**<L-2 L=**"EN"**>**Software Cluster resource

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

AUTOSAR/CONC\_670/PCFG\_SYS/

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

ECU**</L-2>**

**> <DESC>**

**</DESC>**

**REF> <REQUESTER-REFS>**

106 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

OsResourcePool/Disp\_50ms\_Ph1**</SERVICE-**

**<SHORT-NAME>**Res\_Map\_Disp\_10ms\_Ph1**</SHORT-NAME**

mapping Disp\_50ms\_Ph1 for the complete

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

**<L-2 L=**"EN"**>**Software Cluster resource

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

AUTOSAR/CONC\_670/PCFG\_SYS/

**REF> <REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

**<SWC-TO-ECU-MAPPING>**

**<COMPONENT-IREFS> <COMPONENT-IREF>**

> **> </COMPONENT-IREF> <COMPONENT-IREF>**

**<SW-MAPPINGS>**

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<SHORT-NAME>**SWC\_TopLvl\_Map**</SHORT-NAME>**

**</SOFTWARE-CLUSTER-TO-RESOURCE-MAPPINGS>**

**COMPOSITION-REF>**

**COMPOSITION-REF>**

**</COMPONENT-IREF> </COMPONENT-IREFS>**

**</SWC-TO-ECU-MAPPING>**

**<ROOT-SW-COMPOSITION-PROTOTYPE>**

**</ROOT-SW-COMPOSITION-PROTOTYPE>**

107 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**Sys\_TopLvl**</SHORT-NAME>**

**<ROOT-SOFTWARE-COMPOSITIONS>**

**</SW-MAPPINGS> </SYSTEM-MAPPING>**

**TREF>**

**</MAPPINGS>**

OsResourcePool/Disp\_10ms\_Ph1**</SERVICE-**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/PCT\_TopLvl/Systems/

System\_TopLvl/Sys\_TopLvl**</CONTEXT-**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/

PCT\_TopLvl/SwComponentTypes/TopLvl/ CPT\_SwcCompoHost**</TARGET-COMPONENT-REF**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/PCT\_TopLvl/Systems/

System\_TopLvl/Sys\_TopLvl**</CONTEXT-**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/

PCT\_TopLvl/SwComponentTypes/TopLvl/ CPT\_SwcCompoAHB**</TARGET-COMPONENT-REF>**

**<ECU-INSTANCE-REF DEST=**"ECU-INSTANCE"**>**/

**<SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl**</SOFTWARE-COMPOSITION-**

AUTOSAR/CONC\_670/PCFG\_SYS/EcuInstances/ Machine\_Host\_AHB**</ECU-INSTANCE-REF>**

**REF> </REQUESTER-REFS>**

**</ROOT-SOFTWARE-COMPOSITIONS>**

**CLUSTER-REF>**

**CLUSTER-REF>**

**<CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL> <CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**<SYSTEM-VERSION>**1.0.0**</SYSTEM-VERSION>**

**Listing A.10: DOC\_SwCluC\_Sys\_Descr\_TopLvl.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**EcuInstances**</SHORT-NAME>**

108 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**Machine\_Host\_AHB**</SHORT-NAME>**

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/AUTOSAR/CONC\_670/PCFG\_SYS/

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/AUTOSAR/CONC\_670/PCFG\_SYS/

CpSoftwareClusters/SwClu\_Host**</CP-SOFTWARE-**

CpSoftwareClusters/SwClu\_AHB**</CP-SOFTWARE-**

**<SW-CLUSTERS>**

**</SW-CLUSTERS>**

**</SYSTEM> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-107-1"></span><span id="page-107-0"></span>**A.11 DOC\_SwCluC\_Sys\_HWT.arxml**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<ECU-INSTANCE>**

**</ECU-INSTANCE>**

**<SHORT-NAME>**PCFG\_SYS**</SHORT-NAME>**

schema/r4.0 AUTOSAR\_00046.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**</AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<RESOURCES>**

**ID>**

**<COM-PROPS>**

**</COM-PROPS>**

**ID>**

**<COM-PROPS>**

**</COM-PROPS>**

**<SHORT-NAME>**SysResPool**</SHORT-NAME>**

**Listing A.11: DOC\_SwCluC\_Sys\_HWT.arxml**

<span id="page-108-1"></span><span id="page-108-0"></span>**A.12 DOC\_SwCluC\_Sys\_ResPoolCommunicationResources.arxml**

**<SHORT-NAME>**CpSoftwareClusterResourcePools**</SHORT-NAME>**

**<CP-SOFTWARE-CLUSTER-COMMUNICATION-RESOURCE>**

**<SEND-INDICATION>**NONE**</SEND-INDICATION>**

**<SEND-INDICATION>**NONE**</SEND-INDICATION>**

**</CP-SOFTWARE-CLUSTER-COMMUNICATION-RESOURCE> <CP-SOFTWARE-CLUSTER-COMMUNICATION-RESOURCE>**

**</CP-SOFTWARE-CLUSTER-COMMUNICATION-RESOURCE> <CP-SOFTWARE-CLUSTER-COMMUNICATION-RESOURCE>**

**<GLOBAL-RESOURCE-ID>**0xda1a0001**</GLOBAL-RESOURCE-**

**<GLOBAL-RESOURCE-ID>**0xda1a0002**</GLOBAL-RESOURCE-**

**<SHORT-NAME>**ComResourcePool**</SHORT-NAME>**

**<SHORT-NAME>**Anton**</SHORT-NAME>**

**<SHORT-NAME>**Bernd**</SHORT-NAME>**

109 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<IS-MANDATORY>**false**</IS-MANDATORY>**

**<IS-MANDATORY>**false**</IS-MANDATORY>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<CP-SOFTWARE-CLUSTER-RESOURCE-POOL>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**<GLOBAL-RESOURCE-ID>**0xda1a0003**</GLOBAL-RESOURCE-**

**<GLOBAL-RESOURCE-ID>**0xda1a0004**</GLOBAL-RESOURCE-**

**<SEND-INDICATION>**NONE**</SEND-INDICATION>**

**<SEND-INDICATION>**NONE**</SEND-INDICATION>**

**</CP-SOFTWARE-CLUSTER-COMMUNICATION-RESOURCE>**

**</CP-SOFTWARE-CLUSTER-COMMUNICATION-RESOURCE> <CP-SOFTWARE-CLUSTER-COMMUNICATION-RESOURCE>**

**<SHORT-NAME>**Celine**</SHORT-NAME>**

**<SHORT-NAME>**Hugo**</SHORT-NAME>**

**</CP-SOFTWARE-CLUSTER-RESOURCE-POOL>**

**Listing A.12: DOC\_SwCluC\_Sys\_ResPoolCommunicationResources.arxml**

<span id="page-109-1"></span><span id="page-109-0"></span>**A.13 DOC\_SwCluC\_Sys\_ResPoolServiceResources.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<CP-SOFTWARE-CLUSTER-RESOURCE-POOL>**

110 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**OsResourcePool**</SHORT-NAME>**

**<SHORT-NAME>**CpSoftwareClusterResourcePools**</SHORT-NAME>**

**<IS-MANDATORY>**false**</IS-MANDATORY>**

**<IS-MANDATORY>**false**</IS-MANDATORY>**

**ID>**

**<COM-PROPS>**

**</COM-PROPS>**

**ID>**

**<COM-PROPS>**

**</COM-PROPS>**

**</RESOURCES>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<SHORT-NAME>**SysResPool**</SHORT-NAME>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**<CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE>**

SWS\_SwCluC\_90002**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY> </CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**OsTask\_1ms**</SHORT-NAME>**

SWS\_SwCluC\_90004**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**OsTask\_5ms**</SHORT-NAME>**

SWS\_SwCluC\_90004**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**OsTask\_50ms**</SHORT-NAME>**

SWS\_SwCluC\_90004**</L-2>**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

111 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**REF>**

**<DESC>**

**</DESC>**

**REF>**

**<DESC>**

**</DESC>**

**ID>**

**<SHORT-NAME>**OsBaseSocket\_AHB**</SHORT-NAME>**

**<L-2 L=**"EN"**>**OsTask resource according

**<L-2 L=**"EN"**>**OsTask resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK**</CATEGORY>**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<L-2 L=**"EN"**>**OsTask resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK**</CATEGORY>**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<L-2 L=**"EN"**>**OsTask resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK**</CATEGORY>**

**<GLOBAL-RESOURCE-ID>**0x05000002**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

OsResourceNeeds/OsTask\_5ms**</RESOURCE-NEEDS-**

**<GLOBAL-RESOURCE-ID>**0x05000001**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

OsResourceNeeds/OsTask\_1ms**</RESOURCE-NEEDS-**

**<CATEGORY>**SWCLUSTER\_RES\_OS\_BASE\_SOCKET**</CATEGORY> <GLOBAL-RESOURCE-ID>**0x05000000**</GLOBAL-RESOURCE-**

**<RESOURCES>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**ID>**

**ID>**

**<GLOBAL-RESOURCE-ID>**0x05000003**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

OsResourceNeeds/OsTask\_50ms**</RESOURCE-NEEDS-**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**OsTask\_10ms**</SHORT-NAME>**

SWS\_SwCluC\_90004**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**Disp\_1ms\_Ph1**</SHORT-NAME>**

SWS\_SwCluC\_90007**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**Disp\_5ms\_Ph1**</SHORT-NAME>**

SWS\_SwCluC\_90007**</L-2>**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<L-2 L=**"EN"**>**OsTask resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK**</CATEGORY>**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<GLOBAL-RESOURCE-ID>**0x05000004**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

**<L-2 L=**"EN"**>**Task dispatcher resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK\_DISPATCHER**</**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<GLOBAL-RESOURCE-ID>**0x05000005**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

**<L-2 L=**"EN"**>**Task dispatcher resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK\_DISPATCHER**</**

OsResourceNeeds/OsTask\_1ms**</RESOURCE-NEEDS-**

OsResourceNeeds/OsTask\_10ms**</RESOURCE-NEEDS-**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

**REF>**

**CATEGORY>**

**REF>**

**CATEGORY>**

112 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DESC>**

**</DESC>**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

**<DESC>**

**</DESC>**

**ID>**

**REF>**

**<DESC>**

**</DESC>**

**ID>**

**ID>**

**<GLOBAL-RESOURCE-ID>**0x05000006**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

**<L-2 L=**"EN"**>**Task dispatcher resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK\_DISPATCHER**</**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<GLOBAL-RESOURCE-ID>**0x05000007**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

**<L-2 L=**"EN"**>**Task dispatcher resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK\_DISPATCHER**</**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<GLOBAL-RESOURCE-ID>**0x05000008**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

**<L-2 L=**"EN"**>**Task dispatcher resource according

OsResourceNeeds/OsTask\_50ms**</RESOURCE-NEEDS-**

OsResourceNeeds/OsTask\_5ms**</RESOURCE-NEEDS-**

OsResourceNeeds/OsTask\_5ms**</RESOURCE-NEEDS-**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**Disp\_5ms\_Ph2**</SHORT-NAME>**

SWS\_SwCluC\_90007**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**Disp\_50ms\_Ph1**</SHORT-NAME>**

SWS\_SwCluC\_90007**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**Disp\_50ms\_Ph2**</SHORT-NAME>**

SWS\_SwCluC\_90007**</L-2>**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

**REF>**

**CATEGORY>**

**REF>**

**CATEGORY>**

**REF>**

**<DESC>**

**</DESC>**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

113 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DESC>**

**</DESC>**

**ID>**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

**<DESC>**

**</DESC>**

**ID>**

**ID>**

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK\_DISPATCHER**</**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**Disp\_10ms\_Ph1**</SHORT-NAME>**

SWS\_SwCluC\_90007**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <SHORT-NAME>**Disp\_10ms\_Ph2**</SHORT-NAME>**

SWS\_SwCluC\_90007**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY>**

**</CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE>**

**<SHORT-NAME>**SwClusCResourcePool**</SHORT-NAME>**

**<GLOBAL-RESOURCE-ID>**0x05000009**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

**<L-2 L=**"EN"**>**Task dispatcher resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK\_DISPATCHER**</**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<GLOBAL-RESOURCE-ID>**0x0500000a**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

**<L-2 L=**"EN"**>**Task dispatcher resource according

**<CATEGORY>**SWCLUSTER\_RES\_OS\_TASK\_DISPATCHER**</**

**>**/AUTOSAR/CONC\_670/SysResPool/ EcucModuleConfigurationValuess/

**<GLOBAL-RESOURCE-ID>**0x0500000b**</GLOBAL-RESOURCE-**

**<RESOURCE-NEEDS-REF DEST=**"ECUC-CONTAINER-VALUE"

OsResourceNeeds/OsTask\_10ms**</RESOURCE-NEEDS-**

OsResourceNeeds/OsTask\_10ms**</RESOURCE-NEEDS-**

OsResourceNeeds/OsTask\_50ms**</RESOURCE-NEEDS-**

**CATEGORY>**

**REF>**

**CATEGORY>**

**REF>**

**CATEGORY>**

**REF>**

**</RESOURCES>**

**<RESOURCES>**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

**</CP-SOFTWARE-CLUSTER-RESOURCE-POOL> <CP-SOFTWARE-CLUSTER-RESOURCE-POOL>**

114 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DESC>**

**</DESC>**

**ID>**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

**<DESC>**

**</DESC>**

**ID>**

**<RESOURCE-NEEDS-REFS>**

**</RESOURCE-NEEDS-REFS>**

**ID>**

**<CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE>**

**<IS-MANDATORY>**true**</IS-MANDATORY> </CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE> <CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE>**

SWS\_SwCluC\_90008**</L-2>**

**<IS-MANDATORY>**true**</IS-MANDATORY> </CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE>**

**</CP-SOFTWARE-CLUSTER-RESOURCE-POOL>**

**Listing A.13: DOC\_SwCluC\_Sys\_ResPoolServiceResources.arxml**

<span id="page-114-1"></span><span id="page-114-0"></span>**A.14 DOC\_SwCluC\_Sys\_ResPoolServiceResourceNeeds.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

115 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**>**

**</RESOURCES>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

schema/r4.0 AUTOSAR\_00044.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<SHORT-NAME>**SysResPool**</SHORT-NAME>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**ID>**

**ID>**

**<SHORT-NAME>**BaseConfigCheck\_AHB**</SHORT-NAME>**

**<CATEGORY>**SWCLUSTER\_RES\_BASE\_CNF**</CATEGORY> <GLOBAL-RESOURCE-ID>**0xba5e0001**</GLOBAL-RESOURCE-**

**<SHORT-NAME>**XccBaseSocket\_AHB**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Xcc Base Socket for AHB according

**<CATEGORY>**SWCLUSTER\_RES\_XCC\_BASE\_SOCKET**</CATEGORY**

**<GLOBAL-RESOURCE-ID>**0xba5e0002**</GLOBAL-RESOURCE-**

**<L-2 L=**"EN"**>**Base Configuration Check for AHB according SWS\_SwCluC\_90000**</L-2>**

**<SHORT-NAME>**EcucModuleConfigurationValuess**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/Os/OsTask**</DEFINITION-**

> **>**/AUTOSAR/EcucDefs/Os/OsTask/ OsTaskPriority**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Os/OsTask/ OsTaskSchedule**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/Os/OsTask**</DEFINITION-**

> **>**/AUTOSAR/EcucDefs/Os/OsTask/ OsTaskPriority**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Os/OsTask/ OsTaskSchedule**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/Os/OsTask**</DEFINITION-**

**<SHORT-NAME>**OsResourceNeeds**</SHORT-NAME>**

**<ECUC-DEF-EDITION>**1.0.0**</ECUC-DEF-EDITION>**

**<SHORT-NAME>**OsTask\_1ms**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**OsTask\_5ms**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**OsTask\_10ms**</SHORT-NAME>**

EcucDefs/Os**</DEFINITION-REF>**

**<ECUC-MODULE-CONFIGURATION-VALUES>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**1**</VALUE>**

**<VALUE>**NON**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**5**</VALUE>**

**<VALUE>**FULL**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

116 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**REF>**

**REF>**

**REF>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<CONTAINERS>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Os/OsTask/ OsTaskSchedule**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/Os/OsTask**</DEFINITION-**

> **>**/AUTOSAR/EcucDefs/Os/OsTask/ OsTaskPriority**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Os/OsTask/ OsTaskSchedule**</DEFINITION-REF>**

**>**/AUTOSAR/EcucDefs/Os/OsTask/ OsTaskPriority**</DEFINITION-REF>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**OsTask\_50ms**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**50**</VALUE>**

**<VALUE>**FULL**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**Listing A.14: DOC\_SwCluC\_Sys\_ResPoolServiceResourceNeeds.arxml**

117 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</CONTAINERS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-116-1"></span><span id="page-116-0"></span>**A.15 DOC\_SwCluC\_Sys\_Extr\_Host.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0"

**</AUTOSAR>**

**<VALUE>**10**</VALUE>**

**<VALUE>**FULL**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**xmlns:xsi=**"http://www.w3.org/2001/XMLSchema-instance" **xsi:schemaLocation=**

"http://autosar.org/schema/r4.0 AUTOSAR\_4-0-1.xsd"**>**

**<SHORT-NAME>**PCFG\_SYS**</SHORT-NAME>**

**<SHORT-NAME>**Systems**</SHORT-NAME>**

**<SYSTEM-MAPPING>**

**>**

**<SHORT-NAME>**System\_Host**</SHORT-NAME>**

**<CATEGORY>**SW\_CLUSTER\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

ComResourcePool/Bernd**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoHost

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

/PCFG\_SYS/Systems/System\_Host/

AUTOSAR/CONC\_670/SwcCompoHost/

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

Sys\_SWCluster\_Host**</CONTEXT-COMPOSITION-**

SwComponentTypes/SwcCompoHost/RP\_Bernd**</**

**<CONTEXT-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoHost/PortInterfaces/IF\_Bernd/ Bernd**</TARGET-DATA-PROTOTYPE-REF>**

**<SHORT-NAME>**Res\_Map\_DE\_Bernd**</SHORT-NAME> <COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**<SHORT-NAME>**Sys\_Host\_Maps**</SHORT-NAME> <PORT-ELEMENT-TO-COM-RESOURCE-MAPPINGS>**

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**CONTEXT-PORT-REF>**

**</VARIABLE-DATA-PROTOTYPE-IREF>**

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

**</CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**REF>**

**MAPPING>**

118 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<USED-LANGUAGES></USED-LANGUAGES>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS> <SYSTEM>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<MAPPINGS>**

**<ADMIN-DATA>**

**</ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<AR-PACKAGES> <AR-PACKAGE>**

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

**<SHORT-NAME>**Res\_Map\_DE\_Celine**</SHORT-NAME> <COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

ComResourcePool/Celine**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoHost

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

/PCFG\_SYS/Systems/System\_Host/

AUTOSAR/CONC\_670/SwcCompoHost/

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

Sys\_SWCluster\_Host**</CONTEXT-COMPOSITION-**

SwComponentTypes/SwcCompoHost/PP\_Celine**<**

**<CONTEXT-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoHost/PortInterfaces/IF\_Celine/ Celine**</TARGET-DATA-PROTOTYPE-REF>**

CpSoftwareClusterResourcePools/

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**/CONTEXT-PORT-REF>**

**</VARIABLE-DATA-PROTOTYPE-IREF>**

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**CONTEXT-PORT-REF>**

**</CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**REF>**

119 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

ComResourcePool/Celine**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoHost

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

/PCFG\_SYS/Systems/System\_Host/

AUTOSAR/CONC\_670/SwcCompoHost/

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

Sys\_SWCluster\_Host**</CONTEXT-COMPOSITION-**

SwComponentTypes/SwcCompoHost/RP\_Hugo**</**

**<CONTEXT-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

**<SHORT-NAME>**Res\_Map\_DE\_Hugo**</SHORT-NAME> <COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**REF>**

**MAPPING>**

**>**

**>**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/

**</TARGET-DATA-PROTOTYPE-REF>**

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

**<CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <SHORT-NAME>**Res\_Map\_BaseConfigCheck\_AHB**</**

**<L-2 L=**"EN"**>**Software Cluster resource

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

mapping Base Config Check AHB for the

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

SwClusCResourcePool/BaseConfigCheck\_AHB**</**

**<SHORT-NAME>**Res\_Map\_XccBaseSocket\_AHB**</SHORT-**

**<L-2 L=**"EN"**>**Software Cluster resource mapping Xcc Base Socket AHB for the

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

SwClusCResourcePool/XccBaseSocket\_AHB**</**

**<SHORT-NAME>**Res\_Map\_OsBaseSocket\_AHB**</SHORT-**

**<L-2 L=**"EN"**>**Software Cluster resource mapping Xcc Base Socket AHB for the

**</VARIABLE-DATA-PROTOTYPE-IREF>**

**</PORT-ELEMENT-TO-COM-RESOURCE-MAPPINGS> <SOFTWARE-CLUSTER-TO-RESOURCE-MAPPINGS>**

complete ECU**</L-2>**

CONC\_670/SysResPool/

**SERVICE-RESOURCE-REF>**

complete ECU**</L-2>**

CONC\_670/SysResPool/

**SERVICE-RESOURCE-REF>**

complete ECU**</L-2>**

AUTOSAR/CONC\_670/PCFG\_SYS/

AUTOSAR/CONC\_670/PCFG\_SYS/

**MAPPING>**

**<DESC>**

**</DESC>**

**REF>**

**NAME>**

**<DESC>**

**</DESC>**

**REF>**

**NAME>**

120 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DESC>**

**</DESC>**

**SHORT-NAME>**

SwcCompoHost/PortInterfaces/IF\_Hugo/Hugo

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

OsResourcePool/OsBaseSocket\_AHB**</SERVICE-**

**<SHORT-NAME>**Res\_Map\_OsTask\_50ms**</SHORT-NAME>**

mapping OsTask\_50ms for the complete ECU

**<L-2 L=**"EN"**>**Software Cluster resource

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/ OsResourcePool/OsTask\_50ms**</SERVICE-**

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<SHORT-NAME>**Res\_Map\_OsTask\_10ms**</SHORT-NAME>**

mapping OsTask\_10ms for the complete ECU

**<L-2 L=**"EN"**>**Software Cluster resource

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/ OsResourcePool/OsTask\_10ms**</SERVICE-**

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<SHORT-NAME>**Res\_Map\_Disp\_50ms\_Ph1**</SHORT-NAME**

mapping Disp\_50ms\_Ph1 for the complete

**<L-2 L=**"EN"**>**Software Cluster resource

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

ECU**</L-2>**

121 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

**</L-2>**

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

**</L-2>**

**REF>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**REF>**

**> <DESC>**

**</DESC>**

**REF>**

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

OsResourcePool/Disp\_50ms\_Ph1**</SERVICE-**

**<SHORT-NAME>**Res\_Map\_Disp\_10ms\_Ph1**</SHORT-NAME**

mapping Disp\_50ms\_Ph1 for the complete

CpSoftwareClusters/SwClu\_Host**</PROVIDER-**

OsResourcePool/Disp\_10ms\_Ph1**</SERVICE-**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/PCFG\_SYS/Systems/System/ CPT\_TopLvl**</CONTEXT-COMPOSITION-REF> <TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/

PCT\_TopLvl/SwComponentTypes/TopLvl/ CPT\_SwcCompoHost**</TARGET-COMPONENT-REF**

**<L-2 L=**"EN"**>**Software Cluster resource

**<PROVIDER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<SHORT-NAME>**SWC\_Host\_Map**</SHORT-NAME>**

**<ECU-INSTANCE-REF DEST=**"ECU-INSTANCE"**>**/

AUTOSAR/CONC\_670/PCFG\_SYS/EcuInstances/ Machine\_Host\_AHB**</ECU-INSTANCE-REF>**

**</SOFTWARE-CLUSTER-TO-RESOURCE-MAPPINGS>**

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

ECU**</L-2>**

**RESOURCE-REF>**

**<SWC-TO-ECU-MAPPING>**

**<COMPONENT-IREFS> <COMPONENT-IREF>**

**> </COMPONENT-IREF> </COMPONENT-IREFS>**

**</SWC-TO-ECU-MAPPING>**

**<ROOT-SW-COMPOSITION-PROTOTYPE>**

122 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<ROOT-SOFTWARE-COMPOSITIONS>**

**</SW-MAPPINGS> </SYSTEM-MAPPING>**

**</MAPPINGS>**

**REF>**

**> <DESC>**

**</DESC>**

**<SW-MAPPINGS>**

**REF>**

**<SHORT-NAME>**Sys\_SWCluster\_Host**</SHORT-NAME> <SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl**</SOFTWARE-COMPOSITION-**

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/AUTOSAR/CONC\_670/PCFG\_SYS/

CpSoftwareClusters/SwClu\_Host**</CP-SOFTWARE-**

**TREF>**

**<SW-CLUSTERS>**

**</SW-CLUSTERS>**

**</SYSTEM> </ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

schema/r4.0 AUTOSAR\_00044.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<COMPONENTS>**

**<SHORT-NAME>**PCT\_TopLvl**</SHORT-NAME>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**</ROOT-SW-COMPOSITION-PROTOTYPE>**

**<CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</ROOT-SOFTWARE-COMPOSITIONS>**

**CLUSTER-REF>**

**Listing A.15: DOC\_SwCluC\_Sys\_Extr\_Host.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

**<SHORT-NAME>**CPT\_SwcCompoHost**</SHORT-NAME>**

**<COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>**TopLvl**</SHORT-NAME>**

**<SW-COMPONENT-PROTOTYPE>**

123 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-122-1"></span><span id="page-122-0"></span>**A.16 DOC\_SwCluC\_Sys\_Extr\_TopLvl\_SWCD\_Host.arxml**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ AUTOSAR/CONC\_670/SwcCompoHost/SwComponentTypes

/SwcCompoHost**</TYPE-TREF>**

**</SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**Listing A.16: DOC\_SwCluC\_Sys\_Extr\_TopLvl\_SWCD\_Host.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**</COMPONENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

<span id="page-123-1"></span><span id="page-123-0"></span>**A.17 DOC\_SwCluC\_Sys\_Extr\_AHB.arxml**

schema/r4.0 AUTOSAR\_4-0-1.xsd"**>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<ELEMENTS> <SYSTEM>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<MAPPINGS>**

**<SHORT-NAME>**PCFG\_SYS**</SHORT-NAME>**

**<SHORT-NAME>**Systems**</SHORT-NAME>**

**<SYSTEM-MAPPING>**

**>**

**<SHORT-NAME>**System\_AHB**</SHORT-NAME>**

124 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<CATEGORY>**SW\_CLUSTER\_SYSTEM\_DESCRIPTION**</CATEGORY>**

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

**<SHORT-NAME>**Res\_Map\_DE\_Anton**</SHORT-NAME>**

**<SHORT-NAME>**Sys\_AHB\_Maps**</SHORT-NAME> <PORT-ELEMENT-TO-COM-RESOURCE-MAPPINGS>**

**</AUTOSAR>**

**<ADMIN-DATA>**

**</ADMIN-DATA> <AR-PACKAGES> <AR-PACKAGE>**

**<USED-LANGUAGES/>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

**<COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

ComResourcePool/Anton**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoAHB**<**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

/PCFG\_SYS/Systems/System\_AHB/

AUTOSAR/CONC\_670/SwcCompoAHB/

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

Sys\_SWCluster\_AHB**</CONTEXT-COMPOSITION-**

SwComponentTypes/SwcCompoAHB/PP\_Anton**</**

**<CONTEXT-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoAHB/PortInterfaces/IF\_Anton/ Anton**</TARGET-DATA-PROTOTYPE-REF>**

CpSoftwareClusterResourcePools/

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**CONTEXT-PORT-REF>**

**</VARIABLE-DATA-PROTOTYPE-IREF>**

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**CONTEXT-PORT-REF>**

**</VARIABLE-DATA-PROTOTYPE-IREF>**

**/CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**REF>**

125 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

ComResourcePool/Bernd**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoAHB**<**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

/PCFG\_SYS/Systems/System\_AHB/

AUTOSAR/CONC\_670/SwcCompoAHB/

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

Sys\_SWCluster\_AHB**</CONTEXT-COMPOSITION-**

SwComponentTypes/SwcCompoAHB/PP\_Bernd**</**

**<CONTEXT-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoAHB/PortInterfaces/IF\_Bernd/ Bernd**</TARGET-DATA-PROTOTYPE-REF>**

**<SHORT-NAME>**Res\_Map\_DE\_Bernd**</SHORT-NAME> <COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**/CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**REF>**

**MAPPING>**

**>**

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

CpSoftwareClusterResourcePools/

CONC\_670/SysResPool/

**<VARIABLE-DATA-PROTOTYPE-IREF>**

**CONTEXT-PORT-REF>**

**</VARIABLE-DATA-PROTOTYPE-IREF>**

**</PORT-ELEMENT-TO-COM-RESOURCE-MAPPINGS> <SOFTWARE-CLUSTER-TO-RESOURCE-MAPPINGS>**

complete ECU**</L-2>**

CONC\_670/SysResPool/

**SERVICE-RESOURCE-REF>**

**</PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-**

**<CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <SHORT-NAME>**Res\_Map\_BaseConfigCheck\_AHB**</**

AUTOSAR/CONC\_670/PCFG\_SYS/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<L-2 L=**"EN"**>**Software Cluster resource

mapping Base Config Check AHB for the

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

SwClusCResourcePool/BaseConfigCheck\_AHB**</**

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

**/CONTEXT-COMPONENT-REF>**

**RESOURCE-REF>**

**REF>**

**MAPPING>**

**<DESC>**

**</DESC>**

**SHORT-NAME>**

**<REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

126 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<PORT-ELEMENT-TO-COMMUNICATION-RESOURCE-MAPPING**

**<SHORT-NAME>**Res\_Map\_DE\_Celine**</SHORT-NAME> <COMMUNICATION-RESOURCE-REF DEST=**"CP-SOFTWARE -CLUSTER-COMMUNICATION-RESOURCE"**>**/AUTOSAR/

ComResourcePool/Celine**</COMMUNICATION-**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl/CPT\_SwcCompoAHB**<**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-

/PCFG\_SYS/Systems/System\_AHB/

AUTOSAR/CONC\_670/SwcCompoAHB/

COMPOSITION-PROTOTYPE"**>**/AUTOSAR/CONC\_670

Sys\_SWCluster\_AHB**</CONTEXT-COMPOSITION-**

SwComponentTypes/SwcCompoAHB/RP\_Celine**</**

**<CONTEXT-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/AUTOSAR/CONC\_670/ SwcCompoAHB/PortInterfaces/IF\_Celine/ Celine**</TARGET-DATA-PROTOTYPE-REF>**

**MAPPING>**

**>**

**<SHORT-NAME>**Res\_Map\_XccBaseSocket\_AHB**</SHORT-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

SwClusCResourcePool/XccBaseSocket\_AHB**</**

**<SHORT-NAME>**Res\_Map\_OsBaseSocket\_AHB**</SHORT-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

OsResourcePool/OsBaseSocket\_AHB**</SERVICE-**

**<SHORT-NAME>**Res\_Map\_OsTask\_50ms**</SHORT-NAME>**

mapping OsTask\_50ms for the complete ECU

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<L-2 L=**"EN"**>**Software Cluster resource

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

**<L-2 L=**"EN"**>**Software Cluster resource mapping Xcc Base Socket AHB for the

AUTOSAR/CONC\_670/PCFG\_SYS/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

AUTOSAR/CONC\_670/PCFG\_SYS/

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

**<L-2 L=**"EN"**>**Software Cluster resource mapping Xcc Base Socket AHB for the

AUTOSAR/CONC\_670/PCFG\_SYS/

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

complete ECU**</L-2>**

CONC\_670/SysResPool/

**SERVICE-RESOURCE-REF>**

complete ECU**</L-2>**

CONC\_670/SysResPool/

**RESOURCE-REF>**

**</L-2>**

**<REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

127 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**NAME>**

**<REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

**NAME>**

**<REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<DESC>**

**</DESC>**

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/ OsResourcePool/OsTask\_50ms**</SERVICE-**

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<SHORT-NAME>**Res\_Map\_OsTask\_10ms**</SHORT-NAME>**

mapping OsTask\_10ms for the complete ECU

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

**<L-2 L=**"EN"**>**Software Cluster resource

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

ECU**</L-2>**

**<REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/ OsResourcePool/OsTask\_10ms**</SERVICE-**

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<SHORT-NAME>**Res\_Map\_Disp\_50ms\_Ph1**</SHORT-NAME**

mapping Disp\_50ms\_Ph1 for the complete

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

**<L-2 L=**"EN"**>**Software Cluster resource

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

ECU**</L-2>**

128 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING> <CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

OsResourcePool/Disp\_50ms\_Ph1**</SERVICE-**

**<SHORT-NAME>**Res\_Map\_Disp\_10ms\_Ph1**</SHORT-NAME**

mapping Disp\_50ms\_Ph1 for the complete

**<L-2 L=**"EN"**>**Software Cluster resource

CONC\_670/SysResPool/

**RESOURCE-REF>**

**</L-2>**

**<REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

**<DESC>**

**</DESC>**

**> <DESC>**

**</DESC>**

**> <DESC>**

**</DESC>**

**<REQUESTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/

CpSoftwareClusters/SwClu\_AHB**</REQUESTER-**

AUTOSAR/CONC\_670/PCFG\_SYS/

CONC\_670/SysResPool/

**RESOURCE-REF>**

**<SWC-TO-ECU-MAPPING>**

**<COMPONENT-IREFS> <COMPONENT-IREF>**

**</COMPONENT-IREF> </COMPONENT-IREFS>**

**</SWC-TO-ECU-MAPPING>**

**<ROOT-SW-COMPOSITION-PROTOTYPE>**

**</ROOT-SW-COMPOSITION-PROTOTYPE>**

**<CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**</CP-SOFTWARE-CLUSTER-REF-CONDITIONAL>**

**<ROOT-SOFTWARE-COMPOSITIONS>**

**</ROOT-SOFTWARE-COMPOSITIONS>**

**CLUSTER-REF>**

129 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SW-MAPPINGS> </SYSTEM-MAPPING>**

**TREF>**

**<SW-CLUSTERS>**

**</SW-CLUSTERS>**

**</SYSTEM> </ELEMENTS> </AR-PACKAGE>**

**</MAPPINGS>**

**<SW-MAPPINGS>**

**<SERVICE-RESOURCE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/

CpSoftwareClusterResourcePools/

**</CP-SOFTWARE-CLUSTER-TO-RESOURCE-MAPPING>**

**<SHORT-NAME>**SWC\_AHB\_Map**</SHORT-NAME>**

**<ECU-INSTANCE-REF DEST=**"ECU-INSTANCE"**>**/

**<SHORT-NAME>**Sys\_SWCluster\_AHB**</SHORT-NAME>**

**<CP-SOFTWARE-CLUSTER-REF DEST=**"CP-SOFTWARE-CLUSTER"**>**/AUTOSAR/CONC\_670/PCFG\_SYS/

CpSoftwareClusters/SwClu\_AHB**</CP-SOFTWARE-**

**<SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/AUTOSAR/CONC\_670/PCT\_TopLvl/ SwComponentTypes/TopLvl**</SOFTWARE-COMPOSITION-**

AUTOSAR/CONC\_670/PCFG\_SYS/EcuInstances/ Machine\_Host\_AHB**</ECU-INSTANCE-REF>**

**</SOFTWARE-CLUSTER-TO-RESOURCE-MAPPINGS>**

OsResourcePool/Disp\_10ms\_Ph1**</SERVICE-**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/AUTOSAR/ CONC\_670/PCFG\_SYS/Systems/System/ CPT\_TopLvl**</CONTEXT-COMPOSITION-REF> <TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/AUTOSAR/CONC\_670/

PCT\_TopLvl/SwComponentTypes/TopLvl/ CPT\_SwcCompoAHB**</TARGET-COMPONENT-REF>**

**<REQUESTER-REFS>**

**REF> </REQUESTER-REFS>**

**</AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

schema/r4.0 AUTOSAR\_00044.xsd"**>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<SHORT-NAME>**AUTOSAR**</SHORT-NAME>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**<SHORT-NAME>**CONC\_670**</SHORT-NAME>**

**<COMPONENTS>**

**</COMPONENTS>**

**<SHORT-NAME>**PCT\_TopLvl**</SHORT-NAME>**

**Listing A.17: DOC\_SwCluC\_Sys\_Extr\_AHB.arxml**

<span id="page-129-1"></span>**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**SwComponentTypes**</SHORT-NAME>**

SwcCompoAHB**</TYPE-TREF>**

**<SHORT-NAME>**CPT\_SwcCompoAHB**</SHORT-NAME>**

**<TYPE-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/ AUTOSAR/CONC\_670/SwcCompoAHB/SwComponentTypes/

**<COMPOSITION-SW-COMPONENT-TYPE> <SHORT-NAME>**TopLvl**</SHORT-NAME>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**Listing A.18: DOC\_SwCluC\_Sys\_Extr\_TopLvl\_SWCD\_AHB.arxml**

130 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-129-0"></span>**A.18 DOC\_SwCluC\_Sys\_Extr\_TopLvl\_SWCD\_AHB.arxml**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

<span id="page-130-1"></span><span id="page-130-0"></span>**A.19 DOC\_SwCluC\_Ecuc\_EcuC\_AHB.arxml**

**<SHORT-NAME>**AUTOSAR\_EcuC**</SHORT-NAME>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**EcuC**</SHORT-NAME>**

**</DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</CONTAINERS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

schema/r4.0 AUTOSAR\_00044.xsd"**>**

**<CONTAINERS>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS>**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**EcucModuleConfigurationValuess**</SHORT-NAME>**

**<ECUC-DEF-EDITION>**1.0.0**</ECUC-DEF-EDITION>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/EcuC

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/EcuC/EcucPartitionCollection**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/EcuC/EcucPartitionCollection/

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/

EcucPartition/PartitionCanBeRestarted**</**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/

EcucPartition/EcucDefaultBswPartition**</**

AUTOSAR/EcucDefs/EcuC/EcucPartitionCollection/

AUTOSAR/EcucDefs/EcuC/EcucPartitionCollection/

**<SHORT-NAME>**EcucPartitionCollection**</SHORT-NAME>**

**<SHORT-NAME>**PartitionCore1QM**</SHORT-NAME>**

EcucPartition**</DEFINITION-REF>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**false**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**true**</VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

131 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**Listing A.19: DOC\_SwCluC\_Ecuc\_EcuC\_AHB.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**EcucModuleConfigurationValuess**</SHORT-NAME>**

**<ECUC-DEF-EDITION>**1.0.0**</ECUC-DEF-EDITION>**

**<SHORT-NAME>**Core1QM**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Os**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Os/OsApplication**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/AUTOSAR\_Os/ EcucModuleConfigurationValuess/Os/ProxyT\_10ms**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/AUTOSAR\_Os/ EcucModuleConfigurationValuess/Os/ProxyT\_50ms**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Os/OsTask**</DEFINITION-REF>**

EcucDefs/Os/OsApplication/OsAppTaskRef**</DEFINITION**

EcucDefs/Os/OsApplication/OsAppTaskRef**</DEFINITION**

<span id="page-131-1"></span><span id="page-131-0"></span>**A.20 DOC\_SwCluC\_Ecuc\_Os\_AHB.arxml**

**<SHORT-NAME>**AUTOSAR\_Os**</SHORT-NAME>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**-REF>**

**-REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**ProxyT\_10ms**</SHORT-NAME>**

132 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<ECUC-NUMERICAL-PARAM-VALUE>**

**<CONTAINERS>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**Os**</SHORT-NAME>**

schema/r4.0 AUTOSAR\_00044.xsd"**>**

**</AR-PACKAGES>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS>**

**</AUTOSAR>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Os/OsTask/OsTaskPriority**</**

**<DEFINITION-REF DEST=**"ECUC-FLOAT-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Os/OsTask/OsTaskPeriod**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Os/OsTask/OsTaskSchedule**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Os/OsTask/OsTaskActivation**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/Os/OsTask**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Os/OsTask/OsTaskPriority**</**

**<DEFINITION-REF DEST=**"ECUC-FLOAT-PARAM-DEF"**>**/AUTOSAR/ EcucDefs/Os/OsTask/OsTaskPeriod**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Os/OsTask/OsTaskSchedule**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/Os/OsTask/OsTaskActivation**</**

**DEFINITION-REF> <VALUE>**10**</VALUE>**

**<VALUE>**0.01**</VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**FULL**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<SHORT-NAME>**ProxyT\_50ms**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**50**</VALUE>**

**<VALUE>**0.05**</VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**FULL**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

133 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<VALUE>**1**</VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</CONTAINERS>**

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**Listing A.20: DOC\_SwCluC\_Ecuc\_Os\_AHB.arxml**

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**EcucModuleConfigurationValuess**</SHORT-NAME>**

**<ECUC-DEF-EDITION>**1.0.0**</ECUC-DEF-EDITION>**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/

SwCluCBManifDescriptorTreatment**</DEFINITION-**

**<SHORT-NAME>**SwCluCDefinitionSet**</SHORT-NAME>**

**<SHORT-NAME>**ClusterHost**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

SwCluCDefinition/

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

134 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

SwCluCDefinition**</DEFINITION-REF>**

**<VALUE>**EMBED\_DESCRIPTORS**</VALUE>**

<span id="page-133-1"></span><span id="page-133-0"></span>**A.21 DOC\_SwCluC\_Ecuc\_SwCluC\_AHB.arxml**

**<SHORT-NAME>**AUTOSAR\_SwCluC**</SHORT-NAME>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**SwCluC**</SHORT-NAME>**

SwCluC**</DEFINITION-REF>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

schema/r4.0 AUTOSAR\_00044.xsd"**>**

**<CONTAINERS>**

**</AUTOSAR>**

**<AR-PACKAGES> <AR-PACKAGE>**

> **<AR-PACKAGES> <AR-PACKAGE>**

> > **<ELEMENTS>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/

SwCluCBManifOnBoardConnectorControl**</**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/ SwCluCDefinition/SwCluCMachineId**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/ SwCluCDefinition/SwCluCSoftwareClusterId**</**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/ SwCluCDefinition/SwCluCSoftwareClusterType**</**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/

SwCluCBManifDescriptorTreatment**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/

SwCluCBManifOnBoardConnectorControl**</**

**<VALUE>**ENABLE\_ON\_ECU\_CONNECTOR**</VALUE>**

**<VALUE>**ENABLE\_ON\_ECU\_CONNECTOR**</VALUE>**

SwCluCDefinition/

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

SwCluCDefinition/

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

SwCluCDefinition/

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

135 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<VALUE>**HOST\_SW\_CLUSTER**</VALUE>**

**<SHORT-NAME>**ClusterAHB**</SHORT-NAME>**

SwCluCDefinition**</DEFINITION-REF>**

**<VALUE>**EMBED\_DESCRIPTORS**</VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**0**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**REF> <VALUE>**0**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/ SwCluCDefinition/SwCluCMachineId**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/ SwCluCDefinition/SwCluCSoftwareClusterId**</**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCDefinitionSet/ SwCluCDefinition/SwCluCSoftwareClusterType**</**

**<VALUE>**APPLICATION\_SW\_CLUSTER**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

AUTOSAR/EcucDefs/SwCluC/SwCluCGeneral**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/

AUTOSAR\_SwCluC/EcucModuleConfigurationValuess/ SwCluC/SwCluCDefinitionSet/ClusterAHB**</VALUE-REF>**

AUTOSAR/EcucDefs/SwCluC/SwCluCBaseConfigurationCheck**</**

**<DEFINITION-REF DEST=**"ECUC-MULTILINE-STRING-PARAM-DEF

SwCluCAutoBaseConfigDescriptor**</DEFINITION-REF>**

**<VALUE>**compiler flags= -O3 -w -std=c99**</VALUE>**

SwCluCDefinitionSelection**</DEFINITION-REF>**

**<SHORT-NAME>**SwCluCBaseConfigurationCheck**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**REF> <VALUE>**0**</VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**SwCluCGeneral**</SHORT-NAME>**

EcucDefs/SwCluC/SwCluCGeneral/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**1**</VALUE>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

"**>**/AUTOSAR/EcucDefs/SwCluC/ SwCluCBaseConfigurationCheck/

136 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DEFINITION-REF DEST=**"ECUC-MULTILINE-STRING-PARAM-DEF

SwCluCUserBaseConfigDescriptor**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/

SwCluCBaseConfigurationCheck/SwCluCResourceRef**</**

CpSoftwareClusterResourcePools/SwClusCResourcePool

**<VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE

"**>**/AUTOSAR/EcucDefs/SwCluC/ SwCluCBaseConfigurationCheck/

Specification 1.0.2**</VALUE>**

AUTOSAR/EcucDefs/SwCluC/

"**>**/AUTOSAR/CONC\_670/SysResPool/

/BaseConfigCheck\_AHB**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCXcc**</DEFINITION-REF>**

AUTOSAR/EcucDefs/SwCluC/SwCluCXcc/

/AUTOSAR/EcucDefs/SwCluC/SwCluCXcc/ RteRipsPluginProps**</DEFINITION-REF>**

**<VALUE>**DEFAULTS\_AS\_CALPRMS**</VALUE>**

**<SHORT-NAME>**Gr8Xcc**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

RteRipsPluginProps/

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

RteRipsPluginProps/

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

137 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<VALUE>**true**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/

SwCluCXccDefaultDataHandling**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF"**>**/

RtePluginSupportsIReadIWrite**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"

**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCXcc/

RteRipsGlobalCopyInstantiationPolicy**</**

**<VALUE>**RTE\_RIPS\_INSTANTIATION\_BY\_PLUGIN**</VALUE>**

AUTOSAR/EcucDefs/SwCluC/SwCluCXcc/

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**SwCluCXcc**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<VALUE>**Integration according Architecture

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"

RteRipsPluginCommunicationScope**</DEFINITION-**

**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCXcc/

**<VALUE>**RTE\_RIPS\_CROSS\_SW\_CLUSTER\_COM**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCXcc/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

SwCluCXccBaseSocket/SwCluCXccEcucPartitionRef**<**

AUTOSAR\_EcuC/EcucModuleConfigurationValuess/ EcuC/EcucPartitionCollection/PartitionCore1QM**<**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"

SwClusCResourcePool/XccBaseSocket\_AHB**</VALUE-**

**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCXcc/ SwCluCXccBaseSocket/SwCluCResourceRef**</**

**<VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

CpSoftwareClusterResourcePools/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

AUTOSAR/EcucDefs/SwCluC/SwCluCProxies/ SwCluCProxyGenerationNvM**</DEFINITION-REF>**

AUTOSAR/EcucDefs/SwCluC/SwCluCProxies/ SwCluCProxyGenerationOs**</DEFINITION-REF>**

AUTOSAR/EcucDefs/SwCluC/SwCluCProxies**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/

**<SHORT-NAME>**SwCluCXccBaseSocket**</SHORT-NAME>**

/AUTOSAR/EcucDefs/SwCluC/SwCluCXcc/ SwCluCXccBaseSocket**</DEFINITION-REF>**

RteRipsPluginProps/

**</ECUC-TEXTUAL-PARAM-VALUE>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**/VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**SwCluCProxies**</SHORT-NAME>**

**<VALUE>**PROXY\_DISABLED**</VALUE>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**HIGH\_PROXY**</VALUE>**

138 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**/DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**DEFINITION-REF> <REFERENCE-VALUES>**

**>**

**>**

**REF>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

SwCluCOsProxyOsTask/

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

139 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**SwCluCOsProxy**</SHORT-NAME>**

SwCluCOsProxy**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCProxies/ SwCluCOsProxy/SwCluCOsProxyOsBaseSocket**</**

> DEF"**>**/AUTOSAR/EcucDefs/SwCluC/ SwCluCProxies/SwCluCOsProxy/ SwCluCOsProxyOsBaseSocket/

SwCluCResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

**<SHORT-NAME>**ProxyT\_10ms\_2\_OsTask\_10ms**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCProxies/ SwCluCOsProxy/SwCluCOsProxyOsTask**</DEFINITION-**

> DEF"**>**/AUTOSAR/EcucDefs/SwCluC/ SwCluCProxies/SwCluCOsProxy/

**<VALUE>**OMIT\_TASK\_ACTIVATION**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-

SwCluCOsProxyTaskActivation**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCProxies/ SwCluCOsProxy/SwCluCOsProxyOsTask/ SwCluCOsProxyOsTaskRef**</DEFINITION-REF>**

CpSoftwareClusterResourcePools/

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-

OsResourcePool/OsBaseSocket\_AHB**</VALUE-REF**

/AUTOSAR/EcucDefs/SwCluC/SwCluCProxies/

**<SHORT-NAME>**OsBaseSocket\_AHB**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**<SUB-CONTAINERS>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

AUTOSAR\_Os/EcucModuleConfigurationValuess/

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-

SwCluCOsProxyOsTask/SwCluCResourceRef**</**

**<VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

OsResourcePool/OsTask\_10ms**</VALUE-REF>**

CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/

SwCluCOsProxyOsTaskDispatcher**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ SwCluC/SwCluCProxies/SwCluCOsProxy/

SwCluCOsProxyOsTaskDispatcher/ SwCluCResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-

CpSoftwareClusterResourcePools/ OsResourcePool/Disp\_10ms\_Ph1**</VALUE-**

**<SHORT-NAME>**ProxyT\_50ms\_2\_OsTask\_50ms**</SHORT-NAME**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCProxies/ SwCluCOsProxy/SwCluCOsProxyOsTask**</DEFINITION-**

SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

Os/ProxyT\_10ms**</VALUE-REF>**

DEF"**>**/AUTOSAR/EcucDefs/SwCluC/ SwCluCProxies/SwCluCOsProxy/

CpSoftwareClusterResourcePools/

**<SHORT-NAME>**Disp\_10ms\_Ph1**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-

SwCluCProxies/SwCluCOsProxy/

SwCluCOsProxyOsTask/

SwCluCOsProxyOsTask/

**<ECUC-REFERENCE-VALUE>**

SysResPool/

**</ECUC-REFERENCE-VALUE>**

**REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

140 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**>**

**REF>**

**<PARAMETER-VALUES>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-

SwCluCOsProxyTaskActivation**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCProxies/ SwCluCOsProxy/SwCluCOsProxyOsTask/ SwCluCOsProxyOsTaskRef**</DEFINITION-REF>**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

Os/ProxyT\_50ms**</VALUE-REF>**

DEF"**>**/AUTOSAR/EcucDefs/SwCluC/ SwCluCProxies/SwCluCOsProxy/

CpSoftwareClusterResourcePools/

**<SHORT-NAME>**Disp\_50ms\_Ph1**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-

SwCluCProxies/SwCluCOsProxy/

SwCluCOsProxyOsTask/

SwCluCOsProxyOsTask/

**<ECUC-REFERENCE-VALUE>**

SysResPool/

**</ECUC-REFERENCE-VALUE>**

**REF>**

**</REFERENCE-VALUES>**

141 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

AUTOSAR\_Os/EcucModuleConfigurationValuess/

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-

SwCluCOsProxyOsTask/SwCluCResourceRef**</**

**<VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

OsResourcePool/OsTask\_50ms**</VALUE-REF>**

CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/

SwCluCOsProxyOsTaskDispatcher**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/ SwCluC/SwCluCProxies/SwCluCOsProxy/

SwCluCOsProxyOsTaskDispatcher/ SwCluCResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-

CpSoftwareClusterResourcePools/ OsResourcePool/Disp\_50ms\_Ph1**</VALUE-**

SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/

DEF"**>**/AUTOSAR/EcucDefs/SwCluC/ SwCluCProxies/SwCluCOsProxy/

**<VALUE>**OMIT\_TASK\_ACTIVATION**</VALUE>**

SwCluCOsProxyOsTask/

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**REF>**

**REF>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**SwCluCBManif**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**3235822270**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**4294967295**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**4294967295**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

**<SHORT-NAME>**rBaseConfigCheck**</SHORT-NAME>**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

AUTOSAR/EcucDefs/SwCluC/SwCluCBManif**</DEFINITION-REF>**

SwCluCBManifImmutableTablesChecksum**</DEFINITION-**

SwCluCBManifModifiableInterfaceValidityMarker**</**

SwCluCBManifTotalManifestChecksum**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**<SHORT-NAME>**BaseConfigCheck\_AHB**</SHORT-NAME>**

SwCluCBManifRequireResourceEntryGroup**</DEFINITION-**

SwCluCBManifResourceTypeRef**</DEFINITION-REF>**

AUTOSAR\_SwCluC/EcucModuleConfigurationValuess/ SwCluC/SwCluCBManif/BaseConfigCheck**</VALUE-REF**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**REF>**

**<ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

142 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

**REF>**

**<PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF> <VALUE>**Checksum**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**true**</VALUE>**

**-REF>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**98217643**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

143 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**rXccBaseSocket**</SHORT-NAME>**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**REF>**

SwCluCBManifRequireResourceEntry**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/ SwCluCBManifDefaultProvideSymbol**</**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifIsMandatory**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

SwClusCResourcePool/BaseConfigCheck\_AHB**</**

SwCluCBManifRequireResourceEntry/

CpSoftwareClusterResourcePools/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

SwCluCBManifRequireResourceEntryGroup**</DEFINITION-**

SwCluCBManifResourceGuardValue**</DEFINITION**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**<SHORT-NAME>**XccBaseSocket\_AHB**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifRequireResourceEntry**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/ SwCluCBManifDefaultProvideSymbol**</**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifNotifierSymbol**</DEFINITION-REF**

**<VALUE>**SwCluC\_Xcc\_SysCallDefault**</VALUE>**

**<VALUE>**SwCluC\_Xcc\_SysCallNotifier**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifIsMandatory**</DEFINITION-REF>**

SwCluCBManifResourceGuardValue**</DEFINITION**

SwCluCBManifResourceTypeRef**</DEFINITION-REF>**

AUTOSAR\_SwCluC/EcucModuleConfigurationValuess/ SwCluC/SwCluCBManif/XccBaseSocket**</VALUE-REF>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**>**

**-REF>**

**</PARAMETER-VALUES>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**12345678**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**true**</VALUE>**

144 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</ECUC-NUMERICAL-PARAM-VALUE>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**REF>**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

SwClusCResourcePool/XccBaseSocket\_AHB**</**

SwCluCBManifRequireResourceEntry/

CpSoftwareClusterResourcePools/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

SwCluCBManifProvideResourceEntryGroup**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifProvideResourceEntryGroup/ SwCluCBManifMultipleNotifierSupport**</**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

**<VALUE>**SINGLE\_NOTIFIER\_SET**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifProvideResourceEntryGroup/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

SwCluCBManifResourceTypeRef**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifProvideResourceEntryGroup/

SwCluCBManifProvideResourceEntry**</DEFINITION-**

AUTOSAR\_SwCluC/EcucModuleConfigurationValuess/ SwCluC/SwCluCBManif/XccBasicSR**</VALUE-REF>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**pXccBasicSR**</SHORT-NAME>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

145 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<SHORT-NAME>**Anton**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**REF>**

**REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifProvideResourceEntryGroup/ SwCluCBManifProvideResourceEntry/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifProvideResourceEntryGroup/ SwCluCBManifProvideResourceEntry/

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifProvideResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF>**

COMMUNICATION-RESOURCE"**>**/AUTOSAR/CONC\_670/ SysResPool/CpSoftwareClusterResourcePools/

SwCluCBManifProvideResourceEntry/

ComResourcePool/Anton**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifProvideResourceEntryGroup/

SwCluCBManifProvideResourceEntry**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifProvideResourceEntryGroup/ SwCluCBManifProvideResourceEntry/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifProvideResourceEntryGroup/ SwCluCBManifProvideResourceEntry/

**<VALUE>**SwCluC\_Xcc\_Buffer\_Bernd**</VALUE>**

SwCluCBManifProvideSymbol**</DEFINITION-REF>**

SwCluCBManifResourceGuardValue**</DEFINITION**

**<VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-

**<VALUE>**SwCluC\_Xcc\_Buffer\_Anton**</VALUE>**

SwCluCBManifProvideSymbol**</DEFINITION-REF>**

**-REF>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<VALUE>**122145**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**Bernd**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**123645**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

146 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**REF>**

**<PARAMETER-VALUES>**

**-REF>**

SwCluCBManifResourceGuardValue**</DEFINITION**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifProvideResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF>**

COMMUNICATION-RESOURCE"**>**/AUTOSAR/CONC\_670/ SysResPool/CpSoftwareClusterResourcePools/

SwCluCBManifProvideResourceEntry/

ComResourcePool/Bernd**</VALUE-REF>**

**<VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

SwCluCBManifRequireResourceEntryGroup**</DEFINITION-**

SwCluCBManifResourceTypeRef**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifRequireResourceEntry**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifIsMandatory**</DEFINITION-REF>**

AUTOSAR\_SwCluC/EcucModuleConfigurationValuess/ SwCluC/SwCluCBManif/XccBasicSR**</VALUE-REF>**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**rXccBasicSR**</SHORT-NAME>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<SHORT-NAME>**Celine**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**false**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

147 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**REF>**

**REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/ SwCluCBManifDefaultProvideSymbol**</**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF>**

COMMUNICATION-RESOURCE"**>**/AUTOSAR/CONC\_670/ SysResPool/CpSoftwareClusterResourcePools/

**<VALUE>**SwCluC\_Xcc\_Default\_Celine**</VALUE>**

SwCluCBManifRequireResourceEntry/

ComResourcePool/Celine**</VALUE-REF>**

**<VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**<SHORT-NAME>**OsBaseSocket\_AHB**</SHORT-NAME>**

SwCluCBManifRequireResourceEntryGroup**</DEFINITION-**

SwCluCBManifResourceTypeRef**</DEFINITION-REF>**

AUTOSAR\_SwCluC/EcucModuleConfigurationValuess/ SwCluC/SwCluCBManif/OsBaseSocket**</VALUE-REF>**

**-REF>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<VALUE>**433177199**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**rOsBaseSocket**</SHORT-NAME>**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

148 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**REF>**

SwCluCBManifResourceGuardValue**</DEFINITION**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

**REF>**

**<PARAMETER-VALUES>**

**>**

**<ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**true**</VALUE>**

**-REF>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**>**

**</REFERENCE-VALUES>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**89127834**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

149 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

SwCluCBManifRequireResourceEntry**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/ SwCluCBManifDefaultProvideSymbol**</**

**<VALUE>**SwCluC\_OsProxy\_SysCallDefault**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

**<VALUE>**SwCluC\_OsProxy\_SysCallNotifier**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifIsMandatory**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

OsResourcePool/OsBaseSocket\_AHB**</VALUE-REF**

SwCluCBManifRequireResourceEntry/

CpSoftwareClusterResourcePools/

SwCluCBManifResourceGuardValue**</DEFINITION**

SwCluCBManifNotifierSymbol**</DEFINITION-REF**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**<SHORT-NAME>**ProxyT\_10ms**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**true**</VALUE>**

**<VALUE>**456767**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

SwCluC/SwCluCBManif/OsTask**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifRequireResourceEntry**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifIsMandatory**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/ SwCluCBManifDefaultProvideSymbol**</**

**<VALUE>**SwCluC\_OsProxy\_ActivateTaskDefault**</**

SwCluCBManifResourceGuardValue**</DEFINITION**

SwCluCBManifRequireResourceEntryGroup**</DEFINITION-**

SwCluCBManifResourceTypeRef**</DEFINITION-REF>**

AUTOSAR\_SwCluC/EcucModuleConfigurationValuess/

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

**</ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**rOsTask**</SHORT-NAME>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**-REF>**

**VALUE>**

150 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**REF>**

**REF>**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

OsResourcePool/OsTask\_10ms**</VALUE-REF>**

SwCluCBManifRequireResourceEntry/

CpSoftwareClusterResourcePools/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifRequireResourceEntry**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifIsMandatory**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/ SwCluCBManifDefaultProvideSymbol**</**

**<VALUE>**SwCluC\_OsProxy\_ActivateTaskDefault**</**

SwCluCBManifResourceGuardValue**</DEFINITION**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**ProxyT\_50ms**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**true**</VALUE>**

**<VALUE>**456789**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

151 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**REF>**

**<PARAMETER-VALUES>**

**-REF>**

**VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

OsResourcePool/OsTask\_50ms**</VALUE-REF>**

SwCluCBManifRequireResourceEntry/

CpSoftwareClusterResourcePools/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/

**<SHORT-NAME>**Disp\_10ms\_Ph1**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**true**</VALUE>**

**<VALUE>**456767**</VALUE>**

SwCluCBManifRequireResourceEntryGroup**</DEFINITION-**

SwCluCBManifResourceTypeRef**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifRequireResourceEntry**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifIsMandatory**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifResourceGuardValue**</DEFINITION**

AUTOSAR\_SwCluC/EcucModuleConfigurationValuess/ SwCluC/SwCluCBManif/OsDispatcher**</VALUE-REF>**

**</ECUC-REFERENCE-VALUE>**

**<SHORT-NAME>**rOsDispatcher**</SHORT-NAME>**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<REFERENCE-VALUES>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**-REF>**

152 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</REFERENCE-VALUES> <SUB-CONTAINERS>**

**REF>**

**REF>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

**<VALUE>**SwCluC\_OsProxy\_OsTask\_10ms**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

OsResourcePool/Disp\_10ms\_Ph1**</VALUE-REF>**

SwCluCBManifRequireResourceEntry/

CpSoftwareClusterResourcePools/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifRequireResourceEntry**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-BOOLEAN-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifIsMandatory**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF" **>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

SwCluCBManifResourceGuardValue**</DEFINITION**

**<SHORT-NAME>**Disp\_50ms\_Ph1**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**true**</VALUE>**

**<VALUE>**456789**</VALUE> </ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

SwCluCBManifNotifierSymbol**</DEFINITION-REF**

**</ECUC-NUMERICAL-PARAM-VALUE> <ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**REF>**

**<PARAMETER-VALUES>**

**-REF>**

153 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**<DEFINITION-REF DEST=**"ECUC-STRING-PARAM-DEF"**>** /AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifRequireResourceEntryGroup/ SwCluCBManifRequireResourceEntry/

**<VALUE>**SwCluC\_OsProxy\_ProxyT\_50ms**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif /SwCluCBManifRequireResourceEntryGroup/

SwCluCBManifResourceRef**</DEFINITION-REF> <VALUE-REF DEST=**"CP-SOFTWARE-CLUSTER-SERVICE-RESOURCE"**>**/AUTOSAR/CONC\_670/SysResPool/

OsResourcePool/Disp\_50ms\_Ph1**</VALUE-REF>**

SwCluCBManifRequireResourceEntry/

CpSoftwareClusterResourcePools/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifResourceId**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifProvideHandle**</DEFINITION-REF>**

/SwCluCBManifResourceType/ SwCluCBManifProvideHandle/

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif

SwCluCBManifNativeHandleType**</DEFINITION-**

**>**

**</PARAMETER-VALUES> <REFERENCE-VALUES>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**255**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**<SHORT-NAME>**BaseConfigCheck**</SHORT-NAME>**

SwCluCBManifResourceType/

**<SHORT-NAME>**dummy**</SHORT-NAME>**

SwCluCBManifResourceType/

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<VALUE>**VALUE**</VALUE> </ECUC-TEXTUAL-PARAM-VALUE>**

154 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifResourceType**</DEFINITION-REF>**

**</REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

SwCluCBManifNotifierSymbol**</DEFINITION-REF**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**XccBaseSocket**</SHORT-NAME>**

SwCluCBManifResourceType/

**<SHORT-NAME>**TransAction**</SHORT-NAME>**

/SwCluCBManifResourceType/ SwCluCBManifProvideHandle/

**<VALUE>**FUNCTION\_REFERENCE**</VALUE>**

**<SHORT-NAME>**TransActionNotifier**</SHORT-NAME> <DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

> /SwCluCBManifResourceType/ SwCluCBManifNotifierHandle/

**<VALUE>**FUNCTION\_REFERENCE**</VALUE>**

SwCluCBManifNotifierHandle**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif

SwCluCBManifNativeHandleType**</DEFINITION-**

SwCluCBManifResourceType/

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

SwCluCBManifResourceType/

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**254**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

155 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SUB-CONTAINERS>**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifResourceType**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifResourceId**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifProvideHandle**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif

SwCluCBManifNativeHandleType**</DEFINITION-**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**</ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**1**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**OsTask**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

156 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**3**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<SHORT-NAME>**XccBasicSR**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifResourceId**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifProvideHandle**</DEFINITION-REF>**

/SwCluCBManifResourceType/ SwCluCBManifProvideHandle/

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifResourceId**</DEFINITION-REF>**

**<VALUE>**DATA\_REFERENCE**</VALUE>**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifResourceType**</DEFINITION-REF>**

**<SHORT-NAME>**ActivateTask**</SHORT-NAME>**

SwCluCBManifResourceType/

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif

SwCluCBManifNativeHandleType**</DEFINITION-**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifResourceType**</DEFINITION-REF>**

SwCluCBManifResourceType/

**<SHORT-NAME>**dataBuffer**</SHORT-NAME>**

SwCluCBManifResourceType/

**<ECUC-TEXTUAL-PARAM-VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifProvideHandle**</DEFINITION-REF>**

/SwCluCBManifResourceType/ SwCluCBManifProvideHandle/

**<VALUE>**FUNCTION\_REFERENCE**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifResourceId**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifProvideHandle**</DEFINITION-REF>**

/SwCluCBManifResourceType/ SwCluCBManifProvideHandle/

**<VALUE>**FUNCTION\_REFERENCE**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif

SwCluCBManifNativeHandleType**</DEFINITION-**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifResourceType**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif

SwCluCBManifNativeHandleType**</DEFINITION-**

SwCluCBManifResourceType/

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**OsBaseSocket**</SHORT-NAME>**

SwCluCBManifResourceType/

**<SHORT-NAME>**SysCall**</SHORT-NAME>**

SwCluCBManifResourceType/

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**Notifier**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE>**253**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

157 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifNotifierHandle**</DEFINITION-REF>**

/SwCluCBManifResourceType/ SwCluCBManifNotifierHandle/

**<VALUE>**FUNCTION\_REFERENCE**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/ AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifResourceId**</DEFINITION-REF>**

**<SHORT-NAME>**SwCluCBManifNotifierHandle**</SHORT-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/

SwCluCBManifNotifierHandle**</DEFINITION-REF>**

/SwCluCBManifResourceType/ SwCluCBManifNotifierHandle/

**<VALUE>**FUNCTION\_REFERENCE**</VALUE>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif

SwCluCBManifNativeHandleType**</DEFINITION-**

/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif/ SwCluCBManifResourceType**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-ENUMERATION-PARAM-DEF"**>**/AUTOSAR/EcucDefs/SwCluC/SwCluCBManif

SwCluCBManifNativeHandleType**</DEFINITION-**

SwCluCBManifResourceType/

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<SHORT-NAME>**OsDispatcher**</SHORT-NAME>**

SwCluCBManifResourceType/

SwCluCBManifResourceType/

**<ECUC-TEXTUAL-PARAM-VALUE>**

**</ECUC-TEXTUAL-PARAM-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE> <ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**4**</VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**REF>**

**</PARAMETER-VALUES> </ECUC-CONTAINER-VALUE>**

158 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</SUB-CONTAINERS> </ECUC-CONTAINER-VALUE>**

**</PARAMETER-VALUES> <SUB-CONTAINERS>**

**NAME>**

**</CONTAINERS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**Listing A.21: DOC\_SwCluC\_Ecuc\_SwCluC\_AHB.arxml**

159 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

0..1 attr This attribute controls the provision of return values for

<span id="page-159-4"></span>external to this module.

0..1 ref The activation point is the source of this event.

<span id="page-159-3"></span>RTE APIs that correspond to the enclosing access point.

<span id="page-159-0"></span>**B Referenced Meta Classes**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::AccessCount

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

*Subclasses* AsynchronousServerCallResultPoint, ExternalTriggeringPointIdent, InternalTriggeringPoint, ModeAccess PointIdent, [ModeSwitchPoint,](#page-175-0) [ParameterAccess,](#page-176-0) *[ServerCallPoint](#page-182-0)*, [VariableAccess](#page-184-0)

**Table B.1: AbstractAccessPoint**

*Base ARObject*, *AbstractEvent*, *BswEvent*, *BswScheduleEvent*, *Identifiable*, *MultilanguageReferrable*,

trigger [Trigger](#page-183-3) 0..1 ref The trigger associated with this event. The trigger is

**Table B.2: BswExternalTriggerOccurredEvent**

*Note* A BswEvent, which can happen sporadically. The event is activated by explicit calls from the module to

<span id="page-159-2"></span>**Table B.3: BswInternalTriggerOccurredEvent**

*Base ARObject*, *AbstractEvent*, *BswEvent*, *BswScheduleEvent*, *Identifiable*, *MultilanguageReferrable*,

*Base ARObject*, *AbstractEvent*, *BswEvent*, *BswScheduleEvent*, *Identifiable*, *MultilanguageReferrable*,

5

160 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

the BSW Scheduler. The main purpose for such an event is to cause a context switch, e.g. from an ISR context into a task context. Activation and switching are handled within the same module or cluster only.

*Note* Abstract class indicating an access point from an ExecutableEntity.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* A BswEvent resulting from a trigger released by another module or cluster.

RteApiReturnValue ProvisionEnum

*Class* **BswExternalTriggerOccurredEvent**

*Referrable Aggregated by* BswInternalBehavior.event

*Class* **BswInternalTriggerOccurredEvent**

*Referrable Aggregated by* BswInternalBehavior.event

eventSource BswInternalTriggering Point

*Class* **BswModeSwitchEvent**

*Referrable Aggregated by* BswInternalBehavior.event

*Note* A BswEvent resulting from a mode switch.

*Attribute Type Mult. Kind Note*

*Class AbstractAccessPoint* (abstract)

<span id="page-159-1"></span>*Referrable*

*Aggregated by AtpClassifier*.atpFeature

returnValue Provision

**InstanceRef implemented by:**ModeInBswModule

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Entry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

providedEntry / expectedCallback. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=20

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

atp.Splitkey=bswModuleDependency.shortName, bsw ModuleDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=bswModuleDocumentation, bswModule

Replacement of outgoingCallback / requiredEntry.

atp.Splitkey=expectedEntry.bswModuleEntry, expected

called by other modules. This includes "main" functions, interrupt routines, and callbacks. Replacement of

atp.Splitkey=implementedEntry.bswModuleEntry, implementedEntry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

<span id="page-160-0"></span>**Table B.4: BswModeSwitchEvent**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

**Tags:**

BswModuleEntry \* ref Specifies an entry provided by this module which can be

**Tags:**

5

161 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

expectedEntry BswModuleEntry \* ref Indicates an entry which is required by this module.

Switch Event.

DescriptionInstanceRef

activation ModeActivationKind 0..1 attr Kind of activation w.r.t. to the referred mode. mode (ordered) ModeDeclaration 0..2 iref Reference to one or two Modes that initiate the Mode

*Class* **BswModeSwitchEvent**

*Class* **BswModuleDescription**

bswModule Dependency

bswModule Documentation

implemented Entry

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

> SwComponent Documentation

**Tags:**atp.recommendedPackage=BswModuleDescriptions

ModuleDescription can be distributed over several physical files. Therefore the aggregation is <<atp

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another partition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=providedClientServerEntry.shortName, providedClientServerEntry.variationPoint.shortLabel

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

atp.Splitkey=providedData.shortName, provided

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

atp.Splitkey=providedModeGroup.shortName, provided

atp.Splitkey=internalBehavior.shortName

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=55

ComponentType.

xml.sequenceOffset=25

**Tags:**

5

162 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

xml.sequenceOffset=45

4

internalBehavior BswInternalBehavior \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

<span id="page-161-1"></span>providedData [VariableDataPrototype](#page-184-1) \* aggr Specifies a data prototype provided by this module in

Splitable>>.

Scheduler.

**Tags:**

**Tags:**

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:**xml.sequenceOffset=5

*Class* **BswModuleDescription**

Entry

BswModuleClientServer

[ModeDeclarationGroup](#page-174-1)

[Prototype](#page-174-1)

providedClient ServerEntry

<span id="page-161-0"></span>providedMode Group

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

SwComponentType.

**Tags:**

Scheduler.

**Tags:**

**Tags:**

<span id="page-162-3"></span>requiredData [VariableDataPrototype](#page-184-1) \* aggr Specifies a data prototype required by this module in oder

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

atp.Splitkey=requiredTrigger.shortName, required

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

**Tags:**

<span id="page-162-1"></span>requiredTrigger [Trigger](#page-183-3) \* aggr Specifies that this module or cluster reacts upon an

**Table B.5: BswModuleDescription**

163 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

atp.Splitkey=requiredData.shortName, required

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=35

xml.sequenceOffset=50

atp.Splitkey=releasedTrigger.shortName, released

which can be implemented on another partition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=requiredClientServerEntry.shortName, requiredClientServerEntry.variationPoint.shortLabel

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

4

<span id="page-162-2"></span>releasedTrigger [Trigger](#page-183-3) \* aggr A Trigger released by this module or cluster. It can be

*Class* **BswModuleDescription**

Entry

BswModuleClientServer

[ModeDeclarationGroup](#page-174-1)

[Prototype](#page-174-1)

requiredClient ServerEntry

<span id="page-162-0"></span>requiredMode Group

\* ref A mode group which is accessed via API call by this

required by this module or cluster. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Activation point used by the module entity to activate one

**Stereotypes:** atpSplitable; atpVariation

activationPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=dataSendPoint.shortName, dataSend

It shall be a BswTrigger released (i.e. owned) by this

atp.Splitkey=issuedTrigger.trigger, issuedTrigger.variation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:**

**Tags:**

doesn't.

**Tags:**

**Tags:**

**Tags:**

BswModuleEntry 0..1 ref The entry which is implemented by this module entity.

**Tags:**

module or cluster.

Point.shortLabel

issuedTrigger [Trigger](#page-183-3) \* ref A trigger issued by this entity via BSW Scheduler API call.

5

164 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

[BswVariableAccess](#page-164-0) \* aggr The data is received via the BSW Scheduler.

Point.shortLabel

Point.shortLabel

or more internal triggers.

entity. It shall be a ModeDeclarationGroupPrototype

atp.Splitkey=accessedModeGroup.modeDeclaration GroupPrototype, accessedModeGroup.variation

atp.Splitkey=activationPoint.bswInternalTriggeringPoint,

The variability of this association is especially targeted at debug scenarios: It is possible to have one variant calling into the AUTOSAR debug module and another one which

atp.Splitkey=callPoint.shortName, callPoint.variation

atp.Splitkey=dataReceivePoint.shortName, dataReceive

*Class BswModuleEntity* (abstract)

<span id="page-163-0"></span>AUTOSAR.

*Aggregated by* BswInternalBehavior.entity

[Prototype](#page-174-1)

activationPoint BswInternalTriggering Point

<span id="page-163-1"></span>accessedMode Group

<span id="page-163-2"></span>dataReceive Point

implemented Entry

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Subclasses* BswCalledEntity, BswInterruptEntity, [BswSchedulableEntity](#page-164-2)

*Attribute Type Mult. Kind Note*

[ModeDeclarationGroup](#page-174-1)

*Base ARObject*, *[ExecutableEntity](#page-170-0)*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Note* Specifies the smallest code fragment which can be described for a BSW module or cluster within

callPoint BswModuleCallPoint \* aggr A call point used in the code of this entity.

<span id="page-163-3"></span>dataSendPoint [BswVariableAccess](#page-164-0) \* aggr The data is sent via the BSW Scheduler.

\* ref A mode group which is managed by this entity. It shall be

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

with exclusive areas, header file names. Details are defined in the SWS RTE.

\* ref The existence of this reference indicates that the variable

BswDistinguishedPartitions.

is received resp. sent only in the context of the referred

0..1 ref A prefix to be used in generated names for the Bsw

module or cluster.

Point.shortLabel

**Tags:**

names.

<span id="page-164-2"></span>**Table B.6: BswModuleEntity**

*Note* BSW module entity, which is designed for control by the BSW Scheduler. It may for example implement a

<span id="page-164-0"></span>**Table B.7: BswSchedulableEntity**

*Note* The presence of a BswVariableAccess implies that a BswModuleEntity needs access to a VariableData

[VariableDataPrototype](#page-184-1) 0..1 ref The data accessed via the BSW Scheduler.

**Table B.8: BswVariableAccess**

165 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

The kind of access is specified by the role in which the class is used.

*Base ARObject*, *[BswModuleEntity](#page-163-0)*, *[ExecutableEntity](#page-170-0)*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

a ModeDeclarationGroupPrototype provided by this

atp.Splitkey=managedModeGroup.modeDeclaration GroupPrototype, managedModeGroup.variation

ModuleScheduler in the context of this BswModuleEntity, for example entry point prototypes, macros for dealing

The prefix supersedes default rules for the prefix of those

4

*Class BswModuleEntity* (abstract)

[Prototype](#page-174-1)

Prefix

*Class* **BswSchedulableEntity**

*Aggregated by* BswInternalBehavior.entity

*Class* **BswVariableAccess**

*Base ARObject*, *Referrable*

accessed Variable

context Limitation [ModeDeclarationGroup](#page-174-1)

BswSchedulerName

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswBehavior

*Aggregated by [BswModuleEntity](#page-163-0)*[.dataReceivePoint,](#page-163-2) *[BswModuleEntity](#page-163-0)*[.dataSendPoint](#page-163-3)

Prototype via the BSW Scheduler.

*Attribute Type Mult. Kind Note*

BswDistinguished Partition

so-called "main" function.

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-164-1"></span>managedMode Group

schedulerName

Prefix

**Stereotypes:** atpSplitable; atpVariation

\* aggr The instantiated components that are part of this

are not scheduled by the RTE.

for filling the internal structure.

vh.latestBindingTime=postBuild

**Tags:**

5

166 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation

extract during the ECU integration.

composition. The aggregation of SwComponentPrototype is subject to variability with the purpose to support the conditional existence of a SwComponentPrototype. Please be aware: if the conditional existence of Sw ComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in that they

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier

atp.Splitkey=component.shortName, component.variation

atp.Splitkey=operation.shortName, operation.variation

<span id="page-165-1"></span>vh.latestBindingTime=blueprintDerivationTime

*Class* **ClientServerInterface**

*Aggregated by* ARPackage.element

*Class* **CompositionSwComponentType**

*Aggregated by* ARPackage.element

Prototype

component SwComponent

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

<span id="page-165-2"></span>**Tags:**atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Attribute Type Mult. Kind Note*

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

*Attribute Type Mult. Kind Note*

*Note* A client/server interface declares a number of operations that can be invoked on a server by a client.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-177-0)*, *Referrable*

<span id="page-165-0"></span>operation ClientServerOperation \* aggr ClientServerOperation(s) of this ClientServerInterface.

possibleError ApplicationError \* aggr Application errors that are defined as part of this interface. **Table B.9: ClientServerInterface**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *SwComponentType*

**Tags:**

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means, hierarchical

Point.shortLabel

connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType.

The aggregation of SwConnectors is subject to variability

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with AssemblySw Connectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU integration.

atp.Splitkey=connector.shortName, connector.variation

applied for initValues of PPortComSpecs and RPortCom

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementors mainly because the RTE generator is not concerned about the CompositionSwComponent

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the mapping to ImplementationDataTypes is not impacting

RTE Events, in particular for instance specific scheduling.

atp.Splitkey=instantiationRTEEventProps.shortLabel, instantiationRTEEventProps.variationPoint.shortLabel

with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:**atp.Splitkey=constantValueMapping

used ApplicationDataTypes in PortInterfaces.

Details are refined by subclasses.

4

**Tags:**

Spec.

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

Types.

**Tags:**

**Table B.10: CompositionSwComponentType**

167 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

compatibility.

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

Point.shortLabel

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

InstantiationRTEEvent

Props

constantValue Mapping

dataType Mapping

instantiation RTEEventProps

*Class* **CpSoftwareCluster**

**Tags:**

*Aggregated by* ARPackage.element

swComposition [CompositionSw](#page-165-1)

softwareCluster

swComponent Assignment

communication ResourceProps

Id

atp.Status=draft

<span id="page-167-1"></span>SwComponent PrototypeAssignment

[ComponentType](#page-165-1)

*Class* **CpSoftwareClusterCommunicationResource**

**Tags:**atp.Status=draft

*Aggregated by* CpSoftwareClusterResourcePool.resource

CpSoftwareCluster Communication ResourceProps

*Package* M2::AUTOSARTemplates::SystemTemplate::SoftwareCluster

based communication on VFB level.

*Attribute Type Mult. Kind Note*

*Element*, *Referrable*

*Package* M2::AUTOSARTemplates::SystemTemplate::SoftwareCluster

atp.recommendedPackage=CpSoftwareClusters

given in the according mappings.

*Attribute Type Mult. Kind Note*

*Note* This meta class provides the ability to define a CP Software Cluster. Each CP Software Cluster can be

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-167-0"></span>integrated and build individually. It defines the sub-set of hierarchical tree(s) of Software Components belonging to this CP Software Cluster. Resources required or provided by this CP Software Cluster are

PositiveInteger 0..1 attr This attribute represents the value of the id of the

Assignments

atp.Status=draft

**Tags:**

Cluster.

**Tags:**

**Table B.11: CpSoftwareCluster**

*Note* Represents a single resource required or provided by a CP Software Cluster which relates to the port

**Table B.12: CpSoftwareClusterCommunicationResource**

168 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

*Base ARObject*, *[CpSoftwareClusterResource](#page-168-2)*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

atp.Status=draft

corresponding CP software cluster.

**Stereotypes:** atpSplitable; atpVariation

Assignment.variationPoint.shortLabel

\* ref Software Components in the context of a CompositionSw

**Stereotypes:** atpSplitable; atpVariation

<span id="page-167-2"></span>vh.latestBindingTime=systemDesignTime

0..1 aggr This aggregation supports the further qualification of the

enclosing CpSoftwareClusterCommunicationRecource by means of additional attributes depending on the nature of the CpSoftwareClusterCommunicationRecource.

vh.latestBindingTime=postBuild

atp.Splitkey=swComponentAssignment, swComponent

ComponentType belonging to this CP Software Cluster. This reference can be used to describe the belonging SWCs when the CP Software Cluster is described out of the context of a System, e.g. reusable CP Software

atp.Splitkey=swComposition.compositionSwComponent Type, swComposition.variationPoint.shortLabel

\* aggr This is the collection of SwComponentPrototype

\* aggr Link to a resource which depends on this resource to

process. The identifier is required to be unique in the scope of a single machine. If software clusters are designed to be reused on multiple machines the uniqueness requirements applies for all the intended

operate the Software Cluster. If the resource is not provided on the machine the connection process of any Software Cluster requiring this resource gets aborted.

implement them. **Tags:**atp.Status=draft

PositiveInteger 0..1 attr A unique identifiers per resource used for the connection

machines.

<span id="page-168-3"></span>isMandatory Boolean 0..1 attr This attribute indicates, that the resource is mandatory to

<span id="page-168-1"></span>**Table B.13: CpSoftwareClusterResource**

*Subclasses* ClientServerToSignalMapping, SenderReceiverCompositeElementToSignalMapping, SenderReceiverTo SignalGroupMapping, SenderReceiverToSignalMapping, TriggerToSignalMapping

introduction DocumentationBlock 0..1 aggr This represents introductory documentation about the

*Note* ECUInstances are used to define the ECUs used in the topology. The type of the ECU is defined by a

*Base ARObject*, *CollectableElement*, *FibexElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

169 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-168-0"></span>**Table B.14: DataMapping**

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

data mapping.

*Class CpSoftwareClusterResource* (abstract)

atp.Status=draft

*Aggregated by* CpSoftwareClusterResourcePool.resource

RoleBasedResource Dependency

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::DataMapping

*Attribute Type Mult. Kind Note*

*Note* Mapping of port elements (data elements and parameters) to frames and signals.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

**Tags:**atp.recommendedPackage=EcuInstances

reference to an ECU specified with the ECU resource description.

<span id="page-168-2"></span>**Tags:**

*Class DataMapping* (abstract)

*Aggregated by* SystemMapping.dataMapping

*Element*, *Referrable*

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Class* **EcuInstance**

*Aggregated by* ARPackage.element

dependent Resource

Id

globalResource

*Package* M2::AUTOSARTemplates::SystemTemplate::SoftwareCluster

atp.recommendedPackage=Resources *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Note* Represents a single resource required or provided by a CP Software Cluster.

*Subclasses* [CpSoftwareClusterCommunicationResource,](#page-167-2) CpSoftwareClusterServiceResource

IPduGroups are applicable for which Communication

Instance via the top level ISignalIPduGroup.

ConsumedProvidedServiceInstanceGroups are

atp.Splitkey=associatedConsumedProvidedService InstanceGroup.consumedProvidedServiceInstanceGroup,

IPdu Groups are applicable for which Communication

allowed range of numerical values. The Client Identifier of the transaction handle is generated by the client RTE for

FunctionRouteSignals of the AUTOSAR COM module in

FunctionRx of the AUTOSAR COM module in seconds.

FunctionTx of the AUTOSAR COM module in seconds.

minimum delay time monitoring for cyclic and repeated transmissions (TransmissionModeTiming has cyclic Timing assigned or eventControlledTiming with numberOf

associatedConsumedProvidedServiceInstance

\* ref With this reference it is possible to identify which

Group.variationPoint.shortLabel vh.latestBindingTime=postBuild

inter-Ecu Client/Server communication.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Controller.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr All channels controlled by a single controller.

vh.latestBindingTime=postBuild

atp.Splitkey=commController.shortName, comm

atp.Splitkey=connector.shortName, connector.variation

applicable for which ECUInstance. **Stereotypes:** atpSplitable; atpVariation

Only top level ISignalIPduGroups shall be referenced by an EcuInstance. If an ISignalIPduGroup contains other ISignalIPduGroups than these contained ISignalIPdu Groups shall not be referenced by the EcuInstance. Contained ISignalIPduGroups are associated to an Ecu

4

ISignalIPduGroup \* ref With this reference it is possible to identify which ISignal

**Tags:**

PdurIPduGroup \* ref With this reference it is possible to identify which PduR

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

Boolean 0..1 attr Enables for the Com module of this EcuInstance the

**Tags:**

**Tags:**

dltConfig DltConfig 0..1 aggr Describes the Dlt configuration on this EcuInstance.

5

170 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

doIpConfig DoIpConfig 0..1 aggr DoIp configuration on this EcuInstance.

Point.shortLabel

**Tags:**atp.Status=draft

Repetitions > 0).

1..\* aggr CommunicationControllers of the ECU.

seconds.

clientIdRange ClientIdRange 0..1 aggr Restriction of the Client Identifier for this Ecu to an

Connector/ ECU.

Connector/ ECU.

*Class* **EcuInstance**

ConsumedProvided ServiceInstanceGroup

associatedCom IPduGroup

associated Consumed Provided ServiceInstance Group

associatedPdur IPduGroup

com Configuration GwTimeBase

com

com

ConfigurationRx TimeBase

ConfigurationTx TimeBase

commController Communication

connector Communication

Controller

Connector

comEnable MDTForCyclic Transmission

based on VLAN and/or CouplingPort.pncMapping shall be performed for this EcuInstance. If not defined the

PhysicalChannels which have Nm variant set to FULL

available PNCs will be woken up as soon as a channel wakeup occurs. This is ensured by adding all PNCs to all channel wakeup sources during upstream mapping.

reset time is valid for the reset of PN requests in the EIRA

• true: sleep mode is supported • false: sleep mode is not supported Note: This flag may only be set to "true" if the feature is supported by both hardware and basic software.

4

Instance.

Boolean 0..1 attr Defines whether the derivation of SwitchPortGroups

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Boolean 0..1 attr If this parameter is available and set to true then all

pnResetTime TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

tcpIpIcmpProps EthTcpIpIcmpProps 0..1 ref EcuInstance specific ICMP (Internet Control Message

v2xSupported V2xSupportEnum 0..1 attr This attribute is used to control the existence of the V2X

Boolean 1 attr Driver support for wakeup over Bus.

<span id="page-170-0"></span>**Table B.15: EcuInstance**

5

171 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

tcpIpProps EthTcpIpProps 0..1 ref EcuInstance specific TcpIp Stack attributes.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=ecuTaskProxy

derivation shall not be done.

each time a PNC is requested.

PNC\_PREPARE\_SLEEP.

and in the ERA.

Protocol) attributes

stack on the given EcuInstance.

\* aggr If the ExecutableEntity provides at least one activation

executable entity execution.

disabled for this ExecutableEntity.

Reason element the RTE resp. BSW Scheduler shall provide means to read the activation vector of this

If no activationReason element is provided the feature of being able to determine the activating RTEEvent is

Boolean 1 attr Specifies whether the ECU instance may be put to a "low power mode"

ecuTaskProxy OsTaskProxy \* ref Reference to OsTaskProxies assigned to the Ecu

partition EcuPartition \* aggr Optional definition of Partitions within an Ecu. pncNmRequest Boolean 0..1 attr Defines if this EcuInstance shall request Nm on all its

*Class* **EcuInstance**

ethSwitchPort Group Derivation

pncPrepare SleepTimer

sleepMode Supported

wakeUpOver BusSupported

activation Reason

*Class ExecutableEntity* (abstract)

*Note* Abstraction of executable code.

*Subclasses [BswModuleEntity](#page-163-0)*, [RunnableEntity](#page-179-0)

ExecutableEntity ActivationReason

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

pnc Synchronous Wakeup

referenced exclusive area through explicit API calls.

starts of an ExecutableEntity are guaranteed to be

documentation of the enumeration type ReentrancyLevel

Please note that nonReentrant interfaces can have also reentrant or multicoreReentrant implementations, and reentrant interfaces can also have multicoreReentrant

atp.Splitkey=canEnter.exclusiveArea, canEnter.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref This represents the set of ExclusiveAreaNestingOrders recognized by this ExecutableEntity.

4

canEnter ExclusiveArea \* ref This means that the executable entity can enter/leave the

reentrancyLevel ReentrancyLevelEnum 0..1 attr The reentrancy level of this ExecutableEntity. See the

runsInside ExclusiveArea \* ref The executable entity runs completely inside the

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this code entity. Via an

<span id="page-171-1"></span>**Table B.16: ExecutableEntity**

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *Multilanguage*

trigger [Trigger](#page-183-3) 0..1 iref The referenced Trigger raises this ExternalTrigger

<span id="page-171-0"></span>**Table B.17: ExternalTriggerOccurredEvent**

*Note* If a RunnableEntity owns an ExternalTriggeringPoint it is entitled to raise an ExternalTriggerOccurred

5

172 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Trigger

*Note* This event is raised when the referenced Trigger has occurred.

*Referrable*, *RTEEvent*, *Referrable Aggregated by AtpClassifier*.atpFeature, SwcInternalBehavior.event *Attribute Type Mult. Kind Note*

**Tags:**

TimeValue 0..1 attr Specifies the time in seconds by which two consecutive

separated.

Enum for details.

implementations.

**Tags:**

itself.

OccurredEvent.

InstanceRef

referenced exclusive area.

Inside.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=runsInside.exclusiveArea, runs

association to the same SwAddrMethod, it can be specified that several code entities (even of different modules or components) shall be located in the same memory without already specifying the memory section

**InstanceRef implemented by:**RTriggerInAtomicSwc

Point.shortLabel

*Class ExecutableEntity* (abstract)

Order

*Class* **ExternalTriggerOccurredEvent**

*Class* **ExternalTriggeringPoint**

Event.

ExclusiveAreaNesting

exclusiveArea NestingOrder

minimumStart Interval

0..1 aggr The aggregation in the role ident provides the ability to make the ExternalTriggeringPoint identifiable.

> **Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=-100

xml.namePlural=TRIGGER-IREF

\* aggr Describes a read only memory object containing

characteristic value(s) implemented by this Internal

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described constant. The characteristic value(s) might be shared between Sw ComponentPrototypes of the same SwComponentType. The aggregation of constantMemory is subject to variability with the purpose to support variability in the software component or module implementations. Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=constantMemory.shortName, constant

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.roleElement=false xml.roleWrapperElement=true xml.typeElement=true xml.typeWrapperElement=false

from Identifiable).

**Tags:**

InstanceRef

Behavior.

**Tags:**

5

173 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

From the semantical point of view, the ExternalTriggering Point is considered a first-class Identifiable and therefore the aggregation in the role ident shall always exist (until it may be possible to let ModeAccessPoint directly inherit

**InstanceRef implemented by:**PTriggerInAtomicSwcType

4

trigger [Trigger](#page-183-3) 0..1 iref The trigger taken for the ExternalTriggeringPoint.

<span id="page-172-0"></span>**Table B.18: ExternalTriggeringPoint**

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

*Class* **ExternalTriggeringPoint**

ident ExternalTriggeringPoint Ident

*Class InternalBehavior* (abstract)

*Referrable*

[ParameterData](#page-176-1) [Prototype](#page-176-1)

*Aggregated by AtpClassifier*.atpFeature

<span id="page-172-1"></span>constant Memory

modules/clusters.

*Subclasses* BswInternalBehavior, SwcInternalBehavior

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Aggregated by* [RunnableEntity.](#page-179-0)[externalTriggeringPoint](#page-180-0)

*Attribute Type Mult. Kind Note*

*Base ARObject*

\* ref Reference to the ConstantSpecificationMapping to be applied for the particular InternalBehavior

**Tags:**atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

component's implementations.

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Area.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

atp.Splitkey=exclusiveArea.shortName, exclusive

atp.Splitkey=exclusiveAreaNestingOrder.shortName, exclusiveAreaNestingOrder.variationPoint.shortLabel

representing measurerment variables implemented by this software component. The term "static" is used in the meaning of "non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is FALSE. The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=staticMemory.shortName, static

**Tags:**atp.Splitkey=constantValueMapping

**Stereotypes:** atpSplitable

particular InternalBehavior **Stereotypes:** atpSplitable

BswModuleEntities.

**Tags:**

**Tags:**

**Tags:**

**Table B.19: InternalBehavior**

174 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-173-0"></span>staticMemory [VariableDataPrototype](#page-184-1) \* aggr Describes a read and writeable static memory object

DataTypeMappingSet \* ref Reference to the DataTypeMapping to be applied for the

4

exclusiveArea ExclusiveArea \* aggr This specifies an ExclusiveArea for this InternalBehavior.

*Class InternalBehavior* (abstract)

ConstantSpecification MappingSet

ExclusiveAreaNesting

Order

constantValue Mapping

dataType Mapping

exclusiveArea NestingOrder

*Class* **InternalTriggerOccurredEvent**

*Class* **ModeAccessPoint**

*Aggregated by* [RunnableEntity.](#page-179-0)[modeAccessPoint](#page-181-0)

modeGroup [ModeDeclarationGroup](#page-174-1) [Prototype](#page-174-1)

*Class* **ModeDeclarationGroupPrototype**

Machine

Enum

swCalibration Access

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Attribute Type Mult. Kind Note*

SwCalibrationAccess

*Base ARObject*

*Referrable*, *RTEEvent*, *Referrable Aggregated by AtpClassifier*.atpFeature, SwcInternalBehavior.event *Attribute Type Mult. Kind Note*

GroupPrototype's ModeDeclarationGroup.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents *Note* This event is raised when the referenced InternalTriggeringPoint has occurred.

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *Multilanguage*

eventSource InternalTriggeringPoint 0..1 ref The referenced InternalTriggeringPoint raises this Internal

<span id="page-174-0"></span>**Table B.20: InternalTriggerOccurredEvent**

semantics implies the ability to access the current mode (provided by the RTE) of a ModeDeclaration

from Identifiable).

runnable.

InstanceRef

[ModeGroup,](#page-162-0) FirewallStateSwitchInterface.firewallStateMachine, FunctionGroupSet.functionGroup, [Mode](#page-175-1) [SwitchInterface](#page-175-1)[.modeGroup,](#page-175-4) Process.processStateMachine, StateManagementStateNotification.state

run-time.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ModeDeclarationGroup *Note* A ModeAccessPoint is required by a RunnableEntity owned by a Mode Manager or Mode User. Its

ident ModeAccessPointIdent 0..1 aggr The aggregation in the role ident provides the ability to

<span id="page-174-1"></span>**Table B.21: ModeAccessPoint**

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-160-0)[.providedModeGroup,](#page-161-0) [BswModuleDescription](#page-160-0)[.required](#page-162-0)

5

175 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

<span id="page-174-2"></span>TriggerOccurredEvent.

make the ModeAccessPoint identifiable.

**Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=-100

0..1 iref The mode declaration group that is accessed by this

0..1 attr This allows for specifying whether or not the enclosing

ModeDeclarationGroupPrototype can be measured at

**Tags:**xml.typeElement=true

From the semantical point of view, the ModeAccessPoint is considered a first-class Identifiable and therefore the aggregation in the role ident shall always exist (until it may be possible to let ModeAccessPoint directly inherit

**InstanceRef implemented by:**ModeGroupInAtomicSwc

Group) supported by a component

0..1 aggr The ModeDeclarationGroupPrototype of this mode

0..1 iref The mode declaration group that is switched by this

corresponding dataElement.

initialized, but receiver needs data already.

**InstanceRef implemented by:**PModeGroupInAtomic

interface.

runnable.

SwcInstanceRef

**Stereotypes:** isOfType

4

type ModeDeclarationGroup 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

<span id="page-175-1"></span>**Table B.22: ModeDeclarationGroupPrototype**

*Note* A mode switch interface declares a ModeDeclarationGroupPrototype to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-177-0)*, *Referrable*

<span id="page-175-0"></span>**Table B.23: ModeSwitchInterface**

<span id="page-175-2"></span>**Table B.24: ModeSwitchPoint**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ModeDeclarationGroup *Note* A ModeSwitchPoint is required by a RunnableEntity owned a Mode Manager. Its semantics implies the

*Base ARObject*, *[AbstractAccessPoint](#page-159-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

*Class* **ModeDeclarationGroupPrototype**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

ability to initiate a mode switch.

*MultilanguageReferrable*, *Referrable Aggregated by AtpClassifier*.atpFeature, [RunnableEntity](#page-179-0)[.modeSwitchPoint](#page-181-1) *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Note* Communication attributes for non-queued sender/receiver communication (sender side)

*Aggregated by AbstractProvidedPortPrototype*.providedComSpec, PortPrototypeBlueprint.providedComSpec

dataFilter DataFilter 0..1 aggr The applicable filter algorithm for filtering the value of the

<span id="page-175-3"></span>initValue ValueSpecification 0..1 aggr Initial value to be sent if sender component is not yet fully

**Table B.25: NonqueuedSenderComSpec**

176 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

*Class* **ModeSwitchInterface**

*Aggregated by* ARPackage.element

<span id="page-175-4"></span>modeGroup [ModeDeclarationGroup](#page-174-1) [Prototype](#page-174-1)

*Class* **ModeSwitchPoint**

modeGroup [ModeDeclarationGroup](#page-174-1) [Prototype](#page-174-1)

*Class* **NonqueuedSenderComSpec**

*Base ARObject*, *PPortComSpec*, *SenderComSpec*

*Attribute Type Mult. Kind Note*

properties, mainly input values and common axis.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=swDataDefProps

*Class* **PPortPrototype**

*Class* **ParameterAccess**

Prototype.

*Class* **ParameterDataPrototype**

*Referrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Class* **PortElementToCommunicationResourceMapping**

*Package* M2::AUTOSARTemplates::SystemTemplate

**Tags:**atp.Status=draft

provided Interface

accessed Parameter

swDataDef Props

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-176-3"></span>*MultilanguageReferrable*, *[PortPrototype](#page-178-0)*, *Referrable*

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

[PortInterface](#page-177-0) 0..1 tref The interface that this port provides.

<span id="page-176-0"></span>**Table B.26: PPortPrototype**

*Note* The presence of a ParameterAccess implies that a RunnableEntity needs access to a ParameterData

AutosarParameterRef 0..1 aggr Reference to the accessed calibration parameter.

SwDataDefProps 0..1 aggr This allows denote instance and access specific

immutable by the application software layer, but mutable by measurement and calibration tools. ParameterDataPrototype is used in various contexts and the specific context gives the otherwise generic

[Memory,](#page-172-1) NvBlockDescriptor.romBlock, ParameterInterface.parameter, SwcInternalBehavior.perInstance

<span id="page-176-1"></span>**Table B.27: ParameterAccess**

*Note* A ParameterDataPrototype represents a formalized generic piece of information that is typically

*Aggregated by AtpClassifier*.atpFeature, BswInternalBehavior.perInstanceParameter, *[InternalBehavior](#page-172-0)*[.constant](#page-172-1)

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the ParameterDataPrototype **Table B.28: ParameterDataPrototype**

*Note* This meta class maps a communication resource to CP Software Clusters. In this case the kind of Port Prototype specified whether the Software Cluster has to provide or to require the resource.

<span id="page-176-2"></span>5

177 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

ParameterDataPrototype a dedicated semantics.

Parameter, SwcInternalBehavior.sharedParameter

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

*Base ARObject*, *[AbstractAccessPoint](#page-159-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

**Stereotypes:** isOfType

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *Referrable Aggregated by AtpClassifier*.atpFeature, [RunnableEntity](#page-179-0)[.parameterAccess](#page-181-2) *Attribute Type Mult. Kind Note*

**InstanceRef implemented by:**OperationInSystem

**InstanceRef implemented by:**ModeDeclarationGroup

**InstanceRef implemented by:**ParameterDataPrototype

**InstanceRef implemented by:**TriggerInSystemInstance

**InstanceRef implemented by:**VariableDataPrototypeIn

0..1 ref Communication resource for which the mapping applies.

0..1 iref ModeDeclarationGroupPrototype instance qualifying the

4

*Aggregated by* CpSoftwareClusterMappingSet.portElementToComResourceMapping, SystemMapping.portElementTo

trigger [Trigger](#page-183-3) 0..1 iref Trigger instance qualifying the communication resource.

<span id="page-177-0"></span>**Table B.29: PortElementToCommunicationResourceMapping**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

5

178 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

Ref

[VariableDataPrototype](#page-184-1) 0..1 iref VariableDataPrototype instance qualifying the

ClientServerOperation 0..1 iref ClientServerOperation instance qualifying the

communication resource **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

communication resource **Tags:**atp.Status=draft

PrototypeInSystemInstanceRef

0..1 iref ParameterDataPrototype instance qualifying the communication resource. **Tags:**atp.Status=draft

InSystemInstanceRef

**Tags:**atp.Status=draft

communication resource **Tags:**atp.Status=draft

SystemInstanceRef

InstanceRef

*Class* **PortElementToCommunicationResourceMapping** *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

ComResourceMapping

[CpSoftwareCluster](#page-167-2) [Communication](#page-167-2) [Resource](#page-167-2)

[Prototype](#page-174-1)

*Class PortInterface* (abstract)

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Subclasses* [ClientServerInterface,](#page-165-2) *DataInterface*, [ModeSwitchInterface,](#page-175-1) [TriggerInterface](#page-183-2)

[ParameterData](#page-176-1) [Prototype](#page-176-1)

[ModeDeclarationGroup](#page-174-1)

clientServer Operation

communication Resource

parameterData Prototype

variableData Prototype

mode Declaration GroupPrototype

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

• ServiceSwComponentType • EcuAbstractionSwComponentType

and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU. Otherwise the flag is

**Tags:**vh.latestBindingTime=blueprintDerivationTime

communication between an

**Stereotypes:** atpVariation

the applied service.

not set.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

serviceKind ServiceProviderEnum 0..1 attr This attribute provides further details about the nature of

<span id="page-178-0"></span>**Table B.30: PortInterface**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

**Table B.31: PortPrototype**

179 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

4

isService Boolean 0..1 attr This flag is set if the PortInterface is to be used for

*Class PortInterface* (abstract)

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

atp.Splitkey=asynchronousServerCallResultPoint.short Name, asynchronousServerCallResultPoint.variation

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataReadAccess.shortName, dataRead

PortPrototype. The result is passed back to the application by means of an argument in the function

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class* **RunnableEntity**

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

<span id="page-179-1"></span>dataRead Access

<span id="page-179-2"></span>dataReceive PointBy Argument

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Referrable*, *Referrable*

RunnableEntity Argument

AsynchronousServer CallResultPoint

*Aggregated by AtpClassifier*.atpFeature, SwcInternalBehavior.runnable *Attribute Type Mult. Kind Note*

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[ExecutableEntity](#page-170-0)*, *Identifiable*, *Multilanguage*

<span id="page-179-0"></span>Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

[VariableAccess](#page-184-0) \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

[VariableAccess](#page-184-0) \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

5

180 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

implementation.

PortPrototype.

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointBy Value is subject to variability with the purpose to support the conditional existence of sender receiver ports or the

atp.Splitkey=dataReceivePointByValue.shortName, data ReceivePointByValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

atp.Splitkey=dataSendPoint.shortName, dataSend

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataWriteAccess.shortName, dataWrite

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

atp.Splitkey=externalTriggeringPoint.ident.shortName, externalTriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalTriggeringPoint.shortName, internal

variability with the purpose to support the variant existence of internal triggering points in the

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

variant existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

<span id="page-180-1"></span>[VariableAccess](#page-184-0) \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

[VariableAccess](#page-184-0) \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

<span id="page-180-0"></span>[ExternalTriggeringPoint](#page-171-0) \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

5

181 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

implementation.

PortPrototype.

<span id="page-180-2"></span>dataSendPoint [VariableAccess](#page-184-0) \* aggr RunnableEntity has explicit write access to dataElement

*Class* **RunnableEntity**

dataReceive PointByValue

<span id="page-180-3"></span>dataWrite Access

external TriggeringPoint

internal TriggeringPoint

of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode access points in

atp.Splitkey=modeAccessPoint.ident.shortName, mode

of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode switch points in the

atp.Splitkey=modeSwitchPoint.shortName, modeSwitch

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

atp.Splitkey=parameterAccess.shortName, parameter

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=readLocalVariable.shortName, readLocal

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of server

atp.Splitkey=serverCallPoint.shortName, serverCall

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

Variable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

AccessPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

[ModeAccessPoint](#page-174-0) \* aggr The runnable has a mode access point. The aggregation

**Tags:**

[ModeSwitchPoint](#page-175-0) \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

[ParameterAccess](#page-176-0) \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

[VariableAccess](#page-184-0) \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

5

182 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-181-3"></span>serverCallPoint [ServerCallPoint](#page-182-0) \* aggr The RunnableEntity has a ServerCallPoint. The

implementation.

the implementation.

*Class* **RunnableEntity**

<span id="page-181-0"></span>modeAccess Point

<span id="page-181-1"></span>modeSwitch Point

<span id="page-181-2"></span>parameter Access

<span id="page-181-4"></span>readLocal Variable

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

associated with dataElements of the enclosing Sender

**InstanceRef implemented by:**ROperationInAtomicSwc

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

4

symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

[VariableAccess](#page-184-0) \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

*DataInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-177-0)*, *Referrable*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

InstanceRef

<span id="page-182-1"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-182-0"></span>**Table B.33: SenderReceiverInterface**

*Note* If a RunnableEntity owns a ServerCallPoint it is entitled to invoke a particular ClientServerOperation of a

5

183 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::ServerCall

specific RPortPrototype of the corresponding AtomicSwComponentType *Base ARObject*, *[AbstractAccessPoint](#page-159-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

operation ClientServerOperation 0..1 iref The operation that is called by this runnable.

<span id="page-182-3"></span>**Table B.32: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-184-1) \* aggr The data elements of this SenderReceiverInterface.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

*Class* **SenderReceiverInterface**

*Aggregated by* ARPackage.element

*Class ServerCallPoint* (abstract)

invalidation Policy

Set

metaDataItem

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *Referrable Subclasses* AsynchronousServerCallPoint, SynchronousServerCallPoint *Aggregated by AtpClassifier*.atpFeature, [RunnableEntity](#page-179-0)[.serverCallPoint](#page-181-3) *Attribute Type Mult. Kind Note*

<span id="page-182-2"></span>writtenLocal Variable

returns with an error message. It depends on the call type (synchronous or asynchronous) how this is reported.

specific mode or is raised on the transition between two

**InstanceRef implemented by:**RModeInAtomicSwc

modes raises this SwcModeSwitchEvent.

queued processing of Triggers.

(time or angle) driven external trigger.

4

<span id="page-183-1"></span>**Table B.34: ServerCallPoint**

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *Multilanguage*

activation ModeActivationKind 0..1 attr Specifies if the event is raised on entering or exiting a

mode (ordered) ModeDeclaration 0..2 iref The referenced mode or the transition between two

*Note* A trigger which is provided (i.e. released) or required (i.e. used to activate something) in the given

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

*Aggregated by AtpClassifier*.atpFeature, [BswModuleDescription](#page-160-0)[.releasedTrigger,](#page-162-2) [BswModuleDescription.](#page-160-0)[required](#page-162-1)

swImplPolicy SwImplPolicyEnum 0..1 attr This attribute, when set to value queued, allows for a

triggerPeriod MultidimensionalTime 0..1 aggr Optional definition of a period in case of a periodically

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-177-0)*, *Referrable*

**Table B.37: TriggerInterface**

184 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-183-2"></span>**Table B.36: Trigger**

**Table B.35: SwcModeSwitchEvent**

modes.

InstanceRef

timeout TimeValue 0..1 attr Time in seconds before the server call times out and

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

*Note* This event is raised when the specified mode change occurs.

*Package* M2::AUTOSARTemplates::CommonStructure::TriggerDeclaration

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Note* A trigger interface declares a number of triggers that can be sent by an trigger source.

<span id="page-183-0"></span>trigger [Trigger](#page-183-3) \* aggr The Trigger of this trigger interface.

*Attribute Type Mult. Kind Note*

[Trigger,](#page-162-1) ServiceInterface.trigger, [TriggerInterface](#page-183-2)[.trigger](#page-183-0)

*Referrable*, *RTEEvent*, *Referrable Aggregated by AtpClassifier*.atpFeature, SwcInternalBehavior.event *Attribute Type Mult. Kind Note*

*Class ServerCallPoint* (abstract)

*Class* **SwcModeSwitchEvent**

*Class* **Trigger**

<span id="page-183-3"></span>context.

*Class* **TriggerInterface**

*Aggregated by* ARPackage.element

*Referrable*

*Class* **VariableAccess**

accessed Variable

<span id="page-184-0"></span>Prototype.

[LocalVariable](#page-182-2)

<span id="page-184-2"></span>scope VariableAccessScope Enum

*Class* **VariableDataPrototype**

*Referrable*, *Referrable*

RunnableVariable

*Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements *Note* The presence of a VariableAccess implies that a RunnableEntity needs access to a VariableData

The kind of access is specified by the role in which the class is used. *Base ARObject*, *[AbstractAccessPoint](#page-159-1)*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

*Aggregated by AtpClassifier*.atpFeature, *ReceiverComSpec*.replaceWith, [RunnableEntity](#page-179-0)[.dataReadAccess,](#page-179-1) [Runnable](#page-179-0)

AutosarVariableRef 0..1 aggr This denotes the accessed variable.

<span id="page-184-1"></span>**Table B.38: VariableAccess**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, BswInternalBehavior.arTypedPerInstance

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table B.39: VariableDataPrototype**

185 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

gives the otherwise generic VariableDataPrototype a dedicated semantics.

the application software layer. VariableDataPrototype is used in various contexts and the specific context

Memory, [BswModuleDescription](#page-160-0)[.providedData,](#page-161-1) [BswModuleDescription](#page-160-0)[.requiredData,](#page-162-3) BulkNvData Descriptor.bulkNvBlock, *[InternalBehavior](#page-172-0)*[.staticMemory,](#page-173-0) NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-182-3)[.dataElement,](#page-182-1) ServiceInterface.event, SwcInternalBehavior.arTypedPer InstanceMemory, SwcInternalBehavior.explicitInterRunnableVariable, SwcInternalBehavior.implicitInter

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

[Entity.](#page-179-0)[dataReceivePointByArgument,](#page-179-2) [RunnableEntity.](#page-179-0)[dataReceivePointByValue,](#page-180-1) [RunnableEntity.](#page-179-0)[data](#page-180-2) [SendPoint,](#page-180-2) [RunnableEntity.](#page-179-0)[dataWriteAccess,](#page-180-3) [RunnableEntity.](#page-179-0)[readLocalVariable,](#page-181-4) [RunnableEntity](#page-179-0)[.written](#page-182-2)

0..1 attr This attribute allows for constraining the scope of the

cross the boundary of a single partition.

corresponding communication. For example, it possible to express whether the communication is intended to cross the boundary of an ECU or whether it is intended not to

<span id="page-185-0"></span>**C Referenced ECUC Configuration Parameters**

**Description** Each instance of this container describes a BswM arbitration rule. The rule either

**Description** This parameter defines for its related Rule if the Rule is an Independent rule or a

**Post-build time** –

5

186 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

evaluated to True or False.

Subordinate rule;

another Rule).

or more Action Lists.

<span id="page-185-3"></span>consists of a simple mode condition or a more complex logical expression. This container also references the action lists that shall be invoked when the rule is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

false: an Independent rule, i.e. to be evaluated each time applicable (both as standalone Rule driven by its own BswMModeRequestSource and when referenced by

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

true: a Subordinated rule, to be evaluated ONLY as a result of being referenced in one

VARIANT-POST-BUILD

<span id="page-185-1"></span>**C.1 BswM**

<span id="page-185-2"></span>**C.1.1 BswMRule**

**SWS Item [ECUC\_BswM\_00806]**

**SWS Item [ECUC\_BswM\_00935] Parameter Name** BswMNestedExecutionOnly

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00888] Parameter Name** BswMRuleInitState **Parent Container** [BswMRule](#page-185-3)

**Parent Container** [BswMRule](#page-185-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** BswMRule **Parent Container** BswMArbitration

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

executed when the result of a rule evaluation have changed since the last evaluation. This parameter defines the "previous evaluation result" of a rule to be used after

If this parameter is set to BSWM\_UNDEFINED, the evaluation result is always treated

If this parameter is set to BSWM\_TRUE, the evaluation result is treated as changed if

If this parameter is set to BSWM\_FALSE, the evaluation result is treated as changed if

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

4 **Description** This parameter is a part of the reset/initialization behavior of BswM. Action lists are

as changed at the first evaluation of the rule after initialization.

initialization of the BswM.

the rule is evaluated to false.

the rule is evaluated to true.

BSWM\_FALSE – BSWM\_TRUE –

BSWM\_UNDEFINED –

**Post-build time** –

**Description** This is a reference to the logical expression that is evaluated for each rule.

**Post-build time** –

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Description** This is a reference to the action list that shall be executed when the rule is evaluated to

5

187 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-185-3)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-185-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_BswM\_00818] Parameter Name** BswMRuleFalseActionList

**Type** Reference to [BswMActionList](#page-190-1)

**SWS Item [ECUC\_BswM\_00819] Parameter Name** BswMRuleExpressionRef

**Type** Reference to [BswMLogicalExpression](#page-187-1)

False

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

4

**Description** This is a reference to the action list that shall be executed when the rule is evaluated to

**Description** This container describes the logical expressions that can be used for the mode

**Link time** –

**Post-build time** –

**Description** This parameter specifies the logical operator to be used in the logical expression. If the

5

188 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

expressions is not defined.

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-185-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-187-0"></span>**C.1.2 BswMLogicalExpression**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_BswM\_00808] Container Name** BswMLogicalExpression **Parent Container** BswMArbitration

**SWS Item [ECUC\_BswM\_00814] Parameter Name** BswMLogicalOperator **Parent Container** [BswMLogicalExpression](#page-187-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_BswM\_00817] Parameter Name** BswMRuleTrueActionList

**Type** Reference to [BswMActionList](#page-190-1)

True

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-187-1"></span>arbitration. The logical expressions are built of a set of arguments and a logical operator. Each argument can either be a mode condition or a sub-expression to allow definition of more complex logical expressions. There may be an unlimited number of arguments in each logical expression. Note that the order of evaluation of the

**Pre-compile time** X VARIANT-PRE-COMPILE,

logical operator is set to something other than BSWM\_NOT, and the expression only

consists of a single condition, then this parameter will have no effect.

VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

BSWM\_AND – BSWM\_NAND – BSWM\_NOT – BSWM\_OR –

BSWM\_XOR –

**Post-build time** –

**Post-build time** –

**Description** This is a choice reference either to a mode condition or a sub-expression.

**Type** Choice reference to [ [BswMLogicalExpression,](#page-187-1) BswMModeCondition ]

**Post-build time** –

**Post-build time** –

189 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

In case the BswMLogicalExpression.BswMLogicalOperator equals BSWM\_NAND only two operands are supported. In case the BswMLogicalExpression.BswMLogical

Operator equals BSWM\_NOT only one operand is supported.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_BswM\_00820] Parameter Name** BswMArgumentRef **Parent Container** [BswMLogicalExpression](#page-187-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-POST-BUILD

M for the corresponding mode request after initialization. The initial mode value is defined by configuring either BswMBsw ModeInitValue or BswMCompuScaleModeValue. This container

or state/mode indication. The requester of a mode can be both SW-C:s and other BSW Modules, such as the bus specific State

<span id="page-189-1"></span>requests or indicate modes from/to the BswM. These interfaces are implemented as ports or as ordinary C-functions based upon if the request is made by an SW-C or a BSW module. There are different types of mode requests: 1. Mode requests from the SW-C:s 2. Mode Requests from other BSW modules such as the DCM. 3. State/mode indications from the RTE or other BSW modules such as the bus specific State

immediately when a mode request is received or if it shall be deferred to the processing

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Note that the BswM treats all request and indications in the exact same way.

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-189-0"></span>**C.1.3 BswMModeRequestPort**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_BswM\_00805] Container Name** BswMModeRequestPort **Parent Container** BswMArbitration

**SWS Item [ECUC\_BswM\_00822] Parameter Name** BswMRequestProcessing **Parent Container** [BswMModeRequestPort](#page-189-1)

**Type** EcucEnumerationParamDef

**Range** BSWM\_DEFERRED –

**Container Name Multiplicity Scope / Dependency**

Managers.

**Description** Each instance of this container defines a mode request interface that is used to

**Link time** –

**Post-build time** –

**Description** This parameter defines if the processing of the mode arbitration shall be done

BSWM\_IMMEDIATE –

**Post-build time** –

BswMModeInitValue 0..1 This container defines the initial mode value that is used by Bsw

is optional. BswMModeRequestSource 1 This choice container specifies the source of the mode request

Managers.

190 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

of the main function of BswM.

<span id="page-190-0"></span>**C.1.4 BswMActionList**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_BswM\_00809] Container Name** BswMActionList **Parent Container** BswMModeControl

**SWS Item [ECUC\_BswM\_00894] Parameter Name** BswMActionListExecution

**Type** EcucEnumerationParamDef

**Parent Container** [BswMActionList](#page-190-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01076] Parameter Name** BswMActionListPriority **Parent Container** [BswMActionList](#page-190-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Description** Each instance of this container defines an action list that is invoked based on the BswM

**Description** This parameter controls if the corresponding action list shall be executed every time the

**Post-build time** –

**Post-build time** –

191 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

**Description** This controls the order of execution, in the case when multiple action lists are executed

Zero (0) is lowest priority, and 255 is highest priority.

action list can also include other action lists.

<span id="page-190-1"></span>Rules. An action list contains a list of numbered action items to be processed. An

rule is evaluated or only when the result of the evaluation changes. This parameter does not have an effect when this action list is executed within another action list.

BSWM\_CONDITION Action list shall be executed every time the rule is evaluated.

BSWM\_TRIGGER Action list shall be executed every time the result

during a single mode control cycle. Highest priority action list will be executed first.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

of the evaluation changes.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Included Containers**

<span id="page-191-0"></span>**C.1.5 BswMAction**

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_BswM\_00810]**

**Container Name** BswMAction **Parent Container** BswMModeControl

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-191-1"></span>**C.1.6 BswMSwitchPort**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_BswM\_00950] Container Name** BswMSwitchPort **Parent Container** BswMModeControl

**Included Containers**

BswMActionListItem 1..\* This container defines an item in an action list.

**Description** Each container of this type defines an action. These actions can be part of one or

**Link time** –

**Post-build time** –

BswMAvailableActions 1 Choice container including the available actions to be used in the action lists.

**Description** Represents an output mode-switch port to be generated by the BswM. If BswMMode

ModemanagementGuide)..

**Link time** –

**Post-build time** –

192 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

<span id="page-191-3"></span>SwitchInterfaceRef is configured then a PPortPrototype is generated in the SWCD. If BswMSchMModeDeclarationGroupRef is configured then a ModeDeclarationGroup Prototype is generated in the ProvidedModeGroups of the BSWMD. If both BswMMode SwitchInterfaceRef and BswMSchMModeDeclarationGroupRef are configured then an SwcBswSynchronizedModeGroupPrototype is also generated in the BSWMD (see

Chapter 6.11 of the BSW Module Description Template SWS and EXP

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-191-2"></span>several action lists.

**Container Name Multiplicity Scope / Dependency**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_BswM\_00951] Parameter Name** BswMModeSwitchInterfaceRef

Prototype.

**Type** Foreign reference to MODE-SWITCH-INTERFACE

**Description** Reference to the ModeSwitchInterface from which the BswM will generate a PPort

**Post-build time** –

**Description** Reference to the ModeDeclarationGroup from which the BswM will generate a Mode

**Post-build time** –

193 of 193 Document ID 975: AUTOSAR\_EXP\_CPSwClusterDesignAndIntegrationGuideline

DeclarationGroupPrototype.

**Type** Foreign reference to MODE-DECLARATION-GROUP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMSwitchPort](#page-191-3)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01031]**

**Parent Container** [BswMSwitchPort](#page-191-3)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Parameter Name** BswMSchMModeDeclarationGroupRef

**Value Configuration Class**