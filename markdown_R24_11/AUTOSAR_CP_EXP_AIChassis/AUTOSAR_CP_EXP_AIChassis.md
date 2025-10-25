Interfaces of the Chassis Domain

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

published

• Changed Document Status from Final to

<span id="page-0-0"></span>**Document Title** Explanation of Application

**Document Change History**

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

**Document Identification No** 270

Chassis Domain

• Changing Status->state; current, actual -> consolidate after Harmonization with

• Delete old description for Internal state

• Including new "Parking Aid" component

descriptions (for components, interfaces etc.) in the whole document, update of

• Clearing up of obsolete content, which is

• Description of SW-ComponentTirePMon (Tire Pressure Monitoring) inserted (new

• Add reference to Sensor Actuator Design Pattern (in chapter 2.5.4.1)

sensors (in chapter 2.5.4.1)

• Harmonisation of names and

not valid for the next release

• Description of SW-Component DtTqDistbn (Drivetrain Torque Distribution) inserted (new in R4.0)

• Major extensions of the Description SW-Component CrsCtrlAndAcc (Cruise Control and Adaptive Cruise Control) inserted (decomposition missing in R3.0)

• Chassis domain structure outlook including scalability and outlook on

• Update of SW-Components (e.g. Higher-level VSS) inserted

signal qualifer concept

• Legal disclaimer revised

• Legal disclaimer revised

related pictures

in R4.0)

4

Engine

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration • Initial release

Administration • Initial release

2 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Chassis Domain

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Chassis Domain

[1 Purpose of this Document](#page-5-0) 6

[2 Description of terms and concepts](#page-6-0) 7

[3 Architecture Overview](#page-21-0) 22

[4 Description of the Chassis Domain Software Compositions and Components](#page-24-0) 25

[4.1.6 CrsCtrlAndAccObsvrForVehSt \(Cruise Control and ACC Ve-](#page-28-2)

[4.2 Software Component Esc \(Electronic Stability Control\)](#page-29-0) . . . . . . . . . . 30 [4.3 Software Component Ssm \(Stand Still Manager\)](#page-30-0) . . . . . . . . . . . . . 31 [4.4 Software Component Epb \(Electronic Parking Brake\)](#page-30-1) . . . . . . . . . . . 31 [4.5 Software Component Vlc \(Vehicle Longitudinal Control\)](#page-32-0) . . . . . . . . . . 33 [4.6 Software Component Rsc \(Roll Stability Control\)](#page-32-1) . . . . . . . . . . . . . 33 [4.7 Software Component Steer \(Steering System\)](#page-32-2) . . . . . . . . . . . . . . . 33

[4.8 Software Component SteerDrvrAsscSys \(Steering Driver Assistance](#page-34-0)

4 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

[System\)](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[Cruise Control\)](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.1.1 AccSnsrDataFusion \(ACC Sensor Data Fusion\)](#page-27-0) . . . . . . . . 28 [4.1.2 AccObjTarSeln \(ACC Object Target Selection\)](#page-27-1) . . . . . . . . . 28 [4.1.3 CrsCtrlFree \(Free Cruise Control\)](#page-27-2) . . . . . . . . . . . . . . . . 28 [4.1.4 FolwCtrlAndAArbn \(Follow Control and Acceleration Arbitration\)](#page-28-0) 29 [4.1.5 CrsCtrlAndAccStCtrl \(Cruise Control and ACC State Machine\)](#page-28-1) 29

[hicle State Observer\)](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29

[4.1 Software Composition CrsCtrlAndAcc \(Cruise Control and Adaptive](#page-24-1)

[2.1 Axis System](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Definitions](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2.1 Methodology for Optimization of Interface Definition in the](#page-6-3)

[Chassis Domain](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[2.2.1.1 Intended optimization](#page-6-4) . . . . . . . . . . . . . . . . . . 7 [2.2.1.2 Overview of realization possibilities for "flow" and "state"](#page-7-0) 8 [2.2.1.3 Definitions / Explanations](#page-7-1) . . . . . . . . . . . . . . . . 8 [2.2.1.4 Naming consistency rules](#page-9-0) . . . . . . . . . . . . . . . . 10 [2.2.2 Centre of gravity of passenger car](#page-10-0) . . . . . . . . . . . . . . . . 11 [2.2.3 Definition of the car surroundings \(e.g. Used for ACC\)](#page-11-0) . . . . . 12 [2.3 Acronyms and abbreviations](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.4 References](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.5 General remarks](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.5.1 Differences between SW-Components and ECUs](#page-18-1) . . . . . . . 19 [2.5.2 Functional safety](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.5.3 Concept of core-, conditional- and optional- ports](#page-18-3) . . . . . . . 19 [2.5.4 Concept of sensors](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [2.5.4.1 internal state sensors](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [2.5.4.2 Surrounding sensors](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [2.5.5 Limitations](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

**Contents**

Chassis Domain

[4.9 Software Component SteerVehStabyCtrl \(Steering Vehicle Stabilizing](#page-34-1)

[5 Outlook](#page-44-0) 45

5 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

[5.1 Chassis Domain Structure](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [5.2 Scalability](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[Control\)](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [4.9.1 Superposition steering angle actuation](#page-35-0) . . . . . . . . . . . . . 36 [4.9.2 Superposition steering torque actuation](#page-36-0) . . . . . . . . . . . . . 37 [4.10 Software Component Susp \(Suspension System\)](#page-36-1) . . . . . . . . . . . . . 37 [4.11 Software Component TirePMon \(Tire Pressure Monitoring\)](#page-37-0) . . . . . . . . 38 [4.12 Software Component DtTqDistbn \(Drivetrain Torque Distribution\)](#page-38-0) . . . . 39 [4.12.1 Hang-on Coupling](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [4.12.2 Active Differentials](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [4.12.3 Torque Vectoring Device](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [4.13 Software Component SurrndgsSnsr \(Surroundings Sensor\)](#page-42-0) . . . . . . . 43 [4.14 Software Component ChassisSnsr \(Chassis Sensor\)](#page-42-1) . . . . . . . . . . . 43 [4.15 Software Component PrkgAid \(Parking Aid\)](#page-43-0) . . . . . . . . . . . . . . . . 44

Chassis Domain

<span id="page-5-0"></span>**1 Purpose of this Document**

ble [\[1\]](#page-17-2) contents relevant to the Chassis Domain.

This document explains all design decisions that lead to the Application Interface Ta-

6 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Chassis Domain

<span id="page-6-0"></span>**2 Description of terms and concepts**

conflicts.

<span id="page-6-1"></span>**2.1 Axis System**

Standard ISO 8855 [\[2\]](#page-17-3).

<span id="page-6-2"></span>**2.2 Definitions**

**main**

to be decided on project level.

<span id="page-6-4"></span>**2.2.1.1 Intended optimization**

mand, information, ..

Harmonize the use of keywords in names & descriptions for:

• and how to differentiate 'fault', 'failure', 'error', ' state' and 'mode'

This document refers to the formulation of unified Application Inter-faces of the Domain Chassis. The goal is to define and publish functional catalogues of all unified interfaces and functions. This includes interfaces for passenger cars and trucks and also covers driver assistance systems (DAS). The results of the Domain Chassis shall be aligned with the other domains, e.g. Body, Powertrain, Occupant and Pedestrian Safety. The Application Interface Table represents a good basis for this alignment and detection of

The standard coordinate system used by the Chassis Domain refers to the International

Whether a fixed geometry point (e.g. near to the average Centre of Gravity (CoG) of all variants of a vehicle type) is used as a reference point for basic Centre of Gravity has

<span id="page-6-3"></span>**2.2.1 Methodology for Optimization of Interface Definition in the Chassis Do-**

• indication, state, request, mode, consolidate, target, confirmation, demand, com-

7 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Chassis Domain

<span id="page-7-0"></span>**2.2.1.2 Overview of realization possibilities for "flow" and "state"**

**Figure 2.1: Overview of Control Flow v. Signal flow (Chassis Domain)**

• State (physics) (list of 8 definitions), particularly in thermodynamics, statistical

• State (computer science), a unique configuration of information in a program or

• a "working mode", set by commutation via diagnosis, driver or other

• an adjustment of a procedure : can be sometimes considered as request Example: reset of TPMS function => it's more a request than a mode

8 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

**2.2.1.2.1 Control Flow versus Signal Flow**

<span id="page-7-1"></span>**2.2.1.3 Definitions / Explanations**

• The present status of a system or entity:

physics, and dynamical systems and chaos theory

Example: suspension => Comfort or Sport Modes

**2.2.1.3.1 State**

machine

**2.2.1.3.2 Modus**

**2.2.1.3.3 Mode**

• Kind, manner of s.th.

Chassis Domain

• A signal that informs external systems of a relevant state of the system providing the signal. In general, the final destination of the signal is expected to be the

• Set point, set value that an automatic control system, will aim to reach

• Default wording for the target value of a controller

or random. NOTE Do not use: defect, mistake.

• means doesn't work, but is not necessarily the reason

• active intervention at the moment => changed to "intervention" (to be used when a function can be on, but not intervening)

• ISO/WD 26262-1 [\[3\]](#page-18-4): A fault is the cause of an error; it can either be systematic

• ISO/WD 26262-1 [\[3\]](#page-18-4): A failure is the inability (of a component or system) to per-

9 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

**2.2.1.3.4 Indication**

**2.2.1.3.5 Target**

**2.2.1.3.6 Request**

driver or other operator.

**2.2.1.3.7 Meaning of "active":**

Keyword: Intv

• cause / reason

**2.2.1.3.10 Failure:**

form a required function.

**2.2.1.3.9 Fault:**

• it is on => leave as "active"

**2.2.1.3.8 Meaning of "intervention":**

Chassis Domain

**2.2.1.3.11 Error:**

Decision:

• temporary / permanent, same as failure

• Differentiation from State? => Failure is a state!

<span id="page-9-0"></span>**2.2.1.4 Naming consistency rules**

**ments, -Types)**

should also be in the description)

• ISO/WD 26262-1 [\[3\]](#page-18-4): An error is the discrepancy between a computed, observed

**Figure 2.2: Overview of naming consistency rules (domain chassis)**

**2.2.1.4.1 Rules to optimize descriptions (for ports, PortInterfaces & Data Ele-**

• It must be consistent with the LongName (e.g. if "Mode" is in the LongName it

10 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

• Start with a Noun (avoid words "information, indicates, ...")

or measured value or condition and the specified correct value.

• Use failure or fault instead of error based on the definition above

Chassis Domain

• Neither sending nor receiving components should be named (like SSM, ESC).

As opposed to (bad example): Indicates HMI's request for controller tune to

The car's chassis-fixed coordinate system's origin lies in the middle of the Front Axle (FA) see Figure [2.3.](#page-11-1) The car's centre of gravity is defined as the origin of a chassisfree coordinate-system that is positioned relative to the FA co-ordinate system. The

• Roll is positive in a left-hand bend, when the car body tips to the right-hand side.

11 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

orientations of both these co-ordinate systems' axes are defined as follows:

• Pitch is positive when a car is braking and the car body tips forward.

The purpose can be named (e.g. for display to ..)

Description: Driver's requested steering controller tune

LongName: Steering Control Tuning Request

• Positive example taken from AI Table:

<span id="page-10-0"></span>**2.2.2 Centre of gravity of passenger car**

• x is positive to the front of the car.

• y is positive to the left of the car.

• z is positive to the top of the car.

• Yaw is positive in a left-hand bend.

"Steer"- SWC.

With the car moving forward:

Chassis Domain

<span id="page-11-1"></span>**Figure 2.3: Definition of a car's Center of Gravity (CoG)**

The car's surrounding for ACC and predicted course are defined as Figure [2.4](#page-12-0) and

12 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

<span id="page-11-0"></span>**2.2.3 Definition of the car surroundings (e.g. Used for ACC)**

Figure [2.5.](#page-13-0)

Chassis Domain

<span id="page-12-0"></span>**Figure 2.4: Definition of car surrounding for ACC**

13 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Chassis Domain

DplLgt <Core> Distance between the

DplLat <Core> Lateral distance

SpdLgtRel <Core> Longitudinal speed

sensor and the object.

between the center of the sensor and the object.

difference between the ego vehicle and the object.

<span id="page-13-0"></span>**Figure 2.5: Definition of predicted course**

**Record Type Name Long Name Description Name Comment**

attributes detected by surroundings sensors. This information is used e.g. for Adaptive Cruise Control (ACC), but is not limited to this use case only

5

14 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

The Object list for ACC is defined in the following table.

ObjData1 ObjectData Cluster of object

Chassis Domain

DynPpty <Core> Status which indicates

etc).

8855 [\[2\]](#page-17-3). StOfObjMeasd <Core> Status which indicates

only tracked. ObjId <Core> Unique number for

object". SpdLatRel <Opt> Lateral speed difference

the object.

the object. ALatRel <Opt> Lateral acceleration

Width <Opt> Lateral length of the object. Hei <Opt> Vertical length of the

Len <Opt> Longitudinal length of the object. Orntn <Opt> Yaw angle of the object.

to ISO 8855 [\[2\]](#page-17-3). ObjClassn <Opt> Class which indicates

ALgtRel <Opt> Longitudinal

4

5

15 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Chassis Domain

AUTOSAR CP R24-11

the dynamic property of the object (e.g. stationary,moving,

Standing: has never been detected moving.

Stopped: has been detected moving, but is stationary now. Moving: object has absolute speed in any direction. The definition is made according to the earth-fixed axis system as defined in ISO

whether the object was measured in current cycle, or

each object which has been tracked. The object keeps the same ID as long as it is output in the list. When an object dies, the ID can be reused for a new object. When a new object appears, for one cycle the attribute "object is new" is set. ID=0 is reserved for "no

between the ego vehicle and

acceleration difference between the ego vehicle and

difference between the ego vehicle and the object.

object from the ground.

Coordinate system according

vehicle types (e.g. truck, passenger car, etc.)

DataQly <Core> Quality of object data.

DplLgt <Core> Distance between front

DynPpty <Core> Status which indicates

etc).

8855 [\[2\]](#page-17-3). ObjId <Core> Unique number for

object". DplLat <Opt> Lateral distance

SpdLatRel <Opt> Lateral speed difference

the object.

the object. StOfObjMeasd <Opt> Status which indicates

only tracked.

be driven over it.

ObstrcnProblty <Opt> Probability that obstacle

ALgtRel <Opt> Longitudinal

object. SpdLgtRel <Core> Longitudinal speed

4

Cluster of relevant object attributes for Follow Control.

5

16 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

ObjDataRlvForFol-

ObjDataRelevant-ForFollowControl

wCtrl1

Chassis Domain

AUTOSAR CP R24-11

This value decreases if the quality is poor (e.g. because of weather condition, object reflectivity). Scaling will be dependent on type of sensor and signal processing algorithm, therefore requires application of parameters on receiving function side.

edge of the ego vehicle and the

difference between the ego vehicle and the object.

the dynamic property of the object (e.g. stationary, moving,

Standing: has never been detected moving.

Stopped: has been detected moving, but is stationary now. Moving: object has absolute speed in any direction. The definition is made according to the earth-fixed axis system as defined in ISO

each object which has been tracked. The object keeps the same ID as long as it is output in the list. When an object dies, the ID can be reused for a new object. When a new object appears, for one cycle the attribute "object is new" is set. ID=0 is reserved for "no

between the center of the ego vehicle and the object.

between the ego vehicle and

acceleration difference between the ego vehicle and

whether the object was measured in current cycle, or

can not be overrun, or can not

LaneProblty <Opt> Probability of the

CutInProblty <Opt> Probability of the

ObjRlvc <Opt> Measure of the

ObjRlvcUpprLim <Opt> Upper limit of

ObjRlvcLowrLim <Opt> Lower limit of

DstMaxForFolwCtrl

keeps high.

Control (ACC).

Control (ACC).

Control.

4

**Table 2.1: Table Object list for ACC**

17 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Chassis Domain

AUTOSAR CP R24-11

potential target object to be located in the driving corridor, or predicted vehicle course.

potential target object for cutting in the driving corridor, or predicted vehicle course.

plausibility as target object for Adaptive Cruise Control (ACC), which means that this measure increases if LaneProbability

ObjectRelevance. Above this limit the object becomes target object for Adaptive Cruise

ObjectRelevance. Below this limit the object is not the target object for Adaptive Cruise

<Opt> Maximum distance for the relevant object to become the target object for Follow

<span id="page-17-0"></span>**2.3 Acronyms and abbreviations**

**Abbreviation: Description:**

BAS Brake Assist

ABS Antilock Braking System ACC Adaptive Cruise Control

BRWS Basic Rear Wheel Steering

CBC Cornering Brake Control CoG Center of Gravity

DAS Driver Assistance System DTC Regulation of the Drag Torque EBD Electronic Brake Force Distribution

ECU Electronic Control Unit EPB Electronic Parking Brake ESC Electronic Stability Control

HMI Human Machine Interface

NVH Noise, Vibration, Harshness OEM Original Equipment Manufacturer

SSM Stand Still Manager/Management

**Table 2.2: Abbreviations used in the scope of this Document**

<span id="page-17-3"></span>[2] ISO 8855:2011, Road vehicles – Vehicle dynamics and road-holding ability – Vo-

18 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

FA Front Axle HDC Hill Decent Control HHC Hill Hold Control

HW Hardware

RA Rear Axle

SW Software

VM Vehicle Model YRC Yaw Rate Control

<span id="page-17-2"></span>[1] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

<span id="page-17-1"></span>**2.4 References**

cabulary

<https://www.iso.org>

RSC Roll Stability Control SR Situation Recognition

SW-C Software Component TCS Transaction Control System VFB Virtual Function Bus VGR Variable Gear Ratio VLC Vehicle Longitudinal Control

BSTS Basic Steering Torque Superposition BSAS Basic Steering Angle Superposition

Chassis Domain

<span id="page-18-4"></span>[3] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

The definitions of SW-Composition and SW-Component are given in [\[4\]](#page-18-5).

The SW-Components defined below are not to be misunderstood with ECU functional-

For example, an ESC ECU may contain the Esc SW-Component and other components

• Most of the chassis domain signals are considered as safety relevant. It is assumed that in AUTOSAR, reliable methods of communication are available. No

• Note that these values are meant as minimum requirements, i.e. optimization

• Diagnostics, timing, and safety concepts haven't been considered yet in the Chassis Domain. In order to prove that the discussed use cases are safety compliant (in accordance to the definition of the upcoming ISO 26262), a joint

• There is no safety concept provided for active chassis systems. This has to be done on project level. This means that the specified interfaces have to be checked

Within the Chassis Domain, port attributes "core", "cond" and "opt" have been defined, which indicate whether a provider or receiver port is seen today to be more a core or optional interface for the SW-C or its usage is depending on additional conditions. As

19 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

discussion across all application domains will be necessary in the future.

specification of reliable communication is done in the Chassis Domain.

<span id="page-18-5"></span>[4] Requirements on Software Component Template

AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

<span id="page-18-1"></span>**2.5.1 Differences between SW-Components and ECUs**

within the communication layer is possible.

like Ssm SW-Component, SteervehStabyCtrl SW-Component, etc.

to fulfil the safety requirements on each specific project.

<span id="page-18-3"></span>**2.5.3 Concept of core-, conditional- and optional- ports**

<https://www.iso.org>

<span id="page-18-6"></span>[5] Virtual Functional Bus

<span id="page-18-0"></span>**2.5 General remarks**

<span id="page-18-2"></span>**2.5.2 Functional safety**

ities.

AUTOSAR\_CP\_EXP\_VFB

Chassis Domain

all interfaces can be used in different configurations and there is no mandatory usage of single interfaces (see also chapter [3\)](#page-21-0), this is for information purpose only. The attribute is given in the EXCEL version of the Application Interface Table [\[1\]](#page-17-2). This attribute is not used from all Application SW domains and will not appear in the ARXML-File of the

This definition is not consistent with the document AU-TOSAR\_Powertrain\_AI\_Explanation. Information concerning Core/Cond/optional

In the Chassis Domain, a concept of different signal processing levels has been defined

Raw sensor data w/o preprocessing. Not to be used as an interface since these raw signals are hardware dependent. For example YawRate and PitchRate.

Pre-processed sensor data. Model-free. Abstraction of sensor hardware. For

Derived from Base signal(s) according to open AUTOSAR specification (Filtering, offset compensation, model-based plausibility check, etc.). The SW-Compositions should provide standard signals from their sensor information to other SW- Compositions in order to avoid duplication of signal processing algorithms. Please refer to the Application Interface Table [\[1\]](#page-17-2) for definition of standard

Several sensor signals are processed to derive the fused signal. For example

20 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

attributes in the Application Interface Table [\[1\]](#page-17-2) shall be ignored in the R4.0.

Remark1: Chassis Domain used only sender receiver interfaces for sensors.

Remark2: Complex device drivers can also be used to transmit sensor signals.

Application Interfaces. The values of the port attribute are:

• Core provider and receiver ports

<span id="page-19-0"></span>**2.5.4 Concept of sensors**

<span id="page-19-1"></span>**2.5.4.1 internal state sensors**

• Raw signal

• Base signal

• Standard signal

• Fused signal

• Conditional provider and receiver ports

for the chassis Application Interface definitions.

example YawRate and PitchRate.

vehicle speed or body side slip.

signals. For example YawRate and PitchRate.

• Optional provider and receiver ports

Chassis Domain

Only fused signals are standardized. This value is related to the physical output of any

There are some fundamental limitations. These limitations can be listed as follows:

are only used for clarification and have to be treated as "not binding".

• The objective of the Application Interface Table [\[1\]](#page-17-2) is not to make any software architecture proposal. Any architecture shown on any of the AUTOSAR documents

• Interfaces are defined on vehicle related physical values like torques or forces, and not on actuator specific interfaces like current or PWM (Pulse Width Modula-

21 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

<span id="page-20-0"></span>**2.5.4.2 Surrounding sensors**

<span id="page-20-1"></span>**2.5.5 Limitations**

tion) duty cycle.

used sensors. For example Object list.

Chassis Domain

<span id="page-21-0"></span>**3 Architecture Overview**

sis within the AUTOSAR Application Layer.

interconnections, see [\[5\]](#page-18-6).

and Pedestrian Safety and Multimedia, Telematics and HMI.

In the following, a rough explanation of the Chassis Domain is given in the context of the other AUTOSAR Application Domains - Body Electronics, Powertrain, Occupant

The task of Chassis Domain is focused on data description of functional domain Chas-

The SW-Components of the Chassis Domain are shown. These SW-Components may communicate between each other or with other domains, like Body Electronics, Powertrain, Occupant and Pedestrian Safety, HMI, or the basic software. In order to define the Application Interfaces independently of their physical implementation, the Virtual Function Bus (VFB) serves as an abstraction of the AUTOSAR Software Components'

<span id="page-21-1"></span>**Figure 3.1: Chassis Domain overview**

An example of a Chassis Domain structure built from these SW-Components is given in Figure [3.1.](#page-21-1) Based on this structure, the Application Interfaces for single SW-Components have been defined. This structure is an example among many other possible structures. Therefore, this structure is intended to be scalable and different configurations can be derived from this structure. All SW- Components may have their own control- and application specific vehicle models and situation recognitions. Neither all SW-Components have to be present at the same time, nor all interconnections

The implemented structure has to be defined on project level. In the future, more

22 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

between SW-Components have to be used in the given manner.

complex and powerful structures may be used, see Chapter [5.](#page-44-0)

Chassis Domain

<span id="page-22-0"></span>**Figure 3.2: Example of a Chassis Domain Structure**

In Figure [3.2](#page-22-0) the inter domain dependencies between the Chassis Domain and the

**Figure 3.3: Chassis Domain overview (Inter domain dependencies)**

The dependencies from each single SW-Component to the other Application Interfaces

23 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

are listed below and refer to the numbered connections in Figure [3.2.](#page-22-0)

2. Crash prediction and environment information (CrsCtrlAndAcc)

1. Basic driveline settings (CrsCtrlAndAcc)

3. Display and controls (CrsCtrlAndAcc)

other Application Interfaces are depicted.

Chassis Domain

4. Torque management (Vlc)

7. Parking brake display (Ssm)

5. Door, window and trailer status (Ssm)

9. Brake, driving and trailer status (Esc)

11. Driving dynamics (e.g. velocities) (Esc)

13. Door, window and trailer status (Susp)

10. Wheel based torque control (Esc)

12. Display and controls (Esc)

15. Display and controls (Susp)

16. Torque management (DtTqDistbn)

17. Display and controls (DtTqDistbn)

19. Torque information (TirePMon)

20. Display and controls (TirePMon)

21. Power steering load (Steer)

22. Display and controls (Steer)

25. Road wheel angle front (Steer)

26. Activation Button & Feedback (Epb)

18. Environment temperature (TirePMon)

23. Display and controls (SteerVehStabyCtrl)

24. Display and controls (SteerDrvrAsscSys)

24 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

6. Basic driveline settings and park request (Ssm)

8. Basic driveline settings and torque information (Rsc)

14. Basic driveline settings and torque information (Susp)

Chassis Domain

<span id="page-24-0"></span>**4 Description of the Chassis Domain Software**

CrsCtrlAndAcc Cruise Control and Adaptive Cruise Control

SteerDrvrAsscSys Steering Driver Assistance System (DAS) SteerVehStabyCtrl Steering Vehicle Stabilizing Control

TirePMon Tire Pressure Monitoring System

Esc Electronic Stability Control (formerly known as 'ESP')

DtTqDistbn Drivetrain Torque Distribution (formerly known as 'AWD')

**Table 4.1: SW-Composistions and their Components**

<span id="page-24-1"></span>**4.1 Software Composition CrsCtrlAndAcc (Cruise Control and**

The SW-Composition CrsCtrlAndAcc controls the vehicle velocity and distance to vehicles or other obstacles in front of the vehicle down to and from a reference speed until standstill. The used sensor signals can for instance be derived out of a sensor (e.g. radar, lidar or camera). The output of CrsCtrlAndAcc SW-Composition is acceleration command values to Vlc SW-C (ACC definition as in ISO 15622). Stand-alone free cruise control (without follow control) is also considered in the CrsCtrlAndAcc SW-Composition for the current AUTOSAR release. It is located in CrsCtrlAndAcc SW-

In the current AUTOSAR release, the essential SW-Component which provides information relevant to preceding traffic participants to SW-Composition CrsCtrlAndAcc is

25 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Composition in the Chassis Domain rather than within the Powertrain Domain.

CrsCtrlAndAcc SW-Composition is decomposed into SW-Components:

• AccSnsrDataFusion (ACC Sensor Data Fusion)

• AccObjTarSeln (ACC Target Object Selection)

The Chassis Domain contains the following SW-Compositions and Components:

**Compositions and Components**

**SW-Composition Component**

Ssm Stand-still Manager Epb Electronic Parking Brake Vlc Vehicle Longitudinal Control Rsc Roll-Stability Control Steer Steering System

Susp Suspension System

SurrndgsSnsr Surroundings Sensor ChassisSnsr Chassis Sensor PrkgAid Parking Aid

**Adaptive Cruise Control)**

the SW-C SurrndgsSnsr, see section [4.13.](#page-42-0)

• CrsCtrlFree (Free Cruise Control)

Chassis Domain

• FolwCtrlAndAArbn (Follow Control and Acceleration Arbitration)

• CrsCtrlAndAccStCtrl (Cruise Control and ACC State Machine)

functionalities inside the CrsCtrlAndAcc SW-Composition.

sensor data fusion is necessary, see Figure [4.2:](#page-26-0)

• CrsCtrlAndAccObsvrForVehSt (Cruise Control and ACC Vehicle State Observer)

This decomposition, shown in Figure [4.1,](#page-25-0) enables the realization of variable business cases between an OEM and a supplier with different border of responsibility on the

<span id="page-25-0"></span>**Figure 4.1: SW-Composition CrsCtrlAndAcc**

Please note that the number and type of surroundings sensors used for this SW-Composition should be determined at the project level. Additionally, the interface between the SW-C SurrndgsSnsr and the SW-Composition CrsCtrlAndAcc should be defined at project level too. In the current release, an interface on object level has been defined, but there are also other interfaces possible, e.g. on raw signal level. In the current state of the art, only one surroundings sensor is used typically. The SW-Composition in this case might not involve the SW-C AccSnsrDataFusion because no

26 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Chassis Domain

<span id="page-26-0"></span>**Figure 4.2: Example of SW-Composition CrsCtrlAndAcc in case of one SurrndgsSnsr**

In addition, this decomposition is sufficiently flexible to permit the definition of a standalone free cruise control feature without the ACC feature, which is more common for the time being, as shown in Figure [4.3.](#page-27-3) In the case of the stand-alone free cruise control feature only, the CrsCtrlAndAcc SW- Composition consists of the SW-Components:

• CrsCtrlAndAccObsvrForVehSt (Cruise Control and ACC Vehicle State Observer)

Here, if the signal conditioning conducted by the SW-C CrsCtrlAndAccObsvrForVehSt

Therefore, the CrsCtrlAndAcc Application Interface is designed in order to be able to handle these several cases. Note that Figure [4.1,](#page-25-0) Figure [4.2](#page-26-0) and Figure [4.3](#page-27-3) are

27 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

• CrsCtrlAndAccStCtrl (Cruise Control and ACC State Machine)

is not required, it may be removed from a project's SW-Composition.

• CrsCtrlFree (Free Cruise Control)

examples of possible SW-Compositions.

Chassis Domain

<span id="page-27-3"></span>**Figure 4.3: Example of SW-Composition CrsCtrlAndAcc in case of stand-alone free**

This SW-Component has a task to carry out multiple sensor fusion which consolidates all the input information from the SW-C SurrndgsSnsr if several surroundings sensors

The SW-C AccObjTarSeln has the role to select ACC relevant target object(s) and their attributes, which are necessary to control vehicle velocity and the distance to the vehicle in front of the sensing vehicle. Note that ACC relevant target can be several

The SW-C CrsCtrlFree has the role to calculate the target control value of vehicle acceleration according to the set speed provided by the HMI. The task of this SW-C is,

28 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

<span id="page-27-0"></span>**4.1.1 AccSnsrDataFusion (ACC Sensor Data Fusion)**

<span id="page-27-1"></span>**4.1.2 AccObjTarSeln (ACC Object Target Selection)**

objects. The tasks of this SW-C consist of, for example:

• Determination of ACC relevant object(s)

<span id="page-27-2"></span>**4.1.3 CrsCtrlFree (Free Cruise Control)**

• Determination of ACC relevant attributes (e.g. Lane probability)

• Determination of target acceleration for free cruise control

**cruise control**

are involved.

e.g.:

Chassis Domain

In the case of the ACC feature, the output of this SW-Component goes to the SW-C FolwCtrlAndAArbn, and is arbitrated. In the case of the stand-alone free cruise control feature, the output of this component directly goes to the SW-C Vlc (Vehicle

The SW-C FolwCtrlAndAArbn has the role to calculate target control value of vehicle acceleration according to the behaviour of ACC relevant object(s) in front of the sensing vehicle. The other role is to arbitrate the target acceleration values, which are provided from the following control functionality and from the free cruise control functionality.

Note that arbitration between control and driver intervention is handled by the SW-C

The SW-C CrsCtrlAndAccStCtrl has the role to determine the system control mode, which includes system activation status and HMI related information. Since the functionality of this SW-Component may depend on each OEM, AUTOSAR does not standardize its functionality and interfaces beyond the ones defined in the ISO standard 15622. The functionality includes diagnostics or failure detection of the system. The

<span id="page-28-2"></span>**4.1.6 CrsCtrlAndAccObsvrForVehSt (Cruise Control and ACC Vehicle State Ob-**

The SW-C CrsCtrlAndAccObsvrForVehSt has a role to provide information relevant to

• Calculation of ACC specific vehicle dynamics data (e.g. yaw rate, vehicle longitu-

29 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

the own vehicle behaviour. The tasks of this SW-Component consist of, e.g.:

• Prediction of vehicle course based on yaw rate signal

<span id="page-28-0"></span>**4.1.4 FolwCtrlAndAArbn (Follow Control and Acceleration Arbitration)**

• Determination of target acceleration for follow control and standstill

<span id="page-28-1"></span>**4.1.5 CrsCtrlAndAccStCtrl (Cruise Control and ACC State Machine)**

The tasks to be done in this SW-Component are, for example:

• Arbitration of the follow control and free cruise control

tasks of this SW-C consist of, for example:

• Determination of state machine

dinal speed, and so on)

• Diagnostics

**server)**

• Interpretation of driver input through instruments

Longitudinal Control).

Vlc.

Chassis Domain

Note that the predicted vehicle course may be corrected by the SW-C SurrndgsSnsr or the SW-C AccSnsrDataFusion in order to achieve better accuracy with object informa-

The SW-C Esc controls the stability of vehicle motion on the ground plane, by controlling the wheels' longitudinal slip, vehicle yaw rate and vehicle side slip. The used sensor signals among others can for instance be derived out of a sensor cluster, deliv-

In the current AUTOSAR release the SW-C Esc controls applied wheel individual brak-

The SW-C Esc is comprised of at least the following sub-functions, as also shown in:

• DTC Regulation of the Drag Torque (all of these four controlling the longitudinal

• actuator related driver assistance functions (due to performance, NVH reasons)

• arbitration of the ESC-internal controllers and inputs to the actuator SW

30 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

<span id="page-29-0"></span>**4.2 Software Component Esc (Electronic Stability Control)**

ering for example yaw rate and lateral acceleration.

ing forces and/or the total powertrain torque.

• EBD Electronic Brake Force Distribution

• ABS Antilock Braking System

• TCS Traction Control System

• YRC Yaw Rate Control

• SR Situation Recognition

**–** BAS Brake Assist

**–** HDC Hill Decent Control

**–** CBC Cornering Brake Control

**–** HHC Hill Hold Control

• the actuator SW (HW driver)

• VM Vehicle Model

slip)

e.g.

**–** ...

tion.

Chassis Domain

**Figure 4.4: SW-C Esc content**

The SW-Component Ssm manages stand still and supports driver during drive off. It also keeps the vehicle parked (long term, e.g. without a driver in the car, ignition off) and decelerates vehicle under driver request. To achieve this, it relies on the Esc SW-C (service brake) and the Epb SW-C (Parking Brake) by sending them braking requests.

The motivation to create this Ssm SW-C comes from the fact that on vehicles, these

• Interpretation of the driver's wish for the Chassis Domain when pushing the EPB

Current market implementations of the SW-C Epb are comprised of 3 main versions:

**EPB stand-alone**: EPB does not work in conjunction with ESC; minimal number of

31 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

"SSM functions" may be included either in the ESC ECU or the EPB ECU.

<span id="page-30-1"></span>**4.4 Software Component Epb (Electronic Parking Brake)**

• Realizing the requests from Ssm by controlling the EPB actuator.

**EPB master-ESC slave**: the EPB unit controls the ESC as an actuator.

The SW-C Epb controls the parking brake actuator. Its functions are:

button.

interfaces are used to avoid conflicts.

<span id="page-30-0"></span>**4.3 Software Component Ssm (Stand Still Manager)**

Chassis Domain

**ESC master-EPB slave**: the ESC controls the EPB actuator; some backup modes are

Table [4.2](#page-0-0) shows an overview of features that can be realized by typical EPB configurations. All conclusions derived from the following table that are inconsistent with the Application Interface Table [\[1\]](#page-17-2) content should not be considered. This table is just

**Configuration**

SSM (opt. VLC for Dynamic Apply)

ACC -> VLC -> ESC/PTC

EPB -> SSM opt. VLC -> ESC

EPB -> SSM -> ESC/EPB

ACC -> VLC -> SSM -> ESC/EPB

SSM -> ESC/EPB

SSM -> ESC/EPB

SSM -> ESC/EPB

SSM -> EPB or EPB only

**EPB/ESC Cooperation**

I II III

**EPB stand-alone** (or Config I w/ brake actuator failure)

SSM EPB

n/a n/a

EPB -> SSM ->

EPB -> SSM ->

n/a n/a

SSM -> EPB n/a

SSM -> EPB n/a

SSM -> EPB Possibly EPB

Possibly EPB

EPB

EPB

n/a EPB n/a

ESC n/a n/a

SSM -> EPB or EPB only

The AUTOSAR definition of EPB/ESC interfaces supports all 3 variants.

Switch processing and generation of the driver command (apply/release)

deceleration requests from driver assistance systems using hydraulic brake and

hydraulic or mechanical brake in case EPB switch is applied

hydraulic or mechanical brake in case EPB switch is applied while vehicle is in standstill

hydraulic or mechanical brake on request from ACC

driver action on EPB control (e.g. vehicle at stand still and engine or ignition off)

System behaviour in case vehicle starts to move

to mechanical brake apply

actuator-specific features, e.g. re-clamping due to cooling

considering all actuator-specific features, e.g. compensation for

**Table 4.2: List of features of different EPB configurations**

32 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

mechanical brake for

drive-away

unintendly

while driving

valve leakages

down

powertrain

while driving

implemented at EPB Actuator unit in case of ESC fault.

presented here as an illustration.

EPB Driver Request Interpretation

Rolling / Skidding detection /

prevention

**Feature Feature Description**

Active Vehicle Deceleration Arbitration and control of

EPB Dynamic Apply Vehicle deceleration using

EPB Static Apply Hold/park the vehicle using

ACC Stop & Go Hold/park the vehicle using

EPB Drive-away Release Release hydraulic and/or

EPB Auto Apply Automatic application without

EPB Anti-Lock braking Prevention of wheel locking due

Mechanical Actuator Control Force control considering all

Hydraulic Actuator Control Brake torque control

Chassis Domain

**Config I w/ brake ECU or bus failure**

EPB

EPB

<span id="page-32-0"></span>**4.5 Software Component Vlc (Vehicle Longitudinal Control)**

brake-system to achieve this longitudinal acceleration command.

In the current release, the SW-C Vlc gets the longitudinal acceleration command from the SW-C CrsCtrlAndAcc and distributes torque-commands to the powertrain and/or

**Figure 4.5: Overview of the SW-C Vlc**

The goal of the Rsc SW-C is to prevent rollover of the vehicle. For that, it controls the vehicle roll motion, i.e. control of body roll angle, by reducing the lateral forces at the tyres' contact patches. The reduction of these forces can be realized by requesting brake torques from the Esc SW-C and/or by requesting a powertrain torque from the

The three main functions of the Steer SW-C (each one of them to be achieved by a

33 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

• Basic Steering Torque Superposition (BSTS): It provides steer torque to support the driver in steering manoeuvres. This is the assistance torque, i.e. power steer

<span id="page-32-1"></span>**4.6 Software Component Rsc (Roll Stability Control)**

<span id="page-32-2"></span>**4.7 Software Component Steer (Steering System)**

Powertrain Domain via the Esc SW-C.

assist or torque overlay function.

specific actuator) are:

Chassis Domain

• Basic Steering Angle Superposition (BSAS): It provides additional front steer angle to the driver's steering wheel angle to support the driver in steering manoeuvres. This comprises VGR function (Variable Gear Ratio) and "Lead Lag" com-

• Basic Rear Wheel Steering (BRWS): It generates rear road wheel steer angles to

The conversion between pinion angle and the road wheel angle is part of this Steer SW-C. This road wheel angle is provided to other SW-Cs, e.g. Esc SW- C. The Steer SW-C receives requests (either angle or torque requests) from high level steering functions described below. The Steer SW-C arbitrates and dispatches the requests to the

<span id="page-33-0"></span>**Figure 4.6: The complete Steer SW-C and its interfaces**

A possible physical implementation of this architecture can be seen in Figure [4.7](#page-34-2) below.

34 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

pensation functions.

support the driver in steering manoeuvres.

different steering actuators, as shown in Figure [4.6.](#page-33-0)

Chassis Domain

<span id="page-34-2"></span>**Figure 4.7: Possible physical steering architecture**

<span id="page-34-0"></span>**4.8 Software Component SteerDrvrAsscSys (Steering Driver As-**

In the current release, the SteerDrvrAsscSys SW-C is a place-holder for high- level vehicle comfort functions which send requests to the Steer SW-C. The nature of these requests (angle or torque) depends on the steering system(s) onboard the vehicle.

<span id="page-34-1"></span>**4.9 Software Component SteerVehStabyCtrl (Steering Vehicle Sta-**

In the current release, the SW-C SteerVehStabyCtrl is an additional function to the ESC

35 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

stabilizing system, which acts on the active steering actuators

• superposition steering torque actuator (front axle)

• superposition steering angle actuator (front and/or rear axle)

Examples of these high-level steering driver assistance system functions are:

**sistance System)**

• Haptic Feedback Request

**bilizing Control)**

• Lane Keeping

• Parking Aid

Chassis Domain

The intention is to improve the vehicle stability in a more comfortable way than the ESC

Because the functionality in detail depends on the actuator capabilities, which differ from superposition steering angle and torque actuators, the following descriptions of

The intention of using superposition steering angle actuator is to improve the vehicle stability in a more comfortable way than the ESC internal YRC by reducing the driver

tomatic countersteering, when it detects an oversteering situation.

**–** The oversteering control function computes a steering angle request for au-

**–** The function stabilizes the vehicle according to the driver intend and the physical limitations by using the superposition steering angle device.

**–** An oversteering situation is detected from the difference between target yaw

**–** Since steering interventions are more comfortable for the driver, they can be started earlier than brake interventions by ESC and unstable driving situations are controlled easier. This is done as unperceivable to the driver as

**–** When braking or accelerating on a road with friction differences between left and right side (split-µ), an unwanted yaw torque is generated by the unequal wheel forces. This yaw torque is compensated by an automatic counter steering angle intervention requested by the SteerVehStabyCtrl SW-C. This

**–** Since automatic counter steering is faster than counter steering by the driver, a quicker build-up of the yaw torque from the unequal forces can be tolerated. By modifying the parameters of the ESC internal yaw torque build-up

36 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

internal YRC in special driving situations:

the use cases is organized according to the used actuators.

workload in stabilizing the vehicle in special driving situations:

possible and with a minimized loss of velocity.

leads to a largely reduced driver steering effort.

delay, the braking distance can be reduced, too.

<span id="page-35-0"></span>**4.9.1 Superposition steering angle actuation**

rate and measured yaw rate.

• Oversteering support

• Split-µ braking support

• Oversteering support:

• Split-µ support

Chassis Domain

<span id="page-36-0"></span>**4.9.2 Superposition steering torque actuation**

controlled more sophisticated.

The SW-C Susp controls besides others:

• Roll behaviour via suspension

• Semi-active dampers

• Switchable dampers

• Active stabilizers

• The vehicle body ride height (level control)

The different suspension actuators onboard could be:

• Switchable stabilizers (Semi-active stabilizers)

• Over steering

• Split-µ support

feeling of the driver especially in special driving situations:

between target yaw rate and measured yaw rate.

The intention of using superposition steering torque actuation is to improve the vehicle stability in a more comfortable way than the ESC internal YRC and increase the safety

**–** The over steering control function computes a steering torque command to support the driver in counter steering, when it detects an over steering situation. An over steering situation is detected e.g. from the difference

**–** Since steering interventions are more comfortable for the driver, they can be started earlier than brake interventions and unstable driving situations are

**–** When braking or acceleration on a road with friction differences between left and right side (split-µ), the driver has to counter steer against the yaw torque generated by the unequal wheel forces. The split-µ control function computes a steering torque request to support the driver in counter steering.

**–** Since assisted counter steering is faster than counter steering by the driver alone, a quicker build-up of the yaw torque from the unequal wheel forces can be tolerated. By modifying the parameters of the ESC internal yaw

torque build-up delay, the braking distance can be reduced.

<span id="page-36-1"></span>**4.10 Software Component Susp (Suspension System)**

• The vehicle body roll during cornering and straight ahead driving

• Ride control and wheel force control on uneven roads via suspension

37 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

• The vehicle body pitch during braking and acceleration

Chassis Domain

active/switchable **stabilizer** Switchable **spring Body**

yes no partly

For describing the use case Suspension, a unique methodology was established: a feature versus technology matrix, see Table [4.3.](#page-0-0) Figure [4.8](#page-37-1) gives an overview of the

body ride height control no no partly

body pitch control yes no yes body roll control yes yes yes

**Table 4.3: Feature Matrix Suspension**

<span id="page-37-1"></span>**Figure 4.8: Example of the structure of SW-C Susp**

<span id="page-37-0"></span>**4.11 Software Component TirePMon (Tire Pressure Monitoring)**

pressure. Two different methods are known:

receiver.

The goal of the SW-C TirePMon is to monitor and identify a significant loss of tire

38 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

• Direct measuring systems measure the tire-pressure and temperature with a built-in tire or rim sensor and transfer the information via RF transmission to the

semi-active/switchable **damper**

• Switchable springs

• Body level actuator

SW-C Susp.

control

ride control & wheel force

Chassis Domain

AUTOSAR CP R24-11

**level actuator** (only body height control)

• Indirect measuring systems calculate the tire-pressure based on wheel- speed information. The detailed description that follows covers only the indirect systems.

• **Circumference based method**: The tire pressure is a function of the changing

**–** Compares the current circumference of each wheel with a learned default

**–** 30% drop in tire pressure leads to an increase in wheel speed of 0.2% to

**–** Compares the "resonance frequency" (typically around 42 Hz) of each wheel

**–** The TirePMon calibrates (direct measuring systems) the pressure to a preset value or learns (indirect measuring systems) the relative wheel speed

**–** The TirePMon monitors the tire pressure and detects significant loss of tire pressure by direct measuring or comparing the current wheel speed information with the values learned during calibration (indirect measuring systems)

<span id="page-38-0"></span>**4.12 Software Component DtTqDistbn (Drivetrain Torque Distribu-**

The SW-C DtTqDistbn includes control of all propulsion torque distributing active drive train components except engine, gearbox and clutch with manual gearboxes in order

39 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

• **Frequency based method**: The tire pressure is a function of the tire resonance

Physical principals of indirect measuring systems:

with a learned default value

There are two main operation modes:

respectively.

• limited slip differentials

to influence the lateral vehicle dynamics, e.g.

**–** Detection of pressure loss at 1,2 or 3 wheels

**–** Detection of simultaneous pressure loss at all wheels

**–** The driver "resets" the system e.g. due to change of tires

• Combinations of these physical principles are also possible.

differences with nominal tire pressure

circumference.

value

0.5%.

frequency.

• Calibration

• Detection

**tion)**

Chassis Domain

• torque vectoring devices

• basic torque distribution

• traction control

• split-µ support

• yaw rate control

• handling balance

1. Hang-on couplings

2. Active Differentials

<span id="page-39-0"></span>**4.12.1 Hang-on Coupling**

shaft. Its block diagram is shown in Figure [4.10.](#page-40-1)

3. Torque Vectoring Devices

drive train components as smart actuators.

It also includes axle-dependent interventions for single front or rear wheel drives.

Use Cases of DtTqDistbn SW-C to influence the vehicle dynamics:

It does not contain the actuator control. The DtTqDistbn SW-C uses the mentioned

In order to control a variety of drive train components in numerous drive train configu-

<span id="page-39-1"></span>**Figure 4.9: Drivetrain Torque Distribution actuator layout principle**

A hang-on coupling is a speed converter. It transfers a torque from input to output

40 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

rations, interfaces to three basic drive train elements have been defined:

The principle layout of these actuators is show in Figure [4.9.](#page-39-1)

• hang-on couplings

Chassis Domain

<span id="page-40-1"></span>**Figure 4.10: Hang-on coupling**

**–** MCoupl = Mout = f(coupling force, difference velocity)

**–** coupling force limited by clamping force

• Sign convention: from faster to slower shaft, is positive

be controlled electronically or hydraulically.

can vary in time.

<span id="page-40-0"></span>**4.12.2 Active Differentials**

one side to the other.

shaft

• Controls:

• MCoupl can only be applied if there is a speed difference between input and output

**–** For controls, additionally to the current applied coupling force, the "actuator potential" indicates the maximum torque which can (potentially) be transferred and is limited by e.g. overheat, wear, design. This actuator potential

• The range from the output torque is between zero and MIn: Mout/Min = [0, 1]

An active differential is a device to distribute an incoming torque to two output shafts running on different speeds. It usually consists of a bevel gear and a coupling which can be electrically or hydraulically controlled. Its block diagram is shown in Figure [4.11.](#page-40-2)

<span id="page-40-2"></span>**Figure 4.11: Block diagram, Active Differential**

• MDiff is an absolute value of the differential torque between left and right, it can

• In order to transfer a torque from one side to the other, there is a clutch, e.g. on split-µ, the low-µ side will spin. To avoid this, the clutch can transfer a torque from

41 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Chassis Domain

• Prerequisite for the torque transfer with an active differential is a difference of the rotating velocity of both output shafts. Driving ahead, there is a 50%/50%-

distribution to left and right. No torque can be transferred by the clutch.

to be considered on the same level as outputs MOut1,2.

This actuator potential can vary in time.

output shafts. Its block diagram is shown in Figure [4.12.](#page-41-1)

• Sign convention:

force of the clutch.

<span id="page-41-0"></span>**4.12.3 Torque Vectoring Device**

• Torque distribution:

**–** MOut1 = 1/2 ∗ (MIn + MDiff)

**–** MOut2 = 1/2 ∗ (MIn − MDiff)

• Controls:

• Special effects like torque bias ratio, friction losses etc. remain unconsidered.

**–** MDiff coupling torque: from faster to slower side, is always positive

• Because there might be a transfer ratio between input and output shafts, Min has

**–** Consolidated differential torque MDiff = f(clutch force, difference velocity)

**–** Because the differential torque can only be applied if there is a difference velocity, a "maximum torque" indicates the potentially transferable torque if there would be a difference velocity. This torque is limited by the clamping

**–** For controls, additionally to the current applied coupling force and the maximum torque, the "actuator potential" indicates the maximum which can (potentially) be transferred and which is limited by e.g. overheat, wear, design.

As an active differential, a torque vectoring device distributes an incoming torque to two output shafts by means of hydraulic or mechanical devices. In contrast to an active differential, a torque vectoring device "produces" the necessary difference velocities of the shafts internally by means of suitable gearsets. That means, a torque vectoring device can build-up a torque difference even if there is no difference velocity of the

<span id="page-41-1"></span>**Figure 4.12: Block Diagram, Torque Vectoring Device**

42 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Chassis Domain

**–** MOut1 + MOut2 = MIn

**–** MOut1 − MOut2 = MDiff

**–** Differential torque MDiff

can vary in time.

• Sensor signal processing

• Object tracking and clustering

delivered by the SW-C ChassisSnsr.

• Longitudinal/ lateral/ vertical acceleration

The tasks of the SW-Component consist of, e.g.:

• Sensor hardware monitoring (blindness detection)

• Determination of object attributes and classification

• Determination and compensation of sensor misalignment

<span id="page-42-1"></span>**4.14 Software Component ChassisSnsr (Chassis Sensor)**

The SW-C ChassisSnsr provides sensor information to be used among SW-Components in the Chassis Domain. For example, following sensor information are

43 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

controlled

• Controls:

• Sign convention:

**–** 1 = right or front; 2 = left or rear

to be considered on the same level as outputs MOut1,2.

**–** MDiff coupling torque: positive to the right or front

• Because there might be a transfer ratio between input and output shafts, MIn has

• MDiff is an absolute value of the differential torque between 1 and 2, it can be

**–** For controls, additionally to the current applied differential torque, the "actuator potential" indicates the maximum which can (potentially) be transferred and which is limited by e.g. overheat, wear, design. This actuator potential

<span id="page-42-0"></span>**4.13 Software Component SurrndgsSnsr (Surroundings Sensor)**

The SW-C SurrndgsSnsr has the role to provide information on other local traffic participants and on stationary objects with relevance for the ego vehicle motion, as e.g. lane markings. Note that the information on the traffic participants are aimed to be used not only for ACC but also for other potential use cases e.g. occupant safety systems.

Chassis Domain

• Ride height level

• Roll/ pitch angle

rear are shown.

**rear**

• Yaw/ roll/ pitch rate

• Steering wheel angle

• Steering wheel torque

Note that those sensor information could be used in other domains.

<span id="page-43-0"></span>**4.15 Software Component PrkgAid (Parking Aid)**

nals (enums) in a record for each of the 8 segments.

Comment: these sensors belong to the already mentioned internal state sensors.

The SW-C PrkgAid provides the distances to obstacles detected in different park segments measured by ultrasonic sensors. A typical use for ultrasonic sensors is depicted in Figure [4.13:](#page-43-1) relevant park segments for 8 ultrasonic sensors, detection in front and

These distances are highly suitable for other driver assistance functions as use for plausibility checks. The distances are combined with status information of these sig-

<span id="page-43-1"></span>**Figure 4.13: Relevant park segments for 8 ultrasonic sensor detection in front and in**

44 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

Chassis Domain

<span id="page-44-0"></span>**5 Outlook**

<span id="page-44-1"></span>**5.1 Chassis Domain Structure**

This structure consists of three layers:

Vehicle Guidance Coordinator

them to the actuators systems.

• Actuator systems with associated control functions.

tor,

For AUTOSAR Release R4.0 the definition of SW-Cs and Application Interfaces is based on an assumed Chassis Domain Structure as described in chapter [3.](#page-21-0) This structure is an example among many other possible structures and configurations. During AUTOSAR Phase II, several structures have been discussed. An example for a more

<span id="page-44-2"></span>**Figure 5.1: Example of Chassis Domain Structure (Outlook)**

• Vehicle guidance layer including DAS functions and Vehicle Guidance Coordina-

• Vehicle stability layer including Vehicle Dynamics Control functions like RSC, lateral Dynamics control, and Steering VSS and the Vehicle Dynamics Coordinator,

• Goal of the Vehicle Guidance Coordinator is to arbitrate the vehicle longitudinal and lateral trajectory requests from the vehicle guidance functions and distribute

• Sends requests to the Vehicle Dynamics Coordinator and the Powertrain Domain.

45 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

complex and powerful structure has been worked out, see Figure [5.1.](#page-44-2)

Chassis Domain

• Goal of the Vehicle Dynamics Coordinator is to arbitrate the vehicle stabilization requests and distribute them to the actuator systems with their associated control

Also an example of a more complex structure has to cope with a large variety of configurations. Examples for scalability of this structure are given below in Figure [5.2](#page-45-1) to

<span id="page-45-1"></span>**Figure 5.2: Scalability Use Case ESC, Powertrain, and Tire Pressure Monitoring**

46 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

• Use Case: ESC, Powertrain, and Tire Pressure Monitoring (TirePMon)

Vehicle Dynamics Coordinator

• Use Case: Cruise Control

functions

<span id="page-45-0"></span>**5.2 Scalability**

Figure [5.4.](#page-46-0)

Chassis Domain

**Figure 5.3: Scalability Use Case Cruise Control**

<span id="page-46-0"></span>**Figure 5.4: Scalability Use Case Steering DAS Superposition Steering Torque**

47 of 47 Document ID 270: AUTOSAR\_CP\_EXP\_AIChassis

• Use Case: Steering DAS Superposition Steering Torque

Chassis Domain