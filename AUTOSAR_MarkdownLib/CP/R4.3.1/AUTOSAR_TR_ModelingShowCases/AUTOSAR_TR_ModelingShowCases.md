**Document Title** Modeling Show Cases Report

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Editorial Changes

Initial Release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 789

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

1 of 179

2 of 179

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

3 of 179

writing from the publisher.

**Table of Contents**

4 of 179

[1 Introduction](#page-6-0) 7

[2 Overview](#page-7-0) 8

[3 Measurement and Calibration](#page-8-0) 9

[3.1 Introductory Show Case](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.1.1 Physical System](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.1.1.1 Components Overview](#page-10-0) . . . . . . . . . . . . . . . . . 11 [3.1.1.2 The Environment](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12 [3.1.1.3 The Plant](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.1.1.4 The Controller](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14 [3.1.2 AUTOSAR Modeling](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [3.1.3 RTE Generation, Measurement and Calibration](#page-16-0) . . . . . . . . 17 [3.1.3.1 FlatMap](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.1.3.2 ECU Documentation, Measurement and Calibration](#page-17-1) 18 [3.1.4 A2L File](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [3.1.5 Implementation in C](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [3.1.6 A walk with T\\_Plant through the Show Case](#page-22-0) . . . . . . . . . 23 [3.1.6.1 Physical System](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [3.1.6.2 AUTOSAR Modeling](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [3.1.6.3 System](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [3.1.6.4 ECU Configuration](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [3.1.6.5 RTE Generation](#page-38-0) . . . . . . . . . . . . . . . . . . . . 39 [3.1.6.6 Implementation in C](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [3.1.6.7 A2L File](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . 43 [3.1.6.8 Measurement and Calibration Tool](#page-43-0) . . . . . . . . . . 44 [3.1.7 Show cases in the Example](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [3.1.7.1 CompositionSwComponentTypes](#page-44-1) . . . . . . . . . . . 45 [3.1.7.2 ParameterSwComponentTypes](#page-45-0) . . . . . . . . . . . . 46 [3.1.7.3 ApplicationSwComponentTypes](#page-46-0) . . . . . . . . . . . . 47 [3.1.7.4 ParameterInterfaces](#page-52-0) . . . . . . . . . . . . . . . . . . 53 [3.1.7.5 SenderReceiverInterfaces](#page-55-0) . . . . . . . . . . . . . . . 56 [3.1.7.6 ApplicationDataTypes, Category VALUE](#page-56-0) . . . . . . . 57 [3.1.7.7 Units](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [3.1.7.8 PhysicalDimensions](#page-62-0) . . . . . . . . . . . . . . . . . . 63 [3.1.7.9 SwAddrMethods](#page-65-0) . . . . . . . . . . . . . . . . . . . . 66

[3.2 Advanced Show Case](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [3.2.1 General Objectives of the Model Structure](#page-66-1) . . . . . . . . . . 67 [3.2.1.1 The Ecu Description](#page-66-2) . . . . . . . . . . . . . . . . . . 67 [3.2.1.2 The Ecu Extract](#page-66-3) . . . . . . . . . . . . . . . . . . . . . 67 [3.2.1.3 Data Types and Data Objects](#page-67-0) . . . . . . . . . . . . . 68 [3.2.1.4 Axis, Curves and Maps](#page-68-0) . . . . . . . . . . . . . . . . 69 [3.2.1.5 Axis, Curves and Maps on ApplicationDataType level](#page-68-1) 69

— AUTOSAR CONFIDENTIAL —

[3.2.1.6 Axis, Curves and Maps on DataPrototype and](#page-70-0)

[A Mentioned Class Tables](#page-115-0) 116

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

5 of 179

[3.2.1.7 Arrays of Maps and Axes](#page-75-0) . . . . . . . . . . . . . . . 76 [3.2.1.8 Measurement of Modes](#page-76-0) . . . . . . . . . . . . . . . . 77 [3.2.2 Show cases in the Example](#page-78-0) . . . . . . . . . . . . . . . . . . . 79 [3.2.2.1 CompositionSwComponentTypes](#page-78-1) . . . . . . . . . . . 79 [3.2.2.2 ParameterSwComponentTypes](#page-85-0) . . . . . . . . . . . . 86 [3.2.2.3 ApplicationSwComponentTypes](#page-87-0) . . . . . . . . . . . . 88 [3.2.2.4 ParameterInterfaces](#page-91-0) . . . . . . . . . . . . . . . . . . 92 [3.2.2.5 ModeSwitchInterfaces](#page-94-0) . . . . . . . . . . . . . . . . . 95 [3.2.2.6 SenderReceiverInterfaces](#page-95-0) . . . . . . . . . . . . . . . 96 [3.2.2.7 ApplicationDataTypes, Category BOOLEAN](#page-97-0) . . . . . 98 [3.2.2.8 ApplicationDataTypes, Category VALUE](#page-98-0) . . . . . . . 99 [3.2.2.9 ApplicationDataTypes, Category COM\\_AXIS](#page-102-0) . . . . 103 [3.2.2.10 ApplicationDataTypes, Category CURVE](#page-104-0) . . . . . . . 105 [3.2.2.11 ApplicationDataTypes, Category MAP](#page-105-0) . . . . . . . . 106 [3.2.2.12 ApplicationArrayDataTypes](#page-106-0) . . . . . . . . . . . . . . 107 [3.2.2.13 ApplicationRecordDataTypes](#page-107-0) . . . . . . . . . . . . . 108 [3.2.2.14 ModeDeclarationGroups](#page-108-0) . . . . . . . . . . . . . . . . 109 [3.2.2.15 Units](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [3.2.2.16 PhysicalDimensions](#page-111-0) . . . . . . . . . . . . . . . . . . 112 [3.2.2.17 SwAddrMethods](#page-113-0) . . . . . . . . . . . . . . . . . . . . 114

[SwComponentPrototype level](#page-70-0) . . . . . . . . . . . . . 71

**Bibliography**

<span id="page-5-0"></span>[1] Methodology

6 of 179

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

7 of 179

The report is organized in chapters according to the main focus of the contained show cases. Each chapter contains a topic specific overview and at least one show case. Each chapter is self contained and understandable without reading any other chapter.

The technical report on the AUTOSAR Methodology [\[1\]](#page-5-0) deserves a special mentioning

In this first version of the technical report, the show cases are targeting the topic of measurement and calibration, involving the creation of A2L files based on AUTOSAR models. For these show cases, also the specification of the SoftwareComponent-

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

as accompanying document for going through the show cases.

Template [\[3\]](#page-5-2) is a good accompanying document.

<span id="page-7-0"></span>**2 Overview**

8 of 179

[1](#page-8-1) nor

<span id="page-8-0"></span>**3 Measurement and Calibration**

(or "characteristics") during the run-time of the ECU.

sor)

troller)

a MC system.

MAPs

9 of 179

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

[2](#page-8-2) were chosen, nor any [ApplicationCompositeDataType](#page-118-0).

• Tuning of ECU internal environment models (e.g. for "virtual sensors")

• Collecting data for automated optimization of parameters

<span id="page-9-0"></span>**3.1 Introductory Show Case**

files are still comprehensible.

<span id="page-9-1"></span>**3.1.1 Physical System**

measure TP lant.

10 of 179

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

11 of 179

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

12 of 179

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

13 of 179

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

14 of 179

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

15 of 179

The integral state eSum<sup>n</sup> of the controller is then amplified by k

<span id="page-15-0"></span>**3.1.2 AUTOSAR Modeling**

[cationSwComponentType](#page-120-0)s.

• [Environment](#page-50-0)

• [Controller](#page-46-1)

• [Plant](#page-48-0)

16 of 179

AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-5-1).

This section gives a brief overview of the AUTOSAR modeling. More insight can be gained by browsing through the hyper-linked tables in section [3.1.7.](#page-44-0) These tables are generated from the AUTOSAR model of this show case. If this is still not sufficient, the complete model is available in .arxml format in

**Figure 3.6: Example [Composition](#page-44-2)**

In this show case the components specified in section [3.1.1.1](#page-10-0) are modeled as [Appli-](#page-120-0)

To keep the example simple, no [SwcImplementation](#page-169-0)s were modeled. For some tasks, like generation of a MemMap for an embedded controller, this would be needed.

The in- and outputs of the [ApplicationSwComponentType](#page-120-0)s are modeled as [SenderReceiverInterface](#page-157-0). The internal state is realized as [implicitInter-](#page-171-0)[RunnableVariable](#page-171-0)s. Besides the illustrative aspect, the rationale for this design decision was that the internal state is likely to be used by more than one runnable in [ApplicationSwComponentType](#page-120-0)s (at least "outside" of an introductory show case).

— AUTOSAR CONFIDENTIAL —

For variables that should just be available for measurement in a MC tool, [arTyped-](#page-170-0)[PerInstanceMemory](#page-170-0)s are used. For this use case, no synchronization of access to the variable needs to be implemented, so the way with the least overhead was chosen.

All parameters in the specification of the components were put in a fourth [SwCompo-](#page-163-0)

A distinct [ParameterInterface](#page-145-0) was defined for the parameters of each of the three [ApplicationSwComponentType](#page-120-0)s. The respective [PPortPrototype](#page-144-0)s of the [Pa](#page-146-0)[rameterSwComponentType](#page-146-0) hold the [initValue](#page-146-1) for each [ParameterDataProto](#page-145-1)[type](#page-145-1) in the [PortPrototype](#page-149-0)s. Each [value](#page-144-1) is specified in a [ValueSpecification](#page-177-0)

The component types are instantiated in the [CompositionSwComponentType](#page-121-0) "[Com-](#page-44-2)

This [Composition](#page-44-2) is the type of the [rootSoftwareComposition](#page-175-0) of the ECU\_Extract. This also implies that all [SwComponentPrototype](#page-162-0)s of [Composi-](#page-44-2)

The McSupport file is an interface between the RTE generator and the A2L generator. A RTE generator provides a [McDataInstance](#page-139-0) for each calibrateable or measurable object. From logical view the generation of McSupport could be seen in two steps:

1. Provide unique names for all parameters, measurements, component prototypes which are instantiated one or multiple times. This is done by the used AUTOSAR

2. Generate the McSupport itself. This is usually done by the RTE generator. A2L supports only one global namespace, while AUTOSAR defines own namespaces within each [ARPackage](#page-115-1). This means, that on the one hand unique names are needed for all objects which are to be accessible during measurement and calibration (parameters, measurements, component prototypes). But on the other hand, unique names are needed for all other things that will appear in A2L, e.g. [CompuMethod](#page-124-0)s, [Unit](#page-176-0)s. For

AUTOSAR specifies additionally an [AliasNameSet](#page-116-0) to override names which is not

See AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-5-1) for the generated

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[nentType](#page-163-0), in the [ParameterSwComponentType](#page-146-0) "[Parameters](#page-45-1)".

Some information on the [FlatMap](#page-133-0) can be found in section [3.1.3.1.](#page-17-0)

<span id="page-16-0"></span>**3.1.3 RTE Generation, Measurement and Calibration**

them the RTE generator will create unique names.

Rte\_McSupportData.arxml file.

aggregated by a [ParameterProvideComSpec](#page-146-2).

[tion](#page-44-2) are mapped to one [EcuInstance](#page-128-0).

[position](#page-44-2)".

Authoring Tool.

used here.

17 of 179

<span id="page-17-0"></span>**3.1.3.1 FlatMap**

• [dataElement](#page-157-1)s

[VariableDataPrototype](#page-178-0)s.

In this show case, the [FlatMap](#page-133-0) gives unique names to the

The RTE-Generator uses this information for the generation of the McSupport file as

The [FlatMap](#page-133-0) consists of a [FlatInstanceDescriptor](#page-132-0) for each instance of these

The flat map for this use case can be found in

When developing an ECU one usual requirement is, that objects described in A2L can be easily found in the documentation of the ECU. This is a challenge since documentation is on the level of [SwComponentType](#page-163-0)s while A2L is defined on the level of a

• The names of [SwComponentPrototype](#page-162-0)s are potentially different to the names

• The names of [McDataInstance](#page-139-0)s are potentially different to the names of [Dat-](#page-127-0)

The challenge gets bigger, if types are instantiated multiple times. This issue needs to be solved by proper architecture, modeling conventions and clever generation of the

In this show case, this topic is only slightly touched by instantiating [TemperatureSRIF](#page-55-1) two times, for the interface transporting TEnv as well as for the interface transporting

It is demonstrated that the [FlatMap](#page-133-0) can be used to solve the issue. However, we manually crafted our [FlatMap](#page-133-0), which is usually not possible in the field. [FlatMap](#page-133-0)s are usually automatically generated by customizable, "clever", not standardized tools.

With the information in the McSupport file an A2L file is generated. However, for this generation the memory addresses for the variables and characteristics are needed. They are usually extracted from the map file that is output by the linker of the ECU

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

• [implicitInterRunnableVariable](#page-171-0)s

• [arTypedPerInstanceMemory](#page-170-0)s

well as for generation of the .c and .h files.

AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-5-1).

[System](#page-174-0) of [category](#page-134-0) "ECU\_EXTRACT".

of [SwComponentType](#page-163-0)s

[aPrototype](#page-127-0)s

[FlatMap](#page-133-0).

<span id="page-17-2"></span>**3.1.4 A2L File**

18 of 179

TP lant.

<span id="page-17-1"></span>**3.1.3.2 ECU Documentation, Measurement and Calibration**

executable. The exact process as well as the tool for the A2L file generation is not

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

An example A2L file is provided in AUTOSAR\_EXP\_ModelingShowCases.zip.

standardized.

19 of 179

<span id="page-19-0"></span>**3.1.5 Implementation in C**

<span id="page-19-1"></span>**#include** "Rte\_Environment.h"

 **#define** envRE\_START\_SEC\_CODE **#include** "Environment\_MemMap.h"

\*Rte\_Pim\_THighLimit()

FUNC (**void**, Environment\_CODE) envRE\_func (**void**)

 uint32 lSeed = Rte\_IrvIRead\_envRE\_Seed(); float32 lTEnv = Rte\_IrvIRead\_envRE\_TEnv(); float32 direction = (float32)(lSeed % 3) - 1.0;

**if**( lTEnv < lLowLimit) { lTEnv = lLowLimit; }

Rte\_IWrite\_envRE\_EnvTemperaturePPP\_T(lTEnv);

lSeed = (8253729 \* lSeed + 2396403);

lTEnv += lStepSize \* direction;

**if**( lTEnv > \*Rte\_Pim\_THighLimit())

 Rte\_IrvIWrite\_envRE\_Seed(lSeed); Rte\_IrvIWrite\_envRE\_TEnv(lTEnv);

 **#define** envRE\_STOP\_SEC\_CODE **#include** "Environment\_MemMap.h"

}

20 of 179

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

**#include** "Rte\_Plant.h"

 **#define** plantRE\_START\_SEC\_CODE **#include** "Plant\_MemMap.h"

FUNC (**void**, Plant\_CODE) plantRE\_func (**void**)

float32 lDt = Rte\_Prm\_DtRPP\_Dt();

\*Rte\_Pim\_QHeater() = lI \* lHFactor \* lDt;

lQPlant = lQPlant < 0 ? 0 : lQPlant;

Rte\_IrvIWrite\_plantRE\_QPlant(lQPlant);

Rte\_IWrite\_plantRE\_PlantTemperaturePPP\_T(lTPlant);

lTPlant = lQPlant;

 **#define** plantRE\_STOP\_SEC\_CODE **#include** "Plant\_MemMap.h"

float32 lTPlant = lQPlant;

}

21 of 179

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

**#include** "Rte\_Controller.h"

 **#define** ControllerRE\_START\_SEC\_CODE **#include** "Controller\_MemMap.h"

FUNC (**void**, Controller\_CODE) controllerRE\_func (**void**)

float32 lESum = Rte\_IrvIRead\_ControllerRE\_ESum();

float32 lDt = Rte\_Prm\_DtRPP\_Dt();

 **if**(lESum > lMaxESum) { lESum = lMaxESum; } **if**(lESum < 0) { lESum = 0; }

Rte\_IrvIWrite\_ControllerRE\_ESum(lESum);

Rte\_IWrite\_ControllerRE\_CurrentPPP\_I(lI);

 **#define** ControllerRE\_STOP\_SEC\_CODE **#include** "Controller\_MemMap.h"

\*Rte\_Pim\_E() = lSetPoint - lT;

lESum += \*Rte\_Pim\_E() \* lDt;

lI = lESum \* lK;

}

22 of 179

{

float32 lI;

,

<span id="page-22-0"></span>**3.1.6 A walk with T\_Plant through the Show Case**

dencies between all artifacts.

<span id="page-22-1"></span>**3.1.6.1 Physical System**

**3.1.6.1.1 Components**

23 of 179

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

A [PhysicalDimension](#page-148-0) is defined: TP lant is a temperature.

The functional behavior is defined by the equations for the Plant

**3.1.6.1.2 Equations**

from and to [

24 of 179

<span id="page-23-0"></span>**3.1.6.2 AUTOSAR Modeling**

**3.1.6.2.1 Physical Dimension and Unit**

**Common [PhysicalDimension](#page-148-0) attributes**

**[shortName](#page-151-0)** Temperature

The corresponding ARXML description is:

**<LENGTH-EXP>**0**</LENGTH-EXP> <MASS-EXP>**0**</MASS-EXP> <TIME-EXP>**0**</TIME-EXP>**

**<CURRENT-EXP>**0**</CURRENT-EXP>**

TP lant shall have the [Unit](#page-176-0) DegreeCelsius:

**[shortName](#page-151-0)** DegreeCelsius

**[physicalDimension](#page-177-1)** Temparature

The corresponding ARXML description is:

**</PHYSICAL-DIMENSION-REF>**

**<SHORT-NAME>**DegreeCelsius**</SHORT-NAME>**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**-273.15**</OFFSET-SI-TO-UNIT> <PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION"**>**

/McInt/PhysicalDimensions/Temparature

**<DISPLAY-NAME>**◦C**</DISPLAY-NAME>**

**<SHORT-NAME>**Temperature**</SHORT-NAME>**

**<TEMPERATURE-EXP>**1**</TEMPERATURE-EXP> <MOLAR-AMOUNT-EXP>**0**</MOLAR-AMOUNT-EXP>**

**<LUMINOUS-INTENSITY-EXP>**0**</LUMINOUS-INTENSITY-EXP>**

**<PHYSICAL-DIMENSION>**

**</PHYSICAL-DIMENSION>**

**[displayName](#page-176-1)** ◦C **[offsetSiToUnit](#page-176-2)** -273.15 **[factorSiToUnit](#page-176-3)** 1.0

**Common [Unit](#page-176-0) attributes**

**<UNIT>**

25 of 179

**Table 3.1: PhysicalDimension Temparature**

**Listing 3.4: Physical Dimension of Temperature**

<span id="page-24-1"></span>**Table 3.2: Unit DegreeCelsius**

**Listing 3.5: Unit Degree Celsius**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-24-0"></span>**[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 0 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 1 **[timeExp](#page-148-7)** 0

The following is presented for completeness, although not directly needed for TP lant. It is possible to link more than one unit to a physical dimension. So in the model, there is

**Table 3.3: Unit Kelvin**

**Listing 3.6: Unit Kelvin**

**</UNIT>**

**<UNIT>**

**</UNIT>**

26 of 179

also a definition for the unit Kelvin:

**[shortName](#page-151-0)** Kelvin **[displayName](#page-176-1)** K **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0

The corresponding ARXML Code is:

**[physicalDimension](#page-177-1)** [Temperature](#page-24-0)

**<SHORT-NAME>**Kelvin**</SHORT-NAME> <DISPLAY-NAME>**K**</DISPLAY-NAME>**

**</PHYSICAL-DIMENSION-REF>**

**3.1.6.2.2 Application Data Type**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

/McInt/PhysicalDimensions/Temparature

**<PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION"**>**

A new [ApplicationDataType](#page-118-1) is defined for temperatures in degree Celsius:

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [Unit](#page-176-0) attributes**

**[compuDenominator](#page-124-3)**

−273.15 + 1 ∗ Internal 1

**Common [ApplicationDataType](#page-118-1) attributes**

<span id="page-26-0"></span>**[shortName](#page-151-0)** Temperature\_C

**[unit](#page-168-0)** [DegreeCelsius](#page-24-1)

**[desc](#page-134-1)** Type for a temperature in [◦C]

**direction** [compuInternalToPhys](#page-124-1)

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**</COMPU-METHOD-REF>**

**</SW-DATA-DEF-PROPS>**

**<COMPU-METHOD>**

**<DESC>**

**</DESC>**

27 of 179

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**LINEAR**</CATEGORY>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**Temperature\_C**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Conversion from [◦C] to [K]**</L-2>**

**<COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>** /McInt/CompuMethods/Temperature\_C

**<SW-DATA-DEF-PROPS>**

**<SHORT-NAME>**Temperature\_C**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Type for a temperature in [◦C]**</L-2>**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [compuNumerator](#page-124-2) /**

**Table 3.4: ApplicationDataType Temperature\_C**

The corresponding ARXML Code is split between the definition of the [Application-](#page-118-1)

**Listing 3.7: Datatype**

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<UNIT-REF DEST=**"UNIT"**>**/McInt/Units/DegreeCelsius**</UNIT-REF>**

**Listing 3.8: Conversion**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

and the [CompuMethod](#page-124-0), which is referenced by the [ApplicationDataType](#page-118-1):

- - - P hys =

**[category](#page-134-0)** VALUE

**Range**

**Conversion**

[DataType](#page-118-1):

**<DESC>**

**</DESC>**

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0)

**[category](#page-134-0)** LINEAR

**<DISPLAY-FORMAT>**%.1f**</DISPLAY-FORMAT>**

**<COMPU-INTERNAL-TO-PHYS>**

**<COMPU-RATIONAL-COEFFS> <COMPU-NUMERATOR> <V>**-273.15**</V>**

**</COMPU-NUMERATOR> <COMPU-DENOMINATOR>**

**</COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>**

**</COMPU-INTERNAL-TO-PHYS>**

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

**<SW-DATA-DEF-PROPS>**

**<CATEGORY>**VALUE**</CATEGORY>**

here:

28 of 179

**</COMPU-METHOD>**

sented later on.

**<UNIT-REF DEST=**"UNIT"**>**/McInt/Units/DegreeCelsius**</UNIT-REF>**

This [ApplicationDataType](#page-118-1) is mapped to the [ImplementationDataType](#page-135-0) float32. The [DataTypeMappingSet](#page-127-1) that contains this [DataTypeMap](#page-127-2) is referenced inside the [SwcInternalBehavior](#page-169-1)s of the [ApplicationSwComponentType](#page-120-0)s pre-

**Listing 3.9: Type Mapping**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>** /AUTOSAR\_PlatformTypes/ImplementationDataTypes/float32

For completeness, also the ARXML containing the definition of float32 is inserted

**Listing 3.10: Implementation Type and Base Type**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<SHORT-NAME>**DataTypeMappingSet**</SHORT-NAME>**

**</APPLICATION-DATA-TYPE-REF>**

**</IMPLEMENTATION-DATA-TYPE-REF>**

/McInt/ApplicationDataTypes/Temperature\_C

**<SHORT-NAME>**AUTOSAR\_PlatformTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME>**

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**SwBaseTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

...

...

**</AR-PACKAGE>**

**3.1.6.2.3 Port Interface**

...

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

**</ELEMENTS> </AR-PACKAGE>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

SwBaseTypes/float32**</BASE-TYPE-REF>**

**<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>**

The [Temperature\\_C](#page-26-0) is used to define the [SenderReceiverInterface](#page-157-0) which is used to type the "transport" of a temperature in degree Celsius between [SwCompo](#page-163-0)[nentType](#page-163-0)s. Please note that in the show case, this [PortInterface](#page-149-1) is not only used

**Table 3.5: SenderReceiverInterface TemperatureSRIF**

**Listing 3.11: Port Interface**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

to type the "transport" of TP lant, but also to type the "transport" of TEnv.

**[desc](#page-134-1)** Interface type for transferring temperatures in [◦C]

**Common [SenderReceiverInterface](#page-157-0) attributes**

**[shortName](#page-151-0)** TemperatureSRIF

<span id="page-28-0"></span>**properties of [VariableDataPrototype](#page-178-0)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0)

**[type](#page-121-1)** [Temperature\\_C](#page-26-0)

**properties of the dataElementss**

**[shortName](#page-151-0)** T

**[swAddrMethod](#page-165-0)** [VAR](#page-29-0)

In ARXML:

29 of 179

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_PlatformTypes/

**<SENDER-RECEIVER-INTERFACE>**

**<IS-SERVICE>**false**</IS-SERVICE>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**[desc](#page-134-1)** Memory section for variables

**[KeywordPolicy](#page-158-2)** [addrMethodShortName](#page-141-0)

<span id="page-29-0"></span>-

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

VAR**</SW-ADDR-METHOD-REF>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

For completeness, also the referenced [SwAddrMethod](#page-158-0) is described here:

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**T**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

**</DATA-ELEMENTS>**

**Common [SwAddrMethod](#page-158-0) attributes [shortName](#page-151-0)** VAR

**[sectionType](#page-158-1)** [var](#page-142-0)

**[option](#page-158-4)** safetyQM

**<SHORT-NAME>**VAR**</SHORT-NAME>**

**<OPTION>**safetyQM**</OPTION>**

**<L-2 L=**"EN"**>**Memory section for variables**</L-2>**

**[memoryAllocation-](#page-158-2)**

**[sectionInitializa-](#page-158-3)**

**<SW-ADDR-METHOD>**

**<DESC>**

**</DESC> <OPTIONS>**

**</OPTIONS> </SW-ADDR-METHOD>**

**[tionPolicy](#page-158-3)**

In ARXML:

30 of 179

**<DESC>**

**> </DESC>**

**<DATA-ELEMENTS>**

**<SHORT-NAME>**TemperatureSRIF**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Interface type for transferring temperatures in [◦C]**</L-2**

**<SW-ADDR-METHOD-REF DEST=**"SW-ADDR-METHOD"**>**/McInt/SwAddrMethods/

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/McInt/ ApplicationDataTypes/Temperature\_C**</TYPE-TREF>**

**Table 3.6: SwAddrMethod VAR**

**Listing 3.12: Software Address Method**

— AUTOSAR CONFIDENTIAL —

**3.1.6.2.4 Software Components**

**[shortName](#page-151-0)** Plant

<span id="page-30-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of the [port](#page-163-1)s**

**properties of the [runnable](#page-173-0)s**

**properties of the [event](#page-170-1)s**

**<PORTS>**

**<DESC>**

**properties of [TimingEvent](#page-176-4)**

**[period](#page-176-5)** 0.1

**<P-PORT-PROTOTYPE>**

plant**</L-2>**

**properties of [RunnableEntity](#page-153-0)**

<span id="page-30-1"></span>**[shortName](#page-151-0)** plantRE

**[symbol](#page-157-2)** plantRE\_func

**[shortName](#page-151-0)** plant100ms **[startOnEvent](#page-150-0)** [plantRE](#page-30-1)

**<APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**Plant**</SHORT-NAME>**

**Common [ApplicationSwComponentType](#page-120-0) attributes**

**[shortName](#page-151-0)** PlantTemperaturePPP

**[providedInterface](#page-144-2)** [TemperatureSRIF](#page-28-0)

**[internalBehavior](#page-121-2)** PlantInternalBehavior

TP lant.

out TP lant.

**[ ... ]**

In ARXML:

31 of 179

**[ ... ]**

The two [ApplicationSwComponentType](#page-120-0)s [Controller](#page-32-0) and [Plant](#page-30-0) are using

In [Plant](#page-30-0) a [PPortPrototype](#page-144-0), typed by [TemperatureSRIF](#page-28-0), is defined for sending

Furthermore [dataWriteAccess](#page-155-0) is granted to the single [RunnableEntity](#page-153-0) in this [ApplicationSwComponentType](#page-120-0). You also see the [symbol](#page-157-2), i.e. the name of the implementing C function, as well as the [TimingEvent](#page-176-4) that triggers the execution of the [RunnableEntity](#page-153-0). These two are of further interest for tying together the system.

**[desc](#page-134-1)** Port for sending out the estimated temperature of the plant

**Table 3.7: ApplicationSwComponentType Plant**

**Listing 3.13: Plant**

— AUTOSAR CONFIDENTIAL —

**<L-2 L=**"EN"**>**Port for sending out the estimated temperature of the

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<SHORT-NAME>**PlantTemperaturePPP**</SHORT-NAME>**

**</DESC>**

**<EVENTS>**

**<TIMING-EVENT>**

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

**</EVENTS>**

**<RUNNABLES>**

...

... **</PORTS>**

**</P-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS> <SWC-INTERNAL-BEHAVIOR>**

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**

/McInt/PortInterfaces/TemperatureSRIF

**<SHORT-NAME>**PlantInternalBehavior**</SHORT-NAME>**

/McInt/DataTypeMappings/DataTypeMappingSet

**<START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**

**<SHORT-NAME>**DWA\_PlantTemperature**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**

/McInt/PortInterfaces/TemperatureSRIF/T

In [Controller](#page-32-0) a [RPortPrototype](#page-150-1), typed by [TemperatureSRIF](#page-28-0), is defined for

Furthermore [dataReadAccess](#page-153-1) is granted to the single [RunnableEntity](#page-153-0) in this [Ap](#page-120-0)[plicationSwComponentType](#page-120-0). You also see the [symbol](#page-157-2), i.e. the name of the im-

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

/McInt/SwComponents/Plant/PlantTemperaturePPP

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**

/McInt/SwComponents/Plant/PlantInternalBehavior/plantRE

**<SHORT-NAME>**plant100ms**</SHORT-NAME>**

**<SHORT-NAME>**plantRE**</SHORT-NAME>**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"**>**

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

32 of 179

**</RUNNABLES>**

**</TARGET-DATA-PROTOTYPE-REF>**

plementing C function, as well as the [TimingEvent](#page-176-4) that triggers the execution of the [RunnableEntity](#page-153-0). These two are of further interest for tying together the system.

**Table 3.8: ApplicationSwComponentType Controller**

**Listing 3.14: Controller**

**<L-2 L=**"EN"**>**Port to receive the temperature of the plant**</L-2>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**

**<SHORT-NAME>**ControllerInternalBehavior**</SHORT-NAME>**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"**>**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationSwComponentType](#page-120-0) attributes**

**[shortName](#page-151-0)** TemperatureRPP

**[requiredInterface](#page-150-2)** [TemperatureSRIF](#page-28-0)

**[desc](#page-134-1)** Port to receive the temperature of the plant

**[internalBehavior](#page-121-2)** ControllerInternalBehavior

**[shortName](#page-151-0)** Controller

<span id="page-32-0"></span>**properties of [RPortPrototype](#page-150-1)**

**properties of the [port](#page-163-1)s**

**properties of the [runnable](#page-173-0)s**

**properties of the [event](#page-170-1)s**

**<PORTS>**

**<DESC>**

**</DESC>**

... **</PORTS>**

33 of 179

**properties of [TimingEvent](#page-176-4)**

**[period](#page-176-5)** 0.1

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**<INTERNAL-BEHAVIORS> <SWC-INTERNAL-BEHAVIOR>**

**properties of [RunnableEntity](#page-153-0)**

<span id="page-32-1"></span>**[shortName](#page-151-0)** ControllerRE **[symbol](#page-157-2)** controllerRE\_func

**[shortName](#page-151-0)** controller100ms **[startOnEvent](#page-150-0)** [ControllerRE](#page-32-1)

**<APPLICATION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**Controller**</SHORT-NAME>**

**</REQUIRED-INTERFACE-TREF>**

**<DATA-TYPE-MAPPING-REFS>**

**<SHORT-NAME>**TemperatureRPP**</SHORT-NAME>**

/McInt/PortInterfaces/TemperatureSRIF

**[ ... ]**

In ARXML:

**[ ... ]**

/McInt/DataTypeMappings/DataTypeMappingSet

/McInt/SwComponents/Controller/ControllerInternalBehavior/

**<SHORT-NAME>**controller100ms**</SHORT-NAME> <START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**

**<SHORT-NAME>**ControllerRE**</SHORT-NAME>**

**<SHORT-NAME>**DRA\_temperature**</SHORT-NAME>**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>** /McInt/SwComponents/Controller/TemperatureRPP

/McInt/PortInterfaces/TemperatureSRIF/T

The two [ApplicationSwComponentType](#page-120-0)s are then used to type [SwComponent-](#page-162-0)[Prototype](#page-162-0)s in the [Composition](#page-34-0). The [PortPrototype](#page-149-0)s of the [SwComponent-](#page-162-0)

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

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

34 of 179

**</RUNNABLES>**

**<ACCESSED-VARIABLE> <AUTOSAR-VARIABLE-IREF>**

**</PORT-PROTOTYPE-REF>**

**</AUTOSAR-VARIABLE-IREF> </ACCESSED-VARIABLE>**

**</TARGET-DATA-PROTOTYPE-REF>**

[Prototype](#page-162-0)s are connected by an [AssemblySwConnector](#page-120-1):

**</EVENTS>**

**<RUNNABLES>**

...

**Common [CompositionSwComponentType](#page-121-0) attributes**

**Table 3.9: CompositionSwComponentType Composition**

**Listing 3.15: Composision**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/McInt/SwComponents

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/McInt/SwComponents

ASC\_CPT\_Plant\_TemperaturePPP\_CPT\_Controller\_TemperatureRPP**</**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/ SwComponents/Composition/CPT\_Plant**</CONTEXT-COMPONENT-REF> <TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/McInt/SwComponents/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/

— AUTOSAR CONFIDENTIAL —

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/McInt/SwComponents/

SwComponents/Composition/CPT\_Controller**</CONTEXT-COMPONENT-REF>**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Plant/PlantTemperaturePPP**</TARGET-P-PORT-REF>**

Controller/TemperatureRPP**</TARGET-R-PORT-REF>**

**[shortName](#page-151-0)** Composition

<span id="page-34-0"></span>**properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CPT\_Plant **[type](#page-162-1)** [Plant](#page-30-0)

**[shortName](#page-151-0)** CPT\_Controller **[type](#page-162-1)** [Controller](#page-32-0) **properties of [SwComponentPrototype](#page-162-0)**

**<COMPOSITION-SW-COMPONENT-TYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**</SW-COMPONENT-PROTOTYPE>**

**<ASSEMBLY-SW-CONNECTOR>**

**SHORT-NAME> <PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>**

**</CONNECTORS>**

/Plant**</TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

**<SHORT-NAME>**Composition**</SHORT-NAME>**

/Controller**</TYPE-TREF>**

**<SHORT-NAME>**CPT\_Plant**</SHORT-NAME>**

**<SHORT-NAME>**CPT\_Controller**</SHORT-NAME>**

**properties of the [component](#page-122-0)s**

**<COMPONENTS>**

**</COMPONENTS> <CONNECTORS>**

**<SHORT-NAME>**

...

...

35 of 179

**[ ... ]**

In ARXML:

**</COMPOSITION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**EcuInstance**</SHORT-NAME>**

**<SHORT-NAME>**EcuExtract**</SHORT-NAME> <CATEGORY>**ECU\_EXTRACT**</CATEGORY>**

**<SHORT-NAME>**SystemMapping**</SHORT-NAME>**

**</CONTEXT-COMPOSITION-REF>**

**</TARGET-COMPONENT-REF>**

**</CONTEXT-COMPOSITION-REF>**

**</TARGET-COMPONENT-REF>**

**<SHORT-NAME>**SwcToEcuMapping**</SHORT-NAME>**

In the ECU\_Extract, i.e. a [System](#page-174-0) with [category](#page-134-0) ECU\_EXTRACT, the [Composi](#page-34-0)[tion](#page-34-0) is used to type the [rootSoftwareComposition](#page-175-0). All [SwComponentProto](#page-162-0)[type](#page-162-0)s in [Composition](#page-34-0) are mapped to the single [EcuInstance](#page-128-0) in this show case.

**Listing 3.16: System and EcuInstance**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**

**<ECU-INSTANCE-REF DEST=**"ECU-INSTANCE"**>**/McInt/System/EcuInstance**</**

**<FLAT-MAP-REF DEST=**"FLAT-MAP"**>**/McInt/System/FlatMap**</FLAT-MAP-REF> <SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

— AUTOSAR CONFIDENTIAL —

/McInt/System/EcuExtract/RootSwCompositionPrototype

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>** /McInt/SwComponents/Composition/CPT\_Controller

/McInt/System/EcuExtract/RootSwCompositionPrototype

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**

/McInt/SwComponents/Composition/CPT\_Plant

**<SHORT-NAME>**RootSwCompositionPrototype**</SHORT-NAME>**

/McInt/SwComponents/Composition

<span id="page-35-0"></span>**3.1.6.3 System**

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

**</SOFTWARE-COMPOSITION-TREF>**

**</SW-MAPPINGS> </SYSTEM-MAPPING>**

**ECU-INSTANCE-REF>**

...

**</MAPPINGS>**

36 of 179

**<SYSTEM>**

**</ROOT-SW-COMPOSITION-PROTOTYPE> </ROOT-SOFTWARE-COMPOSITIONS>**

**<SHORT-NAME>**FlatMap**</SHORT-NAME>**

**<SHORT-NAME>**TPlant**</SHORT-NAME> <ECU-EXTRACT-REFERENCE-IREF>**

TemperatureSRIF/T**</TARGET-REF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

**<FLAT-INSTANCE-DESCRIPTOR>**

The [FlatMap](#page-133-0) that is referenced in the ECU\_Extract, gives the name TPlant to a [dataElement](#page-157-1) (see [ecuExtractReference](#page-132-1) below). The name TPlant is later on

**Listing 3.17: FlatMap**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/ SwComponents/Composition/CPT\_Plant**</CONTEXT-ELEMENT-REF> <CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/McInt/SwComponents/

There are further things that need to be defined before the RTE and the OS can be generated. For instance, the order in which the [RTEEvent](#page-150-3)s for the [RunnableEntity](#page-153-0)s are invoked and the assignment to an OsTask. This is done via [EcucModuleCon-](#page-130-0)

**Listing 3.18: RTE Config**

**<DEFINITION-REF ...>**.../RteEventToTaskMapping**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RtePositionInTask**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[figurationValues](#page-130-0). The interesting parts of the RTE configuration are:

**<SHORT-NAME>**controller100ms**</SHORT-NAME>**

Plant/PlantTemperaturePPP**</CONTEXT-ELEMENT-REF>**

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/McInt/ System/EcuExtract/RootSwCompositionPrototype**</CONTEXT-ELEMENT-**

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/McInt/PortInterfaces/

**</SYSTEM>**

displayed in the MC Tool.

**<INSTANCES>**

**REF>**

**<FLAT-MAP>**

...

...

...

37 of 179

**</INSTANCES> </FLAT-MAP>**

<span id="page-36-0"></span>**3.1.6.4 ECU Configuration**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**3**</VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**<DEFINITION-REF ...>**.../RteMappedToTaskRef**</DEFINITION-REF>**

**<VALUE-REF DEST=**"TIMING-EVENT"**>**.../controller100ms**</VALUE-REF>**

**<DEFINITION-REF ...>**.../RteEventToTaskMapping**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RtePositionInTask**</DEFINITION-REF>**

**<DEFINITION-REF ...>**.../RteMappedToTaskRef**</DEFINITION-REF>**

This part of the OS configuration defines the name of the OSTask, that we see later on

**Listing 3.19: OsConfig**

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Os**</**

**<VALUE-REF ...>**.../OS/OS\_CFG/task\_100ms**</VALUE-REF>**

**<DEFINITION-REF ...>**.../RteEventRef**</DEFINITION-REF> <VALUE-REF DEST=**"TIMING-EVENT"**>**.../plant100ms**</VALUE-REF>**

**<VALUE-REF ...>**.../OS/OS\_CFG/task\_100ms**</VALUE-REF>**

**<DEFINITION-REF ...>**.../RteEventRef**</DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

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

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**OS\_CFG**</SHORT-NAME>**

**<SHORT-NAME>**task\_100ms**</SHORT-NAME>**

**<DEFINITION-REF ...>**.../OsTask**</DEFINITION-REF>**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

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

38 of 179

These configurations are tied to the ECU\_Extract by an [EcucValueCollection](#page-131-0):

**Listing 3.20: EcuC Value Collection**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF DEST=**"ECUC-MODULE-CONFIGURATION-VALUES"**>**/McInt/RTE/RTE\_CFG**</ECUC-MODULE-**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF DEST=**"ECUC-MODULE-CONFIGURATION-VALUES"**>**/McInt/OS/OS\_CFG**</ECUC-MODULE-**

This completes the presentation of the AUTOSAR modeling in our walk through.

In the following, some snippets of the generated RTE are presented. However, they are

Among other things, the OsTask is generated as defined in the ECU configuration

**Listing 3.21: Rte.c**

<sup>3</sup> **#include** "MemMap.h" /\*lint !e537 permit multiple inclusion \*/

<sup>8</sup> **#include** "MemMap.h" /\*lint !e537 permit multiple inclusion \*/

<sup>13</sup> Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf1.value = TPlant;

<sup>19</sup> TPlant = Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf1.value;

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**<ECU-EXTRACT-REF DEST=**"SYSTEM"**>**/McInt/System/EcuExtract**</ECU-EXTRACT-**

**<SHORT-NAME>**EcucValueCollection**</SHORT-NAME>**

**CONFIGURATION-VALUES-REF>**

**CONFIGURATION-VALUES-REF>**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL> <ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

examples only and may differ if different RTE generators are used.

**<ECUC-VALUE-COLLECTION>**

**REF> <ECUC-VALUES>**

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

39 of 179

<sup>11</sup> { <sup>12</sup> ...

**</ECUC-VALUE-COLLECTION>**

<sup>2</sup> **#define** RTE\_START\_SEC\_VAR

<sup>7</sup> **#define** RTE\_STOP\_SEC\_VAR

<sup>10</sup> TASK(task\_100ms)

<sup>15</sup> plantRE\_func();

<sup>21</sup> } /\* task\_100ms \*/

<sup>17</sup> controllerRE\_func();

<sup>5</sup> VAR(float32, RTE\_DATA) TPlant;

<sup>22</sup> ...

<sup>1</sup> ...

<sup>3</sup> ...

<sup>1</sup> ...

<sup>3</sup> ...

...

40 of 179

**<AR-PACKAGE>**

**<ELEMENTS>**

...

**<BSW-IMPLEMENTATION>**

**<MC-SUPPORT>**

**<DESC>**

**</DESC>**

**<SHORT-NAME>**Rte**</SHORT-NAME>**

**<MC-VARIABLE-INSTANCES> <MC-DATA-INSTANCE>**

Also a MACRO to write TP lant in the Plant

and to read TP lant in the Controller

**Listing 3.22: Rte\_Plant.h**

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

**<RESULTING-PROPERTIES>**

<sup>2</sup> **#define** Rte\_IRead\_ControllerRE\_TemperatureRPP\_T() ((CONST(float32, RTE\_DATA)) Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf1.value )

<sup>2</sup> **#define** Rte\_IRead\_plantRE\_EnvTemperatureRPP\_T() ((CONST(float32, RTE\_DATA)) Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf0.value )

**</RESULTING-PROPERTIES> <SYMBOL>**TPlant**</SYMBOL> </MC-DATA-INSTANCE>**

**</MC-VARIABLE-INSTANCES>**

**<SHORT-NAME>**Units**</SHORT-NAME>**

**<DISPLAY-NAME>**◦C**</DISPLAY-NAME>**

**PHYSICAL-DIMENSION-REF>**

**<SHORT-NAME>**CompuMethods**</SHORT-NAME>**

internal computations**</L-2>**

**<UNIT-REF BASE=**"Rte\_MCSD\_Units" **DEST=**"UNIT"**>** McInt\_Units\_DegreeCelsius**</UNIT-REF>**

**<SHORT-NAME>**PhysicalDimensions**</SHORT-NAME>**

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

**</COMPU-METHOD>**

...

41 of 179

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<SHORT-NAME>**McInt\_Units\_DegreeCelsius**</SHORT-NAME>**

**<PHYSICAL-DIMENSION-REF BASE=**"Rte\_MCSD\_PhysicalDimensions" **DEST=**" PHYSICAL-DIMENSION"**>**McInt\_PhysicalDimensions\_Temparature**</**

**<SHORT-NAME>**McInt\_CompuMethods\_Temperature\_C**</SHORT-NAME>**

**<L-2 L=**"EN"**>**Conversion from [◦C] at an interface to [K] for

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**-273.15**</OFFSET-SI-TO-UNIT>**

...

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

> **<ELEMENTS> <UNIT>**

**</UNIT>** ...

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**<DESC>**

**</DESC>**

**<COMPU-METHOD>**

**<ELEMENTS>**

... **</AR-PACKAGE> <AR-PACKAGE>**

...

...

<sup>2</sup> ...

<sup>10</sup> ...

<sup>13</sup> ...

<sup>16</sup> }

42 of 179

<sup>4</sup> { <sup>5</sup> ...

**<ELEMENTS> <SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

**</ELEMENTS> </AR-PACKAGE>**

<span id="page-41-0"></span>**3.1.6.6 Implementation in C**

<sup>1</sup> **#include** "Rte\_Plant.h"

<sup>12</sup> lTPlant = lQPlant;

**<PHYSICAL-DIMENSION>**

**</PHYSICAL-DIMENSION>**

**<LENGTH-EXP>**0**</LENGTH-EXP> <MASS-EXP>**0**</MASS-EXP> <TIME-EXP>**0**</TIME-EXP>**

**<CURRENT-EXP>**0**</CURRENT-EXP>**

**<TEMPERATURE-EXP>**1**</TEMPERATURE-EXP> <MOLAR-AMOUNT-EXP>**0**</MOLAR-AMOUNT-EXP>**

**<SHORT-NAME>**SwBaseTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

<sup>3</sup> FUNC (**void**, Plant\_CODE) plantRE\_func (**void**)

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

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<sup>9</sup> \*Rte\_Pim\_QEnv() = (lTenv - lTPlant) \* lEFactor \* lDt;

<sup>15</sup> Rte\_IWrite\_plantRE\_PlantTemperaturePPP\_T(lTPlant);

The Plant uses the MACRO, generated by the RTE generator, to write TP lant:

**<SHORT-NAME>**McInt\_PhysicalDimensions\_Temparature**</SHORT-NAME>**

**#include** "Rte\_Controller.h"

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

 /begin UNIT McInt\_Units\_DegreeCelsius "McInt\_Units\_DegreeCelsius"

"McInt\_CompuMethods\_Temperature\_C"

ECU\_ADDRESS 0xe000001c

 FORMAT "%.1f" PHYS\_UNIT "◦C" /end MEASUREMENT

EXTENDED\_SI

◦C"

◦C"

/end UNIT

"

/end UNIT

43 of 179

DERIVED

 LINEAR "%f" "

 "TPlant" FLOAT32\_IEEE

FUNC (**void**, Controller\_CODE) controllerRE\_func (**void**)

 /\* read input, define output variable \*/ float32 lT = Rte\_IRead\_ControllerRE\_TemperatureRPP\_T();

/\* store current error in PIM to make it measurable \*/

Using the McSupport file and the map file from the linker, an example A2L file was generated for this show case. The snippet below is an example only and could differ if

**Listing 3.27: A2L File**

...

...

 ... }

<span id="page-42-0"></span>**3.1.6.7 A2L File**

...

...

 0 0 -1E+32 1E+32

{

<sup>34</sup> COEFFS\_LINEAR 1 -273.15

<span id="page-43-0"></span>**3.1.6.8 Measurement and Calibration Tool**

<sup>36</sup> /end COMPU\_METHOD

<sup>37</sup> ...

4

44 of 179

of the micro controller

<sup>35</sup> REF\_UNIT McInt\_Units\_DegreeCelsius

not presented because this is not in the focus of this show case.

The A2L file is then used by a MC tool to measure TP lant. Of course, in addition to the A2L file a suitable ECU access[4](#page-43-1) must be available, to actually do measurement and calibration with the AUTOSAR system of this show case. However, the ECU access is

Below is a typical screen shot from a MC tool during an actual measurement and cali-

**Figure 3.12: Screenshot of a MC Tool**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-43-1"></span>for instance, a measurement and calibration service like XCP or a hardware access to the memory

bration task. You can see TP lant measured and displayed in degree Celsius.

<span id="page-44-0"></span>**3.1.7 Show cases in the Example**

**[shortName](#page-151-0)** Composition

<span id="page-44-2"></span>**properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CPT\_Controller **[type](#page-162-1)** [Controller](#page-46-1) **properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CPT\_Parameters **[type](#page-162-1)** [Parameters](#page-45-1) **properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CPT\_Environment **[type](#page-162-1)** [Environment](#page-50-0)

**Table 3.10: CompositionSwComponentType Composition**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-151-0)** CPT\_Plant **[type](#page-162-1)** [Plant](#page-48-0) **properties of [SwComponentPrototype](#page-162-0)**

**properties of the [component](#page-122-0)s**

45 of 179

<span id="page-44-1"></span>**3.1.7.1 CompositionSwComponentTypes**

**Common [CompositionSwComponentType](#page-121-0) attributes**

<span id="page-45-0"></span>**3.1.7.2 ParameterSwComponentTypes**

**[shortName](#page-151-0)** Parameters

**[shortName](#page-151-0)** ControllerPPP

**[providedInterface](#page-144-2)** [ControllerPIF](#page-52-1)

<span id="page-45-1"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**[shortName](#page-151-0)** DtPPP

**[providedInterface](#page-144-2)** [DtPIF](#page-54-1)

46 of 179

**[shortName](#page-151-0)** PlantPPP

**[providedInterface](#page-144-2)** [PlantPIF](#page-53-0)

**[shortName](#page-151-0)** EnvironmentPPP

**[providedInterface](#page-144-2)** [EnvironmentPIF](#page-54-0)

**[desc](#page-134-1)** Time of one time step

**properties of the [port](#page-163-1)s**

**Common [ParameterSwComponentType](#page-146-0) attributes**

**[desc](#page-134-1)** Type for providing the parameters to the ApplicationSwCompoments

**[desc](#page-134-1)** Port for providing the parameters for the controller

**[desc](#page-134-1)** Port for providing the parameters for the plant

**[desc](#page-134-1)** Port for providing the parameters for the environment

**Table 3.11: ParameterSwComponentType Parameters**

— AUTOSAR CONFIDENTIAL —

<span id="page-46-0"></span>**3.1.7.3 ApplicationSwComponentTypes**

**[shortName](#page-151-0)** TemperatureRPP

**[requiredInterface](#page-150-2)** [TemperatureSRIF](#page-55-1)

**[desc](#page-134-1)** Port to receive the temperature of the plant

**[desc](#page-134-1)** Port to get the parameters for the controller

**[desc](#page-134-1)** Port to get delta t, i.e. time of one time step

**Table 3.12: ApplicationSwComponentType Controller**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[internalBehavior](#page-121-2)** [ControllerInternalBehavior](#page-47-0)

**[desc](#page-134-1)** Port for sending out the current output by this controller

**[shortName](#page-151-0)** Controller

<span id="page-46-1"></span>**properties of [RPortPrototype](#page-150-1)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**[shortName](#page-151-0)** DtRPP

**[requiredInterface](#page-150-2)** [DtPIF](#page-54-1)

47 of 179

**[shortName](#page-151-0)** CurrentPPP

**[providedInterface](#page-144-2)** [CurrentSRIF](#page-55-2)

**[shortName](#page-151-0)** ControllerParamsRPP

**[requiredInterface](#page-150-2)** [ControllerPIF](#page-52-1)

**properties of the [port](#page-163-1)s**

**Common [ApplicationSwComponentType](#page-120-0) attributes**

**Common [SwcInternalBehavior](#page-169-1) attributes**

<span id="page-47-0"></span>**properties of [VariableDataPrototype](#page-178-0)**

**properties of the arTypedPerInstaceMemorys properties of [VariableDataPrototype](#page-178-0)**

**[type](#page-121-1)** [Temperature\\_K](#page-57-0)

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [CODE](#page-65-1)

**[shortName](#page-151-0)** ControllerRE **[symbol](#page-157-2)** controllerRE\_func

**[shortName](#page-151-0)** controller100ms **[startOnEvent](#page-150-0)** [ControllerRE](#page-47-1)

**[shortName](#page-151-0)** ESum

**[type](#page-121-1)** [ESum](#page-58-0) **[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [CODE](#page-65-1)

**[shortName](#page-151-0)** E

**properties of the [runnable](#page-173-0)s**

**properties of the [event](#page-170-1)s**

**properties of [TimingEvent](#page-176-4)**

**[period](#page-176-5)** 0.1

**properties of [RunnableEntity](#page-153-0)**

**[desc](#page-134-1)**

48 of 179

**[shortName](#page-151-0)** ControllerInternalBehavior

**properties of [implicitInterRunnableVariable](#page-171-0)s / [explicitInterRunnableVariable](#page-171-1)s**

**Table 3.13: SwcInternalBehavior ControllerInternalBehavior**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-47-1"></span>Measurement point for the control error, the deviation between set point and acutal temperature of the plant, in the current time step

**[desc](#page-134-1)** Internal state of the controller: the sum of control errors

**Common [ApplicationSwComponentType](#page-120-0) attributes**

**[desc](#page-134-1)** Port to receive the current from the controller

**[desc](#page-134-1)** Port to get the parameters for the plant

**[desc](#page-134-1)** Port to receive the tempertature of the environment

**Table 3.14: ApplicationSwComponentType Plant**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Port to get delta t, i.e. time of one time step

**[desc](#page-134-1)** Port for sending out the estimated temperature of the plant

**[shortName](#page-151-0)** Plant

<span id="page-48-0"></span>**properties of [RPortPrototype](#page-150-1)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**[shortName](#page-151-0)** DtRPP

**[requiredInterface](#page-150-2)** [DtPIF](#page-54-1)

49 of 179

**[shortName](#page-151-0)** CurrentRPP

**[requiredInterface](#page-150-2)** [CurrentSRIF](#page-55-2)

**[shortName](#page-151-0)** PlantTemperaturePPP

**[providedInterface](#page-144-2)** [TemperatureSRIF](#page-55-1)

**[shortName](#page-151-0)** PlantParamsRPP

**[shortName](#page-151-0)** EnvTemperatureRPP

**[requiredInterface](#page-150-2)** [TemperatureSRIF](#page-55-1)

**[internalBehavior](#page-121-2)** [PlantInternalBehavior](#page-49-0)

**[requiredInterface](#page-150-2)** [PlantPIF](#page-53-0)

**Common [SwcInternalBehavior](#page-169-1) attributes**

**properties of [VariableDataPrototype](#page-178-0)**

**[shortName](#page-151-0)** QPlant

**[type](#page-121-1)** [Energy](#page-58-1) **[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [CODE](#page-65-1)

**[shortName](#page-151-0)** QHeater

**[type](#page-121-1)** [Energy](#page-58-1) **[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0)

**properties of [VariableDataPrototype](#page-178-0)**

**[swAddrMethod](#page-165-0)** [VAR](#page-65-2)

**[shortName](#page-151-0)** QEnv

**[type](#page-121-1)** [Energy](#page-58-1) **[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [CODE](#page-65-1)

**properties of the [runnable](#page-173-0)s**

**properties of the [event](#page-170-1)s**

**properties of [TimingEvent](#page-176-4)**

**[period](#page-176-5)** 0.1

**properties of [RunnableEntity](#page-153-0)**

**[shortName](#page-151-0)** plantRE

**[symbol](#page-157-2)** plantRE\_func

**[shortName](#page-151-0)** plant100ms **[startOnEvent](#page-150-0)** [plantRE](#page-49-1)

**properties of the arTypedPerInstaceMemorys properties of [VariableDataPrototype](#page-178-0)**

**[desc](#page-134-1)**

**[desc](#page-134-1)**

**[desc](#page-134-1)**

50 of 179

**[shortName](#page-151-0)** PlantInternalBehavior

time step

**properties of [implicitInterRunnableVariable](#page-171-0)s / [explicitInterRunnableVariable](#page-171-1)s**

plant in the current time step.

<span id="page-49-1"></span>environment in the current time step.

**Table 3.15: SwcInternalBehavior PlantInternalBehavior**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-49-0"></span>Internal state of the plant: the stored eneregy quantity in the current

Measurement point for heat flow between the electrical heater and the

Measurement point for heat flow between the plant and the

**Common [ApplicationSwComponentType](#page-120-0) attributes**

**[shortName](#page-151-0)** EnvTemperaturePPP

**[providedInterface](#page-144-2)** [TemperatureSRIF](#page-55-1)

**[shortName](#page-151-0)** EnvParamsRPP

**[requiredInterface](#page-150-2)** [EnvironmentPIF](#page-54-0)

**[desc](#page-134-1)** Port to send out the temperature of the environment

**[desc](#page-134-1)** Port to get the parameters for the environment

**[desc](#page-134-1)** Port to get delta t, i.e. time of one time step

**Table 3.16: ApplicationSwComponentType Environment**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[internalBehavior](#page-121-2)** [EnvironmentInternalBehavior](#page-51-0)

**[shortName](#page-151-0)** Environment

<span id="page-50-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**[shortName](#page-151-0)** DtRPP

**[requiredInterface](#page-150-2)** [DtPIF](#page-54-1)

51 of 179

**Common [SwcInternalBehavior](#page-169-1) attributes**

**properties of [VariableDataPrototype](#page-178-0)**

**[shortName](#page-151-0)** Seed

**[type](#page-121-1)** uint32 **[swImplPolicy](#page-166-1)** [standard](#page-169-2)

**[swAddrMethod](#page-165-0)** [CODE](#page-65-1)

**[shortName](#page-151-0)** TEnv

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[type](#page-121-1)** [Temperature\\_C](#page-56-1)

**properties of the arTypedPerInstaceMemorys properties of [VariableDataPrototype](#page-178-0)**

**[type](#page-121-1)** [Temperature\\_C](#page-56-1)

<span id="page-51-1"></span>profile

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [CODE](#page-65-1)

**[shortName](#page-151-0)** THighLimit

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [CODE](#page-65-1)

**properties of the [runnable](#page-173-0)s**

**properties of the [event](#page-170-1)s**

**properties of [TimingEvent](#page-176-4)**

**properties of [RunnableEntity](#page-153-0)**

**[shortName](#page-151-0)** envRE **[symbol](#page-157-2)** envRE\_func

**[shortName](#page-151-0)** env100ms **[startOnEvent](#page-150-0)** [envRE](#page-51-1) **[period](#page-176-5)** 0.1

**properties of [VariableDataPrototype](#page-178-0)**

**[desc](#page-134-1)**

**[desc](#page-134-1)**

52 of 179

**[shortName](#page-151-0)** EnvironmentInternalBehavior

**properties of [implicitInterRunnableVariable](#page-171-0)s / [explicitInterRunnableVariable](#page-171-1)s**

**[desc](#page-134-1)** Internal state of the environment: the temperture of the environment

**Table 3.17: SwcInternalBehavior EnvironmentInternalBehavior**

— AUTOSAR CONFIDENTIAL —

random number generation

<span id="page-51-0"></span>Internal state of the environment: the current seed for the (pseudo)

Measurement point for the upper limit of the generated temperature

<span id="page-52-0"></span>**3.1.7.4 ParameterInterfaces**

**properties of the [parameter](#page-145-2)s**

**Common [ParameterInterface](#page-145-0) attributes [shortName](#page-151-0)** ControllerPIF

<span id="page-52-1"></span>**properties of [ParameterDataPrototype](#page-145-1)**

**[type](#page-121-1)** [Temperature\\_C](#page-56-1)

**properties of [ParameterDataPrototype](#page-145-1)**

**[type](#page-121-1)** [Amplification](#page-57-1)

**properties of [ParameterDataPrototype](#page-145-1)**

**[shortName](#page-151-0)** ctrl\_MaxESum

**[type](#page-121-1)** [ESum](#page-58-0) **[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2) **[swAddrMethod](#page-165-0)** [CALIB](#page-65-3)

53 of 179

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2) **[swAddrMethod](#page-165-0)** [CALIB](#page-65-3)

**[shortName](#page-151-0)** ctrl\_SetPoint

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2) **[swAddrMethod](#page-165-0)** [CALIB](#page-65-3)

**[shortName](#page-151-0)** ctrl\_K

**[desc](#page-134-1)** Interface with all parameters for the controller

**[desc](#page-134-1)** Set point for the temperature of the plant

**[desc](#page-134-1)** Amplification factor for the I-controller

**[desc](#page-134-1)** Upper limit of the integal part of the I-controller

**Table 3.18: ParameterInterface ControllerPIF**

— AUTOSAR CONFIDENTIAL —

**Common [ParameterInterface](#page-145-0) attributes**

<span id="page-53-0"></span>**properties of [ParameterDataPrototype](#page-145-1)**

**[shortName](#page-151-0)** plnt\_EnvFactor

**[type](#page-121-1)** [EnvFactor](#page-57-2) **[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2) **[swAddrMethod](#page-165-0)** [CALIB](#page-65-3)

**properties of [ParameterDataPrototype](#page-145-1)**

**[shortName](#page-151-0)** plnt\_HeaterFactor

**[type](#page-121-1)** [HeaterFactor](#page-58-2) **[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2) **[swAddrMethod](#page-165-0)** [CALIB](#page-65-3)

**[desc](#page-134-1)** Interface with all parameters for the plant

heater

**[desc](#page-134-1)** Proportionality factor for the heat flow between plant and environment

**[desc](#page-134-1)** Proportionality factor for the heat flow between plant and the electrical

**Table 3.19: ParameterInterface PlantPIF**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-151-0)** PlantPIF

**properties of the [parameter](#page-145-2)s**

54 of 179

The maximal temperature diffenrence of the environment in one time

Distance of the upper limit from the lower limit for the generated

**Common [ParameterInterface](#page-145-0) attributes [shortName](#page-151-0)** EnvironmentPIF

<span id="page-54-0"></span>**properties of [ParameterDataPrototype](#page-145-1)**

**[shortName](#page-151-0)** env\_TLowLimit

**[type](#page-121-1)** [Temperature\\_C](#page-56-1)

**properties of [ParameterDataPrototype](#page-145-1)**

**[shortName](#page-151-0)** env\_TStepSize

**[type](#page-121-1)** [Temperature\\_K](#page-57-0)

**properties of [ParameterDataPrototype](#page-145-1)**

**[type](#page-121-1)** [Temperature\\_K](#page-57-0)

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2) **[swAddrMethod](#page-165-0)** [CALIB](#page-65-3)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-1)**

**[desc](#page-134-1)** Scheduling time of the components

**[shortName](#page-151-0)** DtPIF **properties of the [parameter](#page-145-2)s**

**[shortName](#page-151-0)** Dt

**[type](#page-121-1)** [Time](#page-59-0) **[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2) **[swAddrMethod](#page-165-0)** [CALIB](#page-65-3)

**[shortName](#page-151-0)** env\_THighLimitDistance

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2) **[swAddrMethod](#page-165-0)** [CALIB](#page-65-3)

step

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2) **[swAddrMethod](#page-165-0)** [CALIB](#page-65-3)

**properties of the [parameter](#page-145-2)s**

**[desc](#page-134-1)**

**[desc](#page-134-1)**

55 of 179

**[desc](#page-134-1)** Interface with all parameters for the environment

**[desc](#page-134-1)** Lower limit of the generated temeprature profile

temeprature profile.

<span id="page-54-1"></span>**Table 3.20: ParameterInterface EnvironmentPIF**

**Table 3.21: ParameterInterface DtPIF**

— AUTOSAR CONFIDENTIAL —

<span id="page-55-0"></span>**3.1.7.5 SenderReceiverInterfaces**

**properties of the dataElementss**

**[shortName](#page-151-0)** T

**[swAddrMethod](#page-165-0)** [VAR](#page-65-2)

**Common [SenderReceiverInterface](#page-157-0) attributes**

**[desc](#page-134-1)** Interface type for transferring temperatures in [◦C]

**[desc](#page-134-1)** Interface type for transferring a current in [mA]

<span id="page-55-2"></span>**Table 3.22: SenderReceiverInterface TemperatureSRIF**

**Table 3.23: SenderReceiverInterface CurrentSRIF**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-151-0)** TemperatureSRIF

<span id="page-55-1"></span>**properties of [VariableDataPrototype](#page-178-0)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0)

**[shortName](#page-151-0)** CurrentSRIF

**properties of [VariableDataPrototype](#page-178-0)**

**[type](#page-121-1)** [Current](#page-56-2) **[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0)

**properties of the dataElementss**

**[shortName](#page-151-0)** I

**[swAddrMethod](#page-165-0)** [VAR](#page-65-2)

56 of 179

**[type](#page-121-1)** [Temperature\\_C](#page-56-1)

**Common [SenderReceiverInterface](#page-157-0) attributes**

**[compuDenominator](#page-124-3)**

**[compuDenominator](#page-124-3)**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0 + 1000 ∗ Internal 1

−273.15 + 1 ∗ Internal 1

<span id="page-56-0"></span>**3.1.7.6 ApplicationDataTypes, Category VALUE**

**[desc](#page-134-1)** Type for a temperature in [◦C]

**direction** [compuInternalToPhys](#page-124-1)

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [compuNumerator](#page-124-2) /**

<span id="page-56-2"></span>**Table 3.24: ApplicationDataType Temperature\_C**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [compuNumerator](#page-124-2) /**

**Table 3.25: ApplicationDataType Current**

— AUTOSAR CONFIDENTIAL —

- - - P hys =

- - - P hys =

**Common [ApplicationDataType](#page-118-1) attributes**

<span id="page-56-1"></span>**[shortName](#page-151-0)** Temperature\_C

**[unit](#page-168-0)** [DegreeCelsius](#page-60-1)

**Common [ApplicationDataType](#page-118-1) attributes**

**[desc](#page-134-1)** Type for the current in [mA]

**direction** [compuInternalToPhys](#page-124-1)

**[shortName](#page-151-0)** Current **[category](#page-134-0)** VALUE

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[unit](#page-168-0)** [MilliAmpere](#page-60-2)

**[category](#page-134-0)** LINEAR

**[category](#page-134-0)** VALUE

**Range**

**Range**

57 of 179

**Conversion**

**Conversion**

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0)

**[category](#page-134-0)** LINEAR

**Common [ApplicationDataType](#page-118-1) attributes**

**[desc](#page-134-1)** Type for the environt factor in [J/Ks]

<span id="page-57-0"></span>**Table 3.26: ApplicationDataType EnvFactor**

<span id="page-57-1"></span>**Table 3.27: ApplicationDataType Temperature\_K**

**Table 3.28: ApplicationDataType Amplification**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Type for an amplification factor in a controller in [mA/Ks]

**[unit](#page-168-0)** [MilliAmperePerKelvinSecond](#page-61-1)

**[unit](#page-168-0)** [JoulePerKelvinSecond](#page-61-0)

<span id="page-57-2"></span>**[shortName](#page-151-0)** EnvFactor **[category](#page-134-0)** VALUE

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0)

**[category](#page-134-0)** IDENTICAL

**Common [ApplicationDataType](#page-118-1) attributes**

**[shortName](#page-151-0)** Temperature\_K

**[desc](#page-134-1)** Type for a temperature in [K]

**[category](#page-134-0)** VALUE

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[unit](#page-168-0)** [Kelvin](#page-60-3)

**[category](#page-134-0)** IDENTICAL

**Common [ApplicationDataType](#page-118-1) attributes**

**[shortName](#page-151-0)** Amplification

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0)

**[category](#page-134-0)** IDENTICAL

**direction** -

**[category](#page-134-0)** VALUE

**direction** -

**direction** -

**Range**

**Range**

**Range**

58 of 179

**Conversion**

**Conversion**

**Common [ApplicationDataType](#page-118-1) attributes**

**[desc](#page-134-1)** Type for energy [J]

<span id="page-58-1"></span>**[shortName](#page-151-0)** Energy **[category](#page-134-0)** VALUE

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[unit](#page-168-0)** [Joule](#page-60-4)

**[category](#page-134-0)** IDENTICAL

**Common [ApplicationDataType](#page-118-1) attributes**

<span id="page-58-0"></span>**Table 3.29: ApplicationDataType Energy**

**Table 3.30: ApplicationDataType ESum**

heater to a thermal energy storage in [J/mAs]

**Table 3.31: ApplicationDataType HeaterFactor**

— AUTOSAR CONFIDENTIAL —

<span id="page-58-2"></span>Type of a proportionality factor for the heat flow from an electrical

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Type for the sum of control errors of an I controller in [Ks]

**direction** -

**[shortName](#page-151-0)** ESum **[category](#page-134-0)** VALUE

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[unit](#page-168-0)** [KelvinSecond](#page-61-2)

**[category](#page-134-0)** IDENTICAL

**Common [ApplicationDataType](#page-118-1) attributes**

**[shortName](#page-151-0)** HeaterFactor **[category](#page-134-0)** VALUE

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0)

**[category](#page-134-0)** IDENTICAL

**direction** -

**[unit](#page-168-0)** [JoulePerMilliAmpereSecond](#page-61-3)

**direction** -

**Range**

**Range**

**[desc](#page-134-1)**

**Range**

59 of 179

**Conversion**

**Conversion**

**Common [ApplicationDataType](#page-118-1) attributes**

**[desc](#page-134-1)** Type for time in [s]

**[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[unit](#page-168-0)** [Second](#page-61-4)

**[category](#page-134-0)** IDENTICAL

**Table 3.32: ApplicationDataType Time**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-59-0"></span>**[shortName](#page-151-0)** Time **[category](#page-134-0)** VALUE

**direction** -

**Range**

60 of 179

<span id="page-60-0"></span>**3.1.7.7 Units**

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

61 of 179

**[shortName](#page-151-0)** MilliAmpere

**[displayName](#page-176-1)** mA **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1000.0 **[physicalDimension](#page-177-1)** [Current](#page-62-2)

**[shortName](#page-151-0)** Joule **[displayName](#page-176-1)** J **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0 **[physicalDimension](#page-177-1)** [Energy](#page-62-1)

**[shortName](#page-151-0)** Kelvin **[displayName](#page-176-1)** K **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0

**[shortName](#page-151-0)** DegreeCelsius

**[physicalDimension](#page-177-1)** [Temperature](#page-64-0)

**[physicalDimension](#page-177-1)** [Temperature](#page-64-0)

<span id="page-60-3"></span><span id="page-60-1"></span>**Table 3.33: Unit DegreeCelsius**

<span id="page-60-4"></span>**Table 3.34: Unit Kelvin**

<span id="page-60-2"></span>**Table 3.35: Unit Joule**

**Table 3.36: Unit MilliAmpere**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[displayName](#page-176-1)** ◦C **[offsetSiToUnit](#page-176-2)** -273.15 **[factorSiToUnit](#page-176-3)** 1.0

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

62 of 179

**[shortName](#page-151-0)** Second **[displayName](#page-176-1)** s **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0 **[physicalDimension](#page-177-1)** [Time](#page-63-2)

**[displayName](#page-176-1)** J/Ks **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0

**[displayName](#page-176-1)** J/mAs **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 0.001

**[displayName](#page-176-1)** mA/Ks **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1000.0

**[shortName](#page-151-0)** KelvinSecond

**[physicalDimension](#page-177-1)** [TemperatureTime](#page-64-1)

**[shortName](#page-151-0)** JoulePerKelvinSecond

**[physicalDimension](#page-177-1)** [EnergyPerTemperatureTime](#page-63-0)

**[shortName](#page-151-0)** JoulePerMilliAmpereSecond

**[physicalDimension](#page-177-1)** [EnergyPerCurrentTime](#page-63-1)

**[shortName](#page-151-0)** MilliAmperePerKelvinSecond

**[physicalDimension](#page-177-1)** [CurrentPerTemperatureTime](#page-62-3)

<span id="page-61-2"></span><span id="page-61-0"></span>**Table 3.37: Unit KelvinSecond**

<span id="page-61-3"></span>**Table 3.38: Unit JoulePerKelvinSecond**

<span id="page-61-1"></span>**Table 3.39: Unit JoulePerMilliAmpereSecond**

<span id="page-61-4"></span>**Table 3.40: Unit MilliAmperePerKelvinSecond**

**Table 3.41: Unit Second**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

— AUTOSAR CONFIDENTIAL —

**[displayName](#page-176-1)** Ks **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0

<span id="page-62-0"></span>**3.1.7.8 PhysicalDimensions**

**Common [PhysicalDimension](#page-148-0) attributes**

**Common [PhysicalDimension](#page-148-0) attributes**

**Common [PhysicalDimension](#page-148-0) attributes**

**[currentExp](#page-148-1)** 1 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 0 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** -1 **[timeExp](#page-148-7)** -1

63 of 179

**[shortName](#page-151-0)** CurrentPerTemperatureTime

**[shortName](#page-151-0)** Current **[currentExp](#page-148-1)** 1 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 0 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 0 **[timeExp](#page-148-7)** 0

<span id="page-62-2"></span>**Table 3.42: PhysicalDimension Energy**

<span id="page-62-3"></span>**Table 3.43: PhysicalDimension Current**

**Table 3.44: PhysicalDimension CurrentPerTemperatureTime**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-62-1"></span>**[shortName](#page-151-0)** Energy **[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 2 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 1 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 0 **[timeExp](#page-148-7)** -2

**Common [PhysicalDimension](#page-148-0) attributes**

**Common [PhysicalDimension](#page-148-0) attributes**

**Common [PhysicalDimension](#page-148-0) attributes**

**[shortName](#page-151-0)** Time **[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 0 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 0 **[timeExp](#page-148-7)** 1

64 of 179

**[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 2 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 1 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** -1 **[timeExp](#page-148-7)** -3

**[shortName](#page-151-0)** EnergyPerTemperatureTime

<span id="page-63-1"></span>**[currentExp](#page-148-1)** -1 **[lengthExp](#page-148-2)** 2 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 1 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 0 **[timeExp](#page-148-7)** -3

**[shortName](#page-151-0)** EnergyPerCurrentTime

<span id="page-63-0"></span>**Table 3.45: PhysicalDimension EnergyPerCurrentTime**

<span id="page-63-2"></span>**Table 3.46: PhysicalDimension EnergyPerTemperatureTime**

**Table 3.47: PhysicalDimension Time**

— AUTOSAR CONFIDENTIAL —

**Common [PhysicalDimension](#page-148-0) attributes**

**[shortName](#page-151-0)** Temperature

**Common [PhysicalDimension](#page-148-0) attributes**

**[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 0 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 1 **[timeExp](#page-148-7)** 1

65 of 179

**[shortName](#page-151-0)** TemperatureTime

<span id="page-64-1"></span>**Table 3.48: PhysicalDimension Temperature**

**Table 3.49: PhysicalDimension TemperatureTime**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-64-0"></span>**[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 0 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 1 **[timeExp](#page-148-7)** 0

<span id="page-65-0"></span>**3.1.7.9 SwAddrMethods**

**[memoryAllocation-](#page-158-2)**

**[sectionInitializa-](#page-158-3)**

**[tionPolicy](#page-158-3)**

**Common [SwAddrMethod](#page-158-0) attributes [shortName](#page-151-0)** VAR

**[sectionType](#page-158-1)** [var](#page-142-0)

**[option](#page-158-4)** safetyQM

**Common [SwAddrMethod](#page-158-0) attributes [shortName](#page-151-0)** CALIB

**[sectionType](#page-158-1)** [var](#page-142-0)

**[option](#page-158-4)** safetyQM

**Common [SwAddrMethod](#page-158-0) attributes [shortName](#page-151-0)** CODE

**[sectionType](#page-158-1)** [var](#page-142-0)

**[option](#page-158-4)** safetyQM

**[memoryAllocation-](#page-158-2)**

**[sectionInitializa-](#page-158-3)**

**[tionPolicy](#page-158-3)**

66 of 179

**[memoryAllocation-](#page-158-2)**

**[sectionInitializa-](#page-158-3)**

**[tionPolicy](#page-158-3)**

**[desc](#page-134-1)** Memory section for variables

**[KeywordPolicy](#page-158-2)** [addrMethodShortName](#page-141-0)

**[KeywordPolicy](#page-158-2)** [addrMethodShortName](#page-141-0)

**[desc](#page-134-1)** Memory section for code

**[KeywordPolicy](#page-158-2)** [addrMethodShortName](#page-141-0)

-

-

<span id="page-65-2"></span>-

**[desc](#page-134-1)** Memory section for calibration parameters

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

the [DataPrototype](#page-127-0) is used.

67 of 179

software components to the mechanical components in the vehicle.

<span id="page-66-1"></span>**3.2.1 General Objectives of the Model Structure**

Since the show case is focusing on measurement and calibration only a minimal system model is provided. Hereby the file Pprj\_EcuDescr\_U\_SystemNodeStub.arxml defines the [System](#page-174-0) SystemU\_EcuDescr of [category](#page-134-0) ECU\_SYSTEM\_DESCRIPTION which contains only the [RootSwCompositionPrototype](#page-152-0). The file Pprj\_EcuDescr\_U.arxml contains the according [CompositionSwComponentType](#page-121-0) describing the hierarchical top-level-composition of software components shown in table [SystemURootCompo-](#page-80-0)

The file Pprj\_EcuExtract\_U\_SystemNodeStub.arxml defines the [System](#page-174-0) SystemU\_System of [category](#page-134-0) ECU\_EXTRACT which contains only the [RootSwCom](#page-152-0)[positionPrototype](#page-152-0) SystemU referencing the ECU Flat Map and the flat toplevel-composition [SystemU\\_Root](#page-80-1). The file Pprj\_EcuExtract\_U.arxml contains the according [CompositionSwComponentType](#page-121-0) describing the flat top-level-

Please note that the flat top-level-composition uses the identical software component types as the hierarchical top-level-composition. Therefore an identification of component and data instances in the hierarchical software component structure or in the flat

composition of software components shown in table [SystemU\\_Root](#page-80-1).

structure requires the correct iteration from the according [System](#page-174-0) nodes.

The file Pprj\_EcuExtract\_U\_FlatMap.arxml contains the ECU Flat Map.

The ECU Flat Map is utilized to assign unique and comprehensible names to all [DataPrototype](#page-127-0)s representing measurements and characteristics. This is important

The applied strategy for the creation of a [FlatInstanceDescriptor](#page-132-0).[shortName](#page-151-0) is to shorten it to the [shortName](#page-151-0) of the [DataPrototype](#page-127-0) when only a single instance of

<span id="page-66-4"></span><sup>5</sup>Calibration engineers in this context means the engineers working with measurement and calibration tooling e.g. to determine the correct calibration parameter values in order to adopt functionality in the

— AUTOSAR CONFIDENTIAL —

<span id="page-67-0"></span>**3.2.1.3 Data Types and Data Objects**

and the most important CompuMethod [category](#page-134-0)s are

of [category](#page-134-0)

• BOOLEAN

• VALUE

• CURVE

• COM\_AXIS

• LINEAR

68 of 179

• TEXTTABLE

Pprj\_DataDictionary.arxml.

• MAP

The components are designed top down coming from the physical function down to the implementation in the target programming language C. Hereby the interfaces of Software Components are typically typed with [ApplicationDataType](#page-118-1)s in order to describe the physical meaning of the [DataPrototype](#page-127-0)s. The only exceptions are the interfaces to AUTOSAR Services which are typed by [ImplementationDataType](#page-135-0)s directly as those are standardized. [ApplicationPrimitiveDataType](#page-119-0)s are mainly

In case of LINEAR conversions it is supported to differentiate the [Unit](#page-176-0) used for the implemented calculations and an additional [Unit](#page-176-0) used in the MCD system. This relationship of such [Unit](#page-176-0)s are expressed with [UnitGroup](#page-177-2)s. The [ARElement](#page-115-2)s are structured in a way to support the common usage of elements relevant for the interface description up to the level of [Port-](#page-149-1)[Interface](#page-149-1)s by several Component Descriptions. Those elements are located under Tier1/ARPlatform1/DataDictionary/<KindPackage> in the file

The [CompuMethod](#page-124-0)s and [DataConstr](#page-126-1)s are exclusively used by one [Application-](#page-119-0)[PrimitiveDataType](#page-119-0). The possible reuse between [ApplicationPrimitive-](#page-119-0)[DataType](#page-119-0)s supported by AUTOSAR is not used in this model structure. When such a [ApplicationDataType](#page-118-1) is defined the intended mapping to the reasonable [Imple](#page-135-0)[mentationDataType](#page-135-0) is already considered in order to get an optimal usage of the possible range of the [ImplementationDataType](#page-135-0). Nevertheless, the several physical meanings are **not** reflected by the definition of individual [ImplementationDataType](#page-135-0) but only the standardized Platform Types [\[4\]](#page-5-3) are used to describe primitives on implementation level. This has the effect that the RTE APIs are typed by the standardized Platform Types in cases of primitives and arrays of primitives. Only structure types are getting observable in the types of RTE APIs. This approach allows the direct usage of data read from RTE in mathematical or interpolation libraries without any type cast.

The memory allocation of the data objects is controlled by the usage of [SwAd](#page-158-0)[drMethod](#page-158-0)s. Those are defined for [ParameterDataPrototype](#page-145-1)s and [Variable-](#page-178-0)[DataPrototype](#page-178-0)s on level of the [PortInterface](#page-149-1)s. A few examples are shown in

— AUTOSAR CONFIDENTIAL —

the chapter [3.2.2.17](#page-113-0) for the basic uses cases like calibration parameter, normal data

The show case contains description for axis, curves and maps which are in AUTOSAR so called compound primitives. In order to understand the structure and the defined attributes in the example it is helpful to understand how such objects are described in AUTOSAR. For this it is necessary to look at the hierarchy of [Applica](#page-118-1)[tionDataType](#page-118-1)s, [DataPrototype](#page-127-0)s, [PortPrototype](#page-149-0)s, [SwComponentType](#page-163-0)s and

Figure [3.13](#page-68-2) is based on the example of the [ApplicationPrimitiveDataType](#page-119-0) [Map\\_Time\\_Lnr\\_s\\_uint16](#page-105-1). It shows the relationships between the [Application-](#page-119-0)

<span id="page-68-2"></span>**Figure 3.13: ApplicationPrimitiveDataType of category MAP and its group axes**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-68-1"></span>**3.2.1.5 Axis, Curves and Maps on ApplicationDataType level**

• in turn the properties of a matching working point

and code.

[FlatMap](#page-133-0).

• MAP itself

69 of 179

<span id="page-68-0"></span>**3.2.1.4 Axis, Curves and Maps**

[PrimitiveDataType](#page-119-0)s describing the

• its axis being a group axis

The [ApplicationPrimitiveDataType](#page-119-0) [Map\\_Time\\_Lnr\\_s\\_uint16](#page-105-1) defines a data type for a MAP with group axes. The physical meaning and range of the contained values is described with the [ApplicationPrimitiveDataType](#page-119-0) [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-100-0). It is referenced with the [valueAxis-](#page-168-1)[DataType](#page-168-1) attribute. This means it's a value in the range 0 .. 8191.875 [second] with

The referenced [ApplicationPrimitiveDataType](#page-119-0) in the role [valueAxis-](#page-168-1)[DataType](#page-168-1) represents the primitive data type of the value axis within a compound primitive (e.g. CURVE, MAP). It supersedes CompuMethod, Unit, and BaseType. In the particular example, the [valueAxisDataType](#page-168-1) provides the properties of the primitive elements of the CURVE or MAP via a [valueAxisDataType](#page-168-1) reference to an [Ap-](#page-119-0)

Thereby, despite being set, the value of [swCalibrationAccess](#page-166-0) of the referenced [ApplicationPrimitiveDataType](#page-119-0) is meaningless for the using CURVE and MAP. Note: The referenced data type needs to be a real primitive (typically of category

The [ApplicationPrimitiveDataType](#page-119-0) of the CURVE and MAP can additionally define [SwDataDefProps](#page-164-0) which are relevant for the whole compound primitive. Currently

• [swCalibrationAccess](#page-166-0) (but will be refined on [DataPrototype](#page-127-0) level)

ties of [ImplementationDataType](#page-135-0) and [SwBaseType](#page-161-3) are described.

Further on, via the [dataTypeMapping](#page-137-0) of the using software component, the proper-

As axes of the MAP two group axes are used. The properties of the group axes are described by two [ApplicationPrimitiveDataType](#page-119-0)s of category COM\_AXIS. The attribute [swAxisIndex](#page-162-2) indicates for which dimension the group axis applies (1 = X, 2 = Y). With the attribute [sharedAxisType](#page-158-5) the reference to the [ApplicationPrimi-](#page-119-0)

In the example, the group axis [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-102-1) defines the the applicable minimum and maximum number of axis points. Additionally the [inputVariableType](#page-159-0) reference to the [ApplicationPrimitiveDataType](#page-119-0) [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-98-1) defines the properties of the

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

[plicationPrimitiveDataType](#page-119-0). This in turn defines the attributes:

the resolution of 0.125 [second].

• [dataConstr](#page-165-1)

• [compuMethod](#page-165-2)

• [unit](#page-168-0)

• [displayFormat](#page-165-3)

• [swCalibrationAccess](#page-166-0)

• [swCalprmAxisSet](#page-166-2)

• [swRecordLayout](#page-167-0)

70 of 179

VALUE. Category BOOLEAN is also supported).

the following attributes are used in the example:

[tiveDataType](#page-119-0) describing the axis is defined.

input value for the axis. This in turn corresponds to the values stored as axis point.

Please note, the above mentioned properties are defined on the level of [Applica](#page-118-1)[tionDataType](#page-118-1)s and so far not any data instance implementing such properties ex-

<span id="page-70-0"></span>**3.2.1.6 Axis, Curves and Maps on DataPrototype and SwComponentPrototype**

<span id="page-70-1"></span>**Figure 3.14: Instantiation of a MAP and its group axes**

Figure [3.14](#page-70-1) shows the instantiation of the [ApplicationPrimitiveDataType](#page-119-0) [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-102-1), [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-103-0), and [Map\\_Time\\_Lnr\\_s\\_uint16](#page-105-1) up to the level of the [CompositionSwComponentType](#page-121-0)

Thereby [ParameterDataPrototype](#page-145-1)s are typed by the mentioned [Application-](#page-119-0)[PrimitiveDataType](#page-119-0)s. Each [ParameterDataPrototype](#page-145-1) is owned by an own [Pa](#page-145-0)[rameterInterface](#page-145-0). This offers the most flexibility to instantiate the map and axes independently from each other. On the level of the [ParameterDataPrototype](#page-145-1) additionally the [swCalibrationAccess](#page-166-0) and the [swAddrMethod](#page-165-0) is defined. Further on,

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The same principle applies for the group axis [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-103-0).

ists. This requires an instantiation of such [ApplicationDataType](#page-118-1)s.

**3.2.1.6.1 Instantiation of Axis, Curves and Maps**

**level**

[Pcpt\\_CMscB](#page-83-0).

71 of 179

the [ParameterSwComponentType](#page-146-0) [CMscB\\_par](#page-86-0) defines three [PPortPrototype](#page-144-0)s

Please note that a group axes of a curve or map are not necessarily provided by the same [ParameterSwComponentType](#page-146-0) as the one providing the curve or map. This case is illustrated with the map [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-91-1) using the group axes [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-2) provided by [CMscD\\_par](#page-85-1) and [Co-](#page-91-3)

Consider a software component that uses curves and maps with group axes. It is than required to denote which instance of curve and map uses which instance of a group

• [SwcInternalBehavior](#page-169-1).[instantiationDataDefProps](#page-172-0).[swDataDef-](#page-136-0)

Inside one software component it's very unlikely, that the same curve or map is used with different axes by different [RunnableEntity](#page-153-0)s (note that this cannot be expressed by ASAM MCD-2MC, also) . Therefore, in this show case the second ability is used. This avoids the risk of inconsistencies when several [RunnableEntity](#page-153-0)s are defining

The according [instantiationDataDefProps](#page-172-0).[parameterInstance](#page-136-1) references the map instance in the scope of the [SwComponentType](#page-163-0) and the [swDataDef-](#page-136-0)[Props](#page-136-0).[swCalprmAxisSet](#page-166-2).[swCalprmAxis](#page-162-3).[swCalprmAxisTypeProps](#page-162-4).[swCal](#page-159-1)[prmRef](#page-159-1) references the applied group axes with the according [SwCalprmAxis](#page-161-4).[swAx-](#page-162-2)

**Listing 3.28: Example of an [InstantiationDataDefProps](#page-136-2) for an map**

/ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/

— AUTOSAR CONFIDENTIAL —

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscB/CMscB/R\_Map\_Time\_Lnr\_s\_uint16**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1

Map\_Time\_Lnr\_s\_uint16/Map\_Time\_Lnr\_s\_uint16**</TARGET-DATA-**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**3.2.1.6.2 Usage of Axis, Curves and Maps by Software Components**

<span id="page-71-0"></span>**3.2.1.6.3 Linking map and curve instances to its axes instances**

axis as axis of abscissae and, in case of a map, as axis of ordinate.

• [RunnableEntity](#page-153-0).[parameterAccess](#page-156-0).[swDataDefProps](#page-145-3)

The AUTOSAR meta model provides hereby two possibilities:

[parameterAccess](#page-156-0)es to the same curve or map instance.

**<INSTANTIATION-DATA-DEF-PROPS>**

**<AUTOSAR-PARAMETER-IREF>**

**PROTOTYPE-REF> </AUTOSAR-PARAMETER-IREF>**

**<PARAMETER-INSTANCE>**

**</PARAMETER-INSTANCE> <SW-DATA-DEF-PROPS>**

typed by the [ParameterInterface](#page-145-0)s.

or

[isIndex](#page-162-2)

72 of 179

[Props](#page-136-0).

[mAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-91-3) provided by [CMscB\\_par](#page-86-0).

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

73 of 179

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

• at the [ParameterAccess](#page-145-4).[swDataDefProps](#page-145-3) of the compound primitives con-

— AUTOSAR CONFIDENTIAL —

• by means of [instantiationDataDefProps](#page-172-0).[swDataDefProps](#page-136-0).

in a [RPortPrototype](#page-150-1)) with the according [SwCalprmAxis](#page-161-4).[swAxisIndex](#page-162-2).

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

74 of 179

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

PortInterfaces/V1\_0\_0/

**DATA-PROTOTYPE-REF>**

— AUTOSAR CONFIDENTIAL —

**<PARAMETER-INSTANCE>**

**REF>**

**</PARAMETER-INSTANCE> <SW-DATA-DEF-PROPS>**

section [3.2.1.6.3.](#page-71-0)

In this show case the second ability is used for the same reasons as discussed in

The according [instantiationDataDefProps](#page-172-0).[parameterInstance](#page-136-1) references the axes instance in the scope of the [SwComponentType](#page-163-0) [CMscB](#page-89-0). The [swDataDef-](#page-136-0)[Props](#page-136-0).[swCalprmAxisSet](#page-166-2).[swCalprmAxis](#page-162-3).[swCalprmAxisTypeProps](#page-162-4).[swVari](#page-160-0)[ableRef](#page-160-0) references the applied working point variable (in this case, a [dataElement](#page-157-1)

**Listing 3.29: Example of an [InstantiationDataDefProps](#page-136-2) for an axis**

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

75 of 179

**</ECU-EXTRACT-REFERENCE-IREF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**<ECU-EXTRACT-REFERENCE-IREF>**

CMscA**</CONTEXT-ELEMENT-REF>**

**variable**

The ECU Flat Map contains entries for all curves, maps, axes and working point vari-

**Listing 3.30: Example of a [FlatInstanceDescriptor](#page-132-0) for map axis and working point**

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

• [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-91-1)

maps in the array are using the same y-axis.

in a way to indicate the specific meaning:

array of map and group axis.

example:

76 of 179

• [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-2)

• [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-95-1)

**3.2.1.7.1 Arrays of Maps and Axes in the ECU Flat Map**

• Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontLeft

• Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontRight

• Arr1dMap\_Time\_Lnr\_s\_uint16\_RearLeft

• Arr1dMap\_Time\_Lnr\_s\_uint16\_RearRight

The ability of curves, maps and cuboids is usually used to describe the physical dependency of a characteristic on other physical input values. Hereby each input value is described by an orthogonal axis. In contrast to this, arrays are used to group a set of values of the same nature which can be handled by the same algorithm. Typically, in this case the algorithm iterates over the array with an index. Nevertheless, each array element may represent a particular part of the vehicle, e.g. a specific cylinder or a specific sensor. It's possible to combine these design principles. This ends up in the

need to describe arrays of curves, maps, cuboids and the according axes.

The show case illustrates the model of those objects by the following elements:

Hereby, the array of the map [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-91-1) uses for the x-axis an array of group axes [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-2) which in turn uses an array of primitive values as working points [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-95-1). In this case, the n'th map uses the n'th x-axes which uses the n'th value as working point. In contrast, the map uses one group axis [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-91-3) for the y-axis. In this case all

In the ECU Flat Map the ability to reference [ApplicationCompositeElementDat](#page-118-2)[aPrototype](#page-118-2)s is used to express the specific meaning of each array element in the

For instance, each element in the array Arr1dMap\_Time\_Lnr\_s\_uint16 is named

The following listing shows the structure of such an FlatInstanceDescriptior on one

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-75-0"></span>**3.2.1.7 Arrays of Maps and Axes**

**Listing 3.31: Example of a [FlatInstanceDescriptor](#page-132-0) for an [ApplicationComposi-](#page-118-2)**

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

The measurement of a mode is enabled in the software-component description by setting the [ModeDeclarationGroupPrototype](#page-143-0).[swCalibrationAccess](#page-143-1) to [read-](#page-161-0)

AUTOSAR supports the measurement of the current mode, the previous mode and the next mode. Hereby the last two are useful when the mode is measured during a ongoing transition to identify the kind of transition. In this show case only the measurement of the current mode is illustrated. For this, the [FlatMap](#page-133-0) contains a [FlatIn](#page-132-0)[stanceDescriptor](#page-132-0) pointing to the [ModeDeclarationGroupPrototype](#page-143-0) which is to be measured. The [role](#page-132-2) attribute of the [FlatInstanceDescriptor](#page-132-0) is set to

**Listing 3.32: Example of a [FlatInstanceDescriptor](#page-132-0) for a [ModeDeclarationGroup-](#page-143-0)**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[teElementDataPrototype](#page-118-2)**

**<FLAT-INSTANCE-DESCRIPTOR>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

<span id="page-76-0"></span>**3.2.1.8 Measurement of Modes**

[Only](#page-161-0). See [ModeDirection](#page-94-1).

CURRENT\_MODE

**[Prototype](#page-143-0)**

77 of 179

**3.2.1.8.2 Modes in the ECU Flat Map**

**<FLAT-INSTANCE-DESCRIPTOR>**

**<ROLE>**CURRENT\_MODE**</ROLE>**

**<SHORT-NAME>**ModeDirection**</SHORT-NAME>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**3.2.1.8.1 Enabling Measurement of Modes**

**<ECU-EXTRACT-REFERENCE-IREF>**

CMscD\_par**</CONTEXT-ELEMENT-REF>**

Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels/

Please note the usage of the [index](#page-151-1) attribute in the [target](#page-116-1) reference.

**<ECU-EXTRACT-REFERENCE-IREF>**

CMscA**</CONTEXT-ELEMENT-REF>**

ModeDirection**</TARGET-REF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

78 of 179

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF>**

ARPlatform1/System/CompositionSwComponentTypes/SystemU\_Root/

ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/ModeDirection/

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscA/CMscA/P\_ModeDirection**</CONTEXT-ELEMENT-REF> <TARGET-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Tier1/

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/

— AUTOSAR CONFIDENTIAL —

<span id="page-78-0"></span>**3.2.2 Show cases in the Example**

79 of 179

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-78-1"></span>**3.2.2.1 CompositionSwComponentTypes**

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[desc](#page-134-1)** Modeling show case for primitive measurement and calculation.

**[desc](#page-134-1)** Primitive calibration parameter for minimum egg mass.

**[shortName](#page-151-0)** Pcpt\_CMscA

**[shortName](#page-151-0)** P\_ModeDirection

**[providedInterface](#page-144-2)** [ModeDirection](#page-94-1)

**[desc](#page-134-1)** Mass in kilogram

**[desc](#page-134-1)** Mode to indicate a direction

**[shortName](#page-151-0)** P\_PrimCal\_Mass\_Lnr\_Kg

**[providedInterface](#page-144-2)** [PrimCal\\_Mass\\_Lnr\\_Kg](#page-93-0)

**[desc](#page-134-1)** Stepwise speed indication

**[shortName](#page-151-0)** P\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-144-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-95-2)

**[shortName](#page-151-0)** P\_PrimData\_StepsSpeed\_Txt\_sint8

**[providedInterface](#page-144-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-151-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[requiredInterface](#page-150-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[desc](#page-134-1)** Stepwise speed indication

**[shortName](#page-151-0)** P\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[providedInterface](#page-144-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-96-0)

**[desc](#page-134-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**Table 3.53: CompositionSwComponentType Pcpt\_CMscA**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-79-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscA\_par **[type](#page-162-1)** [CMscA\\_par](#page-85-2)

**[shortName](#page-151-0)** CMscA **[type](#page-162-1)** CMscA **properties of [SwComponentPrototype](#page-162-0)**

**properties of the [component](#page-122-0)s**

80 of 179

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[shortName](#page-151-0)** SystemU\_Root

<span id="page-80-1"></span>**properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscA\_par **[type](#page-162-1)** [CMscA\\_par](#page-85-2) **properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscA **[type](#page-162-1)** CMscA **properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscB **[type](#page-162-1)** [CMscB](#page-89-0) **properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscB\_par **[type](#page-162-1)** [CMscB\\_par](#page-86-0) **properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscC\_nvm **[type](#page-162-1)** CMscC\_nvm **properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscD **[type](#page-162-1)** [CMscD](#page-87-1) **properties of [SwComponentPrototype](#page-162-0)**

**properties of the [component](#page-122-0)s**

81 of 179

**[shortName](#page-151-0)** CMscD\_par **[type](#page-162-1)** [CMscD\\_par](#page-85-1)

**properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscC **[type](#page-162-1)** [Pcpt\\_CMscC](#page-82-0)

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[shortName](#page-151-0)** SystemURootComposition\_EcuDescr

<span id="page-80-0"></span>**Table 3.54: CompositionSwComponentType SystemU\_Root**

**Table 3.55: CompositionSwComponentType SystemURootComposition\_EcuDescr**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**properties of the [component](#page-122-0)s**

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[desc](#page-134-1)** Shared axis for mass

**[shortName](#page-151-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-150-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-91-3)

**[shortName](#page-151-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-134-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-150-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-95-3)

**Table 3.56: CompositionSwComponentType Pcpt\_CMscD**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Modeling show case for arrays of axes and mapes.

**[shortName](#page-151-0)** Pcpt\_CMscD

<span id="page-81-0"></span>**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscD\_par **[type](#page-162-1)** [CMscD\\_par](#page-85-1)

**[shortName](#page-151-0)** CMscD **[type](#page-162-1)** [CMscD](#page-87-1) **properties of [SwComponentPrototype](#page-162-0)**

**properties of the [component](#page-122-0)s**

82 of 179

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[desc](#page-134-1)** Composit of modeling show case C

**[shortName](#page-151-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-134-1)** Primitve data holding a time value. **[providedInterface](#page-144-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-96-1)

**[shortName](#page-151-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-144-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-96-2)

**Table 3.57: CompositionSwComponentType Pcpt\_CMscC**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Boolean representing the data validity

**[shortName](#page-151-0)** Pcpt\_CMscC

<span id="page-82-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscA **[type](#page-162-1)** [Pcpt\\_CMscA](#page-79-0) **properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscB **[type](#page-162-1)** [Pcpt\\_CMscB](#page-83-0) **properties of [SwComponentPrototype](#page-162-0)**

**[shortName](#page-151-0)** CMscD **[type](#page-162-1)** [Pcpt\\_CMscD](#page-81-0)

83 of 179

**[shortName](#page-151-0)** CMscC\_nvm **[type](#page-162-1)** CMscC\_nvm **properties of [SwComponentPrototype](#page-162-0)**

**properties of the [component](#page-122-0)s**

**Common [CompositionSwComponentType](#page-121-0) attributes**

**[desc](#page-134-1)** Shared axis for mass

**[shortName](#page-151-0)** P\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-144-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-91-3)

**[shortName](#page-151-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-134-1)** Primitve data holding a time value. **[providedInterface](#page-144-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-96-1)

**[shortName](#page-151-0)** P\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-134-1)** Primitve data for the corrected mass in kg. **[providedInterface](#page-144-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-95-3)

**[shortName](#page-151-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-144-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-96-2)

**[desc](#page-134-1)** Boolean representing the data validity

**[desc](#page-134-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-151-0)** Pcpt\_CMscB

<span id="page-83-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [SwComponentPrototype](#page-162-0)**

**properties of the [component](#page-122-0)s**

84 of 179

**[shortName](#page-151-0)** R\_ModeDirection

**[requiredInterface](#page-150-2)** [ModeDirection](#page-94-1)

**[desc](#page-134-1)** Mass in kilogram

**[desc](#page-134-1)** Mode to indicate a direction

**[shortName](#page-151-0)** R\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-150-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-95-2)

**[shortName](#page-151-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[requiredInterface](#page-150-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-151-0)** R\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[requiredInterface](#page-150-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-96-0)

**[desc](#page-134-1)** Temperature 1 in Kelvin but displayed as degree Celsius

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Stepwise speed indication

**[shortName](#page-151-0)** CMscB **[type](#page-162-1)** [CMscB](#page-89-0) **properties of [SwComponentPrototype](#page-162-0)**

85 of 179

**[shortName](#page-151-0)** CMscB\_par **[type](#page-162-1)** [CMscB\\_par](#page-86-0)

**Table 3.58: CompositionSwComponentType Pcpt\_CMscB**

— AUTOSAR CONFIDENTIAL —

<span id="page-85-0"></span>**3.2.2.2 ParameterSwComponentTypes**

**[shortName](#page-151-0)** CMscA\_par

<span id="page-85-2"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of the [port](#page-163-1)s**

**properties of the [port](#page-163-1)s**

86 of 179

**Common [ParameterSwComponentType](#page-146-0) attributes**

**[shortName](#page-151-0)** P\_PrimCal\_Mass\_Lnr\_Kg

**[providedInterface](#page-144-2)** [PrimCal\\_Mass\\_Lnr\\_Kg](#page-93-0)

**Common [ParameterSwComponentType](#page-146-0) attributes**

**[shortName](#page-151-0)** CMscD\_par

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**[desc](#page-134-1)** Modeling show case for primitive measurement and calculation.

**[desc](#page-134-1)** Primitive calibration parameter for minimum egg mass.

**[desc](#page-134-1)** Modeling show case for arrays of axes and mapes.

**[desc](#page-134-1)** Map to get time dependent on temperature and mass.

**Table 3.60: ParameterSwComponentType CMscD\_par**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-151-0)** P\_Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-134-1)** Array of shared axis for temperature **[providedInterface](#page-144-2)** [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-2)

**[shortName](#page-151-0)** P\_Arr1dMap\_Time\_Lnr\_s\_uint16

**[providedInterface](#page-144-2)** [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-91-1)

<span id="page-85-1"></span>**Table 3.59: ParameterSwComponentType CMscA\_par**

**Common [ParameterSwComponentType](#page-146-0) attributes**

**[desc](#page-134-1)** Shared axis for mass

**[desc](#page-134-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-151-0)** P\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-144-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-91-3)

**[shortName](#page-151-0)** P\_ComAxis\_Steps\_Txt\_sint8 **[desc](#page-134-1)** Shared axis for speed steps **[providedInterface](#page-144-2)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-92-0)

**[shortName](#page-151-0)** P\_ComAxis\_Temp\_Lin\_K\_uint16

**[desc](#page-134-1)** Shared axis for temperature **[providedInterface](#page-144-2)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-92-1)

**[shortName](#page-151-0)** P\_Curve\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-144-2)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-2)

**[shortName](#page-151-0)** P\_Map\_Time\_Lnr\_s\_uint16

**[providedInterface](#page-144-2)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-93-1)

**[desc](#page-134-1)** Curve to get mass according differnt speed steps.

**[desc](#page-134-1)** Map to get time dependent on temperature and mass.

**Table 3.61: ParameterSwComponentType CMscB\_par**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-151-0)** CMscB\_par

<span id="page-86-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

87 of 179

<span id="page-87-0"></span>**3.2.2.3 ApplicationSwComponentTypes**

**[shortName](#page-151-0)** CMscD

<span id="page-87-1"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**[internalBehavior](#page-121-2)** [CMscD](#page-88-0)

88 of 179

**properties of the [port](#page-163-1)s**

**Common [ApplicationSwComponentType](#page-120-0) attributes**

**[desc](#page-134-1)** Modeling show case for arrays of axes and mapes.

**[shortName](#page-151-0)** P\_Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-151-0)** R\_Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-134-1)** Array of shared axis for temperature **[requiredInterface](#page-150-2)** [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-2)

**[shortName](#page-151-0)** R\_Arr1dMap\_Time\_Lnr\_s\_uint16

**[requiredInterface](#page-150-2)** [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-91-1)

**[shortName](#page-151-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-150-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-91-3)

**[shortName](#page-151-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-134-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-150-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-95-3)

**[desc](#page-134-1)** Shared axis for mass

**[desc](#page-134-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[providedInterface](#page-144-2)** [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-95-1)

**[desc](#page-134-1)** Map to get time dependent on temperature and mass.

**[desc](#page-134-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[requiredInterface](#page-150-2)** [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-95-1)

**Table 3.62: ApplicationSwComponentType CMscD**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-151-0)** R\_Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**Common [SwcInternalBehavior](#page-169-1) attributes**

**[shortName](#page-151-0)** CMscD\_Process **[symbol](#page-157-2)** CMscD\_Process

<span id="page-88-0"></span>**Table 3.63: SwcInternalBehavior CMscD**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[shortName](#page-151-0)** CMscD

**properties of [RunnableEntity](#page-153-0)**

**properties of the [runnable](#page-173-0)s**

89 of 179

**Common [ApplicationSwComponentType](#page-120-0) attributes**

**[desc](#page-134-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-151-0)** P\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-134-1)** Primitve data for the corrected mass in kg. **[providedInterface](#page-144-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-95-3)

**[shortName](#page-151-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-144-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-96-2)

**[desc](#page-134-1)** Boolean representing the data validity

**[shortName](#page-151-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-150-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-91-3)

**[shortName](#page-151-0)** R\_ComAxis\_Steps\_Txt\_sint8 **[desc](#page-134-1)** Shared axis for speed steps **[requiredInterface](#page-150-2)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-92-0)

**[shortName](#page-151-0)** R\_ComAxis\_Temp\_Lin\_K\_uint16

**[desc](#page-134-1)** Shared axis for temperature **[requiredInterface](#page-150-2)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-92-1)

**[shortName](#page-151-0)** R\_Curve\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-150-2)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-2)

**[shortName](#page-151-0)** R\_Map\_Time\_Lnr\_s\_uint16

**[requiredInterface](#page-150-2)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-93-1)

**[desc](#page-134-1)** Mode to indicate a direction

**[shortName](#page-151-0)** R\_ModeDirection

**[desc](#page-134-1)** Curve to get mass according differnt speed steps.

**[desc](#page-134-1)** Map to get time dependent on temperature and mass.

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Shared axis for mass

**[shortName](#page-151-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-134-1)** Primitve data holding a time value. **[providedInterface](#page-144-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-96-1)

**[shortName](#page-151-0)** CMscB

<span id="page-89-0"></span>**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [PPortPrototype](#page-144-0)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

90 of 179

**[requiredInterface](#page-150-2)** [ModeDirection](#page-94-1)

**[desc](#page-134-1)** Mass in kilogram

**[shortName](#page-151-0)** R\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-150-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-95-2)

**[shortName](#page-151-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-151-0)** R\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-134-1)** Primitve data holding a time value. **[requiredInterface](#page-150-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-96-1)

**[requiredInterface](#page-150-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-151-0)** R\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[requiredInterface](#page-150-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-96-0)

**[shortName](#page-151-0)** R\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[requiredInterface](#page-150-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-96-2)

<span id="page-90-0"></span>**Table 3.64: ApplicationSwComponentType CMscB**

**Table 3.65: SwcInternalBehavior CMscB**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Boolean representing the data validity

**[desc](#page-134-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[desc](#page-134-1)** Stepwise speed indication

**[shortName](#page-151-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-134-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-150-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-95-3)

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**properties of [RPortPrototype](#page-150-1)**

**[internalBehavior](#page-121-2)** [CMscB](#page-90-0)

**[shortName](#page-151-0)** CMscB

**properties of [RunnableEntity](#page-153-0)**

**properties of the [runnable](#page-173-0)s**

91 of 179

**Common [SwcInternalBehavior](#page-169-1) attributes**

**[shortName](#page-151-0)** CMscB\_Process

**[symbol](#page-157-2)** CMscB\_Process

**[desc](#page-134-1)** cyclic process for calculation

<span id="page-91-0"></span>**3.2.2.4 ParameterInterfaces**

**properties of the [parameter](#page-145-2)s**

**Common [ParameterInterface](#page-145-0) attributes**

<span id="page-91-2"></span>**properties of [ParameterDataPrototype](#page-145-1)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-1)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2)

**Common [ParameterInterface](#page-145-0) attributes**

**[desc](#page-134-1)** Shared axis for mass

**[desc](#page-134-1)** Shared axis for mass

**properties of [ParameterDataPrototype](#page-145-1)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2)

**[swAddrMethod](#page-165-0)** [CAL](#page-113-1)

92 of 179

**[shortName](#page-151-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-151-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[type](#page-121-1)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-103-0)

**[swAddrMethod](#page-165-0)** [CAL](#page-113-1)

**properties of the [parameter](#page-145-2)s**

**[shortName](#page-151-0)** Arr1dMap\_Time\_Lnr\_s\_uint16

**[shortName](#page-151-0)** Arr1dMap\_Time\_Lnr\_s\_uint16

**[swAddrMethod](#page-165-0)** [CAL](#page-113-1)

**properties of the [parameter](#page-145-2)s**

**[shortName](#page-151-0)** Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-134-1)** Array of shared axis for temperature

**[shortName](#page-151-0)** Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-134-1)** Array of shared axis for temperature

**[type](#page-121-1)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16\\_ScNoOfWheels](#page-106-1)

**[desc](#page-134-1)** Map to get time dependent on temperature and mass.

**[desc](#page-134-1)** Map to get time dependent on temperature and mass.

**[type](#page-121-1)** [Map\\_Time\\_Lnr\\_s\\_uint16\\_ScNoOfWheels](#page-106-2)

<span id="page-91-1"></span>**Table 3.66: ParameterInterface Arr1dComAxis\_Temp\_Lin\_K\_uint16**

<span id="page-91-3"></span>**Table 3.67: ParameterInterface Arr1dMap\_Time\_Lnr\_s\_uint16**

**Table 3.68: ParameterInterface ComAxis\_Mass\_Lnr\_Kg\_uint8**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

— AUTOSAR CONFIDENTIAL —

**Common [ParameterInterface](#page-145-0) attributes**

<span id="page-92-0"></span>**properties of [ParameterDataPrototype](#page-145-1)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-1)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-1)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2)

**[swAddrMethod](#page-165-0)** [CAL](#page-113-1)

93 of 179

**[shortName](#page-151-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-151-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[type](#page-121-1)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-104-1)

**[desc](#page-134-1)** Curve to get mass according differnt speed steps.

**[desc](#page-134-1)** Curve to get mass according differnt speed steps.

**[swAddrMethod](#page-165-0)** [CAL](#page-113-1)

**properties of the [parameter](#page-145-2)s**

**[swAddrMethod](#page-165-0)** [CAL](#page-113-1)

**properties of the [parameter](#page-145-2)s**

**properties of the [parameter](#page-145-2)s**

**[shortName](#page-151-0)** ComAxis\_Steps\_Txt\_sint8 **[desc](#page-134-1)** Shared axis for speed steps

**[shortName](#page-151-0)** ComAxis\_Steps\_Txt\_sint8 **[desc](#page-134-1)** Shared axis for speed steps **[type](#page-121-1)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-102-2)

**[shortName](#page-151-0)** ComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-134-1)** Shared axis for temperature

**[shortName](#page-151-0)** ComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-134-1)** Shared axis for temperature **[type](#page-121-1)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-102-1)

<span id="page-92-1"></span>**Table 3.69: ParameterInterface ComAxis\_Steps\_Txt\_sint8**

<span id="page-92-2"></span>**Table 3.70: ParameterInterface ComAxis\_Temp\_Lin\_K\_uint16**

**Table 3.71: ParameterInterface Curve\_Mass\_Lnr\_Kg\_uint8**

— AUTOSAR CONFIDENTIAL —

**Common [ParameterInterface](#page-145-0) attributes**

<span id="page-93-1"></span>**properties of [ParameterDataPrototype](#page-145-1)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2)

**Common [ParameterInterface](#page-145-0) attributes**

**properties of [ParameterDataPrototype](#page-145-1)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readWrite](#page-161-2)

**[swAddrMethod](#page-165-0)** [CAL](#page-113-1)

94 of 179

**[shortName](#page-151-0)** PrimCal\_Mass\_Lnr\_Kg

**[shortName](#page-151-0)** PrimCal\_Mass\_Lnr\_Kg

**[type](#page-121-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-98-2)

**[swAddrMethod](#page-165-0)** [CAL](#page-113-1)

**properties of the [parameter](#page-145-2)s**

**properties of the [parameter](#page-145-2)s**

**[shortName](#page-151-0)** Map\_Time\_Lnr\_s\_uint16

**[shortName](#page-151-0)** Map\_Time\_Lnr\_s\_uint16

**[type](#page-121-1)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-105-1)

**[desc](#page-134-1)** Map to get time dependent on temperature and mass.

**[desc](#page-134-1)** Map to get time dependent on temperature and mass.

**[desc](#page-134-1)** Primitive calibration parameter for minimum egg mass.

**[desc](#page-134-1)** Primitive calibration parameter for minimum egg mass.

<span id="page-93-0"></span>**Table 3.72: ParameterInterface Map\_Time\_Lnr\_s\_uint16**

**Table 3.73: ParameterInterface PrimCal\_Mass\_Lnr\_Kg**

— AUTOSAR CONFIDENTIAL —

<span id="page-94-0"></span>**3.2.2.5 ModeSwitchInterfaces**

**properties of the [modeGroup](#page-144-4)s**

95 of 179

**Common [ModeSwitchInterface](#page-144-3) attributes [shortName](#page-151-0)** ModeDirection

**[shortName](#page-151-0)** ModeDirection **[swCalibrationAccess](#page-143-1)** [readOnly](#page-161-0) **[type](#page-143-2)** [Direction](#page-108-1)

**[desc](#page-134-1)** Mode to indicate a direction

<span id="page-94-1"></span>**Table 3.74: ModeSwitchInterface ModeDirection**

— AUTOSAR CONFIDENTIAL —

<span id="page-95-0"></span>**3.2.2.6 SenderReceiverInterfaces**

**properties of the dataElementss**

**Common [SenderReceiverInterface](#page-157-0) attributes**

<span id="page-95-1"></span>**properties of [VariableDataPrototype](#page-178-0)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [DATA](#page-114-0)

**Common [SenderReceiverInterface](#page-157-0) attributes**

**[desc](#page-134-1)** Mass in kilogram

**properties of [VariableDataPrototype](#page-178-0)**

**[desc](#page-134-1)** Mass in kilogram

**Common [SenderReceiverInterface](#page-157-0) attributes**

**properties of [VariableDataPrototype](#page-178-0)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [DATA](#page-114-0)

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [DATA](#page-114-0)

**properties of the dataElementss**

**properties of the dataElementss**

96 of 179

**[shortName](#page-151-0)** PrimData\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-151-0)** PrimData\_Mass\_Lnr\_Kg\_uint8

**[type](#page-121-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-98-2)

**[shortName](#page-151-0)** PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-134-1)** Primitve data for the corrected mass in kg.

**[shortName](#page-151-0)** PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-134-1)** Primitve data for the corrected mass in kg.

**[type](#page-121-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-98-2)

**[shortName](#page-151-0)** Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-151-0)** Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16

**[desc](#page-134-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[desc](#page-134-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[type](#page-121-1)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16\\_ScNoOfWheels](#page-106-3)

<span id="page-95-2"></span>**Table 3.75: SenderReceiverInterface Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16**

<span id="page-95-3"></span>**Table 3.76: SenderReceiverInterface PrimData\_Mass\_Lnr\_Kg\_uint8**

**Table 3.77: SenderReceiverInterface PrimData\_MassCorrected\_Lnr\_Kg\_uint8**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

— AUTOSAR CONFIDENTIAL —

**Common [SenderReceiverInterface](#page-157-0) attributes**

<span id="page-96-0"></span>**properties of [VariableDataPrototype](#page-178-0)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [DATA](#page-114-0)

**Common [SenderReceiverInterface](#page-157-0) attributes**

**properties of [VariableDataPrototype](#page-178-0)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [DATA](#page-114-0)

**Common [SenderReceiverInterface](#page-157-0) attributes**

**properties of [VariableDataPrototype](#page-178-0)**

**[swImplPolicy](#page-166-1)** [standard](#page-169-2) **[swCalibrationAccess](#page-166-0)** [readOnly](#page-161-0) **[swAddrMethod](#page-165-0)** [DATA](#page-114-0)

**[type](#page-121-1)** [DataValidityType](#page-97-1)

**[shortName](#page-151-0)** PrimData\_ValidState\_Txt\_noUnit\_boolean **[desc](#page-134-1)** Boolean representing the data validity

**[shortName](#page-151-0)** PrimData\_ValidState\_Txt\_noUnit\_boolean **[desc](#page-134-1)** Boolean representing the data validity

**[shortName](#page-151-0)** PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-134-1)** Primitve data holding a time value.

**[shortName](#page-151-0)** PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-134-1)** Primitve data holding a time value. **[type](#page-121-1)** [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-100-0)

**properties of the dataElementss**

**properties of the dataElementss**

**properties of the dataElementss**

97 of 179

**[shortName](#page-151-0)** PrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-151-0)** PrimData\_Temperature\_Lin\_K\_C\_uint16

**[desc](#page-134-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[desc](#page-134-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[type](#page-121-1)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-98-1)

<span id="page-96-1"></span>**Table 3.78: SenderReceiverInterface PrimData\_Temperature\_Lin\_K\_C\_uint16**

<span id="page-96-2"></span>**Table 3.79: SenderReceiverInterface PrimData\_Time\_Lnr\_s\_uint16**

**Table 3.80: SenderReceiverInterface PrimData\_ValidState\_Txt\_noUnit\_boolean**

— AUTOSAR CONFIDENTIAL —

<span id="page-97-0"></span>**3.2.2.7 ApplicationDataTypes, Category BOOLEAN**

**[desc](#page-134-1)** Boolean to represent the data validity

**[physConstrs](#page-126-2)** 0 1

- 0 0 Invalid - 1 1 Valid

**direction** [compuInternalToPhys](#page-124-1)

<span id="page-97-1"></span>**[lowerLimit](#page-147-0) [upperLimit](#page-147-1)**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [vt](#page-123-0) [symbol](#page-125-1)**

**Table 3.81: ApplicationDataType DataValidityType**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-118-1) attributes [shortName](#page-151-0)** DataValidityType

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[category](#page-134-0)** TEXTTABLE

**[category](#page-134-0)** BOOLEAN

**[unit](#page-168-0)** [NoUnit](#page-109-1)

**Range**

98 of 179

**[compuDenominator](#page-124-3)**

**[compuDenominator](#page-124-3)**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0 + 0.00125 ∗ Internal 1

0 + 0.0078125 ∗ Internal 1

<span id="page-98-0"></span>**3.2.2.8 ApplicationDataTypes, Category VALUE**

**direction** [compuInternalToPhys](#page-124-1)

**[shortName](#page-151-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16

**[physConstrs](#page-126-2)** 0 511.9921875

- - - P hys =

<span id="page-98-1"></span>**[lowerLimit](#page-147-0) [upperLimit](#page-147-1)**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [compuNumerator](#page-124-2) /**

**Table 3.82: ApplicationDataType K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16**

<span id="page-98-2"></span>**[lowerLimit](#page-147-0) [upperLimit](#page-147-1)**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [compuNumerator](#page-124-2) /**

**Table 3.83: ApplicationDataType kg\_Lnr\_0\_0d25\_0\_C8\_uint8**

— AUTOSAR CONFIDENTIAL —

**Common [ApplicationDataType](#page-118-1) attributes**

**[category](#page-134-0)** VALUE **[desc](#page-134-1)** Temperature **[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[category](#page-134-0)** LINEAR

**Common [ApplicationDataType](#page-118-1) attributes**

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[category](#page-134-0)** VALUE **[desc](#page-134-1)** Mass

**[category](#page-134-0)** LINEAR

**[unit](#page-168-0)** [kg](#page-109-3)

**[shortName](#page-151-0)** kg\_Lnr\_0\_0d25\_0\_C8\_uint8

**direction** [compuInternalToPhys](#page-124-1)

**[physConstrs](#page-126-2)** 0 0.25

- - - P hys =

**[unit](#page-168-0)** [K](#page-109-2)

**Range**

**Range**

99 of 179

**Conversion**

**[compuDenominator](#page-124-3)**

**[compuDenominator](#page-124-3)**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0 + 1 ∗ Internal 1

0 + 1 ∗ Internal 1

**Common [ApplicationDataType](#page-118-1) attributes**

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[category](#page-134-0)** VALUE

**[unit](#page-168-0)** [NoUnit](#page-109-1)

**[category](#page-134-0)** LINEAR

**Common [ApplicationDataType](#page-118-1) attributes**

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[category](#page-134-0)** VALUE

**[unit](#page-168-0)** [NoUnit](#page-109-1)

**[category](#page-134-0)** LINEAR

**Range**

**Range**

100 of 179

**Conversion**

**Conversion**

**[shortName](#page-151-0)** NoUnit\_Lnr\_1\_4\_1\_4\_uint8

**direction** [compuInternalToPhys](#page-124-1)

**[physConstrs](#page-126-2)** 1 4

**[shortName](#page-151-0)** NoUnit\_Lnr\_1\_65535\_1\_FFFF\_uint16

**[physConstrs](#page-126-2)** 1 65535

- - - P hys =

**direction** [compuInternalToPhys](#page-124-1)

**[lowerLimit](#page-147-0) [upperLimit](#page-147-1)**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [compuNumerator](#page-124-2) /**

**Table 3.84: ApplicationDataType NoUnit\_Lnr\_1\_4\_1\_4\_uint8**

**[lowerLimit](#page-147-0) [upperLimit](#page-147-1)**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [compuNumerator](#page-124-2) /**

**Table 3.85: ApplicationDataType NoUnit\_Lnr\_1\_65535\_1\_FFFF\_uint16**

— AUTOSAR CONFIDENTIAL —

- - - P hys =

**[compuDenominator](#page-124-3)**

0 + 0.125 ∗ Internal 1

**Common [ApplicationDataType](#page-118-1) attributes**

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[desc](#page-134-1)** cooking time in seconds

**direction** [compuInternalToPhys](#page-124-1)

**[category](#page-134-0)** VALUE

**[category](#page-134-0)** LINEAR

**Common [ApplicationDataType](#page-118-1) attributes**

**[desc](#page-134-1)** Possible speed steps **[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[physConstrs](#page-126-2)** -1 2

- -1 -1 Stop

- 0 0 LightSpeed

- 1 1 RidiculousSpeed - 2 2 LudicrousSpeed

**direction** [compuInternalToPhys](#page-124-1)

**[shortName](#page-151-0)** speedSteps **[category](#page-134-0)** VALUE

**[unit](#page-168-0)** [NoUnit](#page-109-1)

**[category](#page-134-0)** TEXTTABLE

**[unit](#page-168-0)** [s](#page-110-0)

**Range**

**Range**

101 of 179

**Conversion**

**Conversion**

**[shortName](#page-151-0)** s\_Lnr\_0\_8191d875\_0\_FFFF\_uint16

**[physConstrs](#page-126-2)** 0 8191.875

- - - P hys =

<span id="page-100-0"></span>**[lowerLimit](#page-147-0) [upperLimit](#page-147-1)**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [compuNumerator](#page-124-2) /**

**Table 3.86: ApplicationDataType s\_Lnr\_0\_8191d875\_0\_FFFF\_uint16**

<span id="page-100-1"></span>**[lowerLimit](#page-147-0) [upperLimit](#page-147-1)**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [vt](#page-123-0) [symbol](#page-125-1)**

**Table 3.87: ApplicationDataType speedSteps**

— AUTOSAR CONFIDENTIAL —

**Common [ApplicationDataType](#page-118-1) attributes [shortName](#page-151-0)** TxWheelNames

**[desc](#page-134-1)** Wheel names **[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[category](#page-134-0)** TEXTTABLE

**[physConstrs](#page-126-2)** 0 3

- 0 0 FrontLeft - 1 1 FrontRight - 2 2 RearLeft - 3 3 RearRight

**direction** [compuInternalToPhys](#page-124-1)

**[lowerLimit](#page-147-0) [upperLimit](#page-147-1)**

**[desc](#page-134-1) [lowerLimit](#page-125-0) [upperLimit](#page-126-0) [vt](#page-123-0) [symbol](#page-125-1)**

**Table 3.88: ApplicationDataType TxWheelNames**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[category](#page-134-0)** VALUE

**[unit](#page-168-0)** [NoUnit](#page-109-1)

**Range**

102 of 179

<span id="page-102-0"></span>**3.2.2.9 ApplicationDataTypes, Category COM\_AXIS**

<span id="page-102-1"></span>**[shortName](#page-151-0)** ComAxis\_Temp\_Lin\_K\_uint16

**properties of [SwAxisIndividual](#page-159-2) ([swCalprmAxis](#page-162-3) and [swCalprmAxisTypeProps](#page-162-4))**

**[inputVariableType](#page-159-0)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-98-1)

**properties of [SwAxisIndividual](#page-159-2) ([swCalprmAxis](#page-162-3) and [swCalprmAxisTypeProps](#page-162-4))**

**Table 3.90: ApplicationDataType ComAxis\_Steps\_Txt\_sint8**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-102-2"></span>**Table 3.89: ApplicationDataType ComAxis\_Temp\_Lin\_K\_uint16**

**Common [ApplicationDataType](#page-118-1) attributes**

**[category](#page-134-0)** COM\_AXIS **[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1) **[swRecordLayout](#page-167-0)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-166-2))**

**[category](#page-161-5)** COM\_AXIS

**Common [ApplicationDataType](#page-118-1) attributes**

**[category](#page-134-0)** COM\_AXIS **[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1) **[swRecordLayout](#page-167-0)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-166-2))**

**[category](#page-161-5)** COM\_AXIS **[inputVariableType](#page-159-0)** [speedSteps](#page-100-1)

**[swAxisIndex](#page-162-2)** 1

**[swMaxAxisPoints](#page-160-1)** 4 **[swMinAxisPoints](#page-160-2)** 4

103 of 179

**[shortName](#page-151-0)** ComAxis\_Steps\_Txt\_sint8

**[swAxisIndex](#page-162-2)** 1

**[swMaxAxisPoints](#page-160-1)** 6 **[swMinAxisPoints](#page-160-2)** 6

**Common [ApplicationDataType](#page-118-1) attributes**

**[category](#page-134-0)** COM\_AXIS **[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1) **[swRecordLayout](#page-167-0)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-166-2))**

**[category](#page-161-5)** COM\_AXIS

**[swAxisIndex](#page-162-2)** 1

**[swMaxAxisPoints](#page-160-1)** 4 **[swMinAxisPoints](#page-160-2)** 4

104 of 179

<span id="page-103-0"></span>**[shortName](#page-151-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[inputVariableType](#page-159-0)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-98-2)

**properties of [SwAxisIndividual](#page-159-2) ([swCalprmAxis](#page-162-3) and [swCalprmAxisTypeProps](#page-162-4))**

**Table 3.91: ApplicationDataType ComAxis\_Mass\_Lnr\_Kg\_uint8**

— AUTOSAR CONFIDENTIAL —

<span id="page-104-0"></span>**3.2.2.10 ApplicationDataTypes, Category CURVE**

<span id="page-104-1"></span>**[shortName](#page-151-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[valueAxisDataType](#page-168-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-98-2)

**[sharedAxisType](#page-158-5)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-102-2)

**properties of [SwAxisGrouped](#page-158-6) ([swCalprmAxis](#page-162-3) and [swCalprmAxisTypeProps](#page-162-4))**

**Table 3.92: ApplicationDataType Curve\_Mass\_Lnr\_Kg\_uint8**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-118-1) attributes**

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1) **[swRecordLayout](#page-167-0)** RL20\_ME\_1DimMap

**properties of the axes ([swCalprmAxisSet](#page-166-2))**

**[category](#page-161-5)** COM\_AXIS

**[category](#page-134-0)** CURVE

**[swAxisIndex](#page-162-2)** 1

105 of 179

<span id="page-105-0"></span>**3.2.2.11 ApplicationDataTypes, Category MAP**

<span id="page-105-1"></span>**[shortName](#page-151-0)** Map\_Time\_Lnr\_s\_uint16

**[valueAxisDataType](#page-168-1)** [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-100-0)

**[sharedAxisType](#page-158-5)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-102-1)

**[sharedAxisType](#page-158-5)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-103-0)

**properties of [SwAxisGrouped](#page-158-6) ([swCalprmAxis](#page-162-3) and [swCalprmAxisTypeProps](#page-162-4))**

**properties of [SwAxisGrouped](#page-158-6) ([swCalprmAxis](#page-162-3) and [swCalprmAxisTypeProps](#page-162-4))**

**Table 3.93: ApplicationDataType Map\_Time\_Lnr\_s\_uint16**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-118-1) attributes**

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1) **[swRecordLayout](#page-167-0)** RL20\_ME\_2DimMap

**properties of the axes ([swCalprmAxisSet](#page-166-2))**

**[category](#page-161-5)** COM\_AXIS

**[category](#page-161-5)** COM\_AXIS

**[category](#page-134-0)** MAP

**[swAxisIndex](#page-162-2)** 1

**[swAxisIndex](#page-162-2)** 2

106 of 179

<span id="page-106-0"></span>**3.2.2.12 ApplicationArrayDataTypes**

**[category](#page-134-0)** ARRAY

**properties of the [element](#page-117-1)s**

**[maxNumberOfElements](#page-117-4)**

**[category](#page-134-0)** ARRAY

**[category](#page-134-0)** VALUE

**[category](#page-134-0)** ARRAY

**[category](#page-134-0)** MAP

**[arraySizeSemantics](#page-117-3)** [fixedSize](#page-120-2)

**properties of the [element](#page-117-1)s**

**[maxNumberOfElements](#page-117-4)**

107 of 179

**[arraySizeSemantics](#page-117-3)** [fixedSize](#page-120-2)

**Common [ApplicationArrayDataType](#page-117-0) attributes**

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**properties of [ApplicationArrayElement](#page-117-2)**

<span id="page-106-2"></span>**[shortName](#page-151-0)** Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels

**[shortName](#page-151-0)** Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels

**[type](#page-118-3)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-105-1)

**properties of the [element](#page-117-1)s**

**[maxNumberOfElements](#page-117-4)**

**Common [ApplicationArrayDataType](#page-117-0) attributes**

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**properties of [ApplicationArrayElement](#page-117-2)**

**[category](#page-134-0)** COM\_AXIS

**[arraySizeSemantics](#page-117-3)** [fixedSize](#page-120-2)

**Common [ApplicationArrayDataType](#page-117-0) attributes**

**[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**properties of [ApplicationArrayElement](#page-117-2)**

<span id="page-106-1"></span>**[shortName](#page-151-0)** ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels

**[shortName](#page-151-0)** ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels

**Table 3.94: ApplicationArrayDataType ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels**

<span id="page-106-3"></span>**[shortName](#page-151-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels

**[shortName](#page-151-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels

**Table 3.96: ApplicationArrayDataType Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels**

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

— AUTOSAR CONFIDENTIAL —

**Table 3.95: ApplicationArrayDataType K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels**

**[type](#page-118-3)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-98-1)

**[type](#page-118-3)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-102-1)

<span id="page-107-0"></span>**3.2.2.13 ApplicationRecordDataTypes**

**[category](#page-134-0)** STRUCTURE **[swCalibrationAccess](#page-166-0)** [notAccessible](#page-161-1)

**[category](#page-134-0)** VALUE **[type](#page-118-3)** [speedSteps](#page-100-1)

**properties of [ApplicationRecordElement](#page-119-3)**

**properties of the [element](#page-119-2)s**

108 of 179

**Common [ApplicationRecordDataType](#page-119-1) attributes**

**[shortName](#page-151-0)** CMscC\_nvm\_NvBlockATyp

**[shortName](#page-151-0)** PrimData\_StepsSpeed\_Txt\_sint8

**Table 3.97: ApplicationRecordDataType CMscC\_nvm\_NvBlockATyp**

— AUTOSAR CONFIDENTIAL —

<span id="page-108-0"></span>**3.2.2.14 ModeDeclarationGroups**

<span id="page-108-1"></span>**[shortName](#page-151-0)** Direction

**[shortName](#page-151-0)** Backward

**[shortName](#page-151-0)** Forward

**[initialMode](#page-143-4)** Halt **properties of the [modeDeclaration](#page-143-5)s properties of [ModeDeclaration](#page-142-1)**

**[value](#page-142-2)** 2 **properties of [ModeDeclaration](#page-142-1)**

**[value](#page-142-2)** 1 **properties of [ModeDeclaration](#page-142-1)**

**[shortName](#page-151-0)** Halt **[desc](#page-134-1)** Standstill

**[value](#page-142-2)** 0

109 of 179

**Common [ModeDeclarationGroup](#page-143-3) attributes**

**[category](#page-134-0)** EXPLICIT\_ORDER

**[desc](#page-134-1)** Backward direction

**[desc](#page-134-1)** Forward direction

**Table 3.98: ModeDeclarationGroup Direction**

— AUTOSAR CONFIDENTIAL —

<span id="page-109-0"></span>**3.2.2.15 Units**

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

**Common [Unit](#page-176-0) attributes**

110 of 179

**[shortName](#page-151-0)** NoUnit **[desc](#page-134-1)** No Unit **[displayName](#page-176-1) [offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0

**[physicalDimension](#page-177-1)** [PD\\_NoUnit](#page-111-3)

**[shortName](#page-151-0)** kg **[desc](#page-134-1)** Mass **[displayName](#page-176-1)** kg **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0 **[physicalDimension](#page-177-1)** [PD\\_kg](#page-111-2)

**[shortName](#page-151-0)** K

**[displayName](#page-176-1)** K **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0 **[physicalDimension](#page-177-1)** [PD\\_K](#page-111-1)

**[desc](#page-134-1)** Temperature

**[shortName](#page-151-0)** Celsius

**[displayName](#page-176-1)** ◦C **[offsetSiToUnit](#page-176-2)** -273.15 **[factorSiToUnit](#page-176-3)** 1.0 **[physicalDimension](#page-177-1)** [PD\\_K](#page-111-1)

**[desc](#page-134-1)** Degrees Celsius

<span id="page-109-2"></span>**Table 3.99: Unit Celsius**

<span id="page-109-3"></span>**Table 3.100: Unit K**

<span id="page-109-1"></span>**Table 3.101: Unit kg**

**Table 3.102: Unit NoUnit**

— AUTOSAR CONFIDENTIAL —

<span id="page-110-0"></span>**Table 3.103: Unit s**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Common [Unit](#page-176-0) attributes [shortName](#page-151-0)** s **[desc](#page-134-1)** Time **[displayName](#page-176-1)** s **[offsetSiToUnit](#page-176-2)** 0.0 **[factorSiToUnit](#page-176-3)** 1.0 **[physicalDimension](#page-177-1)** [PD\\_s](#page-112-0)

111 of 179

<span id="page-111-0"></span>**3.2.2.16 PhysicalDimensions**

<span id="page-111-1"></span>**[shortName](#page-151-0)** PD\_K **[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 0 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 1 **[timeExp](#page-148-7)** 0

**Common [PhysicalDimension](#page-148-0) attributes**

**Common [PhysicalDimension](#page-148-0) attributes**

**Common [PhysicalDimension](#page-148-0) attributes**

**[shortName](#page-151-0)** PD\_NoUnit

**[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 0 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 0 **[timeExp](#page-148-7)** 0

112 of 179

**[shortName](#page-151-0)** PD\_kg **[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 1 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 0 **[timeExp](#page-148-7)** 0

<span id="page-111-2"></span>**Table 3.104: PhysicalDimension PD\_K**

<span id="page-111-3"></span>**Table 3.105: PhysicalDimension PD\_kg**

**Table 3.106: PhysicalDimension PD\_NoUnit**

— AUTOSAR CONFIDENTIAL —

**Common [PhysicalDimension](#page-148-0) attributes**

**Table 3.107: PhysicalDimension PD\_s**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-112-0"></span>**[shortName](#page-151-0)** PD\_s **[currentExp](#page-148-1)** 0 **[lengthExp](#page-148-2)** 0 **[luminousIntensity-](#page-148-3)[Exp](#page-148-3)** <sup>0</sup> **[massExp](#page-148-4)** 0 **[molarAmountExp](#page-148-5)** 0 **[temperatureExp](#page-148-6)** 0 **[timeExp](#page-148-7)** 1

113 of 179

<span id="page-113-1"></span>Calibratable constants; safety level QM. Constants will be located in different memory sections depending on the alignment of the constant.

<span id="page-113-0"></span>**3.2.2.17 SwAddrMethods**

**[memoryAllocation-](#page-158-2)**

**[sectionInitializa-](#page-158-3)**

**[tionPolicy](#page-158-3)**

**[desc](#page-134-1)**

**Common [SwAddrMethod](#page-158-0) attributes [shortName](#page-151-0)** CAL

**[sectionType](#page-158-1)** [calprm](#page-142-3)

**[option](#page-158-4)** safetyQM

**Common [SwAddrMethod](#page-158-0) attributes**

**[sectionType](#page-158-1)** [code](#page-142-4)

**[memoryAllocation-](#page-158-2)**

**[sectionInitializa-](#page-158-3)**

**[tionPolicy](#page-158-3)**

**[shortName](#page-151-0)** CODE\_10MS

**[option](#page-158-4)** safetyQM

**Common [SwAddrMethod](#page-158-0) attributes**

**[sectionType](#page-158-1)** [const](#page-142-5)

**[option](#page-158-4)** safetyQM

**[memoryAllocation-](#page-158-2)**

**[sectionInitializa-](#page-158-3)**

**[tionPolicy](#page-158-3)**

114 of 179

**[shortName](#page-151-0)** CONST\_SLOW

**[KeywordPolicy](#page-158-2)** [addrMethodShortNameAndAlignment](#page-141-1)

**Table 3.108: SwAddrMethod CAL**

**Table 3.109: SwAddrMethod CODE\_10MS**

**[desc](#page-134-1)** Non calibratable constants of ECU-functions called seldom; safety level

**Table 3.110: SwAddrMethod CONST\_SLOW**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Code of ECU-functions called every 10 ms; safety level QM.

-

**[KeywordPolicy](#page-158-2)** [addrMethodShortName](#page-141-0)

-

QM.

**[KeywordPolicy](#page-158-2)** [addrMethodShortName](#page-141-0)

-

<span id="page-114-0"></span>Variables of ECU-functions; safety level QM. Variables will be located in different memory sections depending on the alignment of the variable.

**Common [SwAddrMethod](#page-158-0) attributes [shortName](#page-151-0)** DATA

**[sectionType](#page-158-1)** [var](#page-142-0)

**[tionPolicy](#page-158-3)** INIT

**Common [SwAddrMethod](#page-158-0) attributes**

**[sectionType](#page-158-1)** [var](#page-142-0)

**[memoryAllocation-](#page-158-2)**

**[sectionInitializa-](#page-158-3)**

115 of 179

**[shortName](#page-151-0)** DATA\_NVDAT

**[tionPolicy](#page-158-3)** NO-INIT

**[option](#page-158-4)** nvData, safetyQM

**[KeywordPolicy](#page-158-2)** [addrMethodShortName](#page-141-0)

**[option](#page-158-4)** safetyQM

**[KeywordPolicy](#page-158-2)** [addrMethodShortNameAndAlignment](#page-141-1)

**Table 3.111: SwAddrMethod DATA**

**Table 3.112: SwAddrMethod DATA\_NVDAT**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**[desc](#page-134-1)** Variables stored in non-volatile memory; safety level QM.

**[memoryAllocation-](#page-158-2)**

**[sectionInitializa-](#page-158-3)**

**[desc](#page-134-1)**

<span id="page-115-0"></span>**A Mentioned Class Tables**

Element, [Referrable](#page-151-2) *Attribute Type Mul. Kind Note* – – – – –

*Class* **ARElement (abstract)**

*Class* **ARPackage**

element PackageableEle ment

116 of 179

ARElements.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* An element that can be defined stand-alone, i.e. without being part of another

*Base* ARObject, CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable, Packageable

<span id="page-115-1"></span>**Table A.1: ARElement**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage *Note* AUTOSAR package, allowing to create top level packages to structure the contained

This is an extended version of MSR's SW-SYSTEM.

MultilanguageReferrable, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

*Base* ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement, [Identifiable,](#page-134-2)

arPackage [ARPackage](#page-115-1) \* aggr This represents a sub package within an

ARPackages are open sets. This means that in a file based description system multiple files can be used to partially describe the contents of a package.

package hierarchy.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=30

\* aggr Elements that are part of this package

xml.sequenceOffset=20

ARPackage, thus allowing for an unlimited

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

vh.latestBindingTime=blueprintDerivationTime

directly in the scope of describing specific meta-model semantics.

<span id="page-115-2"></span>element (except for packages of course).

This is the basis for all relative references within the package. The base needs to be selected according to the base attribute within the

ReferenceBase \* aggr This denotes the reference bases for the package.

references.

<span id="page-116-0"></span>**Table A.2: ARPackage**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example

[Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

**Table A.3: AliasNameSet**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::AnyInstance

generic form of an instance ref. Refer to the superclass notes for more details.

begins.

**Table A.4: AnyInstanceRef**

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** atpDerived

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

AtpFeature \* ref This is one step in the navigation path specified by the instance ref.

*Note* Describes a reference to any instance in an AUTOSAR model. This is the most

base AtpClassifier 1 ref This is the base from which navigation path

<span id="page-116-1"></span>target AtpFeature 1 ref This is the target of the instance ref.

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

**Tags:** atp.recommendedPackage=AliasNameSets

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

be an input to the A2L-Generator.

*Attribute Type Mul. Kind Note*

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortLabel xml.sequenceOffset=10

1..\* aggr AliasNames contained in the AliasNameSet.

**Tags:** atp.Splitkey=shortLabel

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

referenceB

*Class* **AliasNameSet**

aliasName AliasNameAssig nment

*Class* **AnyInstanceRef**

Ref

contextEle ment

117 of 179

*Base* ARObject,AtpInstanceRef

*Attribute Type Mul. Kind Note*

ase

*Class* **ApplicationArrayDataType**

*Attribute Type Mul. Kind Note*

<span id="page-117-0"></span>data type.

<span id="page-117-1"></span>element [ApplicationArray](#page-117-2) [Element](#page-117-2)

*Class* **ApplicationArrayElement**

ArraySizeHandli

[ArraySizeSema](#page-120-3) [nticsEnum](#page-120-3)

[ApplicationPrimi](#page-119-0) [tiveDataType](#page-119-0)

ngEnum

*Attribute Type Mul. Kind Note*

dynamicAr raySizePro

arraySizeH andling

<span id="page-117-3"></span>arraySizeS emantics

indexData Type

<span id="page-117-4"></span>maxNumb erOfEleme

nts

118 of 179

file

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Note* An application data type which is an array, each element is of the same application

*Base* [ARElement,](#page-115-2) ARObject, [ApplicationCompositeDataType,](#page-118-0) [ApplicationDataType,](#page-118-1) Atp

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, AutosarDataType, Collectable Element, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

String 0..1 attr Specifies the profile which the array will follow if it

routine.

<span id="page-117-2"></span>**Table A.5: ApplicationArrayDataType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of the elements of an application array data type.

*Base* ARObject, [ApplicationCompositeElementDataPrototype,](#page-118-2) AtpFeature, AtpPrototype, [DataPrototype,](#page-127-0) [Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable](#page-151-2)

is a variable size array.

1 aggr This association implements the concept of an

0..1 attr The way how the size of the array is handled.

0..1 ref This reference can be taken to assign a

**Stereotypes:** atpVariation

symbolic name.

PositiveInteger 0..1 attr The maximum number of elements that the array can contain.

**Table A.6: ApplicationArrayElement**

— AUTOSAR CONFIDENTIAL —

0..1 attr This attribute controls how the information about the array size shall be interpreted.

> CompuMethod of category TEXTTABLE to the array. The texttable entries associate a textual value to an index number such that the element with that index number is represented by a

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

array element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for an interpolation

*Class* **ApplicationCompositeDataType (abstract)**

*Attribute Type Mul. Kind Note* – – – – –

Referrable, [Referrable](#page-151-2) *Attribute Type Mul. Kind Note*

*Class* **ApplicationDataType (abstract)**

bit-size, endianess, etc.

ApplicationDataTypes only.

*Attribute Type Mul. Kind Note* – – – – –

PackageableElement, [Referrable](#page-151-2)

<span id="page-118-3"></span>type [ApplicationData](#page-118-1) [Type](#page-118-1)

119 of 179

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for all application data types composed of other data types. *Base* [ARElement,](#page-115-2) ARObject, [ApplicationDataType,](#page-118-1) AtpBlueprint, AtpBlueprintable, Atp

Referrable, PackageableElement, [Referrable](#page-151-2)

*Class* **ApplicationCompositeElementDataPrototype (abstract)**

between target and context in instanceRefs.

Classifier, AtpType, AutosarDataType, CollectableElement, [Identifiable,](#page-134-2) Multilanguage

application data type (record or array). It is introduced to provide a better distinction

1 tref This represents the corresponding data type.

<span id="page-118-2"></span><span id="page-118-1"></span>**Stereotypes:** isOfType

<span id="page-118-0"></span>**Table A.7: ApplicationCompositeDataType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* This class represents a data prototype which is aggregated within a composite

*Base* ARObject, AtpFeature, AtpPrototype, [DataPrototype,](#page-127-0) [Identifiable,](#page-134-2) Multilanguage

**Table A.8: ApplicationCompositeElementDataPrototype**

*Note* ApplicationDataType defines a data type from the application point of view. Especially

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as

It should be possible to model the application level aspects of a VFB system by using

AutosarDataType, CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable,

**Table A.9: ApplicationDataType**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

it should be used whenever something "physical" is at stake.

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

*Class* **ApplicationPrimitiveDataType**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ApplicationRecordDataType**

application data types.

*Attribute Type Mul. Kind Note*

[ApplicationReco](#page-119-3) [rdElement](#page-119-3)

*Class* **ApplicationRecordElement**

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-119-2"></span>element (ordered)

120 of 179

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-119-0"></span>**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* An application data type which can be decomposed into prototypes of other

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Base* [ARElement,](#page-115-2) ARObject, [ApplicationCompositeDataType,](#page-118-0) [ApplicationDataType,](#page-118-1) Atp

**Table A.11: ApplicationRecordDataType**

*Note* Describes the properties of one particular element of an application record data type. *Base* ARObject, [ApplicationCompositeElementDataPrototype,](#page-118-2) AtpFeature, AtpPrototype, [DataPrototype,](#page-127-0) [Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable](#page-151-2)

**Table A.12: ApplicationRecordElement**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, AutosarDataType, Collectable Element, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

1..\* aggr Specifies an element of a record.

ApplicationrecordDataType.

**Stereotypes:** atpVariation

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a

<span id="page-119-3"></span>**Tags:** vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Base* [ARElement,](#page-115-2) ARObject, [ApplicationDataType,](#page-118-1) AtpBlueprint, AtpBlueprintable, Atp

<span id="page-119-1"></span>**Table A.10: ApplicationPrimitiveDataType**

Classifier, AtpType, AutosarDataType, CollectableElement, [Identifiable,](#page-134-2) Multilanguage

*Note* A primitive data type defines a set of allowed values.

Referrable, PackageableElement, [Referrable](#page-151-2)

*Class* **ApplicationSwComponentType**

*Attribute Type Mul. Kind Note* – – – – –

*Enumeration* **ArraySizeSemanticsEnum**

elements.

*Class* **AssemblySwConnector**

provider AbstractProvide

requester AbstractRequire

121 of 179

*Literal Description*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-120-0"></span>**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, [Referrable,](#page-151-2) [SwComponentType](#page-163-0)

*Note* The ApplicationSwComponentType is used to represent the application software.

*Base* [ARElement,](#page-115-2) ARObject, [AtomicSwComponentType,](#page-121-3) AtpBlueprint, AtpBlueprintable,

<span id="page-120-3"></span>**Table A.13: ApplicationSwComponentType**

<span id="page-120-2"></span>fixedSize This means that the ApplicationArrayDataType will always have a fixed number of

variableSize This implies that the actual number of elements in the ApplicationArrayDataType

<span id="page-120-1"></span>**Table A.14: ArraySizeSemanticsEnum**

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in

**Table A.15: AssemblySwConnector**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

might vary at run-time. The value of arraySize represents the maximum number of

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* This type controls how the information about the number of elements in an

ApplicationArrayDataType is to be interpreted.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

the context of a CompositionSwComponentType.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable,](#page-151-2) SwConnector

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

elements in the array.

*Attribute Type Mul. Kind Note*

dPortPrototype

dPortPrototype

AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable,

*Class* **AtomicSwComponentType (abstract)**

[Referrable,](#page-151-2) [SwComponentType](#page-163-0) *Attribute Type Mul. Kind Note*

[SwcInternalBeh](#page-169-1)

*Class* **AutosarDataPrototype (abstract)**

Referrable, [Referrable](#page-151-2) *Attribute Type Mul. Kind Note*

*Class* **CompositionSwComponentType**

<span id="page-121-1"></span>type AutosarDataTyp e

[avior](#page-169-1)

<span id="page-121-2"></span>internalBe havior

symbolPro

122 of 179

ps

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

decomposed and distributed across multiple ECUs.

*Note* An atomic software component is atomic in the sense that it cannot be further

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement,

«atpSplitable».

Point.shortLabel

SymbolProps 0..1 aggr This represents the SymbolProps for the

<span id="page-121-4"></span>**Table A.16: AtomicSwComponentType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [DataPrototype,](#page-127-0) [Identifiable,](#page-134-2) Multilanguage

**Table A.17: AutosarDataPrototype**

*Note* A CompositionSwComponentType aggregates SwComponentPrototypes (that in turn

SwComponentPrototypes among each others and towards the surface of the CompositionSwComponentType. By this means hierarchical structures of

CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement,

are typed by SwComponentTypes) as well as SwConnectors for primarily connecting

*Note* Base class for prototypical roles of an AutosarDataType.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

**Tags:** atp.recommendedPackage=SwComponentTypes

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

— AUTOSAR CONFIDENTIAL —

software-components can be created.

[Referrable,](#page-151-2) [SwComponentType](#page-163-0) *Attribute Type Mul. Kind Note*

<span id="page-121-3"></span>0..1 aggr The SwcInternalBehaviors owned by an

AtomicSwComponentType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

1 tref This represents the corresponding data type.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-121-0"></span>**Stereotypes:** isOfType

AtomicSwComponentType can be located in a different physical file. Therefore the aggregation is

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=internalBehavior, variation

vh.latestBindingTime=preCompileTime

\* aggr The instantiated components that are part of this composition. The aggregation of

aware: if the conditional existence of

RTE.

SwComponentPrototype is subject to variability with the purpose to support the conditional

SwComponentPrototypes is resolved post-build the deselected SwComponentPrototypes are still contained in the ECUs build but the instances are inactive in in that they are not scheduled by the

existence of a SwComponentPrototype. Please be

The aggregation is marked as atpSplitable in order to allow the addition of service components to the

The use case for having 0 components owned by the CompositionSwComponentType could be to deliver an empty CompositionSwComponentType to e.g. a supplier for filling the internal structure.

ECU extract during the ECU integration.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

establish a connection among PortPrototypes. They can have many roles in the context of a CompositionSwComponentType. Details are

The aggregation of SwConnectors is subject to variability with the purpose to support variant data

The aggregation is marked as atpSplitable in order to allow the extension of the ECU extract with

ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

AssemblySwConnectors between ApplicationSwComponentTypes and

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to

be applied for initValues of PPortComSpecs and

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** atp.Splitkey=constantValueMapping

Point.shortLabel

refined by subclasses.

connector SwConnector \* aggr SwConnectors have the principal ability to

flow.

integration.

Point.shortLabel

RPortComSpec.

— AUTOSAR CONFIDENTIAL —

<span id="page-122-0"></span>component [SwComponentP](#page-162-0) [rototype](#page-162-0)

constantVa lueMappin

123 of 179

ConstantSpecifi cationMappingS

et

g

\* ref Reference to the DataTypeMapping to be applied for the used ApplicationDataTypes in

> Background: when developing subsystems it may happen that ApplicationDataTypes are used on the surface of CompositionSwComponentTypes. In this case it would be reasonable to be able to also provide the intended mapping to the

ImplementationDataTypes. However, this mapping shall be informal and not technically binding for the implementers mainly because the RTE generator is not concerned about the CompositionSwComponentTypes.

Rationale: if the mapping of ApplicationDataTypes on the delegated and inner PortPrototype matches then the mapping to ImplementationDataTypes is

not impacting compatibility.

**Stereotypes:** atpSplitable

\* aggr This allows to define instantiation specific

instance specific scheduling.

Point.shortLabel

computation method.

**Table A.18: CompositionSwComponentType**

**Table A.19: CompuConstTextContent**

— AUTOSAR CONFIDENTIAL —

<span id="page-123-0"></span>vt VerbatimString 1 attr This represents a textual constant in the

**Tags:** atp.Splitkey=dataTypeMapping

properties for RTE Events, in particular for

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortLabel, variation

vh.latestBindingTime=codeGenerationTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

PortInterfaces.

dataTypeM apping

instantiatio nRTEEven tProps

124 of 179

[DataTypeMappi](#page-127-1)

InstantiationRT EEventProps

*Class* **CompuConstTextContent**

*Base* ARObject, CompuConstContent

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the textual content of a scale.

[ngSet](#page-127-1)

*Class* **CompuMethod**

<span id="page-124-1"></span>compuInter nalToPhys

compuPhy sToInternal

displayFor mat

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

DisplayFormatS

tring

*Class* **CompuRationalCoeffs**

*Base* ARObject

<span id="page-124-3"></span>compuDen ominator

<span id="page-124-2"></span>compuNu merator

125 of 179

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

CompuNominat orDenominator

CompuNominat orDenominator

coefficients of nominator and denominator.

<span id="page-124-0"></span>value and the mathematical representation.

**Tags:** atp.recommendedPackage=CompuMethods

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

*Note* This meta-class represents the ability to express the relationship between a physical

[Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

unit [Unit](#page-176-0) 0..1 ref This is the physical unit of the Physical values for

**Table A.20: CompuMethod**

*Note* This meta-class represents the ability to express a rational function by specifying the

**Table A.21: CompuRationalCoeffs**

— AUTOSAR CONFIDENTIAL —

Compu 0..1 aggr This specifies the computation from internal

Compu 0..1 aggr This represents the computation from physical

values to physical values.

**Tags:** xml.sequenceOffset=80

values to the internal values.

**Tags:** xml.sequenceOffset=90

0..1 attr This property specifies, how the physical value

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

1 aggr This is the denominator of the expression.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=20

1 aggr This is the numerator of the rational expression.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

which the CompuMethod applies.

shall be displayed e.g. in documents or measurement and calibration tools.

Note that this is still independent of the technical implementation in data types. It only specifies the formula how the internal value corresponds to its physical pendant.

*Class* **CompuScale**

*Base* ARObject

compuInve rseValue

compuScal eContents

126 of 179

desc MultiLanguage

aph

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

computation method.

OverviewParagr

CompuScaleCo

ntents

*Note* This meta-class represents the ability to specify one segment of a segmented

0..1 aggr <desc> represents a general but brief description

supports the case that the scale is not reversible

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=70; xml.type Element=false; xml.typeWrapperElement=false

**Tags:** vh.latestBindingTime=preCompileTime

methods every COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to be summed up. The sum is

The processing has to be done in order of the

particular scale. The name can for example be used to derive a programming language identifier.

CompuScale. The name will be used as is for the code generation, therefore it needs to be unique

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

this type of COMPU-METHOD, that

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=60

0..1 aggr This represents the computation details of the

**Stereotypes:** atpVariation

COMPU-SCALES overlap.

COMPU-SCALE elements.

**Tags:** xml.sequenceOffset=35

**Tags:** xml.sequenceOffset=20

within the generation context.

**Tags:** xml.sequenceOffset=25

generators to get a C identifier for the

finally transmitted.

xml.sequenceOffset=40

of the object in question.

CompuConst 0..1 aggr This is the inverse value of the constraint. This

per se.

scale.

<span id="page-125-0"></span>lowerLimit Limit 0..1 attr This specifies the lower limit of the scale.

mask PositiveInteger 0..1 attr In difference to all the other computational

shortLabel Identifier 0..1 attr This element specifies a short name for the

<span id="page-125-1"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code

— AUTOSAR CONFIDENTIAL —

<span id="page-126-0"></span>upperLimit Limit 0..1 attr This specifies the upper limit of a of the scale.

<span id="page-126-1"></span>**Table A.22: CompuScale**

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to specify constraints on data.

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

[Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

<span id="page-126-3"></span>**Table A.23: DataConstr**

*Note* This meta-class represents the ability to express one specific data constraint rule.

Integer 0..1 attr This attribute describes the category of a

[DataConstrRule](#page-126-3) \* aggr This is one particular rule within the data constraints.

**Tags:** atp.recommendedPackage=DataConstrs

*Class* **DataConstr**

*Class* **DataConstrRule**

*Base* ARObject

constrLeve

internalCo nstrs

<span id="page-126-2"></span>physConst

127 of 179

rs

l

dataConstr Rule

**Stereotypes:** atpVariation

xml.sequenceOffset=50

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=30; xml.type Element=false; xml.typeWrapperElement=false

constraint. One of its functions is in the area of constraint violation, where it can be used from a certain level, to produce error messages.

The lower the level, the more stringent the check.

domain (as opposed to the physical domain).

physical domain (as opposed to the internal

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Used to distinguish hard or soft limits.

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

InternalConstrs 0..1 aggr Describes the limitations applicable on the internal

[PhysConstrs](#page-147-2) 0..1 aggr Describes the limitations applicable on the

domain).

**Table A.24: DataConstrRule**

— AUTOSAR CONFIDENTIAL —

*Class* **DataPrototype (abstract)**

<span id="page-127-0"></span>[Referrable](#page-151-2)

[s](#page-164-0)

*Class* **DataTypeMap**

*Base* ARObject

[SwDataDefProp](#page-164-0)

swDataDef Props

application DataType

implement ationDataT

dataTypeM

modeRequ estTypeMa

128 of 179

ap

p

ype

*Note* Base class for prototypical roles of any data type.

implementing ImplementationDataType.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

ModeRequestT

ypeMap

[ApplicationData](#page-118-1)

[Implementation](#page-135-0) [DataType](#page-135-0)

[Type](#page-118-1)

*Class* **DataTypeMappingSet**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

<span id="page-127-2"></span>**Table A.25: DataPrototype**

0..1 aggr This property allows to specify data definition

1 ref This is the corresponding ApplicationDataType

ImplementationDataType.

1 ref This is the corresponding

<span id="page-127-1"></span>**Table A.26: DataTypeMap**

ImplementationDataTypes. In addition, it can contain mappings between

[Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

**Table A.27: DataTypeMappingSet**

— AUTOSAR CONFIDENTIAL —

[DataTypeMap](#page-127-2) \* aggr This is one particular association between an

ApplicationDataType and its ImplementationDataType.

\* aggr This is one particular association between an ModeDeclarationGroup and its ImplementationDataType.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents a list of mappings between ApplicationDataTypes and

ImplementationDataTypes and ModeDeclarationGroups.

**Tags:** atp.recommendedPackage=DataTypeMappingSets *Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

properties which apply on data prototype level.

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-134-2) MultilanguageReferrable,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents the relationship between ApplicationDataType and its

*Class* **EcuInstance**

associated ComIPduG roup

associated PdurIPduG roup

clientIdRan

comConfig urationGw TimeBase

comConfig urationRxT imeBase

comConfig urationTxTi meBase

comEnable MDTForCy clicTransm ission

commCont roller

diagnostic Address

129 of 179

Communication Controller

Connector

connector Communication

ge

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

**Tags:** atp.recommendedPackage=EcuInstances

PackageableElement, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

ISignalIPduGro

up

*Note* ECUInstances are used to define the ECUs used in the topology. The type of the ECU

*Base* ARObject, CollectableElement, FibexElement, [Identifiable,](#page-134-2) MultilanguageReferrable,

<span id="page-128-0"></span>is defined by a reference to an ECU specified with the ECU resource description.

\* ref With this reference it is possible to identify which

CommunicationConnector/ ECU.

ISignalIPduGroup.

PdurIPduGroup \* ref With this reference it is possible to identify which

ClientIdRange 0..1 aggr Restriction of the Client Identifier for this Ecu to an

communication.

module in seconds.

module in seconds.

has cyclicTiming assigned or

\* aggr All channels controlled by a single controller.

1..\* aggr CommunicationControllers of the ECU.

Boolean 0..1 attr Enables for the Com module of this EcuInstance

Integer 0..1 attr An ECU specific ID for responses of diagnostic routines.

TimeValue 0..1 attr The period between successive calls to

TimeValue 0..1 attr The period between successive calls to

TimeValue 0..1 attr The period between successive calls to

> 0).

— AUTOSAR CONFIDENTIAL —

ISignalIPduGroups are applicable for which

Only top level ISignalIPduGroups shall be referenced by an EcuInstance. If an ISignalIPduGroup contains other

ISignalIPduGroups than these contained

PduR IPdu Groups are applicable for which

allowed range of numerical values. The Client Identifier of the transaction handle is generated by

Com\_MainFunctionRx of the AUTOSAR COM

Com\_MainFunctionTx of the AUTOSAR COM

the minimum delay time monitoring for cyclic and repeated transmissions (TransmissionModeTiming

eventControlledTiming with numberOfRepetitions

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the client RTE for inter-Ecu Client/Server

Com\_MainFunctionRouteSignals of the AUTOSAR COM module in seconds.

CommunicationConnector/ ECU.

ISignalIPduGroups shall not be referenced by the EcuInstance. Contained ISignalIPduGroups are associated to an EcuInstance via the top level

0..1 aggr This represents the diagnostic-related properties

SwitchPortGroups based on VLAN and/or CouplingPort.pncMapping shall be performed for this EcuInstance. If not defined the derivation shall

seconds. This reset time is valid for the reset of PN requests in the EIRA and in the ERA.

• true: sleep mode is supported

• false: sleep mode is not supported

Note: This flag may only be set to "true" if the feature is supported by both hardware and basic

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the V2X stack on the given EcuInstance.

0..1 attr This attribute is used to control the existence of

**Tags:** atp.Status=obsolete

of an entire ECU.

not be done.

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait

Boolean 1 attr Specifies whether the ECU instance may be put to a "low power mode"

software.

Boolean 1 attr Driver support for wakeup over Bus.

**Table A.28: EcuInstance**

— AUTOSAR CONFIDENTIAL —

in PNC\_PREPARE\_SLEEP.

TimeValue 0..1 attr Specifies the runtime of the reset timer in

Boolean 0..1 attr Defines whether the derivation of

partition EcuPartition \* aggr Optional definition of Partitions within an Ecu.

diagnostic Props

ethSwitchP ortGroupD erivation

pnResetTi me

pncPrepar eSleepTim

sleepMode Supported

v2xSuppor

wakeUpOv erBusSupp orted

130 of 179

ted

er

DiagnosticEcuP

V2xSupportEnu

m

rops

*Class* **EcucModuleConfigurationValues**

has two different roles:

BSW module vendor.

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

by the implementation and cannot be changed.

definition EcucModuleDef 1 ref Reference to the definition of this

<span id="page-130-0"></span>the RTE and ECU Infrastructure.

fill parameters with initial values.

PackageableElement, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

RevisionLabelSt

EcucConfigurati onVariantEnum

ring

container EcucContainerV alue

ecucDefEd ition

implement ationConfi gVariant

131 of 179

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as

These two EcucModuleConfigurationValues are used when the base

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess *Base* [ARElement,](#page-115-2) ARObject, CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable,

As part of the BSW module description, the EcucModuleConfigurationValues element

The preconfiguredConfiguration contains values for those parameters which are fixed

EcucModuleConfigurationValues (as part of the base ECU configuration) is created to

1..\* aggr Aggregates all containers that belong to this

atpVariation: [RS\_ECUC\_00078]

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=definition, shortName,

EcucModuleConfigurationValues element. Typically, this is a vendor specific module

Parameter definition to which this values conform

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules

between the definition and value revision labels is

provides. If this element is not used in a particular

recommendedConfiguration) then the value must be one of VariantPreCompile, VariantLinkTime,

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

EcucModuleConfigurationValues element

role (e.g. preconfiguredConfiguration or

module configuration.

variationPoint.shortLabel vh.latestBindingTime=postBuild

xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=-10

up to the module's vendor.

1 attr Specifies the kind of deliverable this

VariantPostBuild.

— AUTOSAR CONFIDENTIAL —

1 attr This is the version info of the ModuleDef ECUC

configuration.

to / are based on.

The recommendedConfiguration contains parameter values recommended by the

0..1 ref Referencing the BSW module description, which

published information.

<span id="page-131-0"></span>**Table A.29: EcucModuleConfigurationValues**

this EcucModuleConfigurationValues element is configuring. This is optional because the

EcucModuleConfigurationValues element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common"

Configuration that is relevant for the ECU configured with that ECU Configuration

software modules that are present on this ECU.

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

1..\* ref References to the configuration of individual

atpVariation: [RS\_ECUC\_0079]

**Stereotypes:** atpVariation

moduleDe scription

BswImplementa

tion

*Class* **EcucValueCollection**

ecucValue [EcucModuleCo](#page-130-0)

[s](#page-130-0)

132 of 179

[nfigurationValue](#page-130-0)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

PackageableElement, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

*Note* This represents the anchor point of the ECU configuration description.

**Tags:** atp.recommendedPackage=EcucValueCollections

ecuExtract [System](#page-174-0) 1 ref Represents the extract of the System

*Base* [ARElement,](#page-115-2) ARObject, CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable,

Description.

**Table A.30: EcucValueCollection**

— AUTOSAR CONFIDENTIAL —

*Class* **FlatInstanceDescriptor**

Use cases:

<span id="page-132-1"></span>ecuExtract Reference

swDataDef Props

133 of 179

[SwDataDefProp](#page-164-0)

[s](#page-164-0)

name (shortName) to it.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

extract of the system description

*Base* ARObject, [Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable](#page-151-2)

<span id="page-132-2"></span>role Identifier 0..1 attr The role denotes the particular role of the

*Note* Represents exactly one node (e.g. a component instance or data element) of the

<span id="page-132-0"></span>instance tree of a software system. The purpose of this element is to map the various nested representations of this instance to a flat representation and assign a unique

• Specify a unique name for an instance of a component prototype in the ECU

Note that in addition it is possible to assign alias names via AliasNameAssignment.

AtpFeature 0..1 iref Refers to the instance in the ECU extract. This is

an ECU extract.

valid only, if the FlatMap is used in the context of

SwcInternalBehavior, it is not enough to state the

aggregated data prototype as target. In addition, the reference shall also include the complete path identifying instance of the component prototype and the AtomicSoftwareComponentType, which is refered by the particular SwcInternalBehavior.

downstream memory location described by this

It applies to use case where one upstream object results in multiple downstream objects, e.g. ModeDeclarationGroupPrototypes which are measurable. In this case the RTE will provide locations for current mode, previous mode and

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The reference shall be such that it uniquely defines the object instance. For example, if a data

prototype is declared as a role within an

SwcInternalBehavior as context and the

**Tags:** xml.sequenceOffset=40

0..1 aggr The properties of this FlatInstanceDescriptor.

FlatInstanceDescriptor.

next mode.

— AUTOSAR CONFIDENTIAL —

• Specify unique names of measurable data to be used by MCD tools • Specify unique names of calibration data to be used by MCD tool

"upstream" descriptions, wich could be the system or system extract description, the basic software module description or (if a flat map is used in preliminary context) a description of an atomic component or composition. This reference is optional in case the flat map is used in ECU

The reference shall be such that it uniquely defines the object instance in the given context. For example, if a data prototype is declared as a role within an SwcInternalBehavior, it is not enough to state the SwcInternalBehavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying the instance of the component prototype that contains the particular

instance of SwcInternalBehavior.

**Tags:** xml.sequenceOffset=20

AtpFeature 0..1 iref Refers to the instance in the context of an

context.

<span id="page-133-0"></span>**Table A.31: FlatInstanceDescriptor**

RootSwCompositionPrototype for which it is used, i.e. it can be applied to a system,

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve name conflicts. The scope is given by the

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

[Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

system extract or ECU-extract.

*Attribute Type Mul. Kind Note*

by a RootSwCompositionPrototype.

**Tags:** atp.recommendedPackage=FlatMaps

upstreamR eference

*Class* **FlatMap**

134 of 179

1..\* aggr A descriptor instance aggregated in the flat map.

distributed over several files.

vh.latestBindingTime=postBuild

Point.shortLabel

borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-134-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

— AUTOSAR CONFIDENTIAL —

paragraph) description what the object in question

intended to be collected into overview tables. This property helps a human reader to identify the

More elaborate documentation, (in particular how

is about. It is only one paragraph! Desc is

the object is built or used) should go to

semantics of the Identifiable. It affects the expected existence of attributes and the

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

applicability of constraints.

identifiable object.

<span id="page-134-2"></span>**Table A.32: FlatMap**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if it is

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

instance [FlatInstanceDes](#page-132-0) [criptor](#page-132-0)

*Class* **Identifiable (abstract)**

<span id="page-134-1"></span>desc MultiLanguage

135 of 179

aph

contain Identifiables.

OverviewParagr

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, [Referrable](#page-151-2)

defining a model element (e.g. the ECU

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

a DocumentationBlock.

0..1 aggr This represents more information about how the

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

<span id="page-135-0"></span>**Table A.33: Identifiable**

AutosarDataType, CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

String 0..1 attr Specifies the profile which the array will follow in

case this data type is a variable size array.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

annotation Annotation \* aggr Possibility to provide additional notes while

uuid String 0..1 attr The purpose of this attribute is to provide a

introductio

Documentation

*Class* **ImplementationDataType**

dynamicAr raySizePro

file

136 of 179

correspond to a typedef in C-code.

PackageableElement, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

Block

n

notes.

\* aggr Specifies an element of an array, struct, or union

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

AUTOSAR toolchain is supposed to trigger data

data type.

SymbolProps 0..1 aggr This represents the SymbolProps for the

**Table A.34: ImplementationDataType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::

*Note* This is a general class allowing to apply additional SwDataDefProps to particular

of the MCD information is described in the data type (in case of

This class overcomes such a restriction if applied properly.

NameToken 0..1 attr This attribute is used to control which part of the

<span id="page-136-2"></span>type definitions.

Typically the accessibility and further information like alias names for a particular data

This is a strong restriction in the reuse of data typed because the data type should be

0..1 aggr This is the particular ParameterDataPrototypes on

1 aggr These are the particular data definition properties

0..1 aggr This is the particular VariableDataPrototypes on

which shall be applied

which the swDataDefProps shall be applied.

which the swDataDefProps shall be applied.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

is modeled on the level of DataPrototypes (especially VariableDataPrototypes, ParameterDataPrototypes). But due to the recursive structure of the meta-model concerning data types (a composite (data) type consists out of data prototypes) a part

re-used for different VariableDataPrototypes and ParameterDataPrototypes to guarantee type compatibility on C-implementation level (e.g. data of a Port is stored in PIM or a ParameterDataPrototype used as ROM Block and shall be typed by the

**Table A.35: InstantiationDataDefProps**

— AUTOSAR CONFIDENTIAL —

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

subElemen t (ordered)

symbolPro

typeEmitte

ps

r

Implementation DataTypeEleme

*Class* **InstantiationDataDefProps**

*Base* ARObject

<span id="page-136-1"></span>parameterI nstance

<span id="page-136-0"></span>swDataDef Props

variableIns tance

137 of 179

InstantiationDataDefProps

instantiations of a DataPrototype.

ApplicationCompositeDataType).

same data type as NVRAM Block).

*Attribute Type Mul. Kind Note*

AutosarParamet

[SwDataDefProp](#page-164-0)

AutosarVariable

erRef

[s](#page-164-0)

Ref

nt

*Class* **InternalBehavior (abstract)**

[ParameterData](#page-145-1) [Prototype](#page-145-1)

ConstantSpecifi cationMappingS

[DataTypeMappi](#page-127-1)

et

[ngSet](#page-127-1)

constantM emory

constantVa lueMappin

<span id="page-137-0"></span>dataTypeM apping

exclusiveA

rea

138 of 179

g

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-134-2)

<span id="page-137-1"></span>and basic software modules/clusters.

MultilanguageReferrable, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

*Note* Common base class (abstract) for the internal behavior of both software components

\* aggr Describes a read only memory object containing

InternalBehavior.

SwComponentType.

of memory objects.

Point.shortLabel

constant.

characteristic value(s) implemented by this

The characteristic value(s) might be shared between SwComponentPrototypes of the same

the software component or module

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=constantValueMapping

\* ref Reference to the ConstanSpecificationMapping to

\* ref Reference to the DataTypeMapping to be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=dataTypeMapping

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

InternalBehavior. The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

BswModuleEntities.

Point.shortLabel

ExclusiveArea \* aggr This specifies an ExclusiveArea for this

— AUTOSAR CONFIDENTIAL —

The aggregation of constantMemory is subject to variability with the purpose to support variability in

implementations. Typically different algorithms in the implementation are requiring different number

The shortName of ParameterDataPrototype has to be equal to the "C' identifier of the described

\* aggr This represents the set of

InternalBehavior.

Point.shortLabel

FALSE.

variable.

Point.shortLabel

**Table A.36: InternalBehavior**

— AUTOSAR CONFIDENTIAL —

ExclusiveAreaNestingOrder owned by the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

term "static" is used in the meaning of

object representing measurerment variables implemented by this software component. The

"non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is

The shortName of the VariableDataPrototype has to be equal with the "C' identifier of the described

The aggregation of staticMemory is subject to variability with the purpose to support variability in the software component's implementations.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Typically different algorithms in the implementation are requiring different number of memory objects.

\* aggr Describes a read and writeable static memory

exclusiveA reaNesting Order

staticMem ory

139 of 179

ExclusiveAreaN estingOrder

[VariableDataPr](#page-178-0)

[ototype](#page-178-0)

*Class* **McDataInstance**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport *Note* Describes the specific properties of one data instance in order to support measurement and/or calibration of this data instance.

as identifier and for display by the MC system.

• Its shortName is copied from the ECU Flat map (if applicable) and will be used

• The category is copied from the corresponding data type (ApplicationDataType

number of elements.

McdIdentifier 0..1 attr An optional attribute to be used to set the ASAM

instance into an array of data. The attribute determines the size of the array in terms of

ASAP2 DISPLAY\_IDENTIFIER attribute.

Flat Map. This allows to trace back to the original specification of the generated data instance. This link shall be added by the RTE generator mainly

• The McDataInstance may represent an array or struct in which only the subElements correspond to FlatMap

• The McDataInstance may represent a task local buffer for rapid prototyping access which is different from the "main instance"

used for measurement access.

the description of calibration data structures published by the RTE generator. This is used to support emulation methods inside the ECU, it is

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0..1 ref Reference to the corresponding entry in the ECU

The reference is optional because

0..1 aggr Reference to the corresponding data instance in

not required for A2L generation.

— AUTOSAR CONFIDENTIAL —

for documentation purposes.

entries.

• The symbol is the one used in the programming language. It will be used to find out the actual memory address by the final generation tool with the help of

if defined, otherwise ImplementationDataType) as far as applicable.

It is assumed that in the M1 model this part and all the aggregated and referred

elements (with the exception of the Flat Map and the references from ImplementationElementInParameterInstanceRef and McAccessDetails) are completely generated from "upstream" information. This means, that even if an element like e.g. a CompuMethod is only used via reference here, it will be copied into the M1 artifact which holds the complete McSupportData for a given Implementation.

arraySize PositiveInteger 0..1 attr The existence of this attribute turns the data

<span id="page-139-0"></span>The most important attributes are:

linker generated information.

*Base* ARObject, [Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

[FlatInstanceDes](#page-132-0)

Implementation ElementInPara meterInstanceR

ef

[criptor](#page-132-0)

displayIde ntifier

flatMapEnt

instanceIn Memory

140 of 179

ry

0..1 aggr Refers to "upstream" information on how the RTE

\* aggr An assignment between McDataInstances. This

0..1 aggr These are the generated properties resulting from

0..1 aggr Describes the implemented accessibility of data

Prototyping

role Identifier 0..1 attr An optional attribute to be used for additional

RptImplPolicy 0..1 aggr Describes the implemented code preparation for

[McDataInstance](#page-139-0) \* aggr This relation indicates, that the target element is

scheme.

— AUTOSAR CONFIDENTIAL —

based bypassing.

**Stereotypes:** atpVariation

uses this data instance. Use Case: Rapid

supports the indication of related McDataElement implementing the of ?RP global buffer", ?RP global measurement buffer", ?RP enabler flag".

decisions taken by the RTE generator for the actually implemented data instance. Only those properties are relevant here, which are needed for

the measurement and calibration system.

and modes by the rapid prototyping tooling.

information on the role of this data instance, for example in the context of rapid prototyping.

rapid prototyping at data accesses for a hook

part of a "struct" which is given by the source element. This information will be used by the final

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

generator to set up the correct addressing

mcDataAc cessDetail

mcDataAs signment

resultingPr operties

resultingR ptSwProtot ypingAcce

rptImplPoli

subElemen t (ordered)

141 of 179

ss

cy

McDataAccess

RoleBasedMcD ataAssignment

[SwDataDefProp](#page-164-0)

RptSwPrototypi ngAccess

Details

[s](#page-164-0)

s

address during final generation of the MC

configuration data (e.g. "A2L" file) . It shall be the name of the element in the programming language such that it can be identified in linker generated

In case the McDataInstance is part of composite data in the programming language, the symbol String may include parts denoting the element context, unless the context is given by the symbol attribute of an enclosing McDataInstance. This means in particular for the C language that the "." character shall be used as a separator between the name of a "struct" variable the name of one of

The symbol can differ from the shortName in case

It is an optional attribute since it may be missing in case the instance represents an element (e.g. a single array element) which has no name in the

of generated C data declarations.

symbol SymbolString 0..1 attr This String is used to determine the memory

information.

its elements.

<span id="page-141-2"></span>linker map.

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of

Thereby the alignment postfix needs to be consistent with the alignment attribute of

the SwAddrMethod. This is the default value if the attribute does not exist.

<span id="page-141-3"></span>**Table A.38: MemoryAllocationKeywordPolicyType**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a

— AUTOSAR CONFIDENTIAL —

common memory class by the means of the AUTOSAR Memory Mapping.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Table A.37: McDataInstance**

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

the SwAddrMethod and a variable alignment postfix.

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

**Tags:** atp.EnumerationValue=0

the related MemorySection.

*Package* M2::MSR::DataDictionary::AuxillaryObjects

**Tags:** atp.EnumerationValue=1

*Literal Description*

*Enumeration* **MemorySectionType**

<span id="page-141-0"></span>addrMethod ShortName

<span id="page-141-1"></span>addrMethod ShortName AndAlignment

142 of 179

This memory section is reserved for "virtual variables" that are computed by an MCD system during a measurement session but do not exist in the ECU memory.

<span id="page-142-4"></span>code To be used for mapping code to application block, boot block, external flash etc.

configData Constants with attributes that show that they reside in one segment for module

This memory section is reserved for "virtual parameters" that are taken for computing the values of so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same time "virtual parameters" are

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent parameters) during an offline-calibration

<span id="page-142-0"></span>var To be used for global or static variables. The expected initialization is specified with

<span id="page-142-1"></span>**Table A.39: MemorySectionType**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined

<span id="page-142-2"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

**Table A.40: ModeDeclaration**

— AUTOSAR CONFIDENTIAL —

ModeDeclaration.

generating the source code representation of this

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Literal Description*

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=5

**Tags:** atp.EnumerationValue=6

allocated in the ECU memory.

**Tags:** atp.EnumerationValue=7

**Tags:** atp.EnumerationValue=9

MultilanguageReferrable, [Referrable](#page-151-2)

the attribute sectionInitializationPolicy.

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-134-2)

<span id="page-142-5"></span>const To be used for global or static constants.

configuration.

session.

*Class* **ModeDeclaration**

in the meta-model.

*Attribute Type Mul. Kind Note*

<span id="page-142-3"></span>calprm To be used for calibratable constants of ECU-functions.

calibration Variables

excludeFrom

Flash

143 of 179

*Class* **ModeDeclarationGroup**

[Referrable](#page-151-2)

[ModeDeclaratio](#page-142-1)

ModeErrorBeha

ModeErrorBeha

*Class* **ModeDeclarationGroupPrototype**

*Attribute Type Mul. Kind Note*

[Referrable](#page-151-2)

<span id="page-143-2"></span>type [ModeDeclaratio](#page-143-3) [nGroup](#page-143-3)

[SwCalibrationA](#page-161-6) [ccessEnum](#page-161-6)

<span id="page-143-4"></span>initialMode [ModeDeclaratio](#page-142-1) [n](#page-142-1)

[n](#page-142-1)

vior

vior

<span id="page-143-5"></span>modeDecl aration

modeMana gerErrorBe havior

modeTran sition

modeUser ErrorBeha vior

onTransitio nValue

<span id="page-143-1"></span>swCalibrati onAccess

144 of 179

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified.

CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement,

occurred.

Time

mode user).

ModeTransition \* aggr This represents the avaliable ModeTransitions of

manager).

PositiveInteger 0..1 attr The value of this attribute shall be taken into

**Table A.41: ModeDeclarationGroup**

(ModeDeclarationGroup) which is provided or required in the given context.

component

**Table A.42: ModeDeclarationGroupPrototype**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration *Note* The ModeDeclarationGroupPrototype specifies a set of Modes

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-134-2) MultilanguageReferrable,

<span id="page-143-3"></span>1 ref The initial mode of the ModeDeclarationGroup.

1..\* aggr The ModeDeclarations collected in this ModeDeclarationGroup.

**Stereotypes:** atpVariation

0..1 aggr This represents the ability to define the error

the ModeDeclarationGroup

0..1 aggr This represents the definition of the error behavior

account by the RTE generator for

0..1 attr This allows for specifying whether or not the

be measured at run-time.

1 tref The "collection of ModeDeclarations" ( =

**Stereotypes:** isOfType

<span id="page-143-0"></span>the transition between two statuses.

This mode is active before any mode switches

**Tags:** vh.latestBindingTime=blueprintDerivation

behavior expected by the mode manager in case of errors on the mode user side (e.g. terminated

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode

programmatically representing a value used for

enclosing ModeDeclarationGroupPrototype can

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

ModeDeclarationGroup) supported by a

**Tags:** atp.recommendedPackage=ModeDeclarationGroups *Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

*Class* **ModeSwitchInterface**

<span id="page-144-3"></span>received.

<span id="page-144-4"></span>modeGrou

p

[Interface,](#page-149-1) [Referrable](#page-151-2) *Attribute Type Mul. Kind Note*

> [ModeDeclaratio](#page-143-0) [nGroupPrototyp](#page-143-0)

*Class* **NumericalValueSpecification**

*Base* ARObject, [ValueSpecification](#page-177-0)

*Attribute Type Mul. Kind Note*

[e](#page-143-0)

*Class* **PPortPrototype**

<span id="page-144-2"></span>providedInt erface

145 of 179

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

<span id="page-144-1"></span>value Numerical 1 attr This is the value itself.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* ARObject, AbstractProvidedPortPrototype, AtpBlueprintable, AtpFeature, Atp

*Note* Component port providing a certain port interface.

*Attribute Type Mul. Kind Note*

*Note* A mode switch interface declares a ModeDeclarationGroupPrototype to be sent and

CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Port](#page-149-1)

interface.

element. Note that the numerical value is a variant, it can be computed by a formula.

**Stereotypes:** atpVariation

**Stereotypes:** isOfType

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Table A.43: ModeSwitchInterface**

*Note* A numerical ValueSpecification which is intended to be assigned to a Primitive data

<span id="page-144-0"></span>**Table A.44: NumericalValueSpecification**

Prototype, [Identifiable,](#page-134-2) MultilanguageReferrable, [PortPrototype,](#page-149-0) [Referrable](#page-151-2)

[PortInterface](#page-149-1) 1 tref The interface that this port provides.

**Table A.45: PPortPrototype**

— AUTOSAR CONFIDENTIAL —

1 aggr The ModeDeclarationGroupPrototype of this mode

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

*Class* **ParameterAccess**

erRef

[s](#page-164-0)

initValue [ValueSpecificati](#page-177-0) [on](#page-177-0)

*Class* **ParameterInterface**

<span id="page-145-2"></span>parameter [ParameterData](#page-145-1)

146 of 179

[Prototype](#page-145-1)

accessedP arameter

<span id="page-145-3"></span>swDataDef Props

<span id="page-145-4"></span>Elements

ParameterDataPrototype.

*Attribute Type Mul. Kind Note*

and characteristic value definition.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

AutosarParamet

[SwDataDefProp](#page-164-0)

*Class* **ParameterDataPrototype**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::Data

*Base* ARObject, AbstractAccessPoint, AtpClassifier, AtpFeature, AtpStructureElement,

[Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable](#page-151-2)

*Note* The presence of a ParameterAccess implies that a RunnableEntity needs access to a

<span id="page-145-1"></span>**Table A.46: ParameterAccess**

signal like parameter and characteristic value communication patterns and parameter

0..1 aggr Specifies initial value(s) of the

ParameterDataPrototype

1..\* aggr The ParameterDataPrototype of this ParameterInterface.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* A parameter element used for parameter interface and internal behavior, supporting

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-121-4) [DataPrototype,](#page-127-0)

<span id="page-145-0"></span>**Table A.47: ParameterDataPrototype**

*Note* A parameter interface declares a number of parameter and characteristic values to be exchanged between parameter components and software components.

CollectableElement, DataInterface, [Identifiable,](#page-134-2) MultilanguageReferrable,

**Table A.48: ParameterInterface**

— AUTOSAR CONFIDENTIAL —

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

[Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable](#page-151-2)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

PackageableElement, [PortInterface,](#page-149-1) [Referrable](#page-151-2)

1 aggr Refernce to the accessed calibration parameter.

0..1 aggr This allows denote instance and access specific

properties, mainly input values and common axis.

*Class* **ParameterProvideComSpec**

*Attribute Type Mul. Kind Note*

connection. *Base* ARObject, PPortComSpec

[Prototype](#page-145-1)

*Class* **ParameterSwComponentType**

ConstantSpecifi cationMappingS

[DataTypeMappi](#page-127-1)

[InstantiationDat](#page-136-2) [aDefProps](#page-136-2)

et

[ngSet](#page-127-1)

SwComponentPrototypes

[Referrable,](#page-151-2) [SwComponentType](#page-163-0) *Attribute Type Mul. Kind Note*

<span id="page-146-1"></span>initValue [ValueSpecificati](#page-177-0) [on](#page-177-0)

parameter [ParameterData](#page-145-1)

constantM apping

dataTypeM apping

instantiatio nDataDefP rops

147 of 179

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

*Note* "Communication" specification that applies to parameters on the provided side of a

**Table A.49: ParameterProvideComSpec**

*Note* The ParameterSwComponentType defines parameters and characteristic values

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

accessible via provided Ports. The provided values are the same for all connected

CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement,

modified.

**Table A.50: ParameterSwComponentType**

— AUTOSAR CONFIDENTIAL —

<span id="page-146-2"></span>0..1 aggr The initial value applicable for the corresponding

\* ref Reference to the ConstanSpecificationMapping to

**Tags:** atp.Splitkey=constantMapping

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr The purpose of this is that within the context of a given SwComponentType some data def properties of individual instantiations can be

for the particular ParameterSwComponentType

The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

\* ref Reference to the DataTypeMapping to be applied

be applied for the particular ParameterSwComponentType

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpVariation

ParameterDataPrototype.

<span id="page-146-0"></span>1 ref The ParameterDataPrototype to which the ParameterComSpec applies.

*Class* **PhysConstrs**

*Base* ARObject

maxGradie

scaleConst r (ordered)

148 of 179

nt

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to express physical constraints. Therefore it

<span id="page-147-0"></span>lowerLimit Limit 0..1 attr This specifies the lower limit of the constraint.

maxDiff Numerical 0..1 attr Maximum difference that is permitted between two

monotony MonotonyEnum 0..1 attr This specifies the monotony constraints on the

unit [Unit](#page-176-0) 0..1 ref This is the unit to which the physical constraints

<span id="page-147-1"></span>upperLimit Limit 0..1 attr This specifies the upper limit of the constraint.

**Table A.51: PhysConstrs**

— AUTOSAR CONFIDENTIAL —

an axis.

Numerical 0..1 attr This element specifies the maximum slope that

and maps.

ScaleConstr \* aggr This is one particular scale which contributes to

specified limits.

the data constraints.

**Stereotypes:** atpVariation

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=80

**Stereotypes:** atpVariation

xml.sequenceOffset=30

may be used in curves and maps.

xml.sequenceOffset=20

**Tags:** vh.latestBindingTime=preCompileTime

consecutive values if the constraint is applied to

data object. Note that this applies only to curves

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=40; xml.type Element=false; xml.typeWrapperElement=false

relate to. In particular, it is the physical unit of the

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-147-2"></span>has (in opposite to InternalConstrs) a reference to a Unit.

*Class* **PhysicalDimension** *Package* M2::MSR::AsamHdo::Units

value is 2.

<span id="page-148-3"></span>luminousIn tensityExp

<span id="page-148-5"></span>molarAmo untExp

<span id="page-148-6"></span>temperatur eExp

149 of 179

*Note* This class represents a physical dimension. If the physical dimension of two units is

For example Energy and Torque share the same exponents (Nm).

*Base* [ARElement,](#page-115-2) ARObject, CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable,

<span id="page-148-1"></span>currentExp Numerical 0..1 attr This attribute represents the exponent of the

<span id="page-148-2"></span>lengthExp Numerical 0..1 attr The exponent of the physical dimension "length".

<span id="page-148-4"></span>massExp Numerical 0..1 attr The exponent of the physical dimension "mass".

Numerical 0..1 attr The exponent of the physical dimension

<span id="page-148-7"></span>timeExp Numerical 0..1 attr The exponent of the physical dimension "time".

**Table A.52: PhysicalDimension**

— AUTOSAR CONFIDENTIAL —

is related to the definition of the physical dimension.

**Tags:** atp.recommendedPackage=PhysicalDimensions

PackageableElement, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

<span id="page-148-0"></span>identical, then a conversion between them is possible. The conversion between units

Note that the equivalence of the exponents does not per se define the convertibility.

Please note further the value of an exponent does not necessarily have to be an integer number. It is also possible that the value yields a rational number, e.g. to compute the square root of a given physical quantity. In this case the exponent value would be a rational number where the numerator value is 1 and the denominator

physical dimension "electric current".

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=40

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Numerical 0..1 attr The exponent of the physical dimension "luminous intensity".

Numerical 0..1 attr The exponent of the physical dimension "quantity of substance".

"temperature".

*Class* **PortInterface (abstract)**

[Referrable](#page-151-2)

ServiceProvider

*Class* **PortPrototype (abstract)**

Enum

serviceKin

clientServe rAnnotatio

delegated PortAnnota

ioHwAbstr actionServ erAnnotati

modePortA nnotation

150 of 179

n

tion

on

d

<span id="page-149-1"></span>software component.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Note* Abstract base class for an interface that is either provided or required by a port of a

isService Boolean 1 attr This flag is set if the PortInterface is to be used for

<span id="page-149-0"></span>**Table A.53: PortInterface**

*Base* ARObject, AtpBlueprintable, AtpFeature, AtpPrototype, [Identifiable,](#page-134-2) Multilanguage

The aggregation of PortPrototypes is subject to variability with the purpose to support

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

the conditional existence of ports.

Referrable, [Referrable](#page-151-2) *Attribute Type Mul. Kind Note*

ClientServerAnn

DelegatedPortA nnotation

IoHwAbstraction ServerAnnotatio

ModePortAnnot

otation

n

ation

CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement,

communication between an

Otherwise the flag is not set.

0..1 attr This attribute provides further details about the nature of the applied service.

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

• ServiceSwComponentType

• EcuAbstractionSwComponentType

and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU.

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

\* aggr Annotations on this non voilatile data port.

\* aggr Annotations on this parameter port.

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

<span id="page-150-1"></span>**Table A.54: PortPrototype**

Prototype, [Identifiable,](#page-134-2) MultilanguageReferrable, [PortPrototype,](#page-149-0) [Referrable](#page-151-2)

<span id="page-150-3"></span>**Table A.55: RPortPrototype**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTE

*Base* ARObject, AbstractEvent, AtpClassifier, AtpFeature, AtpStructureElement,

[Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable](#page-151-2)

[PortInterface](#page-149-1) 1 tref The interface that this port requires, i.e. the port

**Stereotypes:** isOfType

\* iref Reference to the Modes that disable the Event.

**Tags:** atp.Splitkey=contextPort, contextMode DeclarationGroupPrototype, targetMode

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Stereotypes:** atpSplitable

Declaration

[RunnableEntity](#page-153-0) 0..1 ref RunnableEntity starts when the corresponding RTEEvent occurs.

**Table A.56: RTEEvent**

— AUTOSAR CONFIDENTIAL —

interface.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* ARObject, AbstractRequiredPortPrototype, AtpBlueprintable, AtpFeature, Atp

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

*Note* Abstract base class for all RTE-related events

*Attribute Type Mul. Kind Note*

[ModeDeclaratio](#page-142-1)

sender/receiver communication.

depends on another port providing the specified

nvDataPort Annotation

parameter PortAnnota

senderRec eiverAnnot ation

triggerPort Annotation

<span id="page-150-2"></span>requiredInt erface

disabledM ode

<span id="page-150-0"></span>startOnEve

151 of 179

nt

tion

NvDataPortAnn

ParameterPortA nnotation

SenderReceiver Annotation

TriggerPortAnn

otation

otation

*Class* **RPortPrototype**

*Class* **RTEEvent (abstract)**

Events

[n](#page-142-1)

*Primitive* **Ref**

Types

xsd.pattern.

• Identifier [required]

*Attribute Datatype Mul. Kind Note*

maxNumberOfElements/arraySize.c*()*

<span id="page-151-2"></span>namespace borders).

*Attribute Type Mul. Kind Note*

*Class* **Referrable (abstract)**

*Base* ARObject

152 of 179

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

*Note* This primitive denotes a name based reference. For detailed syntax see the

• first slash (relative or absolute reference) [optional]

This primitive is used by the meta-model tools to create the references.

**Tags:** xml.xsd.customType=REF; xml.xsd.pattern=/?[a-zA-Z][a-zA-Z0-9

base Identifier 0..1 attr This attribute reflects the base to be used for this

<span id="page-151-1"></span>index PositiveInteger 0..1 attr This attribute supports the use case to point on

**Table A.57: Ref**

**[constr\_2552] Index attribute is only valid for arrays** dThe index attribute in references is valid only if the reference target is an ApplicationArrayElement or if the reference target is an ImplementationDataTypeElement owned by an Implementation-DataType/ImplementationDataTypeElement of category ARRAY and has an attribute

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-151-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

— AUTOSAR CONFIDENTIAL —

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

reference.

data objects.

**Tags:** xml.attribute=true

**Tags:** xml.attribute=true

specific elements in an array. This is in particular required if arrays are used to implement particular

object. It needs to be unique within its context and is intended for humans but even more for technical

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** xml.enforceMinMultiplicity=true;

xml.sequenceOffset=-100

• a sequence of slashes and Identifiers [optional]

\_]{0,127}(/[a-zA-Z][a-zA-Z0-9\_]{0,127})\*; xml.xsd.type=string

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

\* ref Used CalibrationParameterValueSet for instance

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=flatMap

instances of the system

**Stereotypes:** isOfType

**Table A.59: RootSwCompositionPrototype**

— AUTOSAR CONFIDENTIAL —

RootSwCompositionPrototype.

1 tref We assume that there is exactly one top-level

composition that includes all Component

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

specific initialization of calibration parameters.

**Tags:** atp.Splitkey=calibrationParameterValueSet

<span id="page-152-0"></span>**Table A.58: Referrable**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including PortPrototypes, PortInterfaces,

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-134-2) MultilanguageReferrable,

flatMap [FlatMap](#page-133-0) 0..1 ref The FlatMap used in the scope of this

interconnected using SwConnectorPrototypes.

VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

components within a given System. According to the use case of the System, this may for example be the a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with only atomic SWCs.

Therefore the RootSwComposition will only occasionally contain all atomic software

components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level software composition will often contain empty compositions which represent

composed of several shortNameFragments.

shortName Fragment

ShortNameFrag

*Class* **RootSwCompositionPrototype**

subsystems.

[Referrable](#page-151-2)

CalibrationPara meterValueSet

[CompositionSw](#page-121-0) [ComponentTyp](#page-121-0)

[e](#page-121-0)

calibration Parameter ValueSet

softwareC omposition

153 of 179

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate

ment

*Class* **RunnableEntity**

argument (ordered)

asynchron ousServer CallResult Point

canBeInvo kedConcur rently

<span id="page-153-1"></span>dataReadA ccess

154 of 179

invocation on a server.

*Attribute Type Mul. Kind Note*

RunnableEntity Argument

AsynchronousS erverCallResult

Point

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior *Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponentType and are executed under control of the RTE.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, ExecutableEntity,

[Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable](#page-151-2)

<span id="page-153-0"></span>RunnableEntities are for instance set up to respond to data reception or operation

\* aggr This represents the formal definition of a an argument to a RunnableEntity.

The aggregation of

Point.shortLabel

Boolean 1 attr If the value of this attribute is set to "true" the

VariableAccess \* aggr RunnableEntity has implicit read access to

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

\* aggr The server call result point admits a runnable to

fetch the result of an asynchronous server call.

AsynchronousServerCallResultPoint is subject to

PortPrototypes and the variant existence of server

variability with the purpose to support the conditional existence of client server

call result points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

enclosing RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponentType). This

implies that it is the responsibility of the

value of this attribute is set to "false".

nv data of a nv data PortPrototype.

implementation of the RunnableEntity to take care of this form of concurrency. Note that the default

dataElement of a sender-receiver PortPrototype or

The aggregation of dataReadAccess is subject to

variability with the purpose to support the conditional existence of sender receiver ports or the variant existence of dataReadAccess in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

dataElement of a sender-receiver PortPrototype or nv data of a nv data PortPrototype. The result is passed back to the application by means of an

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data

dataElement of a sender-receiver PortPrototype or

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointByValue is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant

argument in the function signature.

receive points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

nv data of a nv data PortPrototype.

existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

nv data of a nv data PortPrototype.

send points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

dataElement of a sender-receiver PortPrototype or

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data

VariableAccess \* aggr RunnableEntity has explicit read access to

Point.shortLabel

implementation.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

VariableAccess \* aggr RunnableEntity has explicit write access to

VariableAccess \* aggr RunnableEntity has explicit read access to

dataReceiv ePointByAr gument

dataReceiv ePointByV alue

dataSendP

oint

155 of 179

dataElement of a sender-receiver PortPrototype or

The aggregation of dataWriteAccess is subject to

variability with the purpose to support the conditional existence of sender receiver ports or the variant existence of dataWriteAccess in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=externalTriggeringPoint,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

existence of mode access points in the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

aggregation of ModeAccessPoint is subject to variability with the purpose to support the

conditional existence of mode ports or the variant

**Tags:** atp.Splitkey=modeAccessPoint, variation

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

\* aggr The runnable has a mode access point. The

subject to variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in

subject to variability with the purpose to support the variant existence of internal triggering points in

\* aggr The aggregation of ExternalTriggeringPoint is

nv data of a nv data PortPrototype.

VariableAccess \* aggr RunnableEntity has implicit write access to

implementation.

Point.shortLabel

the implementation.

the implementation.

Point.shortLabel

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

variationPoint.shortLabel

\* aggr The aggregation of InternalTriggeringPoint is

<span id="page-155-0"></span>dataWriteA ccess

externalTri ggeringPoi

internalTrig geringPoin

modeAcce ssPoint

156 of 179

ExternalTriggeri

InternalTriggerin

ModeAccessPoi

gPoint

nt

ngPoint

nt

t

\* aggr The runnable has a mode switch point. The

implementation.

Point.shortLabel

implementation.

Point.shortLabel

conditional existence of

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

VariableAccess \* aggr The presence of a readLocalVariable implies that

aggregation of ModeSwitchPoint is subject to variability with the purpose to support the

existence of mode switch points in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

RunnableEntity needs read only access to a ParameterDataPrototype which may either be

variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of ParameterAccess (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

a RunnableEntity needs read access to a VariableDataPrototype in the role of implicitInterRunnableVariable or explicitInterRunnableVariable.

variability with the purpose to support the

explicitInterRunnableVariable or the variant existence of readLocalVariable (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

implicitInterRunnableVariable and

The aggregation of readLocalVariable is subject to

The aggregation of ParameterAccess is subject to

\* aggr The presence of a ParameterAccess implies that a

local or within a PortPrototype.

conditional existence of mode ports or the variant

modeSwitc hPoint

<span id="page-156-0"></span>parameter Access

readLocal Variable

157 of 179

ModeSwitchPoi

[ParameterAcce](#page-145-4)

nt

[ss](#page-145-4)

ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

Point.shortLabel

contract phase.

VariableAccess \* aggr The presence of a writtenLocalVariable implies

<span id="page-157-2"></span>symbol CIdentifier 1 attr The symbol describing this RunnableEntity's entry

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server

call points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

point. This is considered the API of the

VariableDataPrototype in the role of implicitInterRunnableVariable or explicitInterRunnableVariable.

implicitInterRunnableVariable and

explicitInterRunnableVariable or the variant existence of writtenLocalVariable (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

conditional existence of

implementation.

Point.shortLabel

<span id="page-157-0"></span>**Table A.60: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, DataInterface, [Identifiable,](#page-134-2) MultilanguageReferrable,

**Table A.61: SenderReceiverInterface**

— AUTOSAR CONFIDENTIAL —

1..\* aggr The data elements of this

SenderReceiverInterface.

\* aggr InvalidationPolicy for a particular dataElement

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

PackageableElement, [PortInterface,](#page-149-1) [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-178-0)

InvalidationPolic

[ototype](#page-178-0)

y

RunnableEntity and is required during the RTE

that a RunnableEntity needs write access to a

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the

PortPrototypes or the variant existence of server

serverCall Point

writtenLoc alVariable

*Class* **SenderReceiverInterface**

received.

<span id="page-157-1"></span>dataEleme

invalidation Policy

158 of 179

nt

*Class* **SwAddrMethod**

<span id="page-158-2"></span>memoryAll ocationKey wordPolicy

<span id="page-158-3"></span>sectionIniti alizationPo

<span id="page-158-1"></span>sectionTyp

<span id="page-158-5"></span>sharedAxis Type

159 of 179

e

licy

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Attribute Type Mul. Kind Note*

[MemoryAllocati](#page-141-2) [onKeywordPolic](#page-141-2)

SectionInitializat ionPolicyType

[MemorySection](#page-141-3)

*Package* M2::MSR::DataDictionary::Axis

[ApplicationPrimi](#page-119-0) [tiveDataType](#page-119-0)

*Base* ARObject, SwCalprmAxisTypeProps *Attribute Type Mul. Kind Note*

parameters.

[Type](#page-141-3)

*Class* **SwAxisGrouped**

[yType](#page-141-2)

*Note* Used to assign a common addressing method, e.g. common memory section, to data

[Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

<span id="page-158-4"></span>option Identifier \* attr This attribute introduces the ability to specify

**Tags:** atp.recommendedPackage=SwAddrMethods

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

<span id="page-158-0"></span>or code objects. These objects could actually live in different modules or components.

0..1 attr Enumeration to specify the name pattern of the Memory Allocation Keyword.

further intended properties of the MemorySection

These properties are handled as to be selected. The intended options are mentioned in the list.

In the Memory Mapping configuration, this option

variables (inclusive those which are implementing VariableDataPrototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarDataPrototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical

semantic as the attribute value "INIT"

0..1 attr Defines the type of memory sections which can be associated with this addresssing method.

0..1 ref This is the datatype of the calibration parameter providing the shared axis.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

in with the related objects shall be placed.

list is used to determine an appropriate

MemMapAddressingModeSet.

0..1 attr Specifies the expected initialization of the

mapped.

<span id="page-158-6"></span>**Table A.62: SwAddrMethod**

— AUTOSAR CONFIDENTIAL —

*Note* An SwAxisGrouped is an axis which is shared between multiple calibration

parameter provides the values for the group axis. The index satisfies the following convention:

as a base point index.

assigned to swAxisIndex.

**Tags:** xml.sequenceOffset=20

sharedAxisType.

<span id="page-159-2"></span>**Table A.63: SwAxisGrouped**

integration makes this individual to each parameter. The so-called grouped axis represents the counterpart to this. It is conceived as an independent parameter (see

[CompuMethod](#page-124-0) 0..1 ref This is the compuMethod which is expected for

SwAxisGeneric 0..1 aggr this specifies the properties of a generic axis if applicable.

dataConstr [DataConstr](#page-126-1) 0..1 ref Refers to constraints, e.g. for plausibility checks.

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class describes an axis integrated into a parameter (field etc.). The

1 aggr This property specifes the calibration parameter

be compatible to the type specified by

• 0 = value axis. in this case, the interpolation result of the referenced parameter is used

• The index should only be specified if the parameter under swCalprm contains more than one axis. It is standard practice for the axis index of parameters with more than one axis, to be set to 1, if data has not been

which serves as the input axis. In AUTOSAR, the type of the referenced Calibration parameter shall

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=30; xml.type Element=false; xml.typeWrapperElement=false

the axis. It is used in early stages if the particular

This allows to define e.g. a type of curve, where the input value is finalized at the access point.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

input-value is not yet available.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=90

0..1 ref This is the datatype of the input value for the axis.

AxisIndexType 0..1 attr Describes which axis of the referenced calibration

swAxisInd

<span id="page-159-1"></span>swCalprm Ref

compuMet hod

<span id="page-159-0"></span>inputVaria bleType

swAxisGen

eric

160 of 179

SwCalprmRefPr

oxy

*Class* **SwAxisIndividual**

*Package* M2::MSR::DataDictionary::Axis

[ApplicationPrimi](#page-119-0) [tiveDataType](#page-119-0)

class SwAxisGrouped). *Base* ARObject, SwCalprmAxisTypeProps *Attribute Type Mul. Kind Note*

ex

Integer 1 attr Maximum number of base points contained in the

Integer 1 attr Minimum number of base points contained in the

axis of a map or curve.

**Stereotypes:** atpVariation

xml.sequenceOffset=60

axis of a map or curve.

**Stereotypes:** atpVariation

\* aggr Refers to input variables of the axis. It is possible

application system.

compatible to "inputVariableType".

xml.sequenceOffset=70

following is valid:

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

to specify more than one variable. Here the

• The variable with the highest priority shall be given first. It is used in the generation of the code and is also displayed first in the

• All variables referenced shall be of the same physical nature. This is usually detected in that the conversion formulae affected refer back to the same SI-units.

In AUTOSAR this ensured by the constraint, that the referenced input variables shall use a type

• This multiple referencing allows a base point distribution for more than one input variable to be used. One example of this are the temperature curves which can depend both on the induction air

temperature and the engine temperature.

These variables can be displayed simultaneously by MCD systems (adjustment systems), enabling operating points to be shown in the curves.

**Tags:** xml.roleElement=false; xml.roleWrapper Element=true; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

of the axis. It is provided to support the case that the particular input variable is not yet known.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** xml.sequenceOffset=40

unit [Unit](#page-176-0) 0..1 ref This represents the physical unit of the input value

**Table A.64: SwAxisIndividual**

— AUTOSAR CONFIDENTIAL —

<span id="page-160-1"></span>swMaxAxis Points

<span id="page-160-2"></span>swMinAxis Points

<span id="page-160-0"></span>swVari ableRef (ordered)

161 of 179

SwVariableRefP

roxy

*Class* **SwBaseType**

*Literal Description*

*Class* **SwCalprmAxis**

<span id="page-161-5"></span>category CalprmAxisCate

goryEnum

DisplayFormatS

tring

*Base* ARObject

displayFor mat

162 of 179

file.

<span id="page-161-1"></span>notAccessi-

ble

*Package* M2::MSR::AsamHdo::BaseTypes

*Enumeration* **SwCalibrationAccessEnum**

*Attribute Type Mul. Kind Note* – – – – –

*Package* M2::MSR::DataDictionary::DataDefProperties

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Package* M2::MSR::DataDictionary::CalibrationParameter

*Attribute Type Mul. Kind Note*

<span id="page-161-0"></span>readOnly The element will only appear as read-only in an ASAP file.

*Note* This meta-class represents a base type used within ECU software.

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, BaseType, Collectable

Element, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

<span id="page-161-6"></span>**Table A.65: SwBaseType**

*Note* Determines the access rights to a data object w.r.t. measurement and calibration.

<span id="page-161-2"></span>readWrite The element will appear in the ASAP file with both read and write access.

*Note* This element specifies an individual input parameter axis (abscissa).

<span id="page-161-4"></span>**Table A.66: SwCalibrationAccessEnum**

axis.

baseType [SwBaseType](#page-161-3) 0..1 ref The SwBaseType to be used for the axis. Note

— AUTOSAR CONFIDENTIAL —

The element will not be accessible via MCD tools, i.e. will not appear in the ASAP

0..1 attr This property specifies the category of a particular

ApplicationDataTypes. The value shall be ignored.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** xml.sequenceOffset=30

that this is not applicable for

**Tags:** atp.Status=removed xml.sequenceOffset=110

0..1 attr This property specifies how the axis values shall be displayed e.g. in documents or in measurement and calibration tools.

**Tags:** xml.sequenceOffset=100

<span id="page-161-3"></span>**Tags:** atp.recommendedPackage=BaseTypes

AxisIndexType 0..1 attr This attribute specifies which axis is specified by

this is "1" or "2".

variables.

axis.

<span id="page-162-5"></span>**Table A.67: SwCalprmAxis**

*Note* This element specifies the input parameter axes (abscissas) of parameters (and

[SwCalprmAxis](#page-161-4) \* aggr One axis belonging to this SwCalprmAxisSet

<span id="page-162-0"></span>**Table A.68: SwCalprmAxisSet**

1 tref Type of the instance.

**Table A.69: SwComponentPrototype**

— AUTOSAR CONFIDENTIAL —

**Stereotypes:** isOfType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-134-2) MultilanguageReferrable,

*Note* Role of a software component within a composition.

*Attribute Type Mul. Kind Note*

the containing SwCalprmAxis.

**Tags:** xml.sequenceOffset=20

0..1 attr Describes the applicability of parameters and

**Tags:** xml.sequenceOffset=90

1 aggr specific properties depending on the type of the

For example in a curve this is usually "1". In a map

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=40; xml.type Element=true; xml.typeWrapperElement=false

**Tags:** xml.roleElement=true; xml.roleWrapper Element=false; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-162-2"></span>swAxisInd

swCalibrati onAccess

<span id="page-162-4"></span>swCalprm AxisTypeP rops

[SwCalibrationA](#page-161-6) [ccessEnum](#page-161-6)

SwCalprmAxisT ypeProps

*Class* **SwCalprmAxisSet**

*Class* **SwComponentPrototype**

[Referrable](#page-151-2)

<span id="page-162-1"></span>type [SwComponentT](#page-163-0) [ype](#page-163-0)

*Base* ARObject

<span id="page-162-3"></span>swCalprm Axis

163 of 179

*Package* M2::MSR::DataDictionary::CalibrationParameter

*Attribute Type Mul. Kind Note*

variables, if these are used adaptively).

ex

*Class* **SwComponentType (abstract)**

[Referrable](#page-151-2)

ds

ConsistencyNee

SwComponentD ocumentation

consistenc yNeeds

swCompon entDocum entation

164 of 179

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* [ARElement,](#page-115-2) ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

<span id="page-163-1"></span>port [PortPrototype](#page-149-0) \* aggr The PortPrototypes through which this

portGroup PortGroup \* aggr A port group being part of this component.

unitGroup [UnitGroup](#page-177-2) \* ref This allows for the specification of which

**Table A.70: SwComponentType**

— AUTOSAR CONFIDENTIAL —

CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement,

<span id="page-163-0"></span>\* aggr This represents the collection of

SwComponentType.

Point.shortLabel

Point.shortLabel

0..1 aggr This adds a documentation to the SwComponentType.

**Stereotypes:** atpVariation

variationPoint.shortLabel

xml.sequenceOffset=-10

ConsistencyNeeds owned by the enclosing

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

SwComponentType can communicate.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

UnitGroups are relevant in the context of

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

referencing SwComponentType.

**Tags:** vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=swComponentDocumentation,

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of PortPrototypes.

*Note* Base class for AUTOSAR software components.

*Attribute Type Mul. Kind Note*

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base* ARObject

additionalN ativeType Qualifier

165 of 179

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

baseType [SwBaseType](#page-161-3) 0..1 ref Base type associated with the containing data

object.

— AUTOSAR CONFIDENTIAL —

• Code generation policy provided by swRecordLayout

Instance MSR-DCI) has the task of implementing limitations.

SwDataDefProps covers various aspects:

unit, dataConstr, invalidValue

**Tags:** vh.latestBindingTime=codeGenerationTime

swCalprmAxisSet

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

<span id="page-164-0"></span>One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout and

swVariableAccessImplPolicy, swAddrMethod, swPointerTagetProps, baseType,

0..1 attr This attribute is used to declare native qualifiers of

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

pads ...) related to the current data object.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

the programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to be put into one

• Access policy for the MCD system, mainly expressed by swCalibrationAccess • Semantics of the data element, mainly expressed by compuMethod and/or

[CompuMethod](#page-124-0) 0..1 ref Computation method associated with the

<span id="page-165-1"></span>dataConstr [DataConstr](#page-126-1) 0..1 ref Data constraint for this data object.

semantics of this data object.

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

0..1 attr This property describes how a number is to be

**Tags:** xml.sequenceOffset=210

via a "typedef" to another ImplementationDatatype

to a base type directly

**Tags:** xml.sequenceOffset=215

0..1 aggr Optional value to express invalidity of the actual

**Tags:** xml.sequenceOffset=255

specifying the memory section itself.

**Tags:** xml.sequenceOffset=30

data element.

calibrating.

[SwAddrMethod](#page-158-0) 0..1 ref Addressing method related to this data object. Via

stepSize Float 0..1 attr This attribute can be used to define a value which

— AUTOSAR CONFIDENTIAL —

• the target type of a pointer (see

not refer to a base type directly

is added to or subtracted from the value of a DataPrototype when using up/down keys while

an association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

and calibration system.

0..1 ref This association denotes the

rendered e.g. in documents or in a measurement

ImplementationDataType of a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly referring to a base type. Especially

• redefinition of an ImplementationDataType

SwPointerTargetProps), if it does not refer

• the data type of an array or record element within an ImplementationDataType, if it does not refer to a base type directly

• the data type of an SwServiceArg, if it does

<span id="page-165-2"></span>compuMet hod

<span id="page-165-3"></span>displayFor mat

implement ationDataT

invalidValu

<span id="page-165-0"></span>swAddrMet

hod

166 of 179

e

ype

DisplayFormatS

[Implementation](#page-135-0) [DataType](#page-135-0)

[ValueSpecificati](#page-177-0)

[on](#page-177-0)

tring

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of

the referenced SwAddrMethod.

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

\* aggr Variables used for comparison in an MCD

0..1 aggr This specifies the properties of the axes in case of

a curve or map etc. This is mainly applicable to

**Tags:** xml.sequenceOffset=170; xml.type

be calculated from the value of another data

a host-variable for a bit variable. Only applicable

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** xml.sequenceOffset=220; xml.type

0..1 aggr Describes how the value of the data object has to

object (by the MCD system).

0..1 attr Implementation policy for this data object.

**Tags:** xml.sequenceOffset=230

**Tags:** xml.sequenceOffset=200

0..1 aggr Contains a reference to a variable which serves as

0..1 attr Specifies the read or write access by MCD tools

0..1 aggr Description of the binary representation in case of

AlignmentType 0..1 attr The attribute describes the intended alignment of

a bit variable.

for this data object.

calibration parameters.

process.

Element=false

to bit objects.

Element=false

— AUTOSAR CONFIDENTIAL —

swAlignme

swBitRepr esentation

<span id="page-166-0"></span>swCalibrati onAccess

<span id="page-166-2"></span>swCalprm AxisSet

swCompari sonVariabl

swDataDe pendency

swHostVar iable

<span id="page-166-1"></span>swImplPoli

167 of 179

cy

e

SwBitRepresent

[SwCalibrationA](#page-161-6) [ccessEnum](#page-161-6)

[SwCalprmAxisS](#page-162-5)

SwVariableRefP

SwDataDepend

SwVariableRefP

[SwImplPolicyEn](#page-168-2)

ation

[et](#page-162-5)

roxy

ency

roxy

[um](#page-168-2)

nt

requested quantization of data objects early on in

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present implicitly in the conversion

In the case of a development phase without a fixed conversion formula, a pre-specification can

The resolution is specified in the physical domain

method to be applied for interpolation. The keyword needs to be related to the interpolation

objects do not appear in the memory, their derivation is much more dependent on other

occur through swIntendedResolution.

according to the property "unit".

**Tags:** xml.sequenceOffset=240

routine which needs to be invoked.

objects and hence they shall have a

**Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

specify the real refresh timing.

**Tags:** xml.sequenceOffset=300

0..1 aggr This element specifies the frequency in which the

object involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by the MCD system.

So this attribute can be used in an early phase to express the desired refresh timing and later on to

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

0..1 aggr Specifies that the containing data object is a pointer to another data object.

swDataDependency .

0..1 ref Record layout for this data object.

**Tags:** xml.sequenceOffset=250

Numerical 0..1 attr The purpose of this element is to describe the

formula).

Identifier 0..1 attr This is a keyword identifying the mathematical

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual

— AUTOSAR CONFIDENTIAL —

the design process.

swIntende dResolutio

swInterpol ationMetho

swPointerT argetProps

<span id="page-167-0"></span>swRecordL ayout

swRefresh Timing

168 of 179

SwPointerTarge

SwRecordLayo

Multidimensiona

tProps

ut

lTime

d

n

SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

<span id="page-168-0"></span>unit [Unit](#page-176-0) 0..1 ref Physical unit associated with the semantics of this

<span id="page-168-2"></span>**Table A.71: SwDataDefProps**

*Note* Specifies the implementation strategy with respect to consistency mechanisms of

const forced implementation such that the running software within the ECU shall not

fixed This data element is fixed. In particular this indicates, that it might also be

queued The content of the data element is queued and the data element has 'event'

RTE Generator. This value is not applicable for parameters.

— AUTOSAR CONFIDENTIAL —

implemented e.g. as in place data, (#DEFINE).

modify it. For example implemented with the "const" modifier in C. This can be applied for parameters (not for those in NVRAM) as well as argument data

The data element is created for measurement purposes only. The data element is never read directly within the ECU software. In contrast to a "standard" data element in an unconnected provide port is, this unconnection is guaranteed for

semantics, i.e. data elements are stored in a queue and all data elements are processed in 'first in first out' order. The queuing is intended to be implemented by

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Tags:** xml.sequenceOffset=120

**Tags:** vh.latestBindingTime=preCompileTime

compuMethod is specified. If both units (this as well as via compuMethod) are specified the units

represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes CompuMethod, Unit, and BaseType.

data object. This attribute applies if no

**Tags:** xml.sequenceOffset=350

**Tags:** xml.sequenceOffset=355

0..1 ref The referenced ApplicationPrimitiveDataType

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

swTextPro

swValueBl ockSize

<span id="page-168-1"></span>valueAxisD ataType

[ApplicationPrimi](#page-119-0) [tiveDataType](#page-119-0)

*Enumeration* **SwImplPolicyEnum**

*Literal Description*

measurement

Point

169 of 179

variables.

prototypes.

*Package* M2::MSR::DataDictionary::DataDefProperties

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

measurementPoint data elements.

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

ps

<span id="page-169-2"></span>standard This is applicable for all kinds of data elements. For variable data prototypes the

<span id="page-169-0"></span>**Table A.72: SwImplPolicyEnum**

*Note* This meta-class represents a specialization of the general Implementation meta-class

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:** atp.recommendedPackage=SwcImplementations *Base* [ARElement,](#page-115-2) ARObject, CollectableElement, [Identifiable,](#page-134-2) Implementation, MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

with respect to the usage in application software.

directive.

*Class* **SwcImplementation**

behavior [SwcInternalBeh](#page-169-1) [avior](#page-169-1)

perInstanc eMemoryS

requiredRT EVendor

170 of 179

ize

**Tags:** atp.EnumerationValue=4

*Attribute Type Mul. Kind Note*

PerInstanceMe morySize

*Class* **SwcInternalBehavior**

'last is best' semantics applies. For parameter there is no specific implementation

1 ref The internal behavior implemented by this

\* aggr Allows a definition of the size of the per-instance

this case PerInstanceMemory.

**Stereotypes:** atpVariation

String 0..1 attr Identify a specific RTE vendor. This information is

general not possible.

aspects of the software-component with respect to the RTE, i.e. the RunnableEntities

<span id="page-169-1"></span>**Table A.73: SwcImplementation**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

and the RTEEvents they respond to.

*Attribute Type Mul. Kind Note*

[Behavior,](#page-137-1) MultilanguageReferrable, [Referrable](#page-151-2)

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-134-2) [Internal](#page-137-1)

— AUTOSAR CONFIDENTIAL —

memory for this implementation. The aggregation of PerInstanceMemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory objects, in

**Tags:** vh.latestBindingTime=preCompileTime

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

Implementation.

\* aggr Defines an AUTOSAR typed memory-block that

This is typically only useful if

SW-component.

permanent blocks.

of memory objects.

Point.shortLabel

Point.shortLabel

apply.

— AUTOSAR CONFIDENTIAL —

SwcInternalBehavior.

<span id="page-170-1"></span>event [RTEEvent](#page-150-3) \* aggr This is a RTEEvent specified for the particular

needs to be available for each instance of the

supportsMultipleInstantiation is set to "true" or if the component defines NVRAM access via

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support

implementations. Typically different algorithms in the implementation are requiring different number

variability in the software component's

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using DataReceivedEvents or due to different

scheduling needs of algorithms.

\* aggr Options how to generate the ExclusiveArea

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy vh.latestBindingTime=preCompileTime

related APIs. When no SwcExclusiveAreaPolicy is specified for an ExclusiveArea the default values

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-170-0"></span>arTypedPe rInstanceM emory

exclusiveA reaPolicy

171 of 179

SwcExclusiveAr

eaPolicy

[VariableDataPr](#page-178-0)

[ototype](#page-178-0)

\* aggr Implement state message semantics for

Point.shortLabel

both stop and restart.

Point.shortLabel

\* aggr Implement state message semantics for

establishing communication among runnables of the same component. The aggregation of explicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

stopping and restarting. The corresponding AtomicSwComponentType may either not support stop and restart, or support only stop, or support

establishing communication among runnables of the same component. The aggregation of implicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

**Tags:** atp.Splitkey=includedModeDeclaration

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

\* aggr The includedDataTypeSet is used by a software component for its implementation.

**Stereotypes:** atpSplitable

\* aggr This aggregation represents the included ModeDeclarationGroups

**Stereotypes:** atpSplitable

GroupSet

— AUTOSAR CONFIDENTIAL —

1 attr This attribute controls the behavior with respect to

<span id="page-171-1"></span>explicitInte rRunnable Variable

handleTer minationAn dRestart

<span id="page-171-0"></span>implicitInte rRunnable Variable

includedDa taTypeSet

includedM odeDeclar ationGroup

Set

172 of 179

[VariableDataPr](#page-178-0)

HandleTerminat ionAndRestartE

[VariableDataPr](#page-178-0)

IncludedDataTy

IncludedModeD eclarationGroup

peSet

Set

num

[ototype](#page-178-0)

[ototype](#page-178-0)

\* aggr The purpose of this is that within the context of a given SwComponentType some data def properties of individual instantiations can be

> InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes and component local

memories like "perInstanceParameter" or

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=instantiationDataDefProps,

vh.latestBindingTime=preCompileTime

this software component. The aggregation of PerInstanceMemory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

\* aggr Defines a per-instance memory object needed by

different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

the conditional existence of ports.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=portAPIOption, variation

vh.latestBindingTime=preCompileTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

that needs to be available for each instance of the software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

port-related calls from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support

\* aggr Defines parameter(s) or characteristic value(s)

modified. The aggregation of

"arTypedPerInstanceMemory".

variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

PortAPIOption \* aggr Options for generating the signature of

— AUTOSAR CONFIDENTIAL —

<span id="page-172-0"></span>instantiatio nDataDefP rops

perInstanc eMemory

perInstanc eParamete

portAPIOpt

ion

173 of 179

r

[InstantiationDat](#page-136-2) [aDefProps](#page-136-2)

PerInstanceMe

[ParameterData](#page-145-1) [Prototype](#page-145-1)

mory

<span id="page-173-0"></span>runnable [RunnableEntity](#page-153-0) \* aggr This is a RunnableEntity specified for the

serviceDep endency

sharedPar ameter

supportsM ultipleInsta ntiation

174 of 179

SwcServiceDep

[ParameterData](#page-145-1) [Prototype](#page-145-1)

endency

particular SwcInternalBehavior.

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of PortPrototypes using

DataReceivedEvents or due to different

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

conditional existence of ServiceNeeds.

physical file in order to support that

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

shared between SwComponentPrototypes of the same SwComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

\* aggr Defines parameter(s) or characteristic value(s)

different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

software-component can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance handle).

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

The SwcServiceDependency owned by an SwcInternalBehavior can be located in a different

SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the

\* aggr Defines the requirements on AUTOSAR Services

scheduling needs of algorithms.

Point.shortLabel

«atpSplitable».

Point.shortLabel

Point.shortLabel

Boolean 1 attr Indicate whether the corresponding

— AUTOSAR CONFIDENTIAL —

for a particular item.

\* aggr Proxy of a variation points in the C/C++

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

implementation.

<span id="page-174-0"></span>**Table A.74: SwcInternalBehavior**

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping

*Base* [ARElement,](#page-115-2) ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Collectable

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in

description specifying Communication and Topology.

**Tags:** atp.recommendedPackage=Systems

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX

Element, [Identifiable,](#page-134-2) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-2)

ContainerIPdus.

FibexElement \* ref Reference to ASAM FIBEX elements specifying

Element.

0..1 attr Version number of the Ecu Extract.

Communication and Topology.

All Fibex Elements used within a System

all FibexElements can be optional.

**Tags:** vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

address space for the routing of messages.

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

Description shall be referenced from the System

atpVariation: In order to describe a product-line,

\* ref Set of Client Identifiers that are used for inter-ECU client-server communication in the System.

variationPo intProxy

clientIdDefi nitionSet

containerI PduHeade rByteOrder

ecuExtract Version

fibexEleme

j1939Shar edAddress Cluster

175 of 179

nt

VariationPointPr

Constraints.

*Package* M2::AUTOSARTemplates::SystemTemplate

*Attribute Type Mul. Kind Note*

ClientIdDefinitio

RevisionLabelSt

J1939SharedAd dressCluster

nSet

ring

oxy

*Class* **System**

SW components to ECUs, mapping of data elements to signals, and mapping constraints).

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of SystemMapping can be provided by several parties using different names for the

This element is not required when the System description is used for a network-only use-case.

the partial networking request release information vector that is defined in bytes as an index starting

containing all software components in the System in a hierarchical structure. This element is not required when the System description is used for

atpVariation: The RootSwCompositionPrototype

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

while defining the System. The System documentation can be composed of several

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=systemDesignTime

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

information vector (in bytes).

0..1 aggr Aggregation of the root software composition,

a network-only use-case.

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of

pncVector Length

pncVector Offset

<span id="page-175-0"></span>rootSoftwa reComposi

systemDoc umentation

systemVer sion

176 of 179

[RootSwCompos](#page-152-0) [itionPrototype](#page-152-0)

RevisionLabelSt

ring

tion

SystemMapping.

Point.shortLabel

PositiveInteger 0..1 attr Length of the partial networking request release

PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of

with 0.

can vary.

Point.shortLabel

Point.shortLabel

xml.sequenceOffset=-10

1 attr Version number of the System Description.

Chapter \* aggr Possibility to provide additional documentation

chapters.

**Table A.75: System**

— AUTOSAR CONFIDENTIAL —

*Class* **TimingEvent**

*Class* **Unit**

<span id="page-176-1"></span>displayNa me

<span id="page-176-3"></span>factorSiTo Unit

<span id="page-176-2"></span>offsetSiTo Unit

177 of 179

<span id="page-176-4"></span>Events

TimingEvent

*Package* M2::MSR::AsamHdo::Units

*Attribute Type Mul. Kind Note*

offsetSiToUnit [{unit}]

[[unit]/{siUnit}]

SingleLanguage UnitNames

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTE

*Base* ARObject, AbstractEvent, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-134-2) MultilanguageReferrable, [RTEEvent,](#page-150-3) [Referrable](#page-151-2)

*Note* TimingEvent references the RunnableEntity that need to be started in response to the

<span id="page-176-5"></span>period TimeValue 1 attr Period of timing event in seconds. The value of

**Table A.76: TimingEvent**

*Note* This is a physical measurement unit. All units that might be defined should stem from SI units. In order to convert one unit into another factor and offset are defined.

offset (offsetSiToUnit ) are applied as follows:

**Tags:** atp.recommendedPackage=Units

PackageableElement, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

and the negation of the offset (offsetSiToUnit ) are applied.

*Base* [ARElement,](#page-115-2) ARObject, CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable,

<span id="page-176-0"></span>For the calculation from SI-unit to the defined unit the factor (factorSiToUnit ) and the

For the calculation from a unit to SI-unit the reciprocal of the factor (factorSiToUnit )

0..1 aggr This specifies how the unit shall be displayed in

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

ASAM MCD-2MC file.

Float 0..1 attr This is the factor for the conversion from SI Units to units.

Float 0..1 attr This is the offset for the conversion from and to siUnits.

Units.

— AUTOSAR CONFIDENTIAL —

documents or in user interfaces of tools.The displayName corresponds to the Unit.Display in an

The inverse is used for conversion from units to SI

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

y {siUnit} := (x\*{unit} - offsetSiToUnit [{unit}]) / (factorSiToUnit

x [{unit}] := y \* [{siUnit}] \* factorSiToUnit [[unit]/{siUnit}] +

this attribute shall be greater than zero.

0..1 ref This association represents the physical

**Table A.77: Unit**

<span id="page-177-2"></span>category denotes the unit system that the referenced units are associated to.

defined as well as specific unit systems for certain application domains.

*Base* [ARElement,](#page-115-2) ARObject, CollectableElement, [Identifiable,](#page-134-2) MultilanguageReferrable,

<span id="page-177-0"></span>**Table A.78: UnitGroup**

*Note* Base class for expressions leading to a value which can be used to initialize a data

shortLabel Identifier 0..1 attr This can be used to identify particular value

**Table A.79: ValueSpecification**

— AUTOSAR CONFIDENTIAL —

unit [Unit](#page-176-0) \* ref This represents one particular unit in the

In this way, e.g. country-specific unit systems (CATEGORY="COUNTRY") can be

In the same way a group of equivalent units, can be defined which are used in different countries, by setting CATEGORY="EQUIV\_UNITS". KmPerHour and

MilesPerHour could such be combined to one group named "vehicle\_speed". The unit MeterPerSec would not belong to this group because it is normally not used for vehicle speed. But all of the mentioned units could be combined to one group named

Note that the UnitGroup does not ensure the physical compliance of the units. This is

UnitGroup.

**Tags:** xml.sequenceOffset=20

elements of a record type.

specifications for human readers, for example

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

*Note* This meta-class represents the ability to specify a logical grouping of units.The

dimensions might be converted.

**Tags:** xml.sequenceOffset=50

dimension to which the unit belongs to. Note that only values with units of the same physical

<span id="page-177-1"></span>physicalDi mension

[PhysicalDimens](#page-148-0)

*Package* M2::MSR::AsamHdo::Units

"speed".

maintained by the physical dimension.

PackageableElement, [Referrable](#page-151-2)

*Attribute Type Mul. Kind Note*

*Class* **ValueSpecification (abstract)**

*Attribute Type Mul. Kind Note*

object.

*Base* ARObject

178 of 179

**Tags:** atp.recommendedPackage=UnitGroups

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

[ion](#page-148-0)

*Class* **UnitGroup**

*Class* **VariableDataPrototype**

initValue [ValueSpecificati](#page-177-0) [on](#page-177-0)

179 of 179

allocation can be avoided.

which it is used executes.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-121-4) [DataPrototype,](#page-127-0)

[Identifiable,](#page-134-2) MultilanguageReferrable, [Referrable](#page-151-2)

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means

**Table A.80: VariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

Document ID 789: AUTOSAR\_TR\_ModelingShowCases

<span id="page-178-0"></span>that most likely a VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies might lead to a situation where the memory

In particular, the value of a VariableDataPrototype is likely to change as the ECU on

0..1 aggr Specifies initial value(s) of the

VariableDataPrototype