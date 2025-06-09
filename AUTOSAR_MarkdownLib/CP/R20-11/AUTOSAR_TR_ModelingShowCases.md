**Document Title** Modeling Show Cases Report

**Document Change History**

No content changes

Requirement

Editorial Changes

Editorial Changes

Initial Release

1 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Final to published

• Add Show case Structured

• Changed Document Status from

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 789

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction](#page-5-0) 6

[2 Overview](#page-6-0) 7

[3 Measurement and Calibration](#page-7-0) 8

[3.1 Introductory Show Case](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.1.1 Physical System](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.1.1.1 Components Overview](#page-9-0) . . . . . . . . . . . . . . . . . 10 [3.1.1.2 The Environment](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [3.1.1.3 The Plant](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.1.1.4 The Controller](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [3.1.2 AUTOSAR Modeling](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15 [3.1.3 RTE Generation, Measurement and Calibration](#page-15-0) . . . . . . . . 16 [3.1.3.1 FlatMap](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.1.3.2 ECU Documentation, Measurement and Calibration](#page-16-1) 17 [3.1.4 A2L File](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.1.5 Implementation in C](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [3.1.6 A walk with T\\_Plant through the Show Case](#page-21-0) . . . . . . . . . 22 [3.1.6.1 Physical System](#page-21-1) . . . . . . . . . . . . . . . . . . . . 22 [3.1.6.2 AUTOSAR Modeling](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [3.1.6.3 System](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.1.6.4 ECU Configuration](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [3.1.6.5 RTE Generation](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [3.1.6.6 Implementation in C](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [3.1.6.7 A2L File](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [3.1.6.8 Measurement and Calibration Tool](#page-42-0) . . . . . . . . . . 43 [3.1.7 Show cases in the Example](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [3.1.7.1 CompositionSwComponentTypes](#page-43-1) . . . . . . . . . . . 44 [3.1.7.2 ParameterSwComponentTypes](#page-44-0) . . . . . . . . . . . . 45 [3.1.7.3 ApplicationSwComponentTypes](#page-45-0) . . . . . . . . . . . . 46 [3.1.7.4 ParameterInterfaces](#page-51-0) . . . . . . . . . . . . . . . . . . 52 [3.1.7.5 SenderReceiverInterfaces](#page-54-0) . . . . . . . . . . . . . . . 55 [3.1.7.6 ApplicationDataTypes, Category VALUE](#page-55-0) . . . . . . . 56 [3.1.7.7 Units](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [3.1.7.8 PhysicalDimensions](#page-61-0) . . . . . . . . . . . . . . . . . . 62 [3.1.7.9 SwAddrMethods](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65

[3.2 Advanced Show Case](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [3.2.1 General Objectives of the Model Structure](#page-65-1) . . . . . . . . . . 66 [3.2.1.1 The Ecu Description](#page-65-2) . . . . . . . . . . . . . . . . . . 66 [3.2.1.2 The Ecu Extract](#page-65-3) . . . . . . . . . . . . . . . . . . . . . 66 [3.2.1.3 Data Types and Data Objects](#page-66-0) . . . . . . . . . . . . . 67 [3.2.1.4 Axis, Curves and Maps](#page-67-0) . . . . . . . . . . . . . . . . 68 [3.2.1.5 Axis, Curves and Maps on ApplicationDataType level](#page-67-1) 68

3 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[3.2.1.6 Axis, Curves and Maps on DataPrototype and](#page-69-0)

[4 Structured Requirements](#page-111-0) 112

[A Mentioned Class Tables](#page-119-0) 120

4 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[4.1 Introductory Show Case](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [4.1.1 Additional information \(M1 parameter\)](#page-111-2) . . . . . . . . . . . . . 112 [4.1.2 Specification items as requirements](#page-114-0) . . . . . . . . . . . . . . 115 [4.1.3 Diagnostic requirements](#page-115-0) . . . . . . . . . . . . . . . . . . . . 116 [4.1.4 Decomposition of requirements](#page-116-0) . . . . . . . . . . . . . . . . . 117

[3.2.1.7 Arrays of Maps and Axes](#page-74-0) . . . . . . . . . . . . . . . 75 [3.2.1.8 Measurement of Modes](#page-75-0) . . . . . . . . . . . . . . . . 76 [3.2.2 Show cases in the Example](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [3.2.2.1 CompositionSwComponentTypes](#page-77-1) . . . . . . . . . . . 78 [3.2.2.2 ParameterSwComponentTypes](#page-83-0) . . . . . . . . . . . . 84 [3.2.2.3 ApplicationSwComponentTypes](#page-85-0) . . . . . . . . . . . . 86 [3.2.2.4 ParameterInterfaces](#page-88-0) . . . . . . . . . . . . . . . . . . 89 [3.2.2.5 ModeSwitchInterfaces](#page-91-0) . . . . . . . . . . . . . . . . . 92 [3.2.2.6 SenderReceiverInterfaces](#page-92-0) . . . . . . . . . . . . . . . 93 [3.2.2.7 ApplicationDataTypes, Category BOOLEAN](#page-94-0) . . . . . 95 [3.2.2.8 ApplicationDataTypes, Category VALUE](#page-95-0) . . . . . . . 96 [3.2.2.9 ApplicationDataTypes, Category COM\\_AXIS](#page-99-0) . . . . 100 [3.2.2.10 ApplicationDataTypes, Category CURVE](#page-100-0) . . . . . . . 101 [3.2.2.11 ApplicationDataTypes, Category MAP](#page-101-0) . . . . . . . . 102 [3.2.2.12 ApplicationArrayDataTypes](#page-102-0) . . . . . . . . . . . . . . 103 [3.2.2.13 ApplicationRecordDataTypes](#page-103-0) . . . . . . . . . . . . . 104 [3.2.2.14 ModeDeclarationGroups](#page-104-0) . . . . . . . . . . . . . . . . 105 [3.2.2.15 Units](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [3.2.2.16 PhysicalDimensions](#page-107-0) . . . . . . . . . . . . . . . . . . 108 [3.2.2.17 SwAddrMethods](#page-109-0) . . . . . . . . . . . . . . . . . . . . 110

[SwComponentPrototype level](#page-69-0) . . . . . . . . . . . . . 70

**References**

<span id="page-4-0"></span>[1] Methodology

AUTOSAR\_TR\_Methodology

<span id="page-4-1"></span>[2] Modeling Show Cases Examples

<span id="page-4-2"></span>[3] Software Component Template

<span id="page-4-4"></span>[5] Specification of Platform Types

AUTOSAR\_SWS\_PlatformTypes

AUTOSAR\_TPS\_SystemTemplate

<span id="page-4-3"></span>[4] Standardization Template

<span id="page-4-5"></span>[6] System Template

AUTOSAR\_EXP\_ModelingShowCases

AUTOSAR\_TPS\_SoftwareComponentTemplate

5 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

AUTOSAR\_TPS\_StandardizationTemplate

The objective of this report is the illustration and execution of AUTOSAR modeling and

Each show case focuses on a few specific topics and gives an overview of their basic usage and their application in the field. Where appropriate, the show cases are based

• explanatory background on the functional use case for which the specific part of

• explanation of the processing results of these AUTOSAR models (e.g. C code,

• snippets of the full-blown examples. The complete examples are provided in the

6 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

• illustration of the AUTOSAR model content in form of interlinked tables

archive AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-4-1).

the AUTOSAR methodology (see [\[1\]](#page-4-0)) for selected show cases.

on real world applications of the AUTOSAR standard.

the AUTOSAR modeling is applied.

<span id="page-5-0"></span>**1 Introduction**

A2L files, ...)

It contains

The report is organized in chapters according to the main focus of the contained show cases. Each chapter contains a topic specific overview and at least one show case. Each chapter is self contained and understandable without reading any other chapter.

The technical report on the AUTOSAR Methodology [\[1\]](#page-4-0) deserves a special mentioning

In the first version of the technical report, the show cases are targeting the topic of measurement and calibration, involving the creation of A2L files based on AUTOSAR models. For these show cases, also the specification of the SoftwareComponent-

This updated version is extended by an additional show case targeting the topic of Structured Requirements. For these show cases, also the specification of the Stan-

7 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

as accompanying document for going through the show cases.

dardizationTemplate [\[4\]](#page-4-3) is a good accompanying document.

Template [\[3\]](#page-4-2) is a good accompanying document.

<span id="page-6-0"></span>**2 Overview**

<span id="page-7-0"></span>**3 Measurement and Calibration**

(or "characteristics") during the run-time of the ECU.

sor)

troller)

a MC system.

MAPs

• Validation of ECU functions

• Tracking of development errors

calibrated later on in their development.

<span id="page-7-2"></span><sup>2</sup>MAPs are similar to CURVEs but three dimensional

Measurements and Calibration (short: MC) is a major step in the development of electronic control units (ECUs). Measurement and Calibration systems (MC systems), involving software tools (MC tools) as well as the hardware to access an ECU (not in focus here), enable the developer to measure variables and to adapt calibration parameters

For instance, the following tasks are regularly done by "Measurement and Calibration"

• Adaptation to real hardware (e.g. inserting the electrical characteristics of a sen-

• Calibration of controllers (e.g. adjusting the parameters of a closed loop con-

The "Introductory Show Case" (see [3.1\)](#page-8-0), illustrates all basic artifacts on the way from a physical system that is to be controlled by an ECU until measuring and calibrating with

However, those advanced topics, their modeling in AUTOSAR as well as their transfer to a MC tool, is of particular interest: they are regularly needed and used the field. Therefore, the "Advanced Show Case" in chapter [3.2](#page-65-0) especially highlights these topics. This show case is directly derived from the real world modeling and structuring approach of a major Tier 1 in the powertrain domain. So it also illustrates "good practices" in the field for designing AUTOSAR systems which are to be measured and

<span id="page-7-1"></span><sup>1</sup>CURVEs are two dimensional functions defined via axis points and the corresponding function values.

8 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Interpolation or extrapolation is used to calculate function values that are not directly defined.

As didactic simplification only a few data types were used, e.g. neither CURVEs

[2](#page-7-2) were chosen, nor any [ApplicationCompositeDataType](#page-122-0).

• Tuning of ECU internal environment models (e.g. for "virtual sensors")

• Collecting data for automated optimization of parameters

AUTOSAR CP R20-11

[1](#page-7-1) nor

<span id="page-8-0"></span>**3.1 Introductory Show Case**

files are still comprehensible.

<span id="page-8-1"></span>**3.1.1 Physical System**

measure TP lant.

As introduction to measurement and calibration with AUTOSAR a simple, artificial closed-loop control system was chosen. This allows interesting feedback of the system when using a MC tool. At the same time, the model, the source code and generated

A drawback is, that not all typical "real world" data types are featured, for instance.

This section contains a description of the physical system setup. It can safely be

<span id="page-8-2"></span>**Figure 3.1: Physical Overview**

Figure [3.1](#page-8-2) shows the major physical values and entities of our system. The control task is the following: The plant is a sensor in an airstream that requires heating. The temperature TP lant is to be controlled by the ECU. However, there is no direct way to

• TP lant depends on the temperature of the environment TEnv, i.e. the temperature

9 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

For the estimation of TP lant the following properties of the system are used:

of the air stream. TEnv can be measured directly.

Such topics are covered in the "Advanced Show Case", chapter [3.2.](#page-65-0)

skipped, if only the AUTOSAR modeling itself is of interest to the reader.

• TP lant depends on the current IController which is output by the ECU and controlled

• The plant itself acts as a thermal energy storage. So TP lant also depends on the

• All other influences on TP lant are considered to be insignificant. So they can safely

An estimation of TP lant can be calculated by a plant model, which uses TEnv and

**Figure 3.2: Component Overview**

For this show case, the interaction with a real physical environment is completely left out, i.e. there is no Heating Power Output component and the profile of TEnv is randomly generated inside the component Environment. This cuts off a lot of complexity from the example, and allows to run the software system on a PC without

For completeness: The plant model is calculated inside the component Plant and the

As typical for ECUs the calculations happen in a time-discrete manner, i.e. the calculations in the components are executed periodically at discrete in time steps. In the following, the index n ∈ {1, 2, ...} denotes the current time step. The previous time step is denoted by the index n − 1. The index 0 denotes the initialization value. This also

Furthermore ∆t denotes the time in seconds, that elapsed between the calculation of the previous time step and the current time step. In case of time step 1, ∆t denotes the time that elapsed between initialization of the system and time step 1. For setting

10 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

means that time step 1 is the first, that is actually calculated by the ECU.

by the controller and therefore known.

be ignored for this control task.

<span id="page-9-0"></span>**3.1.1.1 Components Overview**

complex environment simulations.

controller inside the component Controller.

heat quantity that is currently stored within the plant.

IController as inputs and has the stored heat quantity as internal state.

the actual value of ∆t the frequency bandwidth of the physical properties in the system has to be taken into account. Decreasing the value of ∆t usually increases the quality of the sampling of physical signals up to a certain point where the costs of further decreasing the value of ∆t outweighs the benefit gained in terms of signal quality.

**Figure 3.3: Environment**

The modeling and implementation of the environment is not in the focus of this show

The generated profile is a random walk limited by an upper and a lower boundary, with

Assuming rand<sup>n</sup> [-] ∈ {−1, 0, 1} and n ∈ {1, 2, 3, ...} then T env<sup>n</sup> is characterized by this

◦

TLowLimit < T env<sup>n</sup> < THighLimit

If T env<sup>n</sup> would be outside one of the boundaries, it is set to the value of that boundary.

11 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

to see the controller and the plant model "in action" during run-time of the system.

and TStepSize [K], for the change of the temperature during one time step.

◦C] = −273.15 [◦C]):

C] = T envn−<sup>1</sup> [

◦C] is generated (pseudo) randomly. This is done in order

◦C] and THighLimit [

C] + TStepSize [K] · rand<sup>n</sup> [-]

<span id="page-10-0"></span>**3.1.1.2 The Environment**

case. The temperature T envn[

saturation at these boundaries.

equation (with T env<sup>0</sup> [

The random walk is configurable via TLowLimit [

T env<sup>n</sup> [

◦

if and only if T env<sup>n</sup> would be inside the boundaries, i.e.

AUTOSAR CP R20-11

◦C], for the boundaries,

K

mA s ]. Of course, the plant can only be heated

· ∆t[s]

J mA s <sup>i</sup>

**Figure 3.4: Plant**

The plant is an electrically heated mass that is exposed to the air flow in the environment. The heat quantity Qplant that is stored inside the plant is considered to always be directly proportional to the temperature T with constant proportionality factor. Neither the mass of the plant, nor the specific heat capacity changes during the run-time

inside the Plant component, we are always using [K] as unit for temperatures, so the

Qplant<sup>n</sup> [J] = T<sup>n</sup> [K] · 1

<sup>T</sup><sup>n</sup> [K] = Qplant<sup>n</sup> [J]

This also means, that Qplant<sup>n</sup> [J] = 0 [J] corresponds T<sup>n</sup> [K] = 0 [K], i.e. absolute zero.

In each time step, there are two heat flows: One from the electrical heater to the plant and one from the plant to the environment. A negative heat flow means that heat energy is flowing away from the plant. Respectively, a positive heat flow means that

The heat flow Qheater<sup>n</sup> [J] from the electrical heater to the plant in one time step is considered to be proportional to the current I<sup>n</sup> [mA] through the plant during this time

J

up by the electrical heater, i.e. a "negative" current I<sup>n</sup> would not cool down the plant,

The cool down of the plant can only happen via the second heat flow, i.e. the heat flow Qenv<sup>n</sup> [J] from the plant to the environment. The flow in one time step is considered

12 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Qheater<sup>n</sup> [J] = | I<sup>n</sup> | [mA] · hHeater <sup>h</sup>

1 h J K i

◦C] only happens at the interface of the component.

h J K i

For simplicity, this proportionality factor is considered to be 1 [ <sup>J</sup>

<span id="page-11-0"></span>**3.1.1.3 The Plant**

of our system.

conversion from and to [

With this, we have the following:

So Qplant<sup>n</sup> [J] ≥ 0 [J] shall always be true.

step. The proportionality factor is hHeater [

but causes the same heat up as −In. So we have

heat energy is stored in the plant.

AUTOSAR CP R20-11

]. For the calculations

to be proportional to the difference between the temperature of the plant (calculated from the stored heat quantity during the last time step) and the temperature of the environment (received in this time step, but actually "measured" during the last time

> J K

The heat quantity that was stored in the plant in last time step Qplantn−<sup>1</sup> is now modified by these two heat flows. This results in the stored heat quantity in the current time

Qplant<sup>n</sup> [J] = Qplantn−<sup>1</sup> [J] + Qheater<sup>n</sup> [J] + Qenv<sup>n</sup> [J]

**Figure 3.5: Controller**

For the closed loop control an I controller (by and large) was chosen for component Controller. This means that the amplification of the input signal is proportional to the integral of the errors, i.e. the deviation between measured variable and setpoint. Because the controller cannot actively cool down the temperature of the plant, the

The error during the current time step is the difference between TSetPoint [K] and the

e<sup>n</sup> [K] = TSetPoint [K] − T<sup>n</sup> [K]

The integral part of the controller is calculated via summing up all errors from the

eSum<sup>n</sup> [Ks] = eSumn−<sup>1</sup> [Ks] + e<sup>n</sup> [K] · ∆t

A further design decision for the controller was, to limit the integral and to saturate at the limits. This has the benefit that it limits the current I<sup>n</sup> that is output by the controller.

13 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Furthermore, it enables the controller to react faster after long deviations.

Qenv<sup>n</sup> [J] = (T env<sup>n</sup> [K] − Tn−<sup>1</sup> [K]) · hEnv <sup>h</sup>

], we have:

J K i

· ∆t[s]

◦C] at the interface of the compo-

step). With the proportionality factor hEnv [

step. With Qplant0[J] = 0[J], we have

<span id="page-12-0"></span>**3.1.1.4 The Controller**

output I<sup>n</sup> >= 0 for all n.

measured variable T<sup>n</sup> [K]:

Again, all temperatures are converted to and from [

previous steps. With eSum<sup>n</sup> [Ks] = 0 [Ks] we have:

nent. All internal calculation are done in [K].

h mA Ks i

The lower limit is 0 [Ks]. So if eSum<sup>n</sup> would fall below zero in time step n, we set eSumn[Ks] = 0 [Ks]. The upper limit is LMaxESum [Ks]. If eSum<sup>n</sup> would exceed LMaxESum

I<sup>n</sup> [mA] = eSum<sup>n</sup> [Ks] · k

0 [mA] ≤ I<sup>n</sup> [mA] ≤ LMaxESum [Ks] · k

14 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

h mA Ks i

> h mA Ks i

in time step n we set eSumn[Ks] = LMaxESum [Ks].

current I<sup>n</sup> [mA], i.e. the output of the controller:

So the limitations of the eSum<sup>n</sup> guarantee, that

The integral state eSum<sup>n</sup> of the controller is then amplified by k

AUTOSAR CP R20-11

to calculate the

<span id="page-14-0"></span>**3.1.2 AUTOSAR Modeling**

[cationSwComponentType](#page-123-0)s.

• [Environment](#page-49-0)

• [Controller](#page-45-1)

• [Plant](#page-47-0)

AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-4-1).

This section gives a brief overview of the AUTOSAR modeling. More insight can be gained by browsing through the hyper-linked tables in section [3.1.7.](#page-43-0) These tables are generated from the AUTOSAR model of this show case. If this is still not sufficient, the complete model is available in .arxml format in

**Figure 3.6: Example [Composition](#page-43-2)**

In this show case the components specified in section [3.1.1.1](#page-9-0) are modeled as [Appli-](#page-123-0)

To keep the example simple, no [SwcImplementation](#page-165-0)s were modeled. For some tasks, like generation of a MemMap for an embedded controller, this would be needed.

The in- and outputs of the [ApplicationSwComponentType](#page-123-0)s are modeled as [SenderReceiverInterface](#page-155-0). The internal state is realized as [implicitInter-](#page-167-0)[RunnableVariable](#page-167-0)s. Besides the illustrative aspect, the rationale for this design decision was that the internal state is likely to be used by more than one runnable in [ApplicationSwComponentType](#page-123-0)s (at least "outside" of an introductory show case).

15 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

For variables that should just be available for measurement in a MC tool, [arTyped-](#page-166-0)[PerInstanceMemory](#page-166-0)s are used. For this use case, no synchronization of access to the variable needs to be implemented, so the way with the least overhead was chosen.

All parameters in the specification of the components were put in a fourth [SwCompo-](#page-160-0)

A distinct [ParameterInterface](#page-145-0) was defined for the parameters of each of the three [ApplicationSwComponentType](#page-123-0)s. The respective [PPortPrototype](#page-144-0)s of the [Pa](#page-146-0)[rameterSwComponentType](#page-146-0) hold the [initValue](#page-145-1) for each [ParameterDataProto](#page-145-2)[type](#page-145-2) in the [PortPrototype](#page-148-0)s. Each [value](#page-144-1) is specified in a [ValueSpecification](#page-173-0)

The component types are instantiated in the [CompositionSwComponentType](#page-125-0) "[Com-](#page-43-2)

This [Composition](#page-43-2) is the type of the [rootSoftwareComposition](#page-171-0) of the ECU\_Extract. This also implies that all [SwComponentPrototype](#page-160-1)s of [Composi-](#page-43-2)

The McSupport file is an interface between the RTE generator and the A2L generator. A RTE generator provides a [McDataInstance](#page-140-0) for each calibrateable or measurable object. From logical view the generation of McSupport could be seen in two steps:

1. Provide unique names for all parameters, measurements, component prototypes which are instantiated one or multiple times. This is done by the used AUTOSAR

2. Generate the McSupport itself. This is usually done by the RTE generator. A2L supports only one global namespace, while AUTOSAR defines own namespaces within each [ARPackage](#page-119-1). This means, that on the one hand unique names are needed for all objects which are to be accessible during measurement and calibration (parameters, measurements, component prototypes). But on the other hand, unique names are needed for all other things that will appear in A2L, e.g. [CompuMethod](#page-127-0)s, [Unit](#page-172-0)s. For

AUTOSAR specifies additionally an [AliasNameSet](#page-120-0) to override names which is not

See AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-4-1) for the generated

16 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[nentType](#page-160-0), in the [ParameterSwComponentType](#page-146-0) "[Parameters](#page-44-1)".

Some information on the [FlatMap](#page-135-0) can be found in section [3.1.3.1.](#page-16-0)

<span id="page-15-0"></span>**3.1.3 RTE Generation, Measurement and Calibration**

them the RTE generator will create unique names.

Rte\_McSupportData.arxml file.

aggregated by a [ParameterProvideComSpec](#page-145-3).

[tion](#page-43-2) are mapped to one [EcuInstance](#page-131-0).

[position](#page-43-2)".

Authoring Tool.

used here.

<span id="page-16-0"></span>**3.1.3.1 FlatMap**

• [dataElement](#page-155-1)s

[VariableDataPrototype](#page-173-1)s.

In this show case, the [FlatMap](#page-135-0) gives unique names to the

The RTE-Generator uses this information for the generation of the McSupport file as

The [FlatMap](#page-135-0) consists of a [FlatInstanceDescriptor](#page-134-0) for each instance of these

The flat map for this use case can be found in

When developing an ECU one usual requirement is, that objects described in A2L can be easily found in the documentation of the ECU. This is a challenge since documentation is on the level of [SwComponentType](#page-160-0)s while A2L is defined on the level of a

• The names of [SwComponentPrototype](#page-160-1)s are potentially different to the names

• The names of [McDataInstance](#page-140-0)s are potentially different to the names of [Dat-](#page-129-0)

The challenge gets bigger, if types are instantiated multiple times. This issue needs to be solved by proper architecture, modeling conventions and clever generation of the

In this show case, this topic is only slightly touched by instantiating [TemperatureSRIF](#page-54-1) two times, for the interface transporting TEnv as well as for the interface transporting

It is demonstrated that the [FlatMap](#page-135-0) can be used to solve the issue. However, we manually crafted our [FlatMap](#page-135-0), which is usually not possible in the field. [FlatMap](#page-135-0)s are usually automatically generated by customizable, "clever", not standardized tools.

With the information in the McSupport file an A2L file is generated. However, for this generation the memory addresses for the variables and characteristics are needed. They are usually extracted from the map file that is output by the linker of the ECU

17 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

• [implicitInterRunnableVariable](#page-167-0)s

• [arTypedPerInstanceMemory](#page-166-0)s

well as for generation of the .c and .h files.

AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-4-1).

[System](#page-169-0) of [category](#page-137-0) "ECU\_EXTRACT".

of [SwComponentType](#page-160-0)s

[aPrototype](#page-129-0)s

[FlatMap](#page-135-0).

<span id="page-16-2"></span>**3.1.4 A2L File**

TP lant.

<span id="page-16-1"></span>**3.1.3.2 ECU Documentation, Measurement and Calibration**

executable. The exact process as well as the tool for the A2L file generation is not

18 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

An example A2L file is provided in AUTOSAR\_EXP\_ModelingShowCases.zip.

standardized.

<span id="page-18-0"></span>**3.1.5 Implementation in C**

<span id="page-18-1"></span>#include "Rte\_Environment.h"

 #define envRE\_START\_SEC\_CODE #include "Environment\_MemMap.h"

\*Rte\_Pim\_THighLimit()

FUNC (void, Environment\_CODE) envRE\_func (void)

 uint32 lSeed = Rte\_IrvIRead\_envRE\_Seed(); float32 lTEnv = Rte\_IrvIRead\_envRE\_TEnv(); float32 direction = (float32)(lSeed % 3) - 1.0;

if( lTEnv < lLowLimit) { lTEnv = lLowLimit; }

Rte\_IWrite\_envRE\_EnvTemperaturePPP\_T(lTEnv);

lSeed = (8253729 \* lSeed + 2396403);

lTEnv += lStepSize \* direction;

if( lTEnv > \*Rte\_Pim\_THighLimit())

 Rte\_IrvIWrite\_envRE\_Seed(lSeed); Rte\_IrvIWrite\_envRE\_TEnv(lTEnv);

 #define envRE\_STOP\_SEC\_CODE #include "Environment\_MemMap.h"

}

{

The implementation in C is a straight forward realization of the physical specification within the AUTOSAR modeling (see section [3.1.1.1](#page-9-0) and [3.1.2\)](#page-14-0). Therefore, the listings are presented without further explanation besides the comments in the source code.

A remark on the (pseudo) random numbers generated in line 22 of Environment.c (Listing [3.1\)](#page-18-1): The numbers don't have good "pseudo randomness" properties but are sufficient for this show case, nevertheless. This way of generation was only chosen, because it fits in one line of C code without introducing a dependency to a library.

**Listing 3.1: Environment.c**

/\* read parameters for simulation of the temperature profile \*/

/\* retrieve internal state \*/

/\* calc high limit with parameter, store for measurement \*/

= lLowLimit + Rte\_Prm\_EnvParamsRPP\_env\_THighLimitDistance();

/\* update state for pseudo random number generation \*/

/\* calculate environment temperature \*/

/\* saturating environment temperature at the bounds \*/

/\* Store internal state \*/

/\* write output \*/

19 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

{ lTEnv = \*Rte\_Pim\_THighLimit(); }

 float32 lLowLimit = Rte\_Prm\_EnvParamsRPP\_env\_TLowLimit(); float32 lStepSize = Rte\_Prm\_EnvParamsRPP\_env\_TStepSize();

**Listing 3.2: Plant.c**

/\* read input \*/

/\* retrieve internal state \*/

/\* read parameters \*/

/\* heat capacity of 1 assumed \*/

/\* calculate heat flows, store in PIM to make them measurable \*/

/\* update heat quantity in plant \*/

/\* limit heat quantity to absolute zero \*/

/\* heat capacity of 1 assumed \*/

/\* store internal state of plant: stored heat quantity \*/

/\* Write output of plant: temerature of plant \*/

20 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

float32 lTenv = Rte\_IRead\_plantRE\_EnvTemperatureRPP\_T();

 float32 lEFactor = Rte\_Prm\_PlantParamsRPP\_plnt\_EnvFactor(); float32 lHFactor = Rte\_Prm\_PlantParamsRPP\_plnt\_HeaterFactor();

\*Rte\_Pim\_QEnv() = (lTenv - lTPlant) \* lEFactor \* lDt;

lQPlant = lQPlant + \*Rte\_Pim\_QHeater() + \*Rte\_Pim\_QEnv();

float32 lI = Rte\_IRead\_plantRE\_CurrentRPP\_I();

float32 lQPlant = Rte\_IrvIRead\_plantRE\_QPlant();

#include "Rte\_Plant.h"

 #define plantRE\_START\_SEC\_CODE #include "Plant\_MemMap.h"

FUNC (void, Plant\_CODE) plantRE\_func (void)

float32 lDt = Rte\_Prm\_DtRPP\_Dt();

\*Rte\_Pim\_QHeater() = lI \* lHFactor \* lDt;

lQPlant = lQPlant < 0 ? 0 : lQPlant;

Rte\_IrvIWrite\_plantRE\_QPlant(lQPlant);

Rte\_IWrite\_plantRE\_PlantTemperaturePPP\_T(lTPlant);

lTPlant = lQPlant;

 #define plantRE\_STOP\_SEC\_CODE #include "Plant\_MemMap.h"

float32 lTPlant = lQPlant;

}

{

**Listing 3.3: Controller.c**

 /\* read input, define output variable \*/ float32 lT = Rte\_IRead\_ControllerRE\_TemperatureRPP\_T();

/\* retrieve internal state: Sum of errors until last time step \*/

/\* read parameters \*/

float32 lSetPoint = Rte\_Prm\_ControllerParamsRPP\_ctrl\_SetPoint();

float32 lMaxESum = Rte\_Prm\_ControllerParamsRPP\_ctrl\_MaxESum();

/\* store current error in PIM to make it measurable \*/

/\* update eSum \*/

/\* limit eSum \*/

/\* Controller equation: Calculation of manipulated variable \*/

/\* Store internal state \*/

/\* Write output of controller \*/

21 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

float32 lK = Rte\_Prm\_ControllerParamsRPP\_ctrl\_K();

#include "Rte\_Controller.h"

 #define ControllerRE\_START\_SEC\_CODE #include "Controller\_MemMap.h"

FUNC (void, Controller\_CODE) controllerRE\_func (void)

float32 lESum = Rte\_IrvIRead\_ControllerRE\_ESum();

float32 lDt = Rte\_Prm\_DtRPP\_Dt();

 if(lESum > lMaxESum) { lESum = lMaxESum; } if(lESum < 0) { lESum = 0; }

Rte\_IrvIWrite\_ControllerRE\_ESum(lESum);

Rte\_IWrite\_ControllerRE\_CurrentPPP\_I(lI);

 #define ControllerRE\_STOP\_SEC\_CODE #include "Controller\_MemMap.h"

\*Rte\_Pim\_E() = lSetPoint - lT;

lESum += \*Rte\_Pim\_E() \* lDt;

lI = lESum \* lK;

}

{

float32 lI;

<span id="page-21-0"></span>**3.1.6 A walk with T\_Plant through the Show Case**

dencies between all artifacts.

<span id="page-21-1"></span>**3.1.6.1 Physical System**

**3.1.6.1.1 Components**

This section revisits the complete show case, but focuses on one physical value: TP lant. It visits all artifacts and highlights all places that relate to TP lant to illustrate the depen-

Our journey begins at the physical system, where the value of the physical system

**Figure 3.7: Physical Overview**

It was located at the interface between two architectural components, sent by the Plant and received by the Controller. Furthermore a sequencing was introduced[3](#page-21-2)

<span id="page-21-2"></span><sup>3</sup>Please note that this sequencing is a design decision. As there is also a data flow from the Plant

22 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

i.e. in one time step the Plant is calculated before the Controller.

to the Controller one could also argue for another calculation sequence.

outside of the ECU is identified with a software value inside the ECU.

AUTOSAR CP R20-11

,

**Figure 3.8: Component Overview**

**Figure 3.9: Dependency between** QP lant **and** TP lant

**Figure 3.10: Heat flow from the Plant to the Environment**

**Figure 3.11: Calculation of the control error in the Controller**

Furthermore, calculations inside the components are done in Kelvin [K]. The conversion

This architecture, i.e. the layout of the physical system, is modeled in AUTOSAR. The functional behavior defined by the equations will be implemented in C Code later on.

23 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

TP lant is also used by the physical equations in the component Controller:

◦C] happens at the interface level.

The functional behavior is defined by the equations for the Plant

**3.1.6.1.2 Equations**

from and to [

<span id="page-22-0"></span>**3.1.6.2 AUTOSAR Modeling**

**3.1.6.2.1 Physical Dimension and Unit**

**Common [PhysicalDimension](#page-147-0) attributes [shortName](#page-150-0)** Temperature

The corresponding ARXML description is:

**<LENGTH-EXP>**0**</LENGTH-EXP> <MASS-EXP>**0**</MASS-EXP> <TIME-EXP>**0**</TIME-EXP>**

**<CURRENT-EXP>**0**</CURRENT-EXP>**

TP lant shall have the [Unit](#page-172-0) DegreeCelsius:

**[shortName](#page-150-0)** DegreeCelsius

**[physicalDimension](#page-172-4)** Temparature

The corresponding ARXML description is:

**<SHORT-NAME>**DegreeCelsius**</SHORT-NAME>**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT>**

**<DISPLAY-NAME>**◦C**</DISPLAY-NAME>**

**<SHORT-NAME>**Temperature**</SHORT-NAME>**

**<TEMPERATURE-EXP>**1**</TEMPERATURE-EXP> <MOLAR-AMOUNT-EXP>**0**</MOLAR-AMOUNT-EXP>**

**<LUMINOUS-INTENSITY-EXP>**0**</LUMINOUS-INTENSITY-EXP>**

**<PHYSICAL-DIMENSION>**

**</PHYSICAL-DIMENSION>**

**[displayName](#page-172-1)** ◦C **[offsetSiToUnit](#page-172-2)** -273.15 **[factorSiToUnit](#page-172-3)** 1.0

**Common [Unit](#page-172-0) attributes**

**<UNIT>**

<span id="page-23-0"></span>**[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 0 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 1 **[timeExp](#page-148-1)** 0

A [PhysicalDimension](#page-147-0) is defined: TP lant is a temperature.

**Table 3.1: PhysicalDimension Temparature**

**Listing 3.4: Physical Dimension of Temperature**

<span id="page-23-1"></span>**Table 3.2: Unit DegreeCelsius**

**Listing 3.5: Unit Degree Celsius**

24 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<OFFSET-SI-TO-UNIT>**-273.15**</OFFSET-SI-TO-UNIT> <PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION"**>**

The following is presented for completeness, although not directly needed for TP lant. It is possible to link more than one unit to a physical dimension. So in the model, there is

**Table 3.3: Unit Kelvin**

**Listing 3.6: Unit Kelvin**

/McInt/PhysicalDimensions/Temparature

**</PHYSICAL-DIMENSION-REF>**

**[physicalDimension](#page-172-4)** [Temperature](#page-23-0)

**<SHORT-NAME>**Kelvin**</SHORT-NAME> <DISPLAY-NAME>**K**</DISPLAY-NAME>**

**</PHYSICAL-DIMENSION-REF>**

**3.1.6.2.2 Application Data Type**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

/McInt/PhysicalDimensions/Temparature

**<PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION"**>**

A new [ApplicationDataType](#page-122-1) is defined for temperatures in degree Celsius:

25 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

also a definition for the unit Kelvin:

**[shortName](#page-150-0)** Kelvin **[displayName](#page-172-1)** K **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0

The corresponding ARXML Code is:

**Common [Unit](#page-172-0) attributes**

**</UNIT>**

**<UNIT>**

**</UNIT>**

**[compuDenominator](#page-127-3)**

−273.15 + 1 ∗ Internal 1

<span id="page-25-0"></span>**Common [ApplicationDataType](#page-122-1) attributes [shortName](#page-150-0)** Temperature\_C

**[unit](#page-165-1)** [DegreeCelsius](#page-23-1)

**[desc](#page-137-1)** Type for a temperature in [◦C]

**direction** [compuInternalToPhys](#page-127-1)

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS>**

**<COMPU-METHOD>**

**<DESC>**

**</DESC>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**Temperature\_C**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Conversion from [◦C] to [K]**</L-2>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>** /McInt/CompuMethods/Temperature\_C

**<SW-DATA-DEF-PROPS>**

**<SHORT-NAME>**Temperature\_C**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Type for a temperature in [◦C]**</L-2>**

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [compuNumerator](#page-127-2) /**

**Table 3.4: ApplicationDataType Temperature\_C**

The corresponding ARXML Code is split between the definition of the [Application-](#page-122-1)

**Listing 3.7: Datatype**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<UNIT-REF DEST=**"UNIT"**>**/McInt/Units/DegreeCelsius**</UNIT-REF>**

**Listing 3.8: Conversion**

26 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

and the [CompuMethod](#page-127-0), which is referenced by the [ApplicationDataType](#page-122-1):

- - - P hys =

**[category](#page-137-0)** VALUE

**Range**

**Conversion**

[DataType](#page-122-1):

**<DESC>**

**</DESC>**

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0)

**[category](#page-137-0)** LINEAR

**<CATEGORY>**LINEAR**</CATEGORY>**

**<COMPU-RATIONAL-COEFFS> <COMPU-NUMERATOR> <V>**-273.15**</V>**

**</COMPU-NUMERATOR> <COMPU-DENOMINATOR>**

**</COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>**

**</COMPU-INTERNAL-TO-PHYS>**

**<COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

**<V>**1**</V>**

**<V>**1**</V>**

**</COMPU-SCALE> </COMPU-SCALES>**

**<DATA-TYPE-MAPPING-SET>**

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

**</DATA-TYPE-MAP>**

**</DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

...

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**<IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

here:

**</COMPU-METHOD>**

sented later on.

**<DISPLAY-FORMAT>**%.1f**</DISPLAY-FORMAT>**

**<UNIT-REF DEST=**"UNIT"**>**/McInt/Units/DegreeCelsius**</UNIT-REF>**

This [ApplicationDataType](#page-122-1) is mapped to the [ImplementationDataType](#page-137-2) float32. The [DataTypeMappingSet](#page-130-0) that contains this [DataTypeMap](#page-130-1) is referenced inside the [SwcInternalBehavior](#page-166-1)s of the [ApplicationSwComponentType](#page-123-0)s pre-

**Listing 3.9: Type Mapping**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>** /AUTOSAR\_PlatformTypes/ImplementationDataTypes/float32

For completeness, also the ARXML containing the definition of float32 is inserted

**Listing 3.10: Implementation Type and Base Type**

27 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<SHORT-NAME>**DataTypeMappingSet**</SHORT-NAME>**

**</APPLICATION-DATA-TYPE-REF>**

**</IMPLEMENTATION-DATA-TYPE-REF>**

/McInt/ApplicationDataTypes/Temperature\_C

**<SHORT-NAME>**AUTOSAR\_PlatformTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME>**

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

...

...

**</AR-PACKAGE>**

**3.1.6.2.3 Port Interface**

**properties of the dataElementss**

**[shortName](#page-150-0)** T

**[swAddrMethod](#page-163-2)** [VAR](#page-28-0)

In ARXML:

...

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

**</ELEMENTS> </AR-PACKAGE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**SwBaseTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

SwBaseTypes/float32**</BASE-TYPE-REF>**

**<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>**

The [Temperature\\_C](#page-25-0) is used to define the [SenderReceiverInterface](#page-155-0) which is used to type the "transport" of a temperature in degree Celsius between [SwCompo](#page-160-0)[nentType](#page-160-0)s. Please note that in the show case, this [PortInterface](#page-148-2) is not only used

**Table 3.5: SenderReceiverInterface TemperatureSRIF**

28 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

to type the "transport" of TP lant, but also to type the "transport" of TEnv.

**[desc](#page-137-1)** Interface type for transferring temperatures in [◦C]

**Common [SenderReceiverInterface](#page-155-0) attributes [shortName](#page-150-0)** TemperatureSRIF

<span id="page-27-0"></span>**properties of [VariableDataPrototype](#page-173-1)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0)

**[type](#page-125-1)** [Temperature\\_C](#page-25-0)

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_PlatformTypes/

**Listing 3.11: Port Interface**

**<L-2 L=**"EN"**>**Interface type for transferring temperatures in [◦C]**</L-2**

**<SW-ADDR-METHOD-REF DEST=**"SW-ADDR-METHOD"**>**/McInt/SwAddrMethods/

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/McInt/ ApplicationDataTypes/Temperature\_C**</TYPE-TREF>**

<span id="page-28-0"></span>**Table 3.6: SwAddrMethod VAR**

**Listing 3.12: Software Address Method**

29 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<SENDER-RECEIVER-INTERFACE>**

**<IS-SERVICE>**false**</IS-SERVICE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**[desc](#page-137-1)** Memory section for variables

**[KeywordPolicy](#page-156-1)** [addrMethodShortName](#page-142-0)

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

VAR**</SW-ADDR-METHOD-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

For completeness, also the referenced [SwAddrMethod](#page-156-0) is described here:

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**T**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**Common [SwAddrMethod](#page-156-0) attributes [shortName](#page-150-0)** VAR

**[sectionType](#page-157-0)** [var](#page-143-0)

**[option](#page-156-3)** safetyQM

**<SHORT-NAME>**VAR**</SHORT-NAME>**

**<OPTION>**safetyQM**</OPTION>**

**<L-2 L=**"EN"**>**Memory section for variables**</L-2>**

**[memoryAllocation-](#page-156-1)**

**[sectionInitializa](#page-156-2)[tionPolicy](#page-156-2)** -

**<SW-ADDR-METHOD>**

**<DESC>**

**</DESC> <OPTIONS>**

**</OPTIONS>**

In ARXML:

**<DESC>**

**> </DESC>**

**<DATA-ELEMENTS>**

**<SHORT-NAME>**TemperatureSRIF**</SHORT-NAME>**

**</SW-ADDR-METHOD>**

TP lant.

out TP lant.

**[ ... ]**

In ARXML:

**[ ... ]**

**3.1.6.2.4 Software Components**

**[shortName](#page-150-0)** Plant

<span id="page-29-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of the [port](#page-161-0)s**

**properties of the [runnable](#page-168-0)s**

**properties of the [event](#page-166-2)s**

**<PORTS>**

**properties of [TimingEvent](#page-171-1)**

**[period](#page-171-2)** 0.1

**<P-PORT-PROTOTYPE>**

**[shortName](#page-150-0)** plant100ms **[startOnEvent](#page-149-0)** [plantRE](#page-29-1)

**<APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**Plant**</SHORT-NAME>**

<span id="page-29-1"></span>**properties of [RunnableEntity](#page-151-0) [shortName](#page-150-0)** plantRE **[symbol](#page-154-0)** plantRE\_func

**Common [ApplicationSwComponentType](#page-123-0) attributes**

**[shortName](#page-150-0)** PlantTemperaturePPP

**[providedInterface](#page-144-2)** [TemperatureSRIF](#page-27-0)

**[internalBehavior](#page-125-2)** PlantInternalBehavior

The two [ApplicationSwComponentType](#page-123-0)s [Controller](#page-31-0) and [Plant](#page-29-0) are using

In [Plant](#page-29-0) a [PPortPrototype](#page-144-0), typed by [TemperatureSRIF](#page-27-0), is defined for sending

Furthermore [dataWriteAccess](#page-153-0) is granted to the single [RunnableEntity](#page-151-0) in this [ApplicationSwComponentType](#page-123-0). You also see the [symbol](#page-154-0), i.e. the name of the implementing C function, as well as the [TimingEvent](#page-171-1) that triggers the execution of the [RunnableEntity](#page-151-0). These two are of further interest for tying together the system.

**[desc](#page-137-1)** Port for sending out the estimated temperature of the plant

**Table 3.7: ApplicationSwComponentType Plant**

**Listing 3.13: Plant**

30 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<SHORT-NAME>**PlantTemperaturePPP**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Port for sending out the estimated temperature of the

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**

/McInt/PortInterfaces/TemperatureSRIF

**<SHORT-NAME>**PlantInternalBehavior**</SHORT-NAME>**

/McInt/DataTypeMappings/DataTypeMappingSet

**<START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**

**<SHORT-NAME>**DWA\_PlantTemperature**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**

/McInt/PortInterfaces/TemperatureSRIF/T

In [Controller](#page-31-0) a [RPortPrototype](#page-149-1), typed by [TemperatureSRIF](#page-27-0), is defined for

31 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

/McInt/SwComponents/Plant/PlantTemperaturePPP

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**

/McInt/SwComponents/Plant/PlantInternalBehavior/plantRE

**<SHORT-NAME>**plant100ms**</SHORT-NAME>**

**<SHORT-NAME>**plantRE**</SHORT-NAME>**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"**>**

**<DESC>**

**</DESC>**

**<EVENTS>**

**<TIMING-EVENT>**

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

**</EVENTS>**

**<RUNNABLES>**

...

... **</PORTS>**

plant**</L-2>**

**</P-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS> <SWC-INTERNAL-BEHAVIOR>**

**</PROVIDED-INTERFACE-TREF>**

**<DATA-TYPE-MAPPING-REFS>**

**</DATA-TYPE-MAPPING-REF> </DATA-TYPE-MAPPING-REFS>**

**</START-ON-EVENT-REF> <PERIOD>**0.1**</PERIOD>**

**<DATA-WRITE-ACCESSS> <VARIABLE-ACCESS>**

> **<ACCESSED-VARIABLE> <AUTOSAR-VARIABLE-IREF>**

**</PORT-PROTOTYPE-REF>**

**</AUTOSAR-VARIABLE-IREF> </ACCESSED-VARIABLE>**

**</VARIABLE-ACCESS> </DATA-WRITE-ACCESSS>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR> </INTERNAL-BEHAVIORS>**

**</APPLICATION-SW-COMPONENT-TYPE>**

...

receiving TP lant.

**</RUNNABLES>**

**</TARGET-DATA-PROTOTYPE-REF>**

Furthermore [dataReadAccess](#page-152-0) is granted to the single [RunnableEntity](#page-151-0) in this [ApplicationSwComponentType](#page-123-0). You also see the [symbol](#page-154-0), i.e. the name of the implementing C function, as well as the [TimingEvent](#page-171-1) that triggers the execution of the [RunnableEntity](#page-151-0). These two are of further interest for tying together the system.

**Table 3.8: ApplicationSwComponentType Controller**

**Listing 3.14: Controller**

**<L-2 L=**"EN"**>**Port to receive the temperature of the plant**</L-2>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**

32 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<SHORT-NAME>**ControllerInternalBehavior**</SHORT-NAME>**

**Common [ApplicationSwComponentType](#page-123-0) attributes**

**[desc](#page-137-1)** Port to receive the temperature of the plant

**[internalBehavior](#page-125-2)** ControllerInternalBehavior

**[shortName](#page-150-0)** TemperatureRPP

**[requiredInterface](#page-149-2)** [TemperatureSRIF](#page-27-0)

**[shortName](#page-150-0)** Controller

<span id="page-31-0"></span>**properties of [RPortPrototype](#page-149-1)**

**properties of the [port](#page-161-0)s**

**properties of the [runnable](#page-168-0)s**

**properties of the [event](#page-166-2)s**

**<PORTS>**

**<DESC>**

**</DESC>**

... **</PORTS>**

**properties of [TimingEvent](#page-171-1)**

**[period](#page-171-2)** 0.1

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS> <SWC-INTERNAL-BEHAVIOR>**

**properties of [RunnableEntity](#page-151-0)**

<span id="page-31-1"></span>**[shortName](#page-150-0)** ControllerRE **[symbol](#page-154-0)** controllerRE\_func

**[shortName](#page-150-0)** controller100ms **[startOnEvent](#page-149-0)** [ControllerRE](#page-31-1)

**<APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**Controller**</SHORT-NAME>**

**</REQUIRED-INTERFACE-TREF>**

**<DATA-TYPE-MAPPING-REFS>**

**<SHORT-NAME>**TemperatureRPP**</SHORT-NAME>**

/McInt/PortInterfaces/TemperatureSRIF

**[ ... ]**

In ARXML:

**[ ... ]**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"**>** /McInt/DataTypeMappings/DataTypeMappingSet

/McInt/SwComponents/Controller/ControllerInternalBehavior/

**<SHORT-NAME>**controller100ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**

**<SHORT-NAME>**ControllerRE**</SHORT-NAME>**

**<SHORT-NAME>**DRA\_temperature**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>** /McInt/SwComponents/Controller/TemperatureRPP

/McInt/PortInterfaces/TemperatureSRIF/T

The two [ApplicationSwComponentType](#page-123-0)s are then used to type [SwComponent-](#page-160-1)[Prototype](#page-160-1)s in the [Composition](#page-33-0). The [PortPrototype](#page-148-0)s of the [SwComponent-](#page-160-1)

33 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**

**</DATA-TYPE-MAPPING-REF> </DATA-TYPE-MAPPING-REFS>**

ControllerRE **</START-ON-EVENT-REF> <PERIOD>**0.1**</PERIOD>**

**<EVENTS>**

**<TIMING-EVENT>**

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

**<DATA-READ-ACCESSS> <VARIABLE-ACCESS>**

**</VARIABLE-ACCESS> </DATA-READ-ACCESSS>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR> </INTERNAL-BEHAVIORS>**

**</APPLICATION-SW-COMPONENT-TYPE>**

...

**</RUNNABLES>**

**<ACCESSED-VARIABLE> <AUTOSAR-VARIABLE-IREF>**

**</PORT-PROTOTYPE-REF>**

**</AUTOSAR-VARIABLE-IREF> </ACCESSED-VARIABLE>**

**</TARGET-DATA-PROTOTYPE-REF>**

[Prototype](#page-160-1)s are connected by an [AssemblySwConnector](#page-124-0):

**</EVENTS>**

**<RUNNABLES>**

...

**Common [CompositionSwComponentType](#page-125-0) attributes**

**Table 3.9: CompositionSwComponentType Composition**

**Listing 3.15: Composision**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/McInt/SwComponents

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/McInt/SwComponents

ASC\_CPT\_Plant\_TemperaturePPP\_CPT\_Controller\_TemperatureRPP**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/ SwComponents/Composition/CPT\_Plant**</CONTEXT-COMPONENT-REF> <TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/McInt/SwComponents/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/

34 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/McInt/SwComponents/

SwComponents/Composition/CPT\_Controller**</CONTEXT-COMPONENT-REF>**

Plant/PlantTemperaturePPP**</TARGET-P-PORT-REF>**

Controller/TemperatureRPP**</TARGET-R-PORT-REF>**

**[shortName](#page-150-0)** Composition

<span id="page-33-0"></span>**properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CPT\_Controller **[type](#page-160-2)** [Controller](#page-31-0) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CPT\_Plant **[type](#page-160-2)** [Plant](#page-29-0)

**<COMPOSITION-SW-COMPONENT-TYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**<ASSEMBLY-SW-CONNECTOR>**

**SHORT-NAME> <PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**</CONNECTORS>**

/Plant**</TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

**<SHORT-NAME>**Composition**</SHORT-NAME>**

/Controller**</TYPE-TREF>**

**<SHORT-NAME>**CPT\_Plant**</SHORT-NAME>**

**<SHORT-NAME>**CPT\_Controller**</SHORT-NAME>**

**properties of the [component](#page-125-3)s**

**<COMPONENTS>**

**</COMPONENTS> <CONNECTORS>**

**<SHORT-NAME>**

...

...

**[ ... ]**

In ARXML:

In the ECU\_Extract, i.e. a [System](#page-169-0) with [category](#page-137-0) ECU\_EXTRACT, the [Composi](#page-33-0)[tion](#page-33-0) is used to type the [rootSoftwareComposition](#page-171-0). All [SwComponentProto](#page-160-1)[type](#page-160-1)s in [Composition](#page-33-0) are mapped to the single [EcuInstance](#page-131-0) in this show case.

**Listing 3.16: System and EcuInstance**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**

**<ECU-INSTANCE-REF DEST=**"ECU-INSTANCE"**>**/McInt/System/EcuInstance**</**

**<FLAT-MAP-REF DEST=**"FLAT-MAP"**>**/McInt/System/FlatMap**</FLAT-MAP-REF> <SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**

35 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

/McInt/System/EcuExtract/RootSwCompositionPrototype

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>** /McInt/SwComponents/Composition/CPT\_Controller

/McInt/System/EcuExtract/RootSwCompositionPrototype

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**

/McInt/SwComponents/Composition/CPT\_Plant

**<SHORT-NAME>**RootSwCompositionPrototype**</SHORT-NAME>**

/McInt/SwComponents/Composition

<span id="page-34-0"></span>**3.1.6.3 System**

**<ECU-INSTANCE>**

**</ECU-INSTANCE>**

**<MAPPINGS>**

**<SYSTEM-MAPPING>**

**<SW-MAPPINGS>**

**<SWC-TO-ECU-MAPPING>**

**<COMPONENT-IREFS> <COMPONENT-IREF>**

**</COMPONENT-IREF> <COMPONENT-IREF>**

**</COMPONENT-IREF>**

**</COMPONENT-IREFS>**

**</SWC-TO-ECU-MAPPING>**

**<ROOT-SOFTWARE-COMPOSITIONS> <ROOT-SW-COMPOSITION-PROTOTYPE>**

**</SOFTWARE-COMPOSITION-TREF> </ROOT-SW-COMPOSITION-PROTOTYPE> </ROOT-SOFTWARE-COMPOSITIONS>**

**</SW-MAPPINGS> </SYSTEM-MAPPING>**

**ECU-INSTANCE-REF>**

...

**</MAPPINGS>**

**</SYSTEM>**

**<SYSTEM>**

**<SHORT-NAME>**EcuInstance**</SHORT-NAME>**

**<SHORT-NAME>**EcuExtract**</SHORT-NAME> <CATEGORY>**ECU\_EXTRACT**</CATEGORY>**

**<SHORT-NAME>**SystemMapping**</SHORT-NAME>**

**</CONTEXT-COMPOSITION-REF>**

**</TARGET-COMPONENT-REF>**

**</CONTEXT-COMPOSITION-REF>**

**</TARGET-COMPONENT-REF>**

**<SHORT-NAME>**SwcToEcuMapping**</SHORT-NAME>**

The [FlatMap](#page-135-0) that is referenced in the ECU\_Extract, gives the name TPlant to a [dataElement](#page-155-1) (see [ecuExtractReference](#page-134-1) below). The name TPlant is later on

**Listing 3.17: FlatMap**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/ SwComponents/Composition/CPT\_Plant**</CONTEXT-ELEMENT-REF> <CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/McInt/SwComponents/

There are further things that need to be defined before the RTE and the OS can be generated. For instance, the order in which the [RTEEvent](#page-149-3)s for the [RunnableEntity](#page-151-0)s are invoked and the assignment to an OsTask. This is done via [EcucModuleCon-](#page-132-0)

**Listing 3.18: RTE Config**

**<DEFINITION-REF ...>**.../RteEventToTaskMapping**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RtePositionInTask**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RteMappedToTaskRef**</DEFINITION-REF>**

36 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<VALUE-REF ...>**.../OS/OS\_CFG/task\_100ms**</VALUE-REF>**

**<DEFINITION-REF ...>**.../RteEventRef**</DEFINITION-REF>**

[figurationValues](#page-132-0). The interesting parts of the RTE configuration are:

**<SHORT-NAME>**controller100ms**</SHORT-NAME>**

Plant/PlantTemperaturePPP**</CONTEXT-ELEMENT-REF>**

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/McInt/ System/EcuExtract/RootSwCompositionPrototype**</CONTEXT-ELEMENT-**

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/McInt/PortInterfaces/

displayed in the MC Tool.

**<INSTANCES>**

**REF>**

**<SHORT-NAME>**FlatMap**</SHORT-NAME>**

**<SHORT-NAME>**TPlant**</SHORT-NAME> <ECU-EXTRACT-REFERENCE-IREF>**

TemperatureSRIF/T**</TARGET-REF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

**<FLAT-INSTANCE-DESCRIPTOR>**

**<FLAT-MAP>**

...

...

...

**</INSTANCES> </FLAT-MAP>**

<span id="page-35-0"></span>**3.1.6.4 ECU Configuration**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**3**</VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<VALUE-REF DEST=**"TIMING-EVENT"**>**.../controller100ms**</VALUE-REF>**

**<DEFINITION-REF ...>**.../RteEventToTaskMapping**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RtePositionInTask**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RteMappedToTaskRef**</DEFINITION-REF>**

This part of the OS configuration defines the name of the OSTask, that we see later on

**Listing 3.19: OsConfig**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Os**</**

**<VALUE-REF ...>**.../OS/OS\_CFG/task\_100ms**</VALUE-REF>**

**<DEFINITION-REF ...>**.../RteEventRef**</DEFINITION-REF> <VALUE-REF DEST=**"TIMING-EVENT"**>**.../plant100ms**</VALUE-REF>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**plant100ms**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**2**</VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<SHORT-NAME>**OS**</SHORT-NAME>**

**DEFINITION-REF>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**</ECUC-CONTAINER-VALUE>**

**<ECUC-VALUE-COLLECTION>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**OS\_CFG**</SHORT-NAME>**

**<SHORT-NAME>**task\_100ms**</SHORT-NAME>**

**<SHORT-NAME>**EcucValueCollection**</SHORT-NAME>**

**<DEFINITION-REF ...>**.../OsTask**</DEFINITION-REF>**

These configurations are tied to the ECU\_Extract by an [EcucValueCollection](#page-133-0):

**Listing 3.20: EcuC Value Collection**

37 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

...

...

...

...

in the generated C code:

**<AR-PACKAGE>**

**<ELEMENTS>**

**<CONTAINERS>** ...

...

...

**<ECU-EXTRACT-REF DEST=**"SYSTEM"**>**/McInt/System/EcuExtract**</ECU-EXTRACT-**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL> <ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

examples only and may differ if different RTE generators are used.

**CONFIGURATION-VALUES-REF>**

**CONFIGURATION-VALUES-REF>**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF DEST=**"ECUC-MODULE-CONFIGURATION-VALUES"**>**/McInt/RTE/RTE\_CFG**</ECUC-MODULE-**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF DEST=**"ECUC-MODULE-CONFIGURATION-VALUES"**>**/McInt/OS/OS\_CFG**</ECUC-MODULE-**

This completes the presentation of the AUTOSAR modeling in our walk through.

In the following, some snippets of the generated RTE are presented. However, they are

Among other things, the OsTask is generated as defined in the ECU configuration

**Listing 3.21: Rte.c**

<sup>3</sup> #include "MemMap.h" /\*lint !e537 permit multiple inclusion \*/

<sup>8</sup> #include "MemMap.h" /\*lint !e537 permit multiple inclusion \*/

<sup>13</sup> Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf1.value = TPlant;

<sup>19</sup> TPlant = Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf1.value;

**Listing 3.22: Rte\_Plant.h**

38 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**REF> <ECUC-VALUES>**

**</ECUC-VALUES>**

<span id="page-37-0"></span>**3.1.6.5 RTE Generation**

above:

<sup>1</sup> ...

<sup>4</sup> ...

<sup>6</sup> ...

<sup>9</sup> ...

<sup>14</sup> ...

<sup>16</sup> ...

<sup>18</sup> ...

<sup>20</sup> ...

<sup>22</sup> ...

<sup>11</sup> { <sup>12</sup> ...

**</ECUC-VALUE-COLLECTION>**

<sup>2</sup> #define RTE\_START\_SEC\_VAR

<sup>7</sup> #define RTE\_STOP\_SEC\_VAR

<sup>10</sup> TASK(task\_100ms)

<sup>15</sup> plantRE\_func();

<sup>21</sup> } /\* task\_100ms \*/

<sup>17</sup> controllerRE\_func();

Also a MACRO to write TP lant in the Plant

<sup>5</sup> VAR(float32, RTE\_DATA) TPlant;

<sup>2</sup> #define Rte\_IRead\_plantRE\_EnvTemperatureRPP\_T() ((CONST(float32, RTE\_DATA)) Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf0.value )

**Listing 3.23: Rte\_Controller.h**

was generated. Furthermore, the McSupport file is generated as an interface between the "AUTOSAR world" and the "A2L world". As the reader can see, this is a compilation

**Listing 3.24: McSupportData**

**<L-2 L=**"EN"**>**Type for a temperature in [◦C]**</L-2>**

System/FlatMap/TPlant**</FLAT-MAP-ENTRY-REF>**

TYPE"**>**float32**</BASE-TYPE-REF>**

**<DISPLAY-FORMAT>**%.1f**</DISPLAY-FORMAT>**

**</SW-DATA-DEF-PROPS-CONDITIONAL> </SW-DATA-DEF-PROPS-VARIANTS>**

**<UNIT-REF BASE=**"Rte\_MCSD\_Units" **DEST=**"UNIT"**>** McInt\_Units\_DegreeCelsius**</UNIT-REF>**

39 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<FLAT-MAP-ENTRY-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/McInt/

**<BASE-TYPE-REF BASE=**"Rte\_MCSD\_SwBaseTypes" **DEST=**"SW-BASE-

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS> <COMPU-METHOD-REF BASE=**"Rte\_MCSD\_CompuMethods" **DEST=**"COMPU -METHOD"**>**McInt\_CompuMethods\_Temperature\_C**</COMPU-**

of necessary data from the AUTOSAR model presented before:

**<SHORT-NAME>**BswImplementations**</SHORT-NAME>**

**<SHORT-NAME>**TPlant**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS> <SW-DATA-DEF-PROPS-CONDITIONAL>**

**<CATEGORY>**VALUE**</CATEGORY>**

**METHOD-REF>**

**</RESULTING-PROPERTIES> <SYMBOL>**TPlant**</SYMBOL> </MC-DATA-INSTANCE>**

**</MC-VARIABLE-INSTANCES>**

**<RESULTING-PROPERTIES>**

<sup>2</sup> #define Rte\_IRead\_ControllerRE\_TemperatureRPP\_T() ((CONST(float32, RTE\_DATA)) Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf1.value )

<sup>1</sup> ...

<sup>3</sup> ...

<sup>1</sup> ...

<sup>3</sup> ...

...

**<AR-PACKAGE>**

**<ELEMENTS>**

...

**<BSW-IMPLEMENTATION>**

**<MC-SUPPORT>**

**<DESC>**

**</DESC>**

...

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<MC-VARIABLE-INSTANCES> <MC-DATA-INSTANCE>**

and to read TP lant in the Controller

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <UNIT>**

**</UNIT>** ...

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<COMPU-METHOD>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<DISPLAY-NAME>**◦C**</DISPLAY-NAME>**

**PHYSICAL-DIMENSION-REF>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

internal computations**</L-2>**

**<UNIT-REF BASE=**"Rte\_MCSD\_Units" **DEST=**"UNIT"**>** McInt\_Units\_DegreeCelsius**</UNIT-REF>**

**<SHORT-NAME>**PhysicalDimensions**</SHORT-NAME>**

**<SHORT-NAME>**McInt\_PhysicalDimensions\_Temparature**</SHORT-NAME>**

40 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<DISPLAY-FORMAT>**%f**</DISPLAY-FORMAT>**

**<COMPU-RATIONAL-COEFFS>**

**<CATEGORY>**LINEAR**</CATEGORY>**

**<COMPU-INTERNAL-TO-PHYS>**

**<COMPU-NUMERATOR> <V>**-273.15**</V>**

**</COMPU-NUMERATOR> <COMPU-DENOMINATOR>**

**</COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>**

**</COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

**<V>**1**</V>**

**<V>**1**</V>**

**</COMPU-SCALE> </COMPU-SCALES>**

**<PHYSICAL-DIMENSION>**

**<LENGTH-EXP>**0**</LENGTH-EXP> <MASS-EXP>**0**</MASS-EXP>**

**</COMPU-METHOD>**

...

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**McInt\_Units\_DegreeCelsius**</SHORT-NAME>**

**<PHYSICAL-DIMENSION-REF BASE=**"Rte\_MCSD\_PhysicalDimensions" **DEST=**" PHYSICAL-DIMENSION"**>**McInt\_PhysicalDimensions\_Temparature**</**

**<SHORT-NAME>**McInt\_CompuMethods\_Temperature\_C**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Conversion from [◦C] at an interface to [K] for

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**-273.15**</OFFSET-SI-TO-UNIT>**

**<TIME-EXP>**0**</TIME-EXP>**

**</PHYSICAL-DIMENSION>**

... **</AR-PACKAGE> <AR-PACKAGE>**

...

...

<sup>2</sup> ...

<sup>10</sup> ...

<sup>13</sup> ...

<sup>16</sup> }

<sup>2</sup> ...

<sup>4</sup> {

<sup>4</sup> { <sup>5</sup> ...

**<ELEMENTS> <SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-40-0"></span>**3.1.6.6 Implementation in C**

<sup>1</sup> #include "Rte\_Plant.h"

<sup>12</sup> lTPlant = lQPlant;

<sup>1</sup> #include "Rte\_Controller.h"

**<CURRENT-EXP>**0**</CURRENT-EXP>**

**<TEMPERATURE-EXP>**1**</TEMPERATURE-EXP> <MOLAR-AMOUNT-EXP>**0**</MOLAR-AMOUNT-EXP>**

**<SHORT-NAME>**SwBaseTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

<sup>3</sup> FUNC (void, Plant\_CODE) plantRE\_func (void)

<sup>7</sup> float32 lTPlant = lQPlant;

**<LUMINOUS-INTENSITY-EXP>**0**</LUMINOUS-INTENSITY-EXP>**

**<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>**

The implementation in C-Code is a direct implementation of the physical equations.

**Listing 3.25: Plant**

<sup>6</sup> /\* heat capacity of 1 assumed \*/

<sup>8</sup> /\* calculate heat flows, store in PIM to make them measurable \*/

<sup>11</sup> /\* heat capacity of 1 assumed \*/

<sup>14</sup> /\* Write output of plant: temerature of plant \*/

The Controller uses the MACRO, generated by the RTE generator, to read TP lant:

**Listing 3.26: Controller**

41 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<sup>9</sup> \*Rte\_Pim\_QEnv() = (lTenv - lTPlant) \* lEFactor \* lDt;

<sup>15</sup> Rte\_IWrite\_plantRE\_PlantTemperaturePPP\_T(lTPlant);

<sup>3</sup> FUNC (void, Controller\_CODE) controllerRE\_func (void)

The Plant uses the MACRO, generated by the RTE generator, to write TP lant:

 /\* read input, define output variable \*/ float32 lT = Rte\_IRead\_ControllerRE\_TemperatureRPP\_T();

/\* store current error in PIM to make it measurable \*/

Using the McSupport file and the map file from the linker, an example A2L file was generated for this show case. The snippet below is an example only and could differ if

**Listing 3.27: A2L File**

...

 ... }

<span id="page-41-0"></span>**3.1.6.7 A2L File**

...

...

 0 0 -1E+32 1E+32

\*Rte\_Pim\_E() = lSetPoint - lT;

a different A2L file generator is used:

/begin MEASUREMENT TPlant

McInt\_CompuMethods\_Temperature\_C

 /begin UNIT McInt\_PhysicalDimensions\_Temparature "McInt\_PhysicalDimensions\_Temparature" "McInt\_PhysicalDimensions\_Temparature"

REF\_UNIT McInt\_PhysicalDimensions\_Temparature

/begin COMPU\_METHOD McInt\_CompuMethods\_Temperature\_C

42 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

DISPLAY\_IDENTIFIER "TPlant"

SI\_EXPONENTS 0 0 0 0 1 0 0

UNIT\_CONVERSION 1 -273.15

COEFFS\_LINEAR 1 -273.15

 /begin UNIT McInt\_Units\_DegreeCelsius "McInt\_Units\_DegreeCelsius"

"McInt\_CompuMethods\_Temperature\_C"

REF\_UNIT McInt\_Units\_DegreeCelsius

ECU\_ADDRESS 0xe000001c

 FORMAT "%.1f" PHYS\_UNIT "◦C" /end MEASUREMENT

EXTENDED\_SI

◦C"

◦C"

/end COMPU\_METHOD

/end UNIT

"

/end UNIT

...

DERIVED

 LINEAR "%f" "

 "TPlant" FLOAT32\_IEEE

<span id="page-42-0"></span>**3.1.6.8 Measurement and Calibration Tool**

4

of the micro controller

not presented because this is not in the focus of this show case.

The A2L file is then used by a MC tool to measure TP lant. Of course, in addition to the A2L file a suitable ECU access[4](#page-42-1) must be available, to actually do measurement and calibration with the AUTOSAR system of this show case. However, the ECU access is

Below is a typical screen shot from a MC tool during an actual measurement and cali-

**Figure 3.12: Screenshot of a MC Tool**

43 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-42-1"></span>for instance, a measurement and calibration service like XCP or a hardware access to the memory

bration task. You can see TP lant measured and displayed in degree Celsius.

<span id="page-43-0"></span>**3.1.7 Show cases in the Example**

**[shortName](#page-150-0)** Composition

<span id="page-43-2"></span>**properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CPT\_Controller **[type](#page-160-2)** [Controller](#page-45-1) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CPT\_Parameters **[type](#page-160-2)** [Parameters](#page-44-1) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CPT\_Plant **[type](#page-160-2)** [Plant](#page-47-0) **properties of [SwComponentPrototype](#page-160-1)**

**[shortName](#page-150-0)** CPT\_Environment **[type](#page-160-2)** [Environment](#page-49-0)

**Table 3.10: CompositionSwComponentType Composition**

44 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**properties of the [component](#page-125-3)s**

<span id="page-43-1"></span>**3.1.7.1 CompositionSwComponentTypes**

**Common [CompositionSwComponentType](#page-125-0) attributes**

<span id="page-44-0"></span>**3.1.7.2 ParameterSwComponentTypes**

**[shortName](#page-150-0)** ControllerPPP

**[providedInterface](#page-144-2)** [ControllerPIF](#page-51-1)

**[shortName](#page-150-0)** EnvironmentPPP

**[providedInterface](#page-144-2)** [EnvironmentPIF](#page-53-0)

**[desc](#page-137-1)** Time of one time step

**[shortName](#page-150-0)** Parameters

<span id="page-44-1"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0) [shortName](#page-150-0)** PlantPPP

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0) [shortName](#page-150-0)** DtPPP

**[providedInterface](#page-144-2)** [DtPIF](#page-53-1)

**[providedInterface](#page-144-2)** [PlantPIF](#page-52-0)

**properties of the [port](#page-161-0)s**

**Common [ParameterSwComponentType](#page-146-0) attributes**

**[desc](#page-137-1)** Type for providing the parameters to the ApplicationSwCompoments

**[desc](#page-137-1)** Port for providing the parameters for the controller

**[desc](#page-137-1)** Port for providing the parameters for the plant

**[desc](#page-137-1)** Port for providing the parameters for the environment

**Table 3.11: ParameterSwComponentType Parameters**

45 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-45-0"></span>**3.1.7.3 ApplicationSwComponentTypes**

**[shortName](#page-150-0)** TemperatureRPP

**[requiredInterface](#page-149-2)** [TemperatureSRIF](#page-54-1)

**[shortName](#page-150-0)** Controller

<span id="page-45-1"></span>**properties of [RPortPrototype](#page-149-1)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1) [shortName](#page-150-0)** DtRPP

**[requiredInterface](#page-149-2)** [DtPIF](#page-53-1)

**[shortName](#page-150-0)** CurrentPPP

**[providedInterface](#page-144-2)** [CurrentSRIF](#page-54-2)

**[shortName](#page-150-0)** ControllerParamsRPP

**[requiredInterface](#page-149-2)** [ControllerPIF](#page-51-1)

**properties of the [port](#page-161-0)s**

**Common [ApplicationSwComponentType](#page-123-0) attributes**

**[desc](#page-137-1)** Port to receive the temperature of the plant

**[desc](#page-137-1)** Port to get the parameters for the controller

**[desc](#page-137-1)** Port to get delta t, i.e. time of one time step

**[internalBehavior](#page-125-2)** [ControllerInternalBehavior](#page-46-0)

**[desc](#page-137-1)** Port for sending out the current output by this controller

**Table 3.12: ApplicationSwComponentType Controller**

46 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [SwcInternalBehavior](#page-166-1) attributes**

<span id="page-46-0"></span>**properties of [VariableDataPrototype](#page-173-1)**

**properties of the arTypedPerInstaceMemorys properties of [VariableDataPrototype](#page-173-1)**

**[type](#page-125-1)** [Temperature\\_K](#page-56-0)

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [CODE](#page-64-1)

**[shortName](#page-150-0)** ControllerRE **[symbol](#page-154-0)** controllerRE\_func

**[shortName](#page-150-0)** controller100ms **[startOnEvent](#page-149-0)** [ControllerRE](#page-46-1)

**[shortName](#page-150-0)** ESum

**[type](#page-125-1)** [ESum](#page-57-0) **[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [CODE](#page-64-1)

**[shortName](#page-150-0)** E

**properties of the [runnable](#page-168-0)s**

**properties of the [event](#page-166-2)s**

**properties of [TimingEvent](#page-171-1)**

**[period](#page-171-2)** 0.1

**properties of [RunnableEntity](#page-151-0)**

**[desc](#page-137-1)**

**[shortName](#page-150-0)** ControllerInternalBehavior

**properties of [implicitInterRunnableVariable](#page-167-0)s / [explicitInterRunnableVariable](#page-167-1)s**

**Table 3.13: SwcInternalBehavior ControllerInternalBehavior**

47 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-46-1"></span>Measurement point for the control error, the deviation between set point and acutal temperature of the plant, in the current time step

**[desc](#page-137-1)** Internal state of the controller: the sum of control errors

**Common [ApplicationSwComponentType](#page-123-0) attributes**

**[desc](#page-137-1)** Port to receive the current from the controller

**[desc](#page-137-1)** Port to get the parameters for the plant

**[desc](#page-137-1)** Port to receive the tempertature of the environment

**Table 3.14: ApplicationSwComponentType Plant**

48 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-137-1)** Port to get delta t, i.e. time of one time step

**[desc](#page-137-1)** Port for sending out the estimated temperature of the plant

**[shortName](#page-150-0)** Plant

<span id="page-47-0"></span>**properties of [RPortPrototype](#page-149-1)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1) [shortName](#page-150-0)** DtRPP

**[requiredInterface](#page-149-2)** [DtPIF](#page-53-1)

**[shortName](#page-150-0)** CurrentRPP

**[requiredInterface](#page-149-2)** [CurrentSRIF](#page-54-2)

**[shortName](#page-150-0)** PlantTemperaturePPP

**[providedInterface](#page-144-2)** [TemperatureSRIF](#page-54-1)

**[shortName](#page-150-0)** EnvTemperatureRPP

**[requiredInterface](#page-149-2)** [TemperatureSRIF](#page-54-1)

**[internalBehavior](#page-125-2)** [PlantInternalBehavior](#page-48-0)

**[shortName](#page-150-0)** PlantParamsRPP

**[requiredInterface](#page-149-2)** [PlantPIF](#page-52-0)

**properties of the [port](#page-161-0)s**

**Common [SwcInternalBehavior](#page-166-1) attributes [shortName](#page-150-0)** PlantInternalBehavior

**properties of [VariableDataPrototype](#page-173-1)**

**properties of the arTypedPerInstaceMemorys properties of [VariableDataPrototype](#page-173-1) [shortName](#page-150-0)** QHeater

time step

**[shortName](#page-150-0)** QPlant

**[type](#page-125-1)** [Energy](#page-57-1) **[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [CODE](#page-64-1)

**[type](#page-125-1)** [Energy](#page-57-1) **[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0)

**[swAddrMethod](#page-163-2)** [VAR](#page-64-2)

**[shortName](#page-150-0)** QEnv

**[type](#page-125-1)** [Energy](#page-57-1) **[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [CODE](#page-64-1)

**properties of the [runnable](#page-168-0)s**

**properties of the [event](#page-166-2)s**

**properties of [TimingEvent](#page-171-1)**

**[period](#page-171-2)** 0.1

**[shortName](#page-150-0)** plant100ms **[startOnEvent](#page-149-0)** [plantRE](#page-48-1)

**properties of [RunnableEntity](#page-151-0) [shortName](#page-150-0)** plantRE **[symbol](#page-154-0)** plantRE\_func

**properties of [VariableDataPrototype](#page-173-1)**

**[desc](#page-137-1)**

**[desc](#page-137-1)**

**[desc](#page-137-1)**

**properties of [implicitInterRunnableVariable](#page-167-0)s / [explicitInterRunnableVariable](#page-167-1)s**

plant in the current time step.

<span id="page-48-1"></span>environment in the current time step.

**Table 3.15: SwcInternalBehavior PlantInternalBehavior**

49 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-48-0"></span>Internal state of the plant: the stored eneregy quantity in the current

Measurement point for heat flow between the electrical heater and the

Measurement point for heat flow between the plant and the

**Common [ApplicationSwComponentType](#page-123-0) attributes**

**[shortName](#page-150-0)** EnvTemperaturePPP

**[providedInterface](#page-144-2)** [TemperatureSRIF](#page-54-1)

**[shortName](#page-150-0)** EnvParamsRPP

**[requiredInterface](#page-149-2)** [EnvironmentPIF](#page-53-0)

**[desc](#page-137-1)** Port to send out the temperature of the environment

**[desc](#page-137-1)** Port to get the parameters for the environment

**[desc](#page-137-1)** Port to get delta t, i.e. time of one time step

**Table 3.16: ApplicationSwComponentType Environment**

50 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[internalBehavior](#page-125-2)** [EnvironmentInternalBehavior](#page-50-0)

**[shortName](#page-150-0)** Environment

<span id="page-49-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1) [shortName](#page-150-0)** DtRPP

**[requiredInterface](#page-149-2)** [DtPIF](#page-53-1)

**properties of the [port](#page-161-0)s**

**Common [SwcInternalBehavior](#page-166-1) attributes**

**properties of [VariableDataPrototype](#page-173-1)**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[type](#page-125-1)** [Temperature\\_C](#page-55-1)

**properties of the arTypedPerInstaceMemorys properties of [VariableDataPrototype](#page-173-1) [shortName](#page-150-0)** THighLimit

**[type](#page-125-1)** [Temperature\\_C](#page-55-1)

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [CODE](#page-64-1)

**properties of the [runnable](#page-168-0)s**

**properties of the [event](#page-166-2)s**

**properties of [TimingEvent](#page-171-1)**

**[shortName](#page-150-0)** env100ms **[startOnEvent](#page-149-0)** [envRE](#page-50-1) **[period](#page-171-2)** 0.1

**properties of [RunnableEntity](#page-151-0) [shortName](#page-150-0)** envRE **[symbol](#page-154-0)** envRE\_func

<span id="page-50-1"></span>profile

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [CODE](#page-64-1)

**properties of [VariableDataPrototype](#page-173-1)**

**[shortName](#page-150-0)** Seed

**[type](#page-125-1)** uint32 **[swImplPolicy](#page-163-1)** [standard](#page-165-2)

**[swAddrMethod](#page-163-2)** [CODE](#page-64-1)

**[shortName](#page-150-0)** TEnv

**[desc](#page-137-1)**

**[desc](#page-137-1)**

**[shortName](#page-150-0)** EnvironmentInternalBehavior

**properties of [implicitInterRunnableVariable](#page-167-0)s / [explicitInterRunnableVariable](#page-167-1)s**

**[desc](#page-137-1)** Internal state of the environment: the temperture of the environment

**Table 3.17: SwcInternalBehavior EnvironmentInternalBehavior**

51 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

random number generation

<span id="page-50-0"></span>Internal state of the environment: the current seed for the (pseudo)

Measurement point for the upper limit of the generated temperature

<span id="page-51-0"></span>**3.1.7.4 ParameterInterfaces**

**properties of the [parameter](#page-145-4)s**

**Common [ParameterInterface](#page-145-0) attributes [shortName](#page-150-0)** ControllerPIF

<span id="page-51-1"></span>**properties of [ParameterDataPrototype](#page-145-2) [shortName](#page-150-0)** ctrl\_SetPoint

**[type](#page-125-1)** [Temperature\\_C](#page-55-1)

**properties of [ParameterDataPrototype](#page-145-2)**

**[type](#page-125-1)** [Amplification](#page-56-1)

**properties of [ParameterDataPrototype](#page-145-2) [shortName](#page-150-0)** ctrl\_MaxESum

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2) **[swAddrMethod](#page-163-2)** [CALIB](#page-64-3)

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2) **[swAddrMethod](#page-163-2)** [CALIB](#page-64-3)

**[shortName](#page-150-0)** ctrl\_K

**[type](#page-125-1)** [ESum](#page-57-0) **[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2) **[swAddrMethod](#page-163-2)** [CALIB](#page-64-3)

**[desc](#page-137-1)** Interface with all parameters for the controller

**[desc](#page-137-1)** Set point for the temperature of the plant

**[desc](#page-137-1)** Amplification factor for the I-controller

**[desc](#page-137-1)** Upper limit of the integal part of the I-controller

**Table 3.18: ParameterInterface ControllerPIF**

52 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ParameterInterface](#page-145-0) attributes**

<span id="page-52-0"></span>**properties of [ParameterDataPrototype](#page-145-2) [shortName](#page-150-0)** plnt\_EnvFactor

**[type](#page-125-1)** [EnvFactor](#page-56-2) **[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2) **[swAddrMethod](#page-163-2)** [CALIB](#page-64-3)

**properties of [ParameterDataPrototype](#page-145-2) [shortName](#page-150-0)** plnt\_HeaterFactor

**[type](#page-125-1)** [HeaterFactor](#page-57-2) **[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2) **[swAddrMethod](#page-163-2)** [CALIB](#page-64-3)

**[desc](#page-137-1)** Interface with all parameters for the plant

heater

**[desc](#page-137-1)** Proportionality factor for the heat flow between plant and environment

**[desc](#page-137-1)** Proportionality factor for the heat flow between plant and the electrical

**Table 3.19: ParameterInterface PlantPIF**

53 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-150-0)** PlantPIF

**properties of the [parameter](#page-145-4)s**

The maximal temperature diffenrence of the environment in one time

Distance of the upper limit from the lower limit for the generated

**Common [ParameterInterface](#page-145-0) attributes [shortName](#page-150-0)** EnvironmentPIF

<span id="page-53-0"></span>**properties of [ParameterDataPrototype](#page-145-2) [shortName](#page-150-0)** env\_TLowLimit

**[type](#page-125-1)** [Temperature\\_C](#page-55-1)

**properties of [ParameterDataPrototype](#page-145-2) [shortName](#page-150-0)** env\_TStepSize

**[type](#page-125-1)** [Temperature\\_K](#page-56-0)

**properties of [ParameterDataPrototype](#page-145-2)**

**[type](#page-125-1)** [Temperature\\_K](#page-56-0)

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2) **[swAddrMethod](#page-163-2)** [CALIB](#page-64-3)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-2)**

**[desc](#page-137-1)** Scheduling time of the components

**[shortName](#page-150-0)** DtPIF **properties of the [parameter](#page-145-4)s**

**[shortName](#page-150-0)** Dt

**[type](#page-125-1)** [Time](#page-58-0) **[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2) **[swAddrMethod](#page-163-2)** [CALIB](#page-64-3)

**[shortName](#page-150-0)** env\_THighLimitDistance

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2) **[swAddrMethod](#page-163-2)** [CALIB](#page-64-3)

step

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2) **[swAddrMethod](#page-163-2)** [CALIB](#page-64-3)

**properties of the [parameter](#page-145-4)s**

**[desc](#page-137-1)**

**[desc](#page-137-1)**

**[desc](#page-137-1)** Interface with all parameters for the environment

**[desc](#page-137-1)** Lower limit of the generated temeprature profile

temeprature profile.

<span id="page-53-1"></span>**Table 3.20: ParameterInterface EnvironmentPIF**

**Table 3.21: ParameterInterface DtPIF**

54 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-54-0"></span>**3.1.7.5 SenderReceiverInterfaces**

**properties of the dataElementss**

**[shortName](#page-150-0)** T

**[swAddrMethod](#page-163-2)** [VAR](#page-64-2)

**properties of the dataElementss**

**[shortName](#page-150-0)** I

**[swAddrMethod](#page-163-2)** [VAR](#page-64-2)

**Common [SenderReceiverInterface](#page-155-0) attributes [shortName](#page-150-0)** TemperatureSRIF

<span id="page-54-1"></span>**properties of [VariableDataPrototype](#page-173-1)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0)

**[shortName](#page-150-0)** CurrentSRIF

**properties of [VariableDataPrototype](#page-173-1)**

**[type](#page-125-1)** [Current](#page-55-2) **[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0)

**[type](#page-125-1)** [Temperature\\_C](#page-55-1)

**Common [SenderReceiverInterface](#page-155-0) attributes**

**[desc](#page-137-1)** Interface type for transferring temperatures in [◦C]

**[desc](#page-137-1)** Interface type for transferring a current in [mA]

<span id="page-54-2"></span>**Table 3.22: SenderReceiverInterface TemperatureSRIF**

**Table 3.23: SenderReceiverInterface CurrentSRIF**

55 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[compuDenominator](#page-127-3)**

**[compuDenominator](#page-127-3)**

0 + 1000 ∗ Internal 1

−273.15 + 1 ∗ Internal 1

<span id="page-55-0"></span>**3.1.7.6 ApplicationDataTypes, Category VALUE**

**[desc](#page-137-1)** Type for a temperature in [◦C]

**direction** [compuInternalToPhys](#page-127-1)

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [compuNumerator](#page-127-2) /**

<span id="page-55-2"></span>**Table 3.24: ApplicationDataType Temperature\_C**

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [compuNumerator](#page-127-2) /**

**Table 3.25: ApplicationDataType Current**

56 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

- - - P hys =

- - - P hys =

<span id="page-55-1"></span>**Common [ApplicationDataType](#page-122-1) attributes [shortName](#page-150-0)** Temperature\_C

**[unit](#page-165-1)** [DegreeCelsius](#page-59-1)

**Common [ApplicationDataType](#page-122-1) attributes**

**[desc](#page-137-1)** Type for the current in [mA]

**direction** [compuInternalToPhys](#page-127-1)

**[shortName](#page-150-0)** Current **[category](#page-137-0)** VALUE

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[unit](#page-165-1)** [MilliAmpere](#page-59-2)

**[category](#page-137-0)** LINEAR

**[category](#page-137-0)** VALUE

**Range**

**Range**

**Conversion**

**Conversion**

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0)

**[category](#page-137-0)** LINEAR

**Common [ApplicationDataType](#page-122-1) attributes**

**[desc](#page-137-1)** Type for the environt factor in [J/Ks]

<span id="page-56-0"></span>**Table 3.26: ApplicationDataType EnvFactor**

<span id="page-56-1"></span>**Table 3.27: ApplicationDataType Temperature\_K**

**Table 3.28: ApplicationDataType Amplification**

57 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-137-1)** Type for an amplification factor in a controller in [mA/Ks]

**[unit](#page-165-1)** [MilliAmperePerKelvinSecond](#page-60-1)

**[unit](#page-165-1)** [JoulePerKelvinSecond](#page-60-0)

**[desc](#page-137-1)** Type for a temperature in [K]

<span id="page-56-2"></span>**[shortName](#page-150-0)** EnvFactor **[category](#page-137-0)** VALUE

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0)

**[category](#page-137-0)** IDENTICAL

**Common [ApplicationDataType](#page-122-1) attributes [shortName](#page-150-0)** Temperature\_K

**direction** -

**[category](#page-137-0)** VALUE

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[unit](#page-165-1)** [Kelvin](#page-59-3)

**[category](#page-137-0)** IDENTICAL

**Common [ApplicationDataType](#page-122-1) attributes [shortName](#page-150-0)** Amplification **[category](#page-137-0)** VALUE

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0)

**[category](#page-137-0)** IDENTICAL

**direction** -

**direction** -

**Range**

**Range**

**Range**

**Conversion**

**Conversion**

**Conversion**

**Common [ApplicationDataType](#page-122-1) attributes**

**[desc](#page-137-1)** Type for energy [J]

<span id="page-57-1"></span>**[shortName](#page-150-0)** Energy **[category](#page-137-0)** VALUE

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[unit](#page-165-1)** [Joule](#page-59-4)

**[category](#page-137-0)** IDENTICAL

**Common [ApplicationDataType](#page-122-1) attributes**

<span id="page-57-0"></span>**Table 3.29: ApplicationDataType Energy**

**Table 3.30: ApplicationDataType ESum**

heater to a thermal energy storage in [J/mAs]

**Table 3.31: ApplicationDataType HeaterFactor**

58 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-57-2"></span>Type of a proportionality factor for the heat flow from an electrical

**[desc](#page-137-1)** Type for the sum of control errors of an I controller in [Ks]

**direction** -

**[shortName](#page-150-0)** ESum **[category](#page-137-0)** VALUE

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[unit](#page-165-1)** [KelvinSecond](#page-59-5)

**[category](#page-137-0)** IDENTICAL

**Common [ApplicationDataType](#page-122-1) attributes [shortName](#page-150-0)** HeaterFactor **[category](#page-137-0)** VALUE

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0)

**[category](#page-137-0)** IDENTICAL

**direction** -

**[unit](#page-165-1)** [JoulePerMilliAmpereSecond](#page-60-2)

**direction** -

**Range**

**Range**

**[desc](#page-137-1)**

**Range**

**Conversion**

**Conversion**

**Conversion**

**Common [ApplicationDataType](#page-122-1) attributes**

**[desc](#page-137-1)** Type for time in [s]

**[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[unit](#page-165-1)** [Second](#page-60-3)

**[category](#page-137-0)** IDENTICAL

**Table 3.32: ApplicationDataType Time**

59 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-58-0"></span>**[shortName](#page-150-0)** Time **[category](#page-137-0)** VALUE

**direction** -

**Range**

**Conversion**

<span id="page-59-0"></span>**3.1.7.7 Units**

**Common [Unit](#page-172-0) attributes**

**Common [Unit](#page-172-0) attributes**

**Common [Unit](#page-172-0) attributes**

**Common [Unit](#page-172-0) attributes**

**Common [Unit](#page-172-0) attributes**

**[shortName](#page-150-0)** MilliAmpere **[displayName](#page-172-1)** mA **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1000.0 **[physicalDimension](#page-172-4)** [Current](#page-61-2)

**[shortName](#page-150-0)** KelvinSecond

**[physicalDimension](#page-172-4)** [TemperatureTime](#page-63-1)

**[displayName](#page-172-1)** Ks **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0

**[shortName](#page-150-0)** Joule **[displayName](#page-172-1)** J **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0 **[physicalDimension](#page-172-4)** [Energy](#page-61-1)

**[shortName](#page-150-0)** DegreeCelsius

**[physicalDimension](#page-172-4)** [Temperature](#page-63-0)

**[physicalDimension](#page-172-4)** [Temperature](#page-63-0)

<span id="page-59-3"></span><span id="page-59-1"></span>**Table 3.33: Unit DegreeCelsius**

<span id="page-59-4"></span>**Table 3.34: Unit Kelvin**

<span id="page-59-2"></span>**Table 3.35: Unit Joule**

<span id="page-59-5"></span>**Table 3.36: Unit MilliAmpere**

**Table 3.37: Unit KelvinSecond**

60 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[displayName](#page-172-1)** ◦C **[offsetSiToUnit](#page-172-2)** -273.15 **[factorSiToUnit](#page-172-3)** 1.0

**[shortName](#page-150-0)** Kelvin **[displayName](#page-172-1)** K **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0

**Common [Unit](#page-172-0) attributes**

**Common [Unit](#page-172-0) attributes**

**Common [Unit](#page-172-0) attributes**

**Common [Unit](#page-172-0) attributes**

**[displayName](#page-172-1)** J/Ks **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0

**[displayName](#page-172-1)** J/mAs **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 0.001

**[displayName](#page-172-1)** mA/Ks **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1000.0

**[shortName](#page-150-0)** Second **[displayName](#page-172-1)** s **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0 **[physicalDimension](#page-172-4)** [Time](#page-62-2)

**[shortName](#page-150-0)** JoulePerKelvinSecond

**[physicalDimension](#page-172-4)** [EnergyPerTemperatureTime](#page-62-0)

**[shortName](#page-150-0)** JoulePerMilliAmpereSecond

**[physicalDimension](#page-172-4)** [EnergyPerCurrentTime](#page-62-1)

**[shortName](#page-150-0)** MilliAmperePerKelvinSecond

**[physicalDimension](#page-172-4)** [CurrentPerTemperatureTime](#page-61-3)

<span id="page-60-2"></span><span id="page-60-0"></span>**Table 3.38: Unit JoulePerKelvinSecond**

<span id="page-60-1"></span>**Table 3.39: Unit JoulePerMilliAmpereSecond**

<span id="page-60-3"></span>**Table 3.40: Unit MilliAmperePerKelvinSecond**

**Table 3.41: Unit Second**

61 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-61-0"></span>**3.1.7.8 PhysicalDimensions**

<span id="page-61-1"></span>**[shortName](#page-150-0)** Energy **[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 2 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 1 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 0 **[timeExp](#page-148-1)** -2

**Common [PhysicalDimension](#page-147-0) attributes**

**Common [PhysicalDimension](#page-147-0) attributes**

**Common [PhysicalDimension](#page-147-0) attributes**

**[currentExp](#page-147-1)** 1 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 0 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** -1 **[timeExp](#page-148-1)** -1

**[shortName](#page-150-0)** CurrentPerTemperatureTime

**[shortName](#page-150-0)** Current **[currentExp](#page-147-1)** 1 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 0 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 0 **[timeExp](#page-148-1)** 0

<span id="page-61-2"></span>**Table 3.42: PhysicalDimension Energy**

<span id="page-61-3"></span>**Table 3.43: PhysicalDimension Current**

**Table 3.44: PhysicalDimension CurrentPerTemperatureTime**

62 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [PhysicalDimension](#page-147-0) attributes**

**Common [PhysicalDimension](#page-147-0) attributes**

**Common [PhysicalDimension](#page-147-0) attributes**

**[shortName](#page-150-0)** Time **[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 0 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 0 **[timeExp](#page-148-1)** 1

**[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 2 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 1 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** -1 **[timeExp](#page-148-1)** -3

**[shortName](#page-150-0)** EnergyPerTemperatureTime

<span id="page-62-1"></span>**[currentExp](#page-147-1)** -1 **[lengthExp](#page-147-2)** 2 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 1 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 0 **[timeExp](#page-148-1)** -3

**[shortName](#page-150-0)** EnergyPerCurrentTime

<span id="page-62-0"></span>**Table 3.45: PhysicalDimension EnergyPerCurrentTime**

<span id="page-62-2"></span>**Table 3.46: PhysicalDimension EnergyPerTemperatureTime**

**Table 3.47: PhysicalDimension Time**

63 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [PhysicalDimension](#page-147-0) attributes [shortName](#page-150-0)** Temperature

**Common [PhysicalDimension](#page-147-0) attributes [shortName](#page-150-0)** TemperatureTime

**[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 0 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 1 **[timeExp](#page-148-1)** 1

<span id="page-63-1"></span>**Table 3.48: PhysicalDimension Temperature**

**Table 3.49: PhysicalDimension TemperatureTime**

64 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-63-0"></span>**[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 0 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 1 **[timeExp](#page-148-1)** 0

<span id="page-64-0"></span>**3.1.7.9 SwAddrMethods**

**[memoryAllocation-](#page-156-1)**

**[sectionInitializa](#page-156-2)[tionPolicy](#page-156-2)** -

**Common [SwAddrMethod](#page-156-0) attributes [shortName](#page-150-0)** VAR

**[sectionType](#page-157-0)** [var](#page-143-0)

**[option](#page-156-3)** safetyQM

**Common [SwAddrMethod](#page-156-0) attributes [shortName](#page-150-0)** CALIB

**[sectionType](#page-157-0)** [var](#page-143-0)

**[option](#page-156-3)** safetyQM

**Common [SwAddrMethod](#page-156-0) attributes [shortName](#page-150-0)** CODE

**[sectionType](#page-157-0)** [var](#page-143-0)

**[option](#page-156-3)** safetyQM

**[memoryAllocation-](#page-156-1)**

**[sectionInitializa](#page-156-2)[tionPolicy](#page-156-2)** -

**[memoryAllocation-](#page-156-1)**

**[sectionInitializa](#page-156-2)[tionPolicy](#page-156-2)** -

**[desc](#page-137-1)** Memory section for variables

**[KeywordPolicy](#page-156-1)** [addrMethodShortName](#page-142-0)

**[KeywordPolicy](#page-156-1)** [addrMethodShortName](#page-142-0)

**[desc](#page-137-1)** Memory section for code

**[KeywordPolicy](#page-156-1)** [addrMethodShortName](#page-142-0)

**[desc](#page-137-1)** Memory section for calibration parameters

<span id="page-64-3"></span><span id="page-64-2"></span>**Table 3.50: SwAddrMethod VAR**

<span id="page-64-1"></span>**Table 3.51: SwAddrMethod CALIB**

**Table 3.52: SwAddrMethod CODE**

65 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-65-0"></span>**3.2 Advanced Show Case**

<span id="page-65-2"></span>**3.2.1.1 The Ecu Description**

[sition\\_EcuDescr](#page-78-0).

<span id="page-65-3"></span>**3.2.1.2 The Ecu Extract**

<span id="page-65-5"></span>**3.2.1.2.1 The ECU Flat Map**

for the calibration engineers[5](#page-65-4)

the [DataPrototype](#page-129-0) is used.

<span id="page-65-1"></span>**3.2.1 General Objectives of the Model Structure**

software components shown in table [SystemU\\_Root](#page-78-1).

software components to the mechanical components in the vehicle.

Since the show case is focusing on measurement and calibration only a minimal system model is provided. Hereby the file Pprj\_EcuDescr\_U\_SystemNodeStub.arxml defines the [System](#page-169-0) SystemU\_EcuDescr of [category](#page-137-0) ECU\_SYSTEM\_DESCRIPTION which contains only the [RootSwCompositionPrototype](#page-151-1). The file Pprj\_EcuDescr\_U.arxml contains the according [CompositionSwComponentType](#page-125-0) describing the hierarchical top-level-composition of software components shown in table [SystemURootCompo-](#page-78-0)

The file Pprj\_EcuExtract\_U\_SystemNodeStub.arxml defines the [System](#page-169-0) SystemU\_System of [category](#page-137-0) ECU\_EXTRACT which contains only the [RootSwCompo](#page-151-1)[sitionPrototype](#page-151-1) SystemU referencing the ECU Flat Map and the flat top-levelcomposition [SystemU\\_Root](#page-78-1). The file Pprj\_EcuExtract\_U.arxml contains the according [CompositionSwComponentType](#page-125-0) describing the flat top-level-composition of

Please note that the flat top-level-composition uses the identical software component types as the hierarchical top-level-composition. Therefore an identification of component and data instances in the hierarchical software component structure or in the flat

structure requires the correct iteration from the according [System](#page-169-0) nodes.

The file Pprj\_EcuExtract\_U\_FlatMap.arxml contains the ECU Flat Map.

The ECU Flat Map is utilized to assign unique and comprehensible names to all [DataPrototype](#page-129-0)s representing measurements and characteristics. This is important

The applied strategy for the creation of a [FlatInstanceDescriptor](#page-134-0).[shortName](#page-150-0) is to shorten it to the [shortName](#page-150-0) of the [DataPrototype](#page-129-0) when only a single instance of

<span id="page-65-4"></span><sup>5</sup>Calibration engineers in this context means the engineers working with measurement and calibration tooling e.g. to determine the correct calibration parameter values in order to adopt functionality in the

66 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-66-0"></span>**3.2.1.3 Data Types and Data Objects**

and the most important CompuMethod [category](#page-137-0)s are

of [category](#page-137-0)

• BOOLEAN

• VALUE

• CURVE

• COM\_AXIS

• LINEAR

• TEXTTABLE

Pprj\_DataDictionary.arxml.

• MAP

The components are designed top down coming from the physical function down to the implementation in the target programming language C. Hereby the interfaces of Software Components are typically typed with [ApplicationDataType](#page-122-1)s in order to describe the physical meaning of the [DataPrototype](#page-129-0)s. The only exceptions are the interfaces to AUTOSAR Services which are typed by [ImplementationDataType](#page-137-2)s directly as those are standardized. [ApplicationPrimitiveDataType](#page-122-2)s are mainly

In case of LINEAR conversions it is supported to differentiate the [Unit](#page-172-0) used for the implemented calculations and an additional [Unit](#page-172-0) used in the MCD system. This relationship of such [Unit](#page-172-0)s are expressed with [Unit-](#page-173-2)[Group](#page-173-2)s. The [ARElement](#page-119-2)s are structured in a way to support the common usage of elements relevant for the interface description up to the level of [PortInterface](#page-148-2)s by several Component Descriptions. Those elements are located under Tier1/ARPlatform1/DataDictionary/<KindPackage> in the file

The [CompuMethod](#page-127-0)s and [DataConstr](#page-129-1)s are exclusively used by one [Application-](#page-122-2)[PrimitiveDataType](#page-122-2). The possible reuse between [ApplicationPrimitive-](#page-122-2)[DataType](#page-122-2)s supported by AUTOSAR is not used in this model structure. When such a [ApplicationDataType](#page-122-1) is defined the intended mapping to the reasonable [Imple](#page-137-2)[mentationDataType](#page-137-2) is already considered in order to get an optimal usage of the possible range of the [ImplementationDataType](#page-137-2). Nevertheless, the several physical meanings are **not** reflected by the definition of individual [ImplementationDataType](#page-137-2) but only the standardized Platform Types [\[5\]](#page-4-4) are used to describe primitives on implementation level. This has the effect that the RTE APIs are typed by the standardized Platform Types in cases of primitives and arrays of primitives. Only structure types are getting observable in the types of RTE APIs. This approach allows the direct usage of data read from RTE in mathematical or interpolation libraries without any type cast.

The memory allocation of the data objects is controlled by the usage of [SwAd](#page-156-0)[drMethod](#page-156-0)s. Those are defined for [ParameterDataPrototype](#page-145-2)s and [Variable-](#page-173-1)[DataPrototype](#page-173-1)s on level of the [PortInterface](#page-148-2)s. A few examples are shown in

67 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the chapter [3.2.2.17](#page-109-0) for the basic uses cases like calibration parameter, normal data

The show case contains description for axis, curves and maps which are in AUTOSAR so called compound primitives. In order to understand the structure and the defined attributes in the example it is helpful to understand how such objects are described in AUTOSAR. For this it is necessary to look at the hierarchy of [Applica](#page-122-1)[tionDataType](#page-122-1)s, [DataPrototype](#page-129-0)s, [PortPrototype](#page-148-0)s, [SwComponentType](#page-160-0)s and

Figure [3.13](#page-67-2) is based on the example of the [ApplicationPrimitiveDataType](#page-122-2) [Map\\_Time\\_Lnr\\_s\\_uint16](#page-101-1). It shows the relationships between the [Application-](#page-122-2)

<span id="page-67-2"></span>**Figure 3.13: ApplicationPrimitiveDataType of category MAP and its group axes**

68 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-67-1"></span>**3.2.1.5 Axis, Curves and Maps on ApplicationDataType level**

• in turn the properties of a matching working point

and code.

[FlatMap](#page-135-0).

• MAP itself

<span id="page-67-0"></span>**3.2.1.4 Axis, Curves and Maps**

[PrimitiveDataType](#page-122-2)s describing the

• its axis being a group axis

The [ApplicationPrimitiveDataType](#page-122-2) [Map\\_Time\\_Lnr\\_s\\_uint16](#page-101-1) defines a data type for a MAP with group axes. The physical meaning and range of the contained values is described with the [ApplicationPrimitiveDataType](#page-122-2) [s\\_Lnr\\_-](#page-97-0) [0\\_8191d875\\_0\\_FFFF\\_uint16](#page-97-0). It is referenced with the [valueAxisDataType](#page-165-3) attribute. This means it's a value in the range 0 .. 8191.875 [second] with the resolution

The referenced [ApplicationPrimitiveDataType](#page-122-2) in the role [valueAxis-](#page-165-3)[DataType](#page-165-3) represents the primitive data type of the value axis within a compound primitive (e.g. CURVE, MAP). It supersedes CompuMethod, Unit, and BaseType. In the particular example, the [valueAxisDataType](#page-165-3) provides the properties of the primitive elements of the CURVE or MAP via a [valueAxisDataType](#page-165-3) reference to an [Ap-](#page-122-2)

Thereby, despite being set, the value of [swCalibrationAccess](#page-163-0) of the referenced [ApplicationPrimitiveDataType](#page-122-2) is meaningless for the using CURVE and MAP. Note: The referenced data type needs to be a real primitive (typically of category

The [ApplicationPrimitiveDataType](#page-122-2) of the CURVE and MAP can additionally define [SwDataDefProps](#page-161-1) which are relevant for the whole compound primitive. Currently

• [swCalibrationAccess](#page-163-0) (but will be refined on [DataPrototype](#page-129-0) level)

ties of [ImplementationDataType](#page-137-2) and [SwBaseType](#page-159-3) are described.

Further on, via the [dataTypeMapping](#page-139-0) of the using software component, the proper-

As axes of the MAP two group axes are used. The properties of the group axes are described by two [ApplicationPrimitiveDataType](#page-122-2)s of category COM\_AXIS. The attribute [swAxisIndex](#page-159-4) indicates for which dimension the group axis applies (1 = X, 2 = Y). With the attribute [sharedAxisType](#page-157-1) the reference to the [ApplicationPrimi-](#page-122-2)

In the example, the group axis [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-99-1) defines the the applicable minimum and maximum number of axis points. Additionally the [in](#page-158-0)[putVariableType](#page-158-0) reference to the [ApplicationPrimitiveDataType](#page-122-2) [K\\_Cel](#page-95-1)[sius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-95-1) defines the properties of the input

69 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[plicationPrimitiveDataType](#page-122-2). This in turn defines the attributes:

of 0.125 [second].

• [dataConstr](#page-162-0)

• [compuMethod](#page-162-1)

• [unit](#page-165-1)

• [displayFormat](#page-162-2)

• [swCalibrationAccess](#page-163-0)

• [swCalprmAxisSet](#page-163-3)

• [swRecordLayout](#page-164-0)

VALUE. Category BOOLEAN is also supported).

the following attributes are used in the example:

[tiveDataType](#page-122-2) describing the axis is defined.

value for the axis. This in turn corresponds to the values stored as axis point. The

Please note, the above mentioned properties are defined on the level of [Applica](#page-122-1)[tionDataType](#page-122-1)s and so far not any data instance implementing such properties ex-

<span id="page-69-0"></span>**3.2.1.6 Axis, Curves and Maps on DataPrototype and SwComponentPrototype**

<span id="page-69-1"></span>**Figure 3.14: Instantiation of a MAP and its group axes**

Figure [3.14](#page-69-1) shows the instantiation of the [ApplicationPrimitiveDataType](#page-122-2) [Co](#page-99-1)[mAxis\\_Temp\\_Lin\\_K\\_uint16](#page-99-1), [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-99-2), and [Map\\_Time\\_-](#page-101-1) [Lnr\\_s\\_uint16](#page-101-1) up to the level of the [CompositionSwComponentType](#page-125-0) [Pcpt\\_CM-](#page-81-0)

Thereby [ParameterDataPrototype](#page-145-2)s are typed by the mentioned [Application-](#page-122-2)[PrimitiveDataType](#page-122-2)s. Each [ParameterDataPrototype](#page-145-2) is owned by an own [ParameterInterface](#page-145-0). This offers the most flexibility to instantiate the map and axes independently from each other. On the level of the [ParameterDataProto](#page-145-2)[type](#page-145-2) additionally the [swCalibrationAccess](#page-163-0) and the [swAddrMethod](#page-163-2) is defined.

70 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

same principle applies for the group axis [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-99-2).

ists. This requires an instantiation of such [ApplicationDataType](#page-122-1)s.

**3.2.1.6.1 Instantiation of Axis, Curves and Maps**

**level**

[scB](#page-81-0).

Further on, the [ParameterSwComponentType](#page-146-0) [CMscB\\_par](#page-84-0) defines three [PPort-](#page-144-0)

Please note that a group axes of a curve or map are not necessarily provided by the same [ParameterSwComponentType](#page-146-0) as the one providing the curve or map. This case is illustrated with the map [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-88-1) using the group axes [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-88-2) provided by [CMscD\\_par](#page-83-1) and [Co-](#page-88-3)

Consider a software component that uses curves and maps with group axes. It is than required to denote which instance of curve and map uses which instance of a group

• [SwcInternalBehavior](#page-166-1).[instantiationDataDefProps](#page-168-1).[swDataDef-](#page-138-0)

Inside one software component it's very unlikely, that the same curve or map is used with different axes by different [RunnableEntity](#page-151-0)s (note that this cannot be expressed by ASAM MCD-2MC, also) . Therefore, in this show case the second ability is used. This avoids the risk of inconsistencies when several [RunnableEntity](#page-151-0)s are defining

The according [instantiationDataDefProps](#page-168-1).[parameterInstance](#page-138-1) references the map instance in the scope of the [SwComponentType](#page-160-0) and the [swDataDefProps](#page-138-0)[.](#page-163-3) [swCalprmAxisSet](#page-163-3).[swCalprmAxis](#page-160-3).[swCalprmAxisTypeProps](#page-160-4).[swCalprmRef](#page-157-2) references the applied group axes with the according [SwCalprmAxis](#page-159-5).[swAxisIndex](#page-159-4)

**Listing 3.28: Example of an [InstantiationDataDefProps](#page-138-2) for an map**

/ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/

71 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscB/CMscB/R\_Map\_Time\_Lnr\_s\_uint16**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1

Map\_Time\_Lnr\_s\_uint16/Map\_Time\_Lnr\_s\_uint16**</TARGET-DATA-**

**3.2.1.6.2 Usage of Axis, Curves and Maps by Software Components**

<span id="page-70-0"></span>**3.2.1.6.3 Linking map and curve instances to its axes instances**

axis as axis of abscissae and, in case of a map, as axis of ordinate.

• [RunnableEntity](#page-151-0).[parameterAccess](#page-154-1).[swDataDefProps](#page-145-5)

The AUTOSAR meta model provides hereby two possibilities:

[parameterAccess](#page-154-1)es to the same curve or map instance.

**<INSTANTIATION-DATA-DEF-PROPS>**

**<AUTOSAR-PARAMETER-IREF>**

**PROTOTYPE-REF> </AUTOSAR-PARAMETER-IREF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<PARAMETER-INSTANCE>**

**</PARAMETER-INSTANCE> <SW-DATA-DEF-PROPS>**

or

[Props](#page-138-0).

[Prototype](#page-144-0)s typed by the [ParameterInterface](#page-145-0)s.

[mAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-88-3) provided by [CMscB\\_par](#page-84-0).

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-AXIS-GROUPED> <AR-PARAMETER>**

**REF>**

**REF>**

**</AR-PARAMETER> </SW-AXIS-GROUPED> </SW-CALPRM-AXIS> </SW-CALPRM-AXIS-SET>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**3.2.1.6.4 Linking axes instances to its working point instances**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</INSTANTIATION-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

taining the axis **or**

**</AR-PARAMETER> </SW-AXIS-GROUPED> </SW-CALPRM-AXIS> <SW-CALPRM-AXIS>**

**<SW-AXIS-GROUPED> <AR-PARAMETER>**

**<SW-AXIS-INDEX>**1**</SW-AXIS-INDEX>**

**<AUTOSAR-PARAMETER-IREF>**

**</AUTOSAR-PARAMETER-IREF>**

**<SW-AXIS-INDEX>**2**</SW-AXIS-INDEX>**

**<AUTOSAR-PARAMETER-IREF>**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/

**<TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/DataDictionary/ PortInterfaces/V1\_0\_0/ComAxis\_Mass\_Lnr\_Kg\_uint8/ ComAxis\_Mass\_Lnr\_Kg\_uint8**</TARGET-DATA-PROTOTYPE-**

R\_ComAxis\_Mass\_Lnr\_Kg\_uint8**</PORT-PROTOTYPE-REF>**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/DataDictionary/ PortInterfaces/V1\_0\_0/ComAxis\_Temp\_Lin\_K\_uint16/ ComAxis\_Temp\_Lin\_K\_uint16**</TARGET-DATA-PROTOTYPE-**

R\_ComAxis\_Temp\_Lin\_K\_uint16**</PORT-PROTOTYPE-REF>**

ARPlatform1/Pcpt\_CMscB/CMscB/

ARPlatform1/Pcpt\_CMscB/CMscB/

**</AUTOSAR-PARAMETER-IREF>**ARPlatform1

When a software component uses compound primitives containing axes (e.g. curves, maps, or group axes) it's beneficial to indicate which data is used as input for the according axis. This enables the measurement and calibration tool to display the current working point. Like explained in section [3.2.1.6.3,](#page-70-0) this information can be provided

• at the [ParameterAccess](#page-145-6).[swDataDefProps](#page-145-5) of the compound primitives con-

72 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

• by means of [instantiationDataDefProps](#page-168-1).[swDataDefProps](#page-138-0).

**<SW-CALPRM-AXIS-SET> <SW-CALPRM-AXIS>**

In this show case the second ability is used for the same reasons as discussed in

The according [instantiationDataDefProps](#page-168-1).[parameterInstance](#page-138-1) references the axes instance in the scope of the [SwComponentType](#page-160-0) [CMscB](#page-86-0). The [swDataDef-](#page-138-0)[Props](#page-138-0).[swCalprmAxisSet](#page-163-3).[swCalprmAxis](#page-160-3).[swCalprmAxisTypeProps](#page-160-4).[swVari](#page-158-1)[ableRef](#page-158-1) references the applied working point variable (in this case, a [dataElement](#page-155-1)

**Listing 3.29: Example of an [InstantiationDataDefProps](#page-138-2) for an axis**

/ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscB/CMscB/R\_ComAxis\_Temp\_Lin\_K\_uint16**</PORT-PROTOTYPE-**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1

ARPlatform1/Pcpt\_CMscB/CMscB/

ComAxis\_Temp\_Lin\_K\_uint16/ComAxis\_Temp\_Lin\_K\_uint16**</TARGET-**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/

R\_PrimData\_Temperature\_Lin\_K\_C\_uint16**</PORT-**

PrimData\_Temperature\_Lin\_K\_C\_uint16**</TARGET-**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/DataDictionary/

PrimData\_Temperature\_Lin\_K\_C\_uint16/

in a [RPortPrototype](#page-149-1)) with the according [SwCalprmAxis](#page-159-5).[swAxisIndex](#page-159-4).

**<INSTANTIATION-DATA-DEF-PROPS>**

**<AUTOSAR-PARAMETER-IREF>**

**DATA-PROTOTYPE-REF> </AUTOSAR-PARAMETER-IREF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-CALPRM-AXIS-SET> <SW-CALPRM-AXIS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-AXIS-INDIVIDUAL> <SW-VARIABLE-REFS> <AUTOSAR-VARIABLE>**

**<SW-AXIS-INDEX>**1**</SW-AXIS-INDEX>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF>**

**</AUTOSAR-VARIABLE-IREF>**

**</AUTOSAR-VARIABLE> </SW-VARIABLE-REFS> </SW-AXIS-INDIVIDUAL>**

**</SW-CALPRM-AXIS> </SW-CALPRM-AXIS-SET>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</INSTANTIATION-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

PortInterfaces/V1\_0\_0/

**DATA-PROTOTYPE-REF>**

73 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<PARAMETER-INSTANCE>**

**REF>**

**</PARAMETER-INSTANCE> <SW-DATA-DEF-PROPS>**

section [3.2.1.6.3.](#page-70-0)

**3.2.1.6.5 Axis, Curves and Maps in the ECU Flat Map**

ables. The used naming patterns are described in [3.2.1.2.1.](#page-65-5)

**<SHORT-NAME>**Map\_Time\_Lnr\_s\_uint16**</SHORT-NAME>**

CMscB\_par**</CONTEXT-ELEMENT-REF>**

Map\_Time\_Lnr\_s\_uint16**</TARGET-REF>**

CMscB\_par**</CONTEXT-ELEMENT-REF>**

**<SHORT-NAME>**ComAxis\_Temp\_Lin\_K\_uint16**</SHORT-NAME>**

ComAxis\_Temp\_Lin\_K\_uint16**</TARGET-REF>**

DataDictionary/PortInterfaces/V1\_0\_0/ PrimData\_Temperature\_Lin\_K\_C\_uint16/

**<FLAT-INSTANCE-DESCRIPTOR>**

**REF>**

**<ECU-EXTRACT-REFERENCE-IREF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**<ECU-EXTRACT-REFERENCE-IREF>**

**</FLAT-INSTANCE-DESCRIPTOR> <FLAT-INSTANCE-DESCRIPTOR>**

**ELEMENT-REF>**

**</FLAT-INSTANCE-DESCRIPTOR> <FLAT-INSTANCE-DESCRIPTOR>**

**-ELEMENT-REF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**<ECU-EXTRACT-REFERENCE-IREF>**

CMscA**</CONTEXT-ELEMENT-REF>**

**variable**

The ECU Flat Map contains entries for all curves, maps, axes and working point vari-

**Listing 3.30: Example of a [FlatInstanceDescriptor](#page-134-0) for map axis and working point**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF>**

ARPlatform1/System/CompositionSwComponentTypes/SystemU\_Root/

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscB/CMscB\_par/P\_Map\_Time\_Lnr\_s\_uint16**</CONTEXT-ELEMENT-**

**<TARGET-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/ DataDictionary/PortInterfaces/V1\_0\_0/Map\_Time\_Lnr\_s\_uint16/

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF>**

ARPlatform1/System/CompositionSwComponentTypes/SystemU\_Root/

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscB/CMscB\_par/P\_ComAxis\_Temp\_Lin\_K\_uint16**</CONTEXT-**

**<TARGET-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF>**

ARPlatform1/System/CompositionSwComponentTypes/SystemU\_Root/

Pcpt\_CMscA/CMscA/P\_PrimData\_Temperature\_Lin\_K\_C\_uint16**</CONTEXT**

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/

PrimData\_Temperature\_Lin\_K\_C\_uint16**</TARGET-REF>**

74 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

DataDictionary/PortInterfaces/V1\_0\_0/ComAxis\_Temp\_Lin\_K\_uint16/

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/

**<SHORT-NAME>**PrimData\_Temperature\_Lin\_K\_C\_uint16**</SHORT-NAME>**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/

**</FLAT-INSTANCE-DESCRIPTOR>**

• [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-88-1)

y-axis.

example:

array of map and group axis.

in a way to indicate the specific meaning:

• [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-88-2)

• [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-92-1)

**3.2.1.7.1 Arrays of Maps and Axes in the ECU Flat Map**

• Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontLeft

• Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontRight

• Arr1dMap\_Time\_Lnr\_s\_uint16\_RearLeft

• Arr1dMap\_Time\_Lnr\_s\_uint16\_RearRight

The ability of curves, maps and cuboids is usually used to describe the physical dependency of a characteristic on other physical input values. Hereby each input value is described by an orthogonal axis. In contrast to this, arrays are used to group a set of values of the same nature which can be handled by the same algorithm. Typically, in this case the algorithm iterates over the array with an index. Nevertheless, each array element may represent a particular part of the vehicle, e.g. a specific cylinder or a specific sensor. It's possible to combine these design principles. This ends up in the

need to describe arrays of curves, maps, cuboids and the according axes.

The show case illustrates the model of those objects by the following elements:

Hereby, the array of the map [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-88-1) uses for the x-axis an array of group axes [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-88-2) which in turn uses an array of primitive values as working points [Arr1dPrimData\\_Temperature\\_Lin\\_-](#page-92-1) [K\\_C\\_uint16](#page-92-1). In this case, the n'th map uses the n'th x-axes which uses the n'th value as working point. In contrast, the map uses one group axis [ComAxis\\_Mass\\_-](#page-88-3) [Lnr\\_Kg\\_uint8](#page-88-3) for the y-axis. In this case all maps in the array are using the same

In the ECU Flat Map the ability to reference [ApplicationCompositeElementDat](#page-122-3)[aPrototype](#page-122-3)s is used to express the specific meaning of each array element in the

For instance, each element in the array Arr1dMap\_Time\_Lnr\_s\_uint16 is named

The following listing shows the structure of such an FlatInstanceDescriptior on one

75 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-74-0"></span>**3.2.1.7 Arrays of Maps and Axes**

**Listing 3.31: Example of a [FlatInstanceDescriptor](#page-134-0) for an [ApplicationComposi-](#page-122-3)**

**<SHORT-NAME>**Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontLeft**</SHORT-NAME>**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF>**

ARPlatform1/System/CompositionSwComponentTypes/SystemU\_Root/

Arr1dMap\_Time\_Lnr\_s\_uint16/Arr1dMap\_Time\_Lnr\_s\_uint16**</CONTEXT-**

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscD/CMscD\_par/P\_Arr1dMap\_Time\_Lnr\_s\_uint16**</CONTEXT-**

**<CONTEXT-ELEMENT-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/ ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/

**<TARGET-REF DEST=**"APPLICATION-ARRAY-ELEMENT" **INDEX=**"0"**>**/Tier1/

ARPlatform1/DataDictionary/ApplicationDataTypes/

Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels**</TARGET-REF>**

The measurement of a mode is enabled in the software-component description by setting the [ModeDeclarationGroupPrototype](#page-144-3).[swCalibrationAccess](#page-144-4) to [read-](#page-159-0)

AUTOSAR supports the measurement of the current mode, the previous mode and the next mode. Hereby the last two are useful when the mode is measured during a ongoing transition to identify the kind of transition. In this show case only the measurement of the current mode is illustrated. For this, the [FlatMap](#page-135-0) contains a [FlatIn](#page-134-0)[stanceDescriptor](#page-134-0) pointing to the [ModeDeclarationGroupPrototype](#page-144-3) which is to be measured. The [role](#page-134-2) attribute of the [FlatInstanceDescriptor](#page-134-0) is set to

**Listing 3.32: Example of a [FlatInstanceDescriptor](#page-134-0) for a [ModeDeclarationGroup-](#page-144-3)**

76 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[teElementDataPrototype](#page-122-3)**

**<FLAT-INSTANCE-DESCRIPTOR>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

<span id="page-75-0"></span>**3.2.1.8 Measurement of Modes**

[Only](#page-159-0). See [ModeDirection](#page-91-1).

CURRENT\_MODE

**[Prototype](#page-144-3)**

**3.2.1.8.2 Modes in the ECU Flat Map**

**<FLAT-INSTANCE-DESCRIPTOR>**

**<ROLE>**CURRENT\_MODE**</ROLE>**

**<SHORT-NAME>**ModeDirection**</SHORT-NAME>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**3.2.1.8.1 Enabling Measurement of Modes**

**<ECU-EXTRACT-REFERENCE-IREF>**

CMscD\_par**</CONTEXT-ELEMENT-REF>**

Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels/

Please note the usage of the [index](#page-150-1) attribute in the [target](#page-121-0) reference.

**<ECU-EXTRACT-REFERENCE-IREF>**

CMscA**</CONTEXT-ELEMENT-REF>**

ModeDirection**</TARGET-REF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF>**

ARPlatform1/System/CompositionSwComponentTypes/SystemU\_Root/

ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/ModeDirection/

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscA/CMscA/P\_ModeDirection**</CONTEXT-ELEMENT-REF> <TARGET-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Tier1/

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/

77 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-77-0"></span>**3.2.2 Show cases in the Example**

<span id="page-77-1"></span>**3.2.2.1 CompositionSwComponentTypes**

**[shortName](#page-150-0)** P\_ModeDirection

**[providedInterface](#page-144-2)** [ModeDirection](#page-91-1)

**[desc](#page-137-1)** Mass in kilogram

**[desc](#page-137-1)** Mode to indicate a direction

**[shortName](#page-150-0)** P\_PrimCal\_Mass\_Lnr\_Kg

**[providedInterface](#page-144-2)** [PrimCal\\_Mass\\_Lnr\\_Kg](#page-90-0)

**[desc](#page-137-1)** Stepwise speed indication

**[desc](#page-137-1)** Stepwise speed indication

**[shortName](#page-150-0)** P\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-144-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-2)

**[shortName](#page-150-0)** P\_PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-150-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[requiredInterface](#page-149-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[providedInterface](#page-144-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-150-0)** P\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[providedInterface](#page-144-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-93-0)

**[desc](#page-137-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**Table 3.53: CompositionSwComponentType Pcpt\_CMscA**

78 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-150-0)** Pcpt\_CMscA

<span id="page-77-2"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscA **[type](#page-160-2)** CMscA **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscA\_par **[type](#page-160-2)** [CMscA\\_par](#page-83-2)

**properties of the [component](#page-125-3)s**

**properties of the [port](#page-161-0)s**

**Common [CompositionSwComponentType](#page-125-0) attributes**

**[desc](#page-137-1)** Modeling show case for primitive measurement and calculation.

**[desc](#page-137-1)** Primitive calibration parameter for minimum egg mass.

**Common [CompositionSwComponentType](#page-125-0) attributes**

**Common [CompositionSwComponentType](#page-125-0) attributes**

**properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscC **[type](#page-160-2)** [Pcpt\\_CMscC](#page-80-0)

**properties of the [component](#page-125-3)s**

**[shortName](#page-150-0)** SystemURootComposition\_EcuDescr

<span id="page-78-0"></span>**Table 3.54: CompositionSwComponentType SystemU\_Root**

**Table 3.55: CompositionSwComponentType SystemURootComposition\_EcuDescr**

79 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-150-0)** SystemU\_Root

<span id="page-78-1"></span>**properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscA **[type](#page-160-2)** CMscA **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscA\_par **[type](#page-160-2)** [CMscA\\_par](#page-83-2) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscB **[type](#page-160-2)** [CMscB](#page-86-0) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscB\_par **[type](#page-160-2)** [CMscB\\_par](#page-84-0) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscC\_nvm **[type](#page-160-2)** CMscC\_nvm **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscD **[type](#page-160-2)** [CMscD](#page-85-1) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscD\_par **[type](#page-160-2)** [CMscD\\_par](#page-83-1)

**properties of the [component](#page-125-3)s**

**Common [CompositionSwComponentType](#page-125-0) attributes**

**[desc](#page-137-1)** Shared axis for mass

**[shortName](#page-150-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-149-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-88-3)

**[shortName](#page-150-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-137-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-149-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-92-3)

**Table 3.56: CompositionSwComponentType Pcpt\_CMscD**

80 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-137-1)** Modeling show case for arrays of axes and mapes.

**[shortName](#page-150-0)** Pcpt\_CMscD

<span id="page-79-0"></span>**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscD **[type](#page-160-2)** [CMscD](#page-85-1) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscD\_par **[type](#page-160-2)** [CMscD\\_par](#page-83-1)

**properties of the [component](#page-125-3)s**

**properties of the [port](#page-161-0)s**

**Common [CompositionSwComponentType](#page-125-0) attributes**

**[desc](#page-137-1)** Composit of modeling show case C

**[shortName](#page-150-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-137-1)** Primitve data holding a time value. **[providedInterface](#page-144-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-93-1)

**[shortName](#page-150-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-144-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-93-2)

**Table 3.57: CompositionSwComponentType Pcpt\_CMscC**

5

81 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-137-1)** Boolean representing the data validity

**[shortName](#page-150-0)** Pcpt\_CMscC

<span id="page-80-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscA **[type](#page-160-2)** [Pcpt\\_CMscA](#page-77-2) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscB **[type](#page-160-2)** [Pcpt\\_CMscB](#page-81-0) **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscC\_nvm **[type](#page-160-2)** CMscC\_nvm **properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscD **[type](#page-160-2)** [Pcpt\\_CMscD](#page-79-0)

**properties of the [component](#page-125-3)s**

**properties of the [port](#page-161-0)s**

**Common [CompositionSwComponentType](#page-125-0) attributes**

**[desc](#page-137-1)** Shared axis for mass

**[shortName](#page-150-0)** P\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-144-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-88-3)

**[shortName](#page-150-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-137-1)** Primitve data holding a time value. **[providedInterface](#page-144-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-93-1)

**[shortName](#page-150-0)** P\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-137-1)** Primitve data for the corrected mass in kg. **[providedInterface](#page-144-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-92-3)

**[shortName](#page-150-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-144-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-93-2)

**[desc](#page-137-1)** Boolean representing the data validity

**[desc](#page-137-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-150-0)** Pcpt\_CMscB

<span id="page-81-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [SwComponentPrototype](#page-160-1) [shortName](#page-150-0)** CMscB **[type](#page-160-2)** [CMscB](#page-86-0) **properties of [SwComponentPrototype](#page-160-1)**

**properties of the [component](#page-125-3)s**

**[shortName](#page-150-0)** R\_ModeDirection

**[requiredInterface](#page-149-2)** [ModeDirection](#page-91-1)

**[desc](#page-137-1)** Mass in kilogram

**[desc](#page-137-1)** Mode to indicate a direction

**[shortName](#page-150-0)** R\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-149-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-2)

**[shortName](#page-150-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[requiredInterface](#page-149-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-150-0)** R\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[requiredInterface](#page-149-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-93-0)

**[desc](#page-137-1)** Temperature 1 in Kelvin but displayed as degree Celsius

5

82 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-137-1)** Stepwise speed indication

**properties of the [port](#page-161-0)s**

4

**Table 3.58: CompositionSwComponentType Pcpt\_CMscB**

83 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-150-0)** CMscB\_par **[type](#page-160-2)** [CMscB\\_par](#page-84-0)

<span id="page-83-0"></span>**3.2.2.2 ParameterSwComponentTypes**

**[shortName](#page-150-0)** CMscA\_par

**properties of [PPortPrototype](#page-144-0)**

**properties of the [port](#page-161-0)s**

**properties of the [port](#page-161-0)s**

**Common [ParameterSwComponentType](#page-146-0) attributes**

**[shortName](#page-150-0)** P\_PrimCal\_Mass\_Lnr\_Kg

**[providedInterface](#page-144-2)** [PrimCal\\_Mass\\_Lnr\\_Kg](#page-90-0)

**Common [ParameterSwComponentType](#page-146-0) attributes**

**[shortName](#page-150-0)** CMscD\_par

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**[desc](#page-137-1)** Modeling show case for primitive measurement and calculation.

<span id="page-83-2"></span><span id="page-83-1"></span>**Table 3.59: ParameterSwComponentType CMscA\_par**

**[desc](#page-137-1)** Primitive calibration parameter for minimum egg mass.

**[desc](#page-137-1)** Modeling show case for arrays of axes and mapes.

**[desc](#page-137-1)** Map to get time dependent on temperature and mass.

**Table 3.60: ParameterSwComponentType CMscD\_par**

84 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-150-0)** P\_Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-137-1)** Array of shared axis for temperature **[providedInterface](#page-144-2)** [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-88-2)

**[shortName](#page-150-0)** P\_Arr1dMap\_Time\_Lnr\_s\_uint16

**[providedInterface](#page-144-2)** [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-88-1)

**Common [ParameterSwComponentType](#page-146-0) attributes**

**[desc](#page-137-1)** Shared axis for mass

**[desc](#page-137-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-150-0)** P\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-144-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-88-3)

**[shortName](#page-150-0)** P\_ComAxis\_Steps\_Txt\_sint8 **[desc](#page-137-1)** Shared axis for speed steps **[providedInterface](#page-144-2)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-89-0)

**[shortName](#page-150-0)** P\_ComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-137-1)** Shared axis for temperature **[providedInterface](#page-144-2)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-89-1)

**[shortName](#page-150-0)** P\_Curve\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-144-2)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-89-2)

**[shortName](#page-150-0)** P\_Map\_Time\_Lnr\_s\_uint16

**[providedInterface](#page-144-2)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-90-1)

**[desc](#page-137-1)** Curve to get mass according differnt speed steps.

**[desc](#page-137-1)** Map to get time dependent on temperature and mass.

**Table 3.61: ParameterSwComponentType CMscB\_par**

85 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-150-0)** CMscB\_par

<span id="page-84-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of the [port](#page-161-0)s**

<span id="page-85-0"></span>**3.2.2.3 ApplicationSwComponentTypes**

**[shortName](#page-150-0)** CMscD

<span id="page-85-1"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**[internalBehavior](#page-125-2)** [CMscD](#page-85-2)

**[shortName](#page-150-0)** CMscD

**properties of [RunnableEntity](#page-151-0)**

**properties of the [runnable](#page-168-0)s**

**Common [SwcInternalBehavior](#page-166-1) attributes**

**[shortName](#page-150-0)** CMscD\_Process **[symbol](#page-154-0)** CMscD\_Process

**properties of the [port](#page-161-0)s**

**Common [ApplicationSwComponentType](#page-123-0) attributes**

**[desc](#page-137-1)** Modeling show case for arrays of axes and mapes.

**[shortName](#page-150-0)** P\_Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-150-0)** R\_Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-137-1)** Array of shared axis for temperature **[requiredInterface](#page-149-2)** [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-88-2)

**[shortName](#page-150-0)** R\_Arr1dMap\_Time\_Lnr\_s\_uint16

**[requiredInterface](#page-149-2)** [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-88-1)

**[shortName](#page-150-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-149-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-88-3)

**[shortName](#page-150-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-137-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-149-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-92-3)

**[desc](#page-137-1)** Shared axis for mass

**[desc](#page-137-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[providedInterface](#page-144-2)** [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-92-1)

**[desc](#page-137-1)** Map to get time dependent on temperature and mass.

**[desc](#page-137-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[requiredInterface](#page-149-2)** [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-92-1)

<span id="page-85-2"></span>**Table 3.62: ApplicationSwComponentType CMscD**

**Table 3.63: SwcInternalBehavior CMscD**

86 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-150-0)** R\_Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**Common [ApplicationSwComponentType](#page-123-0) attributes**

**[desc](#page-137-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-150-0)** P\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-137-1)** Primitve data for the corrected mass in kg. **[providedInterface](#page-144-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-92-3)

**[shortName](#page-150-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-144-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-93-2)

**[desc](#page-137-1)** Boolean representing the data validity

**[shortName](#page-150-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-149-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-88-3)

**[shortName](#page-150-0)** R\_ComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-137-1)** Shared axis for temperature **[requiredInterface](#page-149-2)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-89-1)

**[shortName](#page-150-0)** R\_Curve\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-149-2)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-89-2)

**[shortName](#page-150-0)** R\_Map\_Time\_Lnr\_s\_uint16

**[requiredInterface](#page-149-2)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-90-1)

**[desc](#page-137-1)** Mode to indicate a direction

**[shortName](#page-150-0)** R\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-150-0)** R\_ModeDirection

**[requiredInterface](#page-149-2)** [ModeDirection](#page-91-1)

**[desc](#page-137-1)** Curve to get mass according differnt speed steps.

**[desc](#page-137-1)** Map to get time dependent on temperature and mass.

5

87 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-150-0)** R\_ComAxis\_Steps\_Txt\_sint8 **[desc](#page-137-1)** Shared axis for speed steps **[requiredInterface](#page-149-2)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-89-0)

**[desc](#page-137-1)** Shared axis for mass

**[shortName](#page-150-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-137-1)** Primitve data holding a time value. **[providedInterface](#page-144-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-93-1)

**[shortName](#page-150-0)** CMscB

<span id="page-86-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of the [port](#page-161-0)s**

4

**[desc](#page-137-1)** Mass in kilogram

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**properties of [RPortPrototype](#page-149-1)**

**[internalBehavior](#page-125-2)** [CMscB](#page-87-0)

**[shortName](#page-150-0)** CMscB

**properties of [RunnableEntity](#page-151-0)**

**properties of the [runnable](#page-168-0)s**

**Common [SwcInternalBehavior](#page-166-1) attributes**

**[shortName](#page-150-0)** CMscB\_Process

**[symbol](#page-154-0)** CMscB\_Process

**[desc](#page-137-1)** cyclic process for calculation

**[requiredInterface](#page-149-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-2)

**[shortName](#page-150-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-150-0)** R\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-137-1)** Primitve data holding a time value. **[requiredInterface](#page-149-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-93-1)

**[requiredInterface](#page-149-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-150-0)** R\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[requiredInterface](#page-149-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-93-0)

**[shortName](#page-150-0)** R\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[requiredInterface](#page-149-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-93-2)

<span id="page-87-0"></span>**Table 3.64: ApplicationSwComponentType CMscB**

**Table 3.65: SwcInternalBehavior CMscB**

88 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-137-1)** Boolean representing the data validity

**[desc](#page-137-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[desc](#page-137-1)** Stepwise speed indication

**[shortName](#page-150-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-137-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-149-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-92-3)

<span id="page-88-0"></span>**3.2.2.4 ParameterInterfaces**

**properties of the [parameter](#page-145-4)s**

**Common [ParameterInterface](#page-145-0) attributes**

<span id="page-88-2"></span>**properties of [ParameterDataPrototype](#page-145-2)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-2)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2)

**Common [ParameterInterface](#page-145-0) attributes**

**[desc](#page-137-1)** Shared axis for mass

**[desc](#page-137-1)** Shared axis for mass

**properties of [ParameterDataPrototype](#page-145-2)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2)

**[swAddrMethod](#page-163-2)** [CAL](#page-109-1)

**[swAddrMethod](#page-163-2)** [CAL](#page-109-1)

**properties of the [parameter](#page-145-4)s**

**[shortName](#page-150-0)** Arr1dMap\_Time\_Lnr\_s\_uint16

**[shortName](#page-150-0)** Arr1dMap\_Time\_Lnr\_s\_uint16

**[shortName](#page-150-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-150-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[type](#page-125-1)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-99-2)

**[swAddrMethod](#page-163-2)** [CAL](#page-109-1)

**properties of the [parameter](#page-145-4)s**

**[shortName](#page-150-0)** Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-137-1)** Array of shared axis for temperature

**[shortName](#page-150-0)** Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-137-1)** Array of shared axis for temperature

**[type](#page-125-1)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16\\_ScNoOfWheels](#page-102-1)

**[desc](#page-137-1)** Map to get time dependent on temperature and mass.

**[desc](#page-137-1)** Map to get time dependent on temperature and mass.

**[type](#page-125-1)** [Map\\_Time\\_Lnr\\_s\\_uint16\\_ScNoOfWheels](#page-102-2)

<span id="page-88-1"></span>**Table 3.66: ParameterInterface Arr1dComAxis\_Temp\_Lin\_K\_uint16**

<span id="page-88-3"></span>**Table 3.67: ParameterInterface Arr1dMap\_Time\_Lnr\_s\_uint16**

**Table 3.68: ParameterInterface ComAxis\_Mass\_Lnr\_Kg\_uint8**

89 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ParameterInterface](#page-145-0) attributes**

<span id="page-89-0"></span>**properties of [ParameterDataPrototype](#page-145-2)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-2)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-2)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2)

**[swAddrMethod](#page-163-2)** [CAL](#page-109-1)

**[shortName](#page-150-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-150-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[type](#page-125-1)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-100-1)

**[desc](#page-137-1)** Curve to get mass according differnt speed steps.

**[desc](#page-137-1)** Curve to get mass according differnt speed steps.

**[swAddrMethod](#page-163-2)** [CAL](#page-109-1)

**properties of the [parameter](#page-145-4)s**

**[swAddrMethod](#page-163-2)** [CAL](#page-109-1)

**properties of the [parameter](#page-145-4)s**

**properties of the [parameter](#page-145-4)s**

**[shortName](#page-150-0)** ComAxis\_Steps\_Txt\_sint8 **[desc](#page-137-1)** Shared axis for speed steps

**[shortName](#page-150-0)** ComAxis\_Steps\_Txt\_sint8 **[desc](#page-137-1)** Shared axis for speed steps **[type](#page-125-1)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-99-3)

**[shortName](#page-150-0)** ComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-137-1)** Shared axis for temperature

**[shortName](#page-150-0)** ComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-137-1)** Shared axis for temperature **[type](#page-125-1)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-99-1)

<span id="page-89-1"></span>**Table 3.69: ParameterInterface ComAxis\_Steps\_Txt\_sint8**

<span id="page-89-2"></span>**Table 3.70: ParameterInterface ComAxis\_Temp\_Lin\_K\_uint16**

**Table 3.71: ParameterInterface Curve\_Mass\_Lnr\_Kg\_uint8**

90 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ParameterInterface](#page-145-0) attributes**

<span id="page-90-1"></span>**properties of [ParameterDataPrototype](#page-145-2)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-2)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readWrite](#page-159-2)

**[swAddrMethod](#page-163-2)** [CAL](#page-109-1)

**[shortName](#page-150-0)** PrimCal\_Mass\_Lnr\_Kg

**[shortName](#page-150-0)** PrimCal\_Mass\_Lnr\_Kg

**[type](#page-125-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-95-2)

**[swAddrMethod](#page-163-2)** [CAL](#page-109-1)

**properties of the [parameter](#page-145-4)s**

**properties of the [parameter](#page-145-4)s**

**[shortName](#page-150-0)** Map\_Time\_Lnr\_s\_uint16

**[shortName](#page-150-0)** Map\_Time\_Lnr\_s\_uint16

**[type](#page-125-1)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-101-1)

**[desc](#page-137-1)** Map to get time dependent on temperature and mass.

**[desc](#page-137-1)** Map to get time dependent on temperature and mass.

**[desc](#page-137-1)** Primitive calibration parameter for minimum egg mass.

**[desc](#page-137-1)** Primitive calibration parameter for minimum egg mass.

<span id="page-90-0"></span>**Table 3.72: ParameterInterface Map\_Time\_Lnr\_s\_uint16**

**Table 3.73: ParameterInterface PrimCal\_Mass\_Lnr\_Kg**

91 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-91-0"></span>**3.2.2.5 ModeSwitchInterfaces**

**properties of the [modeGroup](#page-144-6)s**

**Common [ModeSwitchInterface](#page-144-5) attributes [shortName](#page-150-0)** ModeDirection

**[shortName](#page-150-0)** ModeDirection **[swCalibrationAccess](#page-144-4)** [readOnly](#page-159-0) **[type](#page-144-7)** [Direction](#page-104-1)

**[desc](#page-137-1)** Mode to indicate a direction

<span id="page-91-1"></span>**Table 3.74: ModeSwitchInterface ModeDirection**

92 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-92-0"></span>**3.2.2.6 SenderReceiverInterfaces**

**properties of the dataElementss**

**Common [SenderReceiverInterface](#page-155-0) attributes**

**properties of [VariableDataPrototype](#page-173-1)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [DATA](#page-110-0)

**Common [SenderReceiverInterface](#page-155-0) attributes**

**[desc](#page-137-1)** Mass in kilogram

**properties of [VariableDataPrototype](#page-173-1)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [DATA](#page-110-0)

**[desc](#page-137-1)** Mass in kilogram

**Common [SenderReceiverInterface](#page-155-0) attributes**

**properties of [VariableDataPrototype](#page-173-1)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [DATA](#page-110-0)

**properties of the dataElementss**

**properties of the dataElementss**

**[shortName](#page-150-0)** PrimData\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-150-0)** PrimData\_Mass\_Lnr\_Kg\_uint8

**[type](#page-125-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-95-2)

**[shortName](#page-150-0)** PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-137-1)** Primitve data for the corrected mass in kg.

**[shortName](#page-150-0)** PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-137-1)** Primitve data for the corrected mass in kg.

**[type](#page-125-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-95-2)

**[shortName](#page-150-0)** Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-150-0)** Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

<span id="page-92-2"></span><span id="page-92-1"></span>[ScNoOfWheels](#page-102-3)

**[desc](#page-137-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[desc](#page-137-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[type](#page-125-1)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16\\_-](#page-102-3)

**Table 3.75: SenderReceiverInterface Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16**

<span id="page-92-3"></span>**Table 3.76: SenderReceiverInterface PrimData\_Mass\_Lnr\_Kg\_uint8**

**Table 3.77: SenderReceiverInterface PrimData\_MassCorrected\_Lnr\_Kg\_uint8**

93 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [SenderReceiverInterface](#page-155-0) attributes**

<span id="page-93-0"></span>**properties of [VariableDataPrototype](#page-173-1)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [DATA](#page-110-0)

**Common [SenderReceiverInterface](#page-155-0) attributes**

**properties of [VariableDataPrototype](#page-173-1)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [DATA](#page-110-0)

**Common [SenderReceiverInterface](#page-155-0) attributes**

**[type](#page-125-1)** [DataValidityType](#page-94-1)

**properties of [VariableDataPrototype](#page-173-1)**

**[swImplPolicy](#page-163-1)** [standard](#page-165-2) **[swCalibrationAccess](#page-163-0)** [readOnly](#page-159-0) **[swAddrMethod](#page-163-2)** [DATA](#page-110-0)

**[shortName](#page-150-0)** PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-137-1)** Primitve data holding a time value.

**[shortName](#page-150-0)** PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-137-1)** Primitve data holding a time value.

**[type](#page-125-1)** [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-97-0)

**[shortName](#page-150-0)** PrimData\_ValidState\_Txt\_noUnit\_boolean **[desc](#page-137-1)** Boolean representing the data validity

**[shortName](#page-150-0)** PrimData\_ValidState\_Txt\_noUnit\_boolean **[desc](#page-137-1)** Boolean representing the data validity

**properties of the dataElementss**

**properties of the dataElementss**

**properties of the dataElementss**

**[shortName](#page-150-0)** PrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-150-0)** PrimData\_Temperature\_Lin\_K\_C\_uint16

**[desc](#page-137-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[desc](#page-137-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[type](#page-125-1)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-95-1)

<span id="page-93-1"></span>**Table 3.78: SenderReceiverInterface PrimData\_Temperature\_Lin\_K\_C\_uint16**

<span id="page-93-2"></span>**Table 3.79: SenderReceiverInterface PrimData\_Time\_Lnr\_s\_uint16**

**Table 3.80: SenderReceiverInterface PrimData\_ValidState\_Txt\_noUnit\_boolean**

94 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-94-0"></span>**3.2.2.7 ApplicationDataTypes, Category BOOLEAN**

**[desc](#page-137-1)** Boolean to represent the data validity

**[physConstrs](#page-129-2)** 0 1

- 0 0 Invalid - 1 1 Valid

**direction** [compuInternalToPhys](#page-127-1)

<span id="page-94-1"></span>**[lowerLimit](#page-146-1) [upperLimit](#page-147-7)**

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [vt](#page-127-4) [symbol](#page-128-2)**

**Table 3.81: ApplicationDataType DataValidityType**

95 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-122-1) attributes [shortName](#page-150-0)** DataValidityType

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[category](#page-137-0)** TEXTTABLE

**[category](#page-137-0)** BOOLEAN

**[unit](#page-165-1)** [NoUnit](#page-105-1)

**Range**

**Conversion**

**[compuDenominator](#page-127-3)**

**[compuDenominator](#page-127-3)**

0 + 0.00125 ∗ Internal 1

0 + 0.0078125 ∗ Internal 1

<span id="page-95-0"></span>**3.2.2.8 ApplicationDataTypes, Category VALUE**

**direction** [compuInternalToPhys](#page-127-1)

**[shortName](#page-150-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16

**[physConstrs](#page-129-2)** 0 511.9921875

- - - P hys =

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [compuNumerator](#page-127-2) /**

**Table 3.82: ApplicationDataType K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16**

<span id="page-95-2"></span>**[lowerLimit](#page-146-1) [upperLimit](#page-147-7)**

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [compuNumerator](#page-127-2) /**

**Table 3.83: ApplicationDataType kg\_Lnr\_0\_0d25\_0\_C8\_uint8**

96 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-95-1"></span>**[lowerLimit](#page-146-1) [upperLimit](#page-147-7)**

**Common [ApplicationDataType](#page-122-1) attributes**

**[category](#page-137-0)** VALUE **[desc](#page-137-1)** Temperature **[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[category](#page-137-0)** LINEAR

**Common [ApplicationDataType](#page-122-1) attributes**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[category](#page-137-0)** VALUE **[desc](#page-137-1)** Mass

**[category](#page-137-0)** LINEAR

**[unit](#page-165-1)** [kg](#page-105-3)

**[shortName](#page-150-0)** kg\_Lnr\_0\_0d25\_0\_C8\_uint8

**direction** [compuInternalToPhys](#page-127-1)

**[physConstrs](#page-129-2)** 0 0.25

- - - P hys =

**[unit](#page-165-1)** [K](#page-105-2)

**Range**

**Range**

**Conversion**

**Conversion**

**[compuDenominator](#page-127-3)**

**[compuDenominator](#page-127-3)**

0 + 1 ∗ Internal 1

0 + 1 ∗ Internal 1

**Common [ApplicationDataType](#page-122-1) attributes**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[category](#page-137-0)** VALUE

**[unit](#page-165-1)** [NoUnit](#page-105-1)

**[category](#page-137-0)** LINEAR

**Common [ApplicationDataType](#page-122-1) attributes**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[category](#page-137-0)** VALUE

**[unit](#page-165-1)** [NoUnit](#page-105-1)

**[category](#page-137-0)** LINEAR

**Range**

**Range**

**Conversion**

**Conversion**

**[shortName](#page-150-0)** NoUnit\_Lnr\_1\_4\_1\_4\_uint8

**direction** [compuInternalToPhys](#page-127-1)

**[physConstrs](#page-129-2)** 1 4

**[shortName](#page-150-0)** NoUnit\_Lnr\_1\_65535\_1\_FFFF\_uint16

**[physConstrs](#page-129-2)** 1 65535

- - - P hys =

**direction** [compuInternalToPhys](#page-127-1)

**[lowerLimit](#page-146-1) [upperLimit](#page-147-7)**

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [compuNumerator](#page-127-2) /**

**Table 3.84: ApplicationDataType NoUnit\_Lnr\_1\_4\_1\_4\_uint8**

**[lowerLimit](#page-146-1) [upperLimit](#page-147-7)**

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [compuNumerator](#page-127-2) /**

**Table 3.85: ApplicationDataType NoUnit\_Lnr\_1\_65535\_1\_FFFF\_uint16**

97 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

- - - P hys =

**[compuDenominator](#page-127-3)**

0 + 0.125 ∗ Internal 1

**Common [ApplicationDataType](#page-122-1) attributes**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[desc](#page-137-1)** cooking time in seconds

**direction** [compuInternalToPhys](#page-127-1)

**[category](#page-137-0)** VALUE

**[category](#page-137-0)** LINEAR

**Common [ApplicationDataType](#page-122-1) attributes [shortName](#page-150-0)** speedSteps **[category](#page-137-0)** VALUE

**[unit](#page-165-1)** [NoUnit](#page-105-1)

**[category](#page-137-0)** TEXTTABLE

**[desc](#page-137-1)** Possible speed steps **[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[physConstrs](#page-129-2)** -1 2

- -1 -1 Stop

- 0 0 LightSpeed

- 1 1 RidiculousSpeed - 2 2 LudicrousSpeed

**direction** [compuInternalToPhys](#page-127-1)

**[unit](#page-165-1)** [s](#page-106-0)

**Range**

**Range**

**Conversion**

**Conversion**

**[shortName](#page-150-0)** s\_Lnr\_0\_8191d875\_0\_FFFF\_uint16

**[physConstrs](#page-129-2)** 0 8191.875

- - - P hys =

<span id="page-97-0"></span>**[lowerLimit](#page-146-1) [upperLimit](#page-147-7)**

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [compuNumerator](#page-127-2) /**

**Table 3.86: ApplicationDataType s\_Lnr\_0\_8191d875\_0\_FFFF\_uint16**

<span id="page-97-1"></span>**[lowerLimit](#page-146-1) [upperLimit](#page-147-7)**

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [vt](#page-127-4) [symbol](#page-128-2)**

**Table 3.87: ApplicationDataType speedSteps**

98 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-122-1) attributes [shortName](#page-150-0)** TxWheelNames

**[desc](#page-137-1)** Wheel names **[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[category](#page-137-0)** TEXTTABLE

**[physConstrs](#page-129-2)** 0 3

- 0 0 FrontLeft - 1 1 FrontRight - 2 2 RearLeft - 3 3 RearRight

**direction** [compuInternalToPhys](#page-127-1)

**[lowerLimit](#page-146-1) [upperLimit](#page-147-7)**

**[desc](#page-137-1) [lowerLimit](#page-128-0) [upperLimit](#page-128-1) [vt](#page-127-4) [symbol](#page-128-2)**

**Table 3.88: ApplicationDataType TxWheelNames**

99 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[category](#page-137-0)** VALUE

**[unit](#page-165-1)** [NoUnit](#page-105-1)

**Range**

**Conversion**

<span id="page-99-0"></span>**3.2.2.9 ApplicationDataTypes, Category COM\_AXIS**

<span id="page-99-1"></span>**[shortName](#page-150-0)** ComAxis\_Temp\_Lin\_K\_uint16

**properties of [SwAxisIndividual](#page-157-3) ([swCalprmAxis](#page-160-3) and [swCalprmAxisTypeProps](#page-160-4))**

**[inputVariableType](#page-158-0)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-95-1)

**properties of [SwAxisIndividual](#page-157-3) ([swCalprmAxis](#page-160-3) and [swCalprmAxisTypeProps](#page-160-4))**

**properties of [SwAxisIndividual](#page-157-3) ([swCalprmAxis](#page-160-3) and [swCalprmAxisTypeProps](#page-160-4))**

**Table 3.91: ApplicationDataType ComAxis\_Mass\_Lnr\_Kg\_uint8**

100 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-99-2"></span>**Table 3.90: ApplicationDataType ComAxis\_Steps\_Txt\_sint8**

<span id="page-99-3"></span>**Table 3.89: ApplicationDataType ComAxis\_Temp\_Lin\_K\_uint16**

**Common [ApplicationDataType](#page-122-1) attributes**

**[category](#page-137-0)** COM\_AXIS **[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1) **[swRecordLayout](#page-164-0)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-163-3))**

**[category](#page-159-6)** COM\_AXIS

**Common [ApplicationDataType](#page-122-1) attributes**

**[category](#page-137-0)** COM\_AXIS **[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1) **[swRecordLayout](#page-164-0)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-163-3))**

**[category](#page-159-6)** COM\_AXIS **[inputVariableType](#page-158-0)** [speedSteps](#page-97-1)

**Common [ApplicationDataType](#page-122-1) attributes**

**[category](#page-137-0)** COM\_AXIS **[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1) **[swRecordLayout](#page-164-0)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-163-3))**

**[category](#page-159-6)** COM\_AXIS

**[swAxisIndex](#page-159-4)** 1

**[swMaxAxisPoints](#page-158-2)** 4 **[swMinAxisPoints](#page-158-3)** 4

**[shortName](#page-150-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[inputVariableType](#page-158-0)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-95-2)

**[swAxisIndex](#page-159-4)** 1

**[swMaxAxisPoints](#page-158-2)** 4 **[swMinAxisPoints](#page-158-3)** 4

**[shortName](#page-150-0)** ComAxis\_Steps\_Txt\_sint8

**[swAxisIndex](#page-159-4)** 1

**[swMaxAxisPoints](#page-158-2)** 6 **[swMinAxisPoints](#page-158-3)** 6

<span id="page-100-0"></span>**3.2.2.10 ApplicationDataTypes, Category CURVE**

<span id="page-100-1"></span>**[shortName](#page-150-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[valueAxisDataType](#page-165-3)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-95-2)

**[sharedAxisType](#page-157-1)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-99-3)

**properties of [SwAxisGrouped](#page-157-4) ([swCalprmAxis](#page-160-3) and [swCalprmAxisTypeProps](#page-160-4))**

**Table 3.92: ApplicationDataType Curve\_Mass\_Lnr\_Kg\_uint8**

101 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-122-1) attributes**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1) **[swRecordLayout](#page-164-0)** RL20\_ME\_1DimMap

**properties of the axes ([swCalprmAxisSet](#page-163-3))**

**[category](#page-159-6)** COM\_AXIS

**[category](#page-137-0)** CURVE

**[swAxisIndex](#page-159-4)** 1

<span id="page-101-0"></span>**3.2.2.11 ApplicationDataTypes, Category MAP**

<span id="page-101-1"></span>**[shortName](#page-150-0)** Map\_Time\_Lnr\_s\_uint16

**[valueAxisDataType](#page-165-3)** [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-97-0)

**[sharedAxisType](#page-157-1)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-99-1)

**[sharedAxisType](#page-157-1)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-99-2)

**properties of [SwAxisGrouped](#page-157-4) ([swCalprmAxis](#page-160-3) and [swCalprmAxisTypeProps](#page-160-4))**

**properties of [SwAxisGrouped](#page-157-4) ([swCalprmAxis](#page-160-3) and [swCalprmAxisTypeProps](#page-160-4))**

**Table 3.93: ApplicationDataType Map\_Time\_Lnr\_s\_uint16**

102 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-122-1) attributes**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1) **[swRecordLayout](#page-164-0)** RL20\_ME\_2DimMap

**properties of the axes ([swCalprmAxisSet](#page-163-3))**

**[category](#page-159-6)** COM\_AXIS

**[category](#page-159-6)** COM\_AXIS

**[category](#page-137-0)** MAP

**[swAxisIndex](#page-159-4)** 1

**[swAxisIndex](#page-159-4)** 2

<span id="page-102-0"></span>**3.2.2.12 ApplicationArrayDataTypes**

**[category](#page-137-0)** ARRAY

**properties of the [element](#page-121-2)s**

**[maxNumberOfElements](#page-121-5)**

**properties of the [element](#page-121-2)s**

**[maxNumberOfElements](#page-121-5)**

**properties of the [element](#page-121-2)s**

**[maxNumberOfElements](#page-121-5)**

**[category](#page-137-0)** ARRAY

**[category](#page-137-0)** VALUE

**[category](#page-137-0)** ARRAY

**[category](#page-137-0)** MAP

**[arraySizeSemantics](#page-121-4)** [fixedSize](#page-124-1)

**Common [ApplicationArrayDataType](#page-121-1) attributes**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**properties of [ApplicationArrayElement](#page-121-3)**

**[arraySizeSemantics](#page-121-4)** [fixedSize](#page-124-1)

<span id="page-102-2"></span>**[shortName](#page-150-0)** Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels

**[shortName](#page-150-0)** Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels

**[type](#page-122-4)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-101-1)

**Common [ApplicationArrayDataType](#page-121-1) attributes**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**properties of [ApplicationArrayElement](#page-121-3)**

**[category](#page-137-0)** COM\_AXIS

**[arraySizeSemantics](#page-121-4)** [fixedSize](#page-124-1)

**Common [ApplicationArrayDataType](#page-121-1) attributes**

**[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**properties of [ApplicationArrayElement](#page-121-3)**

<span id="page-102-1"></span>**[shortName](#page-150-0)** ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels

**[shortName](#page-150-0)** ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels

<span id="page-102-3"></span>**Table 3.94: ApplicationArrayDataType ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels**

**[shortName](#page-150-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels

**[shortName](#page-150-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels

**Table 3.96: ApplicationArrayDataType Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels**

103 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Table 3.95: ApplicationArrayDataType K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels**

**[type](#page-122-4)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-95-1)

**[type](#page-122-4)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-99-1)

<span id="page-103-0"></span>**3.2.2.13 ApplicationRecordDataTypes**

**[category](#page-137-0)** STRUCTURE **[swCalibrationAccess](#page-163-0)** [notAccessible](#page-159-1)

**[category](#page-137-0)** VALUE

**[type](#page-122-4)** [speedSteps](#page-97-1)

**properties of [ApplicationRecordElement](#page-123-3)**

**[shortName](#page-150-0)** PrimData\_StepsSpeed\_Txt\_sint8

**Table 3.97: ApplicationRecordDataType CMscC\_nvm\_NvBlockATyp**

104 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**properties of the [element](#page-123-2)s**

**Common [ApplicationRecordDataType](#page-123-1) attributes [shortName](#page-150-0)** CMscC\_nvm\_NvBlockATyp

<span id="page-104-0"></span>**3.2.2.14 ModeDeclarationGroups**

<span id="page-104-1"></span>**[shortName](#page-150-0)** Direction

**[initialMode](#page-143-2)** Halt **properties of the [modeDeclaration](#page-143-3)s properties of [ModeDeclaration](#page-143-4) [shortName](#page-150-0)** Backward

**[value](#page-143-5)** 2 **properties of [ModeDeclaration](#page-143-4) [shortName](#page-150-0)** Forward

**[value](#page-143-5)** 1 **properties of [ModeDeclaration](#page-143-4) [shortName](#page-150-0)** Halt **[desc](#page-137-1)** Standstill

**[value](#page-143-5)** 0

**Common [ModeDeclarationGroup](#page-143-1) attributes**

**[category](#page-137-0)** EXPLICIT\_ORDER

**[desc](#page-137-1)** Backward direction

**[desc](#page-137-1)** Forward direction

**Table 3.98: ModeDeclarationGroup Direction**

105 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-105-0"></span>**3.2.2.15 Units**

**Common [Unit](#page-172-0) attributes**

**Common [Unit](#page-172-0) attributes [shortName](#page-150-0)** K

**Common [Unit](#page-172-0) attributes [shortName](#page-150-0)** kg **[desc](#page-137-1)** Mass **[displayName](#page-172-1)** kg **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0 **[physicalDimension](#page-172-4)** [PD\\_kg](#page-107-2)

**Common [Unit](#page-172-0) attributes**

**[shortName](#page-150-0)** NoUnit **[desc](#page-137-1)** No Unit **[displayName](#page-172-1) [offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0

**[physicalDimension](#page-172-4)** [PD\\_NoUnit](#page-107-3)

**[shortName](#page-150-0)** Celsius

**[displayName](#page-172-1)** ◦C **[offsetSiToUnit](#page-172-2)** -273.15 **[factorSiToUnit](#page-172-3)** 1.0 **[physicalDimension](#page-172-4)** [PD\\_K](#page-107-1)

**[desc](#page-137-1)** Degrees Celsius

**[desc](#page-137-1)** Temperature

**[displayName](#page-172-1)** K **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0 **[physicalDimension](#page-172-4)** [PD\\_K](#page-107-1)

<span id="page-105-2"></span>**Table 3.99: Unit Celsius**

<span id="page-105-3"></span>**Table 3.100: Unit K**

<span id="page-105-1"></span>**Table 3.101: Unit kg**

**Table 3.102: Unit NoUnit**

106 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-106-0"></span>**Table 3.103: Unit s**

107 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [Unit](#page-172-0) attributes [shortName](#page-150-0)** s **[desc](#page-137-1)** Time **[displayName](#page-172-1)** s **[offsetSiToUnit](#page-172-2)** 0.0 **[factorSiToUnit](#page-172-3)** 1.0 **[physicalDimension](#page-172-4)** [PD\\_s](#page-108-0)

<span id="page-107-0"></span>**3.2.2.16 PhysicalDimensions**

<span id="page-107-1"></span>**[shortName](#page-150-0)** PD\_K **[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 0 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 1 **[timeExp](#page-148-1)** 0

**Common [PhysicalDimension](#page-147-0) attributes**

**Common [PhysicalDimension](#page-147-0) attributes**

**Common [PhysicalDimension](#page-147-0) attributes [shortName](#page-150-0)** PD\_NoUnit

**[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 0 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 0 **[timeExp](#page-148-1)** 0

**[shortName](#page-150-0)** PD\_kg **[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 1 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 0 **[timeExp](#page-148-1)** 0

<span id="page-107-2"></span>**Table 3.104: PhysicalDimension PD\_K**

<span id="page-107-3"></span>**Table 3.105: PhysicalDimension PD\_kg**

**Table 3.106: PhysicalDimension PD\_NoUnit**

108 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [PhysicalDimension](#page-147-0) attributes**

**Table 3.107: PhysicalDimension PD\_s**

109 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-108-0"></span>**[shortName](#page-150-0)** PD\_s **[currentExp](#page-147-1)** 0 **[lengthExp](#page-147-2)** 0 **[luminousIntensity-](#page-147-3)[Exp](#page-147-3)** <sup>0</sup> **[massExp](#page-147-4)** 0 **[molarAmountExp](#page-147-5)** 0 **[temperatureExp](#page-147-6)** 0 **[timeExp](#page-148-1)** 1

<span id="page-109-1"></span>Calibratable constants; safety level QM. Constants will be located in different memory sections depending on the alignment of the constant.

<span id="page-109-0"></span>**3.2.2.17 SwAddrMethods**

**[memoryAllocation-](#page-156-1)**

**[sectionInitializa](#page-156-2)[tionPolicy](#page-156-2)** -

**[desc](#page-137-1)**

**Common [SwAddrMethod](#page-156-0) attributes [shortName](#page-150-0)** CAL

**[sectionType](#page-157-0)** [calprm](#page-142-1)

**[option](#page-156-3)** safetyQM

**[shortName](#page-150-0)** CODE\_10MS

**[option](#page-156-3)** safetyQM

**[shortName](#page-150-0)** CONST\_SLOW

**Common [SwAddrMethod](#page-156-0) attributes**

**[sectionType](#page-157-0)** [const](#page-142-4)

**[option](#page-156-3)** safetyQM

**[memoryAllocation-](#page-156-1)**

**[sectionInitializa](#page-156-2)[tionPolicy](#page-156-2)** -

**[KeywordPolicy](#page-156-1)** [addrMethodShortName](#page-142-0)

QM.

**[KeywordPolicy](#page-156-1)** [addrMethodShortName](#page-142-0)

**Common [SwAddrMethod](#page-156-0) attributes**

**[sectionType](#page-157-0)** [code](#page-142-3)

**[memoryAllocation-](#page-156-1)**

**[sectionInitializa](#page-156-2)[tionPolicy](#page-156-2)** -

**[KeywordPolicy](#page-156-1)** [addrMethodShortNameAndAlignment](#page-142-2)

**Table 3.108: SwAddrMethod CAL**

**Table 3.109: SwAddrMethod CODE\_10MS**

**[desc](#page-137-1)** Non calibratable constants of ECU-functions called seldom; safety level

**Table 3.110: SwAddrMethod CONST\_SLOW**

110 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-137-1)** Code of ECU-functions called every 10 ms; safety level QM.

<span id="page-110-0"></span>Variables of ECU-functions; safety level QM. Variables will be located in different memory sections depending on the alignment of the variable.

**Common [SwAddrMethod](#page-156-0) attributes [shortName](#page-150-0)** DATA

**[sectionType](#page-157-0)** [var](#page-143-0)

**[tionPolicy](#page-156-2)** INIT

**Common [SwAddrMethod](#page-156-0) attributes**

**[sectionType](#page-157-0)** [var](#page-143-0)

**[memoryAllocation-](#page-156-1)**

**[sectionInitializa-](#page-156-2)**

**[option](#page-156-3)** safetyQM

**[shortName](#page-150-0)** DATA\_NVDAT

**[tionPolicy](#page-156-2)** NO-INIT

**[option](#page-156-3)** nvData, safetyQM

**[KeywordPolicy](#page-156-1)** [addrMethodShortName](#page-142-0)

**[KeywordPolicy](#page-156-1)** [addrMethodShortNameAndAlignment](#page-142-2)

**Table 3.111: SwAddrMethod DATA**

**Table 3.112: SwAddrMethod DATA\_NVDAT**

111 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-137-1)** Variables stored in non-volatile memory; safety level QM.

**[memoryAllocation-](#page-156-1)**

**[sectionInitializa-](#page-156-2)**

**[desc](#page-137-1)**

<span id="page-111-0"></span>**4 Structured Requirements**

• provide additional information for configuration

• provide specification items as requirements

• provide diagnostical requirements

<span id="page-111-1"></span>**4.1 Introductory Show Case**

• provide decomposition of requirements

<span id="page-111-2"></span>**4.1.1 Additional information (M1 parameter)**

targeting to solve this by using the [StructuredReq](#page-155-2).

in figure [4.1](#page-112-0) as importable parameters.

this:

Structured Requirements are available at different sections in the meta model. There exists a clear definition of the elements of [StructuredReq](#page-155-2). Based on these elements a variety of possible use cases can be applied. The following show cases shall illustrate

An OEMs e.g. can specify additional unmapped Ecu Configuration information using Structured Requirements. They are serialized using standardized ARXML. This would ensure a consistent processing of these data by a suitable tooling solution on supplier side. In addition, further validation can be applied to data and lead to a high quality of the exchanged information. No new and additional elements have to be introduced in

The System Template [\[6\]](#page-4-5) defines upstream mappings for a variety of M1 parameters. They are transported by the System Extract or Diagnostic Extract and presented

The show case that an OEM needs to specify a value for not importable M1 parameters (no full mapping specified in AUTOSAR templates) to determine a dedicated behavior, e.g. CanDevErrorDetect which can be enabled by true or disabled by false is illustrated in figure [4.1](#page-112-0) as processable parameters. A tool based processing of these information can increase efficiency and minimize error-proneness. This show case is

112 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the meta model because [StructuredReq](#page-155-2) still provides all needed entities.

<span id="page-112-0"></span>**Figure 4.1: Types of Parameters**

The figure [4.1](#page-112-0) shows further type of parameters; calculated and adjusted parameters;

**Listing 4.1: Example 1 for [StructuredReq](#page-155-2)**

**<L-1 L=**"EN"**>**Switches the development error detection and

113 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

notification on or off. true: detection and notification is enabled. false: detection and notification is disabled.**</L-1>**

<span id="page-112-1"></span>In listing [4.1](#page-112-1) the [StructuredReq](#page-155-2) for CanDevErrorDetect is illustrated.

which exist but are not in the scope of show case.

**<L-4 L=**"EN"**>**CanDevErrorDetect**</L-4>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

**<STRUCTURED-REQ SI=**"UNMAPPED\_ECUC"**> <SHORT-NAME>**CAN\_00001**</SHORT-NAME>**

**<LONG-NAME>**

**</LONG-NAME>**

**<DESCRIPTION> <LIST>**

**<P>**

**</P> </ITEM>**

**<P>**

**</P> </ITEM>**

**<P>**

**</P> <P>**

**</P> <P>**

**</P> </ITEM>**

**<DATE>**2018-03-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

**<IMPORTANCE>**High**</IMPORTANCE>**

**<ITEM SI=**"Guideline"**>**

**<ITEM SI=**"ARVersion"**>**

**<ITEM SI=**"SupplierSetting"**>**

**<L-1 L=**"FOR-ALL"**>**FALSE**</L-1>**

**<L-1 L=**"FOR-ALL"**>**4.2.2**</L-1>**

**<L-1 L=**"FOR-ALL"**>**4.3.0**</L-1>**

**<L-1 L=**"FOR-ALL"**>**4.4.0**</L-1>**

**<TYPE>**valid**</TYPE>**

**<ITEM SI=**"ValueRange"**>**

**<L-1 L=**"FOR-ALL"**>**TRUE**</L-1>**

**<L-1 L=**"FOR-ALL"**>**FALSE**</L-1>**

**<L-1 L=**"EN"**>**preconfigured/default**</L-1>**

<span id="page-113-0"></span>where the ValueRange is speccified using a [DataConstr](#page-129-1).

<span id="page-113-1"></span>The corresponding [DataConstr](#page-129-1) is shown in the listing [4.3.](#page-113-1)

**<SHORT-NAME>**Range\_Boolean**</SHORT-NAME>**

**<LOWER-LIMIT>**TRUE**</LOWER-LIMIT> <UPPER-LIMIT>**FALSE**</UPPER-LIMIT>**

The same data can also be rendered in the table [4.1.](#page-114-1)

**<XREF><REFERRABLE-REF DEST=**"DATA-CONSTR"**>**/OEM/

**<L-1 L=**"EN"**>**The feature development error detection shall be

For illustrative reasons the following listing [4.2](#page-113-0) only contains a subset of the example

**Listing 4.2: Example 2 for ValueRange in [StructuredReq](#page-155-2)**

**Listing 4.3: Example 2 for [DataConstr](#page-129-1)**

114 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

ImplementationDataTypes/DataConstrs/Range\_Boolean**</REFERRABLE-**

will be no side effects from this code.**</L-1>**

disabled for production code else it has to be ensured that there

**<P>**

**</P> <P>**

**</P> </ITEM> </LIST> </DESCRIPTION> <RATIONALE> <P>**

**</P> </RATIONALE> <USE-CASE> <P>**

**</P> </USE-CASE> </STRUCTURED-REQ>**

**<P>**

**</P> </ITEM>**

**<DATA-CONSTR>**

**</DATA-CONSTR>**

**<DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <PHYS-CONSTRS>**

**</PHYS-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>**

**<ITEM SI=**"ValueRange"**>**

**<L-1 L=**"FOR-ALL"**>**

**REF></XREF></L-1>**

shall be disabled for production code else it has to be ensured that there will be no side

*Rational* The feature development error detection

effects from this code.

<span id="page-114-1"></span>*ReqID* CAN\_00001 CanDevErrorDetect *Setting* FALSE *Use Case* preconfigured/default 4.2.2, 4.3.0, 4.4.0 *Range* FALSE, TRUE

**Table 4.1: [StructuredReq](#page-155-2) of CanDevErrorDetect**

AUTOSAR uses [StructuredReq](#page-155-2) within AUTOSAR RS documents [TPS\_STDT\_- 00060]. They are automatically generated based on the specification generation process. Theses specification items use the attributes of [StructuredReq](#page-155-2) including [Traceable](#page-172-5), to realize the up tracing. A dedicated example is illustrated in [4.4](#page-114-2) this.

**Listing 4.4: Example for [StructuredReq](#page-155-2) in RS AUTOSAR Specification**

**<L-4 L=**"EN"**>**Exclusion of signals from a specific physical line**</L-4>**

**<TRACE-REF BASE=**"ArTrace" **DEST=**"TRACEABLE"**>**RS\_Main\_00150**</TRACE-REF> <TRACE-REF BASE=**"ArTrace" **DEST=**"TRACEABLE"**>**RS\_Main\_00030**</TRACE-REF>**

**<L-1 L=**"EN"**>**The System Constraint Description shall be able to describe that signals have not to be mapped to a specific

**<L-1 L=**"EN"**>**Some physical lines can result unsuitable (too slow, unsafe communication protocol, etc.) for the transmission of

**<L-1 L=**"EN"**>**Most of power train signals cannot be mapped to a low speed CAN bus, due to their timing requirements.**</L-1>**

115 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Switches the development error detection and notification on or off. true: detection and notification is enabled. false: detection and notification is disabled.

<span id="page-114-0"></span>**4.1.2 Specification items as requirements**

**<SHORT-NAME>**RS\_SYST\_00020**</SHORT-NAME>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

**<ISSUED-BY>**WP Methodology&Templates**</ISSUED-BY>**

*Description*

<span id="page-114-2"></span>**<STRUCTURED-REQ>**

**<LONG-NAME>**

**</LONG-NAME>**

**<TRACE-REFS>**

**</TRACE-REFS>**

**<DESCRIPTION>**

**</DESCRIPTION> <RATIONALE> <P>**

**<P>**

**</P>**

**</P> </RATIONALE> <USE-CASE> <P>**

**</P> </USE-CASE>**

**<DATE>**2004-10-29**</DATE>**

**<IMPORTANCE>**medium**</IMPORTANCE>**

physical line.**</L-1>**

some specific signals.**</L-1>**

**<TYPE>**valid**</TYPE>**

**<CONFLICTS> <P>**

**<SUPPORTING-MATERIAL>**

**</SUPPORTING-MATERIAL>**

<span id="page-115-0"></span>**4.1.3 Diagnostic requirements**

**<INTRODUCTION>**

**<DIAGNOSTIC-ACCESS-PERMISSION>**

**<STRUCTURED-REQ>**

**[cessPermission](#page-130-2)**

**<L-1 L=**"EN"**>**--**</L-1>**

**<L-1 L=**"EN"**>**--**</L-1>**

**</P> </CONFLICTS>**

**<P>**

**</P>**

**<REMARK> <P>**

**</P> </REMARK> </STRUCTURED-REQ>**

**<L-1 L=**"EN"**>**None identified.**</L-1>**

the specification the up traces appear as links below the table.

The [Traceable](#page-172-5) is realized by the tags <TRACE-REF>s in inside <TRACE-REFS>. In

**Figure 4.2: Spec item represented by [StructuredReq](#page-155-2)**

Using [StructuredReq](#page-155-2) a complete requirements description and tracing is available.

In this context the [StructuredReq](#page-155-2) is embedded in [DiagnosticAccessPermis-](#page-130-2)

**Listing 4.5: Example for the definition of pre- and run-conditions for [DiagnosticAc-](#page-130-2)**

116 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[sion](#page-130-2). Mainly the description of the two conditions are shown here.

**<SHORT-NAME>**exampleAccessPermission**</SHORT-NAME>**

**<SHORT-NAME>**precondition**</SHORT-NAME>**

**<CATEGORY>**DIAG\_ACCESS\_PERM\_PRE\_COND**</CATEGORY>**

**<CATEGORY>**DIAG\_ACCESS\_PERM\_RUN\_COND**</CATEGORY>**

**<DIAGNOSTIC-SESSION-REF DEST=**"DIAGNOSTIC-SESSION"**>**/AUTOSAR/ UseCase\_230/ExampleSession**</DIAGNOSTIC-SESSION-REF>**

**<SECURITY-LEVEL-REF DEST=**"DIAGNOSTIC-SECURITY-LEVEL"**>**/AUTOSAR/ UseCase\_230/ExampleSecurityLevel**</SECURITY-LEVEL-REF>**

condition**</L-1>**

**<SHORT-NAME>**runcondition**</SHORT-NAME>**

condition**</L-1>**

The [StructuredReq](#page-155-2) can also be used for decomposition of requirements.

<span id="page-116-1"></span>**Figure 4.3: Decomposition of [StructuredReq](#page-155-2)**

In figure [4.3](#page-116-1) the StructuredReqB has an upstream requirement to StructuredReqA realized by [Traceable](#page-172-5) using <TRACE-REF>. The StructuredReqB itself is decomposed by StructuredReqB1 and StructuredReqB2. This is realized by the

117 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<L-1 L=**"EN"**>**This is a textual description of a pre-

**<L-1 L=**"EN"**>**This is a textual description of a run-

**<DESCRIPTION> <P>**

**</P> </DESCRIPTION> </STRUCTURED-REQ> <STRUCTURED-REQ>**

> **<DESCRIPTION> <P>**

**</P> </DESCRIPTION> </STRUCTURED-REQ>**

**<DIAGNOSTIC-SESSION-REFS>**

**</DIAGNOSTIC-SESSION-REFS> <SECURITY-LEVEL-REFS>**

**</SECURITY-LEVEL-REFS> </DIAGNOSTIC-ACCESS-PERMISSION>**

<span id="page-116-0"></span>**4.1.4 Decomposition of requirements**

**</INTRODUCTION>**

attribute dependencies of [StructuredReq](#page-155-2). It contains two <TRACE>s which in turn

**Listing 4.6: Example for decomposition of [StructuredReq](#page-155-2)**

use <TRACE-REF> again.

**<STRUCTURED-REQ>**

**<SHORT-NAME>**A**</SHORT-NAME>**

**<IMPORTANCE>**High**</IMPORTANCE>**

**<SHORT-NAME>**B**</SHORT-NAME>**

**<DATE>**2019-07-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

**<IMPORTANCE>**High**</IMPORTANCE>**

**<TYPE>**valid**</TYPE>**

**<LONG-NAME>**

**</LONG-NAME>**

**<TRACE-REFS>**

**</TRACE-REFS>**

**<LONG-NAME>**

**</LONG-NAME>**

**<TRACE-REFS>**

**</TRACE-REFS>**

**<SHORT-NAME>**B1**</SHORT-NAME>**

**<IMPORTANCE>**High**</IMPORTANCE>**

**<DATE>**2019-07-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

**<TYPE>**valid**</TYPE>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

**</TRACE> <TRACE>**

**</TRACE> </DEPENDENCIES> </STRUCTURED-REQ> <STRUCTURED-REQ>**

**<DATE>**2019-07-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

**<TYPE>**valid**</TYPE>**

**</STRUCTURED-REQ> <STRUCTURED-REQ>**

**<TRACE-REFS>**

**</TRACE-REFS>**

**<DEPENDENCIES> <TRACE>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

**<SHORT-NAME>**DECOMPB1**</SHORT-NAME>**

**<CATEGORY>**DECOMPOSITION**</CATEGORY>**

**<SHORT-NAME>**DECOMPB2**</SHORT-NAME>**

**<CATEGORY>**DECOMPOSITION**</CATEGORY>**

DecompositionExample/A**</TRACE-REF>**

**<TRACE-REF DEST=**"STRUCTURED-REQ"**>**OEM/Documentation/

**<L-4 L=**"EN"**>**Decomposition element 1**</L-4>**

DecompositionExample/B1**</TRACE-REF>**

**<L-4 L=**"EN"**>**Decomposition element 2**</L-4>**

DecompositionExample/B2**</TRACE-REF>**

**<TRACE-REF DEST=**"STRUCTURED-REQ"**>**OEM/Documentation/

**<TRACE-REF DEST=**"STRUCTURED-REQ"**>**OEM/Documentation/

118 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**</STRUCTURED-REQ> <STRUCTURED-REQ>**

**</STRUCTURED-REQ>**

**<SHORT-NAME>**B2**</SHORT-NAME>**

**<IMPORTANCE>**High**</IMPORTANCE>**

**<DATE>**2019-07-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

**<TYPE>**valid**</TYPE>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

119 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-119-0"></span>**A Mentioned Class Tables**

<span id="page-119-2"></span>packages of course).

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Class* **ARPackage**

*[Referrable](#page-150-2)*

*Class ARElement* (abstract)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, [AliasNameSet,](#page-120-0) ApplicationPartition, *AutosarData*

<span id="page-119-1"></span>**Table A.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*,

5

120 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Type*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, BswModuleDescription, BswModule Entry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, [CompuMethod,](#page-127-0) ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, CpSoftwareCluster, CpSoftwareClusterBinaryManifest Descriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResourcePool, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, [DataConstr,](#page-129-1) DataExchangePoint, Data TransformationSet, [DataTypeMappingSet,](#page-130-0) *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, Documentation, E2EProfileCompatibilityProps, EcucDefinitionCollection, EcucDestinationUriDefSet, [EcucModuleConfigurationValues,](#page-132-0) EcucModuleDef, [EcucValueCollection,](#page-133-0) End ToEndProtectionSet, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, EvaluatedVariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, [FlatMap,](#page-135-0) GeneralPurposeConnection, Hw Category, HwElement, HwType, IPSecConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, Ids Design, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, Life CycleInfoSet, LifeCycleStateDefinitionGroup, McFunction, McGroup, [ModeDeclarationGroup,](#page-143-1) Mode DeclarationMappingSet, [PhysicalDimension,](#page-147-0) PhysicalDimensionMappingSet, *[PortInterface](#page-148-2)*, PortInterface MappingSet, PortPrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, SignalServiceTranslationPropsSet, SomeipSd ClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroup TimingConfig, SomeipSdServerServiceInstanceConfig, [SwAddrMethod,](#page-156-0) SwAxisType, *[SwComponent](#page-160-0) [Type](#page-160-0)*, SwRecordLayout, SwSystemconst, SwSystemconstantValueSet, SwcBswMapping, [System,](#page-169-0) SystemSignal, SystemSignalGroup, TDCpSoftwareClusterMappingSet, TcpOptionFilterSet, *Timing Extension*, TlvDataIdDefinitionSet, TransformationPropsSet, [Unit,](#page-172-0) [UnitGroup,](#page-173-2) ViewMapSet

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=element.shortName, element.variation

the basis for all relative references within the package. The base needs to be selected according to the base

atp.Splitkey=arPackage.shortName, arPackage.variation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

4

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

<span id="page-120-0"></span>**Table A.2: ARPackage**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example be an input to the

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

<span id="page-120-1"></span>**Table A.3: AliasNameSet**

aliasName AliasNameAssignment 1..\* aggr AliasNames contained in the AliasNameSet.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::AnyInstanceRef

instance ref. Refer to the superclass notes for more details.

*Note* Describes a reference to any instance in an AUTOSAR model. This is the most generic form of an

5

121 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=30

xml.sequenceOffset=20

xml.sequenceOffset=10

attribute within the references. **Stereotypes:** atpSplitable

atp.Splitkey=referenceBase.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=aliasName.shortLabel, aliasName.variation

arPackage [ARPackage](#page-119-1) \* aggr This represents a sub package within an ARPackage,

element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AliasNameSet**

*Class* **AnyInstanceRef**

*Base ARObject*, *AtpInstanceRef*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

**Tags:**atp.recommendedPackage=AliasNameSets

*Referrable*, *PackageableElement*, *[Referrable](#page-150-2)*

A2L-Generator.

4

**Stereotypes:** atpDerived

instance ref.

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

String 0..1 attr Specifies the profile which the array will follow if it is a

variable size array.

an interpolation routine.

0..1 attr The way how the size of the array is handled.

size shall be interpreted.

**Stereotypes:** atpVariation

symbolic name.

PositiveInteger 0..1 attr The maximum number of elements that the array can contain.

**Table A.6: ApplicationArrayElement**

122 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0..1 attr This attribute controls how the information about the array

0..1 ref This reference can be taken to assign a CompuMethod of

**Tags:**vh.latestBindingTime=preCompileTime

category TEXTTABLE to the array. The texttable entries associate a textual value to an index number such that the element with that index number is represented by a

0..1 aggr This association implements the concept of an array

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

base AtpClassifier 1 ref This is the base from which navigation path begins.

contextElement AtpFeature \* ref This is one step in the navigation path specified by the

<span id="page-121-1"></span>**Table A.4: AnyInstanceRef**

<span id="page-121-0"></span>target AtpFeature 1 ref This is the target of the instance ref.

*Note* An application data type which is an array, each element is of the same application data type.

*Base [ARElement](#page-119-2)*, *ARObject*, *[ApplicationCompositeDataType](#page-122-0)*, *[ApplicationDataType](#page-122-1)*, *AtpBlueprint*, *Atp*

<span id="page-121-3"></span>**Table A.5: ApplicationArrayDataType**

*Base ARObject*, *[ApplicationCompositeElementDataPrototype](#page-122-3)*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-129-0)*,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of the elements of an application array data type.

*[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

ArraySizeHandling

[ArraySizeSemantics](#page-124-2)

*Referrable*, *PackageableElement*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

*Class* **AnyInstanceRef**

*Class* **ApplicationArrayDataType**

dynamicArray SizeProfile

arraySize Handling

arraySize Semantics

<span id="page-121-5"></span>maxNumberOf Elements

<span id="page-121-2"></span>element [ApplicationArray](#page-121-3)

[Element](#page-121-3)

*Class* **ApplicationArrayElement**

Enum

<span id="page-121-4"></span>[Enum](#page-124-2)

indexDataType [ApplicationPrimitive](#page-122-2) [DataType](#page-122-2)

*Class ApplicationCompositeDataType* (abstract)

*Subclasses* [ApplicationArrayDataType,](#page-121-1) [ApplicationRecordDataType](#page-123-1) *Attribute Type Mult. Kind Note* – – – – –

*Class ApplicationCompositeElementDataPrototype* (abstract)

*Subclasses* [ApplicationArrayElement,](#page-121-3) [ApplicationRecordElement](#page-123-3) *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses [ApplicationCompositeDataType](#page-122-0)*, [ApplicationPrimitiveDataType](#page-122-2)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Attribute Type Mult. Kind Note* – – – – –

*Note* A primitive data type defines a set of allowed values.

*[Referrable](#page-150-2)*

Refs.

*Class ApplicationDataType* (abstract)

Types only.

*Class* **ApplicationPrimitiveDataType**

*[Referrable](#page-150-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for all application data types composed of other data types.

*Base [ARElement](#page-119-2)*, *ARObject*, *[ApplicationDataType](#page-122-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

**Table A.7: ApplicationCompositeDataType**

*Note* This class represents a data prototype which is aggregated within a composite application data type

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-129-0)*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

<span id="page-122-1"></span>**Table A.8: ApplicationCompositeElementDataPrototype**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2)*

<span id="page-122-2"></span>**Table A.9: ApplicationDataType**

*Base [ARElement](#page-119-2)*, *ARObject*, *[ApplicationDataType](#page-122-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

5

123 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*AutosarDataType*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*,

<span id="page-122-4"></span>type [ApplicationDataType](#page-122-1) 0..1 tref This represents the corresponding data type.

<span id="page-122-0"></span>*AutosarDataType*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*,

(record or array). It is introduced to provide a better distinction between target and context in instance

<span id="page-122-3"></span>**Stereotypes:** isOfType

4

<span id="page-123-1"></span>**Table A.10: ApplicationPrimitiveDataType**

*Note* An application data type which can be decomposed into prototypes of other application data types.

*Base [ARElement](#page-119-2)*, *ARObject*, *[ApplicationCompositeDataType](#page-122-0)*, *[ApplicationDataType](#page-122-1)*, *AtpBlueprint*, *Atp*

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

Type.

<span id="page-123-3"></span>**Table A.11: ApplicationRecordDataType**

*Base ARObject*, *[ApplicationCompositeElementDataPrototype](#page-122-3)*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-129-0)*,

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

**Table A.12: ApplicationRecordElement**

*Base [ARElement](#page-119-2)*, *ARObject*, *[AtomicSwComponentType](#page-124-3)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

5

124 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

\* aggr Specifies an element of a record.

**Stereotypes:** atpVariation

therefore be ignored.

<span id="page-123-0"></span>receiving end.

*Type*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2)*, *[Sw](#page-160-0)*

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a ApplicationrecordData

enclosing ApplicationRecordElement as optional. This means the that, at runtime, the ApplicationRecord Element may or may not have a valid value and shall

The underlying runtime software provides means to set the ApplicationRecordElement as not valid at the sending end of a communication and determine its validity at the

**Tags:**vh.latestBindingTime=preCompileTime

*Class* **ApplicationPrimitiveDataType**

*Class* **ApplicationRecordDataType**

<span id="page-123-2"></span>element (ordered)

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of one particular element of an application record data type.

*[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:**atp.recommendedPackage=SwComponentTypes

*Attribute Type Mult. Kind Note*

*Referrable*, *PackageableElement*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

[ApplicationRecord](#page-123-3)

[Element](#page-123-3)

*Class* **ApplicationRecordElement**

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-160-0)*

4

<span id="page-124-2"></span>**Table A.13: ApplicationSwComponentType**

*Note* This type controls how the information about the number of elements in an ApplicationArrayDataType

<span id="page-124-1"></span>fixedSize This means that the ApplicationArrayDataType will always have a fixed number of elements.

variableSize This implies that the actual number of elements in the ApplicationArrayDataType might vary at

<span id="page-124-0"></span>**Table A.14: ArraySizeSemanticsEnum**

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in the context of a

<span id="page-124-3"></span>**Table A.15: AssemblySwConnector**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

125 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2)*, *[SwComponentType](#page-160-0) Subclasses* [ApplicationSwComponentType,](#page-123-0) ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*,

run-time. The value of arraySize represents the maximum number of elements in the array.

0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

InstanceRef

InstanceRef

**InstanceRef implemented by:**PPortInComposition

**InstanceRef implemented by:**RPortInComposition

*Class* **ApplicationSwComponentType**

*Enumeration* **ArraySizeSemanticsEnum**

*Literal Description*

*Class* **AssemblySwConnector**

provider AbstractProvidedPort Prototype

requester AbstractRequiredPort Prototype

*Attribute Type Mult. Kind Note* – – – – –

is to be interpreted.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mult. Kind Note*

CompositionSwComponentType.

*[Referrable](#page-150-2)*, *SwConnector Attribute Type Mult. Kind Note*

*Class AtomicSwComponentType* (abstract)

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:**atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

<span id="page-125-0"></span>**Stereotypes:** isOfType

\* aggr The instantiated components that are part of this

they are not scheduled by the RTE.

extract during the ECU integration.

composition. The aggregation of SwComponentPrototype is subject to variability with the purpose to support the conditional existence of a SwComponentPrototype. Please be aware: if the conditional existence of Sw ComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in in that

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

5

<span id="page-125-2"></span>internalBehavior [SwcInternalBehavior](#page-166-1) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses* ArgumentDataPrototype, [ParameterDataPrototype,](#page-145-2) [VariableDataPrototype](#page-173-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

structures of software-components can be created. **Tags:**atp.recommendedPackage=SwComponentTypes

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

<span id="page-125-4"></span>**Table A.16: AtomicSwComponentType**

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-129-0)*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

**Table A.17: AutosarDataPrototype**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

126 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2)*, *[SwComponentType](#page-160-0)*

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical

<span id="page-125-1"></span>type AutosarDataType 0..1 tref This represents the corresponding data type.

*Class AtomicSwComponentType* (abstract)

*Class AutosarDataPrototype* (abstract)

*Class* **CompositionSwComponentType**

component [SwComponent](#page-160-1)

<span id="page-125-3"></span>[Prototype](#page-160-1)

4 The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier

atp.Splitkey=component.shortName, component.variation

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

for filling the internal structure.

vh.latestBindingTime=postBuild

Details are refined by subclasses.

**Stereotypes:** atpSplitable; atpVariation

4

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

**Tags:**

**Tags:**

Spec.

[DataTypeMappingSet](#page-130-0) \* ref Reference to the DataTypeMapping to be applied for the

Types.

**Tags:**

**Table A.18: CompositionSwComponentType**

127 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

compatibility.

**Stereotypes:** atpSplitable

**Tags:**atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

Point.shortLabel

Point.shortLabel

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

InstantiationRTEEvent

Props

constantValue Mapping

dataType Mapping

instantiation RTEEventProps

*Class* **CompuConstTextContent**

*Class* **CompuMethod**

*Class* **CompuRationalCoeffs**

*Base ARObject*

compu Denominator

compu Numerator

*Package* M2::MSR::AsamHdo::ComputationMethod

<span id="page-127-3"></span>CompuNominator Denominator

<span id="page-127-2"></span>CompuNominator Denominator

nominator and denominator.

*Attribute Type Mult. Kind Note*

<span id="page-127-1"></span>compuInternal ToPhys

compuPhysTo Internal

*Base ARObject*, *CompuConstContent*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the textual content of a scale.

<span id="page-127-4"></span>vt VerbatimString 0..1 attr This represents a textual constant in the computation

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit [Unit](#page-172-0) 0..1 ref This is the physical unit of the Physical values for which

**Table A.20: CompuMethod**

*Note* This meta-class represents the ability to express a rational function by specifying the coefficients of

**Table A.21: CompuRationalCoeffs**

128 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

formula how the internal value corresponds to its physical pendant.

**Tags:**atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-150-2)*

<span id="page-127-0"></span>**Table A.19: CompuConstTextContent**

method.

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

Compu 0..1 aggr This represents the computation from physical values to

the internal values.

calibration tools.

**Tags:**xml.sequenceOffset=80

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=20

the CompuMethod applies. **Tags:**xml.sequenceOffset=30

0..1 aggr This is the denominator of the expression. **Tags:**xml.sequenceOffset=30

0..1 aggr This is the numerator of the rational expression. **Tags:**xml.sequenceOffset=20

displayed e.g. in documents or measurement and

*Attribute Type Mult. Kind Note*

*Class* **CompuScale**

*Base ARObject*

desc MultiLanguageOverview Paragraph

compuInverse Value

compuScale Contents

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

<span id="page-128-0"></span>lowerLimit Limit 0..1 attr This specifies the lower limit of the scale.

CompuConst 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale. **Tags:**

**Tags:**

mask PositiveInteger 0..1 attr In difference to all the other computational methods every

shortLabel Identifier 0..1 attr This element specifies a short name for the particular

<span id="page-128-2"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code generators to get

**Table A.22: CompuScale**

129 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-128-1"></span>upperLimit Limit 0..1 attr This specifies the upper limit of a of the scale.

the case that the scale is not reversible per se.

**Tags:**xml.sequenceOffset=60

0..1 aggr <desc> represents a general but brief description of the

vh.latestBindingTime=preCompileTime

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

be summed up. The sum is finally transmitted. The processing has to be done in order of the

**Tags:**xml.sequenceOffset=30

**Stereotypes:** atpVariation

xml.sequenceOffset=40

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:**xml.sequenceOffset=35

programming language identifier. **Tags:**xml.sequenceOffset=20

unique within the generation context. **Tags:**xml.sequenceOffset=25

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=50

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

object in question.

*Class* **DataConstr**

*Class* **DataConstrRule**

*Class DataPrototype* (abstract)

swDataDef Props

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express one specific data constraint rule.

*Note* This meta-class represents the ability to specify constraints on data. **Tags:**atp.recommendedPackage=DataConstrs

<span id="page-129-1"></span>*Referrable*, *PackageableElement*, *[Referrable](#page-150-2)*

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

dataConstrRule [DataConstrRule](#page-129-3) \* aggr This is one particular rule within the data constraints.

<span id="page-129-3"></span>**Table A.23: DataConstr**

constrLevel Integer 0..1 attr This attribute describes the category of a constraint. One

internalConstrs InternalConstrs 0..1 aggr Describes the limitations applicable on the internal

<span id="page-129-2"></span>physConstrs [PhysConstrs](#page-146-2) 0..1 aggr Describes the limitations applicable on the physical

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses [ApplicationCompositeElementDataPrototype](#page-122-3)*, *[AutosarDataPrototype](#page-125-4)*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

<span id="page-129-0"></span>**Table A.24: DataConstrRule**

**Table A.25: DataPrototype**

130 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

messages.

[SwDataDefProps](#page-161-1) 0..1 aggr This property allows to specify data definition properties

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

of its functions is in the area of constraint violation, where it can be used from a certain level, to produce error

The lower the level, the more stringent the check.

domain (as opposed to the physical domain).

domain (as opposed to the internal domain).

Used to distinguish hard or soft limits. **Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=30

which apply on data prototype level.

*Class* **DataTypeMap**

*Base ARObject*

applicationData

implementation DataType

modeRequest TypeMap

diagnostic Session

environmental Condition

Type

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:**atp.recommendedPackage=DataTypeMappingSets

*Referrable*, *PackageableElement*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

*Attribute Type Mult. Kind Note*

EnvironmentalCondition

<span id="page-130-1"></span>ImplementationDataType.

AbstractImplementation

DataType

*Class* **DiagnosticAccessPermission**

Diagnostic

*Class* **DataTypeMappingSet**

*Attribute Type Mult. Kind Note*

*Note* This class represents the relationship between ApplicationDataType and its implementing Abstract

[ApplicationDataType](#page-122-1) 0..1 ref This is the corresponding ApplicationDataType

<span id="page-130-0"></span>**Table A.26: DataTypeMap**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

dataTypeMap [DataTypeMap](#page-130-1) \* aggr This is one particular association between an Application

<span id="page-130-2"></span>**Table A.27: DataTypeMappingSet**

*Note* This represents the specification of whether a given service can be accessed according to the existence

of information that are put into context for the purpose of checking for access rights.

*Base [ARElement](#page-119-2)*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

securityLevel DiagnosticSecurityLevel \* ref This represents the associated DiagnosticSecurityLevels **Table A.28: DiagnosticAccessPermission**

131 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

of meta-classes referenced by a particular DiagnosticAccessPermission.

**Tags:**atp.recommendedPackage=DiagnosticAccessPermissions

*Referrable*, *PackageableElement*, *[Referrable](#page-150-2)*

Type.

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

In other words, this meta-class acts as a mapping element between several (otherwise unrelated) pieces

DiagnosticSession \* ref This represents the associated DiagnosticSessions

0..1 ref This represents the environmental conditions associated

with the access permission.

0..1 ref This is the corresponding AbstractImplementationData

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

IPduGroups are applicable for which Communication

Instance via the top level ISignalIPduGroup.

ConsumedProvidedServiceInstanceGroups are

IPdu Groups are applicable for which Communication

allowed range of numerical values. The Client Identifier of the transaction handle is generated by the client RTE for

FunctionRouteSignals of the AUTOSAR COM module in

FunctionRx of the AUTOSAR COM module in seconds.

FunctionTx of the AUTOSAR COM module in seconds.

minimum delay time monitoring for cyclic and repeated transmissions (TransmissionModeTiming has cyclic Timing assigned or eventControlledTiming with numberOf

\* ref With this reference it is possible to identify which

applicable for which ECUInstance. **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=postBuild

inter-Ecu Client/Server communication.

Only top level ISignalIPduGroups shall be referenced by an EcuInstance. If an ISignalIPduGroup contains other ISignalIPduGroups than these contained ISignalIPdu Groups shall not be referenced by the EcuInstance. Contained ISignalIPduGroups are associated to an Ecu

*Class* **EcuInstance**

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

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

**Tags:**atp.recommendedPackage=EcuInstances

*Element*, *[Referrable](#page-150-2)*

ConsumedProvided ServiceInstanceGroup

*Attribute Type Mult. Kind Note*

<span id="page-131-0"></span>reference to an ECU specified with the ECU resource description.

*Note* ECUInstances are used to define the ECUs used in the topology. The type of the ECU is defined by a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *Packageable*

clientIdRange ClientIdRange 0..1 aggr Restriction of the Client Identifier for this Ecu to an

dltConfig DltConfig 0..1 aggr Describes the Dlt configuration on this EcuInstance.

5

132 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

doIpConfig DoIpConfig 0..1 aggr DoIp configuration on this EcuInstance.

ISignalIPduGroup \* ref With this reference it is possible to identify which ISignal

PdurIPduGroup \* ref With this reference it is possible to identify which PduR

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

Boolean 0..1 attr Enables for the Com module of this EcuInstance the

Repetitions > 0).

1..\* aggr CommunicationControllers of the ECU. **Stereotypes:** atpVariation

**Tags:**atp.Status=draft

\* aggr All channels controlled by a single controller. **Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=postBuild

**Tags:**vh.latestBindingTime=postBuild

seconds.

Connector/ ECU.

Connector/ ECU.

based on VLAN and/or CouplingPort.pncMapping shall be performed for this EcuInstance. If not defined the

available PNCs will be woken up as soon as a channel wakeup occurs. This is ensured by adding all PNCs to all channel wakeup sources during upstream mapping.

reset time is valid for the reset of PN requests in the EIRA

• true: sleep mode is supported • false: sleep mode is not supported Note: This flag may only be set to "true" if the feature is supported by both hardware and basic software.

4

pnResetTime TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

tcpIpIcmpProps EthTcpIpIcmpProps 0..1 ref EcuInstance specific ICMP (Internet Control Message

v2xSupported V2xSupportEnum 0..1 attr This attribute is used to control the existence of the V2X

Boolean 1 attr Driver support for wakeup over Bus.

<span id="page-132-0"></span>**Table A.29: EcuInstance**

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as the RTE and ECU

As part of the BSW module description, the EcucModuleConfigurationValues element has two different

The recommendedConfiguration contains parameter values recommended by the BSW module vendor.

These two EcucModuleConfigurationValues are used when the base EcucModuleConfigurationValues

The preconfiguredConfiguration contains values for those parameters which are fixed by the

(as part of the base ECU configuration) is created to fill parameters with initial values.

5

133 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:**atp.recommendedPackage=EcucModuleConfigurationValuess

*Base [ARElement](#page-119-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *Packageable*

tcpIpProps EthTcpIpProps 0..1 ref EcuInstance specific TcpIp Stack attributes.

partition EcuPartition \* aggr Optional definition of Partitions within an Ecu.

Boolean 0..1 attr Defines whether the derivation of SwitchPortGroups

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Boolean 0..1 attr If this parameter is available and set to true then all

derivation shall not be done.

PNC\_PREPARE\_SLEEP.

and in the ERA.

Protocol) attributes

stack on the given EcuInstance.

Boolean 1 attr Specifies whether the ECU instance may be put to a "low power mode"

*Class* **EcuInstance**

ethSwitchPort Group Derivation

pncPrepare SleepTimer

sleepMode Supported

wakeUpOver BusSupported

*Class* **EcucModuleConfigurationValues**

Infrastructure.

*Element*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

roles:

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

implementation and cannot be changed.

pnc Synchronous Wakeup

4

configuration.

**Tags:**

based on.

BswImplementation 0..1 ref Referencing the BSW module description, which this

information.

Boolean 0..1 attr Indicates whether a module implementation has or plans

<span id="page-133-0"></span>**Table A.30: EcucModuleConfigurationValues**

*Base [ARElement](#page-119-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *Packageable*

5

134 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

container.variationPoint.shortLabel vh.latestBindingTime=postBuild xml.sequenceOffset=10

specific module configuration. **Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=-10

0..1 attr Specifies the kind of deliverable this EcucModule

Time, VariantPostBuild.

semantics shall be assumed.

atp.Splitkey=container.definition, container.shortName,

ConfigurationValues element. Typically, this is a vendor

Parameter definition to which this values conform to / are

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules between the definition and value revision labels is up to the module's vendor.

ConfigurationValues element provides. If this element is not used in a particular role (e.g. preconfigured Configuration or recommendedConfiguration) then the value shall be one of VariantPreCompile, VariantLink

EcucModuleConfigurationValues element is configuring. This is optional because the EcucModuleConfiguration Values element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common" published

to have (i.e., introduced at link or post-build time) new post-build variation points. TRUE means yes, FALSE means no. If the attribute is not defined, FALSE

container EcucContainerValue \* aggr Aggregates all containers that belong to this module

definition EcucModuleDef 0..1 ref Reference to the definition of this EcucModule

ecucDefEdition RevisionLabelString 0..1 attr This is the version info of the ModuleDef ECUC

*Class* **EcucModuleConfigurationValues**

EcucConfiguration VariantEnum

implementation ConfigVariant

postBuildVariant

*Class* **EcucValueCollection**

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-150-2)*

*Note* This represents the anchor point of the ECU configuration description. **Tags:**atp.recommendedPackage=EcucValueCollections

Used

module Description

\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpVariation

Configuration Description.

**Tags:**vh.latestBindingTime=preCompileTime

relevant for the ECU configured with that ECU

only, if the FlatMap is used in the context of an ECU

**InstanceRef implemented by:**[AnyInstanceRef](#page-120-1)

the utilization of RTE Implementation Plug-in.

memory location described by this FlatInstanceDescriptor. It applies to use case where one upstream object results in multiple downstream objects, e.g. ModeDeclaration GroupPrototypes which are measurable. In this case the RTE will provide locations for current mode, previous

particular SwcInternalBehavior. **Tags:**xml.sequenceOffset=40

mode and next mode.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=rtePluginProps

The reference shall be such that it uniquely defines the object instance. For example, if a data prototype is declared as a role within an SwcInternalBehavior, it is not enough to state the SwcInternalBehavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying instance of the component prototype and the Atomic SoftwareComponentType, which is refered by the

4

ecuExtract [System](#page-169-0) 0..1 ref Represents the extract of the System Configuration that is

<span id="page-134-0"></span>**Table A.31: EcucValueCollection**

*Note* Represents exactly one node (e.g. a component instance or data element) of the instance tree of a

instance to a flat representation and assign a unique name (shortName) to it.

• Specify unique names of measurable data to be used by MCD tools • Specify unique names of calibration data to be used by MCD tool

Note that in addition it is possible to assign alias names via AliasNameAssignment.

<span id="page-134-2"></span>role Identifier 0..1 attr The role denotes the particular role of the downstream

rtePluginProps RtePluginProps 0..1 aggr The properties of a communication graph with respect to

5

135 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[SwDataDefProps](#page-161-1) 0..1 aggr The properties of this FlatInstanceDescriptor.

software system. The purpose of this element is to map the various nested representations of this

• Specify a unique name for an instance of a component prototype in the ECU extract of the

<span id="page-134-1"></span>AtpFeature 0..1 iref Refers to the instance in the ECU extract. This is valid

extract.

*Class* **EcucValueCollection**

*Class* **FlatInstanceDescriptor**

Use cases:

ecuExtract Reference

swDataDef Props

[ConfigurationValues](#page-132-0)

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

system description

*Base ARObject*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2) Attribute Type Mult. Kind Note*

ecucValue [EcucModule](#page-132-0)

descriptions, wich could be the system or system extract description, the basic software module description or (if a flat map is used in preliminary context) a description of an atomic component or composition. This reference is optional in case the flat map is used in ECU context. The reference shall be such that it uniquely defines the object instance in the given context. For example, if a data prototype is declared as a role within an SwcInternal Behavior, it is not enough to state the SwcInternal Behavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying the instance of the component prototype that contains the particular instance of Swc

4

<span id="page-135-0"></span>**Table A.32: FlatInstanceDescriptor**

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

instance [FlatInstanceDescriptor](#page-134-0) 1..\* aggr A descriptor instance aggregated in the flat map.

AtpFeature 0..1 iref Refers to the instance in the context of an "upstream"

InternalBehavior.

name conflicts. The scope is given by the RootSwCompositionPrototype for which it is used, i.e. it can be

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred by a RootSwComposition

**Tags:**

**Table A.33: FlatMap**

136 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Point.shortLabel

**Tags:**xml.sequenceOffset=20

**InstanceRef implemented by:**[AnyInstanceRef](#page-120-1)

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if

atp.Splitkey=instance.shortName, instance.variation

it is distributed over several files. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

*Class* **FlatInstanceDescriptor**

*Class* **FlatMap**

Prototype.

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

applied to a system, system extract or ECU-extract.

**Tags:**atp.recommendedPackage=FlatMaps

*Referrable*, *PackageableElement*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

upstream Reference

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

VariableAccess, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

5

137 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

object.

**Tags:**xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

*Attribute Type Mult. Kind Note*

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-119-1) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-136-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServerCallResult Point, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifestAddressableObject*, BinaryManifestItemDefinition, *Binary ManifestResource*, BinaryManifestResourceDefinition, BlockState, BswInternalTriggeringPoint, Bsw ModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTp Node, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *Collectable Element*, ComManagementMapping, *CommConnectorPort*, *CommunicationConnector*, *Communication Controller*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructural Element*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplicationPartitionMapping, Cp SoftwareClusterToEcuInstanceMapping, CpSoftwareClusterToResourceMapping, *CryptoService Mapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEventDebounce Algorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogic Address, DoIpRoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, Ecuc ContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, Ecuc Query, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, [FlatInstanceDescriptor,](#page-134-0) FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPdu Pool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeader FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939Shared AddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Mac MulticastGroup, [McDataInstance,](#page-140-0) MemorySection, [ModeDeclaration,](#page-143-4) ModeDeclarationMapping, Mode SwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, [ParameterAccess,](#page-145-6) PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, Port ElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, [RootSwCompositionPrototype,](#page-151-1) RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntity Group, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslation ElementProps, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, [StructuredReq,](#page-155-2) Sw GenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TDCpSoftwareClusterMapping, TDCp SoftwareClusterResourceMapping, TcpOptionFilterList, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger,

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

4

<span id="page-137-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-137-2"></span>**Table A.34: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-119-2)*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

138 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

data type is a variable size array.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

<span id="page-137-1"></span>desc MultiLanguageOverview Paragraph

*Class* **ImplementationDataType**

C-code.

dynamicArray SizeProfile

*Element*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-138-2"></span>**Table A.35: ImplementationDataType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::InstantiationDataDefProps *Note* This is a general class allowing to apply additional SwDataDefProps to particular instantiations of a Data

Block and shall be typed by the same data type as NVRAM Block).

This class overcomes such a restriction if applied properly.

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

DataType.

definitions.

Typically the accessibility and further information like alias names for a particular data is modeled on the level of DataPrototypes (especially VariableDataPrototypes, ParameterDataPrototypes). But due to the recursive structure of the meta-model concerning data types (a composite (data) type consists out of data prototypes) a part of the MCD information is described in the data type (in case of Application

AutosarParameterRef 0..1 aggr This is the particular ParameterDataPrototypes on which

[SwDataDefProps](#page-161-1) 0..1 aggr These are the particular data definition properties which shall be applied

variableInstance AutosarVariableRef 0..1 aggr This is the particular VariableDataPrototypes on which

**Table A.36: InstantiationDataDefProps**

139 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the swDataDefProps shall be applied.

the swDataDefProps shall be applied.

This is a strong restriction in the reuse of data typed because the data type should be re-used for different VariableDataPrototypes and ParameterDataPrototypes to guarantee type compatibility on C-implementation level (e.g. data of a Port is stored in PIM or a ParameterDataPrototype used as ROM

type.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable

*Class* **ImplementationDataType**

*Class* **InstantiationDataDefProps**

Prototype.

*Base ARObject*

<span id="page-138-1"></span>parameter Instance

<span id="page-138-0"></span>swDataDef Props

CompositeDataType).

*Attribute Type Mult. Kind Note*

ImplementationData TypeElement

isStructWith Optional Element

subElement (ordered)

*Class InternalBehavior* (abstract)

*[Referrable](#page-150-2)*

[ParameterData](#page-145-2) [Prototype](#page-145-2)

constant Memory

constantValue Mapping

<span id="page-139-0"></span>dataType Mapping

exclusiveArea NestingOrder

<span id="page-139-1"></span>modules/clusters.

*Subclasses* BswInternalBehavior, [SwcInternalBehavior](#page-166-1)

ConstantSpecification MappingSet

ExclusiveAreaNesting

Order

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

\* aggr Describes a read only memory object containing

Behavior.

**Tags:**

[DataTypeMappingSet](#page-130-0) \* ref Reference to the DataTypeMapping to be applied for the

exclusiveArea ExclusiveArea \* aggr This specifies an ExclusiveArea for this InternalBehavior.

characteristic value(s) implemented by this Internal

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described constant. The characteristic value(s) might be shared between Sw ComponentPrototypes of the same SwComponentType. The aggregation of constantMemory is subject to variability with the purpose to support variability in the software component or module implementations. Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=constantMemory.shortName, constant

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable

particular InternalBehavior **Stereotypes:** atpSplitable

BswModuleEntities.

**Tags:**

**Tags:**

5

140 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

\* ref Reference to the ConstanSpecificationMapping to be applied for the particular InternalBehavior

**Tags:**atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Area.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

atp.Splitkey=exclusiveArea.shortName, exclusive

atp.Splitkey=exclusiveAreaNestingOrder.shortName, exclusiveAreaNestingOrder.variationPoint.shortLabel

**Tags:**atp.Splitkey=constantValueMapping

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*,

representing measurerment variables implemented by this software component. The term "static" is used in the meaning of "non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is FALSE. The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

an array of data. The attribute determines the size of the

Map. This allows to trace back to the original specification of the generated data instance. This link shall be added by the RTE generator mainly for documentation purposes.

5

array in terms of number of elements.

DISPLAY\_IDENTIFIER attribute.

The reference is optional because

atp.Splitkey=staticMemory.shortName, static

component's implementations.

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:**

• Its shortName is copied from the ECU Flat map (if applicable) and will be used as identifier and

• The symbol is the one used in the programming language. It will be used to find out the actual memory address by the final generation tool with the help of linker generated information. It is assumed that in the M1 model this part and all the aggregated and referred elements (with the exception of the Flat Map and the references from ImplementationElementInParameterInstanceRef and McAccessDetails) are completely generated from "upstream" information. This means, that even if an element like e.g. a CompuMethod is only used via reference here, it will be copied into the M1 artifact

• The category is copied from the corresponding data type (ApplicationDataType if defined,

<span id="page-140-0"></span>**Table A.37: InternalBehavior**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

calibration of this data instance. The most important attributes are:

for display by the MC system.

*Base ARObject*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2) Attribute Type Mult. Kind Note*

*Note* Describes the specific properties of one data instance in order to support measurement and/or

otherwise ImplementationDataType) as far as applicable.

which holds the complete McSupportData for a given Implementation.

arraySize PositiveInteger 0..1 attr The existence of this attribute turns the data instance into

displayIdentifier McdIdentifier 0..1 attr An optional attribute to be used to set the ASAM ASAP2

5

141 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

flatMapEntry [FlatInstanceDescriptor](#page-134-0) 0..1 ref Reference to the corresponding entry in the ECU Flat

4

staticMemory [VariableDataPrototype](#page-173-1) \* aggr Describes a read and writeable static memory object

*Class InternalBehavior* (abstract)

*Class* **McDataInstance**

4 • The McDataInstance may represent an array or struct in which only the subElements correspond

• The McDataInstance may represent a task local buffer for rapid prototyping access which is different from the "main instance" used for

description of calibration data structures published by the RTE generator. This is used to support emulation methods inside the ECU, it is not required for A2L

this data instance. Use Case: Rapid Prototyping

the indication of related McDataElement implementing the of "RP global buffer", "RP global measurement

decisions taken by the RTE generator for the actually implemented data instance. Only those properties are relevant here, which are needed for the measurement

on the role of this data instance, for example in the

"struct" which is given by the source element. This information will be used by the final generator to set up

**Tags:**vh.latestBindingTime=preCompileTime

prototyping at data accesses for a hook based bypassing.

during final generation of the MC configuration data (e.g. "A2L" file) . It shall be the name of the element in the programming language such that it can be identified in

In case the McDataInstance is part of composite data in the programming language, the symbol String may include parts denoting the element context, unless the context is given by the symbol attribute of an enclosing McDataInstance. This means in particular for the C language that the "." character shall be used as a separator between the name of a "struct" variable the

The symbol can differ from the shortName in case of

5

\* aggr An assignment between McDataInstances. This supports

buffer", "RP enabler flag".

and calibration system.

0..1 aggr Describes the implemented accessibility of data and modes by the rapid prototyping tooling.

context of rapid prototyping.

the correct addressing scheme. **Stereotypes:** atpVariation

linker generated information.

name of one of its elements.

generated C data declarations.

[McDataInstance](#page-140-0) \* aggr This relation indicates, that the target element is part of a

to FlatMap entries.

measurement access.

0..1 aggr Reference to the corresponding data instance in the

generation.

McDataAccessDetails 0..1 aggr Refers to "upstream" information on how the RTE uses

[SwDataDefProps](#page-161-1) 0..1 aggr These are the generated properties resulting from

role Identifier 0..1 attr An optional attribute to be used for additional information

rptImplPolicy RptImplPolicy 0..1 aggr Describes the implemented code preparation for rapid

symbol SymbolString 0..1 attr This String is used to determine the memory address

5

142 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

4

*Class* **McDataInstance**

Ref

ImplementationElement InParameterInstance

RoleBasedMcData Assignment

RptSwPrototyping

Access

instanceIn Memory

mcDataAccess Details

mcData Assignment

resulting Properties

resultingRptSw Prototyping Access

subElement (ordered)

4 It is an optional attribute since it may be missing in case the instance represents an element (e.g. a single array element) which has no name in the linker map.

<span id="page-142-5"></span>**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=symbol

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod. This is the

<span id="page-142-2"></span>The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod and a variable

Thereby the alignment postfix needs to be consistent with the alignment attribute of the related

<span id="page-142-6"></span>**Table A.39: MemoryAllocationKeywordPolicyType**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a common memory

calibrationVariables This memory section is reserved for "virtual variables" that are computed by an MCD system during a

class by the means of the AUTOSAR Memory Mapping.

measurement session but do not exist in the ECU memory.

<span id="page-142-3"></span>code To be used for mapping code to application block, boot block, external flash etc.

configData Constants with attributes that show that they reside in one segment for module configuration.

5

143 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

4

**Table A.38: McDataInstance**

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

default value if the attribute does not exist. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-142-1"></span>**Tags:**atp.EnumerationLiteralIndex=2 calprm To be used for calibratable constants of ECU-functions. **Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=4

**Tags:**atp.EnumerationLiteralIndex=5

**Tags:**atp.EnumerationLiteralIndex=6

<span id="page-142-4"></span>const To be used for global or static constants.

*Class* **McDataInstance**

*Literal Description*

addrMethodShort

addrMethodShort NameAndAlignment

<span id="page-142-0"></span>Name

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

alignment postfix.

MemorySection.

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Enumeration* **MemorySectionType**

*Literal Description*

generating the source code representation of this Mode

mode is active before any mode switches occurred.

**Tags:**vh.latestBindingTime=blueprintDerivationTime

mode user side (e.g. terminated mode user).

expected by the mode manager in case of errors on the

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode manager).

the RTE generator for programmatically representing a value used for the transition between two statuses.

4

excludeFromFlash This memory section is reserved for "virtual parameters" that are taken for computing the values of

<span id="page-143-0"></span>var To be used for global or static variables. The expected initialization is specified with the attribute

<span id="page-143-4"></span>**Table A.40: MemorySectionType**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*,

<span id="page-143-1"></span>**Table A.41: ModeDeclaration**

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2)*

<span id="page-143-2"></span>initialMode [ModeDeclaration](#page-143-4) 0..1 ref The initial mode of the ModeDeclarationGroup. This

modeTransition ModeTransition \* aggr This represents the avaliable ModeTransitions of the

**Table A.42: ModeDeclarationGroup**

144 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-143-5"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

time "virtual parameters" are allocated in the ECU memory.

parameters) during an offline-calibration session.

**Tags:**atp.EnumerationLiteralIndex=7

**Tags:**atp.EnumerationLiteralIndex=9

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mult. Kind Note*

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:**atp.recommendedPackage=ModeDeclarationGroups

sectionInitializationPolicy.

*Attribute Type Mult. Kind Note*

so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent

Declaration.

<span id="page-143-3"></span>[ModeDeclaration](#page-143-4) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

ModeErrorBehavior 0..1 aggr This represents the ability to define the error behavior

ModeErrorBehavior 0..1 aggr This represents the definition of the error behavior

PositiveInteger 0..1 attr The value of this attribute shall be taken into account by

**Stereotypes:** atpVariation

ModeDeclarationGroup

*Enumeration* **MemorySectionType**

*Class* **ModeDeclaration**

*[Referrable](#page-150-2)*

*Class* **ModeDeclarationGroup**

mode Declaration

modeManager ErrorBehavior

modeUserError Behavior

onTransition Value

<span id="page-144-3"></span>0..1 attr This allows for specifying whether or not the enclosing

Group) supported by a component

0..1 aggr The ModeDeclarationGroupPrototype of this mode

**Stereotypes:** atpVariation

**Stereotypes:** isOfType

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** isOfType

run-time.

interface.

ModeDeclarationGroupPrototype can be measured at

*Class* **ModeDeclarationGroupPrototype**

<span id="page-144-4"></span>swCalibration Access

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Attribute Type Mult. Kind Note*

*Note* Component port providing a certain port interface.

*Attribute Type Mult. Kind Note*

<span id="page-144-1"></span>value Numerical 0..1 attr This is the value itself.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-148-0)*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

[SwCalibrationAccess](#page-159-7)

[Enum](#page-159-7)

*Class* **ModeSwitchInterface**

<span id="page-144-6"></span>modeGroup [ModeDeclarationGroup](#page-144-3) [Prototype](#page-144-3)

*Class* **NumericalValueSpecification**

*Base ARObject*, *[ValueSpecification](#page-173-0)*

*Class* **PPortPrototype**

<span id="page-144-2"></span>provided Interface

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

<span id="page-144-7"></span>type [ModeDeclarationGroup](#page-143-1) 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

<span id="page-144-5"></span>**Table A.43: ModeDeclarationGroupPrototype**

*Note* A mode switch interface declares a ModeDeclarationGroupPrototype to be sent and received.

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-148-2)*, *[Referrable](#page-150-2)*

<span id="page-144-8"></span>**Table A.44: ModeSwitchInterface**

*Note* A numerical ValueSpecification which is intended to be assigned to a Primitive data element. Note that

<span id="page-144-0"></span>**Table A.45: NumericalValueSpecification**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-136-0)*,

[PortInterface](#page-148-2) 0..1 tref The interface that this port provides.

**Table A.46: PPortPrototype**

145 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the numerical value is a variant, it can be computed by a formula.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

properties, mainly input values and common axis.

*Class* **ParameterAccess**

accessed Parameter

<span id="page-145-5"></span>swDataDef Props

<span id="page-145-6"></span>Prototype.

*Class* **ParameterDataPrototype**

*Class* **ParameterInterface**

<span id="page-145-4"></span>parameter [ParameterData](#page-145-2)

[Prototype](#page-145-2)

*Class* **ParameterProvideComSpec**

*Base ARObject*, *PPortComSpec*

[Prototype](#page-145-2)

parameter [ParameterData](#page-145-2)

*Referrable*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:**atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

<span id="page-145-0"></span>between parameter components and software components.

*MultilanguageReferrable*, *[Referrable](#page-150-2) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base ARObject*, *AbstractAccessPoint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-136-0)*,

*Note* The presence of a ParameterAccess implies that a RunnableEntity needs access to a ParameterData

AutosarParameterRef 0..1 aggr Refernce to the accessed calibration parameter.

[SwDataDefProps](#page-161-1) 0..1 aggr This allows denote instance and access specific

<span id="page-145-2"></span>**Table A.47: ParameterAccess**

*Note* A parameter element used for parameter interface and internal behavior, supporting signal like parameter

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-125-4)*, *[DataPrototype](#page-129-0)*, *[Identifiable](#page-136-0)*, *Multilanguage*

initValue [ValueSpecification](#page-173-0) 0..1 aggr Specifies initial value(s) of the ParameterDataPrototype **Table A.48: ParameterDataPrototype**

*Note* A parameter interface declares a number of parameter and characteristic values to be exchanged

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-145-3"></span>**Table A.49: ParameterInterface**

*Note* "Communication" specification that applies to parameters on the provided side of a connection.

<span id="page-145-1"></span>initValue [ValueSpecification](#page-173-0) 0..1 aggr The initial value applicable for the corresponding

**Table A.50: ParameterProvideComSpec**

146 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*DataInterface*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-148-2)*, *[Referrable](#page-150-2)*

\* aggr The ParameterDataPrototype of this ParameterInterface.

ParameterDataPrototype.

ComSpec applies.

0..1 ref The ParameterDataPrototype to which the Parameter

and characteristic value communication patterns and parameter and characteristic value definition.

*Class* **ParameterSwComponentType**

constant Mapping

dataType Mapping

instantiation DataDefProps

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mult. Kind Note*

ConstantSpecification MappingSet

[InstantiationDataDef](#page-138-2)

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

InternalConstrs) a reference to a Unit.

[Props](#page-138-2)

*Class* **PhysConstrs**

*Base ARObject*

**Tags:**atp.recommendedPackage=SwComponentTypes

*Note* The ParameterSwComponentType defines parameters and characteristic values accessible via provided Ports. The provided values are the same for all connected SwComponentPrototypes

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-146-2"></span>**Table A.51: ParameterSwComponentType**

*Note* This meta-class represents the ability to express physical constraints. Therefore it has (in opposite to

<span id="page-146-1"></span>lowerLimit Limit 0..1 attr This specifies the lower limit of the constraint.

maxDiff Numerical 0..1 attr Maximum difference that is permitted between two

maxGradient Numerical 0..1 attr This element specifies the maximum slope that may be

monotony MonotonyEnum 0..1 attr This specifies the monotony constraints on the data

5

147 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2)*, *[SwComponentType](#page-160-0)*

[DataTypeMappingSet](#page-130-0) \* ref Reference to the DataTypeMapping to be applied for the

<span id="page-146-0"></span>\* ref Reference to the ConstanSpecificationMapping to be

particular ParameterSwComponentType

**Tags:**atp.Splitkey=dataTypeMapping

\* aggr The purpose of this is that within the context of a given

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=constantMapping

**Stereotypes:** atpSplitable

instantiations can be modified.

existence of PortPrototypes **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=70

used in curves and maps. **Tags:**xml.sequenceOffset=50

vh.latestBindingTime=preCompileTime

consecutive values if the constraint is applied to an axis.

object. Note that this applies only to curves and maps.

**Tags:**

applied for the particular ParameterSwComponentType

SwComponentType some data def properties of individual

The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional

In particular, it is the physical unit of the specified limits.

4

unit [Unit](#page-172-0) 0..1 ref This is the unit to which the physical constraints relate to.

<span id="page-147-0"></span>**Table A.52: PhysConstrs**

*Note* This class represents a physical dimension. If the physical dimension of two units is identical, then a

*Base [ARElement](#page-119-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-147-2"></span>lengthExp Numerical 0..1 attr The exponent of the physical dimension "length".

<span id="page-147-4"></span>massExp Numerical 0..1 attr The exponent of the physical dimension "mass".

temperatureExp Numerical 0..1 attr The exponent of the physical dimension "temperature".

5

148 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-147-1"></span>currentExp Numerical 0..1 attr This attribute represents the exponent of the physical

<span id="page-147-7"></span>upperLimit Limit 0..1 attr This specifies the upper limit of the constraint.

ScaleConstr \* aggr This is one particular scale which contributes to the data constraints. **Tags:**

**Tags:**

conversion between them is possible. The conversion between units is related to the definition of the

Please note further the value of an exponent does not necessarily have to be an integer number. It is also possible that the value yields a rational number, e.g. to compute the square root of a given physical quantity. In this case the exponent value would be a rational number where the numerator value is 1 and

<span id="page-147-3"></span>Numerical 0..1 attr The exponent of the physical dimension "luminous intensity".

<span id="page-147-6"></span>Numerical 0..1 attr The exponent of the physical dimension "quantity of substance".

Note that the equivalence of the exponents does not per se define the convertibility. For example Energy

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=40 xml.typeElement=false xml.typeWrapperElement=false

**Tags:**xml.sequenceOffset=80

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=30

dimension "electric current". **Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=80

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=60

*Class* **PhysConstrs**

*Class* **PhysicalDimension** *Package* M2::MSR::AsamHdo::Units

physical dimension.

the denominator value is 2.

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-150-2)*

and Torque share the same exponents (Nm).

**Tags:**atp.recommendedPackage=PhysicalDimensions

scaleConstr (ordered)

luminous IntensityExp

<span id="page-147-5"></span>molarAmount Exp

4

<span id="page-148-2"></span>**Table A.53: PhysicalDimension**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2)*

isService Boolean 0..1 attr This flag is set if the PortInterface is to be used for

**Tags:**xml.sequenceOffset=40

communication between an

not set.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

the applied service.

serviceKind ServiceProviderEnum 0..1 attr This attribute provides further details about the nature of

<span id="page-148-0"></span>**Table A.54: PortInterface**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

ModePortAnnotation \* aggr Annotations on this mode port.

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

5

149 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

• ServiceSwComponentType • EcuAbstractionSwComponentType

and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU. Otherwise the flag is

<span id="page-148-1"></span>timeExp Numerical 0..1 attr The exponent of the physical dimension "time".

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Subclasses* ClientServerInterface, *DataInterface*, [ModeSwitchInterface,](#page-144-5) TriggerInterface

*Class* **PhysicalDimension**

*Class PortInterface* (abstract)

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

existence of ports.

DelegatedPort Annotation

Annotation

IoHwAbstractionServer

4

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-136-0)*,

[PortInterface](#page-148-2) 0..1 tref The interface that this port requires.

<span id="page-149-3"></span>**Table A.56: RPortPrototype**

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

*Subclasses* AsynchronousServerCallReturnsEvent, BackgroundEvent, DataReceiveErrorEvent, DataReceivedEvent,

<span id="page-149-0"></span>startOnEvent [RunnableEntity](#page-151-0) 0..1 ref RunnableEntity starts when the corresponding RTEEvent

**Table A.57: RTEEvent**

5

150 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

disabledMode [ModeDeclaration](#page-143-4) \* iref Reference to the Modes that disable the Event.

DataSendCompletedEvent, DataWriteCompletedEvent, ExternalTriggerOccurredEvent, InitEvent, InternalTriggerOccurredEvent, ModeSwitchedAckEvent, OperationInvokedEvent, OsTaskExecutionEvent, SwcModeManagerErrorEvent, SwcModeSwitchEvent, [TimingEvent,](#page-171-1) TransformerHardErrorEvent

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

<span id="page-149-1"></span>**Table A.55: PortPrototype**

\* aggr Annotations on this parameter port.

communication.

**Stereotypes:** isOfType

**Stereotypes:** atpSplitable

Mode.targetModeDeclaration

InstanceRef

occurs.

**Tags:**atp.Splitkey=disabledMode.contextModeDeclaration GroupPrototype, disabledMode.contextPort, disabled

**InstanceRef implemented by:**RModeInAtomicSwc

\* aggr Collection of annotations of this ports sender/receiver

*Class PortPrototype* (abstract)

*Class* **RPortPrototype**

*Class RTEEvent* (abstract)

*Primitive* **Ref**

ParameterPort Annotation

SenderReceiver Annotation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-148-0)*, *[Referrable](#page-150-2)*

*Note* Component port requiring a certain port interface.

*Attribute Type Mult. Kind Note*

*Note* Abstract base class for all RTE-related events

*Attribute Type Mult. Kind Note*

*Referrable*, *[Referrable](#page-150-2)*

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

<span id="page-149-2"></span>required Interface

4

*Note* This primitive denotes a name based reference. For detailed syntax see the xsd.pattern. • first slash (relative or absolute reference) [optional]

This primitive is used by the meta-model tools to create the references.

xml.xsd.pattern=/?[a-zA-Z][a-zA-Z0-9\_]{0,127}(/[a-zA-Z][a-zA-Z0-9\_]{0,127})\*

base Identifier 0..1 attr This attribute reflects the base to be used for this

blueprintValue String 0..1 attr This represents a description that documents how the

<span id="page-150-1"></span>index PositiveInteger 0..1 attr This attribute supports the use case to point on specific

**Table A.58: Ref**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-150-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

reference.

blueprint. **Tags:**

<span id="page-150-2"></span>VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, PduActivationRoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.59: Referrable**

151 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

atp.Status=draft xml.attribute=true

**Tags:**xml.attribute=true

**Tags:**xml.attribute=true

value shall be defined when deriving objects from the

elements in an array. This is in particular required if arrays are used to implement particular data objects.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

• a sequence of slashes and Identifiers [optional]

• Identifier [required]

xml.xsd.customType=REF

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

xml.xsd.type=string

*Primitive* **Ref**

**Tags:**

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Class* **RootSwCompositionPrototype**

<span id="page-151-1"></span>given System.

calibration ParameterValue

software Composition

argument (ordered)

asynchronous ServerCall ResultPoint

Set

*Package* M2::AUTOSARTemplates::SystemTemplate

interconnected using SwConnectorPrototypes.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Attribute Type Mult. Kind Note*

CalibrationParameter

[CompositionSw](#page-125-0) [ComponentType](#page-125-0)

*Referrable*, *[Referrable](#page-150-2)*

AsynchronousServer CallResultPoint

RunnableEntity Argument

*Attribute Type Mult. Kind Note*

*Class* **RunnableEntity**

ValueSet

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

flatMap [FlatMap](#page-135-0) 0..1 ref The FlatMap used in the scope of this RootSw

<span id="page-151-0"></span>**Table A.60: RootSwCompositionPrototype**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *[Identifiable](#page-136-0)*, *Multilanguage*

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

**Tags:**

5

152 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

According to the use case of the System, this may for example be a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with only atomic SWCs. Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

software composition will often contain empty compositions which represent subsystems.

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

> \* ref Used CalibrationParameterValueSet for instance specific initialization of calibration parameters.

1 tref We assume that there is exactly one top-level composition

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

atp.Splitkey=asynchronousServerCallResultPoint.short Name, asynchronousServerCallResultPoint.variation

**Tags:**atp.Splitkey=calibrationParameterValueSet

that includes all Component instances of the system

**Stereotypes:** atpSplitable

CompositionPrototype. **Stereotypes:** atpSplitable **Tags:**atp.Splitkey=flatMap

**Stereotypes:** isOfType

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this form of concurrency. Note that the default value of this

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataReadAccess.shortName, dataRead

PortPrototype. The result is passed back to the application by means of an argument in the function

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointBy Value is subject to variability with the purpose to support the conditional existence of sender receiver ports or the

atp.Splitkey=dataReceivePointByValue.shortName, data ReceivePointByValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

5

variant existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation

data send points in the implementation.

of a sender-receiver PortPrototype or nv data of a nv data

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

dataSendPoint VariableAccess \* aggr RunnableEntity has explicit write access to dataElement

5

153 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

implementation.

PortPrototype.

attribute is set to "false".

*Class* **RunnableEntity**

canBeInvoked Concurrently

<span id="page-152-0"></span>dataRead Access

dataReceive PointBy Argument

dataReceive PointByValue

4

of a sender-receiver PortPrototype or nv data of a nv data

atp.Splitkey=dataSendPoint.shortName, dataSend

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataWriteAccess.shortName, dataWrite

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

atp.Splitkey=externalTriggeringPoint.ident.shortName, externalTriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalTriggeringPoint.shortName, internal

of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode access points in

atp.Splitkey=modeAccessPoint.ident.shortName, mode

of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode switch points in the

atp.Splitkey=modeSwitchPoint.shortName, modeSwitch

variability with the purpose to support the variant existence of internal triggering points in the

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

AccessPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

**Tags:**

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

ModeAccessPoint \* aggr The runnable has a mode access point. The aggregation

**Tags:**

ModeSwitchPoint \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

5

154 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

implementation.

the implementation.

implementation.

PortPrototype.

*Class* **RunnableEntity**

<span id="page-153-0"></span>dataWrite Access

external TriggeringPoint

internal TriggeringPoint

modeAccess Point

modeSwitch Point

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

atp.Splitkey=parameterAccess.shortName, parameter

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=readLocalVariable.shortName, readLocal

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of server

atp.Splitkey=serverCallPoint.shortName, serverCall

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

Variable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

required during the RTE contract phase.

4

[ParameterAccess](#page-145-6) \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

VariableAccess \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

**Table A.61: RunnableEntity**

155 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

<span id="page-154-0"></span>symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

<span id="page-154-1"></span>parameter Access

readLocal Variable

writtenLocal Variable

associated with dataElements of the enclosing Sender

xml.namePlural=APPLIES-TO-DEPENDENCIES

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

*Class* **SenderReceiverInterface**

invalidation Policy

Set

metaDataItem

*Class* **StructuredReq**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

<span id="page-155-0"></span>**Tags:**atp.recommendedPackage=PortInterfaces

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

features are collected.

*Attribute Type Mult. Kind Note*

*[Traceable](#page-172-5)*

*Attribute Type Mult. Kind Note*

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-173-1) \* aggr The data elements of this SenderReceiverInterface.

*DataInterface*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-148-2)*, *[Referrable](#page-150-2)*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

assigned to. **Tags:**

initiated.

xml.sequenceOffset=25

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=5

**Tags:**xml.sequenceOffset=10

**Tags:**xml.sequenceOffset=8

which issued the requirement. **Tags:**xml.sequenceOffset=6

**Tags:**xml.sequenceOffset=20

superclass Traceable. **Tags:**xml.sequenceOffset=30

requirement.

requirement.

<span id="page-155-1"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-155-2"></span>**Table A.62: SenderReceiverInterface**

*Note* This represents a structured requirement. This is intended for a case where specific requirements for

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *Paginateable*, *[Referrable](#page-150-2)*,

appliesTo standardNameEnum \* attr This attribute represents the platform the requirement is

conflicts DocumentationBlock 0..1 aggr This represents an informal specification of conflicts.

date DateTime 1 attr This represents the date when the requirement was

dependencies DocumentationBlock 0..1 aggr This represents an informal specifiaction of

description DocumentationBlock 0..1 aggr Ths represents the general description of the

importance String 1 attr This allows to represent the importance of the

issuedBy String 1 attr This represents the person, organization or authority

rationale DocumentationBlock 0..1 aggr This represents the rationale of the requirement.

5

156 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

modeled as annotation, since these remark is still

same specification level. This supports for example the of

denote for example is it an "enhancement", "new feature"

references to use cases should be done in the trace

essential part of the requirement. **Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=7

**Tags:**xml.sequenceOffset=35

0..1 attr Enumeration to specify the name pattern of the Memory

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

Allocation Keyword.

ModeSet.

mapped.

5

157 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

supporting material.

acceptance tests.

4

remark DocumentationBlock 0..1 aggr This represents an informal remark. Note that this is not

testedItem [Traceable](#page-172-5) \* ref This assocation represents the ability to trace on the

type String 1 attr This attribute allows to denote the type of requirement to

useCase DocumentationBlock 0..1 aggr This describes the relevant use cases. Note that formal

<span id="page-156-0"></span>**Table A.63: StructuredReq**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

<span id="page-156-3"></span>option Identifier \* attr This attribute introduces the ability to specify further

These objects could actually live in different modules or components.

**Tags:**atp.recommendedPackage=SwAddrMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

DocumentationBlock 0..1 aggr This represents an informal specifiaction of the

etc.

relation.

*Class* **StructuredReq**

*Class* **SwAddrMethod**

*Package* M2::MSR::DataDictionary::AuxillaryObjects

<span id="page-156-1"></span>[MemoryAllocation](#page-142-5) [KeywordPolicyType](#page-142-5)

SectionInitialization PolicyType

supporting Material

memory Allocation KeywordPolicy

<span id="page-156-2"></span>section Initialization Policy

associated with this addresssing method.

0..1 ref This is the datatype of the calibration parameter providing

index satisfies the following convention:

base point index.

the type specified by sharedAxisType.

Index. **Tags:**xml.sequenceOffset=20

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

parameter provides the values for the group axis. The

• The index should only be specified if the parameter under swCalprm contains more than one axis. It is standard practice for the axis index of parameters with more than one axis, to be set to 1, if data has not been assigned to swAxis

serves as the input axis. In AUTOSAR, the type of the referenced Calibration parameter shall be compatible to

is used in early stages if the particular input-value is not

• 0 = value axis. in this case, the interpolation result of the referenced parameter is used as a

the shared axis.

4

<span id="page-157-4"></span>**Table A.64: SwAddrMethod**

<span id="page-157-0"></span>sectionType [MemorySectionType](#page-142-6) 0..1 attr Defines the type of memory sections which can be

*Note* An SwAxisGrouped is an axis which is shared between multiple calibration parameters.

swAxisIndex AxisIndexType 0..1 attr Describes which axis of the referenced calibration

<span id="page-157-2"></span>swCalprmRef SwCalprmRefProxy 1 aggr This property specifes the calibration parameter which

<span id="page-157-3"></span>**Table A.65: SwAxisGrouped**

*Note* This meta-class describes an axis integrated into a parameter (field etc.). The integration makes this

compuMethod [CompuMethod](#page-127-0) 0..1 ref This is the compuMethod which is expected for the axis. It

5

158 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

conceived as an independent parameter (see class SwAxisGrouped).

individual to each parameter. The so-called grouped axis represents the counterpart to this. It is

yet available.

**Tags:**xml.sequenceOffset=30

**Tags:**

*Class* **SwAddrMethod**

*Class* **SwAxisGrouped**

<span id="page-157-1"></span>sharedAxisType [ApplicationPrimitive](#page-122-2) [DataType](#page-122-2)

*Class* **SwAxisIndividual**

*Package* M2::MSR::DataDictionary::Axis

*Base ARObject*, *SwCalprmAxisTypeProps*

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::DataDictionary::Axis

*Base ARObject*, *SwCalprmAxisTypeProps*

*Attribute Type Mult. Kind Note*

4

swAxisGeneric SwAxisGeneric 0..1 aggr this specifies the properties of a generic axis if applicable.

**Tags:**xml.sequenceOffset=80

**Tags:**xml.sequenceOffset=90

**Stereotypes:** atpVariation

xml.sequenceOffset=60

**Stereotypes:** atpVariation

xml.sequenceOffset=70

system.

"inputVariableType".

to be shown in the curves.

input variable is not yet known. **Tags:**xml.sequenceOffset=40

xml.roleElement=false xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

**Tags:**

unit [Unit](#page-172-0) 0..1 ref This represents the physical unit of the input value of the

**Table A.66: SwAxisIndividual**

159 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the same SI-units.

Integer 0..1 attr Maximum number of base points contained in the axis of a map or curve.

**Tags:**

**Tags:**

<span id="page-158-1"></span>SwVariableRefProxy \* aggr Refers to input variables of the axis. It is possible to

valid:

Integer 0..1 attr Minimum number of base points contained in the axis of a map or curve.

0..1 ref This is the datatype of the input value for the axis. This

value is finalized at the access point.

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

specify more than one variable. Here the following is

• The variable with the highest priority shall be given first. It is used in the generation of the code and is also displayed first in the application

• All variables referenced shall be of the same physical nature. This is usually detected in that the conversion formulae affected refer back to

• This multiple referencing allows a base point distribution for more than one input variable to be used. One example of this are the temperature curves which can depend both on the induction air temperature and the engine temperature. These variables can be displayed simultaneously by MCD systems (adjustment systems), enabling operating points

axis. It is provided to support the case that the particular

In AUTOSAR this ensured by the constraint, that the referenced input variables shall use a type compatible to

allows to define e.g. a type of curve, where the input

dataConstr [DataConstr](#page-129-1) 0..1 ref Refers to constraints, e.g. for plausibility checks.

*Class* **SwAxisIndividual**

[ApplicationPrimitive](#page-122-2)

[DataType](#page-122-2)

<span id="page-158-0"></span>inputVariable Type

<span id="page-158-2"></span>swMaxAxis Points

<span id="page-158-3"></span>swMinAxis Points

swVariableRef (ordered)

*Class* **SwBaseType**

*Package* M2::MSR::AsamHdo::BaseTypes

*Enumeration* **SwCalibrationAccessEnum**

*Literal Description*

*Class* **SwCalprmAxis**

<span id="page-159-6"></span>category CalprmAxisCategory Enum

*Base ARObject*

swCalibration Access

*Note* This meta-class represents a base type used within ECU software. **Tags:**atp.recommendedPackage=BaseTypes

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::MSR::DataDictionary::DataDefProperties

*Package* M2::MSR::DataDictionary::CalibrationParameter

*Attribute Type Mult. Kind Note*

[SwCalibrationAccess](#page-159-7)

[Enum](#page-159-7)

<span id="page-159-0"></span>**Tags:**atp.EnumerationLiteralIndex=0 readOnly The element will only appear as read-only in an ASAP file. **Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

*Note* This element specifies an individual input parameter axis (abscissa).

<span id="page-159-3"></span>*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2)*

*Note* Determines the access rights to a data object w.r.t. measurement and calibration.

<span id="page-159-2"></span>readWrite The element will appear in the ASAP file with both read and write access.

<span id="page-159-1"></span>notAccessible The element will not be accessible via MCD tools, i.e. will not appear in the ASAP file.

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-136-0)*,

<span id="page-159-7"></span>**Table A.67: SwBaseType**

<span id="page-159-5"></span>**Table A.68: SwCalibrationAccessEnum**

displayFormat DisplayFormatString 0..1 attr This property specifies how the axis values shall be

<span id="page-159-4"></span>swAxisIndex AxisIndexType 0..1 attr This attribute specifies which axis is specified by the

5

160 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0..1 attr This property specifies the category of a particular axis. **Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=100

containing SwCalprmAxis.

**Tags:**xml.sequenceOffset=20

0..1 attr Describes the applicability of parameters and variables. **Tags:**xml.sequenceOffset=90

calibration tools.

"1" or "2".

displayed e.g. in documents or in measurement and

For example in a curve this is usually "1". In a map this is

4

<span id="page-160-5"></span>**Table A.69: SwCalprmAxis**

*Note* This element specifies the input parameter axes (abscissas) of parameters (and variables, if these are

<span id="page-160-1"></span>**Table A.70: SwCalprmAxisSet**

<span id="page-160-0"></span>**Table A.71: SwComponentPrototype**

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2) Subclasses [AtomicSwComponentType](#page-124-3)*, [CompositionSwComponentType,](#page-125-0) [ParameterSwComponentType](#page-146-0)

5

161 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

swCalprmAxis [SwCalprmAxis](#page-159-5) \* aggr One axis belonging to this SwCalprmAxisSet

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

**Tags:**

**Tags:**

xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

**Stereotypes:** isOfType

0..1 aggr specific properties depending on the type of the axis.

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=40 xml.typeElement=true xml.typeWrapperElement=false

*Class* **SwCalprmAxis**

*Class* **SwCalprmAxisSet**

*Base ARObject*

<span id="page-160-4"></span>Props

SwCalprmAxisType

*Package* M2::MSR::DataDictionary::CalibrationParameter

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

<span id="page-160-2"></span>type [SwComponentType](#page-160-0) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

<span id="page-160-3"></span>used adaptively).

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

swCalprmAxis TypeProps

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

<span id="page-161-1"></span>relevant in the context of referencing SwComponentType.

Type can communicate.

**Stereotypes:** atpVariation

xml.sequenceOffset=-10

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

4

<span id="page-161-0"></span>port [PortPrototype](#page-148-0) \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

**Tags:**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

5

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

5

162 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

unitGroup [UnitGroup](#page-173-2) \* ref This allows for the specification of which UnitGroups are

**Table A.72: SwComponentType**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

*Class SwComponentType* (abstract)

SwComponent Documentation

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

SwDataDefProps covers various aspects:

consistency Needs

swComponent Documentation

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

4

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType [SwBaseType](#page-159-3) 0..1 ref Base type associated with the containing data object.

<span id="page-162-1"></span>compuMethod [CompuMethod](#page-127-0) 0..1 ref Computation method associated with the semantics of

<span id="page-162-2"></span>displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

163 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-162-0"></span>dataConstr [DataConstr](#page-129-1) 0..1 ref Data constraint for this data object.

• Code generation policy provided by swRecordLayout

**Tags:**vh.latestBindingTime=codeGenerationTime

4 • Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:**xml.sequenceOffset=235

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=180

**Tags:**xml.sequenceOffset=190

**Tags:**xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:**xml.sequenceOffset=215

refer to a base type directly

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

...) related to the current data object.

*Class* <<atpVariation>> **SwDataDefProps**

*Base ARObject*

additionalNative TypeQualifier

display Presentation

implementation DataType

invalidValue

*Attribute Type Mult. Kind Note*

DisplayPresentation

AbstractImplementation

Enum

DataType

4

element.

section itself.

Method.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

[SwCalprmAxisSet](#page-160-5) 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

<span id="page-163-1"></span>Numerical 0..1 attr The purpose of this element is to describe the requested

process.

5

164 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy [SwImplPolicyEnum](#page-165-4) 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:**xml.sequenceOffset=255

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=33

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=200

xml.sequenceOffset=220 xml.typeElement=false

**Tags:**xml.sequenceOffset=230

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

added to or subtracted from the value of a DataPrototype

DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memory AllocationKeywordPolicy of the referenced SwAddr

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized 5

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

invalidValue [ValueSpecification](#page-173-0) 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

<span id="page-163-2"></span>swAddrMethod [SwAddrMethod](#page-156-0) 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended alignment of the

*Class* <<atpVariation>> **SwDataDefProps**

[SwCalibrationAccess](#page-159-7)

[Enum](#page-159-7)

swBit

<span id="page-163-3"></span>Set

Representation

<span id="page-163-0"></span>swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

swIntended Resolution

4 world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

implicitly in the conversion formula).

according to the property "unit". **Tags:**xml.sequenceOffset=240

**Tags:**xml.sequenceOffset=250

have a swDataDependency . **Tags:**xml.sequenceOffset=260

**Tags:**xml.sequenceOffset=280

**Tags:**xml.sequenceOffset=290

**Tags:**xml.sequenceOffset=300

**Tags:**xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:**vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

another data object.

swIntendedResolution.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

5

165 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Numerical \* attr This attribute is used to specify the dimensions of a value

4

*Class* <<atpVariation>> **SwDataDefProps**

swInterpolation Method

swPointerTarget

Props

<span id="page-164-0"></span>swRecord Layout

swRefresh Timing

swValueBlock Size

swValueBlock SizeMult (ordered)

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:**xml.sequenceOffset=355

**Tags:**xml.sequenceOffset=350

4

<span id="page-165-1"></span>unit [Unit](#page-172-0) 0..1 ref Physical unit associated with the semantics of this data

<span id="page-165-4"></span>**Table A.73: SwDataDefProps**

const forced implementation such that the running software within the ECU shall not modify it. For example

fixed This data element is fixed. In particular this indicates, that it might also be implemented e.g. as in

measurementPoint The data element is created for measurement purposes only. The data element is never read directly

this unconnection is guaranteed for measurementPoint data elements.

queued The content of the data element is queued and the data element has 'event' semantics, i.e. data

<span id="page-165-2"></span>standard This is applicable for all kinds of data elements. For variable data prototypes the 'last is best'

semantics applies. For parameter there is no specific implementation directive.

<span id="page-165-0"></span>**Table A.74: SwImplPolicyEnum**

*Note* This meta-class represents a specialization of the general Implementation meta-class with respect to the

5

166 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Base [ARElement](#page-119-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-136-0)*, *Implementation*, *MultilanguageReferrable*,

behavior [SwcInternalBehavior](#page-166-1) 0..1 ref The internal behavior implemented by this

implemented with the "const" modifier in C. This can be applied for parameters (not for those in

within the ECU software. In contrast to a "standard" data element in an unconnected provide port is,

elements are stored in a queue and all data elements are processed in 'first in first out' order. The queuing is intended to be implemented by RTE Generator. This value is not applicable for parameters.

Implementation.

*Note* Specifies the implementation strategy with respect to consistency mechanisms of variables.

NVRAM) as well as argument data prototypes.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=4

usage in application software.

*PackageableElement*, *[Referrable](#page-150-2) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:**atp.recommendedPackage=SwcImplementations

*Class* <<atpVariation>> **SwDataDefProps**

[ApplicationPrimitive](#page-122-2)

*Package* M2::MSR::DataDictionary::DataDefProperties

place data, (#DEFINE).

[DataType](#page-122-2)

*Enumeration* **SwImplPolicyEnum**

*Literal Description*

*Class* **SwcImplementation**

<span id="page-165-3"></span>valueAxisData Type

\* aggr Allows a definition of the size of the per-instance memory

objects, in this case PerInstanceMemory.

**Tags:**vh.latestBindingTime=preCompileTime

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

5

semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in general not possible.

**Stereotypes:** atpVariation

for this implementation. The aggregation of PerInstance MemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

4

String 0..1 attr Identify a specific RTE vendor. This information is

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

[VariableDataPrototype](#page-173-1) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

<span id="page-166-2"></span>event [RTEEvent](#page-149-3) \* aggr This is a RTEEvent specified for the particular Swc

5

167 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

<span id="page-166-1"></span>**Table A.75: SwcImplementation**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-136-0)*, *[InternalBehavior](#page-139-1)*, *Multilanguage*

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Class* **SwcImplementation**

Size

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

PerInstanceMemory

perInstance MemorySize

required RTEVendor

<span id="page-166-0"></span>arTypedPer Instance Memory

4

atp.Splitkey=event.shortName, event.variationPoint.short

When no SwcExclusiveAreaPolicy is specified for an

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

communication among runnables of the same component. The aggregation of explicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 attr This attribute controls the behavior with respect to

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

stopping and restarting. The corresponding AtomicSw ComponentType may either not support stop and restart, or support only stop, or support both stop and restart.

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:**atp.Splitkey=includedModeDeclarationGroupSet

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=includedDataTypeSet

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

**Tags:**

Label

**Tags:**

[VariableDataPrototype](#page-173-1) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

[VariableDataPrototype](#page-173-1) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

5

168 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Class* **SwcInternalBehavior**

Policy

SwcExclusiveArea

HandleTerminationAnd RestartEnum

IncludedMode DeclarationGroupSet

exclusiveArea Policy

<span id="page-167-1"></span>explicitInter Runnable Variable

handle TerminationAnd Restart

<span id="page-167-0"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms.

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

5

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

4

**Tags:**

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

<span id="page-168-0"></span>runnable [RunnableEntity](#page-151-0) \* aggr This is a RunnableEntity specified for the particular Swc

5

169 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Class* **SwcInternalBehavior**

[Props](#page-138-2)

<span id="page-168-1"></span>[InstantiationDataDef](#page-138-2)

[ParameterData](#page-145-2) [Prototype](#page-145-2)

instantiation DataDefProps

perInstance Memory

perInstance Parameter

4

atp.Splitkey=runnable.shortName, runnable.variation

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:**atp.Splitkey=variationPointProxy.shortName

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

**Tags:**

Point.shortLabel

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

**Tags:**

Boolean 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-169-0"></span>**Table A.76: SwcInternalBehavior**

5

170 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Stereotypes:** atpSplitable

*Class* **SwcInternalBehavior**

SwcService Dependency

[ParameterData](#page-145-2) [Prototype](#page-145-2)

service Dependency

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

*Class* **System**

*Package* M2::AUTOSARTemplates::SystemTemplate

4

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping Constraints.

RevisionLabelString 0..1 attr Version number of the Ecu Extract.

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

*Base [ARElement](#page-119-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-150-2)*

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX description specifying Communication and

ClientIdDefinitionSet \* ref Set of Client Identifiers that are used for inter-ECU

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in ContainerIPdus.

System.

**Tags:**

**Tags:**

PositiveInteger 0..1 attr Length of the partial networking request release

5

171 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Point.shortLabel

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of SW

client-server communication in the System.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Sets that are relevant in the context of the enclosing

atp.Splitkey=j1939SharedAddressCluster.shortName, j1939SharedAddressCluster.variationPoint.shortLabel

components to ECUs, mapping of data elements to

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of System Mapping can be provided by several parties using different names for the SystemMapping.

This element is not required when the System description

atp.Splitkey=mapping.shortName, mapping.variation

Communication and Topology.

Elements can be optional. **Stereotypes:** atpVariation

be referenced from the System Element.

**Tags:**vh.latestBindingTime=postBuild

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

signals, and mapping constraints).

is used for a network-only use-case. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

\* ref This reference identifies the InterpolationRoutineMapping

address space for the routing of messages. **Stereotypes:** atpSplitable; atpVariation

*Class* **System**

clientId DefinitionSet

containerIPdu HeaderByte Order

ecuExtract Version

interpolation Routine MappingSet

j1939Shared AddressCluster

pncVector Length

Topology.

**Tags:**atp.recommendedPackage=Systems

*Attribute Type Mult. Kind Note*

InterpolationRoutine MappingSet

J1939SharedAddress

Cluster

partial networking request release information vector that

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

defining the System. The System documentation can be

atp.Splitkey=systemDocumentation.shortName, system

the first activation of the RunnableEntity triggered by the mapped TimingEvent relative to the periodic activation of the time base of this TimingEvent. Unit: second.

attribute shall be greater than zero.

is defined in bytes as an index starting with 0.

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Cluster.variationPoint.shortLabel

composed of several chapters.

xml.sequenceOffset=-10

atp.Splitkey=swCluster.cpSoftwareCluster, sw

vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

4

**Tags:**

**Tags:**

Chapter \* aggr Possibility to provide additional documentation while

**Tags:**

atp.Status=draft

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

swCluster CpSoftwareCluster \* ref CP Software Clusters of this System

systemVersion RevisionLabelString 1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

*Referrable*, *[RTEEvent](#page-149-3)*, *[Referrable](#page-150-2) Attribute Type Mult. Kind Note*

<span id="page-171-1"></span>**Table A.77: System**

*Note* TimingEvent references the RunnableEntity that need to be started in response to the TimingEvent *Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-136-0)*, *Multilanguage*

offset TimeValue 0..1 attr The value makes an assumption about the time offset of

**Table A.78: TimingEvent**

172 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-171-2"></span>period TimeValue 0..1 attr Period of timing event in seconds. The value of this

*Class* **System**

[RootSwComposition](#page-151-1)

<span id="page-171-0"></span>[Prototype](#page-151-1)

rootSoftware Composition

system Documentation

*Class* **TimingEvent**

requirements / constraints. This supports for example the

ProjectObjectives <- MainRequirements <- Features <-

*Class Traceable* (abstract)

*Class* **Unit**

*Package* M2::MSR::AsamHdo::Units

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

*Subclasses* [StructuredReq,](#page-155-2) *TimingConstraint*, TraceableTable, TraceableText

reference target for all Traceables. *Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

Unit ) are applied as follows:

<span id="page-172-1"></span>*Element*, *[Referrable](#page-150-2)*

displayName SingleLanguageUnit Names

physical Dimension the offset (offsetSiToUnit ) are applied.

**Tags:**atp.recommendedPackage=Units

*Attribute Type Mult. Kind Note*

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

<span id="page-172-5"></span>Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

trace [Traceable](#page-172-5) \* ref This assocation represents the ability to trace to upstream

**Table A.79: Traceable**

*Note* This is a physical measurement unit. All units that might be defined should stem from SI units. In order to

x [{unit}] := y \* [{siUnit}] \* factorSiToUnit [[unit]/{siUnit}] + offsetSiToUnit [{unit}]

y {siUnit} := (x\*{unit} - offsetSiToUnit [{unit}]) / (factorSiToUnit [[unit]/{siUnit}]

*Base [ARElement](#page-119-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *Packageable*

For the calculation from SI-unit to the defined unit the factor (factorSiToUnit ) and the offset (offsetSiTo

For the calculation from a unit to SI-unit the reciprocal of the factor (factorSiToUnit ) and the negation of

file.

<span id="page-172-4"></span><span id="page-172-2"></span>[PhysicalDimension](#page-147-0) 0..1 ref This association represents the physical dimension to

<span id="page-172-3"></span>factorSiToUnit Float 0..1 attr This is the factor for the conversion from SI Units to units.

offsetSiToUnit Float 0..1 attr This is the offset for the conversion from and to siUnits.

**Table A.80: Unit**

173 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-172-0"></span>convert one unit into another factor and offset are defined.

bottom up tracing

RequirementSpecs <- BSW/AI **Tags:**xml.sequenceOffset=20

0..1 aggr This specifies how the unit shall be displayed in

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=50

documents or in user interfaces of tools.The displayName corresponds to the Unit.Display in an ASAM MCD-2MC

The inverse is used for conversion from units to SI Units.

which the unit belongs to. Note that only values with units of the same physical dimensions might be converted.

*Class* **UnitGroup**

*Package* M2::MSR::AsamHdo::Units

named "speed".

physical dimension.

*Element*, *[Referrable](#page-150-2)*

*Class ValueSpecification* (abstract)

*Class* **VariableDataPrototype**

executes.

*Referrable*, *[Referrable](#page-150-2)*

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

Specification, TextValueSpecification *Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify a logical grouping of units.The category denotes the unit

*Base [ARElement](#page-119-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-136-0)*, *MultilanguageReferrable*, *Packageable*

unit [Unit](#page-172-0) \* ref This represents one particular unit in the UnitGroup.

*Note* Base class for expressions leading to a value which can be used to initialize a data object.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses AbstractRuleBasedValueSpecification*, ApplicationValueSpecification, *CompositeValueSpecification*,

shortLabel Identifier 0..1 attr This can be used to identify particular value specifications

<span id="page-173-1"></span>**Table A.82: ValueSpecification**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-125-4)*, *[DataPrototype](#page-129-0)*, *[Identifiable](#page-136-0)*, *Multilanguage*

initValue [ValueSpecification](#page-173-0) 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.83: VariableDataPrototype**

174 of 174 Document ID 789: AUTOSAR\_TR\_ModelingShowCases

might lead to a situation where the memory allocation can be avoided.

ConstantReference, NotAvailableValueSpecification, [NumericalValueSpecification,](#page-144-8) ReferenceValue

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

<span id="page-173-0"></span>**Table A.81: UnitGroup**

In this way, e.g. country-specific unit systems (CATEGORY="COUNTRY") can be defined as well as

In the same way a group of equivalent units, can be defined which are used in different countries, by setting CATEGORY="EQUIV\_UNITS". KmPerHour and MilesPerHour could such be combined to one group named "vehicle\_speed". The unit MeterPerSec would not belong to this group because it is normally not used for vehicle speed. But all of the mentioned units could be combined to one group

Note that the UnitGroup does not ensure the physical compliance of the units. This is maintained by the

**Tags:**xml.sequenceOffset=20

for human readers, for example elements of a record type.

<span id="page-173-2"></span>system that the referenced units are associated to.

specific unit systems for certain application domains.

**Tags:**atp.recommendedPackage=UnitGroups