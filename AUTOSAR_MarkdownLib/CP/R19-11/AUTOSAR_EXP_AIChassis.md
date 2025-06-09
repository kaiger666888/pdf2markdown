terfaces of the Chassis Do-

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

zation with Engine

Changed Document Status from

Changing Status->state; current,

 Add reference to Sensor Actuator Design Pattern (in chapter 2.5.4.1)

 Delete old description for Internal state sensors (in chapter 2.5.4.1)

actual -> consolidate after Harmoni-

1 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Document Change History**

**Document Title** Explanation of Application In-

main

**Date Release Changed by Change Description**

lease Management

Release Management

Release

Release

Release

Release

Management

Management

Management

Management

2019-11-28 R19-11 AUTOSAR Re-

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 270

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

Domain

ponent

lease

Including new "Parking Aid" Com-

Harmonisation of names and de-

 Clearing up of obsolete content, which is not valid for the next re-

Description of SW-Component

ing) inserted (new in R4.0) Description of SW-Component

missing in R3.0)

signal qualifer concept

Legal disclaimer revised

Legal disclaimer revised

Initial Release

Initial release

TirePMon (Tire Pressure Monitor-

DtTqDistbn (Drivetrain Torque Ditribution) inserted (new in R4.0) Major extensions of the Description SW-Component CrsCtrlAndAcc

(Cruise Control and Adaptive Cruise Control) inserted (decomposition

Chassis domain structure outlook

 Update of SW-Components (e.g. Higher-level VSS) inserted

including scalability and outlook on

date of related pictures

scriptions (for components, interfaces etc.) in the whole document, up-

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2009-02-04 3.1.2 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

3 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

1 [Purpose of this Document............................................................................](#page-5-0) 6

2 [Description of Terms and Concepts.............................................................](#page-6-0) 7

2.1 [Axis System...............................................................................................](#page-6-1) 7 2.2 [Definitions..................................................................................................](#page-6-2) 7

2.2.2 [Centre of gravity of passenger car.........................................................](#page-9-0) 10 2.2.3 Definition [of the car surroundings \(e.g. Used for ACC\)](#page-10-0) .......................... 11 2.3 Glossary [..................................................................................................](#page-16-0) 17 2.4 References [..............................................................................................](#page-16-1) 17 2.5 [General remarks......................................................................................](#page-17-0) 18 2.5.1 [Differences between SW-Components and ECUs.................................](#page-17-1) 18 2.5.2 [Functional safety....................................................................................](#page-17-2) 18 2.5.3 [Concept of core-, conditional-](#page-17-3) and optional- ports.................................. 18 2.5.4 Concept of sensors [................................................................................](#page-18-0) 19 2.5.5 [Limitations..............................................................................................](#page-18-1) 19 3 [Architecture Overview................................................................................](#page-20-0) 21

[Domain.....................................................................................................](#page-6-3) 7

2.2.1 [Methodology for Optimization of Interface Definition in the Chassis](#page-6-3) 

4 [Description of the Chassis Domain Software Compositions and](#page-23-0) 

4.1 [Software Composition CrsCtrlAndAcc](#page-23-1) (Cruise Control and Adaptive

Components [..............................................................................................](#page-23-0) 24

[Cruise Control\).........................................................................................](#page-23-1) 24

[Observer\)...............................................................................................](#page-27-2) 28

4.1.1 [AccSnsrDataFusion \(ACC Sensor Data Fusion\)....................................](#page-26-0) 27 4.1.2 [AccObjTarSeln \(ACC Object Target Selection\)......................................](#page-26-1) 27 4.1.3 [CrsCtrlFree \(Free Cruise Control\)..........................................................](#page-26-2) 27 4.1.4 [FolwCtrlAndAArbn \(Follow Control and Acceleration Arbitration\)](#page-27-0) .......... 28 4.1.5 CrsCtrlAndAccStCtrl [\(Cruise Control and ACC State Machine\).............](#page-27-1) 28

4.1.6 [CrsCtrlAndAccObsvrForVehSt \(Cruise Control and ACC Vehicle State](#page-27-2) 

4.2 [Software Component Esc \(Electronic Stability Control\)...........................](#page-27-3) 28 4.3 [Software Component Ssm \(Stand Still Manager\)](#page-28-0) .................................... 29 4.4 [Software Component Epb \(Electronic Parking Brake\)](#page-29-0) ............................. 30 4.5 [Software Component Vlc \(Vehicle Longitudinal Control\)](#page-31-0) ......................... 32 4.6 [Software Component Rsc \(Roll Stability Control\)](#page-31-1) .................................... 32

**Table of Contents**

4 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

4.7 [Software Component Steer \(Steering System\)........................................](#page-31-2) 32

4.9.1 [Superposition steering angle actuation](#page-34-0) .................................................. 35 4.9.2 [Superposition steering torque actuation.................................................](#page-34-1) 35 4.10 Software Component Susp [\(Suspension System\)...................................](#page-35-0) 36 4.11 Software Component TirePMon [\(Tire Pressure Monitoring\)....................](#page-37-0) 38 4.12 [Software Component DtTqDistbn \(Drivetrain Torque Distribution\)](#page-38-0) .......... 39 4.12.1 Hang-on Coupling [..................................................................................](#page-39-0) 40 4.12.2 Active Differentials [.................................................................................](#page-39-1) 40 4.12.3 [Torque Vectoring Device........................................................................](#page-40-0) 41 4.13 [Software Component SurrndgsSnsr \(Surroundings Sensor\)](#page-41-0) ................... 42 4.14 [Software Component ChassisSnsr \(Chassis Sensor\)..............................](#page-41-1) 42 4.15 [Software Component PrkgAid \(Parking Aid\)............................................](#page-42-0) 43 5 Outlook [......................................................................................................](#page-43-0) 44

5.1 Chassis Domain Structure [.......................................................................](#page-43-1) 44 5.2 Scalability [................................................................................................](#page-44-0) 45

System) [...................................................................................................](#page-33-0) 34

[Control\)....................................................................................................](#page-33-1) 34

4.8 [Software Component SteerDrvrAsscSys](#page-33-0) (Steering Driver Assistance

4.9 [Software Component SteerVehStabyCtrl](#page-33-1) (Steering Vehicle Stabilizing

5 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

This document explains all design decisions that lead to the Application Interface Ta-

<span id="page-5-0"></span>**1 Purpose of this Document**

ble [3] contents relevant to the Chassis Domain.

6 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

<span id="page-6-0"></span>**2 Description of Terms and Concepts**

<span id="page-6-1"></span>ment and detection of conflicts.

**2.1 Axis System**

<span id="page-6-3"></span>**2.2 Definitions**

tional Standard ISO 8855.

<span id="page-6-2"></span>has to be decided on project level.

**2.2.1.1 Intended optimization**

command, information, ..

**2.2.1.2.1 Control Flow versus Signal Flow** 

This document refers to the formulation of unified Application Inter-faces of the Domain Chassis. The goal is to define and publish functional catalogues of all unified interfaces and functions. This includes interfaces for passenger cars and trucks and also covers driver assistance systems (DAS). The results of the Domain Chassis shall be aligned with the other domains, e.g. Body, Powertrain, Occupant and Pedestrian Safety. The Application Interface Table represents a good basis for this align-

The standard coordinate system used by the Chassis Domain refers to the Interna-

Whether a fixed geometry point (e.g. near to the average Centre of Gravity (CoG) of all variants of a vehicle type) is used as a reference point for basic Centre of Gravity

**2.2.1** Methodology for Optimization of Interface Definition in the Chassis Domain

indication, state, request, mode, consolidate, target, confirmation, demand,

Harmonize the use of keywords in names & descriptions for:

**2.2.1.2 Overview of realization possibilities for "flow" and "state"**

and how to differentiate 'fault', 'failure', 'error', ' state' and 'mode'

7 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Figure 1: Overview of Control Flow v. Signal flow (Chassis Domain)**

Domain

**2.2.1.3 Definitions / Explanations**

quest

reach

**2.2.1.3.7 Meaning of "active":**

**2.2.1.3.8 Meaning of "intervention":**

mode

The present status of a system or entity:

Example : suspension => Comfort or Sport Modes

program or machine

Kind, manner of s.th.

it is on => leave as "active"

Keyword: Intv

cause / reason

value.

Decision:

 [State \(physics\)](http://en.wikipedia.org/wiki/State_(physics)) (list of 8 definitions), particularly in thermodynamics, statistical physics, and dynamical systems and chaos theory [State \(computer](http://en.wikipedia.org/wiki/State_(computer_science)) [science\),](http://en.wikipedia.org/wiki/State_(computer_science)) a unique configuration of information in a

a "working mode", set by commutation via diagnosis, driver or other

an adjustment of a procedure : can be sometimes considered as re-

 A signal that informs external systems of a relevant state of the system providing the signal. In general, the final destination of the sig-

Set point, set value that an automatic control system, will aim to

active intervention at the moment => changed to "intervention"

(to be used when a function can be on, but not intervening)

 ISO/WD 26262-1: A fault is the cause of an error; it can either be systematic or random. NOTE Do not use: defect, mistake.

ISO/WD 26262-1: A failure is the inability (of a component or sys-

 ISO/WD 26262-1: An error is the discrepancy between a computed, observed or measured value or condition and the specified correct

Use failure or fault instead of error based on the definition above

means doesn't work, but is not necessarily the reason

tem) to perform a required function.

temporary / permanent, same as failure

nal is expected to be the driver or other operator.

Default wording for the target value of a controller

Example: reset of TPMS function => it's more a request than a

**2.2.1.3.1 State**

**2.2.1.3.2 Modus**

**2.2.1.3.3 Mode**

**2.2.1.3.5 Target**

**2.2.1.3.6 Request**

**2.2.1.3.9 Fault:** 

**2.2.1.3.10 Failure:** 

**2.2.1.3.11 Error:** 

**2.2.1.3.4 Indication**

8 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Differentiation from State? => Failure is a state!

Domain

**2.2.1.4 Naming consistency rules**

9 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Figure 2: Overview of naming consistency rules (domain chassis)**

Domain

**2.2.1.4.1 Rules to optimize descriptions**

<span id="page-9-0"></span>**2.2.2 Centre of gravity of passenger car**

 x is positive to the front of the car. y is positive to the left of the car. z is positive to the top of the car.

Yaw is positive in a left-hand bend.

With the car moving forward:

side.

(for ports, PortInterfaces & Data Elements, -Types)

LongName it should also be in the description)

LongName: Steering Control Tuning Request

The car's chassis-fixed coordinate system's origin lies in the middle of the Front Axle (FA) see [Figure 3.](#page-10-1) The car's centre of gravity is defined as the origin of a chassis-free coordinate-system that is positioned relative to the FA co-ordinate system. The orien-

Roll is positive in a left-hand bend, when the car body tips to the right-hand

Pitch is positive when a car is braking and the car body tips forward.

Positive example taken from AI Table:

troller tune to "Steer"- SWC.

tations of both these co-ordinate systems' axes are defined as follows:

Start with a Noun (avoid words "information, indicates …, ")

It must be consistent with the LongName (e.g. if "Mode" is in the

 Neither sending nor receiving components should be named (like SSM, ESC). The purpose can be named (e.g. for display to ..)

Description: Driver's requested steering controller tune

As opposed to (bad example): Indicates HMI's request for con-

10 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

11 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

<span id="page-10-1"></span>**Figure 3: Definition of a car's Centre of Gravity (CoG)**

The car's surrounding for ACC and predicted course are defined as Figure 4 and

<span id="page-10-0"></span>**2.2.3 Definition of the car surroundings (e.g. Used for ACC)**

Figure 5.

Domain

12 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Figure 4: Definition of car surrounding for ACC**

Domain

13 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

1

*Predicted Course*

R

R

**Figure 5: Definition of predicted course**

point of rotation

Domain

AUTOSAR CP R19-11

*R*

-

1

center of gravity

*k*

+

-

R - radius k - curvature

The Object list for ACC is defined in the following table.

attributes detected by surroundings sensors. This information is used e.g. for Adaptive Cruise Control (ACC), but is not limited to this use

case only

**Record Type Name Long Name Description**

ObjData1 ObjectData Cluster of object

14 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

AUTOSAR CP R19-11

the sensor and the object.

between the center of the sensor and the object.

difference between the ego vehicle and the object.

cates the dynamic property of the object (e.g. stationary,moving, etc). Standing: has never been detected moving. Stopped: has been detected moving, but is stationary

Moving: object has absolute speed in any direction. The definition is made according to the earth-fixed axis system as defined in

cates whether the object was measured in current cycle, or only tracked.

each object which has been tracked. The object keeps the same ID as long as it is output in the list. When an object dies, the ID can be reused for a new object. When a new object appears, for one cycle the attribute "object is new" is set. ID=0 is reserved for "no

**Name Comment**

DplLgt <Core> Distance between

DplLat <Core> Lateral distance

SpdLgtRel <Core> Longitudinal speed

DynPpty <Core> Status which indi-

now.

ISO 8855. StOfObjMeasd <Core> Status which indi-

ObjId <Core> Unique number for

object". SpdLatRel <Opt> Lateral speed differ-

ALgtRel <Opt> Longitudinal accel-

object. ALatRel <Opt> Lateral acceleration

Width <Opt> Lateral length of the object. Hei <Opt> Vertical length of the

Len <Opt> Longitudinal length

Orntn <Opt> Yaw angle of the

ObjClassn <Opt> Class which indi-

of the object.

ence between the ego vehicle and the object.

eration difference between the ego vehicle and the

difference between the ego vehicle and the object.

object from the ground.

object. Coordinate system according to ISO 8855.

cates vehicle types (e.g. truck, passenger car, etc.)

DataQly <Core> Quality of object

**Name Comment**

DplLgt <Core> Distance between

SpdLgtRel <Core> Longitudinal speed

DynPpty <Core> Status which indi-

now.

ISO 8855. ObjId <Core> Unique number for

object". DplLat <Opt> Lateral distance

SpdLatRel <Opt> Lateral speed differ-

ALgtRel <Opt> Longitudinal accel-

ObstrcnProblty <Opt> Probability that

object. StOfObjMeasd <Opt> Status which indi-

over it. LaneProblty <Opt> Probability of the

course.

15 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Record Type Name Long Name Description**

ObjDataRelevant-ForFollowControl

Cluster of relevant object attributes for Follow Control.

ObjDataRlvForFol-

wCtrl1

Domain

AUTOSAR CP R19-11

data. This value decreases if the quality is poor (e.g. because of weather condition, object reflectivity). Scaling will be dependent on type of sensor and signal processing algorithm, therefore requires application of parameters on receiving function side.

front edge of the ego vehicle and the object.

difference between the ego vehicle and the object.

cates the dynamic property of the object (e.g. stationary, moving, etc). Standing: has never been detected moving. Stopped: has been detected moving, but is stationary

Moving: object has absolute speed in any direction. The definition is made according to the earth-fixed axis system as defined in

each object which has been tracked. The object keeps the same ID as long as it is output in the list. When an object dies, the ID can be reused for a new object. When a new object appears, for one cycle the attribute "object is new" is set. ID=0 is reserved for "no

between the center of the ego vehicle and the object.

eration difference between the ego vehicle and the

cates whether the object was measured in current cycle, or only tracked.

obstacle can not be overrun, or can not be driven

potential target object to be located in the driving corridor, or predicted vehicle

ence between the ego vehicle and the object.

CutInProblty <Opt> Probability of the

course. ObjRlvc <Opt> Measure of the

ObjRlvcUpprLim <Opt> Upper limit of Objec-

ObjRlvcLowrLim <Opt> Lower limit of Objec-

DstMaxForFolwCtrl <Opt> Maximum distance

Control (ACC).

Control (ACC).

16 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Table Object list for ACC

Domain

AUTOSAR CP R19-11

potential target object for cutting in the driving corridor, or predicted vehicle

plausibility as target object for Adaptive Cruise Control (ACC), which means that this measure increases if LaneProbability keeps high.

tRelevance. Above this limit the object becomes target object for Adaptive Cruise

tRelevance. Below this limit the object is not the target object for Adaptive Cruise

for the relevant object to become the target object for Follow Control.

<span id="page-16-0"></span>**2.3 Glossary**

ABS Antilock Braking System ACC Adaptive Cruise Control

BRWS Basic Rear Wheel Steering

CBC Cornering Brake Control

DAS Driver Assistance System DTC Regulation of the Drag Torque EBD Electronic Brake Force Distribution

ECU Electronic Control Unit EPB Electronic Parking Brake ESC Electronic Stability Control

HDC Hill Decent Control HHC Hill Hold Control

RSC Roll Stability Control SR Situation Recognition

SW-C Software Component TCS Traction Control System VFB Virtual Function Bus VGR Variable Gear Ratio

VLC Vehicle Longitudinal Control

[2] AUTOSAR\_SoftwareComponentTemplate.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate

HMI Human Machine Interface

NVH Noise, Vibration, Harshness OEM Original Equipment Manufacturer

SSM Stand Still Manager/Management

CoG Centre of Gravity

FA Front Axle

HW Hardware

RA Rear Axle

SW Software

VM Vehicle Model YRC Yaw Rate Control

<span id="page-16-1"></span>**2.4 References**

[1] Virtual Functional Bus AUTOSAR\_EXP\_VFB.pdf

[3] Table of Application Interfaces AUTOSAR\_MOD\_AITable.pdf

BSTS Basic Steering Torque Superposition BSAS Basic Steering Angle Superposition

BAS Brake Assist

17 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

<span id="page-17-0"></span>**2.5 General remarks**

**2.5.2 Functional safety**

alities.

<span id="page-17-1"></span>The definitions of SW-Composition and SW-Component are given in [2].

<span id="page-17-2"></span>nents like Ssm SW-Component, SteerVehStabyCtrl SW-Component, etc.

The SW-Components defined below are not to be misunderstood with ECU function-

For example, an ESC ECU may contain the Esc SW-Component and other compo-

Most of the chassis domain signals are considered as safety relevant. It is assumed that in AUTOSAR, reliable methods of communication are available. No specification of reliable communication is done in the Chassis Domain.

Note that these values are meant as minimum requirements, i.e. optimization

Diagnostics, timing, and safety concepts haven't been considered yet in the Chassis Domain. In order to prove that the discussed use cases are safety compliant (in accordance to the definition of the upcoming ISO 26262), a joint

There is no safety concept provided for active chassis systems. This has to be done on project level. This means that the specified interfaces have to be

discussion across all application domains will be necessary in the future.

Within the Chassis Domain, port attributes "core", "cond" and "opt" have been defined, which indicate whether a provider or receiver port is seen today to be more a core or optional interface for the SW-C or its usage is depending on additional conditions. As all interfaces can be used in different configurations and there is no mandatory usage of single interfaces (see also chapter [3\)](#page-20-0), this is for information purpose only. The attribute is given in the EXCEL version of the Application Interface Table [3]. This attribute is not used from all Application SW domains and will not appear in the ARXML-File of the Application Interfaces. The values of the port attribute are:

checked to fulfil the safety requirements on each specific project.

<span id="page-17-3"></span>**2.5.3 Concept of core-, conditional- and optional- ports**

Core provider and receiver ports

 Conditional provider and receiver ports Optional provider and receiver ports

**2.5.1 Differences between SW-Components and ECUs**

within the communication layer is possible.

18 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

THIS DEFINITION IS NOT CONSISTENT WITH THE DOCUMENT AUTOSAR\_POWERTRAIN\_AI\_EXPLANATION. INFORMATION CONCERNING

Domain

CORE/COND/OPTIONAL ATTRIBUTES IN THE APPLICATION INTERFACE TABLE

In the Chassis Domain, a concept of different signal processing levels has been de-

Raw sensor data w/o preprocessing. Not to be used as an interface since these raw signals are hardware dependent. For example YawRate and

Pre-processed sensor data. Model-free. Abstraction of sensor hardware. For

Derived from Base signal(s) according to open AUTOSAR specification (Filtering, offset compensation, model-based plausibility check, etc.). The SW-Compositions should provide standard signals from their sensor information to other SW-Compositions in order to avoid duplication of signal processing algorithms. Please refer to the Application Interface Table [3] for definition of

Several sensor signals are processed to derive the fused signal. For example

Only fused signals are standardized. This value is related to the physical out-

standard signals. For example YawRate and PitchRate.

put of any used sensors. For example Object list.

Remark1: Chassis Domain used only sender receiver interfaces for sensors. Remark2: Complex device drivers can also be used to transmit sensor signals.

[3] SHALL BE IGNORED IN THE R4.0.

fined for the chassis Application Interface definitions.

example YawRate and PitchRate.

vehicle speed or body side slip.

<span id="page-18-0"></span>**2.5.4 Concept of sensors**

**2.5.4.1 internal state sensors** 

Raw signal

PitchRate.

Base signal

Standard signal

Fused signal

<span id="page-18-1"></span>**2.5.5 Limitations**

**2.5.4.2 Surrounding sensors**

19 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

There are some fundamental limitations. These limitations can be listed as follows:

Domain

 The objective of the Application Interface Table [3] is not to make any software architecture proposal. Any architecture shown on any of the AUTOSAR documents are only used for clarification and have to be treated as "not binding". Interfaces are defined on vehicle related physical values like torques or forces, and not on actuator specific interfaces like current or PWM (Pulse Width Mod-

ulation) duty cycle.

20 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

In the following, a rough explanation of the Chassis Domain is given in the context of the other AUTOSAR Application Domains – Body Electronics, Powertrain, Occupant

The task of Chassis Domain is focused on data description of functional domain

The SW-Components of the Chassis Domain are shown. These SW-Components may communicate between each other or with other domains, like Body Electronics, Powertrain, Occupant and Pedestrian Safety, HMI, or the basic software. In order to define the Application Interfaces independently of their physical implementation, the Virtual Function Bus (VFB) serves as an abstraction of the AUTOSAR Software

and Pedestrian Safety and Multimedia, Telematics and HMI.

Chassis within the AUTOSAR Application Layer.

Components' interconnections, see [1].

<span id="page-20-0"></span>**3 Architecture Overview**

21 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

The implemented structure has to be defined on project level. In the future, more

**Figure 6: Chassis Domain overview**

An example of a Chassis Domain structure built from these SW-Components is given in **[Figure 7](#page-21-0)**. Based on this structure, the Application Interfaces for single SW-Components have been defined. This structure is an example among many other possible structures. Therefore, this structure is intended to be scalable and different configurations can be derived from this structure. All SW-Components may have their own control- and application specific vehicle models and situation recognitions. Neither all SW-Components have to be present at the same time, nor all interconnec-

tions between SW-Components have to be used in the given manner.

complex and powerful structures may be used, see Chapter [6.](#page-22-0)

Domain

22 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

cation Interfaces are listed below and refer to the numbered connections in

<span id="page-21-1"></span>**Figure 8: Chassis Domain overview (Inter domain dependencies)**

The dependencies from each single SW-Component to the other Appli-

**Figure 7: Example of a Chassis Domain Structure**

<span id="page-21-0"></span>[Figure 8](#page-21-1) the inter domain dependencies between the Chassis Domain and the other

In

Application Interfaces are depicted.

Domain

[Figure 8.](#page-21-1)

1. Basic driveline settings (CrsCtrlAndAcc)

3. Display and controls (CrsCtrlAndAcc)

5. Door, window and trailer status (Ssm)

9. Brake, driving and trailer status (Esc) 10. Wheel based torque control (Esc) 11. Driving dynamics (e.g. velocities) (Esc)

13. Door, window and trailer status (Susp)

23. Display and controls (SteerVehStabyCtrl) 24. Display and controls (SteerDrvrAsscSys)

16. Torque management (DtTqDistbn) 17. Display and controls (DtTqDistbn) 18. Environment temperature (TirePMon)

19. Torque information (TirePMon) 20. Display and controls (TirePMon) 21. Power steering load (Steer) 22. Display and controls (Steer)

25. Road wheel angle front (Steer) 26. Activation Button & Feedback (Epb)

<span id="page-22-0"></span>6. Basic driveline settings and park request (Ssm)

8. Basic driveline settings and torque information (Rsc)

14. Basic driveline settings and torque information (Susp)

4. Torque management (Vlc)

7. Parking brake display (Ssm)

12. Display and controls (Esc)

15. Display and controls (Susp)

2. Crash prediction and environment information (CrsCtrlAndAcc)

23 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

<span id="page-23-0"></span>**4 Description of the Chassis Domain Software Composi-**

The Chassis Domain contains the following SW-Compositions and Components:

Esc Electronic Stability Control (formerly known as 'ESP')

DtTqDistbn Drivetrain Torque Distribution (formerly known as 'AWD')

<span id="page-23-1"></span>**4.1 Software Composition CrsCtrlAndAcc (Cruise Control and** 

The SW-Composition CrsCtrlAndAcc controls the vehicle velocity and distance to vehicles or other obstacles in front of the vehicle down to and from a reference speed until standstill. The used sensor signals can for instance be derived out of a sensor (e.g. radar, lidar or camera). The output of CrsCtrlAndAcc SW-Composition is acceleration command values to Vlc SW-C (ACC definition as in ISO 15622). Stand-alone free cruise control (without follow control) is also considered in the CrsCtrlAndAcc SW-Composition for the current AUTOSAR release. It is located in CrsCtrlAndAcc SW-Composition in the Chassis Domain rather than within the Powertrain Domain.

In the current AUTOSAR release, the essential SW-Component which provides information relevant to preceding traffic participants to SW-Composition CrsCtrlAndAcc

CrsCtrlAndAcc SW-Composition is decomposed into SW-Components:

 FolwCtrlAndAArbn (Follow Control and Acceleration Arbitration) CrsCtrlAndAccStCtrl (Cruise Control and ACC State Machine)

 AccSnsrDataFusion (ACC Sensor Data Fusion) AccObjTarSeln (ACC Target Object Selection)

functionalities inside the CrsCtrlAndAcc SW-Composition.

CrsCtrlAndAcc Cruise Control and Adaptive Cruise Control

SteerDrvrAsscSys Steering Driver Assistance System (DAS)

SteerVehStabyCtrl Steering Vehicle Stabilizing Control

TirePMon Tire Pressure Monitoring System

**tions and Components**

 Ssm Stand-still Manager Epb Electronic Parking Brake Vlc Vehicle Longitudinal Control

 Rsc Roll-Stability Control Steer Steering System

Susp Suspension System

 SurrndgsSnsr Surroundings Sensor ChassisSnsr Chassis Sensor PrkgAid Parking Aid

**Adaptive Cruise Control)**

is the SW-C SurrndgsSnsr, see section [4.13.](#page-41-0)

CrsCtrlFree (Free Cruise Control)

server)

24 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

CrsCtrlAndAccObsvrForVehSt (Cruise Control and ACC Vehicle State Ob-

This decomposition, shown in [Figure 9,](#page-24-0) enables the realization of variable business cases between an OEM and a supplier with different border of responsibility on the

Domain

25 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Figure 9: SW-Composition CrsCtrlAndAcc**

<span id="page-24-0"></span>Please note that the number and type of surroundings sensors used for this SW-Composition should be determined at the project level. Additionally, the interface between the SW-C SurrndgsSnsr and the SW-Composition CrsCtrlAndAcc should be defined at project level too. In the current release, an interface on object level has been defined, but there are also other interfaces possible, e.g. on raw signal level. In the current state of the art, only one surroundings sensor is used typically. The SW-Composition in this case might not involve the SW-C AccSnsrDataFusion because no

sensor data fusion is necessary, see Figure 10:

.

Domain

26 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Figure 10: Example of SW-Composition CrsCtrlAndAcc in case of one SurrndgsSnsr**

In addition, this decomposition is sufficiently flexible to permit the definition of a stand-alone free cruise control feature without the ACC feature, which is more common for the time being, as shown in [Figure 11.](#page-26-3) In the case of the stand-alone free cruise control feature only, the CrsCtrlAndAcc SW-Composition consists of the SW-

CrsCtrlAndAccObsvrForVehSt (Cruise Control and ACC Vehicle State Ob-

Therefore, the CrsCtrlAndAcc Application Interface is designed in order to be able to handle these several cases. Note that [Figure 9,](#page-24-0) Figure 10 and [Figure 11](#page-26-3) are exam-

CrsCtrlAndAccStCtrl (Cruise Control and ACC State Machine)

Here, if the signal conditioning conducted by the SW-C CrsCtrlAndAccObsvr-ForVehSt is not required, it may be removed from a project's SW-Composition.

Components:

server)

CrsCtrlFree (Free Cruise Control)

ples of possible SW-Compositions.

Domain

27 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

In the case of the ACC feature, the output of this SW-Component goes to the SW-C FolwCtrlAndAArbn, and is arbitrated. In the case of the stand-alone free cruise control feature, the output of this component directly goes to the SW-C Vlc (Vehicle Lon-

The SW-C CrsCtrlFree has the role to calculate the target control value of vehicle acceleration according to the set speed provided by the HMI. The task of this SW-C

<span id="page-26-3"></span><span id="page-26-0"></span>**Figure 11: Example of SW-Composition CrsCtrlAndAcc in case of stand-alone free cruise con-**

This SW-Component has a task to carry out multiple sensor fusion which consolidates all the input information from the SW-C SurrndgsSnsr if several surroundings

The SW-C AccObjTarSeln has the role to select ACC relevant target object(s) and their attributes, which are necessary to control vehicle velocity and the distance to the vehicle in front of the sensing vehicle. Note that ACC relevant target can be several

Determination of ACC relevant attributes (e.g. Lane probability)

Determination of target acceleration for free cruise control

**4.1.1 AccSnsrDataFusion (ACC Sensor Data Fusion)**

**4.1.2 AccObjTarSeln (ACC Object Target Selection)**

objects. The tasks of this SW-C consist of, for example:

<span id="page-26-2"></span>Determination of ACC relevant object(s)

**4.1.3 CrsCtrlFree (Free Cruise Control)**

<span id="page-26-1"></span>sensors are involved.

is, e.g.:

gitudinal Control).

**trol**

Domain

<span id="page-27-0"></span>**4.1.4 FolwCtrlAndAArbn (Follow Control and Acceleration Arbitration)**

tionality. The tasks to be done in this SW-Component are, for example:

Arbitration of the follow control and free cruise control

tem. The tasks of this SW-C consist of, for example:

Determination of state machine

gitudinal speed, and so on)

<span id="page-27-2"></span>Diagnostics

<span id="page-27-3"></span>formation.

:

**Observer)**

Interpretation of driver input through instruments

Prediction of vehicle course based on yaw rate signal

livering for example yaw rate and lateral acceleration.

braking forces and/or the total powertrain torque.

<span id="page-27-1"></span>Vlc.

Determination of target acceleration for follow control and standstill

**4.1.5 CrsCtrlAndAccStCtrl (Cruise Control and ACC State Machine)**

The SW-C FolwCtrlAndAArbn has the role to calculate target control value of vehicle acceleration according to the behaviour of ACC relevant object(s) in front of the sensing vehicle. The other role is to arbitrate the target acceleration values, which are provided from the following control functionality and from the free cruise control func-

Note that arbitration between control and driver intervention is handled by the SW-C

The SW-C CrsCtrlAndAccStCtrl has the role to determine the system control mode, which includes system activation status and HMI related information. Since the functionality of this SW-Component may depend on each OEM, AUTOSAR does not standardize its functionality and interfaces beyond the ones defined in the ISO standard 15622. The functionality includes diagnostics or failure detection of the sys-

**4.1.6 CrsCtrlAndAccObsvrForVehSt (Cruise Control and ACC Vehicle State** 

The SW-C CrsCtrlAndAccObsvrForVehSt has a role to provide information relevant

Calculation of ACC specific vehicle dynamics data (e.g. yaw rate, vehicle lon-

Note that the predicted vehicle course may be corrected by the SW-C SurrndgsSnsr or the SW-C AccSnsrDataFusion in order to achieve better accuracy with object in-

The SW-C Esc controls the stability of vehicle motion on the ground plane, by controlling the wheels' longitudinal slip, vehicle yaw rate and vehicle side slip. The used sensor signals among others can for instance be derived out of a sensor cluster, de-

In the current AUTOSAR release the SW-C Esc controls applied wheel individual

to the own vehicle behaviour. The tasks of this SW-Component consist of, e.g.:

**4.2 Software Component Esc (Electronic Stability Control)**

28 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

The SW-C Esc is comprised of at least the following sub-functions, as also shown in

Domain

BAS

HDC

HHC

- ABS Antilock Braking System - TCS Traction Control System

- YRC Yaw Rate Control - VM Vehicle Model

reasons) e.g.

-

- SR Situation Recognition

- the actuator SW (HW driver)

- EBD Electronic Brake Force Distribution - DTC Regulation of the Drag Torque

…

ABS

EBD CBC

SR VM

(all of these four controlling the longitudinal slip)

- actuator related driver assistance functions (due to performance, NVH

 HDC Hill Decent Control HHC Hill Hold Control

- arbitration of the ESC-internal controllers and inputs to the actuator SW

Signal conditioning **ESC**

Arbitrator

TCS

Actuator SW

**Figure 12: SW-C Esc content**

CBC Cornering Brake Control

YRC

BAS Brake Assist

29 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

The SW-Component Ssm manages stand still and supports driver during drive off. It also keeps the vehicle parked (long term, e.g. without a driver in the car, ignition off) and decelerates vehicle under driver request. To achieve this, it relies on the Esc

<span id="page-28-0"></span>**4.3 Software Component Ssm (Stand Still Manager)**

Domain

SW-C (service brake) and the Epb SW-C (Parking Brake) by sending them braking

The motivation to create this Ssm SW-C comes from the fact that on vehicles, these

Interpretation of the driver's wish for the Chassis Domain when pushing the EPB

Current market implementations of the SW-C Epb are comprised of 3 main versions: EPB stand-alone: EPB does not work in conjunction with ESC; minimal number of

ESC master-EPB slave: the ESC controls the EPB actuator; some backup modes are

[Table 1](#page-29-1) shows an overview of features that can be realized by typical EPB configurations. All conclusions derived from the following table that are inconsistent with the Application Interface Table [3] content should not be considered. This table is just

**Table 1: List of features of different EPB configurations**

<span id="page-29-0"></span>"SSM functions" may be included either in the ESC ECU or the EPB ECU.

**4.4 Software Component Epb (Electronic Parking Brake)**

The SW-C Epb controls the parking brake actuator. Its functions are:

Realizing the requests from Ssm by controlling the EPB actuator.

EPB master-ESC slave: the EPB unit controls the ESC as an actuator.

The AUTOSAR definition of EPB/ESC interfaces supports all 3 variants.

Switch processing and generation of the driver command (apply/release)

requests from driver assistance systems using hydraulic brake and powertrain

mechanical brake in case EPB switch is

mechanical brake in case EPB switch is applied while vehicle is in standstill

mechanical brake on request from ACC

on EPB control (e.g. vehicle at stand still

implemented at EPB Actuator unit in case of ESC fault.

**Description**

Active Vehicle Deceleration Arbitration and control of deceleration

EPB Dynamic Apply Vehicle deceleration using hydraulic or

EPB Static Apply Hold/park the vehicle using hydraulic or

ACC Stop & Go Hold/park the vehicle using hydraulic or

EPB Drive-away Release Release hydraulic and/or mechanical

EPB Auto Apply Automatic application without driver action

applied while driving

brake for drive-away

and engine or ignition off)

requests.

button.

interfaces are used to avoid conflicts.

<span id="page-29-1"></span>presented here as an illustration.

**Feature Feature**

EPB Driver Request Inter-

pretation

30 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Rolling / Skidding detection / System behaviour in case vehicle starts to SSM SSM EPB Possibly

Domain

AUTOSAR CP R19-11

**Configuration I II III**

> **EPB standalone** (or Config I w/ brake actuator failure)

EPB SSM EPB

EPB SSM EPB

SSM EPB

n/a n/a

n/a n/a

SSM EPB n/a

SSM EPB n/a

**Config I w/ brake ECU or bus failure**

EPB

EPB

**EPB/ESC Cooperation**

SSM (opt. VLC for Dynamic Apply)

ACC VLC ESC/PTC

EPB SSM opt. VLC ESC

EPB SSM ESC/EPB

ACC VLC SSM ESC/EPB

> SSM ESC/EPB

> SSM ESC/EPB

SSM EPB or EPB only

prevention move unintendly ESC/EPB EPB

EPB Anti-Lock braking Prevention of wheel locking due to me-

Mechanical Actuator Control Force control considering all actuator-

cooling down

valve leakages

Hydraulic Actuator Control Brake torque control considering all actua-

chanical brake apply while driving

specific features, e.g. re-clamping due to

tor-specific features, e.g. compensation for

31 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

Possibly EPB

AUTOSAR CP R19-11

n/a EPB n/a

ESC n/a n/a

SSM EPB or EPB only

<span id="page-31-0"></span>**4.5 Software Component Vlc (Vehicle Longitudinal Control)**

brake-system to achieve this longitudinal acceleration command.

In the current release, the SW-C Vlc gets the longitudinal acceleration command from the SW-C CrsCtrlAndAcc and distributes torque-commands to the powertrain and/or

32 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

 Basic Steering Torque Superposition (BSTS): It provides steer torque to support the driver in steering manoeuvres. This is the assistance torque, i.e. power steer assist or torque overlay function.

The three main functions of the Steer SW–C (each one of them to be achieved by a

**Figure 13: Overview of the SW-C Vlc**

The goal of the Rsc SW-C is to prevent rollover of the vehicle. For that, it controls the vehicle roll motion, i.e. control of body roll angle, by reducing the lateral forces at the tyres' contact patches. The reduction of these forces can be realized by requesting brake torques from the Esc SW-C and/or by requesting a powertrain torque from the

<span id="page-31-1"></span>**4.6 Software Component Rsc (Roll Stability Control)** 

**4.7 Software Component Steer (Steering System)**

<span id="page-31-2"></span>Powertrain Domain via the Esc SW-C.

specific actuator) are:

Domain

 Basic Steering Angle Superposition (BSAS): It provides additional front steer angle to the driver's steering wheel angle to support the driver in steering manoeuvres. This comprises VGR function (Varia-

Basic Rear Wheel Steering (BRWS): It generates rear road wheel

The conversion between pinion angle and the road wheel angle is part

**Steer**

VehSteerStaby DrvrAsscSteer

Other SW-C

High-level steering arbitration and coordination (SAC)

RPRA

Road to pinion angle Pinion to road angle

Road wheel angle arbitration

ble Gear Ratio) and "Lead Lag" compensation functions.

steer angles to support the driver in steering manoeuvres.

of this Steer SW-C. This road wheel angle is provided to other SW-Cs, e.g. Esc SW-C. The Steer SW-C receives requests (either angle or torque requests) from high level steering functions described below. The Steer SW–C arbitrates and dispatches the requests to the different steering actuators, as

> Internal steering functions (not to be standardised)

shown in

Legend Steering SW

Higher steering function SW-C (e.g.: DAS, Stability)

seen in

Basic Rear Wheel Steering (BRWS)

Low-level steering position arbitration BRWS actuator control

components

VGR

Lead / Lag

VGR

[Figure 15](#page-33-2) below.

[Figure 14.](#page-32-0)

Esc

Hmi

CrsCtlAndAcc

<span id="page-32-0"></span>Susp

33 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Figure 14: The complete Steer SW-C and its interfaces**

Basic Steer Angle Superposition (BSAS)

BSAS actuator control

Low-level steering position coordination

A possible physical implementation of this architecture can be

Domain

AUTOSAR CP R19-11

Basic Steer Torque Superposition (BSTS)

BSTS actuator control

driver torque arbitration

Damping Low-level

Returnability

Inertia comp

Assist

Pulse Generator

Wheel Front Left

Tie Rod (Steering Link)

> Belt Drive

Rack Force

Conc.

Drive

Actuator

(BSTS)

Actuator

(BSTS)

Ang. Pos.

Ang. Pos.

Sensor

Sensor

Steering Lever

Wheel Front Right

Road Wheel Torque

Steering Rack

Dual Pinion Actuator (BSTS)

Pinion Torque

Torque Sensor

Pinion Torque

**Figure 15: Possible physical steering architecture**

<span id="page-33-0"></span>**4.8 Software Component SteerDrvrAsscSys (Steering Driver As-**

In the current release, the SteerDrvrAsscSys SW-C is a place-holder for high-level vehicle comfort functions which send requests to the Steer SW-C. The nature of these requests (angle or torque) depends on the steering system(s) onboard the ve-

Examples of these high-level steering driver assistance system functions are:

<span id="page-33-1"></span>**4.9 Software Component SteerVehStabyCtrl (Steering Vehicle** 

Torque Sensor

Pinion Drive Actuator (BSTS)

Motor Torque

Ang. Pos. Sensor

Pinion Angle

Ang. Pos. Sensor

Pinion Angle

Column Drive Actuator (BSTS)

> Ang. Pos. Sensor

Steering Wheel Angle

f(TAssistsanceTorque)

Motor Torque

Upper Cardan Joint

> Clearance / Torque Modulation

Lower Cardan Joint

> Motor Torque

Steering Wheel Torque

<sup>T</sup> <sup>T</sup>Motor Torque total torque

Torque Sensor

BSAS Actuator

Pos. Sensor (Virt.) Pos. Sensor

X

<span id="page-33-2"></span>f(Ttotal torque,v) <sup>T</sup> <sup>T</sup>AssistsanceTorque DriverTorque

**sistance System)**

 Lane Keeping Parking Aid

**Stabilizing Control)**

Haptic Feedback Request

ESC stabilizing system, which acts on the active steering actuators

superposition steering angle actuator (front and/or rear axle)

Tdelta steering torque v Tabsolute steering torque

Internal Torque Definitions

hicle.

Driver Torque

Sum Steer Angle

Measured Sum Steer Angle

34 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

In the current release, the SW-C SteerVehStabyCtrl is an additional function to the

Domain

AUTOSAR CP R19-11

a g

b

Motor Torque

Virt. Pinion Angle / Virt. Rack Displacement

Motor Torque

Pinion Angle

superposition steering torque actuator (front axle)

<span id="page-34-0"></span>the use cases is organized according to the used actuators.

workload in stabilizing the vehicle in special driving situations:

yaw rate and measured yaw rate.

**4.9.1 Superposition steering angle actuation**

ESC internal YRC in special driving situations:

Oversteering support

Split-µ braking support

Oversteering support:

Split-µ support

ing effort.

<span id="page-34-1"></span>**4.9.2 Superposition steering torque actuation**

safety feeling of the driver especially in special driving situations:

The intention is to improve the vehicle stability in a more comfortable way than the

Because the functionality in detail depends on the actuator capabilities, which differ from superposition steering angle and torque actuators, the following descriptions of

The intention of using superposition steering angle actuator is to improve the vehicle stability in a more comfortable way than the ESC internal YRC by reducing the driver

> - The oversteering control function computes a steering angle request for automatic countersteering, when it detects an oversteering situation. - The function stabilizes the vehicle according to the driver intend and the physical limitations by using the superposition steering angle device. - An oversteering situation is detected from the difference between target

> - Since steering interventions are more comfortable for the driver, they can be started earlier than brake interventions by ESC and unstable driving situations are controlled easier. This is done as unperceivable to

> - When braking or accelerating on a road with friction differences between left and right side (split-µ), an unwanted yaw torque is generated by the unequal wheel forces. This yaw torque is compensated by an automatic counter steering angle intervention requested by the SteerVehStabyCtrl SW-C. This leads to a largely reduced driver steer-

> - Since automatic counter steering is faster than counter steering by the driver, a quicker build-up of the yaw torque from the unequal forces can be tolerated. By modifying the parameters of the ESC internal yaw

torque build-up delay, the braking distance can be reduced, too.

the driver as possible and with a minimized loss of velocity.

35 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

The intention of using superposition steering torque actuation is to improve the vehicle stability in a more comfortable way than the ESC internal YRC and increase the

Domain

- The over steering control function computes a steering torque command to support the driver in counter steering, when it detects an over steering situation. An over steering situation is detected e.g. from the

- Since steering interventions are more comfortable for the driver, they can be started earlier than brake interventions and unstable driving sit-

- When braking or acceleration on a road with friction differences between left and right side (split-µ), the driver has to counter steer against the yaw torque generated by the unequal wheel forces. The split-µ control function computes a steering torque request to support the driver in

- Since assisted counter steering is faster than counter steering by the driver alone, a quicker build-up of the yaw torque from the unequal wheel forces can be tolerated. By modifying the parameters of the ESC internal yaw torque build-up delay, the braking distance can be re-

difference between target yaw rate and measured yaw rate.

uations are controlled more sophisticated.

<span id="page-35-0"></span>**4.10 Software Component Susp (Suspension System)**

Roll behaviour via suspension

The different suspension actuators onboard could be: Semi-active dampers Switchable dampers Active stabilizers

> Switchable springs Body level actuator

<span id="page-35-1"></span> [Figure 16](#page-36-0) gives an overview of the SW-C Susp.

The vehicle body ride height (level control)

Switchable stabilizers (Semi-active stabilizers)

established: a feature versus technology matrix, see [Table 2.](#page-35-1)

The vehicle body pitch during braking and acceleration

 The vehicle body roll during cornering and straight ahead driving Ride control and wheel force control on uneven roads via suspen-

For describing the use case Suspension, a unique methodology was

Over steering

Split-µ support

counter steering.

duced.

The SW-C Susp controls besides others:

sion

36 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Table 2: Feature Matrix Suspension**

Domain

yes yes yes

**Body pitch control**

yes no yes

yes no partly

active/switchable **stabilizer**

no no partly body ride

semi-active/ switchable **damper**

**Ride control & wheel force control**

body roll control

**Body ride height control**

> <span id="page-36-0"></span>Semi-active/ switchable **damper HW**

\*) only body height control

body pitch control

control

ride control & wheel force

height control

37 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

 **Figure 16: Example of the structure of SW-C Susp**

**Arbitration and coordination**

**Susp SW-C**

active/ switchable **stabilizer HW**

**HW-driver SW HW-driver SW HW-driver SW**

Domain

AUTOSAR CP R19-11

Switchable **spring Body level actuator \*)**

> **Body roll control**

switchable **spring HW Body level actuator HW**

<span id="page-37-0"></span>**4.11 Software Component TirePMon (Tire Pressure Monitoring)**

pressure. Two different methods are known:

Physical principals of indirect measuring systems:

- Detection of pressure loss at 1,2 or 3 wheels

wheel with a learned default value

differences with nominal tire pressure

- Detection of simultaneous pressure loss at all wheels

Combinations of these physical principles are also possible.

- The driver "resets" the system e.g. due to change of tires

the receiver.

ing circumference.

value

0.5%.

Calibration

Detection:

nance frequency.

There are two main operation modes:

tems) respectively.

tems.

The goal of the SW-C TirePMon is to monitor and identify a significant loss of tire

 Direct measuring systems measure the tire-pressure and temperature with a built-in tire or rim sensor and transfer the information via RF transmission to

 Indirect measuring systems calculate the tire-pressure based on wheel-speed information. The detailed description that follows covers only the indirect sys-

**Circumference based method:** The tire pressure is a function of the chang-

- Compares the current circumference of each wheel with a learned default

- 30% drop in tire pressure leads to an increase in wheel speed of 0.2% to

- Compares the "resonance frequency" (typically around 42 Hz) of each

- The TirePMon calibrates (direct measuring systems) the pressure to a preset value or learns (indirect measuring systems) the relative wheel speed

- The TirePMon monitors the tire pressure and detects significant loss of tire pressure by direct measuring or comparing the current wheel speed information with the values learned during calibration (indirect measuring sys-

**Frequency based method:** The tire pressure is a function of the tire reso-

38 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Domain

<span id="page-38-0"></span>**4.12 Software Component DtTqDistbn (Drivetrain Torque Distribu-**

The SW-C DtTqDistbn includes control of all propulsion torque distributing active drive train components except engine, gearbox and clutch with manual gearboxes in

It also includes axle-dependent interventions for single front or rear wheel drives.

Use Cases of DtTqDistbn SW-C to influence the vehicle dynamics:

It does not contain the actuator control. The DtTqDistbn SW-C uses the mentioned

In order to control a variety of drive train components in numerous drive train configu-

rations, interfaces to three basic drive train elements have been defined:

The principle layout of these actuators is show in [Figure 17.](#page-38-1)

**tion)**

order to influence the lateral vehicle dynamics, e.g.

- limited slip differentials

- hang-on couplings

- torque vectoring devices

drive train components as smart actuators.

- basic torque distribution

- traction control - split-µ support

- yaw rate control

- handling balance

3. Torque Vectoring Devices

1. Hang-on couplings 2. Active Differentials

39 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

<span id="page-38-1"></span>**Figure 17: Drivetrain Torque Distribution actuator layout principle**

()

Domain

A hang-on coupling is a speed converter. It transfers a torque from input to output

MIn

**Figure 18: Hang-on coupling**

MOut

The range from the output torque is between zero and MIn: Mout/Min = [0, 1]

An active differential is a device to distribute an incoming torque to two output shafts running on different speeds. It usually consists of a bevel gear and a coupling which can be electrically or hydraulically controlled. Its block diagram is shown in [Figure 19.](#page-39-3)

o MCoupl = Mout = f(coupling force, difference velocity)

o coupling force limited by clamping force

MCoupl

<span id="page-39-1"></span>Sign convention: from faster to slower shaft, is positive

MIn

MOut1 MOut2

MDiff

tor potential can vary in time.

be controlled electronically or hydraulically.

<span id="page-39-2"></span>MCoupl can only be applied if there is a speed difference between input and

o For controls, additionally to the current applied coupling force, the "actuator potential" indicates the maximum torque which can (potentially) be transferred and is limited by e.g. overheat, wear, design. This actua-

<span id="page-39-0"></span>**4.12.1 Hang-on Coupling**

output shaft

**4.12.2 Active Differentials**

Controls:

shaft. Its block diagram is shown in [Figure 18.](#page-39-2)

40 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Figure 19: Block diagram, Active Differential**

<span id="page-39-3"></span>MDiff is an absolute value of the differential torque between left and right, it can

Domain

 In order to transfer a torque from one side to the other, there is a clutch, e.g. on split-µ, the low-µ side will spin. To avoid this, the clutch can transfer a

 Prerequisite for the torque transfer with an active differential is a difference of the rotating velocity of both output shafts. Driving ahead, there is a 50%/50%-

distribution to left and right. No torque can be transferred by the clutch.

has to be considered on the same level as outputs MOut1,2.

the clamping force of the clutch.

Special effects like torque bias ratio, friction losses etc. remain unconsidered.

Because there might be a transfer ratio between input and output shafts, MIn

o MDiff coupling torque: from faster to slower side, is always positive

o Consolidated differential torque MDiff = f(clutch force, difference velocity) o Because the differential torque can only be applied if there is a difference velocity, a "maximum torque" indicates the potentially transferable torque if there would be a difference velocity. This torque is limited by

o For controls, additionally to the current applied coupling force and the maximum torque, the "actuator potential" indicates the maximum which can (potentially) be transferred and which is limited by e.g. overheat,

As an active differential, a torque vectoring device distributes an incoming torque to two output shafts by means of hydraulic or mechanical devices. In contrast to an active differential, a torque vectoring device "produces" the necessary difference velocities of the shafts internally by means of suitable gearsets. That means, a torque vectoring device can build-up a torque difference even if there is no difference velocity of the

wear, design. This actuator potential can vary in time.

output shafts. Its block diagram is shown in

MOut2 MOut1

MDiff

MIn

torque from one side to the other.

Sign convention:

<span id="page-40-0"></span>**4.12.3 Torque Vectoring Device**

Controls:

 [Figure 20.](#page-40-1)

<span id="page-40-1"></span>Torque distribution:

 MOut1 = ½\*(MIn + MDiff) MOut2 = ½\*(MIn - MDiff)

41 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

 **Figure 20: Block Diagram, Torque Vectoring Device**

Domain

 MOut1 + MOut2 = MIn MOut1 - MOut2 = MDiff

o Differential torque MDiff

The tasks of the SW-Component consist of, e.g.:

Sensor signal processing

Object tracking and clustering

delivered by the SW-C ChassisSnsr.

 Ride height level Yaw/ roll/ pitch rate Roll/ pitch angle Steering wheel angle Steering wheel torque

Longitudinal/ lateral/ vertical acceleration

tuator potential can vary in time.

Sensor hardware monitoring (blindness detection)

Determination of object attributes and classification

Determination and compensation of sensor misalignment

<span id="page-41-1"></span>**4.14 Software Component ChassisSnsr (Chassis Sensor)**

Note that those sensor information could be used in other domains.

MDiff

controlled

Controls:

tems.

Sign convention:

1 = right or front; 2 = left or rear

Because there might be a transfer ratio between input and output shafts, MIn

is an absolute value of the differential torque between 1 and 2, it can be

o For controls, additionally to the current applied differential torque, the "actuator potential" indicates the maximum which can (potentially) be transferred and which is limited by e.g. overheat, wear, design. This ac-

<span id="page-41-0"></span>**4.13 Software Component SurrndgsSnsr (Surroundings Sensor)**

The SW-C SurrndgsSnsr has the role to provide information on other local traffic participants and on stationary objects with relevance for the ego vehicle motion, as e.g. lane markings. Note that the information on the traffic participants are aimed to be used not only for ACC but also for other potential use cases e.g. occupant safety sys-

has to be considered on the same level as outputs MOut1,2.

MDiff coupling torque: positive to the right or front

42 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

Comment: these sensors belong to the already mentioned internal state sensors.

The SW-C ChassisSnsr provides sensor information to be used among SW-Components in the Chassis Domain. For example, following sensor information are

Domain

<span id="page-42-0"></span>**4.15 Software Component PrkgAid (Parking Aid)**

nals (enums) in a record for each of the 8 segments.

front and rear are shown.

rear outer left park segment

rear inner left park segment

> rear inner right park segment

> > rear outer right park segment

The SW-C PrkgAid provides the distances to obstacles detected in different park segments measured by ultrasonic sensors. A typical use for ultrasonic sensors is depicted in Figure 21: relevant park segments for 8 ultrasonic sensors, detection in

These distances are highly suitable for other driver assistance functions as use for plausibility checks. The distances are combined with status information of these sig-

mm

43 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Figure 21: Relevant park segments for 8 ultrasonic sensor detection in front and in rear**

Domain

front inner right park seg-

front inner left park segment

mm

ment front outer

front outer left park segment

right park segment

For AUTOSAR Release R4.0 the definition of SW-Cs and Application Interfaces is based on an assumed Chassis Domain Structure as described in chapter [3.](#page-20-0) This structure is an example among many other possible structures and configurations. During AUTOSAR Phase II, several structures have been discussed. An example for

a more complex and powerful structure has been worked out, see [Figure 22.](#page-43-2)

<span id="page-43-0"></span>**5 Outlook**

<span id="page-43-1"></span>**5.1 Chassis Domain Structure**

<span id="page-43-2"></span>This structure consists of three layers:

Actuator systems with associated control functions.

tor,

44 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

**Figure 22: Example of Chassis Domain Structure (Outlook)**

Vehicle guidance layer including DAS functions and Vehicle Guidance Coordina-

 Vehicle stability layer including Vehicle Dynamics Control functions like RSC, lateral Dynamics control, and Steering VSS and the Vehicle Dynamics Coordinator,

Domain

 Goal of the Vehicle Guidance Coordinator is to arbitrate the vehicle longitudinal and lateral trajectory requests from the vehicle guidance functions and distribute

Sends requests to the Vehicle Dynamics Coordinator and the Powertrain Domain.

 Goal of the Vehicle Dynamics Coordinator is to arbitrate the vehicle stabilization requests and distribute them to the actuator systems with their associated control

Also an example of a more complex structure has to cope with a large variety of configurations. Examples for scalability of this structure are given below in [Figure 23](#page-44-1) to

Use Case: ESC, Powertrain, and Tire Pressure Monitoring (TirePMon)

Vehicle Guidance Coordinator

Vehicle Dynamics Coordinator

<span id="page-44-0"></span>functions

**5.2 Scalability**

[Figure 25.](#page-45-0)

them to the actuators systems.

45 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

<span id="page-44-1"></span>**Figure 23: Scalability Use Case ESC, Powertrain, and Tire Pressure Monitoring**

Domain

Use Case: Cruise Control

46 of 46 Document ID 270: AUTOSAR\_EXP\_AIChassis - AUTOSAR confidential -

<span id="page-45-0"></span>**Figure 25: Scalability Use Case Steering DAS Superposition Steering Torque**

**Figure 24: Scalability Use Case Cruise Control** 

Use Case: Steering DAS Superposition Steering Torque

Domain