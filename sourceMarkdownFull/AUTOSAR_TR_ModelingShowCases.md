**Document Title** Modeling Show Cases Report

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Editorial Changes

Editorial Changes

Initial Release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 789

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2 of 166

— AUTOSAR CONFIDENTIAL —

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 166

writing from the publisher.

**Table of Contents**

4 of 166

[1 Introduction](#page-6-0) 7

[2 Overview](#page-7-0) 8

[3 Measurement and Calibration](#page-8-0) 9

[3.1 Introductory Show Case](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.1.1 Physical System](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.1.1.1 Components Overview](#page-10-0) . . . . . . . . . . . . . . . . . 11 [3.1.1.2 The Environment](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12 [3.1.1.3 The Plant](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.1.1.4 The Controller](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14 [3.1.2 AUTOSAR Modeling](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [3.1.3 RTE Generation, Measurement and Calibration](#page-16-0) . . . . . . . . 17 [3.1.3.1 FlatMap](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.1.3.2 ECU Documentation, Measurement and Calibration](#page-17-1) 18 [3.1.4 A2L File](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.1.5 Implementation in C](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [3.1.6 A walk with T\\_Plant through the Show Case](#page-22-0) . . . . . . . . . 23 [3.1.6.1 Physical System](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [3.1.6.2 AUTOSAR Modeling](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [3.1.6.3 System](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [3.1.6.4 ECU Configuration](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [3.1.6.5 RTE Generation](#page-38-0) . . . . . . . . . . . . . . . . . . . . 39 [3.1.6.6 Implementation in C](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [3.1.6.7 A2L File](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [3.1.6.8 Measurement and Calibration Tool](#page-43-0) . . . . . . . . . . 44 [3.1.7 Show cases in the Example](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [3.1.7.1 CompositionSwComponentTypes](#page-44-1) . . . . . . . . . . . 45 [3.1.7.2 ParameterSwComponentTypes](#page-45-0) . . . . . . . . . . . . 46 [3.1.7.3 ApplicationSwComponentTypes](#page-46-0) . . . . . . . . . . . . 47 [3.1.7.4 ParameterInterfaces](#page-51-0) . . . . . . . . . . . . . . . . . . 52 [3.1.7.5 SenderReceiverInterfaces](#page-54-0) . . . . . . . . . . . . . . . 55 [3.1.7.6 ApplicationDataTypes, Category VALUE](#page-55-0) . . . . . . . 56 [3.1.7.7 Units](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [3.1.7.8 PhysicalDimensions](#page-62-0) . . . . . . . . . . . . . . . . . . 63 [3.1.7.9 SwAddrMethods](#page-65-0) . . . . . . . . . . . . . . . . . . . . 66

[3.2 Advanced Show Case](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [3.2.1 General Objectives of the Model Structure](#page-66-1) . . . . . . . . . . 67 [3.2.1.1 The Ecu Description](#page-66-2) . . . . . . . . . . . . . . . . . . 67 [3.2.1.2 The Ecu Extract](#page-66-3) . . . . . . . . . . . . . . . . . . . . . 67 [3.2.1.3 Data Types and Data Objects](#page-67-0) . . . . . . . . . . . . . 68 [3.2.1.4 Axis, Curves and Maps](#page-68-0) . . . . . . . . . . . . . . . . 69 [3.2.1.5 Axis, Curves and Maps on ApplicationDataType level](#page-68-1) 69

— AUTOSAR CONFIDENTIAL —

[3.2.1.6 Axis, Curves and Maps on DataPrototype and](#page-70-0)

[A Mentioned Class Tables](#page-115-0) 116

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

5 of 166

[3.2.1.7 Arrays of Maps and Axes](#page-75-0) . . . . . . . . . . . . . . . 76 [3.2.1.8 Measurement of Modes](#page-76-0) . . . . . . . . . . . . . . . . 77 [3.2.2 Show cases in the Example](#page-78-0) . . . . . . . . . . . . . . . . . . . 79 [3.2.2.1 CompositionSwComponentTypes](#page-78-1) . . . . . . . . . . . 79 [3.2.2.2 ParameterSwComponentTypes](#page-83-0) . . . . . . . . . . . . 84 [3.2.2.3 ApplicationSwComponentTypes](#page-85-0) . . . . . . . . . . . . 86 [3.2.2.4 ParameterInterfaces](#page-89-0) . . . . . . . . . . . . . . . . . . 90 [3.2.2.5 ModeSwitchInterfaces](#page-92-0) . . . . . . . . . . . . . . . . . 93 [3.2.2.6 SenderReceiverInterfaces](#page-93-0) . . . . . . . . . . . . . . . 94 [3.2.2.7 ApplicationDataTypes, Category BOOLEAN](#page-96-0) . . . . . 97 [3.2.2.8 ApplicationDataTypes, Category VALUE](#page-97-0) . . . . . . . 98 [3.2.2.9 ApplicationDataTypes, Category COM\\_AXIS](#page-101-0) . . . . 102 [3.2.2.10 ApplicationDataTypes, Category CURVE](#page-103-0) . . . . . . . 104 [3.2.2.11 ApplicationDataTypes, Category MAP](#page-104-0) . . . . . . . . 105 [3.2.2.12 ApplicationArrayDataTypes](#page-105-0) . . . . . . . . . . . . . . 106 [3.2.2.13 ApplicationRecordDataTypes](#page-107-0) . . . . . . . . . . . . . 108 [3.2.2.14 ModeDeclarationGroups](#page-108-0) . . . . . . . . . . . . . . . . 109 [3.2.2.15 Units](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [3.2.2.16 PhysicalDimensions](#page-111-0) . . . . . . . . . . . . . . . . . . 112 [3.2.2.17 SwAddrMethods](#page-113-0) . . . . . . . . . . . . . . . . . . . . 114

[SwComponentPrototype level](#page-70-0) . . . . . . . . . . . . . 71

**References**

<span id="page-5-0"></span>[1] Methodology

6 of 166

AUTOSAR\_TR\_Methodology

<span id="page-5-1"></span>[2] Modeling Show Cases Examples

<span id="page-5-2"></span>[3] Software Component Template

<span id="page-5-3"></span>[4] Specification of Platform Types

AUTOSAR\_SWS\_PlatformTypes

AUTOSAR\_EXP\_ModelingShowCases

AUTOSAR\_TPS\_SoftwareComponentTemplate

— AUTOSAR CONFIDENTIAL —

The objective of this report is the illustration and execution of AUTOSAR modeling and

Each show case focuses on a few specific topics and gives an overview of their basic usage and their application in the field. Where appropriate, the show cases are based

• explanatory background on the functional use case for which the specific part of

• explanation of the processing results of these AUTOSAR models (e.g. C code,

• snippets of the full-blown examples. The complete examples are provided in the

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

• illustration of the AUTOSAR model content in form of interlinked tables

archive AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-5-1).

the AUTOSAR methodology (see [\[1\]](#page-5-0)) for selected show cases.

on real world applications of the AUTOSAR standard.

the AUTOSAR modeling is applied.

<span id="page-6-0"></span>**1 Introduction**

A2L files, ...)

It contains

The report is organized in chapters according to the main focus of the contained show cases. Each chapter contains a topic specific overview and at least one show case. Each chapter is self contained and understandable without reading any other chapter.

The technical report on the AUTOSAR Methodology [\[1\]](#page-5-0) deserves a special mentioning

In this first version of the technical report, the show cases are targeting the topic of measurement and calibration, involving the creation of A2L files based on AUTOSAR models. For these show cases, also the specification of the SoftwareComponent-

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

as accompanying document for going through the show cases.

Template [\[3\]](#page-5-2) is a good accompanying document.

<span id="page-7-0"></span>**2 Overview**

[1](#page-8-1) nor

<span id="page-8-0"></span>**3 Measurement and Calibration**

(or "characteristics") during the run-time of the ECU.

sor)

troller)

a MC system.

MAPs

9 of 166

• Validation of ECU functions

• Tracking of development errors

calibrated later on in their development.

<span id="page-8-2"></span><sup>2</sup>MAPs are similar to CURVEs but three dimensional

Measurements and Calibration (short: MC) is a major step in the development of electronic control units (ECUs). Measurement and Calibration systems (MC systems), involving software tools (MC tools) as well as the hardware to access an ECU (not in focus here), enable the developer to measure variables and to adapt calibration parameters

For instance, the following tasks are regularly done by "Measurement and Calibration"

• Adaptation to real hardware (e.g. inserting the electrical characteristics of a sen-

• Calibration of controllers (e.g. adjusting the parameters of a closed loop con-

The "Introductory Show Case" (see [3.1\)](#page-9-0), illustrates all basic artifacts on the way from a physical system that is to be controlled by an ECU until measuring and calibrating with

However, those advanced topics, their modeling in AUTOSAR as well as their transfer to a MC tool, is of particular interest: they are regularly needed and used the field. Therefore, the "Advanced Show Case" in chapter [3.2](#page-66-0) especially highlights these topics. This show case is directly derived from the real world modeling and structuring approach of a major Tier 1 in the powertrain domain. So it also illustrates "good practices" in the field for designing AUTOSAR systems which are to be measured and

<span id="page-8-1"></span><sup>1</sup>CURVEs are two dimensional functions defined via axis points and the corresponding function values.

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Interpolation or extrapolation is used to calculate function values that are not directly defined.

As didactic simplification only a few data types were used, e.g. neither CURVEs

[2](#page-8-2) were chosen, nor any [ApplicationCompositeDataType](#page-117-0).

• Tuning of ECU internal environment models (e.g. for "virtual sensors")

• Collecting data for automated optimization of parameters

<span id="page-9-0"></span>**3.1 Introductory Show Case**

files are still comprehensible.

<span id="page-9-1"></span>**3.1.1 Physical System**

measure TP lant.

10 of 166

As introduction to measurement and calibration with AUTOSAR a simple, artificial closed-loop control system was chosen. This allows interesting feedback of the system when using a MC tool. At the same time, the model, the source code and generated

A drawback is, that not all typical "real world" data types are featured, for instance.

This section contains a description of the physical system setup. It can safely be

<span id="page-9-2"></span>**Figure 3.1: Physical Overview**

Figure [3.1](#page-9-2) shows the major physical values and entities of our system. The control task is the following: The plant is a sensor in an airstream that requires heating. The temperature TP lant is to be controlled by the ECU. However, there is no direct way to

• TP lant depends on the temperature of the environment TEnv, i.e. the temperature

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

For the estimation of TP lant the following properties of the system are used:

of the air stream. TEnv can be measured directly.

Such topics are covered in the "Advanced Show Case", chapter [3.2.](#page-66-0)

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

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

means that time step 1 is the first, that is actually calculated by the ECU.

by the controller and therefore known.

be ignored for this control task.

<span id="page-10-0"></span>**3.1.1.1 Components Overview**

complex environment simulations.

11 of 166

controller inside the component Controller.

heat quantity that is currently stored within the plant.

IController as inputs and has the stored heat quantity as internal state.

◦C], for the boundaries,

the actual value of ∆t the frequency bandwidth of the physical properties in the system has to be taken into account. Decreasing the value of ∆t usually increases the quality of the sampling of physical signals up to a certain point where the costs of further decreasing the value of ∆t outweighs the benefit gained in terms of signal quality.

**Figure 3.3: Environment**

The modeling and implementation of the environment is not in the focus of this show

The generated profile is a random walk limited by an upper and a lower boundary, with

Assuming rand<sup>n</sup> [-] ∈ {−1, 0, 1} and n ∈ {1, 2, 3, ...} then T env<sup>n</sup> is characterized by this

◦

TLowLimit < T env<sup>n</sup> < THighLimit

If T env<sup>n</sup> would be outside one of the boundaries, it is set to the value of that boundary.

— AUTOSAR CONFIDENTIAL —

to see the controller and the plant model "in action" during run-time of the system.

and TStepSize [K], for the change of the temperature during one time step.

◦C] = −273.15 [◦C]):

C] = T envn−<sup>1</sup> [

◦C] is generated (pseudo) randomly. This is done in order

◦C] and THighLimit [

C] + TStepSize [K] · rand<sup>n</sup> [-]

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-11-0"></span>**3.1.1.2 The Environment**

case. The temperature T envn[

saturation at these boundaries.

equation (with T env<sup>0</sup> [

12 of 166

The random walk is configurable via TLowLimit [

T env<sup>n</sup> [

◦

if and only if T env<sup>n</sup> would be inside the boundaries, i.e.

K

mA s ]. Of course, the plant can only be heated

· ∆t[s]

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

J mA s <sup>i</sup> ]. For the calculations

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

— AUTOSAR CONFIDENTIAL —

Qheater<sup>n</sup> [J] = | I<sup>n</sup> | [mA] · hHeater <sup>h</sup>

1 h J K i

◦C] only happens at the interface of the component.

h J K i

For simplicity, this proportionality factor is considered to be 1 [ <sup>J</sup>

<span id="page-12-0"></span>**3.1.1.3 The Plant**

of our system.

conversion from and to [

With this, we have the following:

So Qplant<sup>n</sup> [J] ≥ 0 [J] shall always be true.

step. The proportionality factor is hHeater [

but causes the same heat up as −In. So we have

heat energy is stored in the plant.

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

— AUTOSAR CONFIDENTIAL —

Furthermore, it enables the controller to react faster after long deviations.

Qenv<sup>n</sup> [J] = (T env<sup>n</sup> [K] − Tn−<sup>1</sup> [K]) · hEnv <sup>h</sup>

], we have:

J K i

· ∆t[s]

◦C] at the interface of the compo-

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

step). With the proportionality factor hEnv [

step. With Qplant0[J] = 0[J], we have

<span id="page-13-0"></span>**3.1.1.4 The Controller**

output I<sup>n</sup> >= 0 for all n.

measured variable T<sup>n</sup> [K]:

14 of 166

Again, all temperatures are converted to and from [

previous steps. With eSum<sup>n</sup> [Ks] = 0 [Ks] we have:

nent. All internal calculation are done in [K].

to calculate the

h mA Ks i

The lower limit is 0 [Ks]. So if eSum<sup>n</sup> would fall below zero in time step n, we set eSumn[Ks] = 0 [Ks]. The upper limit is LMaxESum [Ks]. If eSum<sup>n</sup> would exceed LMaxESum

I<sup>n</sup> [mA] = eSum<sup>n</sup> [Ks] · k

0 [mA] ≤ I<sup>n</sup> [mA] ≤ LMaxESum [Ks] · k

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

h mA Ks i

> h mA Ks i

in time step n we set eSumn[Ks] = LMaxESum [Ks].

current I<sup>n</sup> [mA], i.e. the output of the controller:

So the limitations of the eSum<sup>n</sup> guarantee, that

15 of 166

The integral state eSum<sup>n</sup> of the controller is then amplified by k

<span id="page-15-0"></span>**3.1.2 AUTOSAR Modeling**

[cationSwComponentType](#page-119-0)s.

• [Environment](#page-49-0)

• [Controller](#page-46-1)

• [Plant](#page-47-0)

16 of 166

AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-5-1).

This section gives a brief overview of the AUTOSAR modeling. More insight can be gained by browsing through the hyper-linked tables in section [3.1.7.](#page-44-0) These tables are generated from the AUTOSAR model of this show case. If this is still not sufficient, the complete model is available in .arxml format in

**Figure 3.6: Example [Composition](#page-44-2)**

In this show case the components specified in section [3.1.1.1](#page-10-0) are modeled as [Appli-](#page-119-0)

To keep the example simple, no [SwcImplementation](#page-159-0)s were modeled. For some tasks, like generation of a MemMap for an embedded controller, this would be needed.

The in- and outputs of the [ApplicationSwComponentType](#page-119-0)s are modeled as [SenderReceiverInterface](#page-149-0). The internal state is realized as [implicitInter-](#page-160-0)[RunnableVariable](#page-160-0)s. Besides the illustrative aspect, the rationale for this design decision was that the internal state is likely to be used by more than one runnable in [ApplicationSwComponentType](#page-119-0)s (at least "outside" of an introductory show case).

— AUTOSAR CONFIDENTIAL —

For variables that should just be available for measurement in a MC tool, [arTyped-](#page-159-1)[PerInstanceMemory](#page-159-1)s are used. For this use case, no synchronization of access to the variable needs to be implemented, so the way with the least overhead was chosen.

All parameters in the specification of the components were put in a fourth [SwCompo-](#page-154-0)

A distinct [ParameterInterface](#page-140-0) was defined for the parameters of each of the three [ApplicationSwComponentType](#page-119-0)s. The respective [PPortPrototype](#page-139-0)s of the [Pa](#page-141-0)[rameterSwComponentType](#page-141-0) hold the [initValue](#page-140-1) for each [ParameterDataProto](#page-140-2)[type](#page-140-2) in the [PortPrototype](#page-143-0)s. Each [value](#page-139-1) is specified in a [ValueSpecification](#page-165-0)

The component types are instantiated in the [CompositionSwComponentType](#page-121-0) "[Com-](#page-44-2)

This [Composition](#page-44-2) is the type of the [rootSoftwareComposition](#page-163-0) of the ECU\_Extract. This also implies that all [SwComponentPrototype](#page-154-1)s of [Composi-](#page-44-2)

The McSupport file is an interface between the RTE generator and the A2L generator. A RTE generator provides a [McDataInstance](#page-135-0) for each calibrateable or measurable object. From logical view the generation of McSupport could be seen in two steps:

1. Provide unique names for all parameters, measurements, component prototypes which are instantiated one or multiple times. This is done by the used AUTOSAR

2. Generate the McSupport itself. This is usually done by the RTE generator. A2L supports only one global namespace, while AUTOSAR defines own namespaces within each [ARPackage](#page-115-1). This means, that on the one hand unique names are needed for all objects which are to be accessible during measurement and calibration (parameters, measurements, component prototypes). But on the other hand, unique names are needed for all other things that will appear in A2L, e.g. [CompuMethod](#page-122-0)s, [Unit](#page-164-0)s. For

AUTOSAR specifies additionally an [AliasNameSet](#page-116-0) to override names which is not

See AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-5-1) for the generated

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[nentType](#page-154-0), in the [ParameterSwComponentType](#page-141-0) "[Parameters](#page-45-1)".

Some information on the [FlatMap](#page-130-0) can be found in section [3.1.3.1.](#page-17-0)

<span id="page-16-0"></span>**3.1.3 RTE Generation, Measurement and Calibration**

them the RTE generator will create unique names.

Rte\_McSupportData.arxml file.

aggregated by a [ParameterProvideComSpec](#page-140-3).

[tion](#page-44-2) are mapped to one [EcuInstance](#page-126-0).

[position](#page-44-2)".

Authoring Tool.

used here.

<span id="page-17-0"></span>**3.1.3.1 FlatMap**

• [dataElement](#page-149-1)s

[VariableDataPrototype](#page-165-1)s.

In this show case, the [FlatMap](#page-130-0) gives unique names to the

The RTE-Generator uses this information for the generation of the McSupport file as

The [FlatMap](#page-130-0) consists of a [FlatInstanceDescriptor](#page-129-0) for each instance of these

The flat map for this use case can be found in

When developing an ECU one usual requirement is, that objects described in A2L can be easily found in the documentation of the ECU. This is a challenge since documentation is on the level of [SwComponentType](#page-154-0)s while A2L is defined on the level of a

• The names of [SwComponentPrototype](#page-154-1)s are potentially different to the names

• The names of [McDataInstance](#page-135-0)s are potentially different to the names of [Dat-](#page-125-0)

The challenge gets bigger, if types are instantiated multiple times. This issue needs to be solved by proper architecture, modeling conventions and clever generation of the

In this show case, this topic is only slightly touched by instantiating [TemperatureSRIF](#page-54-1) two times, for the interface transporting TEnv as well as for the interface transporting

It is demonstrated that the [FlatMap](#page-130-0) can be used to solve the issue. However, we manually crafted our [FlatMap](#page-130-0), which is usually not possible in the field. [FlatMap](#page-130-0)s are usually automatically generated by customizable, "clever", not standardized tools.

With the information in the McSupport file an A2L file is generated. However, for this generation the memory addresses for the variables and characteristics are needed. They are usually extracted from the map file that is output by the linker of the ECU

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

• [implicitInterRunnableVariable](#page-160-0)s

• [arTypedPerInstanceMemory](#page-159-1)s

well as for generation of the .c and .h files.

AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-5-1).

[System](#page-162-0) of [category](#page-131-0) "ECU\_EXTRACT".

of [SwComponentType](#page-154-0)s

[aPrototype](#page-125-0)s

[FlatMap](#page-130-0).

<span id="page-17-2"></span>**3.1.4 A2L File**

18 of 166

TP lant.

<span id="page-17-1"></span>**3.1.3.2 ECU Documentation, Measurement and Calibration**

executable. The exact process as well as the tool for the A2L file generation is not

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

An example A2L file is provided in AUTOSAR\_EXP\_ModelingShowCases.zip.

standardized.

<span id="page-19-0"></span>**3.1.5 Implementation in C**

<span id="page-19-1"></span>#include "Rte\_Environment.h"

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

20 of 166

{

The implementation in C is a straight forward realization of the physical specification within the AUTOSAR modeling (see section [3.1.1.1](#page-10-0) and [3.1.2\)](#page-15-0). Therefore, the listings are presented without further explanation besides the comments in the source code.

A remark on the (pseudo) random numbers generated in line 22 of Environment.c (Listing [3.1\)](#page-19-1): The numbers don't have good "pseudo randomness" properties but are sufficient for this show case, nevertheless. This way of generation was only chosen, because it fits in one line of C code without introducing a dependency to a library.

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

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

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

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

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

21 of 166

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

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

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

22 of 166

{

float32 lI;

,

<span id="page-22-0"></span>**3.1.6 A walk with T\_Plant through the Show Case**

dencies between all artifacts.

<span id="page-22-1"></span>**3.1.6.1 Physical System**

**3.1.6.1.1 Components**

23 of 166

This section revisits the complete show case, but focuses on one physical value: TP lant. It visits all artifacts and highlights all places that relate to TP lant to illustrate the depen-

Our journey begins at the physical system, where the value of the physical system

**Figure 3.7: Physical Overview**

It was located at the interface between two architectural components, sent by the Plant and received by the Controller. Furthermore a sequencing was introduced[3](#page-22-2)

<span id="page-22-2"></span><sup>3</sup>Please note that this sequencing is a design decision. As there is also a data flow from the Plant

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

i.e. in one time step the Plant is calculated before the Controller.

to the Controller one could also argue for another calculation sequence.

outside of the ECU is identified with a software value inside the ECU.

**Figure 3.8: Component Overview**

**Figure 3.9: Dependency between** QP lant **and** TP lant

**Figure 3.10: Heat flow from the Plant to the Environment**

**Figure 3.11: Calculation of the control error in the Controller**

Furthermore, calculations inside the components are done in Kelvin [K]. The conversion

This architecture, i.e. the layout of the physical system, is modeled in AUTOSAR. The functional behavior defined by the equations will be implemented in C Code later on.

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

TP lant is also used by the physical equations in the component Controller:

◦C] happens at the interface level.

The functional behavior is defined by the equations for the Plant

**3.1.6.1.2 Equations**

from and to [

24 of 166

<span id="page-23-0"></span>**3.1.6.2 AUTOSAR Modeling**

**3.1.6.2.1 Physical Dimension and Unit**

**Common [PhysicalDimension](#page-142-0) attributes**

**[shortName](#page-145-0)** Temperature

The corresponding ARXML description is:

**<LENGTH-EXP>**0**</LENGTH-EXP> <MASS-EXP>**0**</MASS-EXP> <TIME-EXP>**0**</TIME-EXP>**

**<CURRENT-EXP>**0**</CURRENT-EXP>**

TP lant shall have the [Unit](#page-164-0) DegreeCelsius:

**[shortName](#page-145-0)** DegreeCelsius

**[physicalDimension](#page-164-4)** Temparature

The corresponding ARXML description is:

**<SHORT-NAME>**DegreeCelsius**</SHORT-NAME>**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT>**

**<DISPLAY-NAME>**◦C**</DISPLAY-NAME>**

**<SHORT-NAME>**Temperature**</SHORT-NAME>**

**<TEMPERATURE-EXP>**1**</TEMPERATURE-EXP> <MOLAR-AMOUNT-EXP>**0**</MOLAR-AMOUNT-EXP>**

**<LUMINOUS-INTENSITY-EXP>**0**</LUMINOUS-INTENSITY-EXP>**

**<PHYSICAL-DIMENSION>**

**</PHYSICAL-DIMENSION>**

**[displayName](#page-164-1)** ◦C **[offsetSiToUnit](#page-164-2)** -273.15 **[factorSiToUnit](#page-164-3)** 1.0

**Common [Unit](#page-164-0) attributes**

**<UNIT>**

25 of 166

<span id="page-24-0"></span>**[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 0 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 1 **[timeExp](#page-142-7)** 0

A [PhysicalDimension](#page-142-0) is defined: TP lant is a temperature.

**Table 3.1: PhysicalDimension Temparature**

**Listing 3.4: Physical Dimension of Temperature**

<span id="page-24-1"></span>**Table 3.2: Unit DegreeCelsius**

**Listing 3.5: Unit Degree Celsius**

— AUTOSAR CONFIDENTIAL —

**<OFFSET-SI-TO-UNIT>**-273.15**</OFFSET-SI-TO-UNIT> <PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION"**>**

The following is presented for completeness, although not directly needed for TP lant. It is possible to link more than one unit to a physical dimension. So in the model, there is

**Table 3.3: Unit Kelvin**

**Listing 3.6: Unit Kelvin**

/McInt/PhysicalDimensions/Temparature

**</PHYSICAL-DIMENSION-REF>**

**[physicalDimension](#page-164-4)** [Temperature](#page-24-0)

**<SHORT-NAME>**Kelvin**</SHORT-NAME> <DISPLAY-NAME>**K**</DISPLAY-NAME>**

**</PHYSICAL-DIMENSION-REF>**

**Common [ApplicationDataType](#page-118-0) attributes**

**[shortName](#page-145-0)** Temperature\_C

**[unit](#page-158-0)** [DegreeCelsius](#page-24-1)

**[desc](#page-131-1)** Type for a temperature in [◦C]

**3.1.6.2.2 Application Data Type**

**[category](#page-131-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

/McInt/PhysicalDimensions/Temparature

**<PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION"**>**

A new [ApplicationDataType](#page-118-0) is defined for temperatures in degree Celsius:

<span id="page-25-0"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

also a definition for the unit Kelvin:

**[shortName](#page-145-0)** Kelvin **[displayName](#page-164-1)** K **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0

The corresponding ARXML Code is:

**Common [Unit](#page-164-0) attributes**

**</UNIT>**

**<UNIT>**

**</UNIT>**

**Range**

**[compuDenominator](#page-123-2)**

−273.15 + 1 ∗ Internal 1

4

**Table 3.4: ApplicationDataType Temperature\_C**

The corresponding ARXML Code is split between the definition of the [Application-](#page-118-0)

**Listing 3.7: Datatype**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<UNIT-REF DEST=**"UNIT"**>**/McInt/Units/DegreeCelsius**</UNIT-REF>**

**Listing 3.8: Conversion**

**<UNIT-REF DEST=**"UNIT"**>**/McInt/Units/DegreeCelsius**</UNIT-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

and the [CompuMethod](#page-122-0), which is referenced by the [ApplicationDataType](#page-118-0):

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [compuNumerator](#page-123-1) /**

- - - P hys =

**Conversion**

[DataType](#page-118-0):

**<DESC>**

**</DESC>**

**[category](#page-131-0)** LINEAR

**direction** [compuInternalToPhys](#page-123-0)

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS>**

**<COMPU-METHOD>**

**<DESC>**

**</DESC>**

27 of 166

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**LINEAR**</CATEGORY>**

**<COMPU-RATIONAL-COEFFS> <COMPU-NUMERATOR> <V>**-273.15**</V>**

**<COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**Temperature\_C**</SHORT-NAME>**

**<DISPLAY-FORMAT>**%.1f**</DISPLAY-FORMAT>**

**<L-2 L=**"EN"**>**Conversion from [◦C] to [K]**</L-2>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>** /McInt/CompuMethods/Temperature\_C

**<SW-DATA-DEF-PROPS>**

**<SHORT-NAME>**Temperature\_C**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Type for a temperature in [◦C]**</L-2>**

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

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

here:

28 of 166

**</COMPU-METHOD>**

sented later on.

**</COMPU-NUMERATOR> <COMPU-DENOMINATOR>**

**</COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>**

**</COMPU-INTERNAL-TO-PHYS>**

This [ApplicationDataType](#page-118-0) is mapped to the [ImplementationDataType](#page-132-0) float32. The [DataTypeMappingSet](#page-126-1) that contains this [DataTypeMap](#page-125-1) is referenced inside the [SwcInternalBehavior](#page-159-2)s of the [ApplicationSwComponentType](#page-119-0)s pre-

**Listing 3.9: Type Mapping**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>** /AUTOSAR\_PlatformTypes/ImplementationDataTypes/float32

For completeness, also the ARXML containing the definition of float32 is inserted

**Listing 3.10: Implementation Type and Base Type**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_PlatformTypes/

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

— AUTOSAR CONFIDENTIAL —

**<SHORT-NAME>**DataTypeMappingSet**</SHORT-NAME>**

**</APPLICATION-DATA-TYPE-REF>**

**</IMPLEMENTATION-DATA-TYPE-REF>**

/McInt/ApplicationDataTypes/Temperature\_C

**<SHORT-NAME>**AUTOSAR\_PlatformTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

SwBaseTypes/float32**</BASE-TYPE-REF>**

...

...

**</AR-PACKAGE>**

**3.1.6.2.3 Port Interface**

...

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

**</ELEMENTS> </AR-PACKAGE>**

**<SHORT-NAME>**SwBaseTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>**

The [Temperature\\_C](#page-25-0) is used to define the [SenderReceiverInterface](#page-149-0) which is used to type the "transport" of a temperature in degree Celsius between [SwCompo](#page-154-0)[nentType](#page-154-0)s. Please note that in the show case, this [PortInterface](#page-143-1) is not only used

**Table 3.5: SenderReceiverInterface TemperatureSRIF**

**Listing 3.11: Port Interface**

— AUTOSAR CONFIDENTIAL —

**<L-2 L=**"EN"**>**Interface type for transferring temperatures in [◦C]**</L-2**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

to type the "transport" of TP lant, but also to type the "transport" of TEnv.

**[desc](#page-131-1)** Interface type for transferring temperatures in [◦C]

**Common [SenderReceiverInterface](#page-149-0) attributes**

**[shortName](#page-145-0)** TemperatureSRIF

<span id="page-28-0"></span>**properties of [VariableDataPrototype](#page-165-1)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**<SENDER-RECEIVER-INTERFACE>**

**<IS-SERVICE>**false**</IS-SERVICE>**

**<SHORT-NAME>**TemperatureSRIF**</SHORT-NAME>**

**[type](#page-121-1)** [Temperature\\_C](#page-25-0)

**properties of the dataElementss**

**[shortName](#page-145-0)** T

**[swAddrMethod](#page-156-1)** [VAR](#page-29-0)

In ARXML:

29 of 166

**<DESC>**

**> </DESC>**

**<DATA-ELEMENTS>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**T**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**[desc](#page-131-1)** Memory section for variables

**[KeywordPolicy](#page-149-3)** [addrMethodShortName](#page-137-1)

<span id="page-29-0"></span>-

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

VAR**</SW-ADDR-METHOD-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

For completeness, also the referenced [SwAddrMethod](#page-149-2) is described here:

**<SW-ADDR-METHOD-REF DEST=**"SW-ADDR-METHOD"**>**/McInt/SwAddrMethods/

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/McInt/ ApplicationDataTypes/Temperature\_C**</TYPE-TREF>**

**Table 3.6: SwAddrMethod VAR**

**Listing 3.12: Software Address Method**

The two [ApplicationSwComponentType](#page-119-0)s [Controller](#page-32-0) and [Plant](#page-30-0) are using

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**Common [SwAddrMethod](#page-149-2) attributes [shortName](#page-145-0)** VAR

**[sectionType](#page-150-0)** [var](#page-137-0)

**[option](#page-150-2)** safetyQM

**<SHORT-NAME>**VAR**</SHORT-NAME>**

**<OPTION>**safetyQM**</OPTION>**

**<L-2 L=**"EN"**>**Memory section for variables**</L-2>**

**[memoryAllocation-](#page-149-3)**

**[sectionInitializa-](#page-150-1)**

**<SW-ADDR-METHOD>**

**<DESC>**

**</DESC> <OPTIONS>**

**</OPTIONS> </SW-ADDR-METHOD>**

**3.1.6.2.4 Software Components**

**[tionPolicy](#page-150-1)**

In ARXML:

TP lant.

In [Plant](#page-30-0) a [PPortPrototype](#page-139-0), typed by [TemperatureSRIF](#page-28-0), is defined for sending

Furthermore [dataWriteAccess](#page-147-0) is granted to the single [RunnableEntity](#page-146-0) in this [ApplicationSwComponentType](#page-119-0). You also see the [symbol](#page-149-4), i.e. the name of the implementing C function, as well as the [TimingEvent](#page-163-1) that triggers the execution of the [RunnableEntity](#page-146-0). These two are of further interest for tying together the system.

**[desc](#page-131-1)** Port for sending out the estimated temperature of the plant

**Table 3.7: ApplicationSwComponentType Plant**

**Listing 3.13: Plant**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**

— AUTOSAR CONFIDENTIAL —

**<L-2 L=**"EN"**>**Port for sending out the estimated temperature of the

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<SHORT-NAME>**PlantTemperaturePPP**</SHORT-NAME>**

/McInt/PortInterfaces/TemperatureSRIF

**Common [ApplicationSwComponentType](#page-119-0) attributes**

**[shortName](#page-145-0)** PlantTemperaturePPP

**[providedInterface](#page-139-2)** [TemperatureSRIF](#page-28-0)

**[internalBehavior](#page-120-0)** PlantInternalBehavior

**[shortName](#page-145-0)** Plant

<span id="page-30-0"></span>**properties of [PPortPrototype](#page-139-0)**

**properties of the [port](#page-154-2)s**

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-160-1)s**

**<PORTS>**

**<DESC>**

**</DESC>**

**properties of [TimingEvent](#page-163-1)**

**[period](#page-164-5)** 0.1

**<P-PORT-PROTOTYPE>**

plant**</L-2>**

**</P-PORT-PROTOTYPE>**

**</PROVIDED-INTERFACE-TREF>**

**properties of [RunnableEntity](#page-146-0)**

<span id="page-30-1"></span>**[shortName](#page-145-0)** plantRE

**[symbol](#page-149-4)** plantRE\_func

**[shortName](#page-145-0)** plant100ms **[startOnEvent](#page-144-0)** [plantRE](#page-30-1)

**<APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**Plant**</SHORT-NAME>**

out TP lant.

**[ ... ]**

In ARXML:

31 of 166

**[ ... ]**

... **</PORTS>**

**<INTERNAL-BEHAVIORS> <SWC-INTERNAL-BEHAVIOR>**

**<EVENTS>**

**<TIMING-EVENT>**

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

**</EVENTS>**

**<RUNNABLES>**

...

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

32 of 166

**</RUNNABLES>**

**</TARGET-DATA-PROTOTYPE-REF>**

**<SHORT-NAME>**PlantInternalBehavior**</SHORT-NAME>**

/McInt/DataTypeMappings/DataTypeMappingSet

**<START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**

**<SHORT-NAME>**DWA\_PlantTemperature**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**

/McInt/PortInterfaces/TemperatureSRIF/T

In [Controller](#page-32-0) a [RPortPrototype](#page-144-1), typed by [TemperatureSRIF](#page-28-0), is defined for

Furthermore [dataReadAccess](#page-146-1) is granted to the single [RunnableEntity](#page-146-0) in this [Ap](#page-119-0)[plicationSwComponentType](#page-119-0). You also see the [symbol](#page-149-4), i.e. the name of the implementing C function, as well as the [TimingEvent](#page-163-1) that triggers the execution of the [RunnableEntity](#page-146-0). These two are of further interest for tying together the system.

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

/McInt/SwComponents/Plant/PlantTemperaturePPP

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**

/McInt/SwComponents/Plant/PlantInternalBehavior/plantRE

**<SHORT-NAME>**plant100ms**</SHORT-NAME>**

**<SHORT-NAME>**plantRE**</SHORT-NAME>**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"**>**

**Common [ApplicationSwComponentType](#page-119-0) attributes**

**[shortName](#page-145-0)** TemperatureRPP

**[requiredInterface](#page-144-2)** [TemperatureSRIF](#page-28-0)

**[desc](#page-131-1)** Port to receive the temperature of the plant

**Table 3.8: ApplicationSwComponentType Controller**

**Listing 3.14: Controller**

**<L-2 L=**"EN"**>**Port to receive the temperature of the plant**</L-2>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**

**<SHORT-NAME>**ControllerInternalBehavior**</SHORT-NAME>**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"**>** /McInt/DataTypeMappings/DataTypeMappingSet

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[internalBehavior](#page-120-0)** ControllerInternalBehavior

**[shortName](#page-145-0)** Controller

<span id="page-32-0"></span>**properties of [RPortPrototype](#page-144-1)**

**properties of the [port](#page-154-2)s**

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-160-1)s**

**<PORTS>**

**<DESC>**

**</DESC>**

... **</PORTS>**

33 of 166

**properties of [TimingEvent](#page-163-1)**

**[period](#page-164-5)** 0.1

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS> <SWC-INTERNAL-BEHAVIOR>**

**properties of [RunnableEntity](#page-146-0)**

<span id="page-32-1"></span>**[shortName](#page-145-0)** ControllerRE **[symbol](#page-149-4)** controllerRE\_func

**[shortName](#page-145-0)** controller100ms **[startOnEvent](#page-144-0)** [ControllerRE](#page-32-1)

**<APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**Controller**</SHORT-NAME>**

**</REQUIRED-INTERFACE-TREF>**

**<DATA-TYPE-MAPPING-REFS>**

**</DATA-TYPE-MAPPING-REF> </DATA-TYPE-MAPPING-REFS>**

**<SHORT-NAME>**TemperatureRPP**</SHORT-NAME>**

/McInt/PortInterfaces/TemperatureSRIF

**[ ... ]**

In ARXML:

**[ ... ]**

**<EVENTS>**

**<TIMING-EVENT>**

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

**<DATA-READ-ACCESSS> <VARIABLE-ACCESS>**

**</VARIABLE-ACCESS> </DATA-READ-ACCESSS>**

**</RUNNABLE-ENTITY>**

**[shortName](#page-145-0)** Composition

**properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CPT\_Controller **[type](#page-154-3)** [Controller](#page-32-0) **properties of [SwComponentPrototype](#page-154-1)**

**properties of the [component](#page-121-2)s**

34 of 166

**</SWC-INTERNAL-BEHAVIOR> </INTERNAL-BEHAVIORS>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**Common [CompositionSwComponentType](#page-121-0) attributes**

...

**</RUNNABLES>**

**<ACCESSED-VARIABLE> <AUTOSAR-VARIABLE-IREF>**

**</PORT-PROTOTYPE-REF>**

**</AUTOSAR-VARIABLE-IREF> </ACCESSED-VARIABLE>**

**</TARGET-DATA-PROTOTYPE-REF>**

[Prototype](#page-154-1)s are connected by an [AssemblySwConnector](#page-120-1):

**</EVENTS>**

**<RUNNABLES>**

...

ControllerRE **</START-ON-EVENT-REF> <PERIOD>**0.1**</PERIOD>**

**<SHORT-NAME>**controller100ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**

**<SHORT-NAME>**ControllerRE**</SHORT-NAME>**

**<SHORT-NAME>**DRA\_temperature**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>** /McInt/SwComponents/Controller/TemperatureRPP

/McInt/PortInterfaces/TemperatureSRIF/T

The two [ApplicationSwComponentType](#page-119-0)s are then used to type [SwComponent-](#page-154-1)[Prototype](#page-154-1)s in the [Composition](#page-33-0). The [PortPrototype](#page-143-0)s of the [SwComponent-](#page-154-1)

<span id="page-33-0"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**

/McInt/SwComponents/Controller/ControllerInternalBehavior/

4

**Table 3.9: CompositionSwComponentType Composition**

**Listing 3.15: Composision**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/McInt/SwComponents

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/McInt/SwComponents

ASC\_CPT\_Plant\_TemperaturePPP\_CPT\_Controller\_TemperatureRPP**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/ SwComponents/Composition/CPT\_Plant**</CONTEXT-COMPONENT-REF> <TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/McInt/SwComponents/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/

In the ECU\_Extract, i.e. a [System](#page-162-0) with [category](#page-131-0) ECU\_EXTRACT, the [Composi](#page-33-0)[tion](#page-33-0) is used to type the [rootSoftwareComposition](#page-163-0). All [SwComponentProto](#page-154-1)[type](#page-154-1)s in [Composition](#page-33-0) are mapped to the single [EcuInstance](#page-126-0) in this show case.

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/McInt/SwComponents/

SwComponents/Composition/CPT\_Controller**</CONTEXT-COMPONENT-REF>**

Plant/PlantTemperaturePPP**</TARGET-P-PORT-REF>**

Controller/TemperatureRPP**</TARGET-R-PORT-REF>**

**[shortName](#page-145-0)** CPT\_Plant **[type](#page-154-3)** [Plant](#page-30-0)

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

**<COMPONENTS>**

**</COMPONENTS> <CONNECTORS>**

**<SHORT-NAME>**

...

...

<span id="page-34-0"></span>**3.1.6.3 System**

35 of 166

**<SHORT-NAME>**Composition**</SHORT-NAME>**

/Controller**</TYPE-TREF>**

**<SHORT-NAME>**CPT\_Plant**</SHORT-NAME>**

**<SHORT-NAME>**CPT\_Controller**</SHORT-NAME>**

**[ ... ]**

In ARXML:

**Listing 3.16: System and EcuInstance**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**

**<ECU-INSTANCE-REF DEST=**"ECU-INSTANCE"**>**/McInt/System/EcuInstance**</**

**<FLAT-MAP-REF DEST=**"FLAT-MAP"**>**/McInt/System/FlatMap**</FLAT-MAP-REF> <SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**

The [FlatMap](#page-130-0) that is referenced in the ECU\_Extract, gives the name TPlant to a [dataElement](#page-149-1) (see [ecuExtractReference](#page-129-1) below). The name TPlant is later on

**Listing 3.17: FlatMap**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

/McInt/System/EcuExtract/RootSwCompositionPrototype

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>** /McInt/SwComponents/Composition/CPT\_Controller

/McInt/System/EcuExtract/RootSwCompositionPrototype

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**

/McInt/SwComponents/Composition/CPT\_Plant

**<SHORT-NAME>**RootSwCompositionPrototype**</SHORT-NAME>**

/McInt/SwComponents/Composition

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

displayed in the MC Tool.

**<FLAT-MAP>**

36 of 166

**<SYSTEM>**

**<SHORT-NAME>**EcuInstance**</SHORT-NAME>**

**<SHORT-NAME>**EcuExtract**</SHORT-NAME> <CATEGORY>**ECU\_EXTRACT**</CATEGORY>**

**<SHORT-NAME>**SystemMapping**</SHORT-NAME>**

**</CONTEXT-COMPOSITION-REF>**

**</TARGET-COMPONENT-REF>**

**</CONTEXT-COMPOSITION-REF>**

**</TARGET-COMPONENT-REF>**

**<SHORT-NAME>**SwcToEcuMapping**</SHORT-NAME>**

**<SHORT-NAME>**FlatMap**</SHORT-NAME>**

**<SHORT-NAME>**TPlant**</SHORT-NAME> <ECU-EXTRACT-REFERENCE-IREF>**

TemperatureSRIF/T**</TARGET-REF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/McInt/ System/EcuExtract/RootSwCompositionPrototype**</CONTEXT-ELEMENT-**

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/McInt/PortInterfaces/

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/ SwComponents/Composition/CPT\_Plant**</CONTEXT-ELEMENT-REF> <CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/McInt/SwComponents/

There are further things that need to be defined before the RTE and the OS can be generated. For instance, the order in which the [RTEEvent](#page-144-3)s for the [RunnableEntity](#page-146-0)s are invoked and the assignment to an OsTask. This is done via [EcucModuleCon-](#page-127-0)

**Listing 3.18: RTE Config**

**<DEFINITION-REF ...>**.../RteEventToTaskMapping**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RtePositionInTask**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RteMappedToTaskRef**</DEFINITION-REF>**

**<VALUE-REF DEST=**"TIMING-EVENT"**>**.../controller100ms**</VALUE-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<VALUE-REF ...>**.../OS/OS\_CFG/task\_100ms**</VALUE-REF>**

**<DEFINITION-REF ...>**.../RteEventRef**</DEFINITION-REF>**

[figurationValues](#page-127-0). The interesting parts of the RTE configuration are:

**<SHORT-NAME>**controller100ms**</SHORT-NAME>**

Plant/PlantTemperaturePPP**</CONTEXT-ELEMENT-REF>**

**<FLAT-INSTANCE-DESCRIPTOR>**

**<INSTANCES>**

**REF>**

...

...

...

...

37 of 166

**</INSTANCES> </FLAT-MAP>**

<span id="page-36-0"></span>**3.1.6.4 ECU Configuration**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**3**</VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<SHORT-NAME>**plant100ms**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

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

**<ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**<DEFINITION-REF ...>**.../OsTask**</DEFINITION-REF>**

These configurations are tied to the ECU\_Extract by an [EcucValueCollection](#page-129-2):

**Listing 3.20: EcuC Value Collection**

— AUTOSAR CONFIDENTIAL —

**<ECU-EXTRACT-REF DEST=**"SYSTEM"**>**/McInt/System/EcuExtract**</ECU-EXTRACT-**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

...

...

...

in the generated C code:

**<AR-PACKAGE>**

**<ELEMENTS>**

**<CONTAINERS>** ...

...

**REF> <ECUC-VALUES>**

38 of 166

...

**<DEFINITION-REF ...>**.../RteEventToTaskMapping**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RtePositionInTask**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RteMappedToTaskRef**</DEFINITION-REF>**

This part of the OS configuration defines the name of the OSTask, that we see later on

**Listing 3.19: OsConfig**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Os**</**

**<VALUE-REF ...>**.../OS/OS\_CFG/task\_100ms**</VALUE-REF>**

**<DEFINITION-REF ...>**.../RteEventRef**</DEFINITION-REF> <VALUE-REF DEST=**"TIMING-EVENT"**>**.../plant100ms**</VALUE-REF>**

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

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<sup>2</sup> #define Rte\_IRead\_plantRE\_EnvTemperatureRPP\_T() ((CONST(float32, RTE\_DATA)) Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf0.value )

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL> <ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

examples only and may differ if different RTE generators are used.

**CONFIGURATION-VALUES-REF>**

**CONFIGURATION-VALUES-REF>**

**</ECUC-VALUES>**

<span id="page-38-0"></span>**3.1.6.5 RTE Generation**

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

<sup>1</sup> ...

39 of 166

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

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

40 of 166

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<MC-VARIABLE-INSTANCES> <MC-DATA-INSTANCE>**

and to read TP lant in the Controller

**Listing 3.23: Rte\_Controller.h**

was generated. Furthermore, the McSupport file is generated as an interface between the "AUTOSAR world" and the "A2L world". As the reader can see, this is a compilation

**Listing 3.24: McSupportData**

**<L-2 L=**"EN"**>**Type for a temperature in [◦C]**</L-2>**

System/FlatMap/TPlant**</FLAT-MAP-ENTRY-REF>**

TYPE"**>**float32**</BASE-TYPE-REF>**

**<DISPLAY-FORMAT>**%.1f**</DISPLAY-FORMAT>**

**</SW-DATA-DEF-PROPS-CONDITIONAL> </SW-DATA-DEF-PROPS-VARIANTS>**

**<UNIT-REF BASE=**"Rte\_MCSD\_Units" **DEST=**"UNIT"**>** McInt\_Units\_DegreeCelsius**</UNIT-REF>**

— AUTOSAR CONFIDENTIAL —

**<FLAT-MAP-ENTRY-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/McInt/

**<BASE-TYPE-REF BASE=**"Rte\_MCSD\_SwBaseTypes" **DEST=**"SW-BASE-

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS> <COMPU-METHOD-REF BASE=**"Rte\_MCSD\_CompuMethods" **DEST=**"COMPU -METHOD"**>**McInt\_CompuMethods\_Temperature\_C**</COMPU-**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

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

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<DISPLAY-NAME>**◦C**</DISPLAY-NAME>**

**PHYSICAL-DIMENSION-REF>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

internal computations**</L-2>**

**<UNIT-REF BASE=**"Rte\_MCSD\_Units" **DEST=**"UNIT"**>** McInt\_Units\_DegreeCelsius**</UNIT-REF>**

**<SHORT-NAME>**PhysicalDimensions**</SHORT-NAME>**

**<SHORT-NAME>**McInt\_PhysicalDimensions\_Temparature**</SHORT-NAME>**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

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

**<LENGTH-EXP>**0**</LENGTH-EXP> <MASS-EXP>**0**</MASS-EXP> <TIME-EXP>**0**</TIME-EXP>**

**<CURRENT-EXP>**0**</CURRENT-EXP>**

**<TEMPERATURE-EXP>**1**</TEMPERATURE-EXP>**

**</COMPU-METHOD>**

...

41 of 166

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**McInt\_Units\_DegreeCelsius**</SHORT-NAME>**

**<PHYSICAL-DIMENSION-REF BASE=**"Rte\_MCSD\_PhysicalDimensions" **DEST=**" PHYSICAL-DIMENSION"**>**McInt\_PhysicalDimensions\_Temparature**</**

**<SHORT-NAME>**McInt\_CompuMethods\_Temperature\_C**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Conversion from [◦C] at an interface to [K] for

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**-273.15**</OFFSET-SI-TO-UNIT>**

**<ELEMENTS> <UNIT>**

**</UNIT>** ...

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<COMPU-METHOD>**

**<MOLAR-AMOUNT-EXP>**0**</MOLAR-AMOUNT-EXP>**

**<SHORT-NAME>**SwBaseTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

<sup>3</sup> FUNC (void, Plant\_CODE) plantRE\_func (void)

<sup>7</sup> float32 lTPlant = lQPlant;

**</PHYSICAL-DIMENSION>**

... **</AR-PACKAGE> <AR-PACKAGE>**

...

...

<sup>2</sup> ...

<sup>10</sup> ...

<sup>13</sup> ...

<sup>16</sup> }

<sup>2</sup> ...

<sup>7</sup> ...

<sup>4</sup> {

42 of 166

<sup>4</sup> { <sup>5</sup> ...

**<ELEMENTS> <SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-41-0"></span>**3.1.6.6 Implementation in C**

<sup>1</sup> #include "Rte\_Plant.h"

<sup>12</sup> lTPlant = lQPlant;

<sup>1</sup> #include "Rte\_Controller.h"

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

<sup>5</sup> /\* read input, define output variable \*/ <sup>6</sup> float32 lT = Rte\_IRead\_ControllerRE\_TemperatureRPP\_T();

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<sup>9</sup> \*Rte\_Pim\_QEnv() = (lTenv - lTPlant) \* lEFactor \* lDt;

<sup>15</sup> Rte\_IWrite\_plantRE\_PlantTemperaturePPP\_T(lTPlant);

<sup>3</sup> FUNC (void, Controller\_CODE) controllerRE\_func (void)

The Plant uses the MACRO, generated by the RTE generator, to write TP lant:

/\* store current error in PIM to make it measurable \*/

Using the McSupport file and the map file from the linker, an example A2L file was generated for this show case. The snippet below is an example only and could differ if

**Listing 3.27: A2L File**

 ... }

<span id="page-42-0"></span>**3.1.6.7 A2L File**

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

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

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

43 of 166

DERIVED

 LINEAR "%f" "

 "TPlant" FLOAT32\_IEEE

<span id="page-43-0"></span>**3.1.6.8 Measurement and Calibration Tool**

4

44 of 166

of the micro controller

not presented because this is not in the focus of this show case.

The A2L file is then used by a MC tool to measure TP lant. Of course, in addition to the A2L file a suitable ECU access[4](#page-43-1) must be available, to actually do measurement and calibration with the AUTOSAR system of this show case. However, the ECU access is

Below is a typical screen shot from a MC tool during an actual measurement and cali-

**Figure 3.12: Screenshot of a MC Tool**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-43-1"></span>for instance, a measurement and calibration service like XCP or a hardware access to the memory

bration task. You can see TP lant measured and displayed in degree Celsius.

<span id="page-44-0"></span>**3.1.7 Show cases in the Example**

**[shortName](#page-145-0)** Composition

<span id="page-44-2"></span>**properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CPT\_Controller **[type](#page-154-3)** [Controller](#page-46-1) **properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CPT\_Parameters **[type](#page-154-3)** [Parameters](#page-45-1) **properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CPT\_Environment **[type](#page-154-3)** [Environment](#page-49-0)

**Table 3.10: CompositionSwComponentType Composition**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-145-0)** CPT\_Plant **[type](#page-154-3)** [Plant](#page-47-0) **properties of [SwComponentPrototype](#page-154-1)**

**properties of the [component](#page-121-2)s**

45 of 166

<span id="page-44-1"></span>**3.1.7.1 CompositionSwComponentTypes**

**Common [CompositionSwComponentType](#page-121-0) attributes**

<span id="page-45-0"></span>**3.1.7.2 ParameterSwComponentTypes**

**[shortName](#page-145-0)** Parameters

**[shortName](#page-145-0)** ControllerPPP

**[providedInterface](#page-139-2)** [ControllerPIF](#page-51-1)

<span id="page-45-1"></span>**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**[shortName](#page-145-0)** DtPPP

**[providedInterface](#page-139-2)** [DtPIF](#page-53-0)

46 of 166

**[shortName](#page-145-0)** PlantPPP

**[providedInterface](#page-139-2)** [PlantPIF](#page-51-2)

**[shortName](#page-145-0)** EnvironmentPPP

**[providedInterface](#page-139-2)** [EnvironmentPIF](#page-52-0)

**[desc](#page-131-1)** Time of one time step

**properties of the [port](#page-154-2)s**

**Common [ParameterSwComponentType](#page-141-0) attributes**

**[desc](#page-131-1)** Type for providing the parameters to the ApplicationSwCompoments

**[desc](#page-131-1)** Port for providing the parameters for the controller

**[desc](#page-131-1)** Port for providing the parameters for the plant

**[desc](#page-131-1)** Port for providing the parameters for the environment

**Table 3.11: ParameterSwComponentType Parameters**

— AUTOSAR CONFIDENTIAL —

<span id="page-46-0"></span>**3.1.7.3 ApplicationSwComponentTypes**

**[shortName](#page-145-0)** TemperatureRPP

**[requiredInterface](#page-144-2)** [TemperatureSRIF](#page-54-1)

**[desc](#page-131-1)** Port to receive the temperature of the plant

**[desc](#page-131-1)** Port to get the parameters for the controller

**[desc](#page-131-1)** Port to get delta t, i.e. time of one time step

<span id="page-46-2"></span>**Table 3.12: ApplicationSwComponentType Controller**

**properties of [implicitInterRunnableVariable](#page-160-0)s / [explicitInterRunnableVariable](#page-160-2)s**

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Internal state of the controller: the sum of control errors

**[internalBehavior](#page-120-0)** [ControllerInternalBehavior](#page-46-2)

**[desc](#page-131-1)** Port for sending out the current output by this controller

**[shortName](#page-145-0)** Controller

<span id="page-46-1"></span>**properties of [RPortPrototype](#page-144-1)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**[shortName](#page-145-0)** DtRPP

**[requiredInterface](#page-144-2)** [DtPIF](#page-53-0)

**Common [SwcInternalBehavior](#page-159-2) attributes**

**properties of [VariableDataPrototype](#page-165-1)**

**properties of the arTypedPerInstaceMemorys properties of [VariableDataPrototype](#page-165-1)**

**[shortName](#page-145-0)** ESum

**[type](#page-121-1)** [ESum](#page-57-0) **[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [CODE](#page-65-1)

47 of 166

**[shortName](#page-145-0)** ControllerInternalBehavior

**[shortName](#page-145-0)** CurrentPPP

**[providedInterface](#page-139-2)** [CurrentSRIF](#page-54-2)

**[shortName](#page-145-0)** ControllerParamsRPP

**[requiredInterface](#page-144-2)** [ControllerPIF](#page-51-1)

**properties of the [port](#page-154-2)s**

**Common [ApplicationSwComponentType](#page-119-0) attributes**

4

<span id="page-47-0"></span>**Table 3.13: SwcInternalBehavior ControllerInternalBehavior**

<span id="page-47-1"></span>Measurement point for the control error, the deviation between set point and acutal temperature of the plant, in the current time step

**[shortName](#page-145-0)** E

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-160-1)s**

**properties of [TimingEvent](#page-163-1)**

**[period](#page-164-5)** 0.1

**[shortName](#page-145-0)** Plant

**properties of [RPortPrototype](#page-144-1)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

48 of 166

**[shortName](#page-145-0)** CurrentRPP

**[requiredInterface](#page-144-2)** [CurrentSRIF](#page-54-2)

**[shortName](#page-145-0)** PlantTemperaturePPP

**[providedInterface](#page-139-2)** [TemperatureSRIF](#page-54-1)

**[shortName](#page-145-0)** PlantParamsRPP

**[shortName](#page-145-0)** EnvTemperatureRPP

**[requiredInterface](#page-144-2)** [PlantPIF](#page-51-2)

**properties of the [port](#page-154-2)s**

**properties of [RunnableEntity](#page-146-0)**

**[type](#page-121-1)** [Temperature\\_K](#page-56-0)

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [CODE](#page-65-1)

**[shortName](#page-145-0)** ControllerRE **[symbol](#page-149-4)** controllerRE\_func

**[shortName](#page-145-0)** controller100ms **[startOnEvent](#page-144-0)** [ControllerRE](#page-47-1)

**Common [ApplicationSwComponentType](#page-119-0) attributes**

**[desc](#page-131-1)** Port to receive the current from the controller

**[desc](#page-131-1)** Port to get the parameters for the plant

**[desc](#page-131-1)** Port for sending out the estimated temperature of the plant

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)**

4

<span id="page-48-0"></span>**Table 3.14: ApplicationSwComponentType Plant**

**properties of [implicitInterRunnableVariable](#page-160-0)s / [explicitInterRunnableVariable](#page-160-2)s**

plant in the current time step.

environment in the current time step.

5

— AUTOSAR CONFIDENTIAL —

Internal state of the plant: the stored eneregy quantity in the current

Measurement point for heat flow between the electrical heater and the

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Measurement point for heat flow between the plant and the

**[desc](#page-131-1)** Port to receive the tempertature of the environment

**[desc](#page-131-1)** Port to get delta t, i.e. time of one time step

time step

**[requiredInterface](#page-144-2)** [TemperatureSRIF](#page-54-1)

**[internalBehavior](#page-120-0)** [PlantInternalBehavior](#page-48-0)

**properties of [RPortPrototype](#page-144-1)**

**[shortName](#page-145-0)** DtRPP

**[requiredInterface](#page-144-2)** [DtPIF](#page-53-0)

**Common [SwcInternalBehavior](#page-159-2) attributes**

**properties of [VariableDataPrototype](#page-165-1)**

**[shortName](#page-145-0)** QPlant

**[type](#page-121-1)** [Energy](#page-57-1) **[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [CODE](#page-65-1)

**[shortName](#page-145-0)** QHeater

**[type](#page-121-1)** [Energy](#page-57-1) **[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**properties of [VariableDataPrototype](#page-165-1)**

**[swAddrMethod](#page-156-1)** [VAR](#page-65-2)

**[shortName](#page-145-0)** QEnv

**[type](#page-121-1)** [Energy](#page-57-1) **[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [CODE](#page-65-1)

**properties of the arTypedPerInstaceMemorys properties of [VariableDataPrototype](#page-165-1)**

**[desc](#page-131-1)**

**[desc](#page-131-1)**

**[desc](#page-131-1)**

49 of 166

**[shortName](#page-145-0)** PlantInternalBehavior

<span id="page-49-1"></span>4

<span id="page-49-0"></span>**Table 3.15: SwcInternalBehavior PlantInternalBehavior**

<span id="page-49-2"></span>**Table 3.16: ApplicationSwComponentType Environment**

**properties of [implicitInterRunnableVariable](#page-160-0)s / [explicitInterRunnableVariable](#page-160-2)s**

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Port to send out the temperature of the environment

**[desc](#page-131-1)** Port to get the parameters for the environment

**[desc](#page-131-1)** Port to get delta t, i.e. time of one time step

**[internalBehavior](#page-120-0)** [EnvironmentInternalBehavior](#page-49-2)

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-160-1)s**

**properties of the [port](#page-154-2)s**

**properties of [TimingEvent](#page-163-1)**

**[period](#page-164-5)** 0.1

**properties of [RunnableEntity](#page-146-0)**

**[shortName](#page-145-0)** plantRE

**[symbol](#page-149-4)** plantRE\_func

**[shortName](#page-145-0)** plant100ms **[startOnEvent](#page-144-0)** [plantRE](#page-49-1)

**[shortName](#page-145-0)** Environment

**properties of [PPortPrototype](#page-139-0)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**[shortName](#page-145-0)** DtRPP

**[requiredInterface](#page-144-2)** [DtPIF](#page-53-0)

**Common [SwcInternalBehavior](#page-159-2) attributes**

**properties of [VariableDataPrototype](#page-165-1)**

50 of 166

**[shortName](#page-145-0)** EnvironmentInternalBehavior

**Common [ApplicationSwComponentType](#page-119-0) attributes**

**[shortName](#page-145-0)** EnvTemperaturePPP

**[providedInterface](#page-139-2)** [TemperatureSRIF](#page-54-1)

**[shortName](#page-145-0)** EnvParamsRPP

**[requiredInterface](#page-144-2)** [EnvironmentPIF](#page-52-0)

4

**[desc](#page-131-1)** Internal state of the environment: the temperture of the environment

**Table 3.17: SwcInternalBehavior EnvironmentInternalBehavior**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

random number generation

Internal state of the environment: the current seed for the (pseudo)

Measurement point for the upper limit of the generated temperature

**[shortName](#page-145-0)** Seed

**[type](#page-121-1)** uint32 **[swImplPolicy](#page-157-0)** [standard](#page-158-1)

**[swAddrMethod](#page-156-1)** [CODE](#page-65-1)

**[shortName](#page-145-0)** TEnv

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[type](#page-121-1)** [Temperature\\_C](#page-55-1)

**properties of the arTypedPerInstaceMemorys properties of [VariableDataPrototype](#page-165-1)**

**[type](#page-121-1)** [Temperature\\_C](#page-55-1)

<span id="page-50-0"></span>profile

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [CODE](#page-65-1)

**[shortName](#page-145-0)** THighLimit

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [CODE](#page-65-1)

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-160-1)s**

**properties of [TimingEvent](#page-163-1)**

**properties of [RunnableEntity](#page-146-0)**

**[shortName](#page-145-0)** envRE **[symbol](#page-149-4)** envRE\_func

**[shortName](#page-145-0)** env100ms **[startOnEvent](#page-144-0)** [envRE](#page-50-0) **[period](#page-164-5)** 0.1

**properties of [VariableDataPrototype](#page-165-1)**

**[desc](#page-131-1)**

**[desc](#page-131-1)**

<span id="page-51-0"></span>**3.1.7.4 ParameterInterfaces**

**properties of the [parameter](#page-140-4)s**

**Common [ParameterInterface](#page-140-0) attributes [shortName](#page-145-0)** ControllerPIF

<span id="page-51-1"></span>**properties of [ParameterDataPrototype](#page-140-2)**

**[type](#page-121-1)** [Temperature\\_C](#page-55-1)

**properties of [ParameterDataPrototype](#page-140-2)**

**[type](#page-121-1)** [Amplification](#page-56-1)

**properties of [ParameterDataPrototype](#page-140-2)**

**[shortName](#page-145-0)** ctrl\_MaxESum

**Common [ParameterInterface](#page-140-0) attributes**

**properties of [ParameterDataPrototype](#page-140-2)**

**[shortName](#page-145-0)** plnt\_EnvFactor

**[type](#page-121-1)** [EnvFactor](#page-56-2) **[swImplPolicy](#page-157-0)** [standard](#page-158-1)

**[shortName](#page-145-0)** PlantPIF

**properties of the [parameter](#page-140-4)s**

52 of 166

**[type](#page-121-1)** [ESum](#page-57-0) **[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-1)** [CALIB](#page-65-3)

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-1)** [CALIB](#page-65-3)

**[shortName](#page-145-0)** ctrl\_SetPoint

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-1)** [CALIB](#page-65-3)

**[shortName](#page-145-0)** ctrl\_K

**[desc](#page-131-1)** Interface with all parameters for the controller

**[desc](#page-131-1)** Set point for the temperature of the plant

**[desc](#page-131-1)** Amplification factor for the I-controller

**[desc](#page-131-1)** Upper limit of the integal part of the I-controller

**[desc](#page-131-1)** Interface with all parameters for the plant

<span id="page-51-2"></span>**Table 3.18: ParameterInterface ControllerPIF**

**[desc](#page-131-1)** Proportionality factor for the heat flow between plant and environment

5

— AUTOSAR CONFIDENTIAL —

4

**[desc](#page-131-1)** Proportionality factor for the heat flow between plant and the electrical

<span id="page-52-0"></span>**Table 3.19: ParameterInterface PlantPIF**

The maximal temperature diffenrence of the environment in one time

Distance of the upper limit from the lower limit for the generated

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-1)** [CALIB](#page-65-3)

**properties of [ParameterDataPrototype](#page-140-2)**

**[shortName](#page-145-0)** plnt\_HeaterFactor

**[type](#page-121-1)** [HeaterFactor](#page-57-2) **[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-1)** [CALIB](#page-65-3)

**Common [ParameterInterface](#page-140-0) attributes [shortName](#page-145-0)** EnvironmentPIF

**properties of [ParameterDataPrototype](#page-140-2)**

**[shortName](#page-145-0)** env\_TLowLimit

**[type](#page-121-1)** [Temperature\\_C](#page-55-1)

**properties of [ParameterDataPrototype](#page-140-2)**

**[shortName](#page-145-0)** env\_TStepSize

**[type](#page-121-1)** [Temperature\\_K](#page-56-0)

**properties of [ParameterDataPrototype](#page-140-2)**

**[type](#page-121-1)** [Temperature\\_K](#page-56-0)

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**[shortName](#page-145-0)** env\_THighLimitDistance

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-1)** [CALIB](#page-65-3)

step

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-1)** [CALIB](#page-65-3)

**properties of the [parameter](#page-140-4)s**

**[desc](#page-131-1)**

**[desc](#page-131-1)**

53 of 166

heater

**[desc](#page-131-1)** Interface with all parameters for the environment

**[desc](#page-131-1)** Lower limit of the generated temeprature profile

temeprature profile.

5

— AUTOSAR CONFIDENTIAL —

4

<span id="page-53-0"></span>**Table 3.20: ParameterInterface EnvironmentPIF**

**Table 3.21: ParameterInterface DtPIF**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[swAddrMethod](#page-156-1)** [CALIB](#page-65-3)

**[shortName](#page-145-0)** DtPIF **properties of the [parameter](#page-140-4)s**

**[shortName](#page-145-0)** Dt

54 of 166

**[type](#page-121-1)** [Time](#page-58-0) **[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-1)** [CALIB](#page-65-3)

**Common [ParameterInterface](#page-140-0) attributes**

**properties of [ParameterDataPrototype](#page-140-2)**

**[desc](#page-131-1)** Scheduling time of the components

<span id="page-54-0"></span>**3.1.7.5 SenderReceiverInterfaces**

**properties of the dataElementss**

**[shortName](#page-145-0)** T

**[swAddrMethod](#page-156-1)** [VAR](#page-65-2)

**Common [SenderReceiverInterface](#page-149-0) attributes**

**[desc](#page-131-1)** Interface type for transferring temperatures in [◦C]

**[desc](#page-131-1)** Interface type for transferring a current in [mA]

<span id="page-54-2"></span>**Table 3.22: SenderReceiverInterface TemperatureSRIF**

**Table 3.23: SenderReceiverInterface CurrentSRIF**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-145-0)** TemperatureSRIF

<span id="page-54-1"></span>**properties of [VariableDataPrototype](#page-165-1)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[shortName](#page-145-0)** CurrentSRIF

**properties of [VariableDataPrototype](#page-165-1)**

**[type](#page-121-1)** [Current](#page-55-2) **[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**properties of the dataElementss**

**[shortName](#page-145-0)** I

**[swAddrMethod](#page-156-1)** [VAR](#page-65-2)

55 of 166

**[type](#page-121-1)** [Temperature\\_C](#page-55-1)

**Common [SenderReceiverInterface](#page-149-0) attributes**

**[compuDenominator](#page-123-2)**

**[compuDenominator](#page-123-2)**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0 + 1000 ∗ Internal 1

−273.15 + 1 ∗ Internal 1

<span id="page-55-0"></span>**3.1.7.6 ApplicationDataTypes, Category VALUE**

**[desc](#page-131-1)** Type for a temperature in [◦C]

**direction** [compuInternalToPhys](#page-123-0)

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [compuNumerator](#page-123-1) /**

<span id="page-55-2"></span>**Table 3.24: ApplicationDataType Temperature\_C**

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [compuNumerator](#page-123-1) /**

**Table 3.25: ApplicationDataType Current**

— AUTOSAR CONFIDENTIAL —

- - - P hys =

- - - P hys =

**Common [ApplicationDataType](#page-118-0) attributes**

<span id="page-55-1"></span>**[shortName](#page-145-0)** Temperature\_C

**[unit](#page-158-0)** [DegreeCelsius](#page-59-1)

**Common [ApplicationDataType](#page-118-0) attributes**

**[desc](#page-131-1)** Type for the current in [mA]

**direction** [compuInternalToPhys](#page-123-0)

**[shortName](#page-145-0)** Current **[category](#page-131-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-158-0)** [MilliAmpere](#page-59-2)

**[category](#page-131-0)** LINEAR

**[category](#page-131-0)** VALUE

**Range**

**Range**

56 of 166

**Conversion**

**Conversion**

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[category](#page-131-0)** LINEAR

**Common [ApplicationDataType](#page-118-0) attributes**

**[desc](#page-131-1)** Type for the environt factor in [J/Ks]

<span id="page-56-0"></span>**Table 3.26: ApplicationDataType EnvFactor**

<span id="page-56-1"></span>**Table 3.27: ApplicationDataType Temperature\_K**

**Table 3.28: ApplicationDataType Amplification**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Type for an amplification factor in a controller in [mA/Ks]

**[unit](#page-158-0)** [MilliAmperePerKelvinSecond](#page-60-1)

**[unit](#page-158-0)** [JoulePerKelvinSecond](#page-60-0)

<span id="page-56-2"></span>**[shortName](#page-145-0)** EnvFactor **[category](#page-131-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[category](#page-131-0)** IDENTICAL

**Common [ApplicationDataType](#page-118-0) attributes**

**[shortName](#page-145-0)** Temperature\_K

**[desc](#page-131-1)** Type for a temperature in [K]

**[category](#page-131-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-158-0)** [Kelvin](#page-59-3)

**[category](#page-131-0)** IDENTICAL

**Common [ApplicationDataType](#page-118-0) attributes**

**[shortName](#page-145-0)** Amplification

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[category](#page-131-0)** IDENTICAL

**direction** -

**[category](#page-131-0)** VALUE

**direction** -

**direction** -

**Range**

**Range**

**Range**

57 of 166

**Conversion**

**Conversion**

**Common [ApplicationDataType](#page-118-0) attributes**

**[desc](#page-131-1)** Type for energy [J]

<span id="page-57-1"></span>**[shortName](#page-145-0)** Energy **[category](#page-131-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-158-0)** [Joule](#page-59-4)

**[category](#page-131-0)** IDENTICAL

**Common [ApplicationDataType](#page-118-0) attributes**

<span id="page-57-0"></span>**Table 3.29: ApplicationDataType Energy**

**Table 3.30: ApplicationDataType ESum**

heater to a thermal energy storage in [J/mAs]

**Table 3.31: ApplicationDataType HeaterFactor**

— AUTOSAR CONFIDENTIAL —

<span id="page-57-2"></span>Type of a proportionality factor for the heat flow from an electrical

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Type for the sum of control errors of an I controller in [Ks]

**direction** -

**[shortName](#page-145-0)** ESum **[category](#page-131-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-158-0)** [KelvinSecond](#page-60-2)

**[category](#page-131-0)** IDENTICAL

**Common [ApplicationDataType](#page-118-0) attributes**

**[shortName](#page-145-0)** HeaterFactor **[category](#page-131-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[category](#page-131-0)** IDENTICAL

**direction** -

**[unit](#page-158-0)** [JoulePerMilliAmpereSecond](#page-60-3)

**direction** -

**Range**

**Range**

**[desc](#page-131-1)**

**Range**

58 of 166

**Conversion**

**Conversion**

**Common [ApplicationDataType](#page-118-0) attributes**

**[desc](#page-131-1)** Type for time in [s]

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-158-0)** [Second](#page-61-0)

**[category](#page-131-0)** IDENTICAL

**Table 3.32: ApplicationDataType Time**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-58-0"></span>**[shortName](#page-145-0)** Time **[category](#page-131-0)** VALUE

**direction** -

**Range**

59 of 166

<span id="page-59-0"></span>**3.1.7.7 Units**

**Common [Unit](#page-164-0) attributes**

**Common [Unit](#page-164-0) attributes**

**Common [Unit](#page-164-0) attributes**

**Common [Unit](#page-164-0) attributes**

60 of 166

**[shortName](#page-145-0)** MilliAmpere

**[displayName](#page-164-1)** mA **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1000.0 **[physicalDimension](#page-164-4)** [Current](#page-62-2)

**[shortName](#page-145-0)** Joule **[displayName](#page-164-1)** J **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0 **[physicalDimension](#page-164-4)** [Energy](#page-62-1)

**[shortName](#page-145-0)** Kelvin **[displayName](#page-164-1)** K **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0

**[shortName](#page-145-0)** DegreeCelsius

**[physicalDimension](#page-164-4)** [Temperature](#page-64-0)

**[physicalDimension](#page-164-4)** [Temperature](#page-64-0)

<span id="page-59-3"></span><span id="page-59-1"></span>**Table 3.33: Unit DegreeCelsius**

<span id="page-59-4"></span>**Table 3.34: Unit Kelvin**

<span id="page-59-2"></span>**Table 3.35: Unit Joule**

**Table 3.36: Unit MilliAmpere**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[displayName](#page-164-1)** ◦C **[offsetSiToUnit](#page-164-2)** -273.15 **[factorSiToUnit](#page-164-3)** 1.0

**Common [Unit](#page-164-0) attributes**

**Common [Unit](#page-164-0) attributes**

**Common [Unit](#page-164-0) attributes**

**Common [Unit](#page-164-0) attributes**

61 of 166

**[displayName](#page-164-1)** J/Ks **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0

**[displayName](#page-164-1)** J/mAs **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 0.001

**[displayName](#page-164-1)** mA/Ks **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1000.0

**[shortName](#page-145-0)** KelvinSecond

**[physicalDimension](#page-164-4)** [TemperatureTime](#page-64-1)

**[shortName](#page-145-0)** JoulePerKelvinSecond

**[physicalDimension](#page-164-4)** [EnergyPerTemperatureTime](#page-63-0)

**[shortName](#page-145-0)** JoulePerMilliAmpereSecond

**[physicalDimension](#page-164-4)** [EnergyPerCurrentTime](#page-63-1)

**[shortName](#page-145-0)** MilliAmperePerKelvinSecond

**[physicalDimension](#page-164-4)** [CurrentPerTemperatureTime](#page-62-3)

<span id="page-60-2"></span><span id="page-60-0"></span>**Table 3.37: Unit KelvinSecond**

<span id="page-60-3"></span>**Table 3.38: Unit JoulePerKelvinSecond**

<span id="page-60-1"></span>**Table 3.39: Unit JoulePerMilliAmpereSecond**

**Table 3.40: Unit MilliAmperePerKelvinSecond**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[displayName](#page-164-1)** Ks **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0

**Common [Unit](#page-164-0) attributes**

62 of 166

**[shortName](#page-145-0)** Second **[displayName](#page-164-1)** s **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0 **[physicalDimension](#page-164-4)** [Time](#page-63-2)

<span id="page-61-0"></span>**Table 3.41: Unit Second**

— AUTOSAR CONFIDENTIAL —

<span id="page-62-0"></span>**3.1.7.8 PhysicalDimensions**

**Common [PhysicalDimension](#page-142-0) attributes**

**Common [PhysicalDimension](#page-142-0) attributes**

**Common [PhysicalDimension](#page-142-0) attributes**

**[currentExp](#page-142-1)** 1 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 0 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** -1 **[timeExp](#page-142-7)** -1

63 of 166

**[shortName](#page-145-0)** CurrentPerTemperatureTime

**[shortName](#page-145-0)** Current **[currentExp](#page-142-1)** 1 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 0 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 0 **[timeExp](#page-142-7)** 0

<span id="page-62-2"></span>**Table 3.42: PhysicalDimension Energy**

<span id="page-62-3"></span>**Table 3.43: PhysicalDimension Current**

**Table 3.44: PhysicalDimension CurrentPerTemperatureTime**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-62-1"></span>**[shortName](#page-145-0)** Energy **[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 2 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 1 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 0 **[timeExp](#page-142-7)** -2

**Common [PhysicalDimension](#page-142-0) attributes**

**Common [PhysicalDimension](#page-142-0) attributes**

**Common [PhysicalDimension](#page-142-0) attributes**

**[shortName](#page-145-0)** Time **[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 0 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 0 **[timeExp](#page-142-7)** 1

64 of 166

**[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 2 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 1 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** -1 **[timeExp](#page-142-7)** -3

**[shortName](#page-145-0)** EnergyPerTemperatureTime

<span id="page-63-1"></span>**[currentExp](#page-142-1)** -1 **[lengthExp](#page-142-2)** 2 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 1 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 0 **[timeExp](#page-142-7)** -3

**[shortName](#page-145-0)** EnergyPerCurrentTime

<span id="page-63-0"></span>**Table 3.45: PhysicalDimension EnergyPerCurrentTime**

<span id="page-63-2"></span>**Table 3.46: PhysicalDimension EnergyPerTemperatureTime**

**Table 3.47: PhysicalDimension Time**

— AUTOSAR CONFIDENTIAL —

**Common [PhysicalDimension](#page-142-0) attributes**

**[shortName](#page-145-0)** Temperature

**Common [PhysicalDimension](#page-142-0) attributes**

**[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 0 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 1 **[timeExp](#page-142-7)** 1

65 of 166

**[shortName](#page-145-0)** TemperatureTime

<span id="page-64-1"></span>**Table 3.48: PhysicalDimension Temperature**

**Table 3.49: PhysicalDimension TemperatureTime**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-64-0"></span>**[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 0 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 1 **[timeExp](#page-142-7)** 0

<span id="page-65-0"></span>**3.1.7.9 SwAddrMethods**

**[memoryAllocation-](#page-149-3)**

**[sectionInitializa-](#page-150-1)**

**[tionPolicy](#page-150-1)**

**Common [SwAddrMethod](#page-149-2) attributes [shortName](#page-145-0)** VAR

**[sectionType](#page-150-0)** [var](#page-137-0)

**[option](#page-150-2)** safetyQM

**Common [SwAddrMethod](#page-149-2) attributes [shortName](#page-145-0)** CALIB

**[sectionType](#page-150-0)** [var](#page-137-0)

**[option](#page-150-2)** safetyQM

**Common [SwAddrMethod](#page-149-2) attributes [shortName](#page-145-0)** CODE

**[sectionType](#page-150-0)** [var](#page-137-0)

**[option](#page-150-2)** safetyQM

**[memoryAllocation-](#page-149-3)**

**[sectionInitializa-](#page-150-1)**

**[tionPolicy](#page-150-1)**

66 of 166

**[memoryAllocation-](#page-149-3)**

**[sectionInitializa-](#page-150-1)**

**[tionPolicy](#page-150-1)**

**[desc](#page-131-1)** Memory section for variables

**[KeywordPolicy](#page-149-3)** [addrMethodShortName](#page-137-1)

**[KeywordPolicy](#page-149-3)** [addrMethodShortName](#page-137-1)

**[desc](#page-131-1)** Memory section for code

**[KeywordPolicy](#page-149-3)** [addrMethodShortName](#page-137-1)

-

-

<span id="page-65-2"></span>-

**[desc](#page-131-1)** Memory section for calibration parameters

<span id="page-65-3"></span>**Table 3.50: SwAddrMethod VAR**

<span id="page-65-1"></span>**Table 3.51: SwAddrMethod CALIB**

**Table 3.52: SwAddrMethod CODE**

— AUTOSAR CONFIDENTIAL —

<span id="page-66-0"></span>**3.2 Advanced Show Case**

<span id="page-66-2"></span>**3.2.1.1 The Ecu Description**

[sition\\_EcuDescr](#page-80-0).

<span id="page-66-3"></span>**3.2.1.2 The Ecu Extract**

<span id="page-66-5"></span>**3.2.1.2.1 The ECU Flat Map**

for the calibration engineers[5](#page-66-4)

the [DataPrototype](#page-125-0) is used.

67 of 166

<span id="page-66-1"></span>**3.2.1 General Objectives of the Model Structure**

software components shown in table [SystemU\\_Root](#page-79-0).

software components to the mechanical components in the vehicle.

Since the show case is focusing on measurement and calibration only a minimal system model is provided. Hereby the file Pprj\_EcuDescr\_U\_SystemNodeStub.arxml defines the [System](#page-162-0) SystemU\_EcuDescr of [category](#page-131-0) ECU\_SYSTEM\_DESCRIPTION which contains only the [RootSwCompositionPrototype](#page-145-1). The file Pprj\_EcuDescr\_U.arxml contains the according [CompositionSwComponentType](#page-121-0) describing the hierarchical top-level-composition of software components shown in table [SystemURootCompo-](#page-80-0)

The file Pprj\_EcuExtract\_U\_SystemNodeStub.arxml defines the [System](#page-162-0) SystemU\_System of [category](#page-131-0) ECU\_EXTRACT which contains only the [RootSwCompo](#page-145-1)[sitionPrototype](#page-145-1) SystemU referencing the ECU Flat Map and the flat top-levelcomposition [SystemU\\_Root](#page-79-0). The file Pprj\_EcuExtract\_U.arxml contains the according [CompositionSwComponentType](#page-121-0) describing the flat top-level-composition of

Please note that the flat top-level-composition uses the identical software component types as the hierarchical top-level-composition. Therefore an identification of component and data instances in the hierarchical software component structure or in the flat

structure requires the correct iteration from the according [System](#page-162-0) nodes.

The file Pprj\_EcuExtract\_U\_FlatMap.arxml contains the ECU Flat Map.

The ECU Flat Map is utilized to assign unique and comprehensible names to all [DataPrototype](#page-125-0)s representing measurements and characteristics. This is important

The applied strategy for the creation of a [FlatInstanceDescriptor](#page-129-0).[shortName](#page-145-0) is to shorten it to the [shortName](#page-145-0) of the [DataPrototype](#page-125-0) when only a single instance of

<span id="page-66-4"></span><sup>5</sup>Calibration engineers in this context means the engineers working with measurement and calibration tooling e.g. to determine the correct calibration parameter values in order to adopt functionality in the

— AUTOSAR CONFIDENTIAL —

<span id="page-67-0"></span>**3.2.1.3 Data Types and Data Objects**

and the most important CompuMethod [category](#page-131-0)s are

of [category](#page-131-0)

• BOOLEAN

• VALUE

• CURVE

• COM\_AXIS

• LINEAR

68 of 166

• TEXTTABLE

Pprj\_DataDictionary.arxml.

• MAP

The components are designed top down coming from the physical function down to the implementation in the target programming language C. Hereby the interfaces of Software Components are typically typed with [ApplicationDataType](#page-118-0)s in order to describe the physical meaning of the [DataPrototype](#page-125-0)s. The only exceptions are the interfaces to AUTOSAR Services which are typed by [ImplementationDataType](#page-132-0)s directly as those are standardized. [ApplicationPrimitiveDataType](#page-118-1)s are mainly

In case of LINEAR conversions it is supported to differentiate the [Unit](#page-164-0) used for the implemented calculations and an additional [Unit](#page-164-0) used in the MCD system. This relationship of such [Unit](#page-164-0)s are expressed with [UnitGroup](#page-164-6)s. The [ARElement](#page-115-2)s are structured in a way to support the common usage of elements relevant for the interface description up to the level of [Port-](#page-143-1)[Interface](#page-143-1)s by several Component Descriptions. Those elements are located under Tier1/ARPlatform1/DataDictionary/<KindPackage> in the file

The [CompuMethod](#page-122-0)s and [DataConstr](#page-124-2)s are exclusively used by one [Application-](#page-118-1)[PrimitiveDataType](#page-118-1). The possible reuse between [ApplicationPrimitive-](#page-118-1)[DataType](#page-118-1)s supported by AUTOSAR is not used in this model structure. When such a [ApplicationDataType](#page-118-0) is defined the intended mapping to the reasonable [Imple](#page-132-0)[mentationDataType](#page-132-0) is already considered in order to get an optimal usage of the possible range of the [ImplementationDataType](#page-132-0). Nevertheless, the several physical meanings are **not** reflected by the definition of individual [ImplementationDataType](#page-132-0) but only the standardized Platform Types [\[4\]](#page-5-3) are used to describe primitives on implementation level. This has the effect that the RTE APIs are typed by the standardized Platform Types in cases of primitives and arrays of primitives. Only structure types are getting observable in the types of RTE APIs. This approach allows the direct usage of data read from RTE in mathematical or interpolation libraries without any type cast.

The memory allocation of the data objects is controlled by the usage of [SwAd](#page-149-2)[drMethod](#page-149-2)s. Those are defined for [ParameterDataPrototype](#page-140-2)s and [Variable-](#page-165-1)[DataPrototype](#page-165-1)s on level of the [PortInterface](#page-143-1)s. A few examples are shown in

— AUTOSAR CONFIDENTIAL —

the chapter [3.2.2.17](#page-113-0) for the basic uses cases like calibration parameter, normal data

The show case contains description for axis, curves and maps which are in AUTOSAR so called compound primitives. In order to understand the structure and the defined attributes in the example it is helpful to understand how such objects are described in AUTOSAR. For this it is necessary to look at the hierarchy of [Applica](#page-118-0)[tionDataType](#page-118-0)s, [DataPrototype](#page-125-0)s, [PortPrototype](#page-143-0)s, [SwComponentType](#page-154-0)s and

Figure [3.13](#page-68-2) is based on the example of the [ApplicationPrimitiveDataType](#page-118-1) [Map\\_Time\\_Lnr\\_s\\_uint16](#page-104-1). It shows the relationships between the [Application-](#page-118-1)

<span id="page-68-2"></span>**Figure 3.13: ApplicationPrimitiveDataType of category MAP and its group axes**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-68-1"></span>**3.2.1.5 Axis, Curves and Maps on ApplicationDataType level**

• in turn the properties of a matching working point

and code.

[FlatMap](#page-130-0).

• MAP itself

69 of 166

<span id="page-68-0"></span>**3.2.1.4 Axis, Curves and Maps**

[PrimitiveDataType](#page-118-1)s describing the

• its axis being a group axis

The [ApplicationPrimitiveDataType](#page-118-1) [Map\\_Time\\_Lnr\\_s\\_uint16](#page-104-1) defines a data type for a MAP with group axes. The physical meaning and range of the contained values is described with the [ApplicationPrimitiveDataType](#page-118-1) [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-99-0). It is referenced with the [valueAxis-](#page-158-2)[DataType](#page-158-2) attribute. This means it's a value in the range 0 .. 8191.875 [second] with

The referenced [ApplicationPrimitiveDataType](#page-118-1) in the role [valueAxis-](#page-158-2)[DataType](#page-158-2) represents the primitive data type of the value axis within a compound primitive (e.g. CURVE, MAP). It supersedes CompuMethod, Unit, and BaseType. In the particular example, the [valueAxisDataType](#page-158-2) provides the properties of the primitive elements of the CURVE or MAP via a [valueAxisDataType](#page-158-2) reference to an [Ap-](#page-118-1)

Thereby, despite being set, the value of [swCalibrationAccess](#page-156-0) of the referenced [ApplicationPrimitiveDataType](#page-118-1) is meaningless for the using CURVE and MAP. Note: The referenced data type needs to be a real primitive (typically of category

The [ApplicationPrimitiveDataType](#page-118-1) of the CURVE and MAP can additionally define [SwDataDefProps](#page-154-4) which are relevant for the whole compound primitive. Currently

• [swCalibrationAccess](#page-156-0) (but will be refined on [DataPrototype](#page-125-0) level)

ties of [ImplementationDataType](#page-132-0) and [SwBaseType](#page-152-3) are described.

Further on, via the [dataTypeMapping](#page-134-0) of the using software component, the proper-

As axes of the MAP two group axes are used. The properties of the group axes are described by two [ApplicationPrimitiveDataType](#page-118-1)s of category COM\_AXIS. The attribute [swAxisIndex](#page-153-0) indicates for which dimension the group axis applies (1 = X, 2 = Y). With the attribute [sharedAxisType](#page-150-3) the reference to the [ApplicationPrimi-](#page-118-1)

In the example, the group axis [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-101-1) defines the the applicable minimum and maximum number of axis points. Additionally the [inputVariableType](#page-151-0) reference to the [ApplicationPrimitiveDataType](#page-118-1) [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-97-1) defines the properties of the

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[plicationPrimitiveDataType](#page-118-1). This in turn defines the attributes:

the resolution of 0.125 [second].

• [dataConstr](#page-155-0)

• [compuMethod](#page-155-1)

• [unit](#page-158-0)

• [displayFormat](#page-155-2)

• [swCalibrationAccess](#page-156-0)

• [swCalprmAxisSet](#page-156-2)

• [swRecordLayout](#page-157-1)

70 of 166

VALUE. Category BOOLEAN is also supported).

the following attributes are used in the example:

[tiveDataType](#page-118-1) describing the axis is defined.

input value for the axis. This in turn corresponds to the values stored as axis point.

Please note, the above mentioned properties are defined on the level of [Applica](#page-118-0)[tionDataType](#page-118-0)s and so far not any data instance implementing such properties ex-

<span id="page-70-0"></span>**3.2.1.6 Axis, Curves and Maps on DataPrototype and SwComponentPrototype**

<span id="page-70-1"></span>**Figure 3.14: Instantiation of a MAP and its group axes**

Figure [3.14](#page-70-1) shows the instantiation of the [ApplicationPrimitiveDataType](#page-118-1) [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-101-1), [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-101-2), and [Map\\_Time\\_Lnr\\_s\\_uint16](#page-104-1) up to the level of the [CompositionSwComponentType](#page-121-0)

Thereby [ParameterDataPrototype](#page-140-2)s are typed by the mentioned [Application-](#page-118-1)[PrimitiveDataType](#page-118-1)s. Each [ParameterDataPrototype](#page-140-2) is owned by an own [Pa](#page-140-0)[rameterInterface](#page-140-0). This offers the most flexibility to instantiate the map and axes independently from each other. On the level of the [ParameterDataPrototype](#page-140-2) additionally the [swCalibrationAccess](#page-156-0) and the [swAddrMethod](#page-156-1) is defined. Further on,

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The same principle applies for the group axis [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-101-2).

ists. This requires an instantiation of such [ApplicationDataType](#page-118-0)s.

**3.2.1.6.1 Instantiation of Axis, Curves and Maps**

**level**

[Pcpt\\_CMscB](#page-81-0).

the [ParameterSwComponentType](#page-141-0) [CMscB\\_par](#page-83-1) defines three [PPortPrototype](#page-139-0)s

Please note that a group axes of a curve or map are not necessarily provided by the same [ParameterSwComponentType](#page-141-0) as the one providing the curve or map. This case is illustrated with the map [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-89-1) using the group axes [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-89-2) provided by [CMscD\\_par](#page-83-2) and [Co-](#page-89-3)

Consider a software component that uses curves and maps with group axes. It is than required to denote which instance of curve and map uses which instance of a group

• [SwcInternalBehavior](#page-159-2).[instantiationDataDefProps](#page-161-1).[swDataDef-](#page-133-0)

Inside one software component it's very unlikely, that the same curve or map is used with different axes by different [RunnableEntity](#page-146-0)s (note that this cannot be expressed by ASAM MCD-2MC, also) . Therefore, in this show case the second ability is used. This avoids the risk of inconsistencies when several [RunnableEntity](#page-146-0)s are defining

The according [instantiationDataDefProps](#page-161-1).[parameterInstance](#page-133-1) references the map instance in the scope of the [SwComponentType](#page-154-0) and the [swDataDef-](#page-133-0)[Props](#page-133-0).[swCalprmAxisSet](#page-156-2).[swCalprmAxis](#page-153-1).[swCalprmAxisTypeProps](#page-153-2).[swCal](#page-151-1)[prmRef](#page-151-1) references the applied group axes with the according [SwCalprmAxis](#page-153-3).[swAx-](#page-153-0)

**Listing 3.28: Example of an [InstantiationDataDefProps](#page-133-2) for an map**

/ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/

— AUTOSAR CONFIDENTIAL —

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscB/CMscB/R\_Map\_Time\_Lnr\_s\_uint16**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1

Map\_Time\_Lnr\_s\_uint16/Map\_Time\_Lnr\_s\_uint16**</TARGET-DATA-**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**3.2.1.6.2 Usage of Axis, Curves and Maps by Software Components**

<span id="page-71-0"></span>**3.2.1.6.3 Linking map and curve instances to its axes instances**

axis as axis of abscissae and, in case of a map, as axis of ordinate.

• [RunnableEntity](#page-146-0).[parameterAccess](#page-148-0).[swDataDefProps](#page-140-5)

The AUTOSAR meta model provides hereby two possibilities:

[parameterAccess](#page-148-0)es to the same curve or map instance.

**<INSTANTIATION-DATA-DEF-PROPS>**

**<AUTOSAR-PARAMETER-IREF>**

**PROTOTYPE-REF> </AUTOSAR-PARAMETER-IREF>**

**<PARAMETER-INSTANCE>**

**</PARAMETER-INSTANCE> <SW-DATA-DEF-PROPS>**

typed by the [ParameterInterface](#page-140-0)s.

or

[isIndex](#page-153-0)

72 of 166

[Props](#page-133-0).

[mAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-89-3) provided by [CMscB\\_par](#page-83-1).

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-CALPRM-AXIS-SET> <SW-CALPRM-AXIS>**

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

73 of 166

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

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/DataDictionary/ PortInterfaces/V1\_0\_0/ComAxis\_Temp\_Lin\_K\_uint16/ ComAxis\_Temp\_Lin\_K\_uint16**</TARGET-DATA-PROTOTYPE-**

R\_ComAxis\_Temp\_Lin\_K\_uint16**</PORT-PROTOTYPE-REF>**

ARPlatform1/Pcpt\_CMscB/CMscB/

ARPlatform1/Pcpt\_CMscB/CMscB/

**</AUTOSAR-PARAMETER-IREF>**ARPlatform1

When a software component uses compound primitives containing axes (e.g. curves, maps, or group axes) it's beneficial to indicate which data is used as input for the according axis. This enables the measurement and calibration tool to display the current working point. Like explained in section [3.2.1.6.3,](#page-71-0) this information can be provided

• at the [ParameterAccess](#page-140-6).[swDataDefProps](#page-140-5) of the compound primitives con-

— AUTOSAR CONFIDENTIAL —

• by means of [instantiationDataDefProps](#page-161-1).[swDataDefProps](#page-133-0).

in a [RPortPrototype](#page-144-1)) with the according [SwCalprmAxis](#page-153-3).[swAxisIndex](#page-153-0).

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

74 of 166

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

PortInterfaces/V1\_0\_0/

**DATA-PROTOTYPE-REF>**

— AUTOSAR CONFIDENTIAL —

**<PARAMETER-INSTANCE>**

**REF>**

**</PARAMETER-INSTANCE> <SW-DATA-DEF-PROPS>**

section [3.2.1.6.3.](#page-71-0)

In this show case the second ability is used for the same reasons as discussed in

The according [instantiationDataDefProps](#page-161-1).[parameterInstance](#page-133-1) references the axes instance in the scope of the [SwComponentType](#page-154-0) [CMscB](#page-86-0). The [swDataDef-](#page-133-0)[Props](#page-133-0).[swCalprmAxisSet](#page-156-2).[swCalprmAxis](#page-153-1).[swCalprmAxisTypeProps](#page-153-2).[swVari](#page-151-2)[ableRef](#page-151-2) references the applied working point variable (in this case, a [dataElement](#page-149-1)

**Listing 3.29: Example of an [InstantiationDataDefProps](#page-133-2) for an axis**

/ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscB/CMscB/R\_ComAxis\_Temp\_Lin\_K\_uint16**</PORT-PROTOTYPE-**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1

ARPlatform1/Pcpt\_CMscB/CMscB/

ComAxis\_Temp\_Lin\_K\_uint16/ComAxis\_Temp\_Lin\_K\_uint16**</TARGET-**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/

R\_PrimData\_Temperature\_Lin\_K\_C\_uint16**</PORT-**

PrimData\_Temperature\_Lin\_K\_C\_uint16**</TARGET-**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/DataDictionary/

PrimData\_Temperature\_Lin\_K\_C\_uint16/

**3.2.1.6.5 Axis, Curves and Maps in the ECU Flat Map**

ables. The used naming patterns are described in [3.2.1.2.1.](#page-66-5)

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

75 of 166

**</ECU-EXTRACT-REFERENCE-IREF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**<ECU-EXTRACT-REFERENCE-IREF>**

CMscA**</CONTEXT-ELEMENT-REF>**

**variable**

The ECU Flat Map contains entries for all curves, maps, axes and working point vari-

**Listing 3.30: Example of a [FlatInstanceDescriptor](#page-129-0) for map axis and working point**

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

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/

PrimData\_Temperature\_Lin\_K\_C\_uint16**</TARGET-REF>**

— AUTOSAR CONFIDENTIAL —

DataDictionary/PortInterfaces/V1\_0\_0/ComAxis\_Temp\_Lin\_K\_uint16/

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/

**<SHORT-NAME>**PrimData\_Temperature\_Lin\_K\_C\_uint16**</SHORT-NAME>**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/

**</FLAT-INSTANCE-DESCRIPTOR>**

• [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-89-1)

maps in the array are using the same y-axis.

in a way to indicate the specific meaning:

array of map and group axis.

example:

76 of 166

• [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-89-2)

• [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-93-1)

**3.2.1.7.1 Arrays of Maps and Axes in the ECU Flat Map**

• Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontLeft

• Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontRight

• Arr1dMap\_Time\_Lnr\_s\_uint16\_RearLeft

• Arr1dMap\_Time\_Lnr\_s\_uint16\_RearRight

The ability of curves, maps and cuboids is usually used to describe the physical dependency of a characteristic on other physical input values. Hereby each input value is described by an orthogonal axis. In contrast to this, arrays are used to group a set of values of the same nature which can be handled by the same algorithm. Typically, in this case the algorithm iterates over the array with an index. Nevertheless, each array element may represent a particular part of the vehicle, e.g. a specific cylinder or a specific sensor. It's possible to combine these design principles. This ends up in the

need to describe arrays of curves, maps, cuboids and the according axes.

The show case illustrates the model of those objects by the following elements:

Hereby, the array of the map [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-89-1) uses for the x-axis an array of group axes [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-89-2) which in turn uses an array of primitive values as working points [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-93-1). In this case, the n'th map uses the n'th x-axes which uses the n'th value as working point. In contrast, the map uses one group axis [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-89-3) for the y-axis. In this case all

In the ECU Flat Map the ability to reference [ApplicationCompositeElementDat](#page-118-2)[aPrototype](#page-118-2)s is used to express the specific meaning of each array element in the

For instance, each element in the array Arr1dMap\_Time\_Lnr\_s\_uint16 is named

The following listing shows the structure of such an FlatInstanceDescriptior on one

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-75-0"></span>**3.2.1.7 Arrays of Maps and Axes**

**Listing 3.31: Example of a [FlatInstanceDescriptor](#page-129-0) for an [ApplicationComposi-](#page-118-2)**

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

The measurement of a mode is enabled in the software-component description by setting the [ModeDeclarationGroupPrototype](#page-138-0).[swCalibrationAccess](#page-138-1) to [read-](#page-152-0)

AUTOSAR supports the measurement of the current mode, the previous mode and the next mode. Hereby the last two are useful when the mode is measured during a ongoing transition to identify the kind of transition. In this show case only the measurement of the current mode is illustrated. For this, the [FlatMap](#page-130-0) contains a [FlatIn](#page-129-0)[stanceDescriptor](#page-129-0) pointing to the [ModeDeclarationGroupPrototype](#page-138-0) which is to be measured. The [role](#page-129-3) attribute of the [FlatInstanceDescriptor](#page-129-0) is set to

**Listing 3.32: Example of a [FlatInstanceDescriptor](#page-129-0) for a [ModeDeclarationGroup-](#page-138-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[teElementDataPrototype](#page-118-2)**

**<FLAT-INSTANCE-DESCRIPTOR>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

<span id="page-76-0"></span>**3.2.1.8 Measurement of Modes**

[Only](#page-152-0). See [ModeDirection](#page-92-1).

CURRENT\_MODE

**[Prototype](#page-138-0)**

77 of 166

**3.2.1.8.2 Modes in the ECU Flat Map**

**<FLAT-INSTANCE-DESCRIPTOR>**

**<ROLE>**CURRENT\_MODE**</ROLE>**

**<SHORT-NAME>**ModeDirection**</SHORT-NAME>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**3.2.1.8.1 Enabling Measurement of Modes**

**<ECU-EXTRACT-REFERENCE-IREF>**

CMscD\_par**</CONTEXT-ELEMENT-REF>**

Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels/

Please note the usage of the [index](#page-145-2) attribute in the [target](#page-116-1) reference.

**<ECU-EXTRACT-REFERENCE-IREF>**

CMscA**</CONTEXT-ELEMENT-REF>**

ModeDirection**</TARGET-REF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

78 of 166

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF>**

ARPlatform1/System/CompositionSwComponentTypes/SystemU\_Root/

ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/ModeDirection/

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscA/CMscA/P\_ModeDirection**</CONTEXT-ELEMENT-REF> <TARGET-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Tier1/

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/

— AUTOSAR CONFIDENTIAL —

<span id="page-78-0"></span>**3.2.2 Show cases in the Example**

<span id="page-78-1"></span>**3.2.2.1 CompositionSwComponentTypes**

**[shortName](#page-145-0)** P\_ModeDirection

**[providedInterface](#page-139-2)** [ModeDirection](#page-92-1)

**[desc](#page-131-1)** Mass in kilogram

**[desc](#page-131-1)** Mode to indicate a direction

**[shortName](#page-145-0)** P\_PrimCal\_Mass\_Lnr\_Kg

**[providedInterface](#page-139-2)** [PrimCal\\_Mass\\_Lnr\\_Kg](#page-91-0)

**[desc](#page-131-1)** Stepwise speed indication

**[shortName](#page-145-0)** P\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-139-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-93-2)

**[shortName](#page-145-0)** P\_PrimData\_StepsSpeed\_Txt\_sint8

**[providedInterface](#page-139-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-145-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[requiredInterface](#page-144-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[desc](#page-131-1)** Stepwise speed indication

**[shortName](#page-145-0)** P\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[providedInterface](#page-139-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-94-0)

**[desc](#page-131-1)** Temperature 1 in Kelvin but displayed as degree Celsius

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-145-0)** Pcpt\_CMscA

<span id="page-78-2"></span>**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscA **[type](#page-154-3)** CMscA

**properties of the [component](#page-121-2)s**

79 of 166

**properties of the [port](#page-154-2)s**

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[desc](#page-131-1)** Modeling show case for primitive measurement and calculation.

**[desc](#page-131-1)** Primitive calibration parameter for minimum egg mass.

4

<span id="page-79-0"></span>**Table 3.53: CompositionSwComponentType Pcpt\_CMscA**

**Table 3.54: CompositionSwComponentType SystemU\_Root**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscA\_par **[type](#page-154-3)** [CMscA\\_par](#page-83-3)

**[shortName](#page-145-0)** SystemU\_Root

**properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscA\_par **[type](#page-154-3)** [CMscA\\_par](#page-83-3) **properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscA **[type](#page-154-3)** CMscA **properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscB **[type](#page-154-3)** [CMscB](#page-86-0) **properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscB\_par **[type](#page-154-3)** [CMscB\\_par](#page-83-1) **properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscC\_nvm **[type](#page-154-3)** CMscC\_nvm **properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscD **[type](#page-154-3)** [CMscD](#page-85-1) **properties of [SwComponentPrototype](#page-154-1)**

80 of 166

**[shortName](#page-145-0)** CMscD\_par **[type](#page-154-3)** [CMscD\\_par](#page-83-2)

**properties of the [component](#page-121-2)s**

**Common [CompositionSwComponentType](#page-121-0) attributes**

**Common [CompositionSwComponentType](#page-121-0) attributes**

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[desc](#page-131-1)** Shared axis for mass

**[shortName](#page-145-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-144-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-89-3)

**[shortName](#page-145-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-131-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-144-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-93-3)

<span id="page-80-0"></span>**properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscC **[type](#page-154-3)** [Pcpt\\_CMscC](#page-80-1)

**[shortName](#page-145-0)** Pcpt\_CMscD

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscD\_par **[type](#page-154-3)** [CMscD\\_par](#page-83-2)

**[shortName](#page-145-0)** Pcpt\_CMscC

**properties of the [port](#page-154-2)s**

81 of 166

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[desc](#page-131-1)** Composit of modeling show case C

**[shortName](#page-145-0)** CMscD **[type](#page-154-3)** [CMscD](#page-85-1) **properties of [SwComponentPrototype](#page-154-1)**

**properties of the [component](#page-121-2)s**

**properties of the [component](#page-121-2)s**

**properties of the [port](#page-154-2)s**

**[shortName](#page-145-0)** SystemURootComposition\_EcuDescr

<span id="page-80-2"></span>**Table 3.55: CompositionSwComponentType SystemURootComposition\_EcuDescr**

<span id="page-80-1"></span>**Table 3.56: CompositionSwComponentType Pcpt\_CMscD**

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Modeling show case for arrays of axes and mapes.

4

<span id="page-81-0"></span>**Table 3.57: CompositionSwComponentType Pcpt\_CMscC**

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscA **[type](#page-154-3)** [Pcpt\\_CMscA](#page-78-2) **properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscB **[type](#page-154-3)** [Pcpt\\_CMscB](#page-81-0) **properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscD **[type](#page-154-3)** [Pcpt\\_CMscD](#page-80-2)

**[shortName](#page-145-0)** Pcpt\_CMscB

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of the [port](#page-154-2)s**

82 of 166

**[shortName](#page-145-0)** CMscC\_nvm **[type](#page-154-3)** CMscC\_nvm **properties of [SwComponentPrototype](#page-154-1)**

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[desc](#page-131-1)** Shared axis for mass

**[shortName](#page-145-0)** P\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-139-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-89-3)

**[shortName](#page-145-0)** P\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-131-1)** Primitve data for the corrected mass in kg.

**[desc](#page-131-1)** Modeling show case for axes, curves and mapes.

**properties of the [component](#page-121-2)s**

**[shortName](#page-145-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-131-1)** Primitve data holding a time value. **[providedInterface](#page-139-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-94-1)

**[shortName](#page-145-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-139-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-94-2)

**[desc](#page-131-1)** Boolean representing the data validity

4

**[providedInterface](#page-139-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-93-3)

**[shortName](#page-145-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-139-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-94-2)

**[desc](#page-131-1)** Boolean representing the data validity

**[shortName](#page-145-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-131-1)** Primitve data holding a time value. **[providedInterface](#page-139-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-94-1)

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [SwComponentPrototype](#page-154-1)**

**[shortName](#page-145-0)** CMscB\_par **[type](#page-154-3)** [CMscB\\_par](#page-83-1)

**[shortName](#page-145-0)** CMscB **[type](#page-154-3)** [CMscB](#page-86-0) **properties of [SwComponentPrototype](#page-154-1)**

**properties of the [component](#page-121-2)s**

83 of 166

**[shortName](#page-145-0)** R\_ModeDirection

**[requiredInterface](#page-144-2)** [ModeDirection](#page-92-1)

**[desc](#page-131-1)** Mass in kilogram

**[desc](#page-131-1)** Mode to indicate a direction

**[shortName](#page-145-0)** R\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-144-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-93-2)

**[shortName](#page-145-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[requiredInterface](#page-144-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-145-0)** R\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[requiredInterface](#page-144-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-94-0)

**[desc](#page-131-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**Table 3.58: CompositionSwComponentType Pcpt\_CMscB**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Stepwise speed indication

<span id="page-83-0"></span>**3.2.2.2 ParameterSwComponentTypes**

**[shortName](#page-145-0)** CMscA\_par

<span id="page-83-3"></span>**properties of [PPortPrototype](#page-139-0)**

**properties of the [port](#page-154-2)s**

**properties of the [port](#page-154-2)s**

**Common [ParameterSwComponentType](#page-141-0) attributes**

**[shortName](#page-145-0)** P\_PrimCal\_Mass\_Lnr\_Kg

**[providedInterface](#page-139-2)** [PrimCal\\_Mass\\_Lnr\\_Kg](#page-91-0)

**Common [ParameterSwComponentType](#page-141-0) attributes**

**[shortName](#page-145-0)** CMscD\_par

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**[desc](#page-131-1)** Modeling show case for primitive measurement and calculation.

**[desc](#page-131-1)** Primitive calibration parameter for minimum egg mass.

**[desc](#page-131-1)** Modeling show case for arrays of axes and mapes.

**[desc](#page-131-1)** Map to get time dependent on temperature and mass.

**[desc](#page-131-1)** Modeling show case for axes, curves and mapes.

<span id="page-83-1"></span>**Table 3.60: ParameterSwComponentType CMscD\_par**

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-145-0)** P\_Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-131-1)** Array of shared axis for temperature **[providedInterface](#page-139-2)** [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-89-2)

**[shortName](#page-145-0)** P\_Arr1dMap\_Time\_Lnr\_s\_uint16

**[providedInterface](#page-139-2)** [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-89-1)

**[shortName](#page-145-0)** P\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-139-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-89-3)

**Common [ParameterSwComponentType](#page-141-0) attributes**

**[desc](#page-131-1)** Shared axis for mass

**[shortName](#page-145-0)** CMscB\_par

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of the [port](#page-154-2)s**

84 of 166

<span id="page-83-2"></span>**Table 3.59: ParameterSwComponentType CMscA\_par**

4

**[shortName](#page-145-0)** P\_ComAxis\_Steps\_Txt\_sint8 **[desc](#page-131-1)** Shared axis for speed steps **[providedInterface](#page-139-2)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-90-0)

**[shortName](#page-145-0)** P\_ComAxis\_Temp\_Lin\_K\_uint16

**[desc](#page-131-1)** Shared axis for temperature **[providedInterface](#page-139-2)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-90-1)

**[shortName](#page-145-0)** P\_Curve\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-139-2)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-90-2)

**[shortName](#page-145-0)** P\_Map\_Time\_Lnr\_s\_uint16

**[providedInterface](#page-139-2)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-91-1)

**[desc](#page-131-1)** Curve to get mass according differnt speed steps.

**[desc](#page-131-1)** Map to get time dependent on temperature and mass.

**Table 3.61: ParameterSwComponentType CMscB\_par**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

<span id="page-85-0"></span>**3.2.2.3 ApplicationSwComponentTypes**

**[shortName](#page-145-0)** CMscD

<span id="page-85-1"></span>**properties of [PPortPrototype](#page-139-0)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**[internalBehavior](#page-120-0)** [CMscD](#page-86-1)

86 of 166

**properties of the [port](#page-154-2)s**

**Common [ApplicationSwComponentType](#page-119-0) attributes**

**[desc](#page-131-1)** Modeling show case for arrays of axes and mapes.

**[shortName](#page-145-0)** P\_Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-145-0)** R\_Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-131-1)** Array of shared axis for temperature **[requiredInterface](#page-144-2)** [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-89-2)

**[shortName](#page-145-0)** R\_Arr1dMap\_Time\_Lnr\_s\_uint16

**[requiredInterface](#page-144-2)** [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-89-1)

**[shortName](#page-145-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-144-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-89-3)

**[shortName](#page-145-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-131-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-144-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-93-3)

**[desc](#page-131-1)** Shared axis for mass

**[desc](#page-131-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[providedInterface](#page-139-2)** [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-93-1)

**[desc](#page-131-1)** Map to get time dependent on temperature and mass.

**[desc](#page-131-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[requiredInterface](#page-144-2)** [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-93-1)

**Table 3.62: ApplicationSwComponentType CMscD**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-145-0)** R\_Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**Common [SwcInternalBehavior](#page-159-2) attributes**

**[shortName](#page-145-0)** CMscD\_Process **[symbol](#page-149-4)** CMscD\_Process

**Common [ApplicationSwComponentType](#page-119-0) attributes**

**[desc](#page-131-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-145-0)** P\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-131-1)** Primitve data for the corrected mass in kg. **[providedInterface](#page-139-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-93-3)

**[shortName](#page-145-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-139-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-94-2)

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Boolean representing the data validity

**[shortName](#page-145-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-144-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-89-3)

**[shortName](#page-145-0)** R\_ComAxis\_Steps\_Txt\_sint8 **[desc](#page-131-1)** Shared axis for speed steps **[requiredInterface](#page-144-2)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-90-0)

**[shortName](#page-145-0)** R\_ComAxis\_Temp\_Lin\_K\_uint16

**[desc](#page-131-1)** Shared axis for temperature

**[desc](#page-131-1)** Shared axis for mass

**[shortName](#page-145-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-131-1)** Primitve data holding a time value. **[providedInterface](#page-139-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-94-1)

<span id="page-86-1"></span><span id="page-86-0"></span>**Table 3.63: SwcInternalBehavior CMscD**

**[shortName](#page-145-0)** CMscD

**properties of [RunnableEntity](#page-146-0)**

**[shortName](#page-145-0)** CMscB

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [PPortPrototype](#page-139-0)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

87 of 166

**properties of the [port](#page-154-2)s**

**properties of the [runnable](#page-161-0)s**

4

**[requiredInterface](#page-144-2)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-90-1)

**[desc](#page-131-1)** Curve to get mass according differnt speed steps.

**[desc](#page-131-1)** Map to get time dependent on temperature and mass.

**[shortName](#page-145-0)** R\_Curve\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-144-2)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-90-2)

**[shortName](#page-145-0)** R\_Map\_Time\_Lnr\_s\_uint16

**[requiredInterface](#page-144-2)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-91-1)

**[desc](#page-131-1)** Mode to indicate a direction

**[shortName](#page-145-0)** R\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-144-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-93-2)

**[shortName](#page-145-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-145-0)** R\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-131-1)** Primitve data holding a time value. **[requiredInterface](#page-144-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-94-1)

**[requiredInterface](#page-144-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-145-0)** R\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[requiredInterface](#page-144-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-94-0)

**[shortName](#page-145-0)** R\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[desc](#page-131-1)** Temperature 1 in Kelvin but displayed as degree Celsius

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Stepwise speed indication

**[shortName](#page-145-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-131-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-144-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-93-3)

**[shortName](#page-145-0)** R\_ModeDirection

**[requiredInterface](#page-144-2)** [ModeDirection](#page-92-1)

**[desc](#page-131-1)** Mass in kilogram

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

**properties of [RPortPrototype](#page-144-1)**

4

<span id="page-88-0"></span>**Table 3.64: ApplicationSwComponentType CMscB**

**Table 3.65: SwcInternalBehavior CMscB**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Boolean representing the data validity

**[internalBehavior](#page-120-0)** [CMscB](#page-88-0)

**[shortName](#page-145-0)** CMscB

**properties of [RunnableEntity](#page-146-0)**

**properties of the [runnable](#page-161-0)s**

89 of 166

**Common [SwcInternalBehavior](#page-159-2) attributes**

**[shortName](#page-145-0)** CMscB\_Process

**[symbol](#page-149-4)** CMscB\_Process

**[desc](#page-131-1)** cyclic process for calculation

**[requiredInterface](#page-144-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-94-2)

<span id="page-89-0"></span>**3.2.2.4 ParameterInterfaces**

**properties of the [parameter](#page-140-4)s**

**Common [ParameterInterface](#page-140-0) attributes**

<span id="page-89-2"></span>**properties of [ParameterDataPrototype](#page-140-2)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-140-0) attributes**

**properties of [ParameterDataPrototype](#page-140-2)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-140-0) attributes**

**[desc](#page-131-1)** Shared axis for mass

**[desc](#page-131-1)** Shared axis for mass

**properties of [ParameterDataPrototype](#page-140-2)**

**[shortName](#page-145-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-145-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[type](#page-121-1)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-101-2)

**[swAddrMethod](#page-156-1)** [CAL](#page-113-1)

**properties of the [parameter](#page-140-4)s**

90 of 166

**[shortName](#page-145-0)** Arr1dMap\_Time\_Lnr\_s\_uint16

**[shortName](#page-145-0)** Arr1dMap\_Time\_Lnr\_s\_uint16

**[swAddrMethod](#page-156-1)** [CAL](#page-113-1)

**properties of the [parameter](#page-140-4)s**

**[shortName](#page-145-0)** Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-131-1)** Array of shared axis for temperature

**[shortName](#page-145-0)** Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-131-1)** Array of shared axis for temperature

**[type](#page-121-1)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16\\_ScNoOfWheels](#page-105-1)

**[desc](#page-131-1)** Map to get time dependent on temperature and mass.

**[desc](#page-131-1)** Map to get time dependent on temperature and mass.

**[type](#page-121-1)** [Map\\_Time\\_Lnr\\_s\\_uint16\\_ScNoOfWheels](#page-105-2)

<span id="page-89-1"></span>**Table 3.66: ParameterInterface Arr1dComAxis\_Temp\_Lin\_K\_uint16**

<span id="page-89-3"></span>**Table 3.67: ParameterInterface Arr1dMap\_Time\_Lnr\_s\_uint16**

5

— AUTOSAR CONFIDENTIAL —

4

<span id="page-90-0"></span>**Table 3.68: ParameterInterface ComAxis\_Mass\_Lnr\_Kg\_uint8**

<span id="page-90-1"></span>**Table 3.69: ParameterInterface ComAxis\_Steps\_Txt\_sint8**

<span id="page-90-2"></span>**Table 3.70: ParameterInterface ComAxis\_Temp\_Lin\_K\_uint16**

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-140-0) attributes**

**properties of [ParameterDataPrototype](#page-140-2)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-140-0) attributes**

**properties of [ParameterDataPrototype](#page-140-2)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-140-0) attributes**

**[shortName](#page-145-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[desc](#page-131-1)** Curve to get mass according differnt speed steps.

**[swAddrMethod](#page-156-1)** [CAL](#page-113-1)

**properties of the [parameter](#page-140-4)s**

91 of 166

**[swAddrMethod](#page-156-1)** [CAL](#page-113-1)

**properties of the [parameter](#page-140-4)s**

**[shortName](#page-145-0)** ComAxis\_Steps\_Txt\_sint8 **[desc](#page-131-1)** Shared axis for speed steps

**[shortName](#page-145-0)** ComAxis\_Steps\_Txt\_sint8 **[desc](#page-131-1)** Shared axis for speed steps **[type](#page-121-1)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-101-3)

**[shortName](#page-145-0)** ComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-131-1)** Shared axis for temperature

**[shortName](#page-145-0)** ComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-131-1)** Shared axis for temperature **[type](#page-121-1)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-101-1)

**[swAddrMethod](#page-156-1)** [CAL](#page-113-1)

**properties of the [parameter](#page-140-4)s**

4

<span id="page-91-1"></span>**Table 3.71: ParameterInterface Curve\_Mass\_Lnr\_Kg\_uint8**

<span id="page-91-0"></span>**Table 3.72: ParameterInterface Map\_Time\_Lnr\_s\_uint16**

**Table 3.73: ParameterInterface PrimCal\_Mass\_Lnr\_Kg**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Curve to get mass according differnt speed steps.

**[desc](#page-131-1)** Map to get time dependent on temperature and mass.

**[desc](#page-131-1)** Map to get time dependent on temperature and mass.

**[desc](#page-131-1)** Primitive calibration parameter for minimum egg mass.

**[desc](#page-131-1)** Primitive calibration parameter for minimum egg mass.

**properties of [ParameterDataPrototype](#page-140-2)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-140-0) attributes**

**properties of [ParameterDataPrototype](#page-140-2)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-140-0) attributes**

**properties of [ParameterDataPrototype](#page-140-2)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**[swAddrMethod](#page-156-1)** [CAL](#page-113-1)

92 of 166

**[shortName](#page-145-0)** PrimCal\_Mass\_Lnr\_Kg

**[shortName](#page-145-0)** PrimCal\_Mass\_Lnr\_Kg

**[type](#page-121-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-97-2)

**[swAddrMethod](#page-156-1)** [CAL](#page-113-1)

**properties of the [parameter](#page-140-4)s**

**[shortName](#page-145-0)** Map\_Time\_Lnr\_s\_uint16

**[shortName](#page-145-0)** Map\_Time\_Lnr\_s\_uint16

**[type](#page-121-1)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-104-1)

**[swAddrMethod](#page-156-1)** [CAL](#page-113-1)

**properties of the [parameter](#page-140-4)s**

**[shortName](#page-145-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[type](#page-121-1)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-103-1)

<span id="page-92-0"></span>**3.2.2.5 ModeSwitchInterfaces**

**properties of the [modeGroup](#page-139-4)s**

93 of 166

**Common [ModeSwitchInterface](#page-139-3) attributes [shortName](#page-145-0)** ModeDirection

**[shortName](#page-145-0)** ModeDirection **[swCalibrationAccess](#page-138-1)** [readOnly](#page-152-0) **[type](#page-139-5)** [Direction](#page-108-1)

**[desc](#page-131-1)** Mode to indicate a direction

<span id="page-92-1"></span>**Table 3.74: ModeSwitchInterface ModeDirection**

— AUTOSAR CONFIDENTIAL —

<span id="page-93-0"></span>**3.2.2.6 SenderReceiverInterfaces**

**properties of the dataElementss**

**Common [SenderReceiverInterface](#page-149-0) attributes**

<span id="page-93-1"></span>**properties of [VariableDataPrototype](#page-165-1)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [DATA](#page-114-0)

**Common [SenderReceiverInterface](#page-149-0) attributes**

**[desc](#page-131-1)** Mass in kilogram

**properties of [VariableDataPrototype](#page-165-1)**

**[desc](#page-131-1)** Mass in kilogram

**Common [SenderReceiverInterface](#page-149-0) attributes**

**properties of [VariableDataPrototype](#page-165-1)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [DATA](#page-114-0)

**properties of the dataElementss**

**properties of the dataElementss**

94 of 166

**[shortName](#page-145-0)** PrimData\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-145-0)** PrimData\_Mass\_Lnr\_Kg\_uint8

**[type](#page-121-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-97-2)

**[shortName](#page-145-0)** PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-131-1)** Primitve data for the corrected mass in kg.

**[shortName](#page-145-0)** PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-131-1)** Primitve data for the corrected mass in kg.

**[type](#page-121-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-97-2)

**[shortName](#page-145-0)** Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-145-0)** Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**[desc](#page-131-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[desc](#page-131-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[type](#page-121-1)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16\\_ScNoOfWheels](#page-105-3)

<span id="page-93-2"></span>**Table 3.75: SenderReceiverInterface Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16**

<span id="page-93-3"></span>**Table 3.76: SenderReceiverInterface PrimData\_Mass\_Lnr\_Kg\_uint8**

5

— AUTOSAR CONFIDENTIAL —

4

<span id="page-94-0"></span>**Table 3.77: SenderReceiverInterface PrimData\_MassCorrected\_Lnr\_Kg\_uint8**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [DATA](#page-114-0)

**properties of the dataElementss**

**properties of the dataElementss**

**properties of the dataElementss**

95 of 166

**Common [SenderReceiverInterface](#page-149-0) attributes**

**properties of [VariableDataPrototype](#page-165-1)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [DATA](#page-114-0)

**Common [SenderReceiverInterface](#page-149-0) attributes**

**properties of [VariableDataPrototype](#page-165-1)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [DATA](#page-114-0)

**Common [SenderReceiverInterface](#page-149-0) attributes**

**[shortName](#page-145-0)** PrimData\_ValidState\_Txt\_noUnit\_boolean **[desc](#page-131-1)** Boolean representing the data validity

**[shortName](#page-145-0)** PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-131-1)** Primitve data holding a time value.

**[shortName](#page-145-0)** PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-131-1)** Primitve data holding a time value. **[type](#page-121-1)** [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-99-0)

**[shortName](#page-145-0)** PrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-145-0)** PrimData\_Temperature\_Lin\_K\_C\_uint16

**[desc](#page-131-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[desc](#page-131-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[type](#page-121-1)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-97-1)

<span id="page-94-1"></span>**Table 3.78: SenderReceiverInterface PrimData\_Temperature\_Lin\_K\_C\_uint16**

**Table 3.79: SenderReceiverInterface PrimData\_Time\_Lnr\_s\_uint16**

<span id="page-94-2"></span>5

— AUTOSAR CONFIDENTIAL —

4

**Table 3.80: SenderReceiverInterface PrimData\_ValidState\_Txt\_noUnit\_boolean**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-145-0)** PrimData\_ValidState\_Txt\_noUnit\_boolean **[desc](#page-131-1)** Boolean representing the data validity

**properties of [VariableDataPrototype](#page-165-1)**

**[swImplPolicy](#page-157-0)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-1)** [DATA](#page-114-0)

96 of 166

**[type](#page-121-1)** [DataValidityType](#page-96-1)

<span id="page-96-0"></span>**3.2.2.7 ApplicationDataTypes, Category BOOLEAN**

**[desc](#page-131-1)** Boolean to represent the data validity

**[physConstrs](#page-125-2)** 0 1

- 0 0 Invalid - 1 1 Valid

**direction** [compuInternalToPhys](#page-123-0)

<span id="page-96-1"></span>**[lowerLimit](#page-141-1) [upperLimit](#page-142-8)**

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [vt](#page-122-1) [symbol](#page-124-3)**

**Table 3.81: ApplicationDataType DataValidityType**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-118-0) attributes [shortName](#page-145-0)** DataValidityType

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-131-0)** TEXTTABLE

**[category](#page-131-0)** BOOLEAN

**[unit](#page-158-0)** [NoUnit](#page-109-1)

**Range**

97 of 166

**[compuDenominator](#page-123-2)**

**[compuDenominator](#page-123-2)**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0 + 0.00125 ∗ Internal 1

0 + 0.0078125 ∗ Internal 1

<span id="page-97-0"></span>**3.2.2.8 ApplicationDataTypes, Category VALUE**

**direction** [compuInternalToPhys](#page-123-0)

**[shortName](#page-145-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16

**[physConstrs](#page-125-2)** 0 511.9921875

- - - P hys =

<span id="page-97-1"></span>**[lowerLimit](#page-141-1) [upperLimit](#page-142-8)**

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [compuNumerator](#page-123-1) /**

**Table 3.82: ApplicationDataType K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16**

<span id="page-97-2"></span>**[lowerLimit](#page-141-1) [upperLimit](#page-142-8)**

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [compuNumerator](#page-123-1) /**

**Table 3.83: ApplicationDataType kg\_Lnr\_0\_0d25\_0\_C8\_uint8**

— AUTOSAR CONFIDENTIAL —

**Common [ApplicationDataType](#page-118-0) attributes**

**[category](#page-131-0)** VALUE **[desc](#page-131-1)** Temperature **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-131-0)** LINEAR

**Common [ApplicationDataType](#page-118-0) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-131-0)** VALUE **[desc](#page-131-1)** Mass

**[category](#page-131-0)** LINEAR

**[unit](#page-158-0)** [kg](#page-109-3)

**[shortName](#page-145-0)** kg\_Lnr\_0\_0d25\_0\_C8\_uint8

**direction** [compuInternalToPhys](#page-123-0)

**[physConstrs](#page-125-2)** 0 0.25

- - - P hys =

**[unit](#page-158-0)** [K](#page-109-2)

**Range**

**Range**

98 of 166

**Conversion**

**[compuDenominator](#page-123-2)**

**[compuDenominator](#page-123-2)**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0 + 1 ∗ Internal 1

0 + 1 ∗ Internal 1

**Common [ApplicationDataType](#page-118-0) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-131-0)** VALUE

**[unit](#page-158-0)** [NoUnit](#page-109-1)

**[category](#page-131-0)** LINEAR

**Common [ApplicationDataType](#page-118-0) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-131-0)** VALUE

**[unit](#page-158-0)** [NoUnit](#page-109-1)

**[category](#page-131-0)** LINEAR

**Range**

**Range**

99 of 166

**Conversion**

**Conversion**

**[shortName](#page-145-0)** NoUnit\_Lnr\_1\_4\_1\_4\_uint8

**direction** [compuInternalToPhys](#page-123-0)

**[physConstrs](#page-125-2)** 1 4

**[shortName](#page-145-0)** NoUnit\_Lnr\_1\_65535\_1\_FFFF\_uint16

**[physConstrs](#page-125-2)** 1 65535

- - - P hys =

**direction** [compuInternalToPhys](#page-123-0)

**[lowerLimit](#page-141-1) [upperLimit](#page-142-8)**

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [compuNumerator](#page-123-1) /**

**Table 3.84: ApplicationDataType NoUnit\_Lnr\_1\_4\_1\_4\_uint8**

**[lowerLimit](#page-141-1) [upperLimit](#page-142-8)**

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [compuNumerator](#page-123-1) /**

**Table 3.85: ApplicationDataType NoUnit\_Lnr\_1\_65535\_1\_FFFF\_uint16**

— AUTOSAR CONFIDENTIAL —

- - - P hys =

**[compuDenominator](#page-123-2)**

0 + 0.125 ∗ Internal 1

**Common [ApplicationDataType](#page-118-0) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[desc](#page-131-1)** cooking time in seconds

**direction** [compuInternalToPhys](#page-123-0)

**[category](#page-131-0)** VALUE

**[category](#page-131-0)** LINEAR

**Common [ApplicationDataType](#page-118-0) attributes**

**[desc](#page-131-1)** Possible speed steps **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[physConstrs](#page-125-2)** -1 2

- -1 -1 Stop

- 0 0 LightSpeed

- 1 1 RidiculousSpeed - 2 2 LudicrousSpeed

**direction** [compuInternalToPhys](#page-123-0)

**[shortName](#page-145-0)** speedSteps **[category](#page-131-0)** VALUE

**[unit](#page-158-0)** [NoUnit](#page-109-1)

**[category](#page-131-0)** TEXTTABLE

**[unit](#page-158-0)** [s](#page-110-0)

**Range**

**Range**

100 of 166

**Conversion**

**Conversion**

**[shortName](#page-145-0)** s\_Lnr\_0\_8191d875\_0\_FFFF\_uint16

**[physConstrs](#page-125-2)** 0 8191.875

- - - P hys =

<span id="page-99-0"></span>**[lowerLimit](#page-141-1) [upperLimit](#page-142-8)**

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [compuNumerator](#page-123-1) /**

**Table 3.86: ApplicationDataType s\_Lnr\_0\_8191d875\_0\_FFFF\_uint16**

<span id="page-99-1"></span>**[lowerLimit](#page-141-1) [upperLimit](#page-142-8)**

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [vt](#page-122-1) [symbol](#page-124-3)**

**Table 3.87: ApplicationDataType speedSteps**

— AUTOSAR CONFIDENTIAL —

**Common [ApplicationDataType](#page-118-0) attributes [shortName](#page-145-0)** TxWheelNames

**[desc](#page-131-1)** Wheel names **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-131-0)** TEXTTABLE

**[physConstrs](#page-125-2)** 0 3

- 0 0 FrontLeft - 1 1 FrontRight - 2 2 RearLeft - 3 3 RearRight

**direction** [compuInternalToPhys](#page-123-0)

**[lowerLimit](#page-141-1) [upperLimit](#page-142-8)**

**[desc](#page-131-1) [lowerLimit](#page-124-0) [upperLimit](#page-124-1) [vt](#page-122-1) [symbol](#page-124-3)**

**Table 3.88: ApplicationDataType TxWheelNames**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[category](#page-131-0)** VALUE

**[unit](#page-158-0)** [NoUnit](#page-109-1)

**Range**

101 of 166

<span id="page-101-0"></span>**3.2.2.9 ApplicationDataTypes, Category COM\_AXIS**

<span id="page-101-1"></span>**[shortName](#page-145-0)** ComAxis\_Temp\_Lin\_K\_uint16

**properties of [SwAxisIndividual](#page-151-3) ([swCalprmAxis](#page-153-1) and [swCalprmAxisTypeProps](#page-153-2))**

**[inputVariableType](#page-151-0)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-97-1)

**properties of [SwAxisIndividual](#page-151-3) ([swCalprmAxis](#page-153-1) and [swCalprmAxisTypeProps](#page-153-2))**

**properties of [SwAxisIndividual](#page-151-3) ([swCalprmAxis](#page-153-1) and [swCalprmAxisTypeProps](#page-153-2))**

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-101-2"></span>**Table 3.90: ApplicationDataType ComAxis\_Steps\_Txt\_sint8**

<span id="page-101-3"></span>**Table 3.89: ApplicationDataType ComAxis\_Temp\_Lin\_K\_uint16**

**Common [ApplicationDataType](#page-118-0) attributes**

**[category](#page-131-0)** COM\_AXIS **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-1)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-156-2))**

**[category](#page-153-4)** COM\_AXIS

**Common [ApplicationDataType](#page-118-0) attributes**

**[category](#page-131-0)** COM\_AXIS **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-1)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-156-2))**

**[category](#page-153-4)** COM\_AXIS **[inputVariableType](#page-151-0)** [speedSteps](#page-99-1)

**Common [ApplicationDataType](#page-118-0) attributes**

**[category](#page-131-0)** COM\_AXIS **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-1)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-156-2))**

**[swAxisIndex](#page-153-0)** 1

102 of 166

**[shortName](#page-145-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[swAxisIndex](#page-153-0)** 1

**[swMaxAxisPoints](#page-151-4)** 4 **[swMinAxisPoints](#page-151-5)** 4

**[shortName](#page-145-0)** ComAxis\_Steps\_Txt\_sint8

**[swAxisIndex](#page-153-0)** 1

**[swMaxAxisPoints](#page-151-4)** 6 **[swMinAxisPoints](#page-151-5)** 6

4

**Table 3.91: ApplicationDataType ComAxis\_Mass\_Lnr\_Kg\_uint8**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[category](#page-153-4)** COM\_AXIS

**[swMaxAxisPoints](#page-151-4)** 4 **[swMinAxisPoints](#page-151-5)** 4

103 of 166

**[inputVariableType](#page-151-0)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-97-2)

<span id="page-103-0"></span>**3.2.2.10 ApplicationDataTypes, Category CURVE**

<span id="page-103-1"></span>**[shortName](#page-145-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[valueAxisDataType](#page-158-2)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-97-2)

**[sharedAxisType](#page-150-3)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-101-3)

**properties of [SwAxisGrouped](#page-150-4) ([swCalprmAxis](#page-153-1) and [swCalprmAxisTypeProps](#page-153-2))**

**Table 3.92: ApplicationDataType Curve\_Mass\_Lnr\_Kg\_uint8**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-118-0) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-1)** RL20\_ME\_1DimMap

**properties of the axes ([swCalprmAxisSet](#page-156-2))**

**[category](#page-153-4)** COM\_AXIS

**[category](#page-131-0)** CURVE

**[swAxisIndex](#page-153-0)** 1

<span id="page-104-0"></span>**3.2.2.11 ApplicationDataTypes, Category MAP**

<span id="page-104-1"></span>**[shortName](#page-145-0)** Map\_Time\_Lnr\_s\_uint16

**[valueAxisDataType](#page-158-2)** [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-99-0)

**[sharedAxisType](#page-150-3)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-101-1)

**[sharedAxisType](#page-150-3)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-101-2)

**properties of [SwAxisGrouped](#page-150-4) ([swCalprmAxis](#page-153-1) and [swCalprmAxisTypeProps](#page-153-2))**

**properties of [SwAxisGrouped](#page-150-4) ([swCalprmAxis](#page-153-1) and [swCalprmAxisTypeProps](#page-153-2))**

**Table 3.93: ApplicationDataType Map\_Time\_Lnr\_s\_uint16**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-118-0) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-1)** RL20\_ME\_2DimMap

**properties of the axes ([swCalprmAxisSet](#page-156-2))**

**[category](#page-153-4)** COM\_AXIS

**[category](#page-153-4)** COM\_AXIS

**[category](#page-131-0)** MAP

**[swAxisIndex](#page-153-0)** 1

**[swAxisIndex](#page-153-0)** 2

<span id="page-105-0"></span>**3.2.2.12 ApplicationArrayDataTypes**

**[category](#page-131-0)** ARRAY

**properties of the [element](#page-117-2)s**

**[maxNumberOfElements](#page-117-5)**

**[category](#page-131-0)** ARRAY

**[category](#page-131-0)** VALUE

**[category](#page-131-0)** ARRAY

**[category](#page-131-0)** MAP

**properties of the [element](#page-117-2)s**

106 of 166

**[arraySizeSemantics](#page-117-4)** [fixedSize](#page-120-2)

**Common [ApplicationArrayDataType](#page-117-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**properties of [ApplicationArrayElement](#page-117-3)**

<span id="page-105-2"></span>**[shortName](#page-145-0)** Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels

**[shortName](#page-145-0)** Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels

**[type](#page-118-3)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-104-1)

**properties of the [element](#page-117-2)s**

**[maxNumberOfElements](#page-117-5)**

**Common [ApplicationArrayDataType](#page-117-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**properties of [ApplicationArrayElement](#page-117-3)**

**[category](#page-131-0)** COM\_AXIS

**[arraySizeSemantics](#page-117-4)** [fixedSize](#page-120-2)

**Common [ApplicationArrayDataType](#page-117-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**properties of [ApplicationArrayElement](#page-117-3)**

<span id="page-105-1"></span>**[shortName](#page-145-0)** ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels

**[shortName](#page-145-0)** ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels

**Table 3.94: ApplicationArrayDataType ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels**

<span id="page-105-3"></span>**[shortName](#page-145-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels

**[shortName](#page-145-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels

5

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Table 3.95: ApplicationArrayDataType K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels**

**[type](#page-118-3)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-97-1)

**[type](#page-118-3)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-101-1)

4

**Table 3.96: ApplicationArrayDataType Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[arraySizeSemantics](#page-117-4)** [fixedSize](#page-120-2)

**[maxNumberOfElements](#page-117-5)**

<span id="page-107-0"></span>**3.2.2.13 ApplicationRecordDataTypes**

**[category](#page-131-0)** STRUCTURE **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-131-0)** VALUE **[type](#page-118-3)** [speedSteps](#page-99-1)

**properties of [ApplicationRecordElement](#page-119-2)**

**properties of the [element](#page-119-1)s**

108 of 166

**Common [ApplicationRecordDataType](#page-118-4) attributes**

**[shortName](#page-145-0)** CMscC\_nvm\_NvBlockATyp

**[shortName](#page-145-0)** PrimData\_StepsSpeed\_Txt\_sint8

**Table 3.97: ApplicationRecordDataType CMscC\_nvm\_NvBlockATyp**

— AUTOSAR CONFIDENTIAL —

<span id="page-108-0"></span>**3.2.2.14 ModeDeclarationGroups**

<span id="page-108-1"></span>**[shortName](#page-145-0)** Direction

**[shortName](#page-145-0)** Backward

**[shortName](#page-145-0)** Forward

**[initialMode](#page-138-3)** Halt **properties of the [modeDeclaration](#page-138-4)s properties of [ModeDeclaration](#page-138-5)**

**[value](#page-138-6)** 2 **properties of [ModeDeclaration](#page-138-5)**

**[value](#page-138-6)** 1 **properties of [ModeDeclaration](#page-138-5)**

**[shortName](#page-145-0)** Halt **[desc](#page-131-1)** Standstill

**[value](#page-138-6)** 0

109 of 166

**Common [ModeDeclarationGroup](#page-138-2) attributes**

**[category](#page-131-0)** EXPLICIT\_ORDER

**[desc](#page-131-1)** Backward direction

**[desc](#page-131-1)** Forward direction

**Table 3.98: ModeDeclarationGroup Direction**

— AUTOSAR CONFIDENTIAL —

<span id="page-109-0"></span>**3.2.2.15 Units**

**Common [Unit](#page-164-0) attributes**

**Common [Unit](#page-164-0) attributes**

**Common [Unit](#page-164-0) attributes**

**Common [Unit](#page-164-0) attributes**

110 of 166

**[shortName](#page-145-0)** NoUnit **[desc](#page-131-1)** No Unit **[displayName](#page-164-1) [offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0

**[physicalDimension](#page-164-4)** [PD\\_NoUnit](#page-111-3)

**[shortName](#page-145-0)** kg **[desc](#page-131-1)** Mass **[displayName](#page-164-1)** kg **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0 **[physicalDimension](#page-164-4)** [PD\\_kg](#page-111-2)

**[shortName](#page-145-0)** K

**[displayName](#page-164-1)** K **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0 **[physicalDimension](#page-164-4)** [PD\\_K](#page-111-1)

**[desc](#page-131-1)** Temperature

**[shortName](#page-145-0)** Celsius

**[displayName](#page-164-1)** ◦C **[offsetSiToUnit](#page-164-2)** -273.15 **[factorSiToUnit](#page-164-3)** 1.0 **[physicalDimension](#page-164-4)** [PD\\_K](#page-111-1)

**[desc](#page-131-1)** Degrees Celsius

<span id="page-109-2"></span>**Table 3.99: Unit Celsius**

<span id="page-109-3"></span>**Table 3.100: Unit K**

<span id="page-109-1"></span>**Table 3.101: Unit kg**

**Table 3.102: Unit NoUnit**

— AUTOSAR CONFIDENTIAL —

<span id="page-110-0"></span>**Table 3.103: Unit s**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [Unit](#page-164-0) attributes [shortName](#page-145-0)** s **[desc](#page-131-1)** Time **[displayName](#page-164-1)** s **[offsetSiToUnit](#page-164-2)** 0.0 **[factorSiToUnit](#page-164-3)** 1.0 **[physicalDimension](#page-164-4)** [PD\\_s](#page-112-0)

<span id="page-111-0"></span>**3.2.2.16 PhysicalDimensions**

<span id="page-111-1"></span>**[shortName](#page-145-0)** PD\_K **[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 0 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 1 **[timeExp](#page-142-7)** 0

**Common [PhysicalDimension](#page-142-0) attributes**

**Common [PhysicalDimension](#page-142-0) attributes**

**Common [PhysicalDimension](#page-142-0) attributes**

**[shortName](#page-145-0)** PD\_NoUnit

**[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 0 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 0 **[timeExp](#page-142-7)** 0

112 of 166

**[shortName](#page-145-0)** PD\_kg **[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 1 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 0 **[timeExp](#page-142-7)** 0

<span id="page-111-2"></span>**Table 3.104: PhysicalDimension PD\_K**

<span id="page-111-3"></span>**Table 3.105: PhysicalDimension PD\_kg**

**Table 3.106: PhysicalDimension PD\_NoUnit**

— AUTOSAR CONFIDENTIAL —

**Common [PhysicalDimension](#page-142-0) attributes**

**Table 3.107: PhysicalDimension PD\_s**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-112-0"></span>**[shortName](#page-145-0)** PD\_s **[currentExp](#page-142-1)** 0 **[lengthExp](#page-142-2)** 0 **[luminousIntensity-](#page-142-3)[Exp](#page-142-3)** <sup>0</sup> **[massExp](#page-142-4)** 0 **[molarAmountExp](#page-142-5)** 0 **[temperatureExp](#page-142-6)** 0 **[timeExp](#page-142-7)** 1

<span id="page-113-1"></span>Calibratable constants; safety level QM. Constants will be located in different memory sections depending on the alignment of the constant.

<span id="page-113-0"></span>**3.2.2.17 SwAddrMethods**

**[memoryAllocation-](#page-149-3)**

**[sectionInitializa-](#page-150-1)**

**[tionPolicy](#page-150-1)**

**[desc](#page-131-1)**

**Common [SwAddrMethod](#page-149-2) attributes [shortName](#page-145-0)** CAL

**[sectionType](#page-150-0)** [calprm](#page-137-2)

**[option](#page-150-2)** safetyQM

**Common [SwAddrMethod](#page-149-2) attributes**

**[sectionType](#page-150-0)** [code](#page-137-4)

**[memoryAllocation-](#page-149-3)**

**[sectionInitializa-](#page-150-1)**

**[tionPolicy](#page-150-1)**

**[shortName](#page-145-0)** CODE\_10MS

**[option](#page-150-2)** safetyQM

**Common [SwAddrMethod](#page-149-2) attributes**

**[sectionType](#page-150-0)** [const](#page-137-5)

**[option](#page-150-2)** safetyQM

**[memoryAllocation-](#page-149-3)**

**[sectionInitializa-](#page-150-1)**

**[tionPolicy](#page-150-1)**

114 of 166

**[shortName](#page-145-0)** CONST\_SLOW

**[KeywordPolicy](#page-149-3)** [addrMethodShortNameAndAlignment](#page-137-3)

**Table 3.108: SwAddrMethod CAL**

**Table 3.109: SwAddrMethod CODE\_10MS**

**[desc](#page-131-1)** Non calibratable constants of ECU-functions called seldom; safety level

**Table 3.110: SwAddrMethod CONST\_SLOW**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Code of ECU-functions called every 10 ms; safety level QM.

-

**[KeywordPolicy](#page-149-3)** [addrMethodShortName](#page-137-1)

-

QM.

**[KeywordPolicy](#page-149-3)** [addrMethodShortName](#page-137-1)

-

<span id="page-114-0"></span>Variables of ECU-functions; safety level QM. Variables will be located in different memory sections depending on the alignment of the variable.

**Common [SwAddrMethod](#page-149-2) attributes [shortName](#page-145-0)** DATA

**[sectionType](#page-150-0)** [var](#page-137-0)

**[tionPolicy](#page-150-1)** INIT

**Common [SwAddrMethod](#page-149-2) attributes**

**[sectionType](#page-150-0)** [var](#page-137-0)

**[memoryAllocation-](#page-149-3)**

**[sectionInitializa-](#page-150-1)**

115 of 166

**[shortName](#page-145-0)** DATA\_NVDAT

**[tionPolicy](#page-150-1)** NO-INIT

**[option](#page-150-2)** nvData, safetyQM

**[KeywordPolicy](#page-149-3)** [addrMethodShortName](#page-137-1)

**[option](#page-150-2)** safetyQM

**[KeywordPolicy](#page-149-3)** [addrMethodShortNameAndAlignment](#page-137-3)

**Table 3.111: SwAddrMethod DATA**

**Table 3.112: SwAddrMethod DATA\_NVDAT**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-131-1)** Variables stored in non-volatile memory; safety level QM.

**[memoryAllocation-](#page-149-3)**

**[sectionInitializa-](#page-150-1)**

**[desc](#page-131-1)**

<span id="page-115-0"></span>**A Mentioned Class Tables**

<span id="page-115-2"></span>packages of course).

*Class ARElement* (abstract)

Set

*[Referrable](#page-145-3)*

*Class* **ARPackage**

116 of 166

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, [AliasNameSet,](#page-116-0) ApplicationPartition, *AutosarData*

<span id="page-115-1"></span>**Table A.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*,

arPackage [ARPackage](#page-115-1) \* aggr This represents a sub package within an ARPackage,

5

— AUTOSAR CONFIDENTIAL —

ARPackages are open sets. This means that in a file based description system multiple files can be used

thus allowing for an unlimited package hierarchy.

vh.latestBindingTime=blueprintDerivationTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=30

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

*Type*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, BswModuleDescription, BswModule Entry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceTo BswModuleEntryBlueprintMapping, Collection, [CompuMethod,](#page-122-0) ConsistencyNeedsBlueprintSet, Constant Specification, ConstantSpecificationMappingSet, CryptoServiceCertificate, CryptoServiceKey, Crypto ServicePrimitive, [DataConstr,](#page-124-2) DataExchangePoint, DataTransformationSet, [DataTypeMappingSet,](#page-126-1) *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DiagnosticMasterTo SlaveEventMappingSet, Documentation, EcucDefinitionCollection, EcucDestinationUriDefSet, [Ecuc](#page-127-0) [ModuleConfigurationValues,](#page-127-0) EcucModuleDef, [EcucValueCollection,](#page-129-2) EndToEndProtectionSet, Evaluated VariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, [FlatMap,](#page-130-0) General PurposeConnection, HwCategory, HwElement, HwType, IPv6ExtHeaderFilterSet, *Implementation*, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycleInfoSet, LifeCycle StateDefinitionGroup, McFunction, McGroup, [ModeDeclarationGroup,](#page-138-2) ModeDeclarationMappingSet, [PhysicalDimension,](#page-142-0) PhysicalDimensionMappingSet, *[PortInterface](#page-143-1)*, PortInterfaceMappingSet, Port PrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, [SwAddrMethod,](#page-149-2) SwAxisType, *[SwComponentType](#page-154-0)*, SwRecord Layout, SwSystemconst, SwSystemconstantValueSet, SwcBswMapping, [System,](#page-162-0) SystemSignal, System SignalGroup, TcpOptionFilterSet, *TimingExtension*, TransformationPropsSet, [Unit,](#page-164-0) [UnitGroup,](#page-164-6) ViewMap

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpDerived

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

instance ref.

xml.sequenceOffset=20

attribute within the references. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortLabel xml.sequenceOffset=10

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

the basis for all relative references within the package. The base needs to be selected according to the base

4

referenceBase ReferenceBase \* aggr This denotes the reference bases for the package. This is

<span id="page-116-0"></span>**Table A.2: ARPackage**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example be an input to the

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

**Table A.3: AliasNameSet**

aliasName AliasNameAssignment 1..\* aggr AliasNames contained in the AliasNameSet.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::AnyInstanceRef

instance ref. Refer to the superclass notes for more details.

<span id="page-116-1"></span>target AtpFeature 1 ref This is the target of the instance ref.

*Note* Describes a reference to any instance in an AUTOSAR model. This is the most generic form of an

base AtpClassifier 1 ref This is the base from which navigation path begins.

contextElement AtpFeature \* ref This is one step in the navigation path specified by the

**Table A.4: AnyInstanceRef**

— AUTOSAR CONFIDENTIAL —

element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AliasNameSet**

*Class* **AnyInstanceRef**

117 of 166

*Base ARObject*, *AtpInstanceRef*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=AliasNameSets

*Referrable*, *PackageableElement*, *[Referrable](#page-145-3)*

A2L-Generator.

*Class* **ApplicationArrayDataType**

dynamicArray SizeProfile

arraySize Handling

arraySize Semantics

<span id="page-117-5"></span>maxNumberOf Elements

118 of 166

<span id="page-117-2"></span>element [ApplicationArray](#page-117-3)

[Element](#page-117-3)

*Class* **ApplicationArrayElement**

Enum

<span id="page-117-4"></span>[Enum](#page-119-3)

indexDataType [ApplicationPrimitive](#page-118-1) [DataType](#page-118-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

<span id="page-117-1"></span>**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of the elements of an application array data type.

*[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

ArraySizeHandling

[ArraySizeSemantics](#page-119-3)

*Class ApplicationCompositeDataType* (abstract)

*Subclasses* [ApplicationArrayDataType,](#page-117-1) [ApplicationRecordDataType](#page-118-4) *Attribute Type Mul. Kind Note* – – – – –

*[Referrable](#page-145-3)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for all application data types composed of other data types.

*Note* An application data type which is an array, each element is of the same application data type.

*Base [ARElement](#page-115-2)*, *ARObject*, *[ApplicationCompositeDataType](#page-117-0)*, *[ApplicationDataType](#page-118-0)*, *AtpBlueprint*, *Atp*

<span id="page-117-3"></span>**Table A.5: ApplicationArrayDataType**

*Base ARObject*, *[ApplicationCompositeElementDataPrototype](#page-118-2)*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-125-0)*,

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

String 0..1 attr Specifies the profile which the array will follow if it is a

variable size array.

an interpolation routine.

0..1 attr The way how the size of the array is handled.

size shall be interpreted.

**Stereotypes:** atpVariation

symbolic name.

PositiveInteger 0..1 attr The maximum number of elements that the array can contain.

*AutosarDataType*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.6: ApplicationArrayElement**

*Base [ARElement](#page-115-2)*, *ARObject*, *[ApplicationDataType](#page-118-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

**Table A.7: ApplicationCompositeDataType**

— AUTOSAR CONFIDENTIAL —

0..1 attr This attribute controls how the information about the array

0..1 ref This reference can be taken to assign a CompuMethod of

<span id="page-117-0"></span>**Tags:** vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

category TEXTTABLE to the array. The texttable entries associate a textual value to an index number such that the element with that index number is represented by a

1 aggr This association implements the concept of an array

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

*Class ApplicationCompositeElementDataPrototype* (abstract)

*Subclasses* [ApplicationArrayElement,](#page-117-3) [ApplicationRecordElement](#page-119-2) *Attribute Type Mul. Kind Note*

Refs.

*Class ApplicationDataType* (abstract)

Types only.

*Class* **ApplicationPrimitiveDataType**

*[Referrable](#page-145-3)*

*Class* **ApplicationRecordDataType**

119 of 166

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses [ApplicationCompositeDataType](#page-117-0)*, [ApplicationPrimitiveDataType](#page-118-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-145-3)*

**Tags:** atp.recommendedPackage=ApplicationDataTypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Attribute Type Mul. Kind Note* – – – – –

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mul. Kind Note* – – – – –

*Note* This class represents a data prototype which is aggregated within a composite application data type

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-125-0)*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

<span id="page-118-0"></span>**Table A.8: ApplicationCompositeElementDataPrototype**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3)*

<span id="page-118-1"></span>**Table A.9: ApplicationDataType**

*Base [ARElement](#page-115-2)*, *ARObject*, *[ApplicationDataType](#page-118-0)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-118-4"></span>**Table A.10: ApplicationPrimitiveDataType**

*Note* An application data type which can be decomposed into prototypes of other application data types.

*Base [ARElement](#page-115-2)*, *ARObject*, *[ApplicationCompositeDataType](#page-117-0)*, *[ApplicationDataType](#page-118-0)*, *AtpBlueprint*, *Atp*

5

— AUTOSAR CONFIDENTIAL —

*AutosarDataType*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*,

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-118-3"></span>type [ApplicationDataType](#page-118-0) 1 tref This represents the corresponding data type.

(record or array). It is introduced to provide a better distinction between target and context in instance

<span id="page-118-2"></span>**Stereotypes:** isOfType

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a ApplicationrecordData

enclosing ApplicationRecordElement as optional. This means the that, at runtime, the ApplicationRecord Element may or may not have a valid value and shall

The underlying runtime software provides means to set the ApplicationRecordElement as not valid at the sending end of a communication and determine its validity at the

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** vh.latestBindingTime=preCompileTime

4

<span id="page-119-2"></span>**Table A.11: ApplicationRecordDataType**

*Base ARObject*, *[ApplicationCompositeElementDataPrototype](#page-118-2)*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-125-0)*,

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

**Table A.12: ApplicationRecordElement**

*Base [ARElement](#page-115-2)*, *ARObject*, *[AtomicSwComponentType](#page-120-3)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

**Table A.13: ApplicationSwComponentType**

*Note* This type controls how the information about the number of elements in an ApplicationArrayDataType

<span id="page-119-3"></span>5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of one particular element of an application record data type.

*[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:** atp.recommendedPackage=SwComponentTypes

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

*Attribute Type Mul. Kind Note*

1..\* aggr Specifies an element of a record.

**Stereotypes:** atpVariation

therefore be ignored.

<span id="page-119-0"></span>**Tags:** atp.Status=draft

receiving end.

*Type*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3)*, *[Sw](#page-154-0)*

Type.

*Class* **ApplicationRecordDataType**

[Element](#page-119-2)

*Class* **ApplicationRecordElement**

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-154-0)*

*Enumeration* **ArraySizeSemanticsEnum**

*Literal Description*

120 of 166

*Attribute Type Mul. Kind Note* – – – – –

is to be interpreted.

[ApplicationRecord](#page-119-2)

<span id="page-119-1"></span>element (ordered)

*Attribute Type Mul. Kind Note*

4

<span id="page-120-1"></span>**Table A.14: ArraySizeSemanticsEnum**

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in the context of a

<span id="page-120-3"></span>**Table A.15: AssemblySwConnector**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-159-2) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

**Table A.16: AtomicSwComponentType**

— AUTOSAR CONFIDENTIAL —

*[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3)*, *[SwComponentType](#page-154-0) Subclasses* [ApplicationSwComponentType,](#page-119-0) ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

<span id="page-120-0"></span>Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

Label

ComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

ComponentType can be located in a different physical file.

**Tags:** atp.Splitkey=internalBehavior, variationPoint.short

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Therefore the aggregation is «atpSplitable». **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*,

run-time. The value of arraySize represents the maximum number of elements in the array.

0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

<span id="page-120-2"></span>fixedSize This means that the ApplicationArrayDataType will always have a fixed number of elements.

variableSize This implies that the actual number of elements in the ApplicationArrayDataType might vary at

*Enumeration* **ArraySizeSemanticsEnum**

*Class* **AssemblySwConnector**

provider AbstractProvidedPort Prototype

requester AbstractRequiredPort Prototype

121 of 166

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

Type, ServiceSwComponentType *Attribute Type Mul. Kind Note*

CompositionSwComponentType.

*[Referrable](#page-145-3)*, *SwConnector Attribute Type Mul. Kind Note*

*Class AtomicSwComponentType* (abstract)

*Class AutosarDataPrototype* (abstract)

*Class* **CompositionSwComponentType**

component [SwComponent](#page-154-1)

122 of 166

<span id="page-121-2"></span>[Prototype](#page-154-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses* ArgumentDataPrototype, [ParameterDataPrototype,](#page-140-2) [VariableDataPrototype](#page-165-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-125-0)*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

<span id="page-121-3"></span>**Table A.17: AutosarDataPrototype**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn are typed by Sw

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

connector SwConnector \* aggr SwConnectors have the principal ability to establish a

5

— AUTOSAR CONFIDENTIAL —

*[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3)*, *[SwComponentType](#page-154-0)*

ComponentTypes) as well as SwConnectors for primarily connecting SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical

composition.

the RTE.

<span id="page-121-0"></span>**Stereotypes:** isOfType

\* aggr The instantiated components that are part of this

extract during the ECU integration.

for filling the internal structure.

vh.latestBindingTime=postBuild

Details are refined by subclasses.

**Stereotypes:** atpSplitable; atpVariation

The aggregation of SwComponentPrototype is subject to variability with the purpose to support the conditional existence of a SwComponentPrototype. Please be aware: if the conditional existence of SwComponentPrototypes is resolved post-build the deselected SwComponent Prototypes are still contained in the ECUs build but the instances are inactive in in that they are not scheduled by

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType.

The aggregation of SwConnectors is subject to variability

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with AssemblySw Connectors between ApplicationSwComponentTypes and ServiceSwComponentTypes during the ECU integration.

with the purpose to support variant data flow.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

<span id="page-121-1"></span>type AutosarDataType 1 tref This represents the corresponding data type.

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:** atp.Splitkey=constantValueMapping

used ApplicationDataTypes in PortInterfaces.

PortPrototype matches then the mapping to

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Stereotypes:** atpSplitable

applied for initValues of PPortComSpecs and RPortCom

Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementers mainly because the RTE generator is not concerned about the CompositionSwComponent

Rationale: if the mapping of ApplicationDataTypes on the

ImplementationDataTypes is not impacting compatibility.

RTE Events, in particular for instance specific scheduling.

**Tags:** atp.Splitkey=shortLabel, variationPoint.shortLabel

4

Spec.

[DataTypeMappingSet](#page-126-1) \* ref Reference to the DataTypeMapping to be applied for the

Types.

**Table A.18: CompositionSwComponentType**

<span id="page-122-1"></span>vt VerbatimString 1 attr This represents a textual constant in the computation

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-145-3)*

<span id="page-122-0"></span>**Table A.19: CompuConstTextContent**

method.

Note that this is still independent of the technical implementation in data types. It only specifies the

delegated and inner

**Stereotypes:** atpSplitable

*Class* **CompositionSwComponentType**

ConstantSpecification MappingSet

InstantiationRTEEvent

*Package* M2::MSR::AsamHdo::ComputationMethod

*Package* M2::MSR::AsamHdo::ComputationMethod

mathematical representation.

*Note* This meta-class represents the textual content of a scale.

*Attribute Type Mul. Kind Note*

Props

*Class* **CompuConstTextContent**

*Class* **CompuMethod**

123 of 166

*Base ARObject*, *CompuConstContent*

constantValue Mapping

dataType Mapping

instantiation RTEEventProps

4

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit [Unit](#page-164-0) 0..1 ref This is the physical unit of the Physical values for which

**Table A.20: CompuMethod**

*Note* This meta-class represents the ability to express a rational function by specifying the coefficients of

**Table A.21: CompuRationalCoeffs**

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

5

— AUTOSAR CONFIDENTIAL —

Compu 0..1 aggr This specifies the computation from internal values to physical values.

Compu 0..1 aggr This represents the computation from physical values to

the internal values.

calibration tools.

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

1 aggr This is the denominator of the expression. **Tags:** xml.sequenceOffset=30

1 aggr This is the numerator of the rational expression. **Tags:** xml.sequenceOffset=20

0..1 aggr <desc> represents a general but brief description of the

the case that the scale is not reversible per se.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=60

object in question.

CompuConst 0..1 aggr This is the inverse value of the constraint. This supports

displayed e.g. in documents or measurement and

*Class* **CompuMethod**

*Class* **CompuRationalCoeffs**

*Base ARObject*

*Class* **CompuScale**

*Base ARObject*

compuInverse Value

124 of 166

desc MultiLanguageOverview Paragraph

compu Denominator

compu Numerator

*Package* M2::MSR::AsamHdo::ComputationMethod

<span id="page-123-2"></span>CompuNominator Denominator

<span id="page-123-1"></span>CompuNominator Denominator

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

nominator and denominator.

*Attribute Type Mul. Kind Note*

<span id="page-123-0"></span>compuInternal ToPhys

compuPhysTo Internal

*Attribute Type Mul. Kind Note*

4

mask PositiveInteger 0..1 attr In difference to all the other computational methods every

shortLabel Identifier 0..1 attr This element specifies a short name for the particular

<span id="page-124-3"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code generators to get

<span id="page-124-2"></span>**Table A.22: CompuScale**

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

dataConstrRule [DataConstrRule](#page-125-3) \* aggr This is one particular rule within the data constraints.

**Table A.23: DataConstr**

— AUTOSAR CONFIDENTIAL —

<span id="page-124-1"></span>upperLimit Limit 0..1 attr This specifies the upper limit of a of the scale.

<span id="page-124-0"></span>lowerLimit Limit 0..1 attr This specifies the lower limit of the scale.

CompuScaleContents 0..1 aggr This represents the computation details of the scale.

**Tags:** xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

**Stereotypes:** atpVariation

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:** xml.sequenceOffset=35

programming language identifier. **Tags:** xml.sequenceOffset=20

unique within the generation context. **Tags:** xml.sequenceOffset=25

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Tags:** xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

xml.sequenceOffset=50

xml.sequenceOffset=40

**Tags:** vh.latestBindingTime=preCompileTime

be summed up. The sum is finally transmitted. The processing has to be done in order of the

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

*Class* **CompuScale**

*Class* **DataConstr**

125 of 166

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data. **Tags:** atp.recommendedPackage=DataConstrs

*Referrable*, *PackageableElement*, *[Referrable](#page-145-3)*

compuScale Contents

of its functions is in the area of constraint violation, where it can be used from a certain level, to produce error

The lower the level, the more stringent the check.

domain (as opposed to the physical domain).

domain (as opposed to the internal domain).

Used to distinguish hard or soft limits. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

which apply on data prototype level.

1 ref This is the corresponding AbstractImplementationData

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-125-3"></span>*Class* **DataConstrRule**

*Class DataPrototype* (abstract)

*Class* **DataTypeMap**

*Base ARObject*

applicationData

implementation DataType

126 of 166

Type

swDataDef Props

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

ImplementationDataType.

AbstractImplementation

DataType

*Attribute Type Mul. Kind Note*

*Base ARObject*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to express one specific data constraint rule.

constrLevel Integer 0..1 attr This attribute describes the category of a constraint. One

internalConstrs InternalConstrs 0..1 aggr Describes the limitations applicable on the internal

<span id="page-125-2"></span>physConstrs [PhysConstrs](#page-141-2) 0..1 aggr Describes the limitations applicable on the physical

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses [ApplicationCompositeElementDataPrototype](#page-118-2)*, *[AutosarDataPrototype](#page-121-3)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

<span id="page-125-0"></span>**Table A.24: DataConstrRule**

<span id="page-125-1"></span>**Table A.25: DataPrototype**

*Note* This class represents the relationship between ApplicationDataType and its implementing Abstract

[ApplicationDataType](#page-118-0) 1 ref This is the corresponding ApplicationDataType

**Table A.26: DataTypeMap**

— AUTOSAR CONFIDENTIAL —

Type.

messages.

[SwDataDefProps](#page-154-4) 0..1 aggr This property allows to specify data definition properties

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

IPduGroups are applicable for which Communication

Instance via the top level ISignalIPduGroup.

inter-Ecu Client/Server communication.

Only top level ISignalIPduGroups shall be referenced by an EcuInstance. If an ISignalIPduGroup contains other ISignalIPduGroups than these contained ISignalIPdu Groups shall not be referenced by the EcuInstance. Contained ISignalIPduGroups are associated to an Ecu

IPdu Groups are applicable for which Communication

allowed range of numerical values. The Client Identifier of the transaction handle is generated by the client RTE for

FunctionRouteSignals of the AUTOSAR COM module in

FunctionRx of the AUTOSAR COM module in seconds.

FunctionTx of the AUTOSAR COM module in seconds.

minimum delay time monitoring for cyclic and repeated transmissions (TransmissionModeTiming has cyclic Timing assigned or eventControlledTiming with numberOf

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Class* **DataTypeMappingSet**

modeRequest TypeMap

associatedCom IPduGroup

associatedPdur IPduGroup

com Configuration GwTimeBase

com

com

ConfigurationRx TimeBase

ConfigurationTx TimeBase

comEnable MDTForCyclic Transmission

127 of 166

*Class* **EcuInstance**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=DataTypeMappingSets

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

**Tags:** atp.recommendedPackage=EcuInstances

*Element*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

reference to an ECU specified with the ECU resource description.

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

dataTypeMap [DataTypeMap](#page-125-1) \* aggr This is one particular association between an Application

<span id="page-126-0"></span>**Table A.27: DataTypeMappingSet**

*Note* ECUInstances are used to define the ECUs used in the topology. The type of the ECU is defined by a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *Packageable*

clientIdRange ClientIdRange 0..1 aggr Restriction of the Client Identifier for this Ecu to an

<span id="page-126-1"></span>In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

ISignalIPduGroup \* ref With this reference it is possible to identify which ISignal

PdurIPduGroup \* ref With this reference it is possible to identify which PduR

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

Boolean 0..1 attr Enables for the Com module of this EcuInstance the

5

— AUTOSAR CONFIDENTIAL —

Repetitions > 0).

seconds.

Connector/ ECU.

Connector/ ECU.

based on VLAN and/or CouplingPort.pncMapping shall be performed for this EcuInstance. If not defined the

reset time is valid for the reset of PN requests in the EIRA

• true: sleep mode is supported • false: sleep mode is not supported Note: This flag may only be set to "true" if the feature is supported by both hardware and basic software.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

4

partition EcuPartition \* aggr Optional definition of Partitions within an Ecu.

pnResetTime TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

v2xSupported V2xSupportEnum 0..1 attr This attribute is used to control the existence of the V2X

Boolean 1 attr Driver support for wakeup over Bus.

<span id="page-127-0"></span>**Table A.28: EcuInstance**

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as the RTE and ECU

As part of the BSW module description, the EcucModuleConfigurationValues element has two different

The recommendedConfiguration contains parameter values recommended by the BSW module vendor.

These two EcucModuleConfigurationValues are used when the base EcucModuleConfigurationValues

The preconfiguredConfiguration contains values for those parameters which are fixed by the

(as part of the base ECU configuration) is created to fill parameters with initial values.

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess *Base [ARElement](#page-115-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *Packageable*

1..\* aggr CommunicationControllers of the ECU.

Integer 0..1 attr An ECU specific ID for responses of diagnostic routines.

Boolean 0..1 attr Defines whether the derivation of SwitchPortGroups

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Boolean 1 attr Specifies whether the ECU instance may be put to a "low power mode"

\* aggr All channels controlled by a single controller.

derivation shall not be done.

PNC\_PREPARE\_SLEEP.

stack on the given EcuInstance.

and in the ERA.

*Class* **EcuInstance** commController Communication

connector Communication

diagnostic Address

ethSwitchPort Group Derivation

pncPrepare SleepTimer

sleepMode Supported

wakeUpOver BusSupported

128 of 166

Controller

Connector

*Class* **EcucModuleConfigurationValues**

Infrastructure.

*Element*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

roles:

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

implementation and cannot be changed.

4

configuration.

Point.shortLabel

based on.

BswImplementation 0..1 ref Referencing the BSW module description, which this

information.

Boolean 0..1 attr Indicates whether a module implementation has or plans

**Table A.29: EcucModuleConfigurationValues**

— AUTOSAR CONFIDENTIAL —

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=10

specific module configuration. **Tags:** xml.sequenceOffset=-10

1 attr Specifies the kind of deliverable this EcucModule

Time, VariantPostBuild.

semantics shall be assumed.

**Tags:** atp.Splitkey=definition, shortName, variation

ConfigurationValues element. Typically, this is a vendor

Parameter definition to which this values conform to / are

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules between the definition and value revision labels is up to the module's vendor.

ConfigurationValues element provides. If this element is not used in a particular role (e.g. preconfigured Configuration or recommendedConfiguration) then the value must be one of VariantPreCompile, VariantLink

EcucModuleConfigurationValues element is configuring. This is optional because the EcucModuleConfiguration Values element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common" published

to have (i.e., introduced at link or post-build time) new post-build variation points. TRUE means yes, FALSE means no. If the attribute is not defined, FALSE

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

container EcucContainerValue 1..\* aggr Aggregates all containers that belong to this module

definition EcucModuleDef 1 ref Reference to the definition of this EcucModule

ecucDefEdition RevisionLabelString 1 attr This is the version info of the ModuleDef ECUC

*Class* **EcucModuleConfigurationValues**

EcucConfiguration VariantEnum

implementation ConfigVariant

postBuildVariant

Used

129 of 166

module Description

relevant for the ECU configured with that ECU

**Tags:** vh.latestBindingTime=preCompileTime

only, if the FlatMap is used in the context of an ECU

particular SwcInternalBehavior. **Tags:** xml.sequenceOffset=40

mode and next mode.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=rtePluginProps

The reference shall be such that it uniquely defines the object instance. For example, if a data prototype is declared as a role within an SwcInternalBehavior, it is not enough to state the SwcInternalBehavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying instance of the component prototype and the Atomic SoftwareComponentType, which is refered by the

memory location described by this FlatInstanceDescriptor. It applies to use case where one upstream object results in multiple downstream objects, e.g. ModeDeclaration GroupPrototypes which are measurable. In this case the RTE will provide locations for current mode, previous

the utilization of RTE Implementation Plug-in.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Configuration Description.

1..\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpVariation

*Class* **EcucValueCollection**

ecucValue [EcucModule](#page-127-0)

ecuExtract Reference

130 of 166

*Class* **FlatInstanceDescriptor**

Use cases:

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

system description

*Base ARObject*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3) Attribute Type Mul. Kind Note*

<span id="page-129-2"></span>*Element*, *[Referrable](#page-145-3)*

[ConfigurationValues](#page-127-0)

*Note* This represents the anchor point of the ECU configuration description. **Tags:** atp.recommendedPackage=EcucValueCollections

*Base [ARElement](#page-115-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *Packageable*

ecuExtract [System](#page-162-0) 1 ref Represents the extract of the System Configuration that is

<span id="page-129-0"></span>**Table A.30: EcucValueCollection**

*Note* Represents exactly one node (e.g. a component instance or data element) of the instance tree of a

instance to a flat representation and assign a unique name (shortName) to it.

• Specify unique names of measurable data to be used by MCD tools • Specify unique names of calibration data to be used by MCD tool

Note that in addition it is possible to assign alias names via AliasNameAssignment.

<span id="page-129-3"></span>role Identifier 0..1 attr The role denotes the particular role of the downstream

rtePluginProps RtePluginProps 0..1 aggr The properties of a communication graph with respect to

5

— AUTOSAR CONFIDENTIAL —

software system. The purpose of this element is to map the various nested representations of this

• Specify a unique name for an instance of a component prototype in the ECU extract of the

<span id="page-129-1"></span>AtpFeature 0..1 iref Refers to the instance in the ECU extract. This is valid

extract.

descriptions, wich could be the system or system extract description, the basic software module description or (if a flat map is used in preliminary context) a description of an atomic component or composition. This reference is optional in case the flat map is used in ECU context. The reference shall be such that it uniquely defines the object instance in the given context. For example, if a data prototype is declared as a role within an SwcInternal Behavior, it is not enough to state the SwcInternal Behavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying the instance of the component prototype that contains the particular instance of Swc

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

it is distributed over several files. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

4

<span id="page-130-0"></span>**Table A.31: FlatInstanceDescriptor**

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

**Table A.32: FlatMap**

— AUTOSAR CONFIDENTIAL —

instance [FlatInstanceDescriptor](#page-129-0) 1..\* aggr A descriptor instance aggregated in the flat map.

[SwDataDefProps](#page-154-4) 0..1 aggr The properties of this FlatInstanceDescriptor.

AtpFeature 0..1 iref Refers to the instance in the context of an "upstream"

InternalBehavior.

name conflicts. The scope is given by the RootSwCompositionPrototype for which it is used, i.e. it can be

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred by a RootSwComposition

**Tags:** xml.sequenceOffset=20

*Class* **FlatInstanceDescriptor**

swDataDef Props

upstream Reference

*Class* **FlatMap**

131 of 166

Prototype.

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

applied to a system, system extract or ECU-extract.

**Tags:** atp.recommendedPackage=FlatMaps

*Referrable*, *PackageableElement*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

*Class Identifiable* (abstract)

Point

<span id="page-131-1"></span>desc MultiLanguageOverview Paragraph

132 of 166

*Attribute Type Mul. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-115-1) *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

<span id="page-131-2"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

CryptoCipherSuite, Topic1, TpAddress, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess, VariationPointProxy, ViewMap, VlanConfig, Wait

<span id="page-131-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

— AUTOSAR CONFIDENTIAL —

object.

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServer CallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgument Instance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildAction Entity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContent Conditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *Crypto ServiceMapping*, DataPrototypeGroup, DataTransformation, DependencyOnArtifact, *DiagEvent DebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibit Source, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, DoIpLogicAddress, EC UMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinition Element*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End ToEndProtection, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, [FlatInstanceDescriptor,](#page-129-0) FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTp Node, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPv6Ext HeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939 SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, [McDataInstance,](#page-135-0) MemorySection, [ModeDeclaration,](#page-138-5) ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *Packageable Element*, [ParameterAccess,](#page-140-6) PduToFrameMapping, PduTriggering, PerInstanceMemory, *Physical Channel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, [RootSw](#page-145-1) [CompositionPrototype,](#page-145-1) RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, *ServerCallPoint*, *ServiceNeeds*, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, Structured Req, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartition Mapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, Timing Condition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, Tls

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR

The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of

If the id namespace is omitted, DCE is assumed.

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

are mere design notes.

DocumentationBlock.

models.

An example is

<span id="page-132-0"></span>**Table A.33: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-115-2)*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

— AUTOSAR CONFIDENTIAL —

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

**Tags:** atp.Status=draft

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

**Tags:** xml.attribute=true

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

the IDs is not in practice disputed.

question is built or is used. Therefore it is a

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

*Class* **ImplementationDataType**

C-code.

dynamicArray SizeProfile

isStructWith Optional Element

133 of 166

*Element*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

AUTOSAR toolchain is supposed to trigger data type

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-133-2"></span>**Table A.34: ImplementationDataType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::InstantiationDataDefProps *Note* This is a general class allowing to apply additional SwDataDefProps to particular instantiations of a Data

Block and shall be typed by the same data type as NVRAM Block).

This class overcomes such a restriction if applied properly.

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

type.

DataType.

definitions.

Typically the accessibility and further information like alias names for a particular data is modeled on the level of DataPrototypes (especially VariableDataPrototypes, ParameterDataPrototypes). But due to the recursive structure of the meta-model concerning data types (a composite (data) type consists out of data prototypes) a part of the MCD information is described in the data type (in case of Application

AutosarParameterRef 0..1 aggr This is the particular ParameterDataPrototypes on which

[SwDataDefProps](#page-154-4) 1 aggr These are the particular data definition properties which shall be applied

variableInstance AutosarVariableRef 0..1 aggr This is the particular VariableDataPrototypes on which

<span id="page-133-3"></span>**Table A.35: InstantiationDataDefProps**

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

5

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*,

the swDataDefProps shall be applied.

the swDataDefProps shall be applied.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

This is a strong restriction in the reuse of data typed because the data type should be re-used for different VariableDataPrototypes and ParameterDataPrototypes to guarantee type compatibility on C-implementation level (e.g. data of a Port is stored in PIM or a ParameterDataPrototype used as ROM

*Class* **ImplementationDataType**

*Class* **InstantiationDataDefProps**

Prototype.

*Class InternalBehavior* (abstract)

*[Referrable](#page-145-3)*

modules/clusters.

*Base ARObject*

<span id="page-133-1"></span>parameter Instance

<span id="page-133-0"></span>swDataDef Props

134 of 166

CompositeDataType).

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

ImplementationData TypeElement

subElement (ordered)

4

\* aggr Describes a read only memory object containing

Behavior.

Type.

characteristic value(s) implemented by this Internal

The aggregation of constantMemory is subject to variability with the purpose to support variability in the software component or module implementations. Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=constantValueMapping

\* ref Reference to the ConstanSpecificationMapping to be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The term "static" is used in the meaning of

supportsMultipleInstantiation is FALSE.

this software component.

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

The exclusiveArea is local to the component resp.

The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or BswModule

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

representing measurerment variables implemented by

"non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if

The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described variable. 5

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Stereotypes:** atpSplitable

particular InternalBehavior **Stereotypes:** atpSplitable

[DataTypeMappingSet](#page-126-1) \* ref Reference to the DataTypeMapping to be applied for the

module.

Entities.

exclusiveArea ExclusiveArea \* aggr This specifies an ExclusiveArea for this InternalBehavior.

staticMemory [VariableDataPrototype](#page-165-1) \* aggr Describes a read and writeable static memory object

5

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described constant. The characteristic value(s) might be shared between SwComponentPrototypes of the same SwComponent

*Class InternalBehavior* (abstract)

constant Memory

constantValue Mapping

<span id="page-134-0"></span>dataType Mapping

exclusiveArea NestingOrder

135 of 166

*Subclasses* BswInternalBehavior, [SwcInternalBehavior](#page-159-2)

ConstantSpecification MappingSet

ExclusiveAreaNesting

Order

[ParameterData](#page-140-2) [Prototype](#page-140-2)

*Attribute Type Mul. Kind Note*

4 The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

an array of data. The attribute determines the size of the

Map. This allows to trace back to the original specification of the generated data instance. This link shall be added by the RTE generator mainly for documentation purposes.

• The McDataInstance may represent an array or struct in which only the subElements correspond

• The McDataInstance may represent a task local buffer for rapid prototyping access which is different from the "main instance" used for

description of calibration data structures published by the RTE generator. This is used to support emulation methods inside the ECU, it is not required for A2L

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

array in terms of number of elements.

DISPLAY\_IDENTIFIER attribute.

The reference is optional because

to FlatMap entries.

measurement access.

0..1 aggr Reference to the corresponding data instance in the

generation.

5

— AUTOSAR CONFIDENTIAL —

component's implementations.

vh.latestBindingTime=preCompileTime

4

<span id="page-135-0"></span>**Table A.36: InternalBehavior**

• Its shortName is copied from the ECU Flat map (if applicable) and will be used as identifier and

• The symbol is the one used in the programming language. It will be used to find out the actual memory address by the final generation tool with the help of linker generated information. It is assumed that in the M1 model this part and all the aggregated and referred elements (with the exception of the Flat Map and the references from ImplementationElementInParameterInstanceRef and McAccessDetails) are completely generated from "upstream" information. This means, that even if an element like e.g. a CompuMethod is only used via reference here, it will be copied into the M1 artifact

• The category is copied from the corresponding data type (ApplicationDataType if defined,

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

calibration of this data instance. The most important attributes are:

for display by the MC system.

*Base ARObject*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3) Attribute Type Mul. Kind Note*

> ImplementationElement InParameterInstance

Ref

*Note* Describes the specific properties of one data instance in order to support measurement and/or

otherwise ImplementationDataType) as far as applicable.

which holds the complete McSupportData for a given Implementation.

arraySize PositiveInteger 0..1 attr The existence of this attribute turns the data instance into

displayIdentifier McdIdentifier 0..1 attr An optional attribute to be used to set the ASAM ASAP2

flatMapEntry [FlatInstanceDescriptor](#page-129-0) 0..1 ref Reference to the corresponding entry in the ECU Flat

*Class InternalBehavior* (abstract)

*Class* **McDataInstance**

instanceIn Memory

4

role Identifier 0..1 attr An optional attribute to be used for additional information

rptImplPolicy RptImplPolicy 0..1 aggr Describes the implemented code preparation for rapid

symbol SymbolString 0..1 attr This String is used to determine the memory address

**Table A.37: McDataInstance**

— AUTOSAR CONFIDENTIAL —

McDataAccessDetails 0..1 aggr Refers to "upstream" information on how the RTE uses

[SwDataDefProps](#page-154-4) 0..1 aggr These are the generated properties resulting from

this data instance.

Use Case: Rapid Prototyping

This supports the indication of related McDataElement implementing the of "RP global buffer", "RP global measurement buffer", "RP enabler flag".

decisions taken by the RTE generator for the actually implemented data instance. Only those properties are relevant here, which are needed for the measurement

on the role of this data instance, for example in the

"struct" which is given by the source element. This information will be used by the final generator to set up

**Tags:** vh.latestBindingTime=preCompileTime

prototyping at data accesses for a hook based bypassing.

during final generation of the MC configuration data (e.g. "A2L" file) . It shall be the name of the element in the programming language such that it can be identified in

In case the McDataInstance is part of composite data in the programming language, the symbol String may include parts denoting the element context, unless the context is given by the symbol attribute of an enclosing McDataInstance. This means in particular for the C language that the "." character shall be used as a separator between the name of a "struct" variable the

The symbol can differ from the shortName in case of

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

It is an optional attribute since it may be missing in case the instance represents an element (e.g. a single array element) which has no name in the linker map.

\* aggr An assignment between McDataInstances.

and calibration system.

0..1 aggr Describes the implemented accessibility of data and modes by the rapid prototyping tooling.

context of rapid prototyping.

the correct addressing scheme. **Stereotypes:** atpVariation

linker generated information.

name of one of its elements.

generated C data declarations.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=symbol

[McDataInstance](#page-135-0) \* aggr This relation indicates, that the target element is part of a

*Class* **McDataInstance**

RoleBasedMcData Assignment

RptSwPrototyping

Access

mcDataAccess Details

mcData Assignment

resulting Properties

resultingRptSw Prototyping Access

subElement (ordered)

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

alignment postfix.

MemorySection.

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Enumeration* **MemorySectionType**

*Literal Description*

*Literal Description*

addrMethodShort

addrMethodShort NameAndAlignment

138 of 166

<span id="page-137-1"></span>Name

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

default value if the attribute does not exist.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-137-2"></span>**Tags:** atp.EnumerationValue=2 calprm To be used for calibratable constants of ECU-functions. **Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=5

**Tags:** atp.EnumerationValue=6

**Tags:** atp.EnumerationValue=7

sectionInitializationPolicy. **Tags:** atp.EnumerationValue=9

<span id="page-137-5"></span>const To be used for global or static constants.

<span id="page-137-6"></span>The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod. This is the

<span id="page-137-3"></span>The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod and a variable

Thereby the alignment postfix needs to be consistent with the alignment attribute of the related

<span id="page-137-7"></span>**Table A.38: MemoryAllocationKeywordPolicyType**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a common memory

calibrationVariables This memory section is reserved for "virtual variables" that are computed by an MCD system during a

class by the means of the AUTOSAR Memory Mapping.

measurement session but do not exist in the ECU memory.

<span id="page-137-4"></span>code To be used for mapping code to application block, boot block, external flash etc.

time "virtual parameters" are allocated in the ECU memory.

parameters) during an offline-calibration session.

configData Constants with attributes that show that they reside in one segment for module configuration.

excludeFromFlash This memory section is reserved for "virtual parameters" that are taken for computing the values of

<span id="page-137-0"></span>var To be used for global or static variables. The expected initialization is specified with the attribute

**Table A.39: MemorySectionType**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent

generating the source code representation of this Mode

mode is active before any mode switches occurred.

**Tags:** vh.latestBindingTime=blueprintDerivationTime

mode user side (e.g. terminated mode user).

0..1 attr This allows for specifying whether or not the enclosing

ModeDeclarationGroupPrototype can be measured at

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

expected by the mode manager in case of errors on the

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode manager).

<span id="page-138-0"></span>the RTE generator for programmatically representing a value used for the transition between two statuses.

*Class* **ModeDeclaration**

*[Referrable](#page-145-3)*

*Class* **ModeDeclarationGroup**

mode Declaration

modeManager ErrorBehavior

modeUserError Behavior

onTransition Value

<span id="page-138-1"></span>swCalibration Access

139 of 166

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Attribute Type Mul. Kind Note*

*Class* **ModeDeclarationGroupPrototype**

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Attribute Type Mul. Kind Note*

[SwCalibrationAccess](#page-152-4)

[Enum](#page-152-4)

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.ManifestKind=ExecutionManifest,MachineManifest atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mul. Kind Note*

<span id="page-138-5"></span>**Tags:** atp.ManifestKind=ExecutionManifest,MachineManifest

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model.

<span id="page-138-2"></span>**Table A.40: ModeDeclaration**

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3)*

<span id="page-138-3"></span>initialMode [ModeDeclaration](#page-138-5) 1 ref The initial mode of the ModeDeclarationGroup. This

modeTransition ModeTransition \* aggr This represents the avaliable ModeTransitions of the

**Table A.41: ModeDeclarationGroup**

5

— AUTOSAR CONFIDENTIAL —

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

**Tags:** atp.ManifestKind=ExecutionManifest,MachineManifest *Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

Declaration.

<span id="page-138-4"></span>[ModeDeclaration](#page-138-5) 1..\* aggr The ModeDeclarations collected in this ModeDeclaration Group.

ModeErrorBehavior 0..1 aggr This represents the ability to define the error behavior

ModeErrorBehavior 0..1 aggr This represents the definition of the error behavior

PositiveInteger 0..1 attr The value of this attribute shall be taken into account by

run-time.

**Stereotypes:** atpVariation

ModeDeclarationGroup

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*,

<span id="page-138-6"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

4

<span id="page-139-5"></span>type [ModeDeclarationGroup](#page-138-2) 1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

<span id="page-139-3"></span>**Table A.42: ModeDeclarationGroupPrototype**

*Note* A mode switch interface declares a ModeDeclarationGroupPrototype to be sent and received.

*Note* A numerical ValueSpecification which is intended to be assigned to a Primitive data element. Note that the numerical value is a variant, it can be computed by a formula.

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-143-1)*, *[Referrable](#page-145-3)*

<span id="page-139-6"></span>**Table A.43: ModeSwitchInterface**

<span id="page-139-0"></span>**Table A.44: NumericalValueSpecification**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-131-2)*,

[PortInterface](#page-143-1) 1 tref The interface that this port provides.

**Table A.45: PPortPrototype**

— AUTOSAR CONFIDENTIAL —

Group) supported by a component

1 aggr The ModeDeclarationGroupPrototype of this mode

**Stereotypes:** atpVariation

**Stereotypes:** isOfType

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

interface.

**Stereotypes:** isOfType

*Class* **ModeDeclarationGroupPrototype**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Attribute Type Mul. Kind Note*

*Note* Component port providing a certain port interface.

*Attribute Type Mul. Kind Note*

<span id="page-139-1"></span>value Numerical 1 attr This is the value itself.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-143-0)*, *[Referrable](#page-145-3)*

**Tags:** atp.recommendedPackage=PortInterfaces

*Class* **ModeSwitchInterface**

<span id="page-139-4"></span>modeGroup [ModeDeclarationGroup](#page-138-0) [Prototype](#page-138-0)

*Class* **NumericalValueSpecification**

*Base ARObject*, *[ValueSpecification](#page-165-0)*

*Class* **PPortPrototype**

<span id="page-139-2"></span>provided Interface

properties, mainly input values and common axis.

*Class* **ParameterAccess**

accessed Parameter

<span id="page-140-5"></span>swDataDef Props

<span id="page-140-6"></span>Prototype.

*Class* **ParameterDataPrototype**

*Class* **ParameterInterface**

<span id="page-140-4"></span>parameter [ParameterData](#page-140-2)

[Prototype](#page-140-2)

*Class* **ParameterProvideComSpec**

*Base ARObject*, *PPortComSpec*

[Prototype](#page-140-2)

parameter [ParameterData](#page-140-2)

141 of 166

*Referrable*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

<span id="page-140-0"></span>between parameter components and software components.

*MultilanguageReferrable*, *[Referrable](#page-145-3) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base ARObject*, *AbstractAccessPoint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-131-2)*,

*Note* The presence of a ParameterAccess implies that a RunnableEntity needs access to a ParameterData

AutosarParameterRef 1 aggr Refernce to the accessed calibration parameter.

[SwDataDefProps](#page-154-4) 0..1 aggr This allows denote instance and access specific

<span id="page-140-2"></span>**Table A.46: ParameterAccess**

*Note* A parameter element used for parameter interface and internal behavior, supporting signal like parameter

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-121-3)*, *[DataPrototype](#page-125-0)*, *[Identifiable](#page-131-2)*, *Multilanguage*

initValue [ValueSpecification](#page-165-0) 0..1 aggr Specifies initial value(s) of the ParameterDataPrototype **Table A.47: ParameterDataPrototype**

*Note* A parameter interface declares a number of parameter and characteristic values to be exchanged

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-140-3"></span>**Table A.48: ParameterInterface**

*Note* "Communication" specification that applies to parameters on the provided side of a connection.

<span id="page-140-1"></span>initValue [ValueSpecification](#page-165-0) 0..1 aggr The initial value applicable for the corresponding

**Table A.49: ParameterProvideComSpec**

— AUTOSAR CONFIDENTIAL —

*DataInterface*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-143-1)*, *[Referrable](#page-145-3)*

1..\* aggr The ParameterDataPrototype of this ParameterInterface.

ParameterDataPrototype.

ComSpec applies.

1 ref The ParameterDataPrototype to which the Parameter

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

and characteristic value communication patterns and parameter and characteristic value definition.

*Class* **ParameterSwComponentType**

constant Mapping

dataType Mapping

instantiation DataDefProps

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mul. Kind Note*

ConstantSpecification MappingSet

[InstantiationDataDef](#page-133-2)

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mul. Kind Note*

InternalConstrs) a reference to a Unit.

[Props](#page-133-2)

*Class* **PhysConstrs**

*Base ARObject*

142 of 166

**Tags:** atp.recommendedPackage=SwComponentTypes

*Note* The ParameterSwComponentType defines parameters and characteristic values accessible via provided Ports. The provided values are the same for all connected SwComponentPrototypes

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-141-2"></span>**Table A.50: ParameterSwComponentType**

*Note* This meta-class represents the ability to express physical constraints. Therefore it has (in opposite to

<span id="page-141-1"></span>lowerLimit Limit 0..1 attr This specifies the lower limit of the constraint.

maxDiff Numerical 0..1 attr Maximum difference that is permitted between two

maxGradient Numerical 0..1 attr This element specifies the maximum slope that may be

monotony MonotonyEnum 0..1 attr This specifies the monotony constraints on the data

5

— AUTOSAR CONFIDENTIAL —

*[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3)*, *[SwComponentType](#page-154-0)*

[DataTypeMappingSet](#page-126-1) \* ref Reference to the DataTypeMapping to be applied for the

<span id="page-141-0"></span>\* ref Reference to the ConstanSpecificationMapping to be

**Tags:** atp.Splitkey=constantMapping

particular ParameterSwComponentType

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

instantiations can be modified.

existence of PortPrototypes **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

used in curves and maps. **Tags:** xml.sequenceOffset=50

xml.sequenceOffset=20

applied for the particular ParameterSwComponentType

SwComponentType some data def properties of individual

The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

consecutive values if the constraint is applied to an axis.

object. Note that this applies only to curves and maps.

4

unit [Unit](#page-164-0) 0..1 ref This is the unit to which the physical constraints relate to.

<span id="page-142-0"></span>**Table A.51: PhysConstrs**

conversion between units is related to the definition of the physical dimension.

*Base [ARElement](#page-115-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *Packageable*

<span id="page-142-2"></span>lengthExp Numerical 0..1 attr The exponent of the physical dimension "length".

<span id="page-142-4"></span>massExp Numerical 0..1 attr The exponent of the physical dimension "mass".

temperatureExp Numerical 0..1 attr The exponent of the physical dimension "temperature".

**Table A.52: PhysicalDimension**

— AUTOSAR CONFIDENTIAL —

<span id="page-142-7"></span>timeExp Numerical 0..1 attr The exponent of the physical dimension "time".

<span id="page-142-1"></span>currentExp Numerical 0..1 attr This attribute represents the exponent of the physical

If the physical dimension of two units is identical, then a conversion between them is possible. The

Note that the equivalence of the exponents does not per se define the convertibility. For example Energy

Please note further the value of an exponent does not necessarily have to be an integer number. It is also possible that the value yields a rational number, e.g. to compute the square root of a given physical quantity. In this case the exponent value would be a rational number where the numerator value is 1 and

<span id="page-142-3"></span>Numerical 0..1 attr The exponent of the physical dimension "luminous intensity".

<span id="page-142-6"></span>Numerical 0..1 attr The exponent of the physical dimension "quantity of substance".

<span id="page-142-8"></span>upperLimit Limit 0..1 attr This specifies the upper limit of the constraint.

ScaleConstr \* aggr This is one particular scale which contributes to the data constraints.

> **Tags:** xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=40 xml.typeElement=false xml.typeWrapperElement=false

**Tags:** xml.sequenceOffset=80

**Stereotypes:** atpVariation

dimension "electric current". **Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=40

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

xml.sequenceOffset=30

In particular, it is the physical unit of the specified limits.

**Tags:** vh.latestBindingTime=preCompileTime

*Class* **PhysConstrs**

*Class* **PhysicalDimension** *Package* M2::MSR::AsamHdo::Units

*Note* This class represents a physical dimension.

the denominator value is 2.

*Attribute Type Mul. Kind Note*

*Element*, *[Referrable](#page-145-3)*

and Torque share the same exponents (Nm).

**Tags:** atp.recommendedPackage=PhysicalDimensions

scaleConstr (ordered)

luminous IntensityExp

<span id="page-142-5"></span>molarAmount Exp

<span id="page-143-1"></span>*Class PortInterface* (abstract)

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

144 of 166

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Subclasses* ClientServerInterface, *DataInterface*, [ModeSwitchInterface,](#page-139-3) TriggerInterface

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3)*

isService Boolean 1 attr This flag is set if the PortInterface is to be used for

serviceKind ServiceProviderEnum 0..1 attr This attribute provides further details about the nature of

<span id="page-143-0"></span>**Table A.53: PortInterface**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

**Table A.54: PortPrototype**

— AUTOSAR CONFIDENTIAL —

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

communication between an

Otherwise the flag is not set.

client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

the applied service.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

• ServiceSwComponentType • EcuAbstractionSwComponentType and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU.

*Class* **RPortPrototype**

*Class RTEEvent* (abstract)

*Primitive* **Ref**

145 of 166

<span id="page-144-2"></span>required Interface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-144-1"></span>*MultilanguageReferrable*, *[PortPrototype](#page-143-0)*, *[Referrable](#page-145-3)*

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-131-2)*,

<span id="page-144-3"></span>**Table A.55: RPortPrototype**

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

*Subclasses* AsynchronousServerCallReturnsEvent, BackgroundEvent, DataReceiveErrorEvent, DataReceivedEvent,

<span id="page-144-0"></span>startOnEvent [RunnableEntity](#page-146-0) 0..1 ref RunnableEntity starts when the corresponding RTEEvent

**Table A.56: RTEEvent**

DataSendCompletedEvent, DataWriteCompletedEvent, ExternalTriggerOccurredEvent, InitEvent, InternalTriggerOccurredEvent, ModeSwitchedAckEvent, OperationInvokedEvent, SwcModeManagerError

occurs.

reference.

blueprint.

**Tags:** xml.attribute=true

**Tags:** atp.Status=draft xml.attribute=true

value shall be defined when deriving objects from the

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

Event, SwcModeSwitchEvent, [TimingEvent,](#page-163-1) TransformerHardErrorEvent

disabledMode [ModeDeclaration](#page-138-5) \* iref Reference to the Modes that disable the Event.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* This primitive denotes a name based reference. For detailed syntax see the xsd.pattern. • first slash (relative or absolute reference) [optional]

• a sequence of slashes and Identifiers [optional]

This primitive is used by the meta-model tools to create the references.

xml.xsd.pattern=/?[a-zA-Z][a-zA-Z0-9\_]{0,127}(/[a-zA-Z][a-zA-Z0-9\_]{0,127})\*

base Identifier 0..1 attr This attribute reflects the base to be used for this

blueprintValue String 0..1 attr This represents a description that documents how the

5

— AUTOSAR CONFIDENTIAL —

[PortInterface](#page-143-1) 1 tref The interface that this port requires, i.e. the port depends

**Stereotypes:** isOfType

**Stereotypes:** atpSplitable

GroupPrototype, targetModeDeclaration

**Tags:** atp.Splitkey=contextPort, contextModeDeclaration

on another port providing the specified interface.

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

*Note* Abstract base class for all RTE-related events

*Attribute Type Mul. Kind Note*

• Identifier [required]

**Tags:** xml.xsd.customType=REF

*Attribute Datatype Mul. Kind Note*

xml.xsd.type=string

*Referrable*, *[Referrable](#page-145-3)*

elements in an array. This is in particular required if arrays are used to implement particular data objects.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Tags:** xml.enforceMinMultiplicity=true

composed of several shortNameFragments.

\* ref Used CalibrationParameterValueSet for instance specific initialization of calibration parameters.

**Tags:** atp.Splitkey=calibrationParameterValueSet

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Stereotypes:** atpSplitable

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

**Tags:** xml.attribute=true

4

<span id="page-145-2"></span>index PositiveInteger 0..1 attr This attribute supports the use case to point on specific

<span id="page-145-3"></span>**Table A.57: Ref**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-145-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

<span id="page-145-1"></span>**Table A.58: Referrable**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

software composition will often contain empty compositions which represent subsystems.

5

— AUTOSAR CONFIDENTIAL —

given System. According to the use case of the System, this may for example be the a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with

Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, TimeSyncServerConfiguration,

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Primitive* **Ref**

*Class Referrable* (abstract)

TpConnectionIdent

*Class* **RootSwCompositionPrototype**

*Package* M2::AUTOSARTemplates::SystemTemplate

only atomic SWCs.

interconnected using SwConnectorPrototypes.

*Attribute Type Mul. Kind Note*

CalibrationParameter

ValueSet

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

*Base ARObject*

shortName Fragment

calibration ParameterValue

146 of 166

Set

4

<span id="page-146-0"></span>**Table A.59: RootSwCompositionPrototype**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *[Identifiable](#page-131-2)*, *Multilanguage*

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

attribute is set to "false".

Boolean 1 attr If the value of this attribute is set to "true" the enclosing

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

5

— AUTOSAR CONFIDENTIAL —

PortPrototype.

PortPrototype.

CompositionPrototype. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=flatMap

**Stereotypes:** isOfType

1 tref We assume that there is exactly one top-level composition

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this form of concurrency. Note that the default value of this

of a sender-receiver PortPrototype or nv data of a nv data

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

5

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

an argument in the function signature.

that includes all Component instances of the system

flatMap [FlatMap](#page-130-0) 0..1 ref The FlatMap used in the scope of this RootSw

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Class* **RootSwCompositionPrototype**

[CompositionSw](#page-121-0) [ComponentType](#page-121-0)

*Referrable*, *[Referrable](#page-145-3)*

AsynchronousServer CallResultPoint

RunnableEntity Argument

*Attribute Type Mul. Kind Note*

*Class* **RunnableEntity**

software Composition

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

<span id="page-146-1"></span>dataRead Access

dataReceive PointBy Argument

4 The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of

The aggregation of dataReceivePointByValue is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

**Tags:** atp.Splitkey=externalTriggeringPoint, variation

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

of data receive points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

4

dataSendPoint VariableAccess \* aggr RunnableEntity has explicit write access to dataElement

implementation.

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

the return value.

PortPrototype.

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

5

— AUTOSAR CONFIDENTIAL —

Point.shortLabel

PortPrototype.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Class* **RunnableEntity**

dataReceive PointByValue

<span id="page-147-0"></span>dataWrite Access

external TriggeringPoint

variability with the purpose to support the variant existence of internal triggering points in the

The aggregation of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

The aggregation of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

access points in the implementation. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=modeAccessPoint, variation

vh.latestBindingTime=preCompileTime

switch points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

4

ModeAccessPoint \* aggr The runnable has a mode access point.

ModeSwitchPoint \* aggr The runnable has a mode switch point.

[ParameterAccess](#page-140-6) \* aggr The presence of a ParameterAccess implies that a

VariableAccess \* aggr The presence of a readLocalVariable implies that a

5

— AUTOSAR CONFIDENTIAL —

Prototype.

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

implementation.

Point.shortLabel

*Class* **RunnableEntity**

internal TriggeringPoint

modeAccess Point

modeSwitch Point

<span id="page-148-0"></span>parameter Access

readLocal Variable

The aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 attr Enumeration to specify the name pattern of the Memory

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Allocation Keyword.

server call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

4

<span id="page-149-4"></span>symbol CIdentifier 1 attr The symbol describing this RunnableEntity's entry point.

<span id="page-149-0"></span>**Table A.60: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-165-1) 1..\* aggr The data elements of this SenderReceiverInterface.

<span id="page-149-2"></span>**Table A.61: SenderReceiverInterface**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

These objects could actually live in different modules or components.

**Tags:** atp.recommendedPackage=SwAddrMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

*DataInterface*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-143-1)*, *[Referrable](#page-145-3)*

<span id="page-149-1"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint.

*Class* **RunnableEntity**

*Class* **SenderReceiverInterface**

*Class* **SwAddrMethod**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::DataDictionary::AuxillaryObjects

<span id="page-149-3"></span>[MemoryAllocation](#page-137-6) [KeywordPolicyType](#page-137-6)

**Tags:** atp.recommendedPackage=PortInterfaces

writtenLocal Variable

invalidation Policy

memory Allocation KeywordPolicy

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

associated with this addresssing method.

0..1 ref This is the datatype of the calibration parameter providing

base point index.

Index. **Tags:** xml.sequenceOffset=20

parameter provides the values for the group axis. The index satisfies the following convention:

> • 0 = value axis. in this case, the interpolation result of the referenced parameter is used as a

• The index should only be specified if the parameter under swCalprm contains more than one axis. It is standard practice for the axis index of parameters with more than one axis, to be set to 1, if data has not been assigned to swAxis

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the shared axis.

ModeSet.

mapped.

4

<span id="page-150-2"></span>option Identifier \* attr This attribute introduces the ability to specify further

<span id="page-150-0"></span>sectionType [MemorySectionType](#page-137-7) 0..1 attr Defines the type of memory sections which can be

*Note* An SwAxisGrouped is an axis which is shared between multiple calibration parameters.

swAxisIndex AxisIndexType 0..1 attr Describes which axis of the referenced calibration

5

— AUTOSAR CONFIDENTIAL —

<span id="page-150-4"></span>**Table A.62: SwAddrMethod**

*Class* **SwAddrMethod**

*Class* **SwAxisGrouped**

<span id="page-150-3"></span>sharedAxisType [ApplicationPrimitive](#page-118-1) [DataType](#page-118-1)

*Package* M2::MSR::DataDictionary::Axis

*Base ARObject*, *SwCalprmAxisTypeProps*

*Attribute Type Mul. Kind Note*

SectionInitialization PolicyType

<span id="page-150-1"></span>section Initialization Policy

serves as the input axis. In AUTOSAR, the type of the referenced Calibration parameter shall be compatible to

is used in early stages if the particular input-value is not

allows to define e.g. a type of curve, where the input

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

specify more than one variable. Here the following is

• The variable with the highest priority shall be given first. It is used in the generation of the code and is also displayed first in the application

• All variables referenced shall be of the same physical nature. This is usually detected in that 5

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the type specified by sharedAxisType.

**Tags:** xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

4

<span id="page-151-3"></span>**Table A.63: SwAxisGrouped**

*Note* This meta-class describes an axis integrated into a parameter (field etc.). The integration makes this

compuMethod [CompuMethod](#page-122-0) 0..1 ref This is the compuMethod which is expected for the axis. It

swAxisGeneric SwAxisGeneric 0..1 aggr this specifies the properties of a generic axis if applicable.

dataConstr [DataConstr](#page-124-2) 0..1 ref Refers to constraints, e.g. for plausibility checks.

conceived as an independent parameter (see class SwAxisGrouped).

individual to each parameter. The so-called grouped axis represents the counterpart to this. It is

yet available.

Integer 1 attr Maximum number of base points contained in the axis of a map or curve.

Integer 1 attr Minimum number of base points contained in the axis of a map or curve.

SwVariableRefProxy \* aggr Refers to input variables of the axis. It is possible to

valid:

5

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=90

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

xml.sequenceOffset=70

system.

xml.sequenceOffset=60

0..1 ref This is the datatype of the input value for the axis. This

value is finalized at the access point.

<span id="page-151-1"></span>swCalprmRef SwCalprmRefProxy 1 aggr This property specifes the calibration parameter which

*Class* **SwAxisGrouped**

*Class* **SwAxisIndividual**

<span id="page-151-0"></span>inputVariable Type

<span id="page-151-4"></span>swMaxAxis Points

<span id="page-151-5"></span>swMinAxis Points

<span id="page-151-2"></span>swVariable Ref (ordered)

152 of 166

*Package* M2::MSR::DataDictionary::Axis

*Base ARObject*, *SwCalprmAxisTypeProps*

[ApplicationPrimitive](#page-118-1)

[DataType](#page-118-1)

*Attribute Type Mul. Kind Note*

4 the conversion formulae affected refer back to

• This multiple referencing allows a base point distribution for more than one input variable to be used. One example of this are the temperature curves which can depend both on the induction air temperature and the engine temperature. These variables can be displayed simultaneously by MCD systems (adjustment systems), enabling operating points

axis. It is provided to support the case that the particular

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

In AUTOSAR this ensured by the constraint, that the referenced input variables shall use a type compatible to

the same SI-units.

"inputVariableType".

to be shown in the curves. **Tags:** xml.roleElement=false xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

input variable is not yet known. **Tags:** xml.sequenceOffset=40

4

unit [Unit](#page-164-0) 0..1 ref This represents the physical unit of the input value of the

<span id="page-152-3"></span>**Table A.64: SwAxisIndividual**

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-131-2)*,

<span id="page-152-4"></span>**Table A.65: SwBaseType**

**Table A.66: SwCalibrationAccessEnum**

— AUTOSAR CONFIDENTIAL —

*Class* **SwAxisIndividual**

*Class* **SwBaseType**

*Package* M2::MSR::AsamHdo::BaseTypes

*Enumeration* **SwCalibrationAccessEnum**

*Literal Description*

153 of 166

*Note* This meta-class represents a base type used within ECU software. **Tags:** atp.recommendedPackage=BaseTypes

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::MSR::DataDictionary::DataDefProperties

<span id="page-152-0"></span>**Tags:** atp.EnumerationValue=0 readOnly The element will only appear as read-only in an ASAP file. **Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3)*

*Note* Determines the access rights to a data object w.r.t. measurement and calibration.

<span id="page-152-2"></span>readWrite The element will appear in the ASAP file with both read and write access.

<span id="page-152-1"></span>notAccessible The element will not be accessible via MCD tools, i.e. will not appear in the ASAP file.

<span id="page-153-3"></span>0..1 attr This property specifies the category of a particular axis. **Tags:** xml.sequenceOffset=30

not applicable for ApplicationDataTypes. The value shall

displayed e.g. in documents or in measurement and

For example in a curve this is usually "1". In a map this is

*Class* **SwCalprmAxis**

<span id="page-153-4"></span>category CalprmAxisCategory Enum

*Base ARObject*

swCalibration Access

swCalprmAxis TypeProps

*Package* M2::MSR::DataDictionary::CalibrationParameter

*Attribute Type Mul. Kind Note*

[SwCalibrationAccess](#page-152-4)

SwCalprmAxisType

*Package* M2::MSR::DataDictionary::CalibrationParameter

*Attribute Type Mul. Kind Note*

<span id="page-153-1"></span>used adaptively).

[Enum](#page-152-4)

<span id="page-153-2"></span>Props

*Class* **SwCalprmAxisSet**

*Base ARObject*

154 of 166

*Note* This element specifies an individual input parameter axis (abscissa).

baseType [SwBaseType](#page-152-3) 0..1 ref The SwBaseType to be used for the axis. Note that this is

displayFormat DisplayFormatString 0..1 attr This property specifies how the axis values shall be

<span id="page-153-0"></span>swAxisIndex AxisIndexType 0..1 attr This attribute specifies which axis is specified by the

<span id="page-153-5"></span>**Table A.67: SwCalprmAxis**

*Note* This element specifies the input parameter axes (abscissas) of parameters (and variables, if these are

**Table A.68: SwCalprmAxisSet**

— AUTOSAR CONFIDENTIAL —

swCalprmAxis [SwCalprmAxis](#page-153-3) \* aggr One axis belonging to this SwCalprmAxisSet

be ignored.

calibration tools.

"1" or "2".

**Tags:** atp.Status=removed xml.sequenceOffset=110

**Tags:** xml.sequenceOffset=100

**Tags:** xml.sequenceOffset=20

**Tags:** xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0..1 attr Describes the applicability of parameters and variables. **Tags:** xml.sequenceOffset=90

1 aggr specific properties depending on the type of the axis. **Tags:** xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=40 xml.typeElement=true xml.typeWrapperElement=false

containing SwCalprmAxis.

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

SwComponent Documentation

*Class* «atpVariation» **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

consistency Needs

swComponent Documentation

155 of 166

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

<span id="page-154-3"></span>type [SwComponentType](#page-154-0) 1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *[Referrable](#page-145-3)*

<span id="page-154-1"></span><span id="page-154-0"></span>**Table A.69: SwComponentPrototype**

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3) Subclasses [AtomicSwComponentType](#page-120-3)*, [CompositionSwComponentType,](#page-121-0) [ParameterSwComponentType](#page-141-0)

<span id="page-154-2"></span>port [PortPrototype](#page-143-0) \* aggr The PortPrototypes through which this SwComponent

unitGroup [UnitGroup](#page-164-6) \* ref This allows for the specification of which UnitGroups are

**Table A.70: SwComponentType**

<span id="page-154-4"></span>5

— AUTOSAR CONFIDENTIAL —

portGroup PortGroup \* aggr A port group being part of this component.

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Stereotypes:** isOfType

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=swComponentDocumentation,

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

relevant in the context of referencing SwComponentType.

Type can communicate.

**Stereotypes:** atpVariation

variationPoint.shortLabel

xml.sequenceOffset=-10

PortPrototypes.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

*Note* Role of a software component within a composition.

*Attribute Type Mul. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mul. Kind Note*

4

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType [SwBaseType](#page-152-3) 0..1 ref Base type associated with the containing data object.

<span id="page-155-1"></span>compuMethod [CompuMethod](#page-122-0) 0..1 ref Computation method associated with the semantics of

<span id="page-155-2"></span>displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

— AUTOSAR CONFIDENTIAL —

<span id="page-155-0"></span>dataConstr [DataConstr](#page-124-2) 0..1 ref Data constraint for this data object.

be put into one string.

**Tags:** xml.sequenceOffset=235

**Tags:** xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

e.g. in documents or in a measurement and calibration

this data object.

system.

...) related to the current data object.

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

**Tags:** vh.latestBindingTime=codeGenerationTime

*Class* «atpVariation» **SwDataDefProps**

implementing limitations.

TypeQualifier

invalidValue

*Attribute Type Mul. Kind Note*

DisplayPresentation

Enum

*Base ARObject*

additionalNative TypeQualifier

display Presentation

156 of 166

SwDataDefProps covers various aspects:

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=170 xml.typeElement=false

**Tags:** xml.sequenceOffset=200

0..1 attr Specifies the read or write access by MCD tools for this

refer to a base type directly

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

added to or subtracted from the value of a DataPrototype

DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memory AllocationKeywordPolicy of the referenced SwAddr

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

4

invalidValue [ValueSpecification](#page-165-0) 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

<span id="page-156-1"></span>swAddrMethod [SwAddrMethod](#page-149-2) 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended alignment of the

element.

section itself.

Method.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

[SwCalprmAxisSet](#page-153-5) 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process.

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

5

— AUTOSAR CONFIDENTIAL —

MCD system).

*Class* «atpVariation» **SwDataDefProps**

DataType

AbstractImplementation

implementation DataType

swBit

<span id="page-156-2"></span>Set

Representation

<span id="page-156-0"></span>swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

157 of 166

[SwCalibrationAccess](#page-152-4)

[Enum](#page-152-4)

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** xml.sequenceOffset=220 xml.typeElement=false

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

have a swDataDependency . **Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

another data object.

swIntendedResolution.

4

objects.

<span id="page-157-0"></span>Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

5

— AUTOSAR CONFIDENTIAL —

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy [SwImplPolicyEnum](#page-158-3) 0..1 attr Implementation policy for this data object.

*Class* «atpVariation» **SwDataDefProps**

swIntended Resolution

swInterpolation Method

swPointerTarget

Props

<span id="page-157-1"></span>swRecord Layout

swRefresh Timing

4

Numerical 0..1 attr This represents the size of a Value Block

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

Numerical \* attr This attribute is used to specify the dimensions of a value

on.

<span id="page-158-0"></span>unit [Unit](#page-164-0) 0..1 ref Physical unit associated with the semantics of this data

<span id="page-158-3"></span>**Table A.71: SwDataDefProps**

const forced implementation such that the running software within the ECU shall not modify it. For example

fixed This data element is fixed. In particular this indicates, that it might also be implemented e.g. as in

measurementPoint The data element is created for measurement purposes only. The data element is never read directly

this unconnection is guaranteed for measurementPoint data elements.

queued The content of the data element is queued and the data element has 'event' semantics, i.e. data

The queuing is intended to be implemented by RTE Generator.

<span id="page-158-1"></span>standard This is applicable for all kinds of data elements. For variable data prototypes the 'last is best'

semantics applies. For parameter there is no specific implementation directive.

**Table A.72: SwImplPolicyEnum**

— AUTOSAR CONFIDENTIAL —

implemented with the "const" modifier in C. This can be applied for parameters (not for those in

within the ECU software. In contrast to a "standard" data element in an unconnected provide port is,

elements are stored in a queue and all data elements are processed in 'first in first out' order.

*Note* Specifies the implementation strategy with respect to consistency mechanisms of variables.

NVRAM) as well as argument data prototypes.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

This value is not applicable for parameters.

place data, (#DEFINE). **Tags:** atp.EnumerationValue=1 **Tags:** vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Class* «atpVariation» **SwDataDefProps**

[ApplicationPrimitive](#page-118-1)

*Package* M2::MSR::DataDictionary::DataDefProperties

[DataType](#page-118-1)

*Enumeration* **SwImplPolicyEnum**

*Literal Description*

swValueBlock Size

swValueBlock Size Mult (ordered)

<span id="page-158-2"></span>valueAxisData Type

*Class* **SwcImplementation**

perInstance MemorySize

required RTEVendor

<span id="page-159-1"></span>arTypedPer Instance Memory

160 of 166

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:** atp.recommendedPackage=SwcImplementations

<span id="page-159-0"></span>usage in application software.

*PackageableElement*, *[Referrable](#page-145-3) Attribute Type Mul. Kind Note*

PerInstanceMemory

Size

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents a specialization of the general Implementation meta-class with respect to the

Implementation.

Memory.

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

[VariableDataPrototype](#page-165-1) \* aggr Defines an AUTOSAR typed memory-block that needs to

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

String 0..1 attr Identify a specific RTE vendor. This information is

<span id="page-159-2"></span>**Table A.73: SwcImplementation**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-131-2)*, *[InternalBehavior](#page-133-3)*, *Multilanguage*

5

— AUTOSAR CONFIDENTIAL —

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

for this implementation.

**Stereotypes:** atpVariation

\* aggr Allows a definition of the size of the per-instance memory

**Tags:** vh.latestBindingTime=preCompileTime

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in general not possible.

The aggregation of PerInstanceMemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory objects, in this case PerInstance

*Base [ARElement](#page-115-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-131-2)*, *Implementation*, *MultilanguageReferrable*,

behavior [SwcInternalBehavior](#page-159-2) 1 ref The internal behavior implemented by this

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

When no SwcExclusiveAreaPolicy is specified for an

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy vh.latestBindingTime=preCompileTime

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

1 attr This attribute controls the behavior with respect to

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

communication among runnables of the same

The aggregation of explicitInterRunnableVariable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

stopping and restarting. The corresponding AtomicSw ComponentType may either not support stop and restart, or support only stop, or support both stop and restart.

communication among runnables of the same

The aggregation of implicitInterRunnableVariable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

4

InternalBehavior.

algorithms.

[VariableDataPrototype](#page-165-1) \* aggr Implement state message semantics for establishing

[VariableDataPrototype](#page-165-1) \* aggr Implement state message semantics for establishing

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

5

— AUTOSAR CONFIDENTIAL —

component.

component.

<span id="page-160-1"></span>event [RTEEvent](#page-144-3) \* aggr This is a RTEEvent specified for the particular Swc

*Class* **SwcInternalBehavior**

SwcExclusiveArea

HandleTerminationAnd RestartEnum

IncludedMode DeclarationGroupSet

Policy

exclusiveArea Policy

<span id="page-160-2"></span>explicitInter Runnable Variable

handle TerminationAnd Restart

<span id="page-160-0"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

provided in later development

aggregation is «atpSplitable».

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

from a runnable to the RTE and vice versa.

instantiations can be modified.

InstanceMemory".

Point.shortLabel

software component.

number of memory objects.

number of memory objects.

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

<span id="page-161-0"></span>runnable [RunnableEntity](#page-146-0) \* aggr This is a RunnableEntity specified for the particular Swc

5

— AUTOSAR CONFIDENTIAL —

ports.

Label

InternalBehavior.

particular item.

ServiceNeeds.

SwComponentType some data def properties of individual

The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes and component local memories like "perInstanceParameter" or "arTypedPer

**Tags:** atp.Splitkey=instantiationDataDefProps, variation

The aggregation of PerInstanceMemory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true".

The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of

**Tags:** atp.Splitkey=portAPIOption, variationPoint.short

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be

steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

4

*Class* **SwcInternalBehavior**

[Props](#page-133-2)

<span id="page-161-1"></span>[InstantiationDataDef](#page-133-2)

[ParameterData](#page-140-2) [Prototype](#page-140-2)

SwcService Dependency

instantiation DataDefProps

perInstance Memory

perInstance Parameter

service Dependency

\* aggr Defines parameter(s) or characteristic value(s) shared

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

client-server communication in the System.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Communication and Topology.

Elements can be optional. **Stereotypes:** atpVariation

be referenced from the System Element.

**Tags:** vh.latestBindingTime=postBuild

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

ComponentType

Boolean 1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-162-0"></span>The System description defines five major elements: Topology, Software, Communication, Mapping and

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX description specifying Communication and

ClientIdDefinitionSet \* ref Set of Client Identifiers that are used for inter-ECU

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in ContainerIPdus.

**Table A.74: SwcInternalBehavior**

*Base [ARElement](#page-115-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-145-3)*

RevisionLabelString 0..1 attr Version number of the Ecu Extract.

5

— AUTOSAR CONFIDENTIAL —

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

number of memory objects.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

between SwComponentPrototypes of the same Sw

The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

4

*Class* **SwcInternalBehavior**

[ParameterData](#page-140-2) [Prototype](#page-140-2)

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

clientId DefinitionSet

containerIPdu HeaderByte Order

ecuExtract Version

163 of 166

*Class* **System**

*Package* M2::AUTOSARTemplates::SystemTemplate *Note* The top level element of the System Description.

Mapping Constraints.

**Tags:** atp.recommendedPackage=Systems

*Attribute Type Mul. Kind Note*

Topology.

4

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of SW

PositiveInteger 0..1 attr Length of the partial networking request release

structure.

Chapter \* aggr Possibility to provide additional documentation while

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

systemVersion RevisionLabelString 1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

*Referrable*, *[RTEEvent](#page-144-3)*, *[Referrable](#page-145-3) Attribute Type Mul. Kind Note*

<span id="page-163-1"></span>**Table A.75: System**

*Note* TimingEvent references the RunnableEntity that need to be started in response to the TimingEvent *Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-131-2)*, *Multilanguage*

offset TimeValue 0..1 attr The value makes an assumption about the time offset of

5

— AUTOSAR CONFIDENTIAL —

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

signals, and mapping constraints).

is used for a network-only use-case. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

address space for the routing of messages. **Stereotypes:** atpSplitable; atpVariation

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

components to ECUs, mapping of data elements to

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of System Mapping can be provided by several parties using different names for the SystemMapping.

This element is not required when the System description

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

partial networking request release information vector that

all software components in the System in a hierarchical

This element is not required when the System description

atpVariation: The RootSwCompositionPrototype can vary.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

defining the System. The System documentation can be

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

the first activation of the RunnableEntity triggered by the mapped TimingEvent relative to the periodic activation of the time base of this TimingEvent. Unit: second.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

is defined in bytes as an index starting with 0.

0..1 aggr Aggregation of the root software composition, containing

is used for a network-only use-case.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

composed of several chapters.

xml.sequenceOffset=-10

*Class* **System**

J1939SharedAddress

[RootSwComposition](#page-145-1)

<span id="page-163-0"></span>[Prototype](#page-145-1)

*Class* **TimingEvent**

Cluster

j1939Shared AddressCluster

pncVector Length

rootSoftware Composition

system Documentation

x [{unit}] := y \* [{siUnit}] \* factorSiToUnit [[unit]/{siUnit}] + offsetSiToUnit [{unit}]

y {siUnit} := (x\*{unit} - offsetSiToUnit [{unit}]) / (factorSiToUnit [[unit]/{siUnit}]

documents or in user interfaces of tools.The displayName corresponds to the Unit.Display in an ASAM MCD-2MC

The inverse is used for conversion from units to SI Units.

which the unit belongs to. Note that only values with units of the same physical dimensions might be converted.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

4

**Table A.76: TimingEvent**

*Note* This is a physical measurement unit. All units that might be defined should stem from SI units. In order to

*Base [ARElement](#page-115-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *Packageable*

For the calculation from SI-unit to the defined unit the factor (factorSiToUnit ) and the offset

For the calculation from a unit to SI-unit the reciprocal of the factor (factorSiToUnit ) and the negation of

file.

<span id="page-164-4"></span><span id="page-164-2"></span>[PhysicalDimension](#page-142-0) 0..1 ref This association represents the physical dimension to

In this way, e.g. country-specific unit systems (CATEGORY="COUNTRY") can be defined as well as

In the same way a group of equivalent units, can be defined which are used in different countries, by setting CATEGORY="EQUIV\_UNITS". KmPerHour and MilesPerHour could such be combined to one group named "vehicle\_speed". The unit MeterPerSec would not belong to this group because it is 5

<span id="page-164-3"></span>factorSiToUnit Float 0..1 attr This is the factor for the conversion from SI Units to units.

offsetSiToUnit Float 0..1 attr This is the offset for the conversion from and to siUnits.

**Table A.77: Unit**

*Note* This meta-class represents the ability to specify a logical grouping of units.The category denotes the unit

5

— AUTOSAR CONFIDENTIAL —

<span id="page-164-6"></span>system that the referenced units are associated to.

specific unit systems for certain application domains.

0..1 aggr This specifies how the unit shall be displayed in

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

<span id="page-164-0"></span>convert one unit into another factor and offset are defined.

(offsetSiToUnit ) are applied as follows:

the offset (offsetSiToUnit ) are applied.

**Tags:** atp.recommendedPackage=Units

*Attribute Type Mul. Kind Note*

<span id="page-164-1"></span>*Element*, *[Referrable](#page-145-3)*

displayName SingleLanguageUnit Names

physical Dimension

165 of 166

*Class* **UnitGroup**

*Package* M2::MSR::AsamHdo::Units

attribute shall be greater than zero.

<span id="page-164-5"></span>period TimeValue 1 attr Period of timing event in seconds. The value of this

*Class* **TimingEvent**

*Package* M2::MSR::AsamHdo::Units

*Class* **Unit**

4

*Base [ARElement](#page-115-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-131-2)*, *MultilanguageReferrable*, *Packageable*

unit [Unit](#page-164-0) \* ref This represents one particular unit in the UnitGroup.

*Note* Base class for expressions leading to a value which can be used to initialize a data object.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses AbstractRuleBasedValueSpecification*, ApplicationValueSpecification, *CompositeValueSpecification*,

shortLabel Identifier 0..1 attr This can be used to identify particular value specifications

<span id="page-165-1"></span>**Table A.79: ValueSpecification**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-121-3)*, *[DataPrototype](#page-125-0)*, *[Identifiable](#page-131-2)*, *Multilanguage*

initValue [ValueSpecification](#page-165-0) 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.80: VariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

might lead to a situation where the memory allocation can be avoided.

ConstantReference, NotAvailableValueSpecification, [NumericalValueSpecification,](#page-139-6) ReferenceValue

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

<span id="page-165-0"></span>**Table A.78: UnitGroup**

4 normally not used for vehicle speed. But all of the mentioned units could be combined to one group

Note that the UnitGroup does not ensure the physical compliance of the units. This is maintained by the

**Tags:** xml.sequenceOffset=20

for human readers, for example elements of a record type.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Class* **UnitGroup**

named "speed".

physical dimension.

*Element*, *[Referrable](#page-145-3)*

*Class ValueSpecification* (abstract)

*Class* **VariableDataPrototype**

executes.

166 of 166

*Referrable*, *[Referrable](#page-145-3)*

*Attribute Type Mul. Kind Note*

*Base ARObject*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

Specification, TextValueSpecification *Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=UnitGroups