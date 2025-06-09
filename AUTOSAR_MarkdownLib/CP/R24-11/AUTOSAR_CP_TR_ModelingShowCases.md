<span id="page-0-0"></span>**Document Title** Modeling Show Cases Report

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

published

• Editorial Changes

• Editorial Changes

• Initial Release

1 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

• Add Show case Structured Requirement

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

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

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 789

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Overview](#page-6-0) 7

[3 Measurement and Calibration](#page-7-0) 8

[3.1 Introductory Show Case](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.1.1 Physical System](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.1.1.1 Components Overview](#page-9-0) . . . . . . . . . . . . . . . . . 10 [3.1.1.2 The Environment](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [3.1.1.3 The Plant](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.1.1.4 The Controller](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [3.1.2 AUTOSAR Modeling](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [3.1.3 RTE Generation, Measurement and Calibration](#page-14-0) . . . . . . . . 15 [3.1.3.1 FlatMap](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.1.3.2 ECU Documentation, Measurement and Calibration](#page-15-1) 16 [3.1.4 A2L File](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [3.1.5 Implementation in C](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . 17 [3.1.6 A walk with T\\_Plant through the Show Case](#page-19-0) . . . . . . . . . 20 [3.1.6.1 Physical System](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20

> [3.1.6.1.1 Components](#page-19-2) . . . . . . . . . . . . . . . . . . . 20 [3.1.6.1.2 Equations](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21

> [3.1.6.2.1 Physical Dimension and Unit](#page-20-2) . . . . . . . . . . 21 [3.1.6.2.2 Application Data Type](#page-22-0) . . . . . . . . . . . . . . 23 [3.1.6.2.3 Port Interface](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [3.1.6.2.4 Software Components](#page-26-0) . . . . . . . . . . . . . . 27

[3.1.6.2 AUTOSAR Modeling](#page-20-1) . . . . . . . . . . . . . . . . . . 21

[3.1.6.3 System](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [3.1.6.4 ECU Configuration](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [3.1.6.5 RTE Generation](#page-35-0) . . . . . . . . . . . . . . . . . . . . 36 [3.1.6.6 Implementation in C](#page-36-0) . . . . . . . . . . . . . . . . . . 37 [3.1.6.7 A2L File](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [3.1.6.8 Measurement and Calibration Tool](#page-38-0) . . . . . . . . . . 39 [3.1.7 Show cases in the Example](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [3.1.7.1 CompositionSwComponentTypes](#page-39-1) . . . . . . . . . . . 40 [3.1.7.2 ParameterSwComponentTypes](#page-40-0) . . . . . . . . . . . . 41 [3.1.7.3 ApplicationSwComponentTypes](#page-41-0) . . . . . . . . . . . . 42 [3.1.7.4 ParameterInterfaces](#page-47-0) . . . . . . . . . . . . . . . . . . 48 [3.1.7.5 SenderReceiverInterfaces](#page-50-0) . . . . . . . . . . . . . . . 51 [3.1.7.6 ApplicationDataTypes, Category VALUE](#page-51-0) . . . . . . . 52 [3.1.7.7 Units](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [3.1.7.8 PhysicalDimensions](#page-56-0) . . . . . . . . . . . . . . . . . . 57 [3.1.7.9 SwAddrMethods](#page-59-0) . . . . . . . . . . . . . . . . . . . . 60

[3.2 Advanced Show Case](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [3.2.1 General Objectives of the Model Structure](#page-60-1) . . . . . . . . . . 61

3 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Contents**

[3.2.1.1 The Ecu Description](#page-60-2) . . . . . . . . . . . . . . . . . . 61 [3.2.1.2 The Ecu Extract](#page-60-3) . . . . . . . . . . . . . . . . . . . . . 61

[3.2.1.3 Data Types and Data Objects](#page-61-0) . . . . . . . . . . . . . 62 [3.2.1.4 Axis, Curves and Maps](#page-62-0) . . . . . . . . . . . . . . . . 63 [3.2.1.5 Axis, Curves and Maps on ApplicationDataType level](#page-62-1) 63

[3.2.1.6.2 Usage of Axis, Curves and Maps by Software](#page-65-0)

[3.2.1.6.3 Linking map and curve instances to its axes](#page-65-1)

[3.2.1.6.4 Linking axes instances to its working point in-](#page-66-0)

[3.2.1.7 Arrays of Maps and Axes](#page-69-0) . . . . . . . . . . . . . . . 70

[3.2.1.8 Measurement of Modes](#page-70-0) . . . . . . . . . . . . . . . . 71

[3.2.2 Show cases in the Example](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [3.2.2.1 CompositionSwComponentTypes](#page-72-1) . . . . . . . . . . . 73 [3.2.2.2 ParameterSwComponentTypes](#page-77-0) . . . . . . . . . . . . 78 [3.2.2.3 ApplicationSwComponentTypes](#page-79-0) . . . . . . . . . . . . 80 [3.2.2.4 ParameterInterfaces](#page-82-0) . . . . . . . . . . . . . . . . . . 83 [3.2.2.5 ModeSwitchInterfaces](#page-84-0) . . . . . . . . . . . . . . . . . 85 [3.2.2.6 SenderReceiverInterfaces](#page-85-0) . . . . . . . . . . . . . . . 86 [3.2.2.7 ApplicationDataTypes, Category BOOLEAN](#page-87-0) . . . . . 88 [3.2.2.8 ApplicationDataTypes, Category VALUE](#page-87-1) . . . . . . . 88 [3.2.2.9 ApplicationDataTypes, Category COM\\_AXIS](#page-91-0) . . . . 92 [3.2.2.10 ApplicationDataTypes, Category CURVE](#page-92-0) . . . . . . . 93 [3.2.2.11 ApplicationDataTypes, Category MAP](#page-93-0) . . . . . . . . 94 [3.2.2.12 ApplicationArrayDataTypes](#page-93-1) . . . . . . . . . . . . . . 94 [3.2.2.13 ApplicationRecordDataTypes](#page-95-0) . . . . . . . . . . . . . 96 [3.2.2.14 ModeDeclarationGroups](#page-95-1) . . . . . . . . . . . . . . . . 96 [3.2.2.15 Units](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [3.2.2.16 PhysicalDimensions](#page-97-0) . . . . . . . . . . . . . . . . . . 98 [3.2.2.17 SwAddrMethods](#page-98-0) . . . . . . . . . . . . . . . . . . . . 99

[4 Structured Requirements](#page-101-0) 102

[A Mentioned Class Tables](#page-108-0) 109

4 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

[4.1 Additional information \(M1 parameter\)](#page-101-1) . . . . . . . . . . . . . . . . . . 102 [4.2 Specification items as requirements](#page-104-0) . . . . . . . . . . . . . . . . . . . . 105 [4.3 Diagnostic requirements](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [4.4 Decomposition of requirements](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . 107

[3.2.1.6.5 Axis, Curves and Maps in the ECU Flat Map](#page-68-0) . 69

[3.2.1.7.1 Arrays of Maps and Axes in the ECU Flat Map](#page-69-1) 70

[3.2.1.8.1 Enabling Measurement of Modes](#page-70-1) . . . . . . . 71 [3.2.1.8.2 Modes in the ECU Flat Map](#page-70-2) . . . . . . . . . . 71

[3.2.1.6 Axis, Curves and Maps on DataPrototype and](#page-64-0)

[3.2.1.2.1 The ECU Flat Map](#page-60-4) . . . . . . . . . . . . . . . . 61

[SwComponentPrototype level](#page-64-0) . . . . . . . . . . . . . 65 [3.2.1.6.1 Instantiation of Axis, Curves and Maps](#page-64-1) . . . . 65

[Components](#page-65-0) . . . . . . . . . . . . . . . . . . . 66

[instances](#page-65-1) . . . . . . . . . . . . . . . . . . . . . 66

[stances](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . 67

**References**

<span id="page-4-0"></span>[1] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-4-1"></span>[2] Modeling Show Cases Examples

<span id="page-4-2"></span>[3] Software Component Template

<span id="page-4-3"></span>[4] Standardization Template

<span id="page-4-5"></span>[6] System Template

AUTOSAR\_CP\_EXP\_ModelingShowCases

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-4-4"></span>[5] Specification of Platform Types for Classic Platform

5 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

AUTOSAR\_CP\_SWS\_PlatformTypes

AUTOSAR\_CP\_TPS\_SystemTemplate

The objective of this report is the illustration and execution of AUTOSAR modeling and

Each show case focuses on a few specific topics and gives an overview of their basic usage and their application in the field. Where appropriate, the show cases are based

• explanatory background on the functional use case for which the specific part of

• explanation of the processing results of these AUTOSAR models (e.g. C code,

• snippets of the full-blown examples. The complete examples are provided in the

6 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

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

7 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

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

However, those advanced topics, their modeling in AUTOSAR as well as their transfer to a MC tool, is of particular interest: they are regularly needed and used the field. Therefore, the "Advanced Show Case" in chapter [3.2](#page-60-0) especially highlights these topics. This show case is directly derived from the real world modeling and structuring approach of a major Tier 1 in the powertrain domain. So it also illustrates "good practices" in the field for designing AUTOSAR systems which are to be measured and

<span id="page-7-1"></span><sup>1</sup>CURVEs are two dimensional functions defined via axis points and the corresponding function values.

8 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

Interpolation or extrapolation is used to calculate function values that are not directly defined.

As didactic simplification only a few data types were used, e.g. neither CURVEs

[2](#page-7-2) were chosen, nor any [ApplicationCompositeDataType](#page-111-0).

• Tuning of ECU internal environment models (e.g. for "virtual sensors")

• Collecting data for automated optimization of parameters

AUTOSAR CP R24-11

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

9 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

For the estimation of TP lant the following properties of the system are used:

of the air stream. TEnv can be measured directly.

Such topics are covered in the "Advanced Show Case", chapter [3.2.](#page-60-0)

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

10 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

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

11 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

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

AUTOSAR CP R24-11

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

12 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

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

AUTOSAR CP R24-11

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

13 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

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

This section gives a brief overview of the AUTOSAR modeling. More insight can be gained by browsing through the hyper-linked tables in section [3.1.7.](#page-39-0) These tables are generated from the AUTOSAR model of this show case. If this is still not sufficient, the complete model is available in .arxml format in

**Figure 3.6: Example [Composition](#page-39-2)**

In this show case the components specified in section [3.1.1.1](#page-9-0) are modeled as [Appli-](#page-113-0)

14 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

h mA Ks i

> h mA Ks i

in time step n we set eSumn[Ks] = LMaxESum [Ks].

current I<sup>n</sup> [mA], i.e. the output of the controller:

So the limitations of the eSum<sup>n</sup> guarantee, that

AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-4-1).

<span id="page-13-0"></span>**3.1.2 AUTOSAR Modeling**

[cationSwComponentType](#page-113-0)s.

The integral state eSum<sup>n</sup> of the controller is then amplified by k

AUTOSAR CP R24-11

to calculate the

To keep the example simple, no [SwcImplementation](#page-158-0)s were modeled. For some tasks, like generation of a MemMap for an embedded controller, this would be needed.

The in- and outputs of the [ApplicationSwComponentType](#page-113-0)s are modeled as [SenderReceiverInterface](#page-147-0). The internal state is realized as [implicitInter-](#page-160-0)[RunnableVariable](#page-160-0)s. Besides the illustrative aspect, the rationale for this design decision was that the internal state is likely to be used by more than one runnable in [ApplicationSwComponentType](#page-113-0)s (at least "outside" of an introductory show case).

For variables that should just be available for measurement in a MC tool, [arTyped-](#page-159-0)[PerInstanceMemory](#page-159-0)s are used. For this use case, no synchronization of access to the variable needs to be implemented, so the way with the least overhead was chosen.

All parameters in the specification of the components were put in a fourth [SwCompo-](#page-153-0)

A distinct [ParameterInterface](#page-137-0) was defined for the parameters of each of the three [ApplicationSwComponentType](#page-113-0)s. The respective [PPortPrototype](#page-136-0)s of the [Pa](#page-138-0)[rameterSwComponentType](#page-138-0) hold the [initValue](#page-138-1) for each [ParameterDataProto](#page-137-1)[type](#page-137-1) in the [PortPrototype](#page-141-0)s. Each [value](#page-136-1) is specified in a [ValueSpecification](#page-166-0)

The component types are instantiated in the [CompositionSwComponentType](#page-114-0) "[Com-](#page-39-2)

This [Composition](#page-39-2) is the type of the [rootSoftwareComposition](#page-164-0) of the ECU\_Extract. This also implies that all [SwComponentPrototype](#page-153-1)s of [Composi-](#page-39-2)

The McSupport is an interface between the RTE generator and the A2L generator. A RTE generator provides a [McDataInstance](#page-132-0) for each calibrateable or measurable object. From logical view the generation of McSupport could be seen in two steps:

1. Provide unique names for all parameters, measurements, component prototypes which are instantiated one or multiple times. This is done by the used AUTOSAR

2. Generate the McSupport itself. This is usually done by the RTE generator. A2L supports only one global namespace, while AUTOSAR defines own namespaces within each [ARPackage](#page-108-1). This means, that on the one hand unique names are needed for all

15 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

[nentType](#page-153-0), in the [ParameterSwComponentType](#page-138-0) "[Parameters](#page-40-1)".

Some information on the [FlatMap](#page-126-0) can be found in section [3.1.3.1.](#page-15-0)

<span id="page-14-0"></span>**3.1.3 RTE Generation, Measurement and Calibration**

aggregated by a [ParameterProvideComSpec](#page-137-2).

[tion](#page-39-2) are mapped to one [EcuInstance](#page-121-0).

• [Environment](#page-45-0)

• [Controller](#page-41-1)

• [Plant](#page-43-0)

[position](#page-39-2)".

Authoring Tool.

objects which are to be accessible during measurement and calibration (parameters, measurements, component prototypes). But on the other hand, unique names are needed for all other things that will appear in A2L, e.g. [CompuMethod](#page-117-0)s, [Unit](#page-165-0)s. For

AUTOSAR specifies additionally an [AliasNameSet](#page-109-0) to override names which is not

See AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-4-1) for the generated

The RTE-Generator uses this information for the generation of the McSupport file as

The [FlatMap](#page-126-0) consists of a [FlatInstanceDescriptor](#page-125-0) for each instance of these

The concrete modeling of the [FlatMap](#page-126-0) for this use case can be found in

When developing an ECU one usual requirement is, that objects described in A2L can be easily found in the documentation of the ECU. This is a challenge since documentation is on the level of [SwComponentType](#page-153-0)s while A2L is defined on the level of a

• The names of [SwComponentPrototype](#page-153-1)s are potentially different to the names

• The names of [McDataInstance](#page-132-0)s are potentially different to the names of [Dat-](#page-119-0)

The challenge gets bigger, if types are instantiated multiple times. This issue needs to be solved by proper architecture, modeling conventions and clever generation of the

16 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

them the RTE generator will create unique names.

In this show case, the [FlatMap](#page-126-0) gives unique names to the

• [implicitInterRunnableVariable](#page-160-0)s

• [arTypedPerInstanceMemory](#page-159-0)s

well as for generation of the .c and .h files.

AUTOSAR\_EXP\_ModelingShowCases.zip [\[2\]](#page-4-1).

[System](#page-162-0) of [category](#page-128-0) "ECU\_EXTRACT".

of [SwComponentType](#page-153-0)s

[aPrototype](#page-119-0)s

[FlatMap](#page-126-0).

<span id="page-15-1"></span>**3.1.3.2 ECU Documentation, Measurement and Calibration**

Rte\_McSupportData.arxml file.

used here.

<span id="page-15-0"></span>**3.1.3.1 FlatMap**

• [dataElement](#page-147-1)s

[VariableDataPrototype](#page-167-0)s.

In this show case, this topic is only slightly touched by instantiating [TemperatureSRIF](#page-50-1) two times, for the interface transporting TEnv as well as for the interface transporting

It is demonstrated that the [FlatMap](#page-126-0) can be used to solve the issue. However, we manually crafted our [FlatMap](#page-126-0), which is usually not possible in the field. [FlatMap](#page-126-0)s are usually automatically generated by customizable, "clever", not standardized tools.

With the information in the McSupport file an A2L file is generated. However, for this generation the memory addresses for the variables and characteristics are needed. They are usually extracted from the map file that is output by the linker of the ECU executable. The exact process as well as the tool for the A2L file generation is not

An example A2L file is provided in AUTOSAR\_EXP\_ModelingShowCases.zip.

The implementation in C is a straight forward realization of the physical specification within the AUTOSAR modeling (see section [3.1.1.1](#page-9-0) and [3.1.2\)](#page-13-0). Therefore, the listings are presented without further explanation besides the comments in the source code.

A remark on the (pseudo) random numbers generated in line 22 of Environment.c (Listing [Listing](#page-16-2) [3.1\)](#page-16-2): The numbers don't have good "pseudo randomness" properties but are sufficient for this show case, nevertheless. This way of generation was only chosen, because it fits in one line of C code without introducing a dependency to a

<sup>8</sup> /\* read parameters for simulation of the temperature profile \*/

<sup>12</sup> /\* retrieve internal state \*/

<sup>17</sup> /\* calc high limit with parameter, store for measurement \*/

<sup>19</sup> = lLowLimit + Rte\_Prm\_EnvParamsRPP\_env\_THighLimitDistance();

17 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<sup>9</sup> float32 lLowLimit = Rte\_Prm\_EnvParamsRPP\_env\_TLowLimit(); <sup>10</sup> float32 lStepSize = Rte\_Prm\_EnvParamsRPP\_env\_TStepSize();

TP lant.

<span id="page-16-0"></span>**3.1.4 A2L File**

standardized.

library.

2

5

11

16

<sup>7</sup> {

<span id="page-16-1"></span>**3.1.5 Implementation in C**

<span id="page-16-2"></span><sup>1</sup> #include "Rte\_Environment.h"

<sup>3</sup> #define envRE\_START\_SEC\_CODE <sup>4</sup> #include "Environment\_MemMap.h"

<sup>18</sup> \*Rte\_Pim\_THighLimit()

<sup>6</sup> FUNC (void, Environment\_CODE) envRE\_func (void)

<sup>13</sup> uint32 lSeed = Rte\_IrvIRead\_envRE\_Seed(); <sup>14</sup> float32 lTEnv = Rte\_IrvIRead\_envRE\_TEnv(); <sup>15</sup> float32 direction = (float32)(lSeed % 3) - 1.0;

/\* update state for pseudo random number generation \*/

/\* calculate environment temperature \*/

/\* saturating environment temperature at the bounds \*/

/\* Store internal state \*/

/\* write output \*/

**Listing 3.1: Environment.c**

/\* read input \*/

/\* retrieve internal state \*/

/\* read parameters \*/

/\* heat capacity of 1 assumed \*/

/\* calculate heat flows, store in PIM to make them measurable \*/

/\* update heat quantity in plant \*/

/\* limit heat quantity to absolute zero \*/

18 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

float32 lTenv = Rte\_IRead\_plantRE\_EnvTemperatureRPP\_T();

 float32 lEFactor = Rte\_Prm\_PlantParamsRPP\_plnt\_EnvFactor(); float32 lHFactor = Rte\_Prm\_PlantParamsRPP\_plnt\_HeaterFactor();

\*Rte\_Pim\_QEnv() = (lTenv - lTPlant) \* lEFactor \* lDt;

lQPlant = lQPlant + \*Rte\_Pim\_QHeater() + \*Rte\_Pim\_QEnv();

float32 lI = Rte\_IRead\_plantRE\_CurrentRPP\_I();

float32 lQPlant = Rte\_IrvIRead\_plantRE\_QPlant();

{ lTEnv = \*Rte\_Pim\_THighLimit(); }

lSeed = (8253729 \* lSeed + 2396403);

if( lTEnv < lLowLimit) { lTEnv = lLowLimit; }

Rte\_IWrite\_envRE\_EnvTemperaturePPP\_T(lTEnv);

FUNC (void, Plant\_CODE) plantRE\_func (void)

float32 lDt = Rte\_Prm\_DtRPP\_Dt();

\*Rte\_Pim\_QHeater() = lI \* lHFactor \* lDt;

lQPlant = lQPlant < 0 ? 0 : lQPlant;

float32 lTPlant = lQPlant;

lTEnv += lStepSize \* direction;

if( lTEnv > \*Rte\_Pim\_THighLimit())

 Rte\_IrvIWrite\_envRE\_Seed(lSeed); Rte\_IrvIWrite\_envRE\_TEnv(lTEnv);

 #define envRE\_STOP\_SEC\_CODE #include "Environment\_MemMap.h"

 #define plantRE\_START\_SEC\_CODE #include "Plant\_MemMap.h"

#include "Rte\_Plant.h"

}

{

/\* heat capacity of 1 assumed \*/

/\* store internal state of plant: stored heat quantity \*/

/\* Write output of plant: temerature of plant \*/

**Listing 3.2: Plant.c**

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

**Listing 3.3: Controller.c**

19 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

float32 lK = Rte\_Prm\_ControllerParamsRPP\_ctrl\_K();

lTPlant = lQPlant;

 #define plantRE\_STOP\_SEC\_CODE #include "Plant\_MemMap.h"

#include "Rte\_Controller.h"

 #define ControllerRE\_START\_SEC\_CODE #include "Controller\_MemMap.h"

Rte\_IrvIWrite\_plantRE\_QPlant(lQPlant);

Rte\_IWrite\_plantRE\_PlantTemperaturePPP\_T(lTPlant);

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

}

{

float32 lI;

<span id="page-19-0"></span>**3.1.6 A walk with T\_Plant through the Show Case**

dencies between all artifacts.

<span id="page-19-1"></span>**3.1.6.1 Physical System**

<span id="page-19-2"></span>**3.1.6.1.1 Components**

This section revisits the complete show case, but focuses on one physical value: TP lant. It visits all artifacts and highlights all places that relate to TP lant to illustrate the depen-

Our journey begins at the physical system, where the value of the physical system

**Figure 3.7: Physical Overview**

It was located at the interface between two architectural components, sent by the Plant and received by the Controller. Furthermore a sequencing was introduced[3](#page-19-3)

<span id="page-19-3"></span><sup>3</sup>Please note that this sequencing is a design decision. As there is also a data flow from the Plant

20 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

i.e. in one time step the Plant is calculated before the Controller.

to the Controller one could also argue for another calculation sequence.

outside of the ECU is identified with a software value inside the ECU.

AUTOSAR CP R24-11

,

**Figure 3.8: Component Overview**

**Figure 3.9: Dependency between** QP lant **and** TP lant

**Figure 3.10: Heat flow from the Plant to the Environment**

**Figure 3.11: Calculation of the control error in the Controller**

Furthermore, calculations inside the components are done in Kelvin [K]. The conversion

This architecture, i.e. the layout of the physical system, is modeled in AUTOSAR. The functional behavior defined by the equations will be implemented in C Code later on.

21 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

TP lant is also used by the physical equations in the component Controller:

◦C] happens at the interface level.

A [PhysicalDimension](#page-139-0) is defined: TP lant is a temperature.

The functional behavior is defined by the equations for the Plant

<span id="page-20-0"></span>**3.1.6.1.2 Equations**

from and to [

<span id="page-20-1"></span>**3.1.6.2 AUTOSAR Modeling**

<span id="page-20-2"></span>**3.1.6.2.1 Physical Dimension and Unit**

**Common [PhysicalDimension](#page-139-0) attributes [shortName](#page-143-0)** Temperature

The corresponding ARXML description is:

**<LENGTH-EXP>**0**</LENGTH-EXP> <MASS-EXP>**0**</MASS-EXP> <TIME-EXP>**0**</TIME-EXP>**

**<CURRENT-EXP>**0**</CURRENT-EXP>**

**<SHORT-NAME>**Temperature**</SHORT-NAME>**

**<TEMPERATURE-EXP>**1**</TEMPERATURE-EXP> <MOLAR-AMOUNT-EXP>**0**</MOLAR-AMOUNT-EXP>**

TP lant shall have the [Unit](#page-165-0) DegreeCelsius:

**[shortName](#page-143-0)** DegreeCelsius

**[physicalDimension](#page-165-4)** [Temperature](#page-21-0)

The corresponding ARXML description is:

**<DISPLAY-NAME>**◦C**</DISPLAY-NAME>**

**<SHORT-NAME>**DegreeCelsius**</SHORT-NAME>**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**-273.15**</OFFSET-SI-TO-UNIT>**

**<PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION"**>**/McInt/ PhysicalDimensions/Temperature**</PHYSICAL-DIMENSION-REF>**

**<LUMINOUS-INTENSITY-EXP>**0**</LUMINOUS-INTENSITY-EXP>**

**<PHYSICAL-DIMENSION>**

**</PHYSICAL-DIMENSION>**

**Common [Unit](#page-165-0) attributes**

**<UNIT>**

**</UNIT>**

**[displayName](#page-165-1)** ◦C **[offsetSiToUnit](#page-165-2)** -273.15 **[factorSiToUnit](#page-165-3)** 1.0

**Table 3.1: PhysicalDimension Temparature**

<span id="page-21-1"></span>**Listing 3.4: Physical Dimension of Temperature**

**Table 3.2: Unit DegreeCelsius**

**Listing 3.5: Unit Degree Celsius**

22 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-21-0"></span>**[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 0 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 1 **[timeExp](#page-140-6)** 0

**[compuDenominator](#page-117-3)**

−273.15 + 1 ∗ Internal 1

P hys =

The following is presented for completeness, although not directly needed for TP lant. It is possible to link more than one unit to a physical dimension. So in the model, there is

**Table 3.3: Unit Kelvin**

<span id="page-22-1"></span>**Listing 3.6: Unit Kelvin**

A new [ApplicationDataType](#page-111-1) is defined for temperatures in degree Celsius:

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [compuNumerator](#page-117-2) /**

**Table 3.4: ApplicationDataType Temperature\_C**

23 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

also a definition for the unit Kelvin:

**[shortName](#page-143-0)** Kelvin **[displayName](#page-165-1)** K **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0

The corresponding ARXML Code is:

<span id="page-22-0"></span>**3.1.6.2.2 Application Data Type**

**[category](#page-128-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[category](#page-128-0)** LINEAR

**Common [ApplicationDataType](#page-111-1) attributes [shortName](#page-143-0)** Temperature\_C

**[unit](#page-157-0)** [DegreeCelsius](#page-21-1)

**[desc](#page-128-1)** Type for a temperature in [◦C]

**direction** [compuInternalToPhys](#page-117-1)

- - -

**<SHORT-NAME>**Kelvin**</SHORT-NAME> <DISPLAY-NAME>**K**</DISPLAY-NAME>**

**<FACTOR-SI-TO-UNIT>**1.0**</FACTOR-SI-TO-UNIT> <OFFSET-SI-TO-UNIT>**0.0**</OFFSET-SI-TO-UNIT>**

**<PHYSICAL-DIMENSION-REF DEST=**"PHYSICAL-DIMENSION"**>**/McInt/ PhysicalDimensions/Temperature**</PHYSICAL-DIMENSION-REF>**

**[physicalDimension](#page-165-4)** [Temperature](#page-21-0)

**Common [Unit](#page-165-0) attributes**

**<UNIT>**

**</UNIT>**

**Range**

**Conversion**

The corresponding ARXML Code is split between the definition of the [Application-](#page-111-1)

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS> <COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/McInt/CompuMethods/

**<UNIT-REF DEST=**"UNIT"**>**/McInt/Units/DegreeCelsius**</UNIT-REF>**

**Listing 3.7: Application Data Type**

**Listing 3.8: Conversion**

This [ApplicationDataType](#page-111-1) is mapped to the [ImplementationDataType](#page-129-0) float32. The [DataTypeMappingSet](#page-120-0) that contains this [DataTypeMap](#page-120-1) is referenced inside the [SwcInternalBehavior](#page-159-1)s of the [ApplicationSwComponentType](#page-113-0)s pre-

24 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

and the [CompuMethod](#page-117-0), which is referenced by the [ApplicationDataType](#page-111-1):

**<UNIT-REF DEST=**"UNIT"**>**/McInt/Units/DegreeCelsius**</UNIT-REF>**

[DataType](#page-111-1):

**<DESC>**

**</DESC>**

**<APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</APPLICATION-PRIMITIVE-DATA-TYPE>**

**<CATEGORY>**LINEAR**</CATEGORY>**

**<V>**1**</V>**

**<V>**1**</V>**

**</COMPU-SCALE> </COMPU-SCALES>**

**</COMPU-METHOD>**

sented later on.

**</COMPU-INTERNAL-TO-PHYS>**

**<COMPU-INTERNAL-TO-PHYS>**

**<COMPU-SCALES> <COMPU-SCALE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<COMPU-METHOD>**

**<DESC>**

**</DESC>**

**<SHORT-NAME>**Temperature\_C**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SHORT-NAME>**Temperature\_C**</SHORT-NAME>**

**<DISPLAY-FORMAT>**%.1f**</DISPLAY-FORMAT>**

**<COMPU-RATIONAL-COEFFS> <COMPU-NUMERATOR> <V>**-273.15**</V>**

**</COMPU-NUMERATOR> <COMPU-DENOMINATOR>**

**</COMPU-DENOMINATOR> </COMPU-RATIONAL-COEFFS>**

**<L-2 L=**"EN"**>**Type for a temperature in [◦C]**</L-2>**

Temperature\_C**</COMPU-METHOD-REF>**

**<L-2 L=**"EN"**>**Conversion from [◦C] to [K]**</L-2>**

**<DATA-TYPE-MAPPING-SET>**

**REF>**

**</DATA-TYPE-MAP> </DATA-TYPE-MAPS> </DATA-TYPE-MAPPING-SET>**

here:

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> <AR-PACKAGE>**

**<ELEMENTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGES> </AR-PACKAGE>**

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

**<DATA-TYPE-MAPS> <DATA-TYPE-MAP>**

**<SHORT-NAME>**DataTypeMappingSet**</SHORT-NAME>**

**IMPLEMENTATION-DATA-TYPE-REF>**

**<SHORT-NAME>**AUTOSAR\_PlatformTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**SwBaseTypes**</SHORT-NAME>**

**<SHORT-NAME>**float32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS> </IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**ImplementationDataTypes**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<APPLICATION-DATA-TYPE-REF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/ McInt/ApplicationDataTypes/Temperature\_C**</APPLICATION-DATA-TYPE-**

**<IMPLEMENTATION-DATA-TYPE-REF DEST=**"IMPLEMENTATION-DATA-TYPE"**>**/ AUTOSAR\_PlatformTypes/ImplementationDataTypes/float32**</**

**Listing 3.9: Type Mapping**

For completeness, also the ARXML containing the definition of float32 is inserted

SwBaseTypes/float32**</BASE-TYPE-REF>**

**<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>**

**Listing 3.10: Implementation Type and Base Type**

25 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_PlatformTypes/

The [Temperature\\_C](#page-22-1) is used to define the [SenderReceiverInterface](#page-147-0) which is used to type the "transport" of a temperature in degree Celsius between [SwCompo](#page-153-0)[nentType](#page-153-0)s. Please note that in the show case, this [PortInterface](#page-140-7) is not only used

**Table 3.5: SenderReceiverInterface TemperatureSRIF**

**<L-2 L=**"EN"**>**Interface type for transferring temperatures in [◦C]**</L-2>**

**<SW-ADDR-METHOD-REF DEST=**"SW-ADDR-METHOD"**>**/McInt/SwAddrMethods/

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS>**

to type the "transport" of TP lant, but also to type the "transport" of TEnv.

**[desc](#page-128-1)** Interface type for transferring temperatures in [◦C]

**Common [SenderReceiverInterface](#page-147-0) attributes [shortName](#page-143-0)** TemperatureSRIF

<span id="page-25-1"></span>**properties of [VariableDataPrototype](#page-167-0)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[type](#page-114-1)** [Temperature\\_C](#page-22-1)

**<SHORT-NAME>**TemperatureSRIF**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

VAR**</SW-ADDR-METHOD-REF>**

**<SW-IMPL-POLICY>**STANDARD**</SW-IMPL-POLICY>**

For completeness, also the referenced [SwAddrMethod](#page-149-0) is described here:

**<TYPE-TREF DEST=**"APPLICATION-PRIMITIVE-DATA-TYPE"**>**/McInt/ ApplicationDataTypes/Temperature\_C**</TYPE-TREF>**

**Listing 3.11: Port Interface**

26 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-25-0"></span>**3.1.6.2.3 Port Interface**

**properties of the [dataElement](#page-147-1)s**

**[shortName](#page-143-0)** T

**[swAddrMethod](#page-156-2)** [VAR](#page-26-1)

**<SENDER-RECEIVER-INTERFACE>**

**<IS-SERVICE>**false**</IS-SERVICE>**

**<VARIABLE-DATA-PROTOTYPE> <SHORT-NAME>**T**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</VARIABLE-DATA-PROTOTYPE>**

**</SENDER-RECEIVER-INTERFACE>**

In ARXML:

**<DESC>**

**</DESC>**

**<DATA-ELEMENTS>**

**</DATA-ELEMENTS>**

**Common [SwAddrMethod](#page-149-0) attributes [shortName](#page-143-0)** VAR

**[sectionType](#page-149-1)** [var](#page-134-0)

**[option](#page-149-4)** safetyQM

**<SHORT-NAME>**VAR**</SHORT-NAME>**

**<OPTION>**safetyQM**</OPTION>**

<span id="page-26-0"></span>**3.1.6.2.4 Software Components**

**[memoryAllocation-](#page-149-2)**

**[sectionInitializa](#page-149-3)[tionPolicy](#page-149-3)** -

In ARXML:

**<DESC>**

**</DESC> <OPTIONS>**

TP lant.

out TP lant.

**</OPTIONS> </SW-ADDR-METHOD>**

**<SW-ADDR-METHOD>**

**[desc](#page-128-1)** Memory section for variables

**[KeywordPolicy](#page-149-2)** [addrMethodShortName](#page-133-0)

**<L-2 L=**"EN"**>**Memory section for variables**</L-2>**

<span id="page-26-1"></span>**Table 3.6: SwAddrMethod VAR**

**Listing 3.12: Software Address Method**

The two [ApplicationSwComponentType](#page-113-0)s [Controller](#page-29-0) and [Plant](#page-27-0) are using

In [Plant](#page-27-0) a [PPortPrototype](#page-136-0), typed by [TemperatureSRIF](#page-25-1), is defined for sending

Furthermore [dataWriteAccess](#page-145-0) is granted to the single [RunnableEntity](#page-144-0) in this [ApplicationSwComponentType](#page-113-0). You also see the [symbol](#page-147-2), i.e. the name of the implementing C function, as well as the [TimingEvent](#page-164-1) that triggers the execution of the [RunnableEntity](#page-144-0). These two are of further interest for tying together the system.

27 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [ApplicationSwComponentType](#page-113-0) attributes**

**[shortName](#page-143-0)** PlantTemperaturePPP

**[internalBehavior](#page-114-2)** [PlantInternalBehavior](#page-44-0)

**[providedInterface](#page-136-2)** [TemperatureSRIF](#page-25-1)

**[desc](#page-128-1)** Port for sending out the estimated temperature of the plant

**Table 3.7: ApplicationSwComponentType Plant**

**<L-2 L=**"EN"**>**Port for sending out the estimated temperature of the

**<PROVIDED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/McInt/ PortInterfaces/TemperatureSRIF**</PROVIDED-INTERFACE-TREF>**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"**>**/McInt/

28 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

DataTypeMappings/DataTypeMappingSet**</DATA-TYPE-MAPPING-REF>**

**[shortName](#page-143-0)** Plant

<span id="page-27-0"></span>**properties of [PPortPrototype](#page-136-0)**

**properties of the [port](#page-153-2)s**

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-159-2)s**

**properties of [TimingEvent](#page-164-1)**

**[period](#page-164-2)** 0.1

**<APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**Plant**</SHORT-NAME>**

plant**</L-2>**

**<SHORT-NAME>**PlantTemperaturePPP**</SHORT-NAME>**

**<SHORT-NAME>**PlantInternalBehavior**</SHORT-NAME>**

**<SHORT-NAME>**plant100ms**</SHORT-NAME>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**<SWC-INTERNAL-BEHAVIOR>**

**<TIMING-EVENT>**

**<DATA-TYPE-MAPPING-REFS>**

**</DATA-TYPE-MAPPING-REFS>**

**<INTERNAL-BEHAVIORS>**

**<EVENTS>**

**[shortName](#page-143-0)** plant100ms **[startOnEvent](#page-142-0)** [plantRE](#page-27-1)

<span id="page-27-1"></span>**properties of [RunnableEntity](#page-144-0) [shortName](#page-143-0)** plantRE **[symbol](#page-147-2)** plantRE\_func

**[ ... ]**

In ARXML:

**<PORTS>**

**</PORTS>**

**<DESC>**

**</DESC>**

**[ ... ]**

**<START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/McInt/SwComponents/ Plant/PlantInternalBehavior/plantRE**</START-ON-EVENT-REF>**

**<PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/McInt/

SwComponents/Plant/PlantTemperaturePPP**</PORT-PROTOTYPE**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE" **>**/McInt/PortInterfaces/TemperatureSRIF/T**</TARGET-DATA-**

**<SHORT-NAME>**DWA\_PlantTemperature**</SHORT-NAME>**

**Listing 3.13: Plant**

In [Controller](#page-29-0) a [RPortPrototype](#page-141-1), typed by [TemperatureSRIF](#page-25-1), is defined for

Furthermore [dataReadAccess](#page-144-1) is granted to the single [RunnableEntity](#page-144-0) in this [ApplicationSwComponentType](#page-113-0). You also see the [symbol](#page-147-2), i.e. the name of the implementing C function, as well as the [TimingEvent](#page-164-1) that triggers the execution of the [RunnableEntity](#page-144-0). These two are of further interest for tying together the system.

29 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**<PERIOD>**0.1**</PERIOD>**

**<DATA-WRITE-ACCESSS> <VARIABLE-ACCESS>**

**<SHORT-NAME>**plantRE**</SHORT-NAME>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**<ACCESSED-VARIABLE>**

**-REF>**

**</ACCESSED-VARIABLE>**

**</VARIABLE-ACCESS> </DATA-WRITE-ACCESSS>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

receiving TP lant.

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

**</EVENTS> <RUNNABLES>**

**Common [ApplicationSwComponentType](#page-113-0) attributes**

**[shortName](#page-143-0)** TemperatureRPP

**[requiredInterface](#page-141-2)** [TemperatureSRIF](#page-25-1)

<span id="page-29-1"></span>**[shortName](#page-143-0)** ControllerRE **[symbol](#page-147-2)** controllerRE\_func

**[shortName](#page-143-0)** controller100ms **[startOnEvent](#page-142-0)** [ControllerRE](#page-29-1)

**[desc](#page-128-1)** Port to receive the temperature of the plant

**Table 3.8: ApplicationSwComponentType Controller**

**<L-2 L=**"EN"**>**Port to receive the temperature of the plant**</L-2>**

**<REQUIRED-INTERFACE-TREF DEST=**"SENDER-RECEIVER-INTERFACE"**>**/McInt/ PortInterfaces/TemperatureSRIF**</REQUIRED-INTERFACE-TREF>**

**<DATA-TYPE-MAPPING-REF DEST=**"DATA-TYPE-MAPPING-SET"**>**/McInt/

30 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

DataTypeMappings/DataTypeMappingSet**</DATA-TYPE-MAPPING-REF>**

**<START-ON-EVENT-REF DEST=**"RUNNABLE-ENTITY"**>**/McInt/SwComponents/ Controller/ControllerInternalBehavior/ControllerRE**</START-ON-**

**<SHORT-NAME>**ControllerInternalBehavior**</SHORT-NAME>**

**<SHORT-NAME>**controller100ms**</SHORT-NAME>**

**[internalBehavior](#page-114-2)** [ControllerInternalBehavior](#page-42-0)

**[shortName](#page-143-0)** Controller

<span id="page-29-0"></span>**properties of [RPortPrototype](#page-141-1)**

**properties of the [port](#page-153-2)s**

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-159-2)s**

**properties of [TimingEvent](#page-164-1)**

**[period](#page-164-2)** 0.1

**<APPLICATION-SW-COMPONENT-TYPE>**

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**<SWC-INTERNAL-BEHAVIOR>**

**<TIMING-EVENT>**

**<DATA-TYPE-MAPPING-REFS>**

**</DATA-TYPE-MAPPING-REFS>**

**EVENT-REF>**

**<INTERNAL-BEHAVIORS>**

**<EVENTS>**

**<SHORT-NAME>**Controller**</SHORT-NAME>**

**<SHORT-NAME>**TemperatureRPP**</SHORT-NAME>**

**properties of [RunnableEntity](#page-144-0)**

**[ ... ]**

In ARXML:

**<PORTS>**

**</PORTS>**

**<DESC>**

**</DESC>**

**[ ... ]**

**<PERIOD>**0.1**</PERIOD>**

**<DATA-READ-ACCESSS> <VARIABLE-ACCESS>**

**<ACCESSED-VARIABLE>**

**-REF>**

**</ACCESSED-VARIABLE>**

**</VARIABLE-ACCESS> </DATA-READ-ACCESSS>**

**</RUNNABLE-ENTITY>**

**</SWC-INTERNAL-BEHAVIOR>**

**</APPLICATION-SW-COMPONENT-TYPE>**

**</RUNNABLES>**

**</INTERNAL-BEHAVIORS>**

**properties of the [component](#page-115-0)s**

**[ ... ]**

In ARXML:

**<COMPONENTS>**

**<SHORT-NAME>**ControllerRE**</SHORT-NAME>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

[Prototype](#page-153-1)s are connected by an [AssemblySwConnector](#page-113-1):

**Common [CompositionSwComponentType](#page-114-0) attributes**

**[shortName](#page-143-0)** Composition

**properties of [SwComponentPrototype](#page-153-1)**

**<COMPOSITION-SW-COMPONENT-TYPE>**

**<SW-COMPONENT-PROTOTYPE>**

**<SHORT-NAME>**Composition**</SHORT-NAME>**

**[shortName](#page-143-0)** CPT\_Controller **[type](#page-153-3)** [Controller](#page-29-0) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CPT\_Plant **[type](#page-153-3)** [Plant](#page-27-0)

**<SHORT-NAME>**DRA\_temperature**</SHORT-NAME>**

<span id="page-30-0"></span>**Listing 3.14: Controller**

The two [ApplicationSwComponentType](#page-113-0)s are then used to type [SwComponent-](#page-153-1)[Prototype](#page-153-1)s in the [Composition](#page-30-0). The [PortPrototype](#page-141-0)s of the [SwComponent-](#page-153-1)

**Table 3.9: CompositionSwComponentType Composition**

31 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/McInt/

SwComponents/Controller/TemperatureRPP**</PORT-PROTOTYPE**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE" **>**/McInt/PortInterfaces/TemperatureSRIF/T**</TARGET-DATA-**

**</TIMING-EVENT>**

**<RUNNABLE-ENTITY>**

**</EVENTS> <RUNNABLES>**

**<SHORT-NAME>**CPT\_Controller**</SHORT-NAME>**

Controller**</TYPE-TREF>**

**<SHORT-NAME>**CPT\_Plant**</SHORT-NAME>**

**</SW-COMPONENT-PROTOTYPE> <SW-COMPONENT-PROTOTYPE>**

Plant**</TYPE-TREF> </SW-COMPONENT-PROTOTYPE>**

**<ASSEMBLY-SW-CONNECTOR>**

**<SHORT-NAME>**

**NAME> <PROVIDER-IREF>**

**</PROVIDER-IREF> <REQUESTER-IREF>**

**</REQUESTER-IREF> </ASSEMBLY-SW-CONNECTOR>**

**</COMPOSITION-SW-COMPONENT-TYPE>**

**<SHORT-NAME>**EcuInstance**</SHORT-NAME>**

**<SHORT-NAME>**EcuExtract**</SHORT-NAME> <CATEGORY>**ECU\_EXTRACT**</CATEGORY>**

**<SHORT-NAME>**SystemMapping**</SHORT-NAME>**

**<SHORT-NAME>**SwcToEcuMapping**</SHORT-NAME>**

**</CONNECTORS>**

<span id="page-31-0"></span>**3.1.6.3 System**

**<ECU-INSTANCE>**

**</ECU-INSTANCE>**

**<MAPPINGS>**

**<SYSTEM-MAPPING>**

**<SW-MAPPINGS>**

**<SWC-TO-ECU-MAPPING>**

**<COMPONENT-IREFS> <COMPONENT-IREF>**

**<SYSTEM>**

**</COMPONENTS> <CONNECTORS>**

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/McInt/SwComponents/

**<TYPE-TREF DEST=**"APPLICATION-SW-COMPONENT-TYPE"**>**/McInt/SwComponents/

ASC\_CPT\_Plant\_TemperaturePPP\_CPT\_Controller\_TemperatureRPP**</SHORT-**

SwComponents/Composition/CPT\_Controller**</CONTEXT-COMPONENT-REF>**

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/ SwComponents/Composition/CPT\_Plant**</CONTEXT-COMPONENT-REF> <TARGET-P-PORT-REF DEST=**"P-PORT-PROTOTYPE"**>**/McInt/SwComponents/

**<CONTEXT-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/

**Listing 3.15: Composition**

In the ECU\_Extract, i.e. a [System](#page-162-0) with [category](#page-128-0) ECU\_EXTRACT, the [Composi](#page-30-0)[tion](#page-30-0) is used to type the [rootSoftwareComposition](#page-164-0). All [SwComponentProto](#page-153-1)[type](#page-153-1)s in [Composition](#page-30-0) are mapped to the single [EcuInstance](#page-121-0) in this show case.

32 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**<TARGET-R-PORT-REF DEST=**"R-PORT-PROTOTYPE"**>**/McInt/SwComponents/

Plant/PlantTemperaturePPP**</TARGET-P-PORT-REF>**

Controller/TemperatureRPP**</TARGET-R-PORT-REF>**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/ McInt/System/EcuExtract/RootSwCompositionPrototype**</CONTEXT-**

**<CONTEXT-COMPOSITION-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/ McInt/System/EcuExtract/RootSwCompositionPrototype**</CONTEXT-**

**<ECU-INSTANCE-REF DEST=**"ECU-INSTANCE"**>**/McInt/System/EcuInstance**</ECU-**

SwComponents/Composition/CPT\_Controller**</TARGET-COMPONENT-REF>**

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/

**<TARGET-COMPONENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/ SwComponents/Composition/CPT\_Plant**</TARGET-COMPONENT-REF>**

**<FLAT-MAP-REF DEST=**"FLAT-MAP"**>**/McInt/FlatMaps/FlatMap**</FLAT-MAP-REF> <SOFTWARE-COMPOSITION-TREF DEST=**"COMPOSITION-SW-COMPONENT-TYPE"**>**/McInt/

**Listing 3.16: System and EcuInstance**

The [FlatMap](#page-126-0) that is referenced in the ECU\_Extract, gives the name TPlant to a [dataElement](#page-147-1) (see [ecuExtractReference](#page-125-1) below). The name TPlant is later on

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/McInt/System /EcuExtract/RootSwCompositionPrototype**</CONTEXT-ELEMENT-REF> <CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/McInt/SwComponents/

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/McInt/SwComponents/Plant/

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/McInt/PortInterfaces/

**Listing 3.17: FlatMap**

33 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**<SHORT-NAME>**RootSwCompositionPrototype**</SHORT-NAME>**

Composition/CPT\_Plant**</CONTEXT-ELEMENT-REF>**

PlantTemperaturePPP**</CONTEXT-ELEMENT-REF>**

TemperatureSRIF/T**</TARGET-REF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

SwComponents/Composition**</SOFTWARE-COMPOSITION-TREF>**

**COMPOSITION-REF>**

**COMPOSITION-REF>**

**</COMPONENT-IREF> <COMPONENT-IREF>**

**</COMPONENT-IREF> </COMPONENT-IREFS>**

**</SW-MAPPINGS> </SYSTEM-MAPPING>**

displayed in the MC Tool.

**</MAPPINGS>**

**</SYSTEM>**

**<FLAT-MAP>**

**<INSTANCES>**

**</INSTANCES> </FLAT-MAP>**

**INSTANCE-REF> </SWC-TO-ECU-MAPPING>**

**<ROOT-SOFTWARE-COMPOSITIONS> <ROOT-SW-COMPOSITION-PROTOTYPE>**

**</ROOT-SW-COMPOSITION-PROTOTYPE> </ROOT-SOFTWARE-COMPOSITIONS>**

**<SHORT-NAME>**FlatMap**</SHORT-NAME>**

**<SHORT-NAME>**TPlant**</SHORT-NAME> <ECU-EXTRACT-REFERENCE-IREF>**

**<FLAT-INSTANCE-DESCRIPTOR>**

<span id="page-33-0"></span>**3.1.6.4 ECU Configuration**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**3**</VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**<SHORT-NAME>**plant100ms**</SHORT-NAME>**

**<ECUC-NUMERICAL-PARAM-VALUE>**

**DEFINITION-REF>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

**<ECUC-CONTAINER-VALUE>**

**<PARAMETER-VALUES>**

**<VALUE>**2**</VALUE>**

**</PARAMETER-VALUES> <REFERENCE-VALUES> <ECUC-REFERENCE-VALUE>**

**VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

**</ECUC-NUMERICAL-PARAM-VALUE>**

There are further things that need to be defined before the RTE and the OS can be generated. For instance, the order in which the [RTEEvent](#page-141-3)s for the [RunnableEntity](#page-144-0)s are invoked and the assignment to an OsTask. This is done via [EcucModuleCon-](#page-123-0)

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/ Rte/RteSwComponentInstance/RteEventToTaskMapping**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/ RteSwComponentInstance/RteEventToTaskMapping/RtePositionInTask**</**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte/

**<VALUE-REF DEST=**"TIMING-EVENT"**>**/McInt/SwComponents/Controller/ ControllerInternalBehavior/controller100ms**</VALUE-REF>**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/EcucDefs/ Rte/RteSwComponentInstance/RteEventToTaskMapping**</DEFINITION-REF>**

**<DEFINITION-REF DEST=**"ECUC-INTEGER-PARAM-DEF"**>**/AUTOSAR/EcucDefs/Rte/ RteSwComponentInstance/RteEventToTaskMapping/RtePositionInTask**</**

34 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

RteSwComponentInstance/RteEventToTaskMapping/RteMappedToTaskRef**</**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte /RteSwComponentInstance/RteEventToTaskMapping/RteEventRef**</**

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/McInt/OS/OS\_CFG/task\_100ms**</**

[figurationValues](#page-123-0). The interesting parts of the RTE configuration are:

**<SHORT-NAME>**controller100ms**</SHORT-NAME>**

**<DEFINITION-REF DEST=**"ECUC-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte/

**<VALUE-REF DEST=**"TIMING-EVENT"**>**/McInt/SwComponents/Plant/

PlantInternalBehavior/plant100ms**</VALUE-REF>**

**DEFINITION-REF>**

**DEFINITION-REF>**

**</ECUC-REFERENCE-VALUE> </REFERENCE-VALUES> </ECUC-CONTAINER-VALUE>**

in the generated C code:

**REF> <CONTAINERS>**

**</CONTAINERS>**

**<ECUC-VALUES>**

**</ECUC-VALUES>**

**</ECUC-VALUE-COLLECTION>**

**<ECUC-VALUE-COLLECTION>**

**<ECUC-MODULE-CONFIGURATION-VALUES> <SHORT-NAME>**OS\_CFG**</SHORT-NAME>**

**<ECUC-CONTAINER-VALUE>**

**</ECUC-CONTAINER-VALUE>**

**</ECUC-MODULE-CONFIGURATION-VALUES>**

**<SHORT-NAME>**task\_100ms**</SHORT-NAME>**

**<SHORT-NAME>**EcucValueCollection**</SHORT-NAME>**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL> <ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

**</ECUC-MODULE-CONFIGURATION-VALUES-REF-CONDITIONAL>**

EcucDefs/Os/OsTask**</DEFINITION-REF>**

**VALUE-REF> </ECUC-REFERENCE-VALUE> <ECUC-REFERENCE-VALUE>**

RteSwComponentInstance/RteEventToTaskMapping/RteMappedToTaskRef**</**

**<DEFINITION-REF DEST=**"ECUC-FOREIGN-REFERENCE-DEF"**>**/AUTOSAR/EcucDefs/Rte /RteSwComponentInstance/RteEventToTaskMapping/RteEventRef**</**

**Listing 3.18: RTE Config**

This part of the OS configuration defines the name of the OSTask, that we see later on

**<DEFINITION-REF DEST=**"ECUC-MODULE-DEF"**>**/AUTOSAR/EcucDefs/Os**</DEFINITION-**

**<DEFINITION-REF DEST=**"ECUC-PARAM-CONF-CONTAINER-DEF"**>**/AUTOSAR/

**Listing 3.19: OsConfig**

These configurations are tied to the ECU\_Extract by an [EcucValueCollection](#page-124-0):

**<ECU-EXTRACT-REF DEST=**"SYSTEM"**>**/McInt/System/EcuExtract**</ECU-EXTRACT-REF>**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF DEST=**"ECUC-MODULE-CONFIGURATION-VALUES"**>**/McInt/RTE/RTE\_CFG**</ECUC-MODULE-CONFIGURATION-VALUES-REF>**

**<ECUC-MODULE-CONFIGURATION-VALUES-REF DEST=**"ECUC-MODULE-CONFIGURATION-VALUES"**>**/McInt/OS/OS\_CFG**</ECUC-MODULE-CONFIGURATION-VALUES-REF>**

**Listing 3.20: EcuC Value Collection**

35 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

This completes the presentation of the AUTOSAR modeling in our walk through.

**<VALUE-REF DEST=**"ECUC-CONTAINER-VALUE"**>**/McInt/OS/OS\_CFG/task\_100ms**</**

<span id="page-35-0"></span>**3.1.6.5 RTE Generation**

<sup>2</sup> #define RTE\_START\_SEC\_VAR

<sup>7</sup> #define RTE\_STOP\_SEC\_VAR

<sup>10</sup> TASK(task\_100ms)

<sup>15</sup> plantRE\_func();

<sup>21</sup> } /\* task\_100ms \*/

<sup>17</sup> controllerRE\_func();

Also a MACRO to write TP lant in the Plant

and to read TP lant in the Controller

**<SHORT-NAME>**Rte**</SHORT-NAME>**

<sup>5</sup> VAR(float32, RTE\_DATA) TPlant;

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

<sup>3</sup> ...

<sup>1</sup> ...

<sup>3</sup> ...

**<BSW-IMPLEMENTATION>**

<sup>11</sup> { <sup>12</sup> ...

In the following, some snippets of the generated RTE are presented. However, they are

Among other things, the OsTask is generated as defined in the ECU configuration

<sup>3</sup> #include "MemMap.h" /\*lint !e537 permit multiple inclusion \*/

<sup>8</sup> #include "MemMap.h" /\*lint !e537 permit multiple inclusion \*/

<sup>13</sup> Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf1.value = TPlant;

<sup>19</sup> TPlant = Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf1.value;

**Listing 3.21: Rte.c**

**Listing 3.22: Rte\_Plant.h**

<sup>2</sup> #define Rte\_IRead\_ControllerRE\_TemperatureRPP\_T() ((CONST(float32, RTE\_DATA)) Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf1.value )

**Listing 3.23: Rte\_Controller.h**

was generated. Furthermore, the McSupport file is generated as an interface between the "AUTOSAR world" and the "A2L world". As the reader can see, this is a compilation

36 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

of necessary data from the AUTOSAR model presented before:

<sup>2</sup> #define Rte\_IRead\_plantRE\_EnvTemperatureRPP\_T() ((CONST(float32, RTE\_DATA)) Rte\_ImplicitBufs.isa\_1.\_task\_100ms.sbuf0.value )

examples only and may differ if different RTE generators are used.

**<MC-SUPPORT>**

**<DESC>**

**</DESC>**

**</MC-SUPPORT> </BSW-IMPLEMENTATION>**

<sup>2</sup> ...

<sup>10</sup> ...

<sup>13</sup> ...

<sup>16</sup> }

<sup>4</sup> { <sup>5</sup> ...

<span id="page-36-0"></span>**3.1.6.6 Implementation in C**

<sup>1</sup> #include "Rte\_Plant.h"

<sup>12</sup> lTPlant = lQPlant;

**<MC-VARIABLE-INSTANCES> <MC-DATA-INSTANCE>**

**<SHORT-NAME>**TPlant**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<RESULTING-PROPERTIES>**

**</RESULTING-PROPERTIES> <SYMBOL>**TPlant**</SYMBOL> </MC-DATA-INSTANCE> </MC-VARIABLE-INSTANCES>**

**<L-2 L=**"EN"**>**Type for a temperature in [◦C]**</L-2>**

SwBaseTypes/float32**</BASE-TYPE-REF>**

Temperature\_C**</COMPU-METHOD-REF> <DISPLAY-FORMAT>**%.1f**</DISPLAY-FORMAT>**

FlatMap/TPlant**</FLAT-MAP-ENTRY-REF>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

<sup>3</sup> FUNC (void, Plant\_CODE) plantRE\_func (void)

<sup>7</sup> float32 lTPlant = lQPlant;

**<FLAT-MAP-ENTRY-REF DEST=**"FLAT-INSTANCE-DESCRIPTOR"**>**/McInt/FlatMaps/

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_PlatformTypes/

**<UNIT-REF DEST=**"UNIT"**>**/McInt/Units/DegreeCelsius**</UNIT-REF>**

**Listing 3.24: McSupportData**

The implementation in C-Code is a direct implementation of the physical equations.

<sup>6</sup> /\* heat capacity of 1 assumed \*/

<sup>8</sup> /\* calculate heat flows, store in PIM to make them measurable \*/

<sup>11</sup> /\* heat capacity of 1 assumed \*/

<sup>14</sup> /\* Write output of plant: temerature of plant \*/

**Listing 3.25: Plant**

37 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

The Plant uses the MACRO, generated by the RTE generator, to write TP lant:

<sup>9</sup> \*Rte\_Pim\_QEnv() = (lTenv - lTPlant) \* lEFactor \* lDt;

<sup>15</sup> Rte\_IWrite\_plantRE\_PlantTemperaturePPP\_T(lTPlant);

**<SW-CALIBRATION-ACCESS>**READ-ONLY**</SW-CALIBRATION-ACCESS> <COMPU-METHOD-REF DEST=**"COMPU-METHOD"**>**/McInt/CompuMethods/

The Controller uses the MACRO, generated by the RTE generator, to read TP lant:

 /\* read input, define output variable \*/ float32 lT = Rte\_IRead\_ControllerRE\_TemperatureRPP\_T();

/\* store current error in PIM to make it measurable \*/

**Listing 3.26: Controller**

Using the McSupport file and the map file from the linker, an example A2L file was generated for this show case. The snippet below is an example only and could differ if

FUNC (void, Controller\_CODE) controllerRE\_func (void)

#include "Rte\_Controller.h"

\*Rte\_Pim\_E() = lSetPoint - lT;

a different A2L file generator is used:

/begin MEASUREMENT TPlant

McInt\_CompuMethods\_Temperature\_C

 /begin UNIT McInt\_PhysicalDimensions\_Temparature "McInt\_PhysicalDimensions\_Temparature" "McInt\_PhysicalDimensions\_Temparature"

REF\_UNIT McInt\_PhysicalDimensions\_Temparature

/begin COMPU\_METHOD McInt\_CompuMethods\_Temperature\_C

38 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

DISPLAY\_IDENTIFIER "TPlant"

SI\_EXPONENTS 0 0 0 0 1 0 0

UNIT\_CONVERSION 1 -273.15

 /begin UNIT McInt\_Units\_DegreeCelsius "McInt\_Units\_DegreeCelsius"

"McInt\_CompuMethods\_Temperature\_C"

ECU\_ADDRESS 0xe000001c

 FORMAT "%.1f" PHYS\_UNIT "◦C" /end MEASUREMENT

EXTENDED\_SI

◦C"

/end UNIT

"

/end UNIT

DERIVED

LINEAR

 "TPlant" FLOAT32\_IEEE

...

...

 ... }

<span id="page-37-0"></span>**3.1.6.7 A2L File**

...

...

 0 0 -1E+32 1E+32

{

<sup>32</sup> "%f" <sup>33</sup> "

<sup>37</sup> ...

4

of the micro controller

◦C"

<sup>36</sup> /end COMPU\_METHOD

<sup>34</sup> COEFFS\_LINEAR 1 -273.15

<span id="page-38-0"></span>**3.1.6.8 Measurement and Calibration Tool**

<sup>35</sup> REF\_UNIT McInt\_Units\_DegreeCelsius

not presented because this is not in the focus of this show case.

**Listing 3.27: A2L File**

The A2L file is then used by a MC tool to measure TP lant. Of course, in addition to the A2L file a suitable ECU access[4](#page-38-1) must be available, to actually do measurement and calibration with the AUTOSAR system of this show case. However, the ECU access is

Below is a typical screen shot from a MC tool during an actual measurement and cali-

**Figure 3.12: Screenshot of a MC Tool**

<span id="page-38-1"></span>for instance, a measurement and calibration service like XCP or a hardware access to the memory

39 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

bration task. You can see TP lant measured and displayed in degree Celsius.

<span id="page-39-0"></span>**3.1.7 Show cases in the Example**

<span id="page-39-1"></span>**3.1.7.1 CompositionSwComponentTypes**

**[shortName](#page-143-0)** Composition

<span id="page-39-2"></span>**properties of [SwComponentPrototype](#page-153-1)**

**[shortName](#page-143-0)** CPT\_Controller **[type](#page-153-3)** [Controller](#page-41-1) **properties of [SwComponentPrototype](#page-153-1)**

**[shortName](#page-143-0)** CPT\_Parameters **[type](#page-153-3)** [Parameters](#page-40-1) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CPT\_Plant **[type](#page-153-3)** [Plant](#page-43-0) **properties of [SwComponentPrototype](#page-153-1)**

**[shortName](#page-143-0)** CPT\_Environment **[type](#page-153-3)** [Environment](#page-45-0)

**Table 3.10: CompositionSwComponentType Composition**

40 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**properties of the [component](#page-115-0)s**

**Common [CompositionSwComponentType](#page-114-0) attributes**

<span id="page-40-0"></span>**3.1.7.2 ParameterSwComponentTypes**

**[shortName](#page-143-0)** Parameters

<span id="page-40-1"></span>**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0) [shortName](#page-143-0)** DtPPP

**[providedInterface](#page-136-2)** [DtPIF](#page-49-1)

**[shortName](#page-143-0)** PlantPPP

**[providedInterface](#page-136-2)** [PlantPIF](#page-48-0)

**properties of the [port](#page-153-2)s**

**Common [ParameterSwComponentType](#page-138-0) attributes**

**[shortName](#page-143-0)** ControllerPPP

**[providedInterface](#page-136-2)** [ControllerPIF](#page-47-1)

**[shortName](#page-143-0)** EnvironmentPPP

**[providedInterface](#page-136-2)** [EnvironmentPIF](#page-49-0)

**[desc](#page-128-1)** Time of one time step

**[desc](#page-128-1)** Type for providing the parameters to the ApplicationSwCompoments

**[desc](#page-128-1)** Port for providing the parameters for the controller

**[desc](#page-128-1)** Port for providing the parameters for the plant

**[desc](#page-128-1)** Port for providing the parameters for the environment

**Table 3.11: ParameterSwComponentType Parameters**

41 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-41-0"></span>**3.1.7.3 ApplicationSwComponentTypes**

**[shortName](#page-143-0)** Controller

<span id="page-41-1"></span>**properties of [RPortPrototype](#page-141-1)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1) [shortName](#page-143-0)** DtRPP

**[requiredInterface](#page-141-2)** [DtPIF](#page-49-1)

**properties of the [port](#page-153-2)s**

**Common [ApplicationSwComponentType](#page-113-0) attributes**

**[shortName](#page-143-0)** TemperatureRPP

**[requiredInterface](#page-141-2)** [TemperatureSRIF](#page-50-1)

**[shortName](#page-143-0)** CurrentPPP

**[providedInterface](#page-136-2)** [CurrentSRIF](#page-50-2)

**[requiredInterface](#page-141-2)** [ControllerPIF](#page-47-1)

**[shortName](#page-143-0)** ControllerParamsRPP

**[desc](#page-128-1)** Port to receive the temperature of the plant

**[desc](#page-128-1)** Port to get the parameters for the controller

**[desc](#page-128-1)** Port to get delta t, i.e. time of one time step

**[internalBehavior](#page-114-2)** [ControllerInternalBehavior](#page-42-0)

**[desc](#page-128-1)** Port for sending out the current output by this controller

**Table 3.12: ApplicationSwComponentType Controller**

42 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [SwcInternalBehavior](#page-159-1) attributes**

<span id="page-42-0"></span>**properties of [VariableDataPrototype](#page-167-0)**

**properties of the [arTypedPerInstanceMemory](#page-159-0)s properties of [VariableDataPrototype](#page-167-0)**

**[type](#page-114-1)** [Temperature\\_K](#page-52-0)

**[shortName](#page-143-0)** ControllerRE **[symbol](#page-147-2)** controllerRE\_func

**[shortName](#page-143-0)** controller100ms **[startOnEvent](#page-142-0)** [ControllerRE](#page-42-1)

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [CODE](#page-59-1)

**[shortName](#page-143-0)** ESum

**[type](#page-114-1)** [ESum](#page-53-0) **[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [CODE](#page-59-1)

**[shortName](#page-143-0)** E

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-159-2)s**

**properties of [TimingEvent](#page-164-1)**

**[period](#page-164-2)** 0.1

**properties of [RunnableEntity](#page-144-0)**

**[desc](#page-128-1)**

**[shortName](#page-143-0)** ControllerInternalBehavior

**properties of [implicitInterRunnableVariable](#page-160-0)s / [explicitInterRunnableVariable](#page-160-1)s**

Measurement point for the control error, the deviation between set point

<span id="page-42-1"></span>and acutal temperature of the plant, in the current time step

**Table 3.13: SwcInternalBehavior ControllerInternalBehavior**

43 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[desc](#page-128-1)** Internal state of the controller: the sum of control errors

**Common [ApplicationSwComponentType](#page-113-0) attributes**

**[shortName](#page-143-0)** PlantTemperaturePPP

**[providedInterface](#page-136-2)** [TemperatureSRIF](#page-50-1)

**[shortName](#page-143-0)** PlantParamsRPP

**[shortName](#page-143-0)** EnvTemperatureRPP

**[requiredInterface](#page-141-2)** [TemperatureSRIF](#page-50-1)

**[internalBehavior](#page-114-2)** [PlantInternalBehavior](#page-44-0)

**[desc](#page-128-1)** Port to receive the current from the controller

**[desc](#page-128-1)** Port to get the parameters for the plant

**[desc](#page-128-1)** Port to receive the tempertature of the environment

**Table 3.14: ApplicationSwComponentType Plant**

44 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[desc](#page-128-1)** Port to get delta t, i.e. time of one time step

**[desc](#page-128-1)** Port for sending out the estimated temperature of the plant

**[shortName](#page-143-0)** Plant

<span id="page-43-0"></span>**properties of [RPortPrototype](#page-141-1)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1) [shortName](#page-143-0)** DtRPP

**[requiredInterface](#page-141-2)** [DtPIF](#page-49-1)

**[requiredInterface](#page-141-2)** [PlantPIF](#page-48-0)

**[shortName](#page-143-0)** CurrentRPP

**[requiredInterface](#page-141-2)** [CurrentSRIF](#page-50-2)

**properties of the [port](#page-153-2)s**

**Common [SwcInternalBehavior](#page-159-1) attributes**

**properties of [VariableDataPrototype](#page-167-0) [shortName](#page-143-0)** QPlant

**properties of the [arTypedPerInstanceMemory](#page-159-0)s properties of [VariableDataPrototype](#page-167-0) [shortName](#page-143-0)** QHeater

**[type](#page-114-1)** [Energy](#page-53-1) **[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [CODE](#page-59-1)

**[type](#page-114-1)** [Energy](#page-53-1) **[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[swAddrMethod](#page-156-2)** [VAR](#page-59-2)

**[shortName](#page-143-0)** QEnv

**[type](#page-114-1)** [Energy](#page-53-1) **[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [CODE](#page-59-1)

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-159-2)s**

**properties of [TimingEvent](#page-164-1)**

**[period](#page-164-2)** 0.1

**[shortName](#page-143-0)** plant100ms **[startOnEvent](#page-142-0)** [plantRE](#page-44-1)

**properties of [RunnableEntity](#page-144-0) [shortName](#page-143-0)** plantRE **[symbol](#page-147-2)** plantRE\_func

**properties of [VariableDataPrototype](#page-167-0)**

**[desc](#page-128-1)**

**[desc](#page-128-1)**

**[desc](#page-128-1)**

**[shortName](#page-143-0)** PlantInternalBehavior

time step

**properties of [implicitInterRunnableVariable](#page-160-0)s / [explicitInterRunnableVariable](#page-160-1)s**

plant in the current time step.

<span id="page-44-1"></span>environment in the current time step.

**Table 3.15: SwcInternalBehavior PlantInternalBehavior**

45 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-44-0"></span>Internal state of the plant: the stored eneregy quantity in the current

Measurement point for heat flow between the electrical heater and the

Measurement point for heat flow between the plant and the

**Common [ApplicationSwComponentType](#page-113-0) attributes**

**[shortName](#page-143-0)** EnvTemperaturePPP

**[providedInterface](#page-136-2)** [TemperatureSRIF](#page-50-1)

**[shortName](#page-143-0)** EnvParamsRPP

**[requiredInterface](#page-141-2)** [EnvironmentPIF](#page-49-0)

**[desc](#page-128-1)** Port to send out the temperature of the environment

**[desc](#page-128-1)** Port to get the parameters for the environment

**[desc](#page-128-1)** Port to get delta t, i.e. time of one time step

**Table 3.16: ApplicationSwComponentType Environment**

46 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[internalBehavior](#page-114-2)** [EnvironmentInternalBehavior](#page-46-0)

**[shortName](#page-143-0)** Environment

<span id="page-45-0"></span>**properties of [PPortPrototype](#page-136-0)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1) [shortName](#page-143-0)** DtRPP

**[requiredInterface](#page-141-2)** [DtPIF](#page-49-1)

**properties of the [port](#page-153-2)s**

**Common [SwcInternalBehavior](#page-159-1) attributes**

**properties of [VariableDataPrototype](#page-167-0)**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[type](#page-114-1)** [Temperature\\_C](#page-51-1)

**properties of the [arTypedPerInstanceMemory](#page-159-0)s properties of [VariableDataPrototype](#page-167-0) [shortName](#page-143-0)** THighLimit

**[type](#page-114-1)** [Temperature\\_C](#page-51-1)

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [CODE](#page-59-1)

**properties of the [runnable](#page-161-0)s**

**properties of the [event](#page-159-2)s**

**properties of [TimingEvent](#page-164-1)**

**[shortName](#page-143-0)** env100ms **[startOnEvent](#page-142-0)** [envRE](#page-46-1) **[period](#page-164-2)** 0.1

**properties of [RunnableEntity](#page-144-0) [shortName](#page-143-0)** envRE **[symbol](#page-147-2)** envRE\_func

<span id="page-46-1"></span>profile

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [CODE](#page-59-1)

**properties of [VariableDataPrototype](#page-167-0)**

**[shortName](#page-143-0)** Seed

**[type](#page-114-1)** uint32 **[swImplPolicy](#page-156-1)** [standard](#page-158-1)

**[swAddrMethod](#page-156-2)** [CODE](#page-59-1)

**[shortName](#page-143-0)** TEnv

**[desc](#page-128-1)**

**[desc](#page-128-1)**

**[shortName](#page-143-0)** EnvironmentInternalBehavior

**properties of [implicitInterRunnableVariable](#page-160-0)s / [explicitInterRunnableVariable](#page-160-1)s**

**[desc](#page-128-1)** Internal state of the environment: the temperture of the environment

**Table 3.17: SwcInternalBehavior EnvironmentInternalBehavior**

47 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

random number generation

<span id="page-46-0"></span>Internal state of the environment: the current seed for the (pseudo)

Measurement point for the upper limit of the generated temperature

<span id="page-47-0"></span>**3.1.7.4 ParameterInterfaces**

**properties of the [parameter](#page-137-3)s**

**Common [ParameterInterface](#page-137-0) attributes [shortName](#page-143-0)** ControllerPIF

<span id="page-47-1"></span>**properties of [ParameterDataPrototype](#page-137-1) [shortName](#page-143-0)** ctrl\_SetPoint

**[type](#page-114-1)** [Temperature\\_C](#page-51-1)

**properties of [ParameterDataPrototype](#page-137-1)**

**[type](#page-114-1)** [Amplification](#page-52-1)

**properties of [ParameterDataPrototype](#page-137-1) [shortName](#page-143-0)** ctrl\_MaxESum

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-2)** [CALIB](#page-59-3)

**[shortName](#page-143-0)** ctrl\_K

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-2)** [CALIB](#page-59-3)

**[type](#page-114-1)** [ESum](#page-53-0) **[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-2)** [CALIB](#page-59-3)

**[desc](#page-128-1)** Interface with all parameters for the controller

**[desc](#page-128-1)** Set point for the temperature of the plant

**[desc](#page-128-1)** Amplification factor for the I-controller

**[desc](#page-128-1)** Upper limit of the integal part of the I-controller

**Table 3.18: ParameterInterface ControllerPIF**

48 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [ParameterInterface](#page-137-0) attributes [shortName](#page-143-0)** PlantPIF

<span id="page-48-0"></span>**properties of [ParameterDataPrototype](#page-137-1) [shortName](#page-143-0)** plnt\_EnvFactor

**[type](#page-114-1)** [EnvFactor](#page-52-2) **[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-2)** [CALIB](#page-59-3)

**properties of [ParameterDataPrototype](#page-137-1)**

**[type](#page-114-1)** [HeaterFactor](#page-53-2) **[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-2)** [CALIB](#page-59-3)

**[shortName](#page-143-0)** plnt\_HeaterFactor

heater

**properties of the [parameter](#page-137-3)s**

**[desc](#page-128-1)** Interface with all parameters for the plant

**[desc](#page-128-1)** Proportionality factor for the heat flow between plant and environment

**[desc](#page-128-1)** Proportionality factor for the heat flow between plant and the electrical

**Table 3.19: ParameterInterface PlantPIF**

49 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

The maximal temperature diffenrence of the environment in one time

Distance of the upper limit from the lower limit for the generated

**Common [ParameterInterface](#page-137-0) attributes [shortName](#page-143-0)** EnvironmentPIF

<span id="page-49-0"></span>**properties of [ParameterDataPrototype](#page-137-1) [shortName](#page-143-0)** env\_TLowLimit

**[type](#page-114-1)** [Temperature\\_C](#page-51-1)

**properties of [ParameterDataPrototype](#page-137-1) [shortName](#page-143-0)** env\_TStepSize

**[type](#page-114-1)** [Temperature\\_K](#page-52-0)

**properties of [ParameterDataPrototype](#page-137-1)**

**[type](#page-114-1)** [Temperature\\_K](#page-52-0)

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-2)** [CALIB](#page-59-3)

**Common [ParameterInterface](#page-137-0) attributes**

**properties of [ParameterDataPrototype](#page-137-1)**

**[desc](#page-128-1)** Scheduling time of the components

**[shortName](#page-143-0)** DtPIF

**[shortName](#page-143-0)** Dt

**[type](#page-114-1)** [Time](#page-54-1) **[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-2)** [CALIB](#page-59-3)

**properties of the [parameter](#page-137-3)s**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-2)** [CALIB](#page-59-3)

step

**[shortName](#page-143-0)** env\_THighLimitDistance

temeprature profile.

<span id="page-49-1"></span>**Table 3.20: ParameterInterface EnvironmentPIF**

**Table 3.21: ParameterInterface DtPIF**

50 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2) **[swAddrMethod](#page-156-2)** [CALIB](#page-59-3)

**properties of the [parameter](#page-137-3)s**

**[desc](#page-128-1)**

**[desc](#page-128-1)**

**[desc](#page-128-1)** Interface with all parameters for the environment

**[desc](#page-128-1)** Lower limit of the generated temeprature profile

<span id="page-50-0"></span>**3.1.7.5 SenderReceiverInterfaces**

**properties of the [dataElement](#page-147-1)s**

**[shortName](#page-143-0)** T

**[swAddrMethod](#page-156-2)** [VAR](#page-59-2)

**properties of the [dataElement](#page-147-1)s**

**[shortName](#page-143-0)** I

**[swAddrMethod](#page-156-2)** [VAR](#page-59-2)

**Common [SenderReceiverInterface](#page-147-0) attributes [shortName](#page-143-0)** TemperatureSRIF

<span id="page-50-1"></span>**properties of [VariableDataPrototype](#page-167-0)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[type](#page-114-1)** [Temperature\\_C](#page-51-1)

**Common [SenderReceiverInterface](#page-147-0) attributes**

**[shortName](#page-143-0)** CurrentSRIF

**properties of [VariableDataPrototype](#page-167-0)**

**[type](#page-114-1)** [Current](#page-51-2) **[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[desc](#page-128-1)** Interface type for transferring temperatures in [◦C]

**[desc](#page-128-1)** Interface type for transferring a current in [mA]

<span id="page-50-2"></span>**Table 3.22: SenderReceiverInterface TemperatureSRIF**

**Table 3.23: SenderReceiverInterface CurrentSRIF**

51 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[compuDenominator](#page-117-3)**

**[compuDenominator](#page-117-3)**

0 + 1000 ∗ Internal 1

P hys =

−273.15 + 1 ∗ Internal 1

P hys =

<span id="page-51-0"></span>**3.1.7.6 ApplicationDataTypes, Category VALUE**

**[desc](#page-128-1)** Type for a temperature in [◦C]

**direction** [compuInternalToPhys](#page-117-1)

- - -

**Common [ApplicationDataType](#page-111-1) attributes**

**[desc](#page-128-1)** Type for the current in [mA]

**direction** [compuInternalToPhys](#page-117-1)

- - -

**[shortName](#page-143-0)** Current **[category](#page-128-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-157-0)** [MilliAmpere](#page-55-0)

**[category](#page-128-0)** LINEAR

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [compuNumerator](#page-117-2) /**

<span id="page-51-2"></span>**Table 3.24: ApplicationDataType Temperature\_C**

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [compuNumerator](#page-117-2) /**

**Table 3.25: ApplicationDataType Current**

52 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-51-1"></span>**Common [ApplicationDataType](#page-111-1) attributes [shortName](#page-143-0)** Temperature\_C

**[unit](#page-157-0)** [DegreeCelsius](#page-54-2)

**[category](#page-128-0)** VALUE

**Range**

**Range**

**Conversion**

**Conversion**

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[category](#page-128-0)** LINEAR

<span id="page-52-2"></span>**Common [ApplicationDataType](#page-111-1) attributes [shortName](#page-143-0)** EnvFactor **[category](#page-128-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[category](#page-128-0)** IDENTICAL

**Common [ApplicationDataType](#page-111-1) attributes [shortName](#page-143-0)** Temperature\_K

**[desc](#page-128-1)** Type for a temperature in [K]

**direction** -

**[category](#page-128-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-157-0)** [Kelvin](#page-54-3)

**[category](#page-128-0)** IDENTICAL

**Common [ApplicationDataType](#page-111-1) attributes [shortName](#page-143-0)** Amplification

**direction** -

**[category](#page-128-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[category](#page-128-0)** IDENTICAL

**direction** -

**Range**

**Range**

**Range**

**Conversion**

**Conversion**

**Conversion**

**[desc](#page-128-1)** Type for the environt factor in [J/Ks]

<span id="page-52-0"></span>**Table 3.26: ApplicationDataType EnvFactor**

<span id="page-52-1"></span>**Table 3.27: ApplicationDataType Temperature\_K**

**Table 3.28: ApplicationDataType Amplification**

53 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[desc](#page-128-1)** Type for an amplification factor in a controller in [mA/Ks]

**[unit](#page-157-0)** [MilliAmperePerKelvinSecond](#page-55-2)

**[unit](#page-157-0)** [JoulePerKelvinSecond](#page-55-1)

**Common [ApplicationDataType](#page-111-1) attributes**

**[desc](#page-128-1)** Type for energy [J]

<span id="page-53-1"></span>**[shortName](#page-143-0)** Energy **[category](#page-128-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-157-0)** [Joule](#page-54-4)

**[category](#page-128-0)** IDENTICAL

**Common [ApplicationDataType](#page-111-1) attributes**

<span id="page-53-0"></span>**Table 3.29: ApplicationDataType Energy**

**Table 3.30: ApplicationDataType ESum**

heater to a thermal energy storage in [J/mAs]

**Table 3.31: ApplicationDataType HeaterFactor**

54 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-53-2"></span>Type of a proportionality factor for the heat flow from an electrical

**[desc](#page-128-1)** Type for the sum of control errors of an I controller in [Ks]

**direction** -

**[shortName](#page-143-0)** ESum **[category](#page-128-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-157-0)** [KelvinSecond](#page-55-3)

**[category](#page-128-0)** IDENTICAL

**Common [ApplicationDataType](#page-111-1) attributes [shortName](#page-143-0)** HeaterFactor

**direction** -

**[category](#page-128-0)** VALUE

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0)

**[category](#page-128-0)** IDENTICAL

**direction** -

**[unit](#page-157-0)** [JoulePerMilliAmpereSecond](#page-55-4)

**Range**

**Range**

**[desc](#page-128-1)**

**Range**

**Conversion**

**Conversion**

**Conversion**

**Common [ApplicationDataType](#page-111-1) attributes**

**[desc](#page-128-1)** Type for time in [s]

**[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[unit](#page-157-0)** [Second](#page-56-1)

**[category](#page-128-0)** IDENTICAL

**[shortName](#page-143-0)** DegreeCelsius

**[physicalDimension](#page-165-4)** [Temperature](#page-58-0)

**[physicalDimension](#page-165-4)** [Temperature](#page-58-0)

**Table 3.32: ApplicationDataType Time**

<span id="page-54-3"></span><span id="page-54-2"></span>**Table 3.33: Unit DegreeCelsius**

<span id="page-54-4"></span>**Table 3.34: Unit Kelvin**

**Table 3.35: Unit Joule**

55 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**direction** -

<span id="page-54-1"></span>**[shortName](#page-143-0)** Time **[category](#page-128-0)** VALUE

**Range**

**Conversion**

<span id="page-54-0"></span>**3.1.7.7 Units**

**Common [Unit](#page-165-0) attributes**

**Common [Unit](#page-165-0) attributes**

**Common [Unit](#page-165-0) attributes**

**[shortName](#page-143-0)** Joule **[displayName](#page-165-1)** J **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0 **[physicalDimension](#page-165-4)** [Energy](#page-56-2)

**[shortName](#page-143-0)** Kelvin **[displayName](#page-165-1)** K **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0

**[displayName](#page-165-1)** ◦C **[offsetSiToUnit](#page-165-2)** -273.15 **[factorSiToUnit](#page-165-3)** 1.0

**Common [Unit](#page-165-0) attributes**

**Common [Unit](#page-165-0) attributes**

**Common [Unit](#page-165-0) attributes**

**Common [Unit](#page-165-0) attributes**

**Common [Unit](#page-165-0) attributes**

**[displayName](#page-165-1)** J/Ks **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0

**[displayName](#page-165-1)** J/mAs **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 0.001

**[displayName](#page-165-1)** mA/Ks **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1000.0

**[displayName](#page-165-1)** Ks **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0

**[shortName](#page-143-0)** MilliAmpere

**[shortName](#page-143-0)** KelvinSecond

**[physicalDimension](#page-165-4)** [TemperatureTime](#page-58-1)

**[shortName](#page-143-0)** JoulePerKelvinSecond

**[physicalDimension](#page-165-4)** [EnergyPerTemperatureTime](#page-57-0)

**[shortName](#page-143-0)** JoulePerMilliAmpereSecond

**[physicalDimension](#page-165-4)** [EnergyPerCurrentTime](#page-57-1)

**[shortName](#page-143-0)** MilliAmperePerKelvinSecond

**[physicalDimension](#page-165-4)** [CurrentPerTemperatureTime](#page-57-2)

<span id="page-55-3"></span><span id="page-55-0"></span>**Table 3.36: Unit MilliAmpere**

<span id="page-55-1"></span>**Table 3.37: Unit KelvinSecond**

<span id="page-55-4"></span>**Table 3.38: Unit JoulePerKelvinSecond**

<span id="page-55-2"></span>**Table 3.39: Unit JoulePerMilliAmpereSecond**

**Table 3.40: Unit MilliAmperePerKelvinSecond**

56 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[displayName](#page-165-1)** mA **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1000.0 **[physicalDimension](#page-165-4)** [Current](#page-56-3)

**Common [Unit](#page-165-0) attributes**

**[shortName](#page-143-0)** Second **[displayName](#page-165-1)** s **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0 **[physicalDimension](#page-165-4)** [Time](#page-58-2)

<span id="page-56-0"></span>**3.1.7.8 PhysicalDimensions**

**Common [PhysicalDimension](#page-139-0) attributes**

**Common [PhysicalDimension](#page-139-0) attributes [shortName](#page-143-0)** Current **[currentExp](#page-140-0)** 1 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 0 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 0 **[timeExp](#page-140-6)** 0

**[shortName](#page-143-0)** Energy **[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 2 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 1 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 0 **[timeExp](#page-140-6)** -2

<span id="page-56-2"></span><span id="page-56-1"></span>**Table 3.41: Unit Second**

<span id="page-56-3"></span>**Table 3.42: PhysicalDimension Energy**

**Table 3.43: PhysicalDimension Current**

57 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [PhysicalDimension](#page-139-0) attributes**

**Common [PhysicalDimension](#page-139-0) attributes**

**Common [PhysicalDimension](#page-139-0) attributes**

**[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 2 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 1 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** -1 **[timeExp](#page-140-6)** -3

**[shortName](#page-143-0)** EnergyPerTemperatureTime

**[currentExp](#page-140-0)** -1 **[lengthExp](#page-140-1)** 2 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 1 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 0 **[timeExp](#page-140-6)** -3

**[shortName](#page-143-0)** EnergyPerCurrentTime

<span id="page-57-2"></span>**[currentExp](#page-140-0)** 1 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 0 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** -1 **[timeExp](#page-140-6)** -1

**[shortName](#page-143-0)** CurrentPerTemperatureTime

<span id="page-57-1"></span>**Table 3.44: PhysicalDimension CurrentPerTemperatureTime**

<span id="page-57-0"></span>**Table 3.45: PhysicalDimension EnergyPerCurrentTime**

**Table 3.46: PhysicalDimension EnergyPerTemperatureTime**

58 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [PhysicalDimension](#page-139-0) attributes**

**Common [PhysicalDimension](#page-139-0) attributes [shortName](#page-143-0)** Temperature

**Common [PhysicalDimension](#page-139-0) attributes**

**[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 0 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 1 **[timeExp](#page-140-6)** 1

**[shortName](#page-143-0)** TemperatureTime

**[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 0 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 1 **[timeExp](#page-140-6)** 0

<span id="page-58-0"></span>**Table 3.47: PhysicalDimension Time**

<span id="page-58-1"></span>**Table 3.48: PhysicalDimension Temperature**

**Table 3.49: PhysicalDimension TemperatureTime**

59 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-58-2"></span>**[shortName](#page-143-0)** Time **[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 0 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 0 **[timeExp](#page-140-6)** 1

<span id="page-59-0"></span>**3.1.7.9 SwAddrMethods**

**[memoryAllocation-](#page-149-2)**

**[sectionInitializa](#page-149-3)[tionPolicy](#page-149-3)** -

**Common [SwAddrMethod](#page-149-0) attributes [shortName](#page-143-0)** VAR

**[sectionType](#page-149-1)** [var](#page-134-0)

**[option](#page-149-4)** safetyQM

**Common [SwAddrMethod](#page-149-0) attributes [shortName](#page-143-0)** CALIB

**[sectionType](#page-149-1)** [var](#page-134-0)

**[option](#page-149-4)** safetyQM

**Common [SwAddrMethod](#page-149-0) attributes [shortName](#page-143-0)** CODE

**[sectionType](#page-149-1)** [var](#page-134-0)

**[option](#page-149-4)** safetyQM

**[memoryAllocation-](#page-149-2)**

**[sectionInitializa](#page-149-3)[tionPolicy](#page-149-3)** -

**[memoryAllocation-](#page-149-2)**

**[sectionInitializa](#page-149-3)[tionPolicy](#page-149-3)** -

**[desc](#page-128-1)** Memory section for variables

**[KeywordPolicy](#page-149-2)** [addrMethodShortName](#page-133-0)

**[KeywordPolicy](#page-149-2)** [addrMethodShortName](#page-133-0)

**[desc](#page-128-1)** Memory section for code

**[KeywordPolicy](#page-149-2)** [addrMethodShortName](#page-133-0)

**[desc](#page-128-1)** Memory section for calibration parameters

<span id="page-59-3"></span><span id="page-59-2"></span>**Table 3.50: SwAddrMethod VAR**

<span id="page-59-1"></span>**Table 3.51: SwAddrMethod CALIB**

**Table 3.52: SwAddrMethod CODE**

60 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-60-0"></span>**3.2 Advanced Show Case**

<span id="page-60-2"></span>**3.2.1.1 The Ecu Description**

[sition\\_EcuDescr](#page-73-0).

<span id="page-60-3"></span>**3.2.1.2 The Ecu Extract**

<span id="page-60-4"></span>**3.2.1.2.1 The ECU Flat Map**

for the calibration engineers[5](#page-60-5)

the [DataPrototype](#page-119-0) is used.

<span id="page-60-1"></span>**3.2.1 General Objectives of the Model Structure**

software components shown in table [SystemU\\_Root](#page-73-1).

software components to the mechanical components in the vehicle.

Since the show case is focusing on measurement and calibration only a minimal system model is provided. Hereby the file Pprj\_EcuDescr\_U\_SystemNodeStub.arxml defines the [System](#page-162-0) SystemU\_EcuDescr of [category](#page-128-0) ECU\_SYSTEM\_DESCRIPTION which contains only the [RootSwCompositionPrototype](#page-143-1). The file Pprj\_EcuDescr\_U.arxml contains the according [CompositionSwComponentType](#page-114-0) describing the hierarchical top-level-composition of software components shown in table [SystemURootCompo-](#page-73-0)

The file Pprj\_EcuExtract\_U\_SystemNodeStub.arxml defines the [System](#page-162-0) SystemU\_System of [category](#page-128-0) ECU\_EXTRACT which contains only the [RootSwCompo](#page-143-1)[sitionPrototype](#page-143-1) SystemU referencing the ECU Flat Map and the flat top-levelcomposition [SystemU\\_Root](#page-73-1). The file Pprj\_EcuExtract\_U.arxml contains the according [CompositionSwComponentType](#page-114-0) describing the flat top-level-composition of

Please note that the flat top-level-composition uses the identical software component types as the hierarchical top-level-composition. Therefore an identification of component and data instances in the hierarchical software component structure or in the flat

structure requires the correct iteration from the according [System](#page-162-0) nodes.

The file Pprj\_EcuExtract\_U\_FlatMap.arxml contains the ECU Flat Map.

The ECU Flat Map is utilized to assign unique and comprehensible names to all [DataPrototype](#page-119-0)s representing measurements and characteristics. This is important

The applied strategy for the creation of a [FlatInstanceDescriptor](#page-125-0).[shortName](#page-143-0) is to shorten it to the [shortName](#page-143-0) of the [DataPrototype](#page-119-0) when only a single instance of

<span id="page-60-5"></span><sup>5</sup>Calibration engineers in this context means the engineers working with measurement and calibration tooling e.g. to determine the correct calibration parameter values in order to adopt functionality in the

61 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-61-0"></span>**3.2.1.3 Data Types and Data Objects**

and the most important CompuMethod [category](#page-128-0)s are

of [category](#page-128-0)

• BOOLEAN

• VALUE

• CURVE

• COM\_AXIS

• LINEAR

• TEXTTABLE

Pprj\_DataDictionary.arxml.

• MAP

The components are designed top down coming from the physical function down to the implementation in the target programming language C. Hereby the interfaces of Software Components are typically typed with [ApplicationDataType](#page-111-1)s in order to describe the physical meaning of the [DataPrototype](#page-119-0)s. The only exceptions are the interfaces to AUTOSAR Services which are typed by [ImplementationDataType](#page-129-0)s directly as those are standardized. [ApplicationPrimitiveDataType](#page-112-0)s are mainly

In case of LINEAR conversions it is supported to differentiate the [Unit](#page-165-0) used for the implemented calculations and an additional [Unit](#page-165-0) used in the MCD system. This relationship of such [Unit](#page-165-0)s are expressed with [Unit-](#page-166-1)[Group](#page-166-1)s. The [ARElement](#page-108-2)s are structured in a way to support the common usage of elements relevant for the interface description up to the level of [PortInterface](#page-140-7)s by several Component Descriptions. Those elements are located under Tier1/ARPlatform1/DataDictionary/<KindPackage> in the file

The [CompuMethod](#page-117-0)s and [DataConstr](#page-119-1)s are exclusively used by one [Application-](#page-112-0)[PrimitiveDataType](#page-112-0). The possible reuse between [ApplicationPrimitive-](#page-112-0)[DataType](#page-112-0)s supported by AUTOSAR is not used in this model structure. When such a [ApplicationDataType](#page-111-1) is defined the intended mapping to the reasonable [Imple](#page-129-0)[mentationDataType](#page-129-0) is already considered in order to get an optimal usage of the possible range of the [ImplementationDataType](#page-129-0). Nevertheless, the several physical meanings are **not** reflected by the definition of individual [ImplementationDataType](#page-129-0) but only the standardized Platform Types [\[5\]](#page-4-4) are used to describe primitives on implementation level. This has the effect that the RTE APIs are typed by the standardized Platform Types in cases of primitives and arrays of primitives. Only structure types are getting observable in the types of RTE APIs. This approach allows the direct usage of data read from RTE in mathematical or interpolation libraries without any type cast.

The memory allocation of the data objects is controlled by the usage of [SwAd](#page-149-0)[drMethod](#page-149-0)s. Those are defined for [ParameterDataPrototype](#page-137-1)s and [Variable-](#page-167-0)[DataPrototype](#page-167-0)s on level of the [PortInterface](#page-140-7)s. A few examples are shown in

62 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

the chapter [3.2.2.17](#page-98-0) for the basic uses cases like calibration parameter, normal data

The show case contains description for axis, curves and maps which are in AUTOSAR so called compound primitives. In order to understand the structure and the defined attributes in the example it is helpful to understand how such objects are described in AUTOSAR. For this it is necessary to look at the hierarchy of [Applica](#page-111-1)[tionDataType](#page-111-1)s, [DataPrototype](#page-119-0)s, [PortPrototype](#page-141-0)s, [SwComponentType](#page-153-0)s and

Figure [3.13](#page-62-2) is based on the example of the [ApplicationPrimitiveDataType](#page-112-0) [Map\\_Time\\_Lnr\\_s\\_uint16](#page-93-2). It shows the relationships between the [Application-](#page-112-0)

<span id="page-62-2"></span>**Figure 3.13: ApplicationPrimitiveDataType of category MAP and its group axes**

63 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-62-1"></span>**3.2.1.5 Axis, Curves and Maps on ApplicationDataType level**

• in turn the properties of a matching working point

and code.

[FlatMap](#page-126-0).

• MAP itself

<span id="page-62-0"></span>**3.2.1.4 Axis, Curves and Maps**

[PrimitiveDataType](#page-112-0)s describing the

• its axis being a group axis

The [ApplicationPrimitiveDataType](#page-112-0) [Map\\_Time\\_Lnr\\_s\\_uint16](#page-93-2) defines a data type for a MAP with group axes. The physical meaning and range of the contained values is described with the [ApplicationPrimitiveDataType](#page-112-0) [s\\_Lnr\\_-](#page-89-0) [0\\_8191d875\\_0\\_FFFF\\_uint16](#page-89-0). It is referenced with the [valueAxisDataType](#page-157-1) attribute. This means it's a value in the range 0 .. 8191.875 [second] with the resolution

The referenced [ApplicationPrimitiveDataType](#page-112-0) in the role [valueAxis-](#page-157-1)[DataType](#page-157-1) represents the primitive data type of the value axis within a compound primitive (e.g. CURVE, MAP). It supersedes CompuMethod, Unit, and BaseType. In the particular example, the [valueAxisDataType](#page-157-1) provides the properties of the primitive elements of the CURVE or MAP via a [valueAxisDataType](#page-157-1) reference to an [Ap-](#page-112-0)

Thereby, despite being set, the value of [swCalibrationAccess](#page-156-0) of the referenced [ApplicationPrimitiveDataType](#page-112-0) is meaningless for the using CURVE and MAP. Note: The referenced data type needs to be a real primitive (typically of category

The [ApplicationPrimitiveDataType](#page-112-0) of the CURVE and MAP can additionally define [SwDataDefProps](#page-154-0) which are relevant for the whole compound primitive. Currently

• [swCalibrationAccess](#page-156-0) (but will be refined on [DataPrototype](#page-119-0) level)

ties of [ImplementationDataType](#page-129-0) and [SwBaseType](#page-151-0) are described.

Further on, via the [dataTypeMapping](#page-130-0) of the using software component, the proper-

As axes of the MAP two group axes are used. The properties of the group axes are described by two [ApplicationPrimitiveDataType](#page-112-0)s of category COM\_AXIS. The attribute [swAxisIndex](#page-152-3) indicates for which dimension the group axis applies (1 = X, 2 = Y). With the attribute [sharedAxisType](#page-149-5) the reference to the [ApplicationPrimi-](#page-112-0)

In the example, the group axis [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-1) defines the the applicable minimum and maximum number of axis points. Additionally the [in](#page-150-0)[putVariableType](#page-150-0) reference to the [ApplicationPrimitiveDataType](#page-112-0) [K\\_Cel](#page-87-2)[sius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-87-2) defines the properties of the input

64 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

[plicationPrimitiveDataType](#page-112-0). This in turn defines the attributes:

of 0.125 [second].

• [dataConstr](#page-155-0)

• [compuMethod](#page-155-1)

• [unit](#page-157-0)

• [displayFormat](#page-155-2)

• [swCalibrationAccess](#page-156-0)

• [swCalprmAxisSet](#page-156-3)

• [swRecordLayout](#page-157-2)

VALUE. Category BOOLEAN is also supported).

the following attributes are used in the example:

[tiveDataType](#page-112-0) describing the axis is defined.

value for the axis. This in turn corresponds to the values stored as axis point. The

Please note, the above mentioned properties are defined on the level of [Applica](#page-111-1)[tionDataType](#page-111-1)s and so far not any data instance implementing such properties ex-

<span id="page-64-0"></span>**3.2.1.6 Axis, Curves and Maps on DataPrototype and SwComponentPrototype**

<span id="page-64-2"></span>**Figure 3.14: Instantiation of a MAP and its group axes**

Figure [3.14](#page-64-2) shows the instantiation of the [ApplicationPrimitiveDataType](#page-112-0) [Co](#page-91-1)[mAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-1), [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-1), and [Map\\_Time\\_-](#page-93-2) [Lnr\\_s\\_uint16](#page-93-2) up to the level of the [CompositionSwComponentType](#page-114-0) [Pcpt\\_CM-](#page-76-0)

Thereby [ParameterDataPrototype](#page-137-1)s are typed by the mentioned [Application-](#page-112-0)[PrimitiveDataType](#page-112-0)s. Each [ParameterDataPrototype](#page-137-1) is owned by an own [ParameterInterface](#page-137-0). This offers the most flexibility to instantiate the map and axes independently from each other. On the level of the [ParameterDataProto](#page-137-1)[type](#page-137-1) additionally the [swCalibrationAccess](#page-156-0) and the [swAddrMethod](#page-156-2) is defined.

65 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

same principle applies for the group axis [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-1).

ists. This requires an instantiation of such [ApplicationDataType](#page-111-1)s.

<span id="page-64-1"></span>**3.2.1.6.1 Instantiation of Axis, Curves and Maps**

**level**

[scB](#page-76-0).

Further on, the [ParameterSwComponentType](#page-138-0) [CMscB\\_par](#page-78-0) defines three [PPort-](#page-136-0)

Please note that a group axes of a curve or map are not necessarily provided by the same [ParameterSwComponentType](#page-138-0) as the one providing the curve or map. This case is illustrated with the map [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-82-1) using the group axes [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-82-2) provided by [CMscD\\_par](#page-77-1) and [Co-](#page-82-3)

Consider a software component that uses curves and maps with group axes. It is than required to denote which instance of curve and map uses which instance of a group

• [SwcInternalBehavior](#page-159-1).[instantiationDataDefProps](#page-160-2).[swDataDef-](#page-130-1)

Inside one software component it's very unlikely, that the same curve or map is used with different axes by different [RunnableEntity](#page-144-0)s (note that this cannot be expressed by ASAM MCD-2MC, also) . Therefore, in this show case the second ability is used. This avoids the risk of inconsistencies when several [RunnableEntity](#page-144-0)s are defining

The according [instantiationDataDefProps](#page-160-2).[parameterInstance](#page-130-2) references the map instance in the scope of the [SwComponentType](#page-153-0) and the [swDataDefProps](#page-130-1)[.](#page-156-3) [swCalprmAxisSet](#page-156-3).[swCalprmAxis](#page-153-4).[swCalprmAxisTypeProps](#page-152-4).[swCalprmRef](#page-150-1) references the applied group axes with the according [SwCalprmAxis](#page-152-5).[swAxisIndex](#page-152-3)

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscB/CMscB/R\_Map\_Time\_Lnr\_s\_uint16**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/

66 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

Map\_Time\_Lnr\_s\_uint16/Map\_Time\_Lnr\_s\_uint16**</TARGET-DATA-PROTOTYPE**

ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/

<span id="page-65-0"></span>**3.2.1.6.2 Usage of Axis, Curves and Maps by Software Components**

<span id="page-65-1"></span>**3.2.1.6.3 Linking map and curve instances to its axes instances**

axis as axis of abscissae and, in case of a map, as axis of ordinate.

• [RunnableEntity](#page-144-0).[parameterAccess](#page-146-0).[swDataDefProps](#page-137-4)

The AUTOSAR meta model provides hereby two possibilities:

[parameterAccess](#page-146-0)es to the same curve or map instance.

or

[Props](#page-130-1).

**<INSTANTIATION-DATA-DEF-PROPS>**

**<AUTOSAR-PARAMETER-IREF>**

**</AUTOSAR-PARAMETER-IREF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<PARAMETER-INSTANCE>**

**-REF>**

**</PARAMETER-INSTANCE> <SW-DATA-DEF-PROPS>**

[Prototype](#page-136-0)s typed by the [ParameterInterface](#page-137-0)s.

[mAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-82-3) provided by [CMscB\\_par](#page-78-0).

**<SW-CALPRM-AXIS-SET> <SW-CALPRM-AXIS>**

> **<SW-AXIS-GROUPED> <AR-PARAMETER>**

**</AR-PARAMETER> </SW-AXIS-GROUPED> </SW-CALPRM-AXIS> <SW-CALPRM-AXIS>**

**<SW-AXIS-GROUPED> <AR-PARAMETER>**

**</AR-PARAMETER> </SW-AXIS-GROUPED> </SW-CALPRM-AXIS> </SW-CALPRM-AXIS-SET>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</INSTANTIATION-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

taining the axis **or**

**<SW-AXIS-INDEX>**1**</SW-AXIS-INDEX>**

**<AUTOSAR-PARAMETER-IREF>**

**</AUTOSAR-PARAMETER-IREF>**

**<SW-AXIS-INDEX>**2**</SW-AXIS-INDEX>**

**<AUTOSAR-PARAMETER-IREF>**

**</AUTOSAR-PARAMETER-IREF>**

<span id="page-66-0"></span>**3.2.1.6.4 Linking axes instances to its working point instances**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/

R\_ComAxis\_Mass\_Lnr\_Kg\_uint8**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE "**>**/Tier1/ARPlatform1/DataDictionary/PortInterfaces/

ComAxis\_Mass\_Lnr\_Kg\_uint8**</TARGET-DATA-PROTOTYPE-REF>**

R\_ComAxis\_Temp\_Lin\_K\_uint16**</PORT-PROTOTYPE-REF> <TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE "**>**/Tier1/ARPlatform1/DataDictionary/PortInterfaces/

ComAxis\_Temp\_Lin\_K\_uint16**</TARGET-DATA-PROTOTYPE-REF>**

ARPlatform1/Pcpt\_CMscB/CMscB/

ARPlatform1/Pcpt\_CMscB/CMscB/

V1\_0\_0/ComAxis\_Mass\_Lnr\_Kg\_uint8/

**Listing 3.28: Example of an [InstantiationDataDefProps](#page-129-1) for a map**

When a software component uses compound primitives containing axes (e.g. curves, maps, or group axes) it's beneficial to indicate which data is used as input for the according axis. This enables the measurement and calibration tool to display the current working point. Like explained in section [3.2.1.6.3,](#page-65-1) this information can be provided

• at the [ParameterAccess](#page-136-3).[swDataDefProps](#page-137-4) of the compound primitives con-

67 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

• by means of [instantiationDataDefProps](#page-160-2).[swDataDefProps](#page-130-1).

V1\_0\_0/ComAxis\_Temp\_Lin\_K\_uint16/

In this show case the second ability is used for the same reasons as discussed in

The according [instantiationDataDefProps](#page-160-2).[parameterInstance](#page-130-2) references the axes instance in the scope of the [SwComponentType](#page-153-0) [CMscB](#page-80-0). The [swDataDef-](#page-130-1)[Props](#page-130-1).[swCalprmAxisSet](#page-156-3).[swCalprmAxis](#page-153-4).[swCalprmAxisTypeProps](#page-152-4).[swVari](#page-151-1)[ableRef](#page-151-1) references the applied working point variable (in this case, a [dataElement](#page-147-1)

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/

ARPlatform1/Pcpt\_CMscB/CMscB/

**Listing 3.29: Example of an [InstantiationDataDefProps](#page-129-1) for an axis**

68 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**<TARGET-DATA-PROTOTYPE-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/

Pcpt\_CMscB/CMscB/R\_ComAxis\_Temp\_Lin\_K\_uint16**</PORT-PROTOTYPE-REF>**

ComAxis\_Temp\_Lin\_K\_uint16/ComAxis\_Temp\_Lin\_K\_uint16**</TARGET-DATA-**

**<PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/Tier1/

R\_PrimData\_Temperature\_Lin\_K\_C\_uint16**</PORT-**

PrimData\_Temperature\_Lin\_K\_C\_uint16**</TARGET-DATA-**

**<TARGET-DATA-PROTOTYPE-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/DataDictionary/

PrimData\_Temperature\_Lin\_K\_C\_uint16/

in a [RPortPrototype](#page-141-1)) with the according [SwCalprmAxis](#page-152-5).[swAxisIndex](#page-152-3).

ARPlatform1/DataDictionary/PortInterfaces/V1\_0\_0/

section [3.2.1.6.3.](#page-65-1)

**<INSTANTIATION-DATA-DEF-PROPS>**

**<AUTOSAR-PARAMETER-IREF>**

**PROTOTYPE-REF> </AUTOSAR-PARAMETER-IREF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**<SW-CALPRM-AXIS-SET> <SW-CALPRM-AXIS>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<SW-AXIS-INDIVIDUAL> <SW-VARIABLE-REFS> <AUTOSAR-VARIABLE>**

**<SW-AXIS-INDEX>**1**</SW-AXIS-INDEX>**

**<AUTOSAR-VARIABLE-IREF>**

**PROTOTYPE-REF>**

**PROTOTYPE-REF> </AUTOSAR-VARIABLE-IREF>**

**</AUTOSAR-VARIABLE> </SW-VARIABLE-REFS> </SW-AXIS-INDIVIDUAL>**

**</SW-CALPRM-AXIS> </SW-CALPRM-AXIS-SET>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**</INSTANTIATION-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

PortInterfaces/V1\_0\_0/

**<PARAMETER-INSTANCE>**

**</PARAMETER-INSTANCE> <SW-DATA-DEF-PROPS>**

<span id="page-68-0"></span>**3.2.1.6.5 Axis, Curves and Maps in the ECU Flat Map**

ables. The used naming patterns are described in [3.2.1.2.1.](#page-60-4)

**<SHORT-NAME>**Map\_Time\_Lnr\_s\_uint16**</SHORT-NAME>**

Map\_Time\_Lnr\_s\_uint16**</TARGET-REF>**

**<SHORT-NAME>**ComAxis\_Temp\_Lin\_K\_uint16**</SHORT-NAME>**

ComAxis\_Temp\_Lin\_K\_uint16**</TARGET-REF>**

DataDictionary/PortInterfaces/V1\_0\_0/ PrimData\_Temperature\_Lin\_K\_C\_uint16/

**<FLAT-INSTANCE-DESCRIPTOR>**

**ELEMENT-REF>**

**</FLAT-INSTANCE-DESCRIPTOR> <FLAT-INSTANCE-DESCRIPTOR>**

**ELEMENT-REF>**

**</FLAT-INSTANCE-DESCRIPTOR> <FLAT-INSTANCE-DESCRIPTOR>**

**ELEMENT-REF>**

**ELEMENT-REF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

**variable**

**</ECU-EXTRACT-REFERENCE-IREF>**

**REF>**

**<ECU-EXTRACT-REFERENCE-IREF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**<ECU-EXTRACT-REFERENCE-IREF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**<ECU-EXTRACT-REFERENCE-IREF>**

The ECU Flat Map contains entries for all curves, maps, axes and working point vari-

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF> <CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/ARPlatform1/ System/CompositionSwComponentTypes/SystemU\_Root/CMscB\_par**</CONTEXT-**

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/

**<TARGET-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/ DataDictionary/PortInterfaces/V1\_0\_0/Map\_Time\_Lnr\_s\_uint16/

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF> <CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/ARPlatform1/ System/CompositionSwComponentTypes/SystemU\_Root/CMscB\_par**</CONTEXT-**

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/

**<TARGET-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF> <CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/ARPlatform1/ System/CompositionSwComponentTypes/SystemU\_Root/CMscA**</CONTEXT-**

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/

**<TARGET-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1/

PrimData\_Temperature\_Lin\_K\_C\_uint16**</TARGET-REF>**

Pcpt\_CMscA/CMscA/P\_PrimData\_Temperature\_Lin\_K\_C\_uint16**</CONTEXT-**

**Listing 3.30: Example of a [FlatInstanceDescriptor](#page-125-0) for map axis and working point**

69 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**<SHORT-NAME>**PrimData\_Temperature\_Lin\_K\_C\_uint16**</SHORT-NAME>**

Pcpt\_CMscB/CMscB\_par/P\_ComAxis\_Temp\_Lin\_K\_uint16**</CONTEXT-ELEMENT-**

DataDictionary/PortInterfaces/V1\_0\_0/ComAxis\_Temp\_Lin\_K\_uint16/

Pcpt\_CMscB/CMscB\_par/P\_Map\_Time\_Lnr\_s\_uint16**</CONTEXT-ELEMENT-REF>**

<span id="page-69-0"></span>**3.2.1.7 Arrays of Maps and Axes**

• [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-82-1)

y-axis.

example:

array of map and group axis.

**<FLAT-INSTANCE-DESCRIPTOR>**

**<ECU-EXTRACT-REFERENCE-IREF>**

in a way to indicate the specific meaning:

• [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-82-2)

• [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-85-1)

<span id="page-69-1"></span>**3.2.1.7.1 Arrays of Maps and Axes in the ECU Flat Map**

• Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontLeft

• Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontRight

• Arr1dMap\_Time\_Lnr\_s\_uint16\_RearLeft

• Arr1dMap\_Time\_Lnr\_s\_uint16\_RearRight

The ability of curves, maps and cuboids is usually used to describe the physical dependency of a characteristic on other physical input values. Hereby each input value is described by an orthogonal axis. In contrast to this, arrays are used to group a set of values of the same nature which can be handled by the same algorithm. Typically, in this case the algorithm iterates over the array with an index. Nevertheless, each array element may represent a particular part of the vehicle, e.g. a specific cylinder or a specific sensor. It's possible to combine these design principles. This ends up in the

need to describe arrays of curves, maps, cuboids and the according axes.

The show case illustrates the model of those objects by the following elements:

Hereby, the array of the map [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-82-1) uses for the x-axis an array of group axes [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-82-2) which in turn uses an array of primitive values as working points [Arr1dPrimData\\_Temperature\\_Lin\\_-](#page-85-1) [K\\_C\\_uint16](#page-85-1). In this case, the n'th map uses the n'th x-axes which uses the n'th value as working point. In contrast, the map uses one group axis [ComAxis\\_Mass\\_-](#page-82-3) [Lnr\\_Kg\\_uint8](#page-82-3) for the y-axis. In this case all maps in the array are using the same

In the ECU Flat Map the ability to reference [ApplicationCompositeElementDat](#page-111-2)[aPrototype](#page-111-2)s is used to express the specific meaning of each array element in the

For instance, each element in the array Arr1dMap\_Time\_Lnr\_s\_uint16 is named

The following listing shows the structure of such an FlatInstanceDescriptior on one

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF>**

70 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**<SHORT-NAME>**Arr1dMap\_Time\_Lnr\_s\_uint16\_FrontLeft**</SHORT-NAME>**

**<CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/ARPlatform1/ System/CompositionSwComponentTypes/SystemU\_Root/CMscD\_par**</CONTEXT-**

Pcpt\_CMscD/CMscD\_par/P\_Arr1dMap\_Time\_Lnr\_s\_uint16**</CONTEXT-ELEMENT-**

**<CONTEXT-ELEMENT-REF DEST=**"PARAMETER-DATA-PROTOTYPE"**>**/Tier1/ARPlatform1 /DataDictionary/PortInterfaces/V1\_0\_0/Arr1dMap\_Time\_Lnr\_s\_uint16/

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/

**<TARGET-REF DEST=**"APPLICATION-ARRAY-ELEMENT" **INDEX=**"0"**>**/Tier1/

**Listing 3.31: Example of a [FlatInstanceDescriptor](#page-125-0) for an**

The measurement of a mode is enabled in the software-component description by setting the [ModeDeclarationGroupPrototype](#page-135-0).[swCalibrationAccess](#page-135-1) to [read-](#page-152-0)

AUTOSAR supports the measurement of the current mode, the previous mode and the next mode. Hereby the last two are useful when the mode is measured during a ongoing transition to identify the kind of transition. In this show case only the measurement of the current mode is illustrated. For this, the [FlatMap](#page-126-0) contains a [FlatIn](#page-125-0)[stanceDescriptor](#page-125-0) pointing to the [ModeDeclarationGroupPrototype](#page-135-0) which is to be measured. The [role](#page-125-2) attribute of the [FlatInstanceDescriptor](#page-125-0) is set to

**<CONTEXT-ELEMENT-REF DEST=**"ROOT-SW-COMPOSITION-PROTOTYPE"**>**/Tier1/ ARPlatform1/System/SystemU\_System/SystemU**</CONTEXT-ELEMENT-REF> <CONTEXT-ELEMENT-REF DEST=**"SW-COMPONENT-PROTOTYPE"**>**/Tier1/ARPlatform1/ System/CompositionSwComponentTypes/SystemU\_Root/CMscA**</CONTEXT-**

**<CONTEXT-ELEMENT-REF DEST=**"P-PORT-PROTOTYPE"**>**/Tier1/ARPlatform1/ Pcpt\_CMscA/CMscA/P\_ModeDirection**</CONTEXT-ELEMENT-REF>**

71 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

Arr1dMap\_Time\_Lnr\_s\_uint16**</CONTEXT-ELEMENT-REF>**

ARPlatform1/DataDictionary/ApplicationDataTypes/

Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels**</TARGET-REF>**

Please note the usage of the [index](#page-142-1) attribute in the [target](#page-110-0) reference.

Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels/

**[ApplicationCompositeElementDataPrototype](#page-111-2)**

<span id="page-70-1"></span>**3.2.1.8.1 Enabling Measurement of Modes**

**ELEMENT-REF>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

<span id="page-70-0"></span>**3.2.1.8 Measurement of Modes**

[Only](#page-152-0). See [ModeDirection](#page-84-1).

**<FLAT-INSTANCE-DESCRIPTOR>**

**ELEMENT-REF>**

**<ROLE>**CURRENT\_MODE**</ROLE> <ECU-EXTRACT-REFERENCE-IREF>**

CURRENT\_MODE

<span id="page-70-2"></span>**3.2.1.8.2 Modes in the ECU Flat Map**

**<SHORT-NAME>**ModeDirection**</SHORT-NAME>**

**REF>**

**<TARGET-REF DEST=**"MODE-DECLARATION-GROUP-PROTOTYPE"**>**/Tier1/ARPlatform1/ DataDictionary/PortInterfaces/V1\_0\_0/ModeDirection/ModeDirection**</**

**Listing 3.32: Example of a [FlatInstanceDescriptor](#page-125-0) for a**

72 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**TARGET-REF>**

**</FLAT-INSTANCE-DESCRIPTOR>**

**</ECU-EXTRACT-REFERENCE-IREF>**

**[ModeDeclarationGroupPrototype](#page-135-0)**

<span id="page-72-0"></span>**3.2.2 Show cases in the Example**

<span id="page-72-1"></span>**3.2.2.1 CompositionSwComponentTypes**

**[shortName](#page-143-0)** Pcpt\_CMscA

<span id="page-72-3"></span>**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscA **[type](#page-153-3)** [CMscA](#page-72-2) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscA\_par **[type](#page-153-3)** [CMscA\\_par](#page-77-2)

**properties of the [component](#page-115-0)s**

**properties of the [port](#page-153-2)s**

**Common [CompositionSwComponentType](#page-114-0) attributes**

**[shortName](#page-143-0)** P\_ModeDirection

**[providedInterface](#page-136-2)** [ModeDirection](#page-84-1)

**[desc](#page-128-1)** Mass in kilogram

**[desc](#page-128-1)** Mode to indicate a direction

**[shortName](#page-143-0)** P\_PrimCal\_Mass\_Lnr\_Kg

**[providedInterface](#page-136-2)** [PrimCal\\_Mass\\_Lnr\\_Kg](#page-84-2)

**[desc](#page-128-1)** Stepwise speed indication

**[desc](#page-128-1)** Stepwise speed indication

**[requiredInterface](#page-141-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-143-0)** P\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-136-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-85-2)

**[providedInterface](#page-136-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-143-0)** P\_PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-143-0)** P\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[providedInterface](#page-136-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-86-0)

**[shortName](#page-143-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[desc](#page-128-1)** Temperature 1 in Kelvin but displayed as degree Celsius

<span id="page-72-2"></span>**Table 3.53: CompositionSwComponentType Pcpt\_CMscA**

73 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[desc](#page-128-1)** Modeling show case for primitive measurement and calculation.

**[desc](#page-128-1)** Primitive calibration parameter for minimum egg mass.

**Common [CompositionSwComponentType](#page-114-0) attributes**

**Common [CompositionSwComponentType](#page-114-0) attributes**

**properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscC

**[type](#page-153-3)** [Pcpt\\_CMscC](#page-75-0)

**properties of the [component](#page-115-0)s**

**[shortName](#page-143-0)** SystemURootComposition\_EcuDescr

<span id="page-73-3"></span><span id="page-73-0"></span>**Table 3.54: CompositionSwComponentType SystemU\_Root**

**Table 3.55: CompositionSwComponentType SystemURootComposition\_EcuDescr**

74 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[shortName](#page-143-0)** SystemU\_Root

<span id="page-73-2"></span><span id="page-73-1"></span>**properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscA **[type](#page-153-3)** [CMscA](#page-73-2) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscA\_par **[type](#page-153-3)** [CMscA\\_par](#page-77-2) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscB **[type](#page-153-3)** [CMscB](#page-80-0) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscB\_par **[type](#page-153-3)** [CMscB\\_par](#page-78-0) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscC\_nvm **[type](#page-153-3)** [CMscC\\_nvm](#page-73-3) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscD **[type](#page-153-3)** [CMscD](#page-79-1) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscD\_par **[type](#page-153-3)** [CMscD\\_par](#page-77-1)

**properties of the [component](#page-115-0)s**

**Common [CompositionSwComponentType](#page-114-0) attributes**

**[desc](#page-128-1)** Shared axis for mass

**[desc](#page-128-1)** Modeling show case for arrays of axes and mapes.

**[shortName](#page-143-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8

**Table 3.56: CompositionSwComponentType Pcpt\_CMscD**

75 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[desc](#page-128-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-141-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-85-3)

**[shortName](#page-143-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-141-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-82-3)

**[shortName](#page-143-0)** Pcpt\_CMscD

<span id="page-74-0"></span>**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscD **[type](#page-153-3)** [CMscD](#page-79-1) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscD\_par **[type](#page-153-3)** [CMscD\\_par](#page-77-1)

**properties of the [component](#page-115-0)s**

**properties of the [port](#page-153-2)s**

**Common [CompositionSwComponentType](#page-114-0) attributes**

**[desc](#page-128-1)** Composit of modeling show case C

**[shortName](#page-143-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-128-1)** Primitve data holding a time value. **[providedInterface](#page-136-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-86-1)

**[desc](#page-128-1)** Boolean representing the data validity

**[shortName](#page-143-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-136-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-86-2)

<span id="page-75-1"></span>**Table 3.57: CompositionSwComponentType Pcpt\_CMscC**

76 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[shortName](#page-143-0)** Pcpt\_CMscC

<span id="page-75-0"></span>**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscA

**[type](#page-153-3)** [Pcpt\\_CMscA](#page-72-3) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscB

**[type](#page-153-3)** [Pcpt\\_CMscB](#page-76-0) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscC\_nvm **[type](#page-153-3)** [CMscC\\_nvm](#page-75-1) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscD

**[type](#page-153-3)** [Pcpt\\_CMscD](#page-74-0)

**properties of the [component](#page-115-0)s**

**properties of the [port](#page-153-2)s**

**Common [CompositionSwComponentType](#page-114-0) attributes**

**[desc](#page-128-1)** Shared axis for mass

**[desc](#page-128-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-143-0)** P\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8

**[shortName](#page-143-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-136-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-86-2)

**[desc](#page-128-1)** Primitve data for the corrected mass in kg. **[providedInterface](#page-136-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-85-3)

**[shortName](#page-143-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-128-1)** Primitve data holding a time value. **[providedInterface](#page-136-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-86-1)

**[desc](#page-128-1)** Boolean representing the data validity

**[shortName](#page-143-0)** R\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-141-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-85-2)

**[requiredInterface](#page-141-2)** PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-143-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[shortName](#page-143-0)** R\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[requiredInterface](#page-141-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-86-0)

**[desc](#page-128-1)** Temperature 1 in Kelvin but displayed as degree Celsius

5

77 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[shortName](#page-143-0)** P\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-136-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-82-3)

**[shortName](#page-143-0)** Pcpt\_CMscB

<span id="page-76-0"></span>**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscB **[type](#page-153-3)** [CMscB](#page-80-0) **properties of [SwComponentPrototype](#page-153-1) [shortName](#page-143-0)** CMscB\_par

**properties of the [component](#page-115-0)s**

**[shortName](#page-143-0)** R\_ModeDirection

**[requiredInterface](#page-141-2)** [ModeDirection](#page-84-1)

**[desc](#page-128-1)** Mass in kilogram

**[desc](#page-128-1)** Mode to indicate a direction

**[desc](#page-128-1)** Stepwise speed indication

**properties of the [port](#page-153-2)s**

4

<span id="page-77-2"></span>**Table 3.58: CompositionSwComponentType Pcpt\_CMscB**

**[desc](#page-128-1)** Modeling show case for primitive measurement and calculation.

<span id="page-77-1"></span>**Table 3.59: ParameterSwComponentType CMscA\_par**

**[desc](#page-128-1)** Primitive calibration parameter for minimum egg mass.

**[desc](#page-128-1)** Modeling show case for arrays of axes and mapes.

**[desc](#page-128-1)** Map to get time dependent on temperature and mass.

**Table 3.60: ParameterSwComponentType CMscD\_par**

78 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[shortName](#page-143-0)** P\_Arr1dComAxis\_Temp\_Lin\_K\_uint16

**[desc](#page-128-1)** Array of shared axis for temperature **[providedInterface](#page-136-2)** [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-82-2)

**[shortName](#page-143-0)** P\_Arr1dMap\_Time\_Lnr\_s\_uint16

**[providedInterface](#page-136-2)** [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-82-1)

**[type](#page-153-3)** [CMscB\\_par](#page-78-0)

<span id="page-77-0"></span>**3.2.2.2 ParameterSwComponentTypes**

**[shortName](#page-143-0)** CMscA\_par

**properties of [PPortPrototype](#page-136-0)**

**properties of the [port](#page-153-2)s**

**properties of the [port](#page-153-2)s**

**Common [ParameterSwComponentType](#page-138-0) attributes**

**[shortName](#page-143-0)** P\_PrimCal\_Mass\_Lnr\_Kg

**[providedInterface](#page-136-2)** [PrimCal\\_Mass\\_Lnr\\_Kg](#page-84-2)

**Common [ParameterSwComponentType](#page-138-0) attributes**

**[shortName](#page-143-0)** CMscD\_par

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**Common [ParameterSwComponentType](#page-138-0) attributes**

**[desc](#page-128-1)** Shared axis for mass

**[desc](#page-128-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-143-0)** P\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-136-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-82-3)

**[shortName](#page-143-0)** P\_ComAxis\_Steps\_Txt\_sint8

**[shortName](#page-143-0)** P\_ComAxis\_Temp\_Lin\_K\_uint16

**[shortName](#page-143-0)** P\_Curve\_Mass\_Lnr\_Kg\_uint8

**[providedInterface](#page-136-2)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-83-2)

**[shortName](#page-143-0)** P\_Map\_Time\_Lnr\_s\_uint16

**[providedInterface](#page-136-2)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-84-3)

**[desc](#page-128-1)** Curve to get mass according differnt speed steps.

**[desc](#page-128-1)** Map to get time dependent on temperature and mass.

**Table 3.61: ParameterSwComponentType CMscB\_par**

79 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[desc](#page-128-1)** Shared axis for speed steps **[providedInterface](#page-136-2)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-83-0)

**[desc](#page-128-1)** Shared axis for temperature **[providedInterface](#page-136-2)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-83-1)

**[shortName](#page-143-0)** CMscB\_par

<span id="page-78-0"></span>**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of the [port](#page-153-2)s**

<span id="page-79-0"></span>**3.2.2.3 ApplicationSwComponentTypes**

**[shortName](#page-143-0)** CMscD

<span id="page-79-1"></span>**properties of [PPortPrototype](#page-136-0)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**[internalBehavior](#page-114-2)** [CMscD](#page-79-2)

**[shortName](#page-143-0)** CMscD

**properties of [RunnableEntity](#page-144-0)**

**properties of the [runnable](#page-161-0)s**

**Common [SwcInternalBehavior](#page-159-1) attributes**

**[shortName](#page-143-0)** CMscD\_Process **[symbol](#page-147-2)** CMscD\_Process

**properties of the [port](#page-153-2)s**

**Common [ApplicationSwComponentType](#page-113-0) attributes**

**[desc](#page-128-1)** Modeling show case for arrays of axes and mapes.

**[shortName](#page-143-0)** R\_Arr1dComAxis\_Temp\_Lin\_K\_uint16

**[desc](#page-128-1)** Array of shared axis for temperature **[requiredInterface](#page-141-2)** [Arr1dComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-82-2)

**[shortName](#page-143-0)** R\_Arr1dMap\_Time\_Lnr\_s\_uint16

**[requiredInterface](#page-141-2)** [Arr1dMap\\_Time\\_Lnr\\_s\\_uint16](#page-82-1)

**[shortName](#page-143-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-141-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-82-3)

**[desc](#page-128-1)** Shared axis for mass

**[shortName](#page-143-0)** P\_Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16 **[desc](#page-128-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[providedInterface](#page-136-2)** [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-85-1)

**[desc](#page-128-1)** Map to get time dependent on temperature and mass.

**[shortName](#page-143-0)** R\_Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16 **[desc](#page-128-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[requiredInterface](#page-141-2)** [Arr1dPrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-85-1)

**[shortName](#page-143-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8

<span id="page-79-2"></span>**Table 3.62: ApplicationSwComponentType CMscD**

**Table 3.63: SwcInternalBehavior CMscD**

80 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[desc](#page-128-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-141-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-85-3)

**Common [ApplicationSwComponentType](#page-113-0) attributes**

**[desc](#page-128-1)** Modeling show case for axes, curves and mapes.

**[shortName](#page-143-0)** P\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8

**[shortName](#page-143-0)** P\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[providedInterface](#page-136-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-86-2)

**[desc](#page-128-1)** Primitve data for the corrected mass in kg. **[providedInterface](#page-136-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-85-3)

**[shortName](#page-143-0)** P\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-128-1)** Primitve data holding a time value. **[providedInterface](#page-136-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-86-1)

**[desc](#page-128-1)** Boolean representing the data validity

**[shortName](#page-143-0)** R\_ComAxis\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-141-2)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-82-3)

**[shortName](#page-143-0)** R\_ComAxis\_Steps\_Txt\_sint8

**[shortName](#page-143-0)** R\_ComAxis\_Temp\_Lin\_K\_uint16

**[shortName](#page-143-0)** R\_Curve\_Mass\_Lnr\_Kg\_uint8

**[requiredInterface](#page-141-2)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-83-2)

**[shortName](#page-143-0)** R\_Map\_Time\_Lnr\_s\_uint16

**[requiredInterface](#page-141-2)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-84-3)

**[desc](#page-128-1)** Mode to indicate a direction

**[shortName](#page-143-0)** R\_PrimData\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-143-0)** R\_ModeDirection

**[requiredInterface](#page-141-2)** [ModeDirection](#page-84-1)

**[desc](#page-128-1)** Mass in kilogram

**[desc](#page-128-1)** Curve to get mass according differnt speed steps.

**[desc](#page-128-1)** Map to get time dependent on temperature and mass.

5

81 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[desc](#page-128-1)** Shared axis for speed steps **[requiredInterface](#page-141-2)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-83-0)

**[desc](#page-128-1)** Shared axis for temperature **[requiredInterface](#page-141-2)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-83-1)

**[desc](#page-128-1)** Shared axis for mass

**[shortName](#page-143-0)** CMscB

<span id="page-80-0"></span>**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [PPortPrototype](#page-136-0)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of the [port](#page-153-2)s**

4

**[requiredInterface](#page-141-2)** [PrimData\\_Mass\\_Lnr\\_Kg\\_uint8](#page-85-2)

**[shortName](#page-143-0)** R\_PrimData\_MassCorrected\_Lnr\_Kg\_uint8

**[shortName](#page-143-0)** R\_PrimData\_Temperature\_Lin\_K\_C\_uint16

**[requiredInterface](#page-141-2)** [PrimData\\_Temperature\\_Lin\\_K\\_C\\_uint16](#page-86-0)

**[shortName](#page-143-0)** R\_PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-128-1)** Primitve data holding a time value. **[requiredInterface](#page-141-2)** [PrimData\\_Time\\_Lnr\\_s\\_uint16](#page-86-1)

**[desc](#page-128-1)** Boolean representing the data validity

**[desc](#page-128-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[shortName](#page-143-0)** R\_PrimData\_ValidState\_Txt\_noUnit\_boolean

**[requiredInterface](#page-141-2)** [PrimData\\_ValidState\\_Txt\\_noUnit\\_boolean](#page-86-2)

<span id="page-81-0"></span>**Table 3.64: ApplicationSwComponentType CMscB**

**Table 3.65: SwcInternalBehavior CMscB**

82 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[desc](#page-128-1)** Primitve data for the corrected mass in kg. **[requiredInterface](#page-141-2)** [PrimData\\_MassCorrected\\_Lnr\\_Kg\\_uint8](#page-85-3)

**[shortName](#page-143-0)** R\_PrimData\_StepsSpeed\_Txt\_sint8

**[desc](#page-128-1)** Stepwise speed indication

**[requiredInterface](#page-141-2)** PrimData\_StepsSpeed\_Txt\_sint8

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**properties of [RPortPrototype](#page-141-1)**

**[internalBehavior](#page-114-2)** [CMscB](#page-81-0)

**[shortName](#page-143-0)** CMscB

**properties of [RunnableEntity](#page-144-0)**

**properties of the [runnable](#page-161-0)s**

**Common [SwcInternalBehavior](#page-159-1) attributes**

**[shortName](#page-143-0)** CMscB\_Process

**[symbol](#page-147-2)** CMscB\_Process

**[desc](#page-128-1)** cyclic process for calculation

<span id="page-82-0"></span>**3.2.2.4 ParameterInterfaces**

**properties of the [parameter](#page-137-3)s**

**Common [ParameterInterface](#page-137-0) attributes**

<span id="page-82-2"></span>**properties of [ParameterDataPrototype](#page-137-1)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-137-0) attributes**

**properties of [ParameterDataPrototype](#page-137-1)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-137-0) attributes**

**[desc](#page-128-1)** Shared axis for mass

**[desc](#page-128-1)** Shared axis for mass

**properties of [ParameterDataPrototype](#page-137-1)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**[swAddrMethod](#page-156-2)** [CAL](#page-98-1)

**[swAddrMethod](#page-156-2)** [CAL](#page-98-1)

**properties of the [parameter](#page-137-3)s**

**[shortName](#page-143-0)** Arr1dMap\_Time\_Lnr\_s\_uint16

**[shortName](#page-143-0)** Arr1dMap\_Time\_Lnr\_s\_uint16

**[shortName](#page-143-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-143-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[type](#page-114-1)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-1)

**[swAddrMethod](#page-156-2)** [CAL](#page-98-1)

**properties of the [parameter](#page-137-3)s**

**[shortName](#page-143-0)** Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-128-1)** Array of shared axis for temperature

**[shortName](#page-143-0)** Arr1dComAxis\_Temp\_Lin\_K\_uint16 **[desc](#page-128-1)** Array of shared axis for temperature

**[type](#page-114-1)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16\\_ScNoOfWheels](#page-93-3)

**[desc](#page-128-1)** Map to get time dependent on temperature and mass.

**[desc](#page-128-1)** Map to get time dependent on temperature and mass.

**[type](#page-114-1)** [Map\\_Time\\_Lnr\\_s\\_uint16\\_ScNoOfWheels](#page-94-0)

<span id="page-82-1"></span>**Table 3.66: ParameterInterface Arr1dComAxis\_Temp\_Lin\_K\_uint16**

<span id="page-82-3"></span>**Table 3.67: ParameterInterface Arr1dMap\_Time\_Lnr\_s\_uint16**

**Table 3.68: ParameterInterface ComAxis\_Mass\_Lnr\_Kg\_uint8**

83 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [ParameterInterface](#page-137-0) attributes**

<span id="page-83-0"></span>**properties of [ParameterDataPrototype](#page-137-1)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-137-0) attributes**

**properties of [ParameterDataPrototype](#page-137-1)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-137-0) attributes**

**properties of [ParameterDataPrototype](#page-137-1)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**[swAddrMethod](#page-156-2)** [CAL](#page-98-1)

**[swAddrMethod](#page-156-2)** [CAL](#page-98-1)

**properties of the [parameter](#page-137-3)s**

**[swAddrMethod](#page-156-2)** [CAL](#page-98-1)

**properties of the [parameter](#page-137-3)s**

**properties of the [parameter](#page-137-3)s**

**[shortName](#page-143-0)** ComAxis\_Steps\_Txt\_sint8 **[desc](#page-128-1)** Shared axis for speed steps

**[shortName](#page-143-0)** ComAxis\_Steps\_Txt\_sint8 **[desc](#page-128-1)** Shared axis for speed steps **[type](#page-114-1)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-91-2)

**[shortName](#page-143-0)** ComAxis\_Temp\_Lin\_K\_uint16

**[shortName](#page-143-0)** ComAxis\_Temp\_Lin\_K\_uint16

**[desc](#page-128-1)** Shared axis for temperature **[type](#page-114-1)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-1)

**[shortName](#page-143-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-143-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[type](#page-114-1)** [Curve\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-2)

**[desc](#page-128-1)** Curve to get mass according differnt speed steps.

**[desc](#page-128-1)** Curve to get mass according differnt speed steps.

**[desc](#page-128-1)** Shared axis for temperature

<span id="page-83-1"></span>**Table 3.69: ParameterInterface ComAxis\_Steps\_Txt\_sint8**

<span id="page-83-2"></span>**Table 3.70: ParameterInterface ComAxis\_Temp\_Lin\_K\_uint16**

**Table 3.71: ParameterInterface Curve\_Mass\_Lnr\_Kg\_uint8**

84 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [ParameterInterface](#page-137-0) attributes**

<span id="page-84-3"></span>**properties of [ParameterDataPrototype](#page-137-1)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**Common [ParameterInterface](#page-137-0) attributes**

**properties of [ParameterDataPrototype](#page-137-1)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readWrite](#page-152-2)

**[swAddrMethod](#page-156-2)** [CAL](#page-98-1)

<span id="page-84-0"></span>**3.2.2.5 ModeSwitchInterfaces**

**properties of the [modeGroup](#page-136-4)s**

**Common [ModeSwitchInterface](#page-135-2) attributes [shortName](#page-143-0)** ModeDirection

**[shortName](#page-143-0)** ModeDirection

**[swCalibrationAccess](#page-135-1)** [readOnly](#page-152-0) **[type](#page-135-3)** [Direction](#page-95-2)

**[desc](#page-128-1)** Mode to indicate a direction

**[shortName](#page-143-0)** PrimCal\_Mass\_Lnr\_Kg

**[shortName](#page-143-0)** PrimCal\_Mass\_Lnr\_Kg

**[type](#page-114-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-88-0)

**[swAddrMethod](#page-156-2)** [CAL](#page-98-1)

**properties of the [parameter](#page-137-3)s**

**properties of the [parameter](#page-137-3)s**

**[shortName](#page-143-0)** Map\_Time\_Lnr\_s\_uint16

**[shortName](#page-143-0)** Map\_Time\_Lnr\_s\_uint16

**[type](#page-114-1)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-93-2)

**[desc](#page-128-1)** Map to get time dependent on temperature and mass.

**[desc](#page-128-1)** Map to get time dependent on temperature and mass.

**[desc](#page-128-1)** Primitive calibration parameter for minimum egg mass.

**[desc](#page-128-1)** Primitive calibration parameter for minimum egg mass.

<span id="page-84-2"></span>**Table 3.72: ParameterInterface Map\_Time\_Lnr\_s\_uint16**

**Table 3.73: ParameterInterface PrimCal\_Mass\_Lnr\_Kg**

<span id="page-84-1"></span>**Table 3.74: ModeSwitchInterface ModeDirection**

85 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-85-0"></span>**3.2.2.6 SenderReceiverInterfaces**

**properties of the [dataElement](#page-147-1)s**

**Common [SenderReceiverInterface](#page-147-0) attributes**

**properties of [VariableDataPrototype](#page-167-0)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [DATA](#page-99-0)

**Common [SenderReceiverInterface](#page-147-0) attributes**

**[desc](#page-128-1)** Mass in kilogram

**properties of [VariableDataPrototype](#page-167-0)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [DATA](#page-99-0)

**[desc](#page-128-1)** Mass in kilogram

**Common [SenderReceiverInterface](#page-147-0) attributes**

**properties of [VariableDataPrototype](#page-167-0)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [DATA](#page-99-0)

**properties of the [dataElement](#page-147-1)s**

**properties of the [dataElement](#page-147-1)s**

**[shortName](#page-143-0)** PrimData\_Mass\_Lnr\_Kg\_uint8

**[shortName](#page-143-0)** PrimData\_Mass\_Lnr\_Kg\_uint8

**[type](#page-114-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-88-0)

**[shortName](#page-143-0)** PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-128-1)** Primitve data for the corrected mass in kg.

**[shortName](#page-143-0)** PrimData\_MassCorrected\_Lnr\_Kg\_uint8 **[desc](#page-128-1)** Primitve data for the corrected mass in kg.

**[type](#page-114-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-88-0)

**[shortName](#page-143-0)** Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16 **[desc](#page-128-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[shortName](#page-143-0)** Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16 **[desc](#page-128-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[type](#page-114-1)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16\\_-](#page-94-1)

**Table 3.75: SenderReceiverInterface Arr1dPrimData\_Temperature\_Lin\_K\_C\_uint16**

<span id="page-85-3"></span>**Table 3.76: SenderReceiverInterface PrimData\_Mass\_Lnr\_Kg\_uint8**

**Table 3.77: SenderReceiverInterface PrimData\_MassCorrected\_Lnr\_Kg\_uint8**

86 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-85-2"></span><span id="page-85-1"></span>[ScNoOfWheels](#page-94-1)

**Common [SenderReceiverInterface](#page-147-0) attributes**

<span id="page-86-0"></span>**properties of [VariableDataPrototype](#page-167-0)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [DATA](#page-99-0)

**Common [SenderReceiverInterface](#page-147-0) attributes**

**properties of [VariableDataPrototype](#page-167-0)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [DATA](#page-99-0)

**Common [SenderReceiverInterface](#page-147-0) attributes**

**[type](#page-114-1)** [DataValidityType](#page-87-3)

**properties of [VariableDataPrototype](#page-167-0)**

**[swImplPolicy](#page-156-1)** [standard](#page-158-1) **[swCalibrationAccess](#page-156-0)** [readOnly](#page-152-0) **[swAddrMethod](#page-156-2)** [DATA](#page-99-0)

**[shortName](#page-143-0)** PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-128-1)** Primitve data holding a time value.

**[shortName](#page-143-0)** PrimData\_Time\_Lnr\_s\_uint16 **[desc](#page-128-1)** Primitve data holding a time value.

**[type](#page-114-1)** [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-89-0)

**[shortName](#page-143-0)** PrimData\_ValidState\_Txt\_noUnit\_boolean

**[shortName](#page-143-0)** PrimData\_ValidState\_Txt\_noUnit\_boolean

**[desc](#page-128-1)** Boolean representing the data validity

**[desc](#page-128-1)** Boolean representing the data validity

**properties of the [dataElement](#page-147-1)s**

**properties of the [dataElement](#page-147-1)s**

**properties of the [dataElement](#page-147-1)s**

**[shortName](#page-143-0)** PrimData\_Temperature\_Lin\_K\_C\_uint16

**[shortName](#page-143-0)** PrimData\_Temperature\_Lin\_K\_C\_uint16

**[desc](#page-128-1)** Temperature 1 in Kelvin but displayed as degree Celsius

**[desc](#page-128-1)** Temperature 1 in Kelvin but displayed as degree Celsius **[type](#page-114-1)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-87-2)

<span id="page-86-1"></span>**Table 3.78: SenderReceiverInterface PrimData\_Temperature\_Lin\_K\_C\_uint16**

<span id="page-86-2"></span>**Table 3.79: SenderReceiverInterface PrimData\_Time\_Lnr\_s\_uint16**

**Table 3.80: SenderReceiverInterface PrimData\_ValidState\_Txt\_noUnit\_boolean**

87 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[compuDenominator](#page-117-3)**

0 + 0.0078125 ∗ Internal 1

P hys =

<span id="page-87-0"></span>**3.2.2.7 ApplicationDataTypes, Category BOOLEAN**

**[desc](#page-128-1)** Boolean to represent the data validity

**[physConstrs](#page-119-2)** 0 1

- 0 0 Invalid - 1 1 Valid

**direction** [compuInternalToPhys](#page-117-1)

<span id="page-87-1"></span>**3.2.2.8 ApplicationDataTypes, Category VALUE**

**direction** [compuInternalToPhys](#page-117-1)

- - -

**Common [ApplicationDataType](#page-111-1) attributes**

**[category](#page-128-0)** VALUE **[desc](#page-128-1)** Temperature **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-128-0)** LINEAR

**[unit](#page-157-0)** [K](#page-96-2)

**Range**

**Conversion**

<span id="page-87-3"></span>**[lowerLimit](#page-139-1) [upperLimit](#page-139-2)**

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [vt](#page-116-0) [symbol](#page-118-2)**

**[shortName](#page-143-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16

**[physConstrs](#page-119-2)** 0 511.9921875

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [compuNumerator](#page-117-2) /**

**Table 3.82: ApplicationDataType K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16**

88 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Table 3.81: ApplicationDataType DataValidityType**

<span id="page-87-2"></span>**[lowerLimit](#page-139-1) [upperLimit](#page-139-2)**

**Common [ApplicationDataType](#page-111-1) attributes [shortName](#page-143-0)** DataValidityType

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-128-0)** TEXTTABLE

**[category](#page-128-0)** BOOLEAN

**[unit](#page-157-0)** [NoUnit](#page-96-1)

**Range**

**Conversion**

**[compuDenominator](#page-117-3)**

**[compuDenominator](#page-117-3)**

0 + 1 ∗ Internal 1

P hys =

0 + 0.00125 ∗ Internal 1

P hys =

**Common [ApplicationDataType](#page-111-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-128-0)** VALUE **[desc](#page-128-1)** Mass

**[category](#page-128-0)** LINEAR

**[unit](#page-157-0)** [kg](#page-96-3)

**Range**

**Range**

**Conversion**

**Conversion**

**[shortName](#page-143-0)** kg\_Lnr\_0\_0d25\_0\_C8\_uint8

**[physConstrs](#page-119-2)** 0 0.25

**direction** [compuInternalToPhys](#page-117-1)

- - -

**Common [ApplicationDataType](#page-111-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-128-0)** VALUE

**[unit](#page-157-0)** [NoUnit](#page-96-1)

**[category](#page-128-0)** LINEAR

**[shortName](#page-143-0)** NoUnit\_Lnr\_1\_4\_1\_4\_uint8

**[physConstrs](#page-119-2)** 1 4

**direction** [compuInternalToPhys](#page-117-1)

- - -

<span id="page-88-0"></span>**[lowerLimit](#page-139-1) [upperLimit](#page-139-2)**

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [compuNumerator](#page-117-2) /**

**Table 3.83: ApplicationDataType kg\_Lnr\_0\_0d25\_0\_C8\_uint8**

**[lowerLimit](#page-139-1) [upperLimit](#page-139-2)**

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [compuNumerator](#page-117-2) /**

**Table 3.84: ApplicationDataType NoUnit\_Lnr\_1\_4\_1\_4\_uint8**

89 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[compuDenominator](#page-117-3)**

**[compuDenominator](#page-117-3)**

0 + 0.125 ∗ Internal 1

P hys =

0 + 1 ∗ Internal 1

P hys =

**Common [ApplicationDataType](#page-111-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-128-0)** VALUE

**[unit](#page-157-0)** [NoUnit](#page-96-1)

**[category](#page-128-0)** LINEAR

**Range**

**Range**

**Conversion**

**Conversion**

**[shortName](#page-143-0)** NoUnit\_Lnr\_1\_65535\_1\_FFFF\_uint16

**[physConstrs](#page-119-2)** 1 65535

**[shortName](#page-143-0)** s\_Lnr\_0\_8191d875\_0\_FFFF\_uint16

**[physConstrs](#page-119-2)** 0 8191.875

**direction** [compuInternalToPhys](#page-117-1)

- - -

**Common [ApplicationDataType](#page-111-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[desc](#page-128-1)** cooking time in seconds

**direction** [compuInternalToPhys](#page-117-1)

- - -

**[category](#page-128-0)** VALUE

**[category](#page-128-0)** LINEAR

**[unit](#page-157-0)** [s](#page-97-1)

**[lowerLimit](#page-139-1) [upperLimit](#page-139-2)**

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [compuNumerator](#page-117-2) /**

**Table 3.85: ApplicationDataType NoUnit\_Lnr\_1\_65535\_1\_FFFF\_uint16**

<span id="page-89-0"></span>**[lowerLimit](#page-139-1) [upperLimit](#page-139-2)**

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [compuNumerator](#page-117-2) /**

**Table 3.86: ApplicationDataType s\_Lnr\_0\_8191d875\_0\_FFFF\_uint16**

90 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-111-1) attributes [shortName](#page-143-0)** speedSteps

**[desc](#page-128-1)** Possible speed steps **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[physConstrs](#page-119-2)** -1 2

- -1 -1 Stop

**[physConstrs](#page-119-2)** 0 3

- 0 0 FrontLeft - 1 1 FrontRight - 2 2 RearLeft - 3 3 RearRight

**direction** [compuInternalToPhys](#page-117-1)

- 0 0 LightSpeed

- 1 1 RidiculousSpeed - 2 2 LudicrousSpeed

**direction** [compuInternalToPhys](#page-117-1)

<span id="page-90-0"></span>**[lowerLimit](#page-139-1) [upperLimit](#page-139-2)**

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [vt](#page-116-0) [symbol](#page-118-2)**

**Table 3.87: ApplicationDataType speedSteps**

**[lowerLimit](#page-139-1) [upperLimit](#page-139-2)**

**[desc](#page-128-1) [lowerLimit](#page-118-0) [upperLimit](#page-118-1) [vt](#page-116-0) [symbol](#page-118-2)**

**Table 3.88: ApplicationDataType TxWheelNames**

91 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[category](#page-128-0)** VALUE

**[unit](#page-157-0)** [NoUnit](#page-96-1)

**[category](#page-128-0)** TEXTTABLE

**Common [ApplicationDataType](#page-111-1) attributes [shortName](#page-143-0)** TxWheelNames

**[desc](#page-128-1)** Wheel names **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-128-0)** TEXTTABLE

**[category](#page-128-0)** VALUE

**[unit](#page-157-0)** [NoUnit](#page-96-1)

**Range**

**Range**

**Conversion**

**Conversion**

<span id="page-91-0"></span>**3.2.2.9 ApplicationDataTypes, Category COM\_AXIS**

<span id="page-91-1"></span>**[shortName](#page-143-0)** ComAxis\_Temp\_Lin\_K\_uint16

**properties of [SwAxisIndividual](#page-150-2) ([swCalprmAxis](#page-153-4) and [swCalprmAxisTypeProps](#page-152-4))**

**[inputVariableType](#page-150-0)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-87-2)

**properties of [SwAxisIndividual](#page-150-2) ([swCalprmAxis](#page-153-4) and [swCalprmAxisTypeProps](#page-152-4))**

**Table 3.90: ApplicationDataType ComAxis\_Steps\_Txt\_sint8**

92 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-91-2"></span>**Table 3.89: ApplicationDataType ComAxis\_Temp\_Lin\_K\_uint16**

**Common [ApplicationDataType](#page-111-1) attributes**

**[category](#page-128-0)** COM\_AXIS **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-2)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-156-3))**

**[category](#page-152-6)** COM\_AXIS

**Common [ApplicationDataType](#page-111-1) attributes**

**[category](#page-128-0)** COM\_AXIS **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-2)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-156-3))**

**[category](#page-152-6)** COM\_AXIS **[inputVariableType](#page-150-0)** [speedSteps](#page-90-0)

**[swAxisIndex](#page-152-3)** 1

**[swMaxAxisPoints](#page-151-2)** 4 **[swMinAxisPoints](#page-151-3)** 4

**[shortName](#page-143-0)** ComAxis\_Steps\_Txt\_sint8

**[swAxisIndex](#page-152-3)** 1

**[swMaxAxisPoints](#page-151-2)** 6 **[swMinAxisPoints](#page-151-3)** 6

**Common [ApplicationDataType](#page-111-1) attributes**

**[category](#page-128-0)** COM\_AXIS **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-2)** RL20\_ME\_Axis **properties of the axes ([swCalprmAxisSet](#page-156-3))**

**[category](#page-152-6)** COM\_AXIS

**[swAxisIndex](#page-152-3)** 1

**[swMaxAxisPoints](#page-151-2)** 4 **[swMinAxisPoints](#page-151-3)** 4

<span id="page-92-1"></span>**[shortName](#page-143-0)** ComAxis\_Mass\_Lnr\_Kg\_uint8

**[inputVariableType](#page-150-0)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-88-0)

<span id="page-92-0"></span>**3.2.2.10 ApplicationDataTypes, Category CURVE**

**[shortName](#page-143-0)** Curve\_Mass\_Lnr\_Kg\_uint8

**[valueAxisDataType](#page-157-1)** [kg\\_Lnr\\_0\\_0d25\\_0\\_C8\\_uint8](#page-88-0)

**[sharedAxisType](#page-149-5)** [ComAxis\\_Steps\\_Txt\\_sint8](#page-91-2)

**properties of [SwAxisGrouped](#page-149-6) ([swCalprmAxis](#page-153-4) and [swCalprmAxisTypeProps](#page-152-4))**

**Table 3.92: ApplicationDataType Curve\_Mass\_Lnr\_Kg\_uint8**

93 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-111-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-2)** RL20\_ME\_1DimMap

**properties of the axes ([swCalprmAxisSet](#page-156-3))**

**[category](#page-152-6)** COM\_AXIS

**[category](#page-128-0)** CURVE

**[swAxisIndex](#page-152-3)** 1

**properties of [SwAxisIndividual](#page-150-2) ([swCalprmAxis](#page-153-4) and [swCalprmAxisTypeProps](#page-152-4))**

<span id="page-92-2"></span>**Table 3.91: ApplicationDataType ComAxis\_Mass\_Lnr\_Kg\_uint8**

<span id="page-93-0"></span>**3.2.2.11 ApplicationDataTypes, Category MAP**

<span id="page-93-2"></span>**[shortName](#page-143-0)** Map\_Time\_Lnr\_s\_uint16

**[valueAxisDataType](#page-157-1)** [s\\_Lnr\\_0\\_8191d875\\_0\\_FFFF\\_uint16](#page-89-0)

**[sharedAxisType](#page-149-5)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-1)

**[sharedAxisType](#page-149-5)** [ComAxis\\_Mass\\_Lnr\\_Kg\\_uint8](#page-92-1)

**properties of [SwAxisGrouped](#page-149-6) ([swCalprmAxis](#page-153-4) and [swCalprmAxisTypeProps](#page-152-4))**

**properties of [SwAxisGrouped](#page-149-6) ([swCalprmAxis](#page-153-4) and [swCalprmAxisTypeProps](#page-152-4))**

**[shortName](#page-143-0)** ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels

**[shortName](#page-143-0)** ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels

**[type](#page-111-3)** [ComAxis\\_Temp\\_Lin\\_K\\_uint16](#page-91-1)

<span id="page-93-3"></span>**Table 3.93: ApplicationDataType Map\_Time\_Lnr\_s\_uint16**

**Table 3.94: ApplicationArrayDataType ComAxis\_Temp\_Lin\_K\_uint16\_ScNoOfWheels**

94 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [ApplicationDataType](#page-111-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1) **[swRecordLayout](#page-157-2)** RL20\_ME\_2DimMap

**properties of the axes ([swCalprmAxisSet](#page-156-3))**

**[category](#page-152-6)** COM\_AXIS

**[category](#page-152-6)** COM\_AXIS

<span id="page-93-1"></span>**3.2.2.12 ApplicationArrayDataTypes**

**[category](#page-128-0)** ARRAY

**properties of the [element](#page-110-2)s**

**[maxNumberOfElements](#page-111-4)**

**Common [ApplicationArrayDataType](#page-110-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**properties of [ApplicationArrayElement](#page-110-3)**

**[category](#page-128-0)** COM\_AXIS

**[arraySizeSemantics](#page-110-4)** [fixedSize](#page-113-2)

**[category](#page-128-0)** MAP

**[swAxisIndex](#page-152-3)** 1

**[swAxisIndex](#page-152-3)** 2

<span id="page-94-1"></span>**Common [ApplicationArrayDataType](#page-110-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**properties of [ApplicationArrayElement](#page-110-3)**

**[category](#page-128-0)** ARRAY

**[category](#page-128-0)** VALUE

**[category](#page-128-0)** ARRAY

**[category](#page-128-0)** MAP

**properties of the [element](#page-110-2)s**

**[maxNumberOfElements](#page-111-4)**

**[arraySizeSemantics](#page-110-4)** [fixedSize](#page-113-2)

**Common [ApplicationArrayDataType](#page-110-1) attributes**

**[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**properties of [ApplicationArrayElement](#page-110-3)**

**[arraySizeSemantics](#page-110-4)** [fixedSize](#page-113-2)

**[type](#page-111-3)** [Map\\_Time\\_Lnr\\_s\\_uint16](#page-93-2)

**properties of the [element](#page-110-2)s**

**[maxNumberOfElements](#page-111-4)**

**uint16\_ScNoOfWheels**

**[shortName](#page-143-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels

**[shortName](#page-143-0)** K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_uint16\_ScNoOfWheels

**Table 3.95: ApplicationArrayDataType K\_Celsius\_Lnr\_0\_511d9921875\_0\_FFFF\_**

**Table 3.96: ApplicationArrayDataType Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels**

95 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**[type](#page-111-3)** [K\\_Celsius\\_Lnr\\_0\\_511d9921875\\_0\\_FFFF\\_uint16](#page-87-2)

<span id="page-94-0"></span>**[shortName](#page-143-0)** Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels

**[shortName](#page-143-0)** Map\_Time\_Lnr\_s\_uint16\_ScNoOfWheels

<span id="page-95-0"></span>**3.2.2.13 ApplicationRecordDataTypes**

**[category](#page-128-0)** STRUCTURE **[swCalibrationAccess](#page-156-0)** [notAccessible](#page-152-1)

**[category](#page-128-0)** VALUE

<span id="page-95-1"></span>**3.2.2.14 ModeDeclarationGroups**

**[initialMode](#page-135-4)** [Halt](#page-95-3) **properties of the [modeDeclaration](#page-135-5)s properties of [ModeDeclaration](#page-134-2) [shortName](#page-143-0)** Backward

**[value](#page-134-3)** 2 **properties of [ModeDeclaration](#page-134-2) [shortName](#page-143-0)** Forward

**[value](#page-134-3)** 1 **properties of [ModeDeclaration](#page-134-2) [shortName](#page-143-0)** Halt **[desc](#page-128-1)** Standstill

**[value](#page-134-3)** 0

**Common [ModeDeclarationGroup](#page-134-1) attributes [shortName](#page-143-0)** Direction

**[category](#page-128-0)** EXPLICIT\_ORDER

**[desc](#page-128-1)** Backward direction

**[desc](#page-128-1)** Forward direction

**[type](#page-111-3)** [speedSteps](#page-90-0)

**properties of [ApplicationRecordElement](#page-112-3)**

**[shortName](#page-143-0)** PrimData\_StepsSpeed\_Txt\_sint8

<span id="page-95-2"></span>**Table 3.97: ApplicationRecordDataType CMscC\_nvm\_NvBlockATyp**

<span id="page-95-3"></span>**Table 3.98: ModeDeclarationGroup Direction**

96 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**properties of the [element](#page-112-2)s**

**Common [ApplicationRecordDataType](#page-112-1) attributes [shortName](#page-143-0)** CMscC\_nvm\_NvBlockATyp

<span id="page-96-0"></span>**3.2.2.15 Units**

**Common [Unit](#page-165-0) attributes**

**Common [Unit](#page-165-0) attributes [shortName](#page-143-0)** K

**Common [Unit](#page-165-0) attributes [shortName](#page-143-0)** kg **[desc](#page-128-1)** Mass **[displayName](#page-165-1)** kg **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0 **[physicalDimension](#page-165-4)** [PD\\_kg](#page-97-3)

**Common [Unit](#page-165-0) attributes**

**[shortName](#page-143-0)** NoUnit **[desc](#page-128-1)** No Unit **[displayName](#page-165-1) [offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0

**[physicalDimension](#page-165-4)** [PD\\_NoUnit](#page-98-2)

**[shortName](#page-143-0)** Celsius

**[displayName](#page-165-1)** ◦C **[offsetSiToUnit](#page-165-2)** -273.15 **[factorSiToUnit](#page-165-3)** 1.0 **[physicalDimension](#page-165-4)** [PD\\_K](#page-97-2)

**[desc](#page-128-1)** Degrees Celsius

**[desc](#page-128-1)** Temperature

**[displayName](#page-165-1)** K **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0 **[physicalDimension](#page-165-4)** [PD\\_K](#page-97-2)

<span id="page-96-2"></span>**Table 3.99: Unit Celsius**

<span id="page-96-3"></span>**Table 3.100: Unit K**

<span id="page-96-1"></span>**Table 3.101: Unit kg**

**Table 3.102: Unit NoUnit**

97 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-97-2"></span><span id="page-97-1"></span>**Table 3.103: Unit s**

<span id="page-97-3"></span>**Table 3.104: PhysicalDimension PD\_K**

**Table 3.105: PhysicalDimension PD\_kg**

98 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Common [Unit](#page-165-0) attributes [shortName](#page-143-0)** s **[desc](#page-128-1)** Time **[displayName](#page-165-1)** s **[offsetSiToUnit](#page-165-2)** 0.0 **[factorSiToUnit](#page-165-3)** 1.0 **[physicalDimension](#page-165-4)** [PD\\_s](#page-98-3)

<span id="page-97-0"></span>**3.2.2.16 PhysicalDimensions**

**[shortName](#page-143-0)** PD\_K **[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 0 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 1 **[timeExp](#page-140-6)** 0

**Common [PhysicalDimension](#page-139-0) attributes**

**Common [PhysicalDimension](#page-139-0) attributes**

**[shortName](#page-143-0)** PD\_kg **[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 1 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 0 **[timeExp](#page-140-6)** 0

**Common [PhysicalDimension](#page-139-0) attributes [shortName](#page-143-0)** PD\_NoUnit

**Common [PhysicalDimension](#page-139-0) attributes**

**[shortName](#page-143-0)** PD\_s **[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 0 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 0 **[timeExp](#page-140-6)** 1

<span id="page-98-0"></span>**3.2.2.17 SwAddrMethods**

**[memoryAllocation-](#page-149-2)**

**[sectionInitializa](#page-149-3)[tionPolicy](#page-149-3)** -

**[desc](#page-128-1)**

**Common [SwAddrMethod](#page-149-0) attributes [shortName](#page-143-0)** CAL

**[sectionType](#page-149-1)** [calprm](#page-134-4)

**[option](#page-149-4)** safetyQM

**[KeywordPolicy](#page-149-2)** [addrMethodShortNameAndAlignment](#page-133-1)

<span id="page-98-3"></span>**Table 3.106: PhysicalDimension PD\_NoUnit**

**Table 3.107: PhysicalDimension PD\_s**

**Table 3.108: SwAddrMethod CAL**

99 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-98-1"></span>Calibratable constants; safety level QM. Constants will be located in different memory sections depending on the alignment of the constant.

<span id="page-98-2"></span>**[currentExp](#page-140-0)** 0 **[lengthExp](#page-140-1)** 0 **[luminousIntensity-](#page-140-2)[Exp](#page-140-2)** <sup>0</sup> **[massExp](#page-140-3)** 0 **[molarAmountExp](#page-140-4)** 0 **[temperatureExp](#page-140-5)** 0 **[timeExp](#page-140-6)** 0

**Common [SwAddrMethod](#page-149-0) attributes [shortName](#page-143-0)** CODE\_10MS

**[sectionType](#page-149-1)** [code](#page-134-5)

**[option](#page-149-4)** safetyQM

**Common [SwAddrMethod](#page-149-0) attributes [shortName](#page-143-0)** CONST\_SLOW

**[sectionType](#page-149-1)** [const](#page-134-6)

**[option](#page-149-4)** safetyQM

**Common [SwAddrMethod](#page-149-0) attributes [shortName](#page-143-0)** DATA

**[sectionType](#page-149-1)** [var](#page-134-0)

**[tionPolicy](#page-149-3)** INIT

**[option](#page-149-4)** safetyQM

**[memoryAllocation-](#page-149-2)**

**[sectionInitializa-](#page-149-3)**

**[memoryAllocation-](#page-149-2)**

**[sectionInitializa](#page-149-3)[tionPolicy](#page-149-3)** -

**[desc](#page-128-1)**

**[KeywordPolicy](#page-149-2)** [addrMethodShortName](#page-133-0)

QM.

**[KeywordPolicy](#page-149-2)** [addrMethodShortNameAndAlignment](#page-133-1)

**[KeywordPolicy](#page-149-2)** [addrMethodShortName](#page-133-0)

**[memoryAllocation-](#page-149-2)**

**[sectionInitializa](#page-149-3)[tionPolicy](#page-149-3)** -

**[desc](#page-128-1)** Code of ECU-functions called every 10 ms; safety level QM.

**Table 3.109: SwAddrMethod CODE\_10MS**

**[desc](#page-128-1)** Non calibratable constants of ECU-functions called seldom; safety level

**Table 3.110: SwAddrMethod CONST\_SLOW**

**Table 3.111: SwAddrMethod DATA**

100 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-99-0"></span>Variables of ECU-functions; safety level QM. Variables will be located in different memory sections depending on the alignment of the variable.

**Common [SwAddrMethod](#page-149-0) attributes [shortName](#page-143-0)** DATA\_NVDAT

**[sectionType](#page-149-1)** [var](#page-134-0)

**[tionPolicy](#page-149-3)** NO-INIT

**[option](#page-149-4)** nvData, safetyQM

**[KeywordPolicy](#page-149-2)** [addrMethodShortName](#page-133-0)

**[memoryAllocation-](#page-149-2)**

**[sectionInitializa-](#page-149-3)**

**[desc](#page-128-1)** Variables stored in non-volatile memory; safety level QM.

**Table 3.112: SwAddrMethod DATA\_NVDAT**

101 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-101-0"></span>**4 Structured Requirements**

• provide additional information for configuration

<span id="page-101-1"></span>**4.1 Additional information (M1 parameter)**

targeting to solve this by using the [StructuredReq](#page-147-3).

• provide specification items as requirements

• provide diagnostical requirements

in figure [4.1](#page-101-2) as importable parameters.

• provide decomposition of requirements

this:

Structured Requirements are available at different sections in the meta model. There exists a clear definition of the elements of [StructuredReq](#page-147-3). Based on these elements a variety of possible use cases can be applied. The following show cases shall illustrate

An OEMs e.g. can specify additional unmapped Ecu Configuration information using Structured Requirements. They are serialized using standardized ARXML. This would ensure a consistent processing of these data by a suitable tooling solution on supplier side. In addition, further validation can be applied to data and lead to a high quality of the exchanged information. No new and additional elements have to be introduced in

The System Template [\[6\]](#page-4-5) defines upstream mappings for a variety of M1 parameters. They are transported by the System Extract or Diagnostic Extract and presented

The show case that an OEM needs to specify a value for not importable M1 parameters (no full mapping specified in AUTOSAR templates) to determine a dedicated behavior, e.g. CanDevErrorDetect which can be enabled by true or disabled by false is illustrated in figure [4.1](#page-101-2) as processable parameters. A tool based processing of these information can increase efficiency and minimize error-proneness. This show case is

<span id="page-101-2"></span>**Figure 4.1: Types of Parameters**

102 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

the meta model because [StructuredReq](#page-147-3) still provides all needed entities.

The figure [4.1](#page-101-2) shows further type of parameters; calculated and adjusted parameters;

**<L-1 L=**"EN"**>**Switches the development error detection and

notification on or off. true: detection and notification is enabled. false: detection and notification is disabled.**</L-1>**

In listing [4.1](#page-102-0) the [StructuredReq](#page-147-3) for CanDevErrorDetect is illustrated.

which exist but are not in the scope of show case.

**<L-4 L=**"EN"**>**CanDevErrorDetect**</L-4>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

<span id="page-102-0"></span>**<STRUCTURED-REQ SI=**"UNMAPPED\_ECUC"**> <SHORT-NAME>**CAN\_00001**</SHORT-NAME>**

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

**<P>**

**</P> <P>**

**</P> </ITEM> </LIST> </DESCRIPTION> <RATIONALE> <P>**

**</P>**

**<DATE>**2018-03-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

**<IMPORTANCE>**High**</IMPORTANCE>**

**<ITEM SI=**"Guideline"**>**

**<ITEM SI=**"ARVersion"**>**

**<ITEM SI=**"ValueRange"**>**

**<ITEM SI=**"SupplierSetting"**>**

**<L-1 L=**"FOR-ALL"**>**FALSE**</L-1>**

**<L-1 L=**"FOR-ALL"**>**4.2.2**</L-1>**

**<L-1 L=**"FOR-ALL"**>**4.3.0**</L-1>**

**<L-1 L=**"FOR-ALL"**>**4.4.0**</L-1>**

**<L-1 L=**"FOR-ALL"**>**TRUE**</L-1>**

**<L-1 L=**"FOR-ALL"**>**FALSE**</L-1>**

**<L-1 L=**"EN"**>**The feature development error detection shall be

103 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

will be no side effects from this code.**</L-1>**

disabled for production code else it has to be ensured that there

**<TYPE>**valid**</TYPE>**

**</RATIONALE> <USE-CASE> <P>**

<span id="page-103-0"></span>**<ITEM SI=**"ValueRange"**>**

**<L-1 L=**"FOR-ALL"**>**

**REF></XREF></L-1>**

**</P> </USE-CASE> </STRUCTURED-REQ>**

**<P>**

**</P> </ITEM>**

<span id="page-103-1"></span>**<DATA-CONSTR>**

**</DATA-CONSTR>**

*Description*

**<DATA-CONSTR-RULES> <DATA-CONSTR-RULE> <PHYS-CONSTRS>**

**</PHYS-CONSTRS> </DATA-CONSTR-RULE> </DATA-CONSTR-RULES>**

**<L-1 L=**"EN"**>**preconfigured/default**</L-1>**

where the ValueRange is speccified using a [DataConstr](#page-119-1).

The corresponding [DataConstr](#page-119-1) is shown in the listing [4.3.](#page-103-1)

**<LOWER-LIMIT>**TRUE**</LOWER-LIMIT> <UPPER-LIMIT>**FALSE**</UPPER-LIMIT>**

The same data can also be rendered in the table [4.1.](#page-0-0)

Switches the development error detection and notification on or off. true: detection and notification is enabled. false: detection and notification is disabled.

**<SHORT-NAME>**Range\_Boolean**</SHORT-NAME>**

**<XREF><REFERRABLE-REF DEST=**"DATA-CONSTR"**>**/OEM/

**Listing 4.1: Example 1 for [StructuredReq](#page-147-3)**

For illustrative reasons the following listing [4.2](#page-103-0) only contains a subset of the example

**Listing 4.2: Example 2 for ValueRange in [StructuredReq](#page-147-3)**

**Listing 4.3: Example 2 for [DataConstr](#page-119-1)**

**Table 4.1: [StructuredReq](#page-147-3) of CanDevErrorDetect**

104 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Rational* The feature development error detection

effects from this code.

shall be disabled for production code else it has to be ensured that there will be no side

*ReqID* CAN\_00001 CanDevErrorDetect *Setting* FALSE *Use Case* preconfigured/default 4.2.2, 4.3.0, 4.4.0 *Range* FALSE, TRUE

ImplementationDataTypes/DataConstrs/Range\_Boolean**</REFERRABLE-**

<span id="page-104-0"></span>**4.2 Specification items as requirements**

**<SHORT-NAME>**RS\_SYST\_00020**</SHORT-NAME>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

**<ISSUED-BY>**WP Methodology&Templates**</ISSUED-BY>**

<span id="page-104-1"></span>**<STRUCTURED-REQ>**

**<LONG-NAME>**

**</LONG-NAME>**

**<TRACE-REFS>**

**</TRACE-REFS>**

**<DESCRIPTION>**

**</DESCRIPTION> <RATIONALE> <P>**

**<P>**

**</P>**

**</P> </RATIONALE> <USE-CASE> <P>**

**</P> </USE-CASE> <CONFLICTS> <P>**

**</P> </CONFLICTS>**

**<P>**

**</P>**

**<REMARK> <P>**

**</P>**

**<SUPPORTING-MATERIAL>**

**</SUPPORTING-MATERIAL>**

**<L-1 L=**"EN"**>**--**</L-1>**

**<L-1 L=**"EN"**>**--**</L-1>**

**<DATE>**2004-10-29**</DATE>**

**<IMPORTANCE>**medium**</IMPORTANCE>**

physical line.**</L-1>**

some specific signals.**</L-1>**

**<L-1 L=**"EN"**>**None identified.**</L-1>**

**<TYPE>**valid**</TYPE>**

AUTOSAR uses [StructuredReq](#page-147-3) within AUTOSAR RS documents [TPS\_STDT\_- 00060]. They are automatically generated based on the specification generation process. Theses specification items use the attributes of [StructuredReq](#page-147-3) including [Traceable](#page-164-3), to realize the up tracing. A dedicated example is illustrated in listing [4.4.](#page-104-1)

**<L-4 L=**"EN"**>**Exclusion of signals from a specific physical line**</L-4>**

**<TRACE-REF BASE=**"ArTrace" **DEST=**"TRACEABLE"**>**RS\_Main\_00150**</TRACE-REF> <TRACE-REF BASE=**"ArTrace" **DEST=**"TRACEABLE"**>**RS\_Main\_00030**</TRACE-REF>**

**<L-1 L=**"EN"**>**The System Constraint Description shall be able to describe that signals have not to be mapped to a specific

**<L-1 L=**"EN"**>**Some physical lines can result unsuitable (too slow, unsafe communication protocol, etc.) for the transmission of

**<L-1 L=**"EN"**>**Most of power train signals cannot be mapped to a low speed CAN bus, due to their timing requirements.**</L-1>**

105 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Listing 4.4: Example for [StructuredReq](#page-147-3) in RS AUTOSAR Specification**

The [Traceable](#page-164-3) is realized by the tags <TRACE-REF>s in inside <TRACE-REFS>. In

**Figure 4.2: Spec item represented by [StructuredReq](#page-147-3)**

Using [StructuredReq](#page-147-3) a complete requirements description and tracing is available.

In this context the [StructuredReq](#page-147-3) is embedded in [DiagnosticAccessPermis-](#page-120-2)

**<L-1 L=**"EN"**>**This is a textual description of a pre-condition**</L-1**

**<L-1 L=**"EN"**>**This is a textual description of a run-condition**</L-1**

106 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

[sion](#page-120-2). Mainly the description of the two conditions are shown here.

**<CATEGORY>**DIAG\_ACCESS\_PERM\_PRE\_COND**</CATEGORY>**

**<CATEGORY>**DIAG\_ACCESS\_PERM\_RUN\_COND**</CATEGORY>**

**<SHORT-NAME>**exampleAccessPermission**</SHORT-NAME>**

**<SHORT-NAME>**precondition**</SHORT-NAME>**

**<SHORT-NAME>**runcondition**</SHORT-NAME>**

the specification the up traces appear as links below the table.

<span id="page-105-0"></span>**4.3 Diagnostic requirements**

**<DIAGNOSTIC-ACCESS-PERMISSION>**

**<INTRODUCTION>**

**<P>**

**</P>**

**<P>**

**<STRUCTURED-REQ>**

**<DESCRIPTION>**

**>**

**</DESCRIPTION> </STRUCTURED-REQ> <STRUCTURED-REQ>**

**<DESCRIPTION>**

**>**

**</REMARK> </STRUCTURED-REQ>**

**</P>**

**</INTRODUCTION>**

**</DESCRIPTION> </STRUCTURED-REQ>**

**<DIAGNOSTIC-SESSION-REFS>**

**</DIAGNOSTIC-SESSION-REFS> <SECURITY-LEVEL-REFS>**

**</SECURITY-LEVEL-REFS> </DIAGNOSTIC-ACCESS-PERMISSION>**

**[DiagnosticAccessPermission](#page-120-2)**

use <TRACE-REF> again. **<STRUCTURED-REQ>**

**<SHORT-NAME>**A**</SHORT-NAME>**

**<IMPORTANCE>**High**</IMPORTANCE>**

**<DATE>**2019-07-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

**<TYPE>**valid**</TYPE>**

**</STRUCTURED-REQ> <STRUCTURED-REQ>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

<span id="page-106-0"></span>**4.4 Decomposition of requirements**

**<DIAGNOSTIC-SESSION-REF DEST=**"DIAGNOSTIC-SESSION"**>**/AUTOSAR/UseCase\_230/

**<SECURITY-LEVEL-REF DEST=**"DIAGNOSTIC-SECURITY-LEVEL"**>**/AUTOSAR/ UseCase\_230/ExampleSecurityLevel**</SECURITY-LEVEL-REF>**

The [StructuredReq](#page-147-3) can also be used for decomposition of requirements.

**Listing 4.5: Example for the definition of pre- and run-conditions for**

<span id="page-106-1"></span>**Figure 4.3: Decomposition of [StructuredReq](#page-147-3)**

In figure [4.3](#page-106-1) the StructuredReqB has an upstream requirement to StructuredReqA realized by [Traceable](#page-164-3) using <TRACE-REF>. The StructuredReqB itself is decomposed by StructuredReqB1 and StructuredReqB2. This is realized by the attribute dependencies of [StructuredReq](#page-147-3). It contains two <TRACE>s which in turn

107 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

ExampleSession**</DIAGNOSTIC-SESSION-REF>**

**<SHORT-NAME>**B**</SHORT-NAME>**

/A**</TRACE-REF>**

**<IMPORTANCE>**High**</IMPORTANCE>**

**<DATE>**2019-07-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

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

**<SHORT-NAME>**B2**</SHORT-NAME>**

**<IMPORTANCE>**High**</IMPORTANCE>**

**<DATE>**2019-07-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

**<DATE>**2019-07-19**</DATE> <ISSUED-BY>**OEM**</ISSUED-BY>**

**<TYPE>**valid**</TYPE>**

**<TYPE>**valid**</TYPE>**

**</STRUCTURED-REQ> <STRUCTURED-REQ>**

**</STRUCTURED-REQ>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

**</TRACE> <TRACE>**

**</TRACE> </DEPENDENCIES> </STRUCTURED-REQ> <STRUCTURED-REQ>**

**<TRACE-REFS>**

**</TRACE-REFS>**

**<DEPENDENCIES> <TRACE>**

**<CATEGORY>**REQUIREMENT\_ITEM**</CATEGORY>**

**<SHORT-NAME>**DECOMPB1**</SHORT-NAME>**

**<CATEGORY>**DECOMPOSITION**</CATEGORY>**

**<SHORT-NAME>**DECOMPB2**</SHORT-NAME>**

**<CATEGORY>**DECOMPOSITION**</CATEGORY>**

**<L-4 L=**"EN"**>**Decomposition element 1**</L-4>**

DecompositionExample/B1**</TRACE-REF>**

**<L-4 L=**"EN"**>**Decomposition element 2**</L-4>**

DecompositionExample/B2**</TRACE-REF>**

**<TRACE-REF BASE=**"ArTrace" **DEST=**"STRUCTURED-REQ"**>**

**<TRACE-REF BASE=**"ArTrace" **DEST=**"STRUCTURED-REQ"**>**

**Listing 4.6: Example for decomposition of [StructuredReq](#page-147-3)**

108 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**<TRACE-REF BASE=**"ArTrace" **DEST=**"STRUCTURED-REQ"**>**DecompositionExample

<span id="page-108-0"></span>**A Mentioned Class Tables**

<span id="page-108-2"></span>packages of course).

*Class ARElement* (abstract)

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Class* **ARPackage**

*[Referrable](#page-143-2)*

*Aggregated by* [ARPackage](#page-108-1)[.arPackage,](#page-109-2) AUTOSAR.arPackage *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

Set, [Unit,](#page-165-0) [UnitGroup,](#page-166-1) *UploadablePackageElement*, ViewMapSet

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::ARPackage

to partially describe the contents of a package. This is an extended version of MSR's SW-SYSTEM.

<span id="page-108-1"></span>**Table A.1: ARElement**

*Note* AUTOSAR package, allowing to create top level packages to structure the contained ARElements.

*Base ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*,

5

109 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

ARPackages are open sets. This means that in a file based description system multiple files can be used

*Note* An element that can be defined stand-alone, i.e. without being part of another element (except for

*Base ARObject*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2) Subclasses* AclObjectSet, AclOperation, AclPermission, AclRole, [AliasNameSet,](#page-109-0) ApplicabilityInfoSet, Application

> Partition, *AutosarDataType*, *BaseType*, BlueprintMappingSet, BswEntryRelationshipSet, BswModule Description, BswModuleEntry, BuildActionManifest, CalibrationParameterValueSet, ClientIdDefinitionSet, ClientServerInterfaceToBswModuleEntryBlueprintMapping, Collection, [CompuMethod,](#page-117-0) Consistency NeedsBlueprintSet, ConstantSpecification, ConstantSpecificationMappingSet, CpSoftwareCluster, Cp SoftwareClusterBinaryManifestDescriptor, CpSoftwareClusterMappingSet, CpSoftwareClusterResource Pool, CryptoEllipticCurveProps, CryptoServiceCertificate, CryptoServiceKey, CryptoServicePrimitive, CryptoServiceQueue, CryptoSignatureScheme, [DataConstr,](#page-119-1) DataExchangePoint, DataTransformation Set, [DataTypeMappingSet,](#page-120-0) DdsCpConfig, *DiagnosticCommonElement*, DiagnosticConnection, DiagnosticContributionSet, DltContext, DltEcu, Documentation, E2EProfileCompatibilityProps, Ecuc DefinitionCollection, EcucDestinationUriDefSet, [EcucModuleConfigurationValues,](#page-123-0) EcucModuleDef, [Ecuc](#page-124-0) [ValueCollection,](#page-124-0) EndToEndProtectionSet, EthIpProps, EthTcpIpIcmpProps, EthTcpIpProps, Evaluated VariantSet, FMFeature, FMFeatureMap, FMFeatureModel, FMFeatureSelectionSet, FirewallRule, [Flat](#page-126-0) [Map,](#page-126-0) GeneralPurposeConnection, HwCategory, HwElement, HwType, *IEEE1722TpConnection*, IPSec ConfigProps, IPv6ExtHeaderFilterSet, *IdsCommonElement*, IdsDesign, *Implementation*, ImpositionTime DefinitionGroup, InterpolationRoutineMappingSet, J1939ControllerApplication, KeywordSet, LifeCycle InfoSet, LifeCycleStateDefinitionGroup, LogAndTraceMessageCollectionSet, MacSecGlobalKayProps, MacSecParticipantSet, McFunction, McGroup, [ModeDeclarationGroup,](#page-134-1) ModeDeclarationMappingSet, Os TaskProxy, [PhysicalDimension,](#page-139-0) PhysicalDimensionMappingSet, *[PortInterface](#page-140-7)*, PortInterfaceMappingSet, PortPrototypeBlueprint, PostBuildVariantCriterion, PostBuildVariantCriterionValueSet, PredefinedVariant, RapidPrototypingScenario, SdgDef, *SecureComProps*, SignalServiceTranslationPropsSet, SomeipSd ClientEventGroupTimingConfig, SomeipSdClientServiceInstanceConfig, SomeipSdServerEventGroup TimingConfig, SomeipSdServerServiceInstanceConfig, [SwAddrMethod,](#page-149-0) SwAxisType, SwComponent MappingConstraints, *[SwComponentType](#page-153-0)*, SwRecordLayout, SwSystemconst, SwSystemconstantValue Set, SwcBswMapping, [System,](#page-162-0) SystemSignal, SystemSignalGroup, TDCpSoftwareClusterMappingSet, TcpOptionFilterSet, *TimingExtension*, TlsConnectionGroup, TlvDataIdDefinitionSet, TransformationProps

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

<span id="page-109-0"></span>**Table A.2: ARPackage**

*Note* This meta-class represents a set of AliasNames. The AliasNameSet can for example be an input to the

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

<span id="page-109-3"></span>**Table A.3: AliasNameSet**

aliasName AliasNameAssignment \* aggr AliasNames contained in the AliasNameSet.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::AnyInstanceRef

instance ref. Refer to the superclass notes for more details.

*Note* Describes a reference to any instance in an AUTOSAR model. This is the most generic form of an

5

110 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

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

<span id="page-109-2"></span>arPackage [ARPackage](#page-108-1) \* aggr This represents a sub package within an ARPackage,

<span id="page-109-1"></span>element PackageableElement \* aggr Elements that are part of this package

*Class* **ARPackage**

*Class* **AliasNameSet**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Class* **AnyInstanceRef**

*Base ARObject*, *AtpInstanceRef*

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=AliasNameSets

*Referrable*, *PackageableElement*, *[Referrable](#page-143-2)*

A2L-Generator.

4

InstanceReferenceValue.value, Collection.collectedInstance, Collection.sourceInstance, Documentation Context.feature, EcucInstanceReferenceValue.value, [FlatInstanceDescriptor](#page-125-0)[.ecuExtractReference,](#page-125-1) [Flat](#page-125-0) [InstanceDescriptor](#page-125-0)[.upstreamReference,](#page-126-1) RptContainer.byPassPoint, RptHook.rptArHook, SecurityEvent ReportInstanceValue.object, ViewMap.firstElementInstance, ViewMap.secondElementInstance

AtpFeature \* ref This is one step in the navigation path specified by the instance ref.

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

String 0..1 attr Specifies the profile which the array will follow if it is a

<span id="page-110-3"></span>**Table A.5: ApplicationArrayDataType**

*Base ARObject*, *[ApplicationCompositeElementDataPrototype](#page-111-2)*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-119-0)*,

5

111 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

variable size array.

an interpolation routine.

0..1 attr The way how the size of the array is handled.

size shall be interpreted.

symbolic name.

0..1 attr This attribute controls how the information about the array

0..1 ref This reference can be taken to assign a CompuMethod of

category TEXTTABLE to the array. The texttable entries associate a textual value to an index number such that the element with that index number is represented by a

0..1 aggr This association implements the concept of an array

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

**Stereotypes:** atpDerived

*Aggregated by* ApmcInstanceReferenceValue.value, ApmcUpstreamDocInstanceReferenceValue.value, ApmcUri

base AtpClassifier 1 ref This is the base from which navigation path begins.

<span id="page-110-1"></span>**Table A.4: AnyInstanceRef**

<span id="page-110-0"></span>target AtpFeature 1 ref This is the target of the instance ref.

*Note* An application data type which is an array, each element is of the same application data type.

*Base [ARElement](#page-108-2)*, *ARObject*, *[ApplicationCompositeDataType](#page-111-0)*, *[ApplicationDataType](#page-111-1)*, *AtpBlueprint*, *Atp*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of the elements of an application array data type.

*[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

*Aggregated by* [ApplicationArrayDataType](#page-110-1)[.element,](#page-110-2) *AtpClassifier*.atpFeature

*Attribute Type Mult. Kind Note*

ArraySizeHandling

[ArraySizeSemantics](#page-113-3)

*Class* **AnyInstanceRef**

*Class* **ApplicationArrayDataType**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

<span id="page-110-2"></span>element [ApplicationArray](#page-110-3)

[Element](#page-110-3)

*Class* **ApplicationArrayElement**

Enum

<span id="page-110-4"></span>[Enum](#page-113-3)

indexDataType [ApplicationPrimitive](#page-112-0) [DataType](#page-112-0)

contextElement (ordered)

dynamicArray SizeProfile

arraySize Handling

arraySize Semantics

*Attribute Type Mult. Kind Note*

4

**Table A.6: ApplicationArrayElement**

*Base [ARElement](#page-108-2)*, *ARObject*, *[ApplicationDataType](#page-111-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-111-2"></span>**Table A.7: ApplicationCompositeDataType**

*Note* This class represents a data prototype which is aggregated within a composite application data type

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-119-0)*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

<span id="page-111-1"></span>**Table A.8: ApplicationCompositeElementDataPrototype**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2)*

**Table A.9: ApplicationDataType**

112 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-111-3"></span>type [ApplicationDataType](#page-111-1) 0..1 tref This represents the corresponding data type.

PositiveInteger 0..1 attr The maximum number of elements that the array can contain.

*AutosarDataType*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*,

(record or array). It is introduced to provide a better distinction between target and context in instance

**Stereotypes:** isOfType

**Stereotypes:** atpVariation

<span id="page-111-0"></span>**Tags:** vh.latestBindingTime=preCompileTime

*Class* **ApplicationArrayElement**

*Class ApplicationCompositeDataType* (abstract)

*Subclasses* [ApplicationArrayDataType,](#page-110-1) [ApplicationRecordDataType](#page-112-1)

*Attribute Type Mult. Kind Note* – – – – –

*Class ApplicationCompositeElementDataPrototype* (abstract)

*Subclasses* [ApplicationArrayElement,](#page-110-3) [ApplicationRecordElement](#page-112-3)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses [ApplicationCompositeDataType](#page-111-0)*, [ApplicationPrimitiveDataType](#page-112-0)

*Attribute Type Mult. Kind Note* – – – – –

*[Referrable](#page-143-2)*

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

Refs.

*Aggregated by AtpClassifier*.atpFeature

*Class ApplicationDataType* (abstract)

Types only.

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for all application data types composed of other data types.

<span id="page-111-4"></span>maxNumberOf Elements

*Class* **ApplicationPrimitiveDataType**

*[Referrable](#page-143-2)*

*Class* **ApplicationRecordDataType**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

<span id="page-112-2"></span>element (ordered)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

[ApplicationRecord](#page-112-3)

[Element](#page-112-3)

*Class* **ApplicationRecordElement**

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of one particular element of an application record data type.

*[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2) Aggregated by* [ApplicationRecordDataType](#page-112-1)[.element,](#page-112-2) *AtpClassifier*.atpFeature

*Attribute Type Mult. Kind Note*

<span id="page-112-0"></span>**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Base [ARElement](#page-108-2)*, *ARObject*, *[ApplicationDataType](#page-111-1)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-112-1"></span>**Table A.10: ApplicationPrimitiveDataType**

*Note* An application data type which can be decomposed into prototypes of other application data types.

*Base [ARElement](#page-108-2)*, *ARObject*, *[ApplicationCompositeDataType](#page-111-0)*, *[ApplicationDataType](#page-111-1)*, *AtpBlueprint*, *Atp*

*AutosarDataType*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*,

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

Type.

**Tags:**

<span id="page-112-3"></span>**Table A.11: ApplicationRecordDataType**

*Base ARObject*, *[ApplicationCompositeElementDataPrototype](#page-111-2)*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-119-0)*,

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

**Table A.12: ApplicationRecordElement**

113 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

\* aggr Specifies an element of a record.

Point.shortLabel

therefore be ignored.

receiving end.

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a ApplicationrecordData

atp.Splitkey=element.shortName, element.variation

enclosing ApplicationRecordElement as optional. This means the that, at runtime, the ApplicationRecord Element may or may not have a valid value and shall

The underlying runtime software provides means to set the ApplicationRecordElement as not valid at the sending end of a communication and determine its validity at the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mult. Kind Note* – – – – –

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-153-0)*

*Enumeration* **ArraySizeSemanticsEnum**

*Attribute Type Mult. Kind Note* – – – – –

is to be interpreted.

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Literal Description*

*Class* **AssemblySwConnector**

provider AbstractProvidedPort Prototype

requester AbstractRequiredPort Prototype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:** atp.recommendedPackage=SwComponentTypes

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-114-0)[connector](#page-115-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

distributed across multiple ECUs.

CompositionSwComponentType.

*Attribute Type Mult. Kind Note*

*[Referrable](#page-143-2)*, *SwConnector*

*Class AtomicSwComponentType* (abstract)

*Base [ARElement](#page-108-2)*, *ARObject*, *[AtomicSwComponentType](#page-113-4)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-113-3"></span>**Table A.13: ApplicationSwComponentType**

*Note* This type controls how the information about the number of elements in an ApplicationArrayDataType

ImplementationDataTypeElement.arraySizeSemantics, SwTextProps.arraySizeSemantics

run-time. The value of arraySize represents the maximum number of elements in the array.

0..1 iref Instance of providing port.

0..1 iref Instance of requiring port.

InstanceRef

InstanceRef

**InstanceRef implemented by:** PPortInComposition

**InstanceRef implemented by:** RPortInComposition

*Aggregated by* [ApplicationArrayElement](#page-110-3)[.arraySizeSemantics,](#page-110-4) DiagnosticDataElement.arraySizeSemantics,

<span id="page-113-2"></span>fixedSize This means that the ApplicationArrayDataType will always have a fixed number of elements.

variableSize This implies that the actual number of elements in the ApplicationArrayDataType might vary at

<span id="page-113-1"></span>**Table A.14: ArraySizeSemanticsEnum**

*Note* AssemblySwConnectors are exclusively used to connect SwComponentPrototypes in the context of a

<span id="page-113-4"></span>**Table A.15: AssemblySwConnector**

5

114 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*,

<span id="page-113-0"></span>*Type*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2)*, *[Sw](#page-153-0)*

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:** atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

*[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2)*, *[SwComponentType](#page-153-0) Subclasses* [ApplicationSwComponentType,](#page-113-0) ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

<span id="page-114-0"></span>**Stereotypes:** isOfType

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-159-1) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses* ArgumentDataPrototype, [ParameterDataPrototype,](#page-137-1) [VariableDataPrototype](#page-167-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

hierarchical structures of software-components can be created. **Tags:** atp.recommendedPackage=SwComponentTypes

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

<span id="page-114-3"></span>**Table A.16: AtomicSwComponentType**

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-119-0)*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

**Table A.17: AutosarDataPrototype**

*Note* A CompositionSwComponentType aggregates [SwComponentPrototype](#page-153-1)s (that in turn are typed by

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

115 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2)*, *[SwComponentType](#page-153-0)*

SwComponentTypes) as well as SwConnectors for primarily connecting [SwComponentPrototype](#page-153-1)s among each others and towards the surface of the CompositionSwComponentType. By this means, a

<span id="page-114-1"></span>type AutosarDataType 0..1 tref This represents the corresponding data type.

*Class AtomicSwComponentType* (abstract)

*Class AutosarDataPrototype* (abstract)

*Class* **CompositionSwComponentType**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Aggregated by AtpClassifier*.atpFeature

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

<span id="page-114-2"></span>Type, ServiceSwComponentType

*Attribute Type Mult. Kind Note*

4

\* aggr The instantiated components that are part of this composition. The aggregation of

resolved post-build, the deselected

extract during the ECU integration.

supplier for filling the internal structure. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

many roles in the context of a

not scheduled by the RTE.

**Tags:**

<span id="page-115-1"></span>connector SwConnector \* aggr SwConnectors have the principal ability to establish a

Point.shortLabel

by subclasses.

integration.

Point.shortLabel

RPortComSpec.

**Tags:**

5

116 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

[SwComponentPrototype](#page-153-1) is subject to variability with the purpose to support the conditional existence of a [SwComponentPrototype](#page-153-1). Please be aware: if the conditional existence of [SwComponentPrototype](#page-153-1)s is

[SwComponentPrototype](#page-153-1)s are still contained in the ECUs build but the instances are inactive in that they are

The aggregation is marked as atpSplitable in order to allow the addition of service components to the ECU

The use case for having 0 components owned by the [CompositionSwComponentType](#page-114-0) could be to deliver an empty [CompositionSwComponentType](#page-114-0) to e.g. a

atp.Splitkey=component.shortName, component.variation

connection among [PortPrototype](#page-141-0)s. They can have

[CompositionSwComponentType](#page-114-0). Details are refined

atp.Splitkey=connector.shortName, connector.variation

The aggregation of SwConnectors is subject to variability with the purpose to support variant data flow. The aggregation is marked as atpSplitable in order to

allow the extension of the ECU extract with [AssemblySwConnector](#page-113-1)s between [ApplicationSwComponentType](#page-113-0)s and ServiceSwComponentTypes during the ECU

**Stereotypes:** atpSplitable; atpVariation

\* ref Reference to the ConstantSpecificationMapping to be applied for initValues of PPortComSpecs and

**Tags:** atp.Splitkey=constantValueMapping

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable

*Class* **CompositionSwComponentType**

<span id="page-115-0"></span>[Prototype](#page-153-1)

component [SwComponent](#page-153-1)

constantValue Mapping

ConstantSpecification MappingSet

4

[DataTypeMappingSet](#page-120-0) \* ref Reference to the [DataTypeMappingSet](#page-120-0) to be applied

[PortInterface](#page-140-7)s.

impacting compatibility. **Stereotypes:** atpSplitable

the context of the enclosing

**Tags:**

0..1 ref This reference identifies the

**Table A.18: CompositionSwComponentType**

<span id="page-116-0"></span>vt VerbatimString 0..1 attr This represents a textual constant in the computation

**Table A.19: CompuConstTextContent**

117 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

method.

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr This allows to define instantiation specific properties for

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=codeGenerationTime

[CompositionSwComponentType](#page-114-0). The PhysicalDimensionMappings contained in the PhysicalDimensionMappingSet shall be taken into account for the assessment of the compatibility of [PhysicalDimension](#page-139-0)s in the context of creation of a PortInterfaceMapping in the scope of the

[CompositionSwComponentType](#page-114-0).

for the used [ApplicationDataType](#page-111-1)s in

the RTE generator is not concerned about the [CompositionSwComponentType](#page-114-0)s.

Rationale: if the mapping of [ApplicationDataType](#page-111-1)s on the delegated and inner [PortPrototype](#page-141-0) matches then the mapping to [ImplementationDataType](#page-129-0)s is not

RTE Events, in particular for instance specific scheduling.

atp.Splitkey=instantiationRTEEventProps.shortLabel, instantiationRTEEventProps.variationPoint.shortLabel

PhysicalDimensionMappingSet that is applicable in

Background: when developing subsystems it may happen that [ApplicationDataType](#page-111-1)s are used on the surface of [CompositionSwComponentType](#page-114-0)s. In this case it would be reasonable to be able to also provide the intended mapping to the [ImplementationDataType](#page-129-0)s. However, this mapping shall be informal and not technically binding for the implementors mainly because

*Class* **CompositionSwComponentType**

InstantiationRTEEvent

PhysicalDimension MappingSet

Props

*Class* **CompuConstTextContent**

*Base ARObject*, *CompuConstContent Aggregated by* CompuConst.compuConstContentType

*Package* M2::MSR::AsamHdo::ComputationMethod

*Note* This meta-class represents the textual content of a scale.

*Attribute Type Mult. Kind Note*

dataType Mapping

instantiation RTEEventProps

physical Dimension Mapping

*Class* **CompuMethod**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Class* **CompuRationalCoeffs**

*Base ARObject*

compu Denominator

compu Numerator

*Package* M2::MSR::AsamHdo::ComputationMethod

<span id="page-117-3"></span>CompuNominator Denominator

<span id="page-117-2"></span>CompuNominator Denominator

nominator and denominator.

*Aggregated by* CompuScaleRationalFormula.compuRationalCoeffs *Attribute Type Mult. Kind Note*

<span id="page-117-1"></span>compuInternal ToPhys

compuPhysTo Internal

*Package* M2::MSR::AsamHdo::ComputationMethod

<span id="page-117-0"></span>mathematical representation.

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-143-2)*

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

**Tags:**

Compu 0..1 aggr This represents the computation from physical values to

**Tags:**

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit [Unit](#page-165-0) 0..1 ref This is the physical unit of the Physical values for which

**Table A.20: CompuMethod**

*Note* This meta-class represents the ability to express a rational function by specifying the coefficients of

**Table A.21: CompuRationalCoeffs**

118 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Stereotypes:** atpSplitable

xml.sequenceOffset=80

xml.sequenceOffset=90

the internal values. **Stereotypes:** atpSplitable

calibration tools.

atp.Splitkey=compuInternalToPhys

atp.Splitkey=compuPhysToInternal

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

0..1 aggr This is the denominator of the expression. **Tags:** xml.sequenceOffset=30

0..1 aggr This is the numerator of the rational expression. **Tags:** xml.sequenceOffset=20

displayed e.g. in documents or measurement and

one display text (specifically the OutVal) within the equivalent of the enclosing [CompuMethod](#page-117-0) in A2L.

the case that the scale is not reversible per se.

**Tags:** xml.sequenceOffset=60

0..1 aggr <desc> represents a general but brief description of the

vh.latestBindingTime=preCompileTime

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

be summed up. The sum is finally transmitted. The processing has to be done in order of the

**Tags:** xml.sequenceOffset=30

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:** xml.sequenceOffset=35

programming language identifier. **Tags:** xml.sequenceOffset=20

unique within the generation context. **Tags:** xml.sequenceOffset=25

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=50

**Tags:**

**Stereotypes:** atpVariation

xml.sequenceOffset=40

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

object in question.

*Class* **CompuScale**

*Base ARObject*

compuInverse Value

compuScale Contents

*Aggregated by* CompuScales.compuScale

desc MultiLanguageOverview Paragraph

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

a2lDisplayText String 0..1 attr The value of this attribute shall be taken for generating

<span id="page-118-0"></span>lowerLimit Limit 0..1 attr This specifies the lower limit of the scale.

CompuConst 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale. **Tags:**

**Tags:**

mask PositiveUnlimitedInteger 0..1 attr In difference to all the other computational methods every

shortLabel Identifier 0..1 attr This element specifies a short name for the particular

<span id="page-118-2"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code generators to get

**Table A.22: CompuScale**

119 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-118-1"></span>upperLimit Limit 0..1 attr This specifies the upper limit of a of the scale.

*Class* **DataConstr**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Class* **DataConstrRule**

*Aggregated by* [DataConstr](#page-119-1)[.dataConstrRule](#page-119-4)

*Class DataPrototype* (abstract)

*Aggregated by AtpClassifier*.atpFeature

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the ability to express one specific data constraint rule.

*Note* This meta-class represents the ability to specify constraints on data. **Tags:** atp.recommendedPackage=DataConstrs

<span id="page-119-4"></span><span id="page-119-1"></span>*Referrable*, *PackageableElement*, *[Referrable](#page-143-2)*

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

dataConstrRule [DataConstrRule](#page-119-3) \* aggr This is one particular rule within the data constraints.

<span id="page-119-3"></span>**Table A.23: DataConstr**

constrLevel Integer 0..1 attr This attribute describes the category of a constraint. One

internalConstrs InternalConstrs 0..1 aggr Describes the limitations applicable on the internal

<span id="page-119-2"></span>physConstrs [PhysConstrs](#page-138-2) 0..1 aggr Describes the limitations applicable on the physical

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses [ApplicationCompositeElementDataPrototype](#page-111-2)*, *[AutosarDataPrototype](#page-114-3)*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

<span id="page-119-0"></span>**Table A.24: DataConstrRule**

5

120 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

messages.

**Tags:**

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

of its functions is in the area of constraint violation, where it can be used from a certain level, to produce error

The lower the level, the more stringent the check.

domain (as opposed to the physical domain).

domain (as opposed to the internal domain).

Used to distinguish hard or soft limits. **Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

4

<span id="page-120-1"></span>**Table A.25: DataPrototype**

*Note* This class represents the relationship between ApplicationDataType and its implementing Abstract

[ApplicationDataType](#page-111-1) 0..1 ref This is the corresponding ApplicationDataType

<span id="page-120-0"></span>**Table A.26: DataTypeMap**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

dataTypeMap [DataTypeMap](#page-120-1) \* aggr This is one particular association between an Application

<span id="page-120-2"></span>**Table A.27: DataTypeMappingSet**

*Note* This represents the specification of whether a given service can be accessed according to the existence

of information that are put into context for the purpose of checking for access rights.

*Base [ARElement](#page-108-2)*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

5

121 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

of meta-classes referenced by a particular DiagnosticAccessPermission.

**Tags:** atp.recommendedPackage=DiagnosticAccessPermissions

*Referrable*, *PackageableElement*, *[Referrable](#page-143-2)*

Type.

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

<span id="page-120-3"></span>ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

In other words, this meta-class acts as a mapping element between several (otherwise unrelated) pieces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dcm

**Tags:** atp.recommendedPackage=DataTypeMappingSets

ImplementationDataType.

AbstractImplementation

*Attribute Type Mult. Kind Note*

*Aggregated by* [DataTypeMappingSet.](#page-120-0)[dataTypeMap](#page-120-3)

DataType

*Class* **DataTypeMappingSet**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Class* **DiagnosticAccessPermission**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

[SwDataDefProps](#page-154-0) 0..1 aggr This property allows to specify data definition properties

which apply on data prototype level.

**Tags:** atp.Splitkey=swDataDefProps

0..1 ref This is the corresponding AbstractImplementationData

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

**Stereotypes:** atpSplitable

*Class DataPrototype* (abstract)

*Class* **DataTypeMap**

*Base ARObject*

applicationData

implementation DataType

modeRequest TypeMap

Type

<span id="page-120-4"></span>swDataDef Props

4

securityLevel DiagnosticSecurityLevel \* ref This represents the associated DiagnosticSecurityLevels

<span id="page-121-0"></span>**Table A.28: DiagnosticAccessPermission**

*Note* ECUInstances are used to define the ECUs used in the topology. The type of the ECU is defined by a

*Base ARObject*, *CollectableElement*, *FibexElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *Packageable*

ISignalIPduGroup \* ref With this reference it is possible to identify which ISignal

**Tags:**

PdurIPduGroup \* ref With this reference it is possible to identify which PduR

5

122 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

Connector/ ECU.

Connector/ ECU.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreTopology

**Tags:** atp.recommendedPackage=EcuInstances

reference to an ECU specified with the ECU resource description.

0..1 aggr The existence of this aggregation indicates that an

**Tags:** atp.Splitkey=authenticationEnabled

**Tags:** atp.Splitkey=diagnosticSession

0..1 ref This represents the environmental conditions associated

**Tags:** atp.Splitkey=environmentalCondition

IPduGroups are applicable for which Communication

Instance via the top level ISignalIPduGroup.

ConsumedProvidedServiceInstanceGroups are

atp.Splitkey=associatedConsumedProvidedService InstanceGroup.consumedProvidedServiceInstanceGroup,

IPdu Groups are applicable for which Communication

associatedConsumedProvidedServiceInstance

\* ref With this reference it is possible to identify which

Group.variationPoint.shortLabel vh.latestBindingTime=postBuild

applicable for which ECUInstance. **Stereotypes:** atpSplitable; atpVariation

Only top level ISignalIPduGroups shall be referenced by an EcuInstance. If an ISignalIPduGroup contains other ISignalIPduGroups than these contained ISignalIPdu Groups shall not be referenced by the EcuInstance. Contained ISignalIPduGroups are associated to an Ecu

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

with the access permission. **Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=securityLevel

aggregated class.

DiagnosticSession \* ref This represents the associated DiagnosticSessions

authentication is foreseen. The details are clarified by the

*Class* **DiagnosticAccessPermission**

Proxy

Diagnostic

*Class* **EcuInstance**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

associatedCom IPduGroup

associated Consumed Provided ServiceInstance Group

associatedPdur IPduGroup

EnvironmentalCondition

*Element*, *[Referrable](#page-143-2)*

ConsumedProvided ServiceInstanceGroup

*Attribute Type Mult. Kind Note*

DiagnosticAuthRole

authentication Enabled

diagnostic Session

environmental Condition

*Attribute Type Mult. Kind Note*

available channels will be woken up as soon as at least one channel wakeup occurs. If PNCs are configured, then all PNCs will be requested upon a channel wakeup.

allowed range of numerical values. The Client Identifier of the transaction handle is generated by the client RTE for

FunctionRouteSignals of the AUTOSAR COM module in

FunctionRx of the AUTOSAR COM module in seconds.

FunctionTx of the AUTOSAR COM module in seconds.

minimum delay time monitoring for cyclic and repeated transmissions (TransmissionModeTiming has cyclic Timing assigned or eventControlledTiming with numberOf

inter-Ecu Client/Server communication.

4

clientIdRange ClientIdRange 0..1 aggr Restriction of the Client Identifier for this Ecu to an

Boolean 0..1 attr If this parameter is available and set to true, then all

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

TimeValue 0..1 attr The period between successive calls to Com\_Main

Boolean 0..1 attr Enables for the Com module of this EcuInstance the

**Tags:**

**Tags:**

Instance.

Boolean 0..1 attr Defines whether the derivation of SwitchPortGroups

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

dltConfig DltConfig 0..1 aggr Describes the Dlt configuration on this EcuInstance.

ecuTaskProxy OsTaskProxy \* ref Reference to OsTaskProxies assigned to the Ecu

firewallRule StateDependentFirewall \* ref Firewall rules defined in the context of an EcuInstance.

5

123 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

partition EcuPartition \* aggr Optional definition of Partitions within an Ecu. pncNmRequest Boolean 0..1 attr Defines if this EcuInstance shall request Nm on all its

doIpConfig DoIpConfig 0..1 aggr DoIp configuration on this EcuInstance.

Point.shortLabel

**Tags:** atp.Status=draft

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=ecuTaskProxy

derivation shall not be done.

**Tags:** atp.Status=candidate

each time a PNC is requested.

PNC\_PREPARE\_SLEEP.

Repetitions > 0).

\* aggr CommunicationControllers of the ECU.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Controller.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr All channels controlled by a single controller.

vh.latestBindingTime=postBuild

atp.Splitkey=commController.shortName, comm

atp.Splitkey=connector.shortName, connector.variation

based on VLAN and/or CouplingPort.pncMapping shall be performed for this EcuInstance. If not defined the

PhysicalChannels which have Nm variant set to FULL

seconds.

*Class* **EcuInstance**

channel Synchronous Wakeup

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

ethSwitchPort Group Derivation

pncPrepare SleepTimer

available PNCs will be woken up as soon as a channel wakeup occurs. This is ensured by adding all PNCs to all channel wakeup sources during upstream mapping.

reset time is valid for the reset of PN requests in the EIRA

Note: This flag may only be set to "true" if the feature is supported by both hardware and basic software.

4

pnResetTime TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

tcpIpIcmpProps EthTcpIpIcmpProps 0..1 ref EcuInstance specific ICMP (Internet Control Message

v2xSupported V2xSupportEnum 0..1 attr This attribute is used to control the existence of the V2X

Boolean 0..1 attr Driver support for wakeup over Bus.

<span id="page-123-0"></span>**Table A.29: EcuInstance**

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as the RTE and ECU

As part of the BSW module description, the EcucModuleConfigurationValues element has two different

The recommendedConfiguration contains parameter values recommended by the BSW module vendor.

These two EcucModuleConfigurationValues are used when the base EcucModuleConfigurationValues

configuration.

Point.shortLabel

**Tags:**

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=10

atp.Splitkey=container.shortName, container.variation

The preconfiguredConfiguration contains values for those parameters which are fixed by the

(as part of the base ECU configuration) is created to fill parameters with initial values.

container EcucContainerValue \* aggr Aggregates all containers that belong to this module

5

124 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess *Base [ARElement](#page-108-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *Packageable*

tcpIpProps EthTcpIpProps 0..1 ref EcuInstance specific TcpIp Stack attributes.

Boolean 0..1 attr If this parameter is available and set to true then all

and in the ERA.

Protocol) attributes

• true: sleep mode is supported • false: sleep mode is not supported

stack on the given EcuInstance.

Boolean 0..1 attr Specifies whether the ECU instance may be put to a "low power mode"

*Class* **EcuInstance**

pnc Synchronous Wakeup

sleepMode Supported

wakeUpOver BusSupported

*Class* **EcucModuleConfigurationValues**

Infrastructure.

*Element*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

roles:

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

implementation and cannot be changed.

ConfigurationValues element. Typically, this is a vendor

Parameter definition to which this values conform to / are

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules between the definition and value revision labels is up to the module's vendor.

ConfigurationValues element provides. If this element is not used in a particular role (e.g. preconfigured Configuration or recommendedConfiguration) then the value shall be one of VariantPreCompile, VariantLink

EcucModuleConfigurationValues element is configuring. This is optional because the EcucModuleConfiguration Values element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common" published

to have (i.e., introduced at link or post-build time) new post-build variation points. TRUE means yes, FALSE means no. If the attribute is not defined, FALSE

specific module configuration. **Tags:** xml.sequenceOffset=-10

0..1 attr Specifies the kind of deliverable this EcucModule

Time, VariantPostBuild.

semantics shall be assumed.

\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

> ecucValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Configuration Description.

relevant for the ECU configured with that ECU

atp.Splitkey=ecucValue.ecucModuleConfigurationValues,

based on.

BswImplementation 0..1 ref Referencing the BSW module description, which this

information.

Boolean 0..1 attr Indicates whether a module implementation has or plans

**Tags:**

ecuExtract [System](#page-162-0) 0..1 ref Represents the extract of the System Configuration that is

**Table A.31: EcucValueCollection**

125 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-124-0"></span>**Table A.30: EcucModuleConfigurationValues**

*Base [ARElement](#page-108-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *Packageable*

4

definition EcucModuleDef 0..1 ref Reference to the definition of this EcucModule

ecucDefEdition RevisionLabelString 0..1 attr This is the version info of the ModuleDef ECUC

*Class* **EcucModuleConfigurationValues**

EcucConfiguration VariantEnum

implementation ConfigVariant

postBuildVariant

*Class* **EcucValueCollection**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

ecucValue [EcucModule](#page-123-0)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-143-2)*

[ConfigurationValues](#page-123-0)

*Note* This represents the anchor point of the ECU configuration description. **Tags:** atp.recommendedPackage=EcucValueCollections

Used

module Description

*Class* **FlatInstanceDescriptor**

Use cases:

description

*Aggregated by* [FlatMap](#page-126-0)[.instance](#page-126-2)

ecuExtract Reference

<span id="page-125-3"></span>swDataDef Props

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

*Base ARObject*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

*Note* Represents exactly one node (e.g. a component instance or data element) of the instance tree of a

instance to a flat representation and assign a unique name (shortName) to it.

Note that in addition it is possible to assign alias names via AliasNameAssignment.

<span id="page-125-2"></span>role Identifier 0..1 attr The role denotes the particular role of the downstream

rtePluginProps RtePluginProps 0..1 aggr The properties of a communication graph with respect to

5

126 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

[SwDataDefProps](#page-154-0) 0..1 aggr The properties of this FlatInstanceDescriptor.

• Specify unique names of measurable data to be used by MCD tools • Specify unique names of calibration data to be used by MCD tool

<span id="page-125-0"></span>software system. The purpose of this element is to map the various nested representations of this

• Specify a unique name for an instance of a component prototype in the ECU extract of the system

<span id="page-125-1"></span>AtpFeature 0..1 iref Refers to the instance in the ECU extract. This is valid

extract.

only, if the FlatMap is used in the context of an ECU

**InstanceRef implemented by:** [AnyInstanceRef](#page-109-3)

the utilization of RTE Implementation Plug-in.

memory location described by this FlatInstanceDescriptor. It applies to use case where one upstream object results in multiple downstream objects, e.g. ModeDeclaration GroupPrototypes which are measurable. In this case the RTE will provide locations for current mode, previous

particular SwcInternalBehavior. **Tags:** xml.sequenceOffset=40

mode and next mode.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=rtePluginProps

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

The reference shall be such that it uniquely defines the object instance. For example, if a data prototype is declared as a role within an SwcInternalBehavior, it is not enough to state the SwcInternalBehavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying instance of the component prototype and the Atomic SoftwareComponentType, which is refered by the

4

<span id="page-126-0"></span>**Table A.32: FlatInstanceDescriptor**

*Note* Contains a flat list of references to software objects. This list is used to identify instances and to resolve

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

<span id="page-126-2"></span>instance [FlatInstanceDescriptor](#page-125-0) \* aggr A descriptor instance aggregated in the flat map.

name conflicts. The scope is given by the RootSwCompositionPrototype for which it is used, i.e. it can be

An instance of FlatMap may also be used in a preliminary context, e.g. in the scope of a software component before integration into a system. In this case it is not referred by a RootSwComposition

**Tags:**

**Table A.33: FlatMap**

127 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

Point.shortLabel

<span id="page-126-1"></span>AtpFeature 0..1 iref Refers to the instance in the context of an "upstream"

composition.

of Swc InternalBehavior. **Tags:** xml.sequenceOffset=20

description, which could be: the SYSTEM\_ DESCRIPTION, or SYSTEM\_EXTRACT, or ECU\_ SYSTEM\_DESCRIPTION, or SW\_CLUSTER\_SYSTEM\_ DESCRIPTION, or the basic software module description (in this case only the target reference of the AnyInstance Ref is needed), or (if a flat map is used in preliminary context) a description of an atomic component or

This reference is optional in case the flat map is used in ECU context. The reference shall be such that it uniquely defines the object instance in the given context. For example, if a data prototype is declared as a role within an SwcInternal Behavior, it is not enough to state the Swc Internal Behavior as context and the aggregated data prototype as target. In addition, the reference shall also include the complete path identifying the instance of the component prototype that contains the particular instance

**InstanceRef implemented by:** [AnyInstanceRef](#page-109-3)

The variation point accounts for the fact, that the system in scope can be subject to variability, and thus the existence of some instances is variable.

The aggregation has been made splitable because the content might be contributed by different stakeholders at different times in the workflow. Plus, the overall size might be so big that eventually it becomes more manageable if

atp.Splitkey=instance.shortName, instance.variation

it is distributed over several files. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

*Class* **FlatInstanceDescriptor**

*Class* **FlatMap**

Prototype.

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Package* M2::AUTOSARTemplates::CommonStructure::FlatMap

applied to a system, system extract or ECU-extract.

**Tags:** atp.recommendedPackage=FlatMaps

*Referrable*, *PackageableElement*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

upstream Reference

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* [ARPackage,](#page-108-1) *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-127-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, AppliedStandard, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifest AddressableObject*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResource Definition, BlockState, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, Build ActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, *CouplingElementAbstractDetails*, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplication PartitionMapping, CpSoftwareClusterToApplicationPartitionMapping, CpSoftwareClusterToEcuInstance Mapping, CpSoftwareClusterToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, Data PrototypeTransformationPropsIdent, DataTransformation, DdsCpDomain, DdsCpPartition, DdsCpQos Profile, DdsCpTopic, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmit CertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounce AlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutine Subfunction*, DltApplication, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogic Address, DoIpRoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, Ecuc ContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, Ecuc Query, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, Event Handler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FM FeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeature Selection, [FlatInstanceDescriptor,](#page-125-0) FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722 TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignal Triggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, J1939SharedAddressCluster, J1939Tp Node, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, [McDataInstance,](#page-132-0) MemorySection, [ModeDeclaration,](#page-134-2) Mode DeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlock Descriptor, *PackageableElement*, [ParameterAccess,](#page-136-3) PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, PortElementToCommunicationResourceMapping,

PortGroup, *PortInterfaceMapping*, ResourceConsumption, [RootSwCompositionPrototype,](#page-143-1) Rpt Component, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, Rpt Profile, RptServicePoint, RteEventInCompositionSeparation, RteEventInCompositionToOsTaskProxy Mapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, RunnableEntity Group, *SdgAttribute*, SdgClass, SecOcJobRequirement, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslationElementProps, SignalServiceTranslationEvent Props, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, [StructuredReq,](#page-147-3) SwGenericAxisParamType, SwServiceArg, Swc ServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SwitchAsynchronousTrafficShaperGroupEntry, SwitchFlowMeteringEntry, SwitchStreamFilterActionDest PortModification, SwitchStreamFilterEntry, SwitchStreamFilterRule, SwitchStreamGateEntry, Switch StreamIdentification, SystemMapping, SystemSignalGroupToCommunicationResourceMapping, System SignalToCommunicationResourceMapping, TDCpSoftwareClusterMapping, TDCpSoftwareCluster ResourceMapping, TcpOptionFilterList, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipher Suite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, Variable

Access, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

5

128 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Attribute Type Mult. Kind Note*

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-128-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.34: Identifiable**

129 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

0..1 aggr This represents a general but brief (one paragraph)

*Class Identifiable* (abstract)

<span id="page-128-1"></span>desc MultiLanguageOverview Paragraph

*Class* **ImplementationDataType**

<span id="page-129-0"></span>C-code.

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Element*, *[Referrable](#page-143-2)*

ImplementationData TypeElement

*Class* **InstantiationDataDefProps**

Prototype.

*Base ARObject*

CompositeDataType).

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base [ARElement](#page-108-2)*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

DataType.

definitions.

Typically the accessibility and further information like alias names for a particular data is modeled on the level of DataPrototypes (especially VariableDataPrototypes, ParameterDataPrototypes). But due to the recursive structure of the meta-model concerning data types (a composite (data) type consists out of data prototypes) a part of the MCD information is described in the data type (in case of Application

This is a strong restriction in the reuse of data typed because the data type should be re-used for different VariableDataPrototypes and ParameterDataPrototypes to guarantee type compatibility on C-implementation level (e.g. data of a Port is stored in PIM or a ParameterDataPrototype used as ROM

5

130 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Stereotypes:** atpSplitable

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-129-1"></span>**Table A.35: ImplementationDataType**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::InstantiationDataDefProps *Note* This is a general class allowing to apply additional SwDataDefProps to particular instantiations of a Data

Block and shall be typed by the same data type as NVRAM Block).

This class overcomes such a restriction if applied properly.

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

(defined in the context of a composite ParameterData Prototype) on which the swDataDefProps shall be

(defined in the context of a composite VariableData Prototype) on which the swDataDefProps shall be

4

*Aggregated by* NvBlockDescriptor.instantiationDataDefProps, [ParameterSwComponentType](#page-138-0)[.instantiationDataDefProps,](#page-138-3)

variableInstance AutosarVariableRef 0..1 aggr This reference identifies the particular DataPrototype

<span id="page-130-3"></span>**Table A.36: InstantiationDataDefProps**

*Note* Common base class (abstract) for the internal behavior of both software components and basic software

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*,

AutosarParameterRef 0..1 aggr This reference identifies the particular DataPrototype

applied.

[SwDataDefProps](#page-154-0) 0..1 aggr These are the particular data definition properties which shall be applied

applied.

Behavior.

**Tags:**

[DataTypeMappingSet](#page-120-0) \* ref Reference to the DataTypeMapping to be applied for the

5

131 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

\* aggr Describes a read only memory object containing

characteristic value(s) implemented by this Internal

The shortName of ParameterDataPrototype has to be equal to the ''C' identifier of the described constant. The characteristic value(s) might be shared between Sw ComponentPrototypes of the same SwComponentType. The aggregation of constantMemory is subject to variability with the purpose to support variability in the software component or module implementations. Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=constantMemory.shortName, constant

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable

particular InternalBehavior **Stereotypes:** atpSplitable

\* ref Reference to the ConstantSpecificationMapping to be applied for the particular InternalBehavior

**Tags:** atp.Splitkey=dataTypeMapping

**Tags:** atp.Splitkey=constantValueMapping

[SwcInternalBehavior.](#page-159-1)[instantiationDataDefProps](#page-160-2)

*Package* M2::AUTOSARTemplates::CommonStructure::InternalBehavior

*Attribute Type Mult. Kind Note*

*Class* **InstantiationDataDefProps**

*Class InternalBehavior* (abstract)

*[Referrable](#page-143-2)*

[ParameterData](#page-137-1) [Prototype](#page-137-1)

*Aggregated by AtpClassifier*.atpFeature

modules/clusters.

*Subclasses* BswInternalBehavior, [SwcInternalBehavior](#page-159-1)

ConstantSpecification MappingSet

*Attribute Type Mult. Kind Note*

<span id="page-130-2"></span>parameter Instance

<span id="page-130-1"></span>swDataDef Props

<span id="page-130-4"></span>constant Memory

constantValue Mapping

<span id="page-130-0"></span>dataType Mapping

The exclusiveArea is local to the component resp. module. The aggregation of ExclusiveAreas is subject to variability. Note: the number of ExclusiveAreas might vary due to the conditional existence of RunnableEntities or

atp.Splitkey=exclusiveArea.shortName, exclusive

atp.Splitkey=exclusiveAreaNestingOrder.shortName, exclusiveAreaNestingOrder.variationPoint.shortLabel

representing measurerment variables implemented by this software component. The term "static" is used in the meaning of "non-temporary" and does not necessarily specify a linker encapsulation. This kind of memory is only supported if supportsMultipleInstantiation is FALSE. The shortName of the VariableDataPrototype has to be equal with the ''C' identifier of the described variable. The aggregation of staticMemory is subject to variability with the purpose to support variability in the software

Typically different algorithms in the implementation are requiring different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=staticMemory.shortName, static

**Stereotypes:** atpSplitable; atpVariation

\* aggr This represents the set of ExclusiveAreaNestingOrder owned by the InternalBehavior.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

component's implementations.

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Area.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

BswModuleEntities.

**Tags:**

**Tags:**

**Tags:**

**Table A.37: InternalBehavior**

132 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-131-0"></span>staticMemory [VariableDataPrototype](#page-167-0) \* aggr Describes a read and writeable static memory object

4

exclusiveArea ExclusiveArea \* aggr This specifies an ExclusiveArea for this InternalBehavior.

*Class InternalBehavior* (abstract)

ExclusiveAreaNesting

Order

exclusiveArea NestingOrder

an array of data. The attribute determines the size of the

Map. This allows to trace back to the original specification of the generated data instance. This link shall be added by the RTE generator mainly for documentation purposes.

• The McDataInstance may represent an array or struct in which only the subElements correspond to FlatMap

• The McDataInstance may represent a task local buffer for rapid prototyping access which is different from the "main instance" used for measurement access.

description of calibration data structures published by the RTE generator. This is used to support emulation methods inside the ECU, it is not required for A2L

this data instance. Use Case: Rapid Prototyping

the indication of related McDataElement implementing the of "RP global buffer", "RP global measurement

decisions taken by the RTE generator for the actually implemented data instance. Only those properties are relevant here, which are needed for the measurement

\* aggr An assignment between McDataInstances. This supports

buffer", "RP enabler flag".

and calibration system.

0..1 aggr Describes the implemented accessibility of data and modes by the rapid prototyping tooling.

array in terms of number of elements.

DISPLAY\_IDENTIFIER attribute.

The reference is optional because

0..1 aggr Reference to the corresponding data instance in the

entries.

generation.

McDataAccessDetails 0..1 aggr Refers to "upstream" information on how the RTE uses

<span id="page-132-1"></span>[SwDataDefProps](#page-154-0) 0..1 aggr These are the generated properties resulting from

5

133 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Class* **McDataInstance**

*Package* M2::AUTOSARTemplates::CommonStructure::MeasurementCalibrationSupport

ImplementationDataType) as far as applicable.

<span id="page-132-0"></span>calibration of this data instance. The most important attributes are:

display by the MC system.

*Base ARObject*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

ImplementationElement InParameterInstance

RoleBasedMcData Assignment

RptSwPrototyping

Access

Ref

Instance

instanceIn Memory

mcDataAccess Details

mcData Assignment

resulting Properties

resultingRptSw Prototyping Access

*Note* Describes the specific properties of one data instance in order to support measurement and/or

which holds the complete McSupportData for a given Implementation.

*Aggregated by* [McDataInstance](#page-132-0)[.subElement,](#page-133-2) McSupportData.mcParameterInstance, McSupportData.mcVariable

arraySize PositiveInteger 0..1 attr The existence of this attribute turns the data instance into

displayIdentifier McdIdentifier 0..1 attr An optional attribute to be used to set the ASAM ASAP2

flatMapEntry [FlatInstanceDescriptor](#page-125-0) 0..1 ref Reference to the corresponding entry in the ECU Flat

• Its shortName is copied from the ECU Flat map (if applicable) and will be used as identifier and for

• The category is copied from the corresponding data type (ApplicationDataType if defined, otherwise

It is assumed that in the M1 model this part and all the aggregated and referred elements (with the exception of the Flat Map and the references from ImplementationElementInParameterInstanceRef and McAccessDetails) are completely generated from "upstream" information. This means, that even if an element like e.g. a CompuMethod is only used via reference here, it will be copied into the M1 artifact

address by the final generation tool with the help of linker generated information.

• The symbol is the one used in the programming language. It will be used to find out the actual memory

on the role of this data instance, for example in the

"struct" which is given by the source element. This information will be used by the final generator to set up

**Tags:** vh.latestBindingTime=preCompileTime

prototyping at data accesses for a hook based bypassing.

during final generation of the MC configuration data (e.g. "A2L" file) . It shall be the name of the element in the programming language such that it can be identified in

In case the McDataInstance is part of composite data in the programming language, the symbol String may include parts denoting the element context, unless the context is given by the symbol attribute of an enclosing McDataInstance. This means in particular for the C language that the "." character shall be used as a separator between the name of a "struct" variable the

The symbol can differ from the shortName in case of

It is an optional attribute since it may be missing in case the instance represents an element (e.g. a single array element) which has no name in the linker map.

context of rapid prototyping.

the correct addressing scheme. **Stereotypes:** atpVariation

linker generated information.

name of one of its elements.

generated C data declarations.

<span id="page-133-3"></span>**Tags:** atp.Splitkey=symbol

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod. This is the

<span id="page-133-1"></span>The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod and a variable

Thereby the alignment postfix needs to be consistent with the alignment attribute of the related

**Table A.39: MemoryAllocationKeywordPolicyType**

134 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-133-2"></span>[McDataInstance](#page-132-0) \* aggr This relation indicates, that the target element is part of a

4

role Identifier 0..1 attr An optional attribute to be used for additional information

rptImplPolicy RptImplPolicy 0..1 aggr Describes the implemented code preparation for rapid

symbol SymbolString 0..1 attr This String is used to determine the memory address

**Table A.38: McDataInstance**

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

default value if the attribute does not exist. **Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

alignment postfix.

MemorySection.

*Literal Description*

addrMethodShort

addrMethodShort NameAndAlignment

<span id="page-133-0"></span>Name

*Aggregated by* [SwAddrMethod.](#page-149-0)[memoryAllocationKeywordPolicy](#page-149-2)

*Class* **McDataInstance**

subElement (ordered)

*Enumeration* **MemorySectionType**

*Literal Description*

*Class* **ModeDeclaration**

*[Referrable](#page-143-2)*

*Class* **ModeDeclarationGroup**

*Aggregated by* [SwAddrMethod.](#page-149-0)[sectionType](#page-149-1)

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Note* Enumeration to specify the essential nature of the data which can be allocated in a common memory

calibrationVariables This memory section is reserved for "virtual variables" that are computed by an MCD system during a

<span id="page-134-7"></span>class by the means of the AUTOSAR Memory Mapping.

measurement session but do not exist in the ECU memory.

<span id="page-134-5"></span>code To be used for mapping code to application block, boot block, external flash etc.

time "virtual parameters" are allocated in the ECU memory.

parameters) during an offline-calibration session.

configData Constants with attributes that show that they reside in one segment for module configuration.

excludeFromFlash This memory section is reserved for "virtual parameters" that are taken for computing the values of

<span id="page-134-0"></span>var To be used for global or static variables. The expected initialization is specified with the attribute

<span id="page-134-2"></span>**Table A.40: MemorySectionType**

*Note* Declaration of one Mode. The name and semantics of a specific mode is not defined in the meta-model. *Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*,

<span id="page-134-1"></span>**Table A.41: ModeDeclaration**

5

135 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-134-3"></span>value PositiveInteger 0..1 attr The RTE shall take the value of this attribute for

so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent

Declaration.

generating the source code representation of this Mode

<span id="page-134-4"></span>**Tags:** atp.EnumerationLiteralIndex=2 calprm To be used for calibratable constants of ECU-functions. **Tags:** atp.EnumerationLiteralIndex=3

**Tags:** atp.EnumerationLiteralIndex=4

**Tags:** atp.EnumerationLiteralIndex=5

**Tags:** atp.EnumerationLiteralIndex=6

**Tags:** atp.EnumerationLiteralIndex=7

**Tags:** atp.EnumerationLiteralIndex=9

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Aggregated by AtpClassifier*.atpFeature, [ModeDeclarationGroup.](#page-134-1)[modeDeclaration](#page-135-5)

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

*Note* A collection of Mode Declarations. Also, the initial mode is explicitly identified. **Tags:** atp.recommendedPackage=ModeDeclarationGroups

*Attribute Type Mult. Kind Note*

sectionInitializationPolicy.

<span id="page-134-6"></span>const To be used for global or static constants.

mode is active before any mode switches occurred.

atp.Splitkey=modeDeclaration.shortName, mode

mode user side (e.g. terminated mode user).

expected by the mode manager in case of errors on the

expected by the mode user in case of errors on the mode manager side (e.g. terminated mode manager).

<span id="page-135-0"></span>the RTE generator for programmatically representing a value used for the transition between two statuses.

**Stereotypes:** atpSplitable; atpVariation

Declaration.variationPoint.shortLabel vh.latestBindingTime=blueprintDerivationTime

ModeDeclarationGroup

4

*[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2)*, *UploadableDesignElement*,

<span id="page-135-5"></span>[ModeDeclaration](#page-134-2) \* aggr The ModeDeclarations collected in this ModeDeclaration Group.

**Tags:**

ModeErrorBehavior 0..1 aggr This represents the ability to define the error behavior

ModeErrorBehavior 0..1 aggr This represents the definition of the error behavior

PositiveInteger 0..1 attr The value of this attribute shall be taken into account by

ModeGroup, FirewallStateSwitchInterface.firewallStateMachine, FunctionGroupSet.functionGroup, [Mode](#page-135-2) [SwitchInterface](#page-135-2)[.modeGroup,](#page-136-4) Process.processStateMachine, StateManagementStateNotification.state

run-time.

0..1 attr This allows for specifying whether or not the enclosing

Group) supported by a component

**Stereotypes:** isOfType

ModeDeclarationGroupPrototype can be measured at

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-135-4"></span>initialMode [ModeDeclaration](#page-134-2) 0..1 ref The initial mode of the ModeDeclarationGroup. This

modeTransition ModeTransition \* aggr This represents the avaliable ModeTransitions of the

**Table A.42: ModeDeclarationGroup**

*Note* The ModeDeclarationGroupPrototype specifies a set of Modes (ModeDeclarationGroup) which is

*Aggregated by AtpClassifier*.atpFeature, BswModuleDescription.providedModeGroup, BswModuleDescription.required

<span id="page-135-3"></span>type [ModeDeclarationGroup](#page-134-1) 0..1 tref The "collection of ModeDeclarations" ( = ModeDeclaration

<span id="page-135-2"></span>**Table A.43: ModeDeclarationGroupPrototype**

5

136 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Note* A mode switch interface declares a ModeDeclarationGroupPrototype to be sent and received.

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

*Class* **ModeDeclarationGroup**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

mode Declaration

modeManager ErrorBehavior

modeUserError Behavior

onTransition Value

<span id="page-135-1"></span>swCalibration Access

*UploadablePackageElement*

*Class* **ModeDeclarationGroupPrototype**

Machine

[Enum](#page-152-7)

*Class* **ModeSwitchInterface**

*Package* M2::AUTOSARTemplates::CommonStructure::ModeDeclaration

provided or required in the given context.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

*Attribute Type Mult. Kind Note*

[SwCalibrationAccess](#page-152-7)

*Attribute Type Mult. Kind Note*

4

<span id="page-136-5"></span>**Table A.44: ModeSwitchInterface**

*Note* A numerical ValueSpecification which is intended to be assigned to a Primitive data element. Note that

*Aggregated by* ApplicationAssocMapElementValueSpecification.key, ApplicationAssocMapElementValueSpecification.

Deployment.eventReceptionDefaultValue, [VariableDataPrototype](#page-167-0)[.initValue](#page-167-1)

<span id="page-136-0"></span>**Table A.45: NumericalValueSpecification**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-127-0)*,

[PortInterface](#page-140-7) 0..1 tref The interface that this port provides.

<span id="page-136-3"></span>**Table A.46: PPortPrototype**

*Note* The presence of a ParameterAccess implies that a RunnableEntity needs access to a ParameterData

5

137 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::DataElements

the numerical value is a variant, it can be computed by a formula.

0..1 aggr The ModeDeclarationGroupPrototype of this mode

interface.

value, ArrayValueSpecification.element, CalibrationParameterValue.applInitValue, CalibrationParameter Value.implInitValue, ConstantSpecification.valueSpec, CryptoServiceKey.developmentValue, Diagnostic EnvDataCondition.compareValue, DiagnosticEnvDataElementCondition.compareValue, FieldSenderCom Spec.initValue, ISignal.initValue, ISignal.receptionDefaultValue, ISignal.timeoutSubstitutionValue, NonqueuedReceiverComSpec.initValue, NonqueuedReceiverComSpec.timeoutSubstitutionValue, NonqueuedSenderComSpec.initValue, NvProvideComSpec.ramBlockInitValue, NvProvideComSpec.rom BlockInitValue, NvRequireComSpec.initValue, [ParameterDataPrototype](#page-137-1)[.initValue,](#page-137-5) [ParameterProvideCom](#page-137-2) [Spec.](#page-137-2)[initValue,](#page-138-1) ParameterRequireComSpec.initValue, PersistencyDataRequiredComSpec.initValue, PersistencyKeyValuePair.initValue, PortDefinedArgumentValue.value, PortPrototypeBlueprintInitValue. value, RecordValueSpecification.field, SomeipEventDeployment.eventReceptionDefaultValue, *State ManagementCompareCondition*.compareValue, [SwDataDefProps.](#page-154-0)[invalidValue,](#page-155-3) UserDefinedEvent

**Stereotypes:** atpVariation

**Stereotypes:** isOfType

**Tags:** vh.latestBindingTime=preCompileTime

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-140-7)*, *[Referrable](#page-143-2)*

*Class* **ModeSwitchInterface**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

<span id="page-136-4"></span>modeGroup [ModeDeclarationGroup](#page-135-0) [Prototype](#page-135-0)

*Class* **NumericalValueSpecification**

*Base ARObject*, *[ValueSpecification](#page-166-0)*

*Class* **PPortPrototype**

*Class* **ParameterAccess**

Prototype.

<span id="page-136-2"></span>provided Interface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

*Attribute Type Mult. Kind Note*

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-153-0)*[.port](#page-153-2) *Attribute Type Mult. Kind Note*

<span id="page-136-1"></span>value Numerical 0..1 attr This is the value itself.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-141-0)*, *[Referrable](#page-143-2)*

properties, mainly input values and common axis.

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

4

AutosarParameterRef 0..1 aggr Reference to the accessed calibration parameter.

[SwDataDefProps](#page-154-0) 0..1 aggr This allows denote instance and access specific

immutable by the application software layer, but mutable by measurement and calibration tools. ParameterDataPrototype is used in various contexts and the specific context gives the otherwise generic

[Memory,](#page-130-4) NvBlockDescriptor.romBlock, [ParameterInterface](#page-137-0)[.parameter,](#page-137-3) [SwcInternalBehavior](#page-159-1)[.perInstance](#page-161-1)

<span id="page-137-1"></span>**Table A.47: ParameterAccess**

*Note* A ParameterDataPrototype represents a formalized generic piece of information that is typically

*Aggregated by AtpClassifier*.atpFeature, BswInternalBehavior.perInstanceParameter, *[InternalBehavior](#page-130-3)*[.constant](#page-130-4)

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-114-3)*, *[DataPrototype](#page-119-0)*, *[Identifiable](#page-127-0)*, *Multilanguage*

<span id="page-137-5"></span>initValue [ValueSpecification](#page-166-0) 0..1 aggr Specifies initial value(s) of the ParameterDataPrototype **Table A.48: ParameterDataPrototype**

*Note* A parameter interface declares a number of parameter and characteristic values to be exchanged

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-137-2"></span>**Table A.49: ParameterInterface**

5

138 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Note* "Communication" specification that applies to parameters on the provided side of a connection.

*Aggregated by AbstractProvidedPortPrototype*.providedComSpec, PortPrototypeBlueprint.providedComSpec

*DataInterface*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-140-7)*, *[Referrable](#page-143-2)*

\* aggr The ParameterDataPrototype of this ParameterInterface.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

ParameterDataPrototype a dedicated semantics.

[Parameter,](#page-161-1) [SwcInternalBehavior](#page-159-1)[.sharedParameter](#page-162-1)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

<span id="page-137-0"></span>between parameter components and software components.

*Base ARObject*, *AbstractAccessPoint*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-127-0)*,

*MultilanguageReferrable*, *[Referrable](#page-143-2) Aggregated by AtpClassifier*.atpFeature, [RunnableEntity](#page-144-0)[.parameterAccess](#page-146-0) *Attribute Type Mult. Kind Note*

*Class* **ParameterAccess**

*Class* **ParameterDataPrototype**

*Class* **ParameterInterface**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

[Prototype](#page-137-1)

*Class* **ParameterProvideComSpec**

*Base ARObject*, *PPortComSpec*

<span id="page-137-3"></span>parameter [ParameterData](#page-137-1)

*Referrable*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

accessed Parameter

<span id="page-137-4"></span>swDataDef Props

4

**Table A.50: ParameterProvideComSpec**

*Note* The ParameterSwComponentType defines parameters and characteristic values accessible via provided Ports. The provided values are the same for all connected SwComponentPrototypes

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2)*, *[SwComponentType](#page-153-0)*

ParameterDataPrototype.

ComSpec applies.

<span id="page-138-0"></span>0..1 ref The ParameterDataPrototype to which the Parameter

\* ref Reference to the ConstantSpecificationMapping to be

**Tags:** atp.Splitkey=constantMapping

particular ParameterSwComponentType

**Tags:** atp.Splitkey=dataTypeMapping

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

instantiations can be modified.

existence of PortPrototypes

[DataTypeMappingSet](#page-120-0) \* ref Reference to the DataTypeMapping to be applied for the

**Tags:**

<span id="page-138-2"></span>**Table A.51: ParameterSwComponentType**

*Note* This meta-class represents the ability to express physical constraints. Therefore it has (in opposite to

5

139 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

applied for the particular ParameterSwComponentType

SwComponentType some data def properties of individual

The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional

atp.Splitkey=instantiationDataDefProps, instantiationData

<span id="page-138-1"></span>initValue [ValueSpecification](#page-166-0) 0..1 aggr The initial value applicable for the corresponding

*Class* **ParameterProvideComSpec**

[Prototype](#page-137-1)

*Class* **ParameterSwComponentType**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

constant Mapping

dataType Mapping

instantiation DataDefProps

parameter [ParameterData](#page-137-1)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

ConstantSpecification MappingSet

[InstantiationDataDef](#page-129-1)

*Package* M2::MSR::AsamHdo::Constraints::GlobalConstraints

*Attribute Type Mult. Kind Note*

InternalConstrs) a reference to a Unit.

<span id="page-138-3"></span>[Props](#page-129-1)

*Class* **PhysConstrs**

*Base ARObject*

*Aggregated by* [DataConstrRule.](#page-119-3)[physConstrs](#page-119-2)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

**Tags:** atp.recommendedPackage=SwComponentTypes

4

**Tags:**

ScaleConstr \* aggr This is one particular scale which contributes to the data constraints. **Tags:**

**Tags:**

conversion between them is possible. The conversion between units is related to the definition of the

Please note further the value of an exponent does not necessarily have to be an integer number. It is also possible that the value yields a rational number, e.g. to compute the square root of a given physical quantity. In this case the exponent value would be a rational number where the numerator value is 1 and

Note that the equivalence of the exponents does not per se define the convertibility. For example Energy

atp.Status=obsolete xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=40 xml.typeElement=false xml.typeWrapperElement=false

**Stereotypes:** atpVariation

xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=80

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=30

used in curves and maps. **Tags:** xml.sequenceOffset=50

vh.latestBindingTime=preCompileTime

consecutive values if the constraint is applied to an axis.

object. Note that this applies only to curves and maps.

In particular, it is the physical unit of the specified limits.

<span id="page-139-1"></span>lowerLimit Limit 0..1 attr This specifies the lower limit of the constraint.

maxDiff Numerical 0..1 attr Maximum difference that is permitted between two

maxGradient Numerical 0..1 attr This element specifies the maximum slope that may be

monotony MonotonyEnum 0..1 attr This specifies the monotony constraints on the data

unit [Unit](#page-165-0) 0..1 ref This is the unit to which the physical constraints relate to.

<span id="page-139-0"></span>**Table A.52: PhysConstrs**

*Note* This class represents a physical dimension. If the physical dimension of two units is identical, then a

*Base [ARElement](#page-108-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *Packageable*

5

140 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-139-2"></span>upperLimit Limit 0..1 attr This specifies the upper limit of the constraint.

*Class* **PhysConstrs**

*Class* **PhysicalDimension** *Package* M2::MSR::AsamHdo::Units

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

physical dimension.

the denominator value is 2.

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-143-2)*

and Torque share the same exponents (Nm).

**Tags:** atp.recommendedPackage=PhysicalDimensions

scaleConstr (ordered)

4

<span id="page-140-2"></span>Numerical 0..1 attr The exponent of the physical dimension "luminous intensity".

<span id="page-140-5"></span>Numerical 0..1 attr The exponent of the physical dimension "quantity of substance".

dimension "electric current". **Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=40

communication between an

• ServiceSwComponentType • EcuAbstractionSwComponentType

**Stereotypes:** atpVariation

the applied service.

not set.

serviceKind ServiceProviderEnum 0..1 attr This attribute provides further details about the nature of

**Table A.54: PortInterface**

141 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

and a ServiceSwComponentType (namely an AUTOSAR Service) located on the same ECU. Otherwise the flag is

**Tags:** vh.latestBindingTime=blueprintDerivationTime

• ApplicationSwComponentType or • ServiceProxySwComponentType or • SensorActuatorSwComponentType or • ComplexDeviceDriverSwComponentType

<span id="page-140-0"></span>currentExp Numerical 0..1 attr This attribute represents the exponent of the physical

<span id="page-140-1"></span>lengthExp Numerical 0..1 attr The exponent of the physical dimension "length".

<span id="page-140-3"></span>massExp Numerical 0..1 attr The exponent of the physical dimension "mass".

temperatureExp Numerical 0..1 attr The exponent of the physical dimension "temperature".

<span id="page-140-7"></span>**Table A.53: PhysicalDimension**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2)*

isService Boolean 0..1 attr This flag is set if the PortInterface is to be used for

<span id="page-140-6"></span>timeExp Numerical 0..1 attr The exponent of the physical dimension "time".

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Subclasses* ClientServerInterface, *DataInterface*, [ModeSwitchInterface,](#page-135-2) TriggerInterface

*Class* **PhysicalDimension**

*Class PortInterface* (abstract)

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

luminous IntensityExp

<span id="page-140-4"></span>molarAmount Exp

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

senderReceiver Annotation

triggerPort Annotation

mayBe Unconnected

<span id="page-141-2"></span>required Interface existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

*Class* **RPortPrototype**

*Class RTEEvent* (abstract)

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-141-0)*, *[Referrable](#page-143-2)*

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-153-0)*[.port](#page-153-2) *Attribute Type Mult. Kind Note*

*Note* Abstract base class for all RTE-related events

*Referrable*, *[Referrable](#page-143-2)*

*Aggregated by AtpClassifier*.atpFeature, *[SwComponentType](#page-153-0)*[.port](#page-153-2) *Attribute Type Mult. Kind Note*

<span id="page-141-0"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

\* aggr Collection of annotations of this ports sender/receiver

RPortPrototype may be left unconnected and that this

aspect has explicitly been considered in the

software-component's design.

**Stereotypes:** isOfType

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-127-0)*,

[PortInterface](#page-140-7) 0..1 tref The interface that this port requires.

<span id="page-141-3"></span>**Table A.56: RPortPrototype**

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

5

142 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents

Boolean 0..1 attr If set to true, this attribute indicates that the enclosing

<span id="page-141-1"></span>**Table A.55: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

4

*Subclasses* AsynchronousServerCallReturnsEvent, BackgroundEvent, DataReceiveErrorEvent, DataReceivedEvent,

disabledMode [ModeDeclaration](#page-134-2) \* iref Reference to the Modes that disable the Event.

<span id="page-142-0"></span>startOnEvent [RunnableEntity](#page-144-0) 0..1 ref The referenced RunnableEntity starts when the

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes *Note* This primitive denotes a name based reference. For detailed syntax see the xsd.pattern.

This primitive is used by the meta-model tools to create the references.

xml.xsd.pattern=/?[a-zA-Z][a-zA-Z0-9\_]{0,127}(/[a-zA-Z][a-zA-Z0-9\_]{0,127})\*

base Identifier 0..1 attr This attribute reflects the base to be used for this

blueprintValue String 0..1 attr This represents a description that documents how the

<span id="page-142-1"></span>index PositiveInteger 0..1 attr This attribute supports the use case to point on specific

**Table A.58: Ref**

143 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

• first slash (relative or absolute reference) [optional]

• a sequence of slashes and Identifiers [optional]

• Identifier [required]

xml.xsd.customType=REF

*Attribute Type Mult. Kind Note*

xml.xsd.type=string

**Tags:**

**Table A.57: RTEEvent**

DataSendCompletedEvent, DataWriteCompletedEvent, ExternalTriggerOccurredEvent, InitEvent, InternalTriggerOccurredEvent, ModeSwitchedAckEvent, OperationInvokedEvent, OsTaskExecutionEvent, SwcModeManagerErrorEvent, SwcModeSwitchEvent, [TimingEvent,](#page-164-1) TransformerHardErrorEvent

**Stereotypes:** atpSplitable

Mode.targetModeDeclaration

corresponding RTEEvent is raised.

InstanceRef

reference.

blueprint. **Tags:**

atp.Status=draft xml.attribute=true

**Tags:** xml.attribute=true

**Tags:** xml.attribute=true

value shall be defined when deriving objects from the

elements in an array. This is in particular required if arrays are used to implement particular data objects. The counting of array indices starts with the value 0, i.e.

the index of the first array element is 0.

**Tags:** atp.Splitkey=disabledMode.contextPort, disabled Mode.contextModeDeclarationGroupPrototype, disabled

**InstanceRef implemented by:** RModeInAtomicSwc

*Class RTEEvent* (abstract)

*Primitive* **Ref**

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-159-1)[event](#page-159-2) *Attribute Type Mult. Kind Note*

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

\* ref Used CalibrationParameterValueSet for instance specific initialization of calibration parameters.

0..1 tref We assume that there is exactly one top-level composition

**Tags:** atp.Splitkey=calibrationParameterValueSet

that includes all Component instances of the system.

**Stereotypes:** atpSplitable

CompositionPrototype. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=flatMap

**Stereotypes:** isOfType

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

calibration ParameterValue

software Composition

Set

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Class* **RootSwCompositionPrototype**

given System.

*Package* M2::AUTOSARTemplates::SystemTemplate

interconnected using SwConnectorPrototypes.

*Aggregated by AtpClassifier*.atpFeature, [System.](#page-162-0)[rootSoftwareComposition](#page-164-0) *Attribute Type Mult. Kind Note*

CalibrationParameter

[CompositionSw](#page-114-0) [ComponentType](#page-114-0)

ValueSet

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

flatMap [FlatMap](#page-126-0) 0..1 ref The FlatMap used in the scope of this RootSw

**Table A.60: RootSwCompositionPrototype**

144 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-143-2"></span>VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-143-1"></span>**Table A.59: Referrable**

*Note* The RootSwCompositionPrototype represents the top-level-composition of software components within a

According to the use case of the System, this may for example be a more or less complete VFB description, the software of a System Extract or the software of a flat ECU Extract with only atomic SWCs. Therefore the RootSwComposition will only occasionally contain all atomic software components that are used in a complete VFB System. The OEM is primarily interested in the required functionality and the interfaces defining the integration of the Software Component into the System. The internal structure of such a component contains often substantial intellectual property of a supplier. Therefore a top-level

software composition will often contain empty compositions which represent subsystems.

The contained SwComponentPrototypes are fully specified by their SwComponentTypes (including Port Prototypes, PortInterfaces, VariableDataPrototypes, SwcInternalBehavior etc.), and their ports are

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-143-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

*Class* **RunnableEntity**

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

<span id="page-144-1"></span>dataRead Access

dataReceive PointBy Argument

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Referrable*, *[Referrable](#page-143-2)*

RunnableEntity Argument

AsynchronousServer CallResultPoint

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-159-1)[runnable](#page-161-0) *Attribute Type Mult. Kind Note*

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *[Identifiable](#page-127-0)*, *Multilanguage*

<span id="page-144-0"></span>Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

5

145 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

implementation.

PortPrototype.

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

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

5

146 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

implementation.

PortPrototype.

dataSendPoint VariableAccess \* aggr RunnableEntity has explicit write access to dataElement

*Class* **RunnableEntity**

dataReceive PointByValue

<span id="page-145-0"></span>dataWrite Access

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

ModeAccessPoint \* aggr The runnable has a mode access point. The aggregation

**Tags:**

ModeSwitchPoint \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

[ParameterAccess](#page-136-3) \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

VariableAccess \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

5

147 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

implementation.

the implementation.

*Class* **RunnableEntity**

modeAccess Point

modeSwitch Point

<span id="page-146-0"></span>parameter Access

readLocal Variable

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

associated with dataElements of the enclosing Sender

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

4

<span id="page-147-2"></span>symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

*DataInterface*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-140-7)*, *[Referrable](#page-143-2)*

MetaDataItemSet \* aggr This aggregation defines fixed sets of meta-data items

ReceiverInterface

<span id="page-147-1"></span>InvalidationPolicy \* aggr InvalidationPolicy for a particular dataElement

<span id="page-147-3"></span>**Table A.62: SenderReceiverInterface**

*Note* This represents a structured requirement. This is intended for a case where specific requirements for

*Base ARObject*, *DocumentViewSelectable*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *Paginateable*, *[Referrable](#page-143-2)*,

5

148 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-147-0"></span>**Table A.61: RunnableEntity**

*Note* A sender/receiver interface declares a number of data elements to be sent and received.

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

dataElement [VariableDataPrototype](#page-167-0) \* aggr The data elements of this SenderReceiverInterface.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

*Class* **SenderReceiverInterface**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Class* **StructuredReq**

invalidation Policy

Set

metaDataItem

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

Note that this can be rendered as a labeled list.

features are collected.

*Attribute Type Mult. Kind Note*

*[Traceable](#page-164-3) Aggregated by* DocumentationBlock.structuredReq

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=PortInterfaces

writtenLocal Variable

xml.namePlural=APPLIES-TO-DEPENDENCIES

dependencies. Note that upstream tracing should be formalized in the property trace provided by the

4

appliesTo StandardNameEnum \* attr This attribute represents the platform the requirement is

conflicts DocumentationBlock 0..1 aggr This represents an informal specification of conflicts.

date DateTime 1 attr This represents the date when the requirement was

dependencies DocumentationBlock 0..1 aggr This represents an informal specification of

description DocumentationBlock 0..1 aggr This represents the general description of the

importance String 1 attr This allows to represent the importance of the

issuedBy String 1 attr This represents the person, organization or authority

rationale DocumentationBlock 0..1 aggr This represents the rationale of the requirement.

remark DocumentationBlock 0..1 aggr This represents an informal remark. Note that this is not

testedItem [Traceable](#page-164-3) \* ref This association represents the ability to trace on the

type String 1 attr This attribute allows to denote the type of requirement to

useCase DocumentationBlock 0..1 aggr This describes the relevant use cases. Note that formal

**Table A.63: StructuredReq**

149 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

DocumentationBlock 0..1 aggr This represents an informal specification of the

etc.

relation.

assigned to. **Tags:**

initiated.

xml.sequenceOffset=25

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=5

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=8

which issued the requirement. **Tags:** xml.sequenceOffset=6

**Tags:** xml.sequenceOffset=20

essential part of the requirement. **Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=7

**Tags:** xml.sequenceOffset=35

supporting material.

acceptance tests.

modeled as annotation, since these remark is still

same specification level. This supports for example the of

denote for example is it an "enhancement", "new feature"

references to use cases should be done in the trace

superclass Traceable.

requirement.

requirement.

*Class* **StructuredReq**

supporting Material

*Class* **SwAddrMethod**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Class* **SwAxisGrouped**

<span id="page-149-5"></span>sharedAxisType [ApplicationPrimitive](#page-112-0) [DataType](#page-112-0)

*Package* M2::MSR::DataDictionary::Axis

*Base ARObject*, *SwCalprmAxisTypeProps Aggregated by* [SwCalprmAxis.](#page-152-5)[swCalprmAxisTypeProps](#page-152-4)

*Attribute Type Mult. Kind Note*

memory Allocation KeywordPolicy

<span id="page-149-3"></span>section Initialization Policy

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

<span id="page-149-4"></span>option Identifier \* attr This attribute introduces the ability to specify further

<span id="page-149-1"></span>sectionType [MemorySectionType](#page-134-7) 0..1 attr Defines the type of memory sections which can be

*Note* An SwAxisGrouped is an axis which is shared between multiple calibration parameters.

<span id="page-149-6"></span>**Table A.64: SwAddrMethod**

5

150 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

0..1 attr Enumeration to specify the name pattern of the Memory

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

associated with this addressing method.

0..1 ref This is the datatype of the calibration parameter providing

the shared axis.

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

Allocation Keyword.

ModeSet.

mapped.

<span id="page-149-0"></span>These objects could actually live in different modules or components.

**Tags:** atp.recommendedPackage=SwAddrMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

<span id="page-149-2"></span>[MemoryAllocation](#page-133-3) [KeywordPolicyType](#page-133-3)

SectionInitialization PolicyType

parameter provides the values for the group axis. The

• 0 = value axis. in this case, the interpolation result of the referenced parameter is used as a base point

• The index should only be specified if the parameter under swCalprm contains more than one axis. It is standard practice for the axis index of parameters with more than one axis, to be set to 1, if data has not been

serves as the input axis. In AUTOSAR, the type of the referenced Calibration parameter shall be compatible to

Please note that the multiplicity of this aggregation cannot be set to 0..1 based on the non-mainstream schema generation instructions defined at the aggregation. However, the multiplicity has to be factually considered 0..1 (i.e. a SwAxisGrouped that does not aggregate the role swCalprmRef is still valid according to the XML schema, depending on the use case documented in

is used in early stages if the particular input-value is not

allows to define e.g. a type of curve, where the input value

index satisfies the following convention:

assigned to swAxisIndex. **Tags:** xml.sequenceOffset=20

the type specified by sharedAxisType.

4

index.

[constr\_1015]).

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=30 xml.typeElement=false xml.typeWrapperElement=false

**Tags:**

<span id="page-150-2"></span>**Table A.65: SwAxisGrouped**

*Note* This meta-class describes an axis integrated into a parameter (field etc.). The integration makes this

compuMethod [CompuMethod](#page-117-0) 0..1 ref This is the compuMethod which is expected for the axis. It

swAxisGeneric SwAxisGeneric 0..1 aggr this specifies the properties of a generic axis if applicable.

5

151 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

dataConstr [DataConstr](#page-119-1) 0..1 ref Refers to constraints, e.g. for plausibility checks.

conceived as an independent parameter (see class SwAxisGrouped).

individual to each parameter. The so-called grouped axis represents the counterpart to this. It is

yet available.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=80

is finalized at the access point.

**Tags:** xml.sequenceOffset=90

0..1 ref This is the datatype of the input value for the axis. This

swAxisIndex AxisIndexType 0..1 attr Describes which axis of the referenced calibration

<span id="page-150-1"></span>swCalprmRef SwCalprmRefProxy 1 aggr This property specifies the calibration parameter which

*Class* **SwAxisGrouped**

*Class* **SwAxisIndividual**

<span id="page-150-0"></span>inputVariable Type

*Package* M2::MSR::DataDictionary::Axis

*Base ARObject*, *SwCalprmAxisTypeProps Aggregated by* [SwCalprmAxis.](#page-152-5)[swCalprmAxisTypeProps](#page-152-4)

[ApplicationPrimitive](#page-112-0)

[DataType](#page-112-0)

*Attribute Type Mult. Kind Note*

4

Integer 0..1 attr Maximum number of base points contained in the axis of a map or curve.

**Tags:**

**Tags:**

<span id="page-151-1"></span>SwVariableRefProxy \* aggr Refers to input variables of the axis. It is possible to

valid:

Integer 0..1 attr Minimum number of base points contained in the axis of a map or curve.

**Stereotypes:** atpVariation

xml.sequenceOffset=60

**Stereotypes:** atpVariation

xml.sequenceOffset=70

"inputVariableType".

the engine temperature.

to be shown in the curves.

input variable is not yet known. **Tags:** xml.sequenceOffset=40

xml.roleElement=false xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

**Tags:**

unit [Unit](#page-165-0) 0..1 ref This represents the physical unit of the input value of the

<span id="page-151-0"></span>**Table A.66: SwAxisIndividual**

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-127-0)*,

**Table A.67: SwBaseType**

152 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

vh.latestBindingTime=preCompileTime

vh.latestBindingTime=preCompileTime

specify more than one variable. Here the following is

displayed first in the application system.

• This multiple referencing allows a base point

• The variable with the highest priority shall be given first. It is used in the generation of the code and is also

• All variables referenced shall be of the same physical nature. This is usually detected in that the conversion formulae affected refer back to the same SI-units. In AUTOSAR this ensured by the constraint, that the referenced input variables shall use a type compatible to

distribution for more than one input variable to be used. One example of this are the temperature curves which can depend both on the induction air temperature and

These variables can be displayed simultaneously by MCD systems (adjustment systems), enabling operating points

axis. It is provided to support the case that the particular

*Class* **SwAxisIndividual**

<span id="page-151-2"></span>swMaxAxis Points

<span id="page-151-3"></span>swMinAxis Points

swVariableRef (ordered)

*Class* **SwBaseType**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Package* M2::MSR::AsamHdo::BaseTypes

*Note* This meta-class represents a base type used within ECU software. **Tags:** atp.recommendedPackage=BaseTypes

*Attribute Type Mult. Kind Note* – – – – –

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2)*

*Enumeration* **SwCalibrationAccessEnum**

*Literal Description*

*Class* **SwCalprmAxis**

<span id="page-152-6"></span>category CalprmAxisCategory Enum

*Base ARObject*

<span id="page-152-8"></span>swCalibration Access

swCalprmAxis TypeProps

*Package* M2::MSR::DataDictionary::DataDefProperties

*Package* M2::MSR::DataDictionary::CalibrationParameter

*Attribute Type Mult. Kind Note*

*Aggregated by* [SwCalprmAxisSet.](#page-152-9)[swCalprmAxis](#page-153-4)

[SwCalibrationAccess](#page-152-7)

SwCalprmAxisType

*Package* M2::MSR::DataDictionary::CalibrationParameter

used adaptively).

[Enum](#page-152-7)

<span id="page-152-4"></span>Props

*Class* **SwCalprmAxisSet**

*Base ARObject*

<span id="page-152-7"></span><span id="page-152-1"></span>[DefProps.](#page-154-0)[swCalibrationAccess](#page-156-0)

<span id="page-152-0"></span>**Tags:** atp.EnumerationLiteralIndex=0 readOnly The element will only appear as read-only in an ASAP file. **Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

*Note* This element specifies an individual input parameter axis (abscissa).

<span id="page-152-2"></span>readWrite The element will appear in the ASAP file with both read and write access.

*Note* Determines the access rights to a data object w.r.t. measurement and calibration.

notAccessible The element will not be accessible via MCD tools, i.e. will not appear in the ASAP file.

*Aggregated by* [ModeDeclarationGroupPrototype.](#page-135-0)[swCalibrationAccess,](#page-135-1) [SwCalprmAxis](#page-152-5)[.swCalibrationAccess,](#page-152-8) [SwData](#page-154-0)

<span id="page-152-5"></span>**Table A.68: SwCalibrationAccessEnum**

displayFormat DisplayFormatString 0..1 attr This property specifies how the axis values shall be

<span id="page-152-3"></span>swAxisIndex AxisIndexType 0..1 attr This attribute specifies which axis is specified by the

0..1 attr This property specifies the category of a particular axis. **Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=100

**Tags:** xml.sequenceOffset=20

0..1 attr Describes the applicability of parameters and variables. **Tags:** xml.sequenceOffset=90

0..1 aggr specific properties depending on the type of the axis.

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=40 xml.typeElement=true xml.typeWrapperElement=false

containing SwCalprmAxis.

calibration tools.

"1" or "2".

**Tags:**

<span id="page-152-9"></span>**Table A.69: SwCalprmAxis**

*Note* This element specifies the input parameter axes (abscissas) of parameters (and variables, if these are

5

153 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

displayed e.g. in documents or in measurement and

For example in a curve this is usually "1". In a map this is

4

<span id="page-153-1"></span>**Table A.70: SwCalprmAxisSet**

<span id="page-153-0"></span>**Table A.71: SwComponentPrototype**

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2) Subclasses [AtomicSwComponentType](#page-113-4)*, [CompositionSwComponentType,](#page-114-0) [ParameterSwComponentType](#page-138-0)

<span id="page-153-2"></span>port [PortPrototype](#page-141-0) \* aggr The PortPrototypes through which this SwComponent

5

154 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

**Tags:**

xml.roleElement=true xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

**Stereotypes:** isOfType

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Type can communicate.

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

<span id="page-153-4"></span>swCalprmAxis [SwCalprmAxis](#page-152-5) \* aggr One axis belonging to this SwCalprmAxisSet

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

*Class* **SwCalprmAxisSet**

*Class* **SwComponentPrototype**

*Class SwComponentType* (abstract)

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

consistency Needs

*Aggregated by* [SwDataDefProps.](#page-154-0)[swCalprmAxisSet](#page-156-3)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, [CompositionSwComponentType.](#page-114-0)[component](#page-115-0)

<span id="page-153-3"></span>type [SwComponentType](#page-153-0) 0..1 tref Type of the instance.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* Role of a software component within a composition.

*Attribute Type Mult. Kind Note*

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Reference to constraints that are valid for this Sw

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

atp.Splitkey=portGroup.shortName, portGroup.variation

4

**Tags:**

**Tags:**

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, swAddr Method, swPointerTagetProps, baseType, implementationDataType and additionalNativeTypeQualifier

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr, invalid

ImplementationDataTypeElement.swDataDefProps, *[DataPrototype](#page-119-0)*[.swDataDefProps,](#page-120-4) DataPrototype TransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, Diagnostic EnvDataElementCondition.swDataDefProps, DltArgument.networkRepresentation, [FlatInstance](#page-125-0) [Descriptor](#page-125-0)[.swDataDefProps,](#page-125-3) ImplementationDataTypeElement.swDataDefProps, [InstantiationDataDef](#page-129-1) [Props](#page-129-1)[.swDataDefProps,](#page-130-1) ISignal.networkRepresentationProps, [McDataInstance](#page-132-0)[.resultingProperties,](#page-132-1) [ParameterAccess](#page-136-3)[.swDataDefProps,](#page-137-4) PerInstanceMemory.swDataDefProps, *ReceiverComSpec*.network Representation, SecurityEventContextDataElement.networkRepresentation, *SenderComSpec*.network Representation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTarget Props.swDataDefProps, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, System

unitGroup [UnitGroup](#page-166-1) \* ref This allows for the specification of which UnitGroups are

<span id="page-154-0"></span>**Table A.72: SwComponentType**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Aggregated by AutosarDataType*.swDataDefProps, CompositeNetworkRepresentation.networkRepresentation, Cpp

5

155 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

objects of all classes in which SwDataDefProps is aggregated.

• Code generation policy provided by swRecordLayout **Tags:** vh.latestBindingTime=codeGenerationTime

Point.shortLabel

ComponentType.

portGroup PortGroup \* aggr A port group being part of this component.

*Class SwComponentType* (abstract)

Constraints

SwComponent Documentation

*Class* «atpVariation» **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

and swCalprmAxisSet

Value

Signal.physicalProps

*Attribute Type Mult. Kind Note*

*Base ARObject*

SwDataDefProps covers various aspects:

SwComponentMapping

swcMapping Constraint

swComponent Documentation

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

4

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType [SwBaseType](#page-151-0) 0..1 ref Base type associated with the containing data object.

<span id="page-155-1"></span>compuMethod [CompuMethod](#page-117-0) 0..1 ref Computation method associated with the semantics of

<span id="page-155-2"></span>displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

<span id="page-155-3"></span>invalidValue [ValueSpecification](#page-166-0) 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

5

156 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-155-0"></span>dataConstr [DataConstr](#page-119-1) 0..1 ref Data constraint for this data object.

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

type directly

element.

a base type directly **Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• the data type of an SwServiceArg, if it does not refer to

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to a base

...) related to the current data object.

*Class* «atpVariation» **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

additionalNative TypeQualifier

display Presentation

implementation DataType

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

4

section itself.

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

[SwCalprmAxisSet](#page-152-9) 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

<span id="page-156-1"></span>Numerical 0..1 attr The purpose of this element is to describe the requested

process.

5

157 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy [SwImplPolicyEnum](#page-158-2) 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=200

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

swIntendedResolution.

xml.sequenceOffset=170 xml.typeElement=false

xml.sequenceOffset=220 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

<span id="page-156-2"></span>swAddrMethod [SwAddrMethod](#page-149-0) 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

*Class* «atpVariation» **SwDataDefProps**

[SwCalibrationAccess](#page-152-7)

[Enum](#page-152-7)

swBit

<span id="page-156-3"></span>Set

Representation

<span id="page-156-0"></span>swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

swIntended Resolution

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

4

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

<span id="page-157-0"></span>unit [Unit](#page-165-0) 0..1 ref Physical unit associated with the semantics of this data

**Table A.73: SwDataDefProps**

158 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

Numerical \* attr This attribute is used to specify the dimensions of a value

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

**Tags:** xml.sequenceOffset=250

have a swDataDependency . **Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

another data object.

*Class* «atpVariation» **SwDataDefProps**

swInterpolation Method

swPointerTarget

Props

<span id="page-157-2"></span>swRecord Layout

swRefresh Timing

swValueBlock Size

swValueBlock SizeMult (ordered)

<span id="page-157-1"></span>valueAxisData Type

[ApplicationPrimitive](#page-112-0)

[DataType](#page-112-0)

*Enumeration* **SwImplPolicyEnum**

*Literal Description*

*Class* **SwcImplementation**

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

Size

perInstance MemorySize

*Package* M2::MSR::DataDictionary::DataDefProperties

place data, (#DEFINE).

<span id="page-158-2"></span>[ImplPolicy,](#page-156-1) Trigger.swImplPolicy

NVRAM) as well as argument data prototypes.

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=3

**Tags:** atp.EnumerationLiteralIndex=4

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:** atp.recommendedPackage=SwcImplementations

usage in application software.

*PackageableElement*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

PerInstanceMemory

*Note* Specifies the implementation strategy with respect to consistency mechanisms of variables.

*Aggregated by* BswInternalTriggeringPoint.swImplPolicy, InternalTriggeringPoint.swImplPolicy, [SwDataDefProps.](#page-154-0)[sw](#page-156-1)

const forced implementation such that the running software within the ECU shall not modify it. For example

fixed This data element is fixed. In particular this indicates, that it might also be implemented e.g. as in

measurementPoint The data element is created for measurement purposes only. The data element is never read directly

this unconnection is guaranteed for measurementPoint data elements.

queued The content of the data element is queued and the data element has 'event' semantics, i.e. data

<span id="page-158-1"></span>standard This is applicable for all kinds of data elements. For variable data prototypes the 'last is best'

semantics applies. For parameter there is no specific implementation directive.

<span id="page-158-0"></span>**Table A.74: SwImplPolicyEnum**

*Note* This meta-class represents a specialization of the general Implementation meta-class with respect to the

*Base [ARElement](#page-108-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-127-0)*, *Implementation*, *MultilanguageReferrable*,

behavior [SwcInternalBehavior](#page-159-1) 0..1 ref The internal behavior implemented by this

implemented with the "const" modifier in C. This can be applied for parameters (not for those in

within the ECU software. In contrast to a "standard" data element in an unconnected provide port is,

elements are stored in a queue and all data elements are processed in 'first in first out' order. The queuing is intended to be implemented by RTE Generator. This value is not applicable for parameters.

Implementation.

**Tags:**

5

159 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

\* aggr Allows a definition of the size of the per-instance memory

objects, in this case PerInstanceMemory. **Stereotypes:** atpSplitable; atpVariation

MemorySize.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=perInstanceMemorySize, perInstance

for this implementation. The aggregation of PerInstance MemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

atp.Splitkey=event.shortName, event.variationPoint.short

semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in general not possible.

4

<span id="page-159-1"></span>**Table A.75: SwcImplementation**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-127-0)*, *[InternalBehavior](#page-130-3)*, *Multilanguage*

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Aggregated by [AtomicSwComponentType](#page-113-4)*[.internalBehavior,](#page-114-2) *AtpClassifier*.atpFeature

String 0..1 attr Identify a specific RTE vendor. This information is

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

[VariableDataPrototype](#page-167-0) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

5

160 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-159-2"></span>event [RTEEvent](#page-141-3) \* aggr This is a RTEEvent specified for the particular Swc

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Class* **SwcImplementation**

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

required RTEVendor

<span id="page-159-0"></span>arTypedPer Instance Memory

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

When no SwcExclusiveAreaPolicy is specified for an

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

communication among runnables of the same component. The aggregation of explicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

4

**Tags:**

[VariableDataPrototype](#page-167-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

[VariableDataPrototype](#page-167-0) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

5

161 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

*Class* **SwcInternalBehavior**

Policy

SwcExclusiveArea

exclusiveArea Policy

<span id="page-160-1"></span>explicitInter Runnable Variable

<span id="page-160-0"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps IncludedMode DeclarationGroupSet

[Props](#page-129-1)

<span id="page-160-2"></span>[InstantiationDataDef](#page-129-1)

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

**Stereotypes:** atpSplitable; atpVariation

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

atp.Splitkey=runnable.shortName, runnable.variation

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

4

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

Point.shortLabel

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

<span id="page-161-0"></span>runnable [RunnableEntity](#page-144-0) \* aggr This is a RunnableEntity specified for the particular Swc

5

162 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Class* **SwcInternalBehavior**

<span id="page-161-1"></span>[ParameterData](#page-137-1) [Prototype](#page-137-1)

perInstance Memory

perInstance Parameter

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:** atp.Splitkey=variationPointProxy.shortName

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

**Tags:**

Boolean 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

The System element directly aggregates the elements describing the Software, Mapping and Mapping Constraints; it contains a reference to an ASAM FIBEX description specifying Communication and

*[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-143-2)*, *UploadableDesignElement*,

<span id="page-162-0"></span>**Table A.76: SwcInternalBehavior**

*Note* The top level element of the System Description. The System description defines five major elements: Topology, Software, Communication, Mapping and Mapping Constraints.

5

163 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

*Base [ARElement](#page-108-2)*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*,

**Stereotypes:** atpSplitable

4

*Class* **SwcInternalBehavior**

SwcService Dependency

<span id="page-162-1"></span>[ParameterData](#page-137-1) [Prototype](#page-137-1)

service Dependency

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

*Class* **System**

*Package* M2::AUTOSARTemplates::SystemTemplate

*UploadablePackageElement Aggregated by* [ARPackage](#page-108-1)[.element,](#page-109-1) *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=Systems

Topology.

4

RevisionLabelString 0..1 attr Version number of the Ecu Extract.

fibexElement FibexElement \* ref Reference to ASAM FIBEX elements specifying

ClientIdDefinitionSet \* ref Set of Client Identifiers that are used for inter-ECU

ByteOrderEnum 0..1 attr Defines the byteOrder of the header in ContainerIPdus.

**Tags:**

System.

**Tags:**

**Tags:**

PositiveInteger 0..1 attr Length of the partial networking request release

pncVectorOffset PositiveInteger 0..1 attr Absolute offset (with respect to the NM-PDU) of the

5

164 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

Point.shortLabel

mapping SystemMapping \* aggr Aggregation of all mapping aspects (mapping of SW

client-server communication in the System.

All Fibex Elements used within a System Description shall

atpVariation: In order to describe a product-line, all Fibex

Communication and Topology.

Elements can be optional.

be referenced from the System Element.

**Stereotypes:** atpSplitable; atpVariation

\* ref This reference identifies the InterpolationRoutineMapping

address space for the routing of messages. **Stereotypes:** atpSplitable; atpVariation

Element.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr Collection of J1939Clusters that share a common

vh.latestBindingTime=postBuild

signals, and mapping constraints).

is used for a network-only use-case. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

information vector (in bytes).

atp.Splitkey=fibexElement.fibexElement, fibex

Sets that are relevant in the context of the enclosing

atp.Splitkey=j1939SharedAddressCluster.shortName, j1939SharedAddressCluster.variationPoint.shortLabel

components to ECUs, mapping of data elements to

In order to support OEM / Tier 1 interaction and shared development for one common System this aggregation is atpSplitable and atpVariation. The content of System Mapping can be provided by several parties using different names for the SystemMapping.

This element is not required when the System description

atp.Splitkey=mapping.shortName, mapping.variation

partial networking request release information vector that

is defined in bytes as an index starting with 0.

*Class* **System**

clientId DefinitionSet

containerIPdu HeaderByte Order

ecuExtract Version

interpolation Routine MappingSet

j1939Shared AddressCluster

pncVector Length

InterpolationRoutine MappingSet

J1939SharedAddress

Cluster

0..1 aggr Aggregation of the root software composition, containing

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

Cluster.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

composed of several chapters.

xml.sequenceOffset=-10

atp.Splitkey=swCluster.cpSoftwareCluster, sw

all software components in the System in a hierarchical structure. This element is not required when the System description is used for a network-only use-case.

atpVariation: The RootSwCompositionPrototype can vary.

atp.Splitkey=rootSoftwareComposition.shortName, root SoftwareComposition.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

defining the System. The System documentation can be

atp.Splitkey=systemDocumentation.shortName, system

the first activation of the RunnableEntity triggered by the mapped TimingEvent relative to the periodic activation of the time base of this TimingEvent. Unit: second.

attribute shall be greater than zero.

4

swCluster CpSoftwareCluster \* ref CP Software Clusters of this System

systemVersion RevisionLabelString 0..1 attr Version number of the System Description.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior::RTEEvents *Note* This event is used to start RunnableEntities that shall be executed periodically.

*Referrable*, *[RTEEvent](#page-141-3)*, *[Referrable](#page-143-2) Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-159-1)[event](#page-159-2) *Attribute Type Mult. Kind Note*

*Package* M2::MSR::Documentation::BlockElements::RequirementsTracing

reference target for all Traceables.

<span id="page-164-1"></span>**Table A.77: System**

*Base ARObject*, *AbstractEvent*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-127-0)*, *Multilanguage*

offset TimeValue 0..1 attr The value makes an assumption about the time offset of

**Table A.78: TimingEvent**

<span id="page-164-3"></span>Note that it is expected that its subclasses inherit either from MultilanguageReferrable or from Identifiable. Nevertheless it also inherits from MultilanguageReferrable in order to provide a common

5

165 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-164-2"></span>period TimeValue 0..1 attr Period of timing event in seconds. The value of this

*Note* This meta class represents the ability to be subject to tracing within an AUTOSAR model.

**Tags:**

**Tags:**

Chapter \* aggr Possibility to provide additional documentation while

**Tags:**

*Class* **System**

[RootSwComposition](#page-143-1)

<span id="page-164-0"></span>[Prototype](#page-143-1)

rootSoftware Composition

system Documentation

*Class* **TimingEvent**

*Class Traceable* (abstract)

upstream requirements / constraints. This supports for

ProjectObjectives <- MainRequirements <- Features <-

example the bottom up tracing

RequirementSpecs <- BSW/AI **Tags:** xml.sequenceOffset=20

0..1 aggr This specifies how the unit shall be displayed in

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=50

documents or in user interfaces of tools.The displayName corresponds to the Unit.Display in an ASAM MCD-2MC

The inverse is used for conversion from units to SI Units.

which the unit belongs to. Note that only values with units of the same physical dimensions might be converted.

4

**Table A.79: Traceable**

*Note* This is a physical measurement unit. All units that might be defined should stem from SI units. In order to

x [{unit}] := y \* [{siUnit}] \* factorSiToUnit [[unit]/{siUnit}] + offsetSiToUnit [{unit}]

y {siUnit} := (x\*{unit} - offsetSiToUnit [{unit}]) / (factorSiToUnit [[unit]/{siUnit}]

*Base [ARElement](#page-108-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *Packageable*

For the calculation from SI-unit to the defined unit the factor (factorSiToUnit ) and the offset (offsetSiTo

For the calculation from a unit to SI-unit the reciprocal of the factor (factorSiToUnit ) and the negation of

file.

<span id="page-165-4"></span><span id="page-165-2"></span>[PhysicalDimension](#page-139-0) 0..1 ref This association represents the physical dimension to

<span id="page-165-3"></span>factorSiToUnit Float 0..1 attr This is the factor for the conversion from SI Units to units.

offsetSiToUnit Float 0..1 attr This is the offset for the conversion from and to siUnits.

**Table A.80: Unit**

166 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

<span id="page-165-0"></span>convert one unit into another factor and offset are defined.

trace [Traceable](#page-164-3) \* ref This association represents the ability to trace to

*Class Traceable* (abstract)

*Class* **Unit**

*Package* M2::MSR::AsamHdo::Units

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

Unit ) are applied as follows:

<span id="page-165-1"></span>*Element*, *[Referrable](#page-143-2)*

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

displayName SingleLanguageUnit Names

physical Dimension the offset (offsetSiToUnit ) are applied.

**Tags:** atp.recommendedPackage=Units

*Attribute Type Mult. Kind Note*

*Subclasses* [StructuredReq,](#page-147-3) *TimingConstraint*, TraceableTable, TraceableText

*Class* **UnitGroup**

*Package* M2::MSR::AsamHdo::Units

named "speed".

physical dimension.

*Element*, *[Referrable](#page-143-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Constants

Specification, TextValueSpecification

*Attribute Type Mult. Kind Note*

*Aggregated by* [ARPackage](#page-108-1)[.element](#page-109-1)

*Class ValueSpecification* (abstract)

*Base ARObject*

*Note* This meta-class represents the ability to specify a logical grouping of units.The category denotes the unit

*Base [ARElement](#page-108-2)*, *ARObject*, *CollectableElement*, *[Identifiable](#page-127-0)*, *MultilanguageReferrable*, *Packageable*

unit [Unit](#page-165-0) \* ref This represents one particular unit in the UnitGroup.

*Note* Base class for expressions leading to a value which can be used to initialize a data object.

*Subclasses AbstractRuleBasedValueSpecification*, ApplicationValueSpecification, *CompositeValueSpecification*,

*Aggregated by* ApplicationAssocMapElementValueSpecification.key, ApplicationAssocMapElementValueSpecification.

Deployment.eventReceptionDefaultValue, [VariableDataPrototype](#page-167-0)[.initValue](#page-167-1)

shortLabel Identifier 0..1 attr This can be used to identify particular value specifications

**Table A.82: ValueSpecification**

167 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

ConstantReference, NotAvailableValueSpecification, [NumericalValueSpecification,](#page-136-5) ReferenceValue

value, ArrayValueSpecification.element, CalibrationParameterValue.applInitValue, CalibrationParameter Value.implInitValue, ConstantSpecification.valueSpec, CryptoServiceKey.developmentValue, Diagnostic EnvDataCondition.compareValue, DiagnosticEnvDataElementCondition.compareValue, FieldSenderCom Spec.initValue, ISignal.initValue, ISignal.receptionDefaultValue, ISignal.timeoutSubstitutionValue, NonqueuedReceiverComSpec.initValue, NonqueuedReceiverComSpec.timeoutSubstitutionValue, NonqueuedSenderComSpec.initValue, NvProvideComSpec.ramBlockInitValue, NvProvideComSpec.rom BlockInitValue, NvRequireComSpec.initValue, [ParameterDataPrototype](#page-137-1)[.initValue,](#page-137-5) [ParameterProvideCom](#page-137-2) [Spec.](#page-137-2)[initValue,](#page-138-1) ParameterRequireComSpec.initValue, PersistencyDataRequiredComSpec.initValue, PersistencyKeyValuePair.initValue, PortDefinedArgumentValue.value, PortPrototypeBlueprintInitValue. value, RecordValueSpecification.field, SomeipEventDeployment.eventReceptionDefaultValue, *State ManagementCompareCondition*.compareValue, [SwDataDefProps.](#page-154-0)[invalidValue,](#page-155-3) UserDefinedEvent

<span id="page-166-0"></span>**Table A.81: UnitGroup**

In this way, e.g. country-specific unit systems (CATEGORY="COUNTRY") can be defined as well as

In the same way a group of equivalent units, can be defined which are used in different countries, by setting CATEGORY="EQUIV\_UNITS". KmPerHour and MilesPerHour could such be combined to one group named "vehicle\_speed". The unit MeterPerSec would not belong to this group because it is normally not used for vehicle speed. But all of the mentioned units could be combined to one group

Note that the UnitGroup does not ensure the physical compliance of the units. This is maintained by the

**Tags:** xml.sequenceOffset=20

for human readers, for example elements of a record type.

<span id="page-166-1"></span>system that the referenced units are associated to.

specific unit systems for certain application domains.

**Tags:** atp.recommendedPackage=UnitGroups

*Class* **VariableDataPrototype**

*Referrable*, *[Referrable](#page-143-2)*

[RunnableVariable](#page-160-0)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-114-3)*, *[DataPrototype](#page-119-0)*, *[Identifiable](#page-127-0)*, *Multilanguage*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, BswInternalBehavior.arTypedPerInstance

<span id="page-167-1"></span>initValue [ValueSpecification](#page-166-0) 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.83: VariableDataPrototype**

168 of 168 Document ID 789: AUTOSAR\_CP\_TR\_ModelingShowCases

gives the otherwise generic VariableDataPrototype a dedicated semantics.

<span id="page-167-0"></span>the application software layer. VariableDataPrototype is used in various contexts and the specific context

Memory, BswModuleDescription.providedData, BswModuleDescription.requiredData, BulkNvData Descriptor.bulkNvBlock, *[InternalBehavior](#page-130-3)*[.staticMemory,](#page-131-0) NvBlockDescriptor.ramBlock, NvDataInterface. nvData, [SenderReceiverInterface](#page-147-0)[.dataElement,](#page-147-1) ServiceInterface.event, [SwcInternalBehavior](#page-159-1)[.arTypedPer](#page-159-0) [InstanceMemory,](#page-159-0) [SwcInternalBehavior.](#page-159-1)[explicitInterRunnableVariable,](#page-160-1) [SwcInternalBehavior.](#page-159-1)[implicitInter](#page-160-0)