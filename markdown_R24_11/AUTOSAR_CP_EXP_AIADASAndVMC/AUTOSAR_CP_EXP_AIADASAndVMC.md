Explanation of Application

motion control

**Document Change History**

Interface of AD/ADAS vehicle

• No content changes

• No content changes

ADAS Application

Appendix B

• Initial release

limit

1 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

and function description

• Add Appendix A and revision of

• Add Curvature request interface

• Expand ADAS function scope: ACC to include standstill, LKA to remove speed

• Add interface list as appendix

• Add definition of PLN2 and VMC1

• Revision of Functional description of

• Revision of ADAS Manager functions

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 988

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-4-0) 5

[2 Description of Terms and Concepts](#page-5-0) 6

[3 Related Documentation](#page-15-0) 16

[4 Architecture Overview](#page-16-0) 17

[5 Description of the Chassis Domain Software Compositions and Components for](#page-26-0)

[VMC Architecture implementation](#page-26-0) 27

[5.1 VMC Architecture as new SW-Components](#page-26-1) . . . . . . . . . . . . . . . . 27

[6.1 Appendix A: Outage of ADAS Application](#page-29-1) . . . . . . . . . . . . . . . . . 30 [6.1.1 Premise](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[6.1.2 Classification of information regarding ADAS Application out-](#page-29-3)

3 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

[6.1.3 Interface signal listed in Interface list](#page-30-0) . . . . . . . . . . . . . . . 31

[ages](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[6 Appendix](#page-29-0) 30

[4.1 Functional Structure](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.1.1 ADAS Application](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.1.2 ADAS-MGR](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.1.3 Vehicle-MGR](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.4 Actuator](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.2 Interface](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.3 Scalability](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.3.1 ACC](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.3.2 AEB](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.3.3 LKA](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[2.1 Axis System](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Definitions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2.1 Centre of gravity of passenger car](#page-6-1) . . . . . . . . . . . . . . . . 7 [2.2.2 Polar coordinate system](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . 8 [2.2.3 Vehicle acceleration/propulsive force direction](#page-7-1) . . . . . . . . . 8 [2.2.4 Cant direction](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.5 Steering wheel angle](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.6 Road Variables](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.7 Curvature request](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.8 Definition of the car surroundings](#page-11-0) . . . . . . . . . . . . . . . . 12 [2.3 Acronyms and Abbreviations](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.4 General remarks](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.4.1 Limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.4.2 Sensor signals](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.4.3 Functional Safety](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.4.4 Assumption for ADAS Application](#page-14-4) . . . . . . . . . . . . . . . . 15

**Contents**

[6.1.4 Interface signals not covered by the description](#page-30-1) . . . . . . . . . 31 [6.2 Appendix B: Interface list](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

4 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

This document explains the pattern for architecture of the Vehicle Motion Control Interface and its software components, as well as the design decisions that leads to an update of the Application Interface within Chassis Domain, as depicted in Figure [1.1.](#page-4-1)

models Plant models

<span id="page-4-1"></span>**Figure 1.1: Scope of this document**

The scope of the vehicle control functions in this document is "Implementation of ADAS requirements" only. The document will focus on a recommended signal cascading architecture for ADAS function (particularly for ACC, AEB and LKA functions), for which new SW-Components will be created. For other chassis components, including vehicle

The purpose of defining the architecture (functional structure, I/F) in this document is to improve customer convenience in function development and development efficiency in non-competitive areas by achieving the ease of function update/change, the ease of

5 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

stabilization controls (ABS/TCS, etc.), refer to [\[1,](#page-15-1) AUTOSAR\_EXP\_AIChassis].

[4.1.2] ADAS-MGR (AMG)

Fusion Actuators

Scope: Vehicle control functions

[4.1.3] Vehicle-MGR (VMG)

[4.1.4]

<span id="page-4-0"></span>**1 Introduction**

ADAS

Sensors Applications

design and verification and the ease of mutual understanding.

[4.1.1] ADAS

Environmental

<span id="page-5-0"></span>**2 Description of Terms and Concepts**

for basic Centre of Gravity has to be decided on project level.

basis for this alignment and detection of conflicts.

<span id="page-5-1"></span>**2.1 Axis System**

This document refers to the formulation of unified Application Interfaces of the Domain Chassis in the frame of a specific pattern implementation of Advanced Driver Assistance Systems (ADAS) with a specific Vehicle Motion Control interface. The results of the Domain Chassis shall be aligned with the other domains, e.g. Body, Powertrain, Occupant and Pedestrian Safety. The Application Interface Table represents a good

The standard coordinate system used by the Chassis Domain refers to the International Standard [\[2,](#page-15-2) ISO 8855]. Whether a fixed geometry point (e.g. near to the average Centre of Gravity (CoG) of all variants of a vehicle type) is used as a reference point

6 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

<span id="page-6-0"></span>**2.2 Definitions**

With the car moving forward:

<span id="page-6-1"></span>**2.2.1 Centre of gravity of passenger car**

• x is positive to the front of the car

• y is positive to the left of the car

• z is positive to the top of the car

• Yaw is positive in a left-hand bend

The car's chassis-fixed coordinate system's origin lies in the middle of the Front Axle (FA) see Figure [2.1.](#page-6-2) The car's centre of gravity is defined as the origin of a chassisfree coordinate system that is positioned relative to the FA coordinate system. The

• Roll is positive in a left-hand bend, when the car body tips to the right-hand side

<span id="page-6-2"></span>**Figure 2.1: Definition of a car's Centre of Gravity (CoG)**

7 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

orientations of both these coordinate systems' axes are defined as follows:

• Pitch is positive when a car is braking and the car body tips forward

<span id="page-7-0"></span>**2.2.2 Polar coordinate system**

The polar coordinate system is defined as follows:

• With the vehicle moving forward, φ is positive in the counter clockwise direction

r +

Top view

(Same as Cartesian coordinate system)

**Figure 2.2: Polar coordinates system**

**Figure 2.3: Plus, or minus sign of vehicle acceleration/propulsive force**

8 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

+ φ

<span id="page-7-1"></span>**2.2.3 Vehicle acceleration/propulsive force direction**

+

Deceleration is expressed as negative value.

Lateral

+

Longitudinal

+ Cant (Same as roll)

**Figure 2.4: Plus, or minus sign of cant**

**Figure 2.5: Plus, or minus sign of steering wheel angle**

9 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

(Same as yaw)

+ -

<span id="page-8-0"></span>**2.2.4 Cant direction**

<span id="page-8-1"></span>**2.2.5 Steering wheel angle**

+

Yaw angle

Road curvature +

Centre of the lane

**Figure 2.6: Variables of road**

10 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

Right edge of the lane

<span id="page-9-0"></span>**2.2.6 Road Variables**

+

Offset

Left edge of the lane

Based on the desired trajectory from vehicle position, calculate corresponding curva-

**Figure 2.7: Curvature request**

Path curvature request is defined relative to the trajectory on a fixed point, which unless

11 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

<span id="page-10-0"></span>**2.2.7 Curvature request**

otherwise stated, is the CoG.

ture request.

<span id="page-11-0"></span>**2.2.8 Definition of the car surroundings**

**Figure 2.8: Definition of car surrounding for ACC**

12 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

**Figure 2.9: Definition of predicted course**

13 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

<span id="page-13-0"></span>**2.3 Acronyms and Abbreviations**

terms and abbreviations within AUTOSAR.

**Abbreviation / Acronym: Description:**

ACL Acceleration ACT Actuator

BAS Brake Assist BRK Brake

ABS Antilock Braking System ACC Adaptive Cruise Control

BRWS Basic Rear Wheel Steering

CBC Cornering Brake Control

DAS Driver Assistance System DTC Regulation of the Drag Torque EBD Electronic Brake Force Distribution

ECU Electronic Control Unit EPB Electronic Parking Brake ESC Electronic Stability Control

HDC Hill Decent Control HHC Hill Hold Control

LKA Lane Keep Assist

RSC Roll Stability Control SR Situation Recognition

SW-C Software Component TCS Traction Control System VFB Virtual Function Bus VGR Variable Gear Ratio

VM Vehicle Model

VLC Vehicle Longitudinal Control

14 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

VMC Vehicle Motion Control VSS Vehicle State Sensors YRC Yaw Rate Control

HMI Human Machine Interface

NVH Noise, Vibration, Harshness OEM Original Equipment Manufacturer

SSM Stand Still Manager/Management

CoG Centre of Gravity

FA Front Axle

HW Hardware I/F Interface

MGR Manager

PT Powertrain RA Rear Axle

STR Steering SW Software

ADAS Advance Driver Assistance System AEB Autonomous Emergency Braking

BSTS Basic Steering Torque Superposition BSAS Basic Steering Angle Superposition

Please also refer to [\[3,](#page-15-3) AUTOSAR\_TR\_Glossary] for explanation of commonly used

The logical architectures proposed do not restrict the development or products of com-

• Pre-processed signal: Pre-processed sensor data. Abstraction of sensor hard-

• Fused signal: Several sensor signals are processed to generate a fused signal

Raw signals (raw data) should not be used as standard I/F because they are hardware

Most ADAS domain signals are considered as relevant to safety. It is assumed that in this document, reliable methods of communication are available. No specification of

Dynamic design and safety concepts are not considered in this document. In order to prove that the discussed use cases are safety compliant (in accordance with the definition of [\[4,](#page-15-4) ISO 26262], [\[5,](#page-15-5) ISO 21448], etc.), studies across all applicable domains

This document applies the architecture to three ADAS Applications (ACC, AEB, and

• LKA: Applies to lane keeping assist functions on highways or motorways in ideal grip condition (e.g., low wheel slips, low accelerations, exact condition that qualify

15 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

• ACC: Applies to all vehicle speed ranges including standstill condition.

In ADAS, signals of different processing levels are handled for I/F definition.

• Raw signal: Raw sensor data without pre-processing

communication methods is provided in this document.

<span id="page-14-4"></span>**2.4.4 Assumption for ADAS Application**

will be necessary, and these must be performed at the project level.

Assumptions for these three applications are shown below:

• AEB: Does not include restarting after stopping.

as "ideal grip" can be project specific if necessary).

<span id="page-14-0"></span>**2.4 General remarks**

panies or organizations participating in AUTOSAR.

<span id="page-14-1"></span>**2.4.1 Limitations**

<span id="page-14-2"></span>**2.4.2 Sensor signals**

<span id="page-14-3"></span>**2.4.3 Functional Safety**

ware

dependent.

LKA).

[\[6,](#page-15-6) "JASPAR Standards Document: ST-AVI-1"] is also used as a reference for this

<span id="page-15-2"></span>[2] ISO 8855:2011, Road vehicles – Vehicle dynamics and road-holding ability – Vo-

<span id="page-15-1"></span>[1] Explanation of Application Interfaces of the Chassis Domain

<span id="page-15-4"></span>[4] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-15-5"></span>[5] ISO/PAS 21448:2019 – Road vehicles – Safety of the intended functionality

<span id="page-15-6"></span>[6] JASPAR Standards Document: ST-AVI-1 – AD/ADAS Vehicle Motion Control In-

16 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

<span id="page-15-0"></span>**3 Related Documentation**

AUTOSAR\_CP\_EXP\_AIChassis

AUTOSAR\_FO\_TR\_Glossary

terface Specification Ver. 3.01

<https://www.jaspar.jp/en>

document.

cabulary

<span id="page-15-3"></span>[3] Glossary

<https://www.iso.org>

<https://www.iso.org>

<https://www.iso.org>

This document defines the vehicle control functions for ADAS in four layers. (Thick

A MGR layer is set for each ADAS and actuator system and the I/F between each layer is standardized in order to loosen the relationship between the ADAS Applications and Actuators, and reduce the effect that adding or changing functions for one element has on another. For example, the effect of adding or changing a function for the ADAS system can be absorbed in the ADAS-MGR layer. ADAS-MGR can communicate with Vehicle-MGR via the standardized I/F, which reduces the effects on subsequent functions. Also, it can make it easier to add and/or change actuators without drastically affecting the Vehicle-MGR; the reduction in interdependency can also simplify func-

The whole ADAS architecture consists of the four layers above, ADAS Sensor layer and Fusion layer. Examples of ADAS Sensors include vision sensors (e.g., camera), radar, and LiDAR. ADAS Sensors monitor the vehicle surroundings and send raw signals (raw data) or pre-processed signals to the Fusion layer. The Fusion layer fuses signals from each sensor to recognize surrounding conditions. The recognition results are sent to

This document does not cover ADAS Sensors and Fusion layers that do not have a direct I/F with vehicle control, as described in Figure [1.1.](#page-4-1) As a general rule, where

17 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

possible, interaction between the actuators is avoided in the VMC architecture.

<span id="page-16-0"></span>**4 Architecture Overview**

4. Domain Actuators (+ related Domain Sensors)

<span id="page-16-1"></span>**4.1 Functional Structure**

bordered frame in Figure [4.1\)](#page-17-0).

tional safety analysis of the system.

the ADAS Application layer.

1. ADAS Application

2. ADAS-MGR

3. Vehicle-MGR

**PLN PL**a**N**

PLN1 PLN2

[4.1.1] ADAS Application

VMC1 VMC2

[4.1.3] Vehicle-MGR (VMG)

[4.1.4] Actuator Powertrain Brake Steering Sensors

<span id="page-17-0"></span>**Figure 4.1: Functional architecture of vehicle control**

**Table 4.1: Main I/Fs between layers**

18 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

[4.1.2] ADAS-MGR (AMG)

ACL2 STR2 BRK2 VSS2

ACL1 BRK1 STR1

PLN1 I/F from ADAS Application layer to ADAS-MGR layer PLN2 I/F from ADAS-MGR layer to ADAS Application layer VMC1 I/F from ADAS-MGR layer to Vehicle-MGR layer VMC2 I/F from Vehicle-MGR layer to ADAS-MGR layer

ACL1 I/F from Vehicle-MGR layer to Actuator layer (Powertrain) ACL2 I/F from Actuator layer (Powertrain) to Vehicle-MGR layer BRK1 I/F from Vehicle-MGR layer to Actuator layer (Brake) BRK2 I/F from Actuator layer (Brake) to Vehicle-MGR layer STR1 I/F from Vehicle-MGR layer to Actuator layer (Steering) STR2 I/F from Actuator layer (Steering) to Vehicle-MGR layer VSS2 I/F from Actuator layer (Sensor) to Vehicle-MGR layer

**VMC V**ehicle **M**otion **C**ontrol **ACL AC**ce**L**eration **BRK BR**a**K**e **STR ST**ee**R**ing

**VSS V**ehicle **S**tate **S**ensors

**Term**

ADAS Sensors

Fusion

Table [4.1](#page-17-1) shows the main I/Fs between layers.

<span id="page-17-1"></span>**I/F Explanation**

<span id="page-18-0"></span>**4.1.1 ADAS Application**

ACC State Management (ON/OFF/STANDBY)

ACC Failure Diagnosis

<span id="page-18-2"></span>**Function**

and/or comfort.

ACC Acceleration Req. Calculation

The functions of the ADAS Application are shown in Figure [4.2](#page-18-1) and Table [4.2.](#page-18-2)

AEB State Management

AEB

Acceleration Req. Calculation

(ON/OFF)

AEB Failure Diagnosis

to ADAS-MGR from ADAS-MGR

<span id="page-18-1"></span>**Figure 4.2: ADAS Application functions**

Based on a driver assist request via a user interface, such as a switch and/or recognition sensor information, each ADAS Application requests as individual kinematic plan (longitudinal acceleration/deceleration, Curvature request, etc.) for complying with regulation as well as securing safety

Each ADAS Application performs failure detection and function stop judgement, manages the

Each ADAS Application acts based on status of the ADAS Application selected by ADAS-MGR.

**Table 4.2: Functional description of ADAS Application**

19 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

Driver SW input Recognition sensor info.

internal state, and takes actions according to the internal state.

vehicle motion control AUTOSAR CP R24-11

> LKA Curvature request, Requirement Calculation

LKA State Management

(ON/OFF) LKA Failure Diagnosis

<span id="page-19-0"></span>**4.1.2 ADAS-MGR**

acceleration

requirement

acceleration

<span id="page-19-2"></span>**Function**

The functions of the ADAS-MGR are shown in Figure [4.3](#page-19-1) and Table [4.3.](#page-19-2)

from ADAS Application to ADAS Application

status

override ・Generate target longitudinal

・Complement target longitudinal

・Determine upper and lower limit torque for steering assist according to each application

Arbitrate ADAS Application

・Prioritize and select request longitudinal acceleration

・Judgement of driver

Acknowledgement/notific ation of ADAS Application

・Discrimination among ADAS Applications

to Vehicle-MGR from Vehicle-MGR

<span id="page-19-1"></span>**Figure 4.3: ADAS-MGR functions**

ADAS-MGR arbitrates individual requested kinematic plans from each ADAS Application and in-

ADAS-MGR requests Vehicle-MGR for arbitration mode of the requested kinematic plan (including

ADAS-MGR judges the override by the drivers acceleration/braking/steering maneuver based on the vehicle state, and informs each ADAS Application of the results of arbitration of the kinematic

ADAS-MGR provides ADAS Application with judgement element info for its halt. At this time, information from various Sensors and Actuators that cause halt (e.g. seating sensor information, engine reliability information, etc.) is abstracted into information that does not depend on a specific system configuration (e.g. occupant state, drive system state, etc.), and is communicated to ADAS Applications.(\* Supplementary explanation of this function is described in Chapter [6.1](#page-29-1)

**Table 4.3: Functional description of ADAS-MGR**

20 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

tegrates ADAS kinematic plan for securing safety and/or comfort.

preparations for the kinematic plan) and driver operations.

plan request and the selected ADAS Application.

Appendix A: Outage of ADAS Application)

vehicle motion control AUTOSAR CP R24-11

Info provision to ADAS

・Judgement element info for ADAS Application

・Actuator's operational

・Driver's operation info

Application:

state info

halt

<span id="page-20-0"></span>**4.1.3 Vehicle-MGR**

・Driving feedback controller

Realizing ADAS Application requirements

・Braking feedback controller

・Steering feedback

Torque Distribution PT

driver operation request.

and BRK

<span id="page-20-2"></span>**Function**

The functions of the Vehicle-MGR are shown in Figure [4.4](#page-20-1) and Table [4.4.](#page-20-2)

from ADAS-MGR to ADAS-MGR

controller Vehicle sensor status

to each Actuator from each Actuator from each vehicle Sensor

<span id="page-20-1"></span>**Figure 4.4: Vehicle-MGR functions**

Vehicle-MGR calculates/distributes the motion request (driving, braking, steering) for the Actuator

Vehicle-MGR requests each Actuator for the arbitration mode between the motion request and

Vehicle-MGR informs ADAS-MGR of the vehicle status based on each Actuator system status

**Table 4.4: Functional description of Vehicle-MGR**

21 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

Notification actuator system availability for ADAS request

Actuator status interpretation

・Stability control

・PT, BRK, STR failure

Change dimension for ACT target value

・Driving acceleration ・Braking acceleration

system in order to realize the kinematic plan requested by ADAS-MGR.

and momentum sensing information that have been processed if needed.

・Yaw rate

vehicle motion control AUTOSAR CP R24-11

interpretation

Processing and normalization of vehicle sensor info. ・Generate vehicle speed for display

<span id="page-21-0"></span>**4.1.4 Actuator**

<span id="page-21-1"></span>**Function**

ation.

MGR.

a) Powertrain

Accelerator pedal

b) Brake

Brake pedal

Table [4.5](#page-21-1) shows a functional description of an Actuator system.

pedal, brake pedal, holding steering wheel).

The Actuator system consists of following sub-systems.

Arbitration of driving

torque/force

Arbitration of braking

torque

Actuator system realizes vehicle motion request (driving, braking, steering) based on driver oper-

Actuator system notifies Vehicle-MGR of ON/OFF information about driver operation (accelerator

**Table 4.5: Functional description of Actuator system**

force

**Figure 4.5: Powertrain system functions**

force

**Figure 4.6: Brake system functions**

22 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

Realization of braking

from Vehicle-MGR to Vehicle-MGR

Realization of driving

PT capability information and fail

diagnostic

Brake capability information and fail

diagnostic

from Vehicle-MGR to Vehicle-MGR

Actuator system notifies Vehicle-MGR of status of Actuator system (driving, braking, steering).

Actuator system notifies Vehicle-MGR of information about vehicle momentum.

Actuator system realizes vehicle motion request (driving, braking, steering) from Vehicle-MGR. Each Actuator system realizes vehicle motion request based on arbitration request from Vehicle-

STR capability information and fail

diagnostic

Arbitration of steering Realization of steering

For details, please refer to Chapter [6.2](#page-31-0) Appendix B: Interface list.

angle

**Figure 4.7: Steering system functions**

23 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

from Vehicle-MGR to Vehicle-MGR

c) Steering

Steering wheel

<span id="page-22-0"></span>**4.2 Interface**

ACC

Use cases of applying this architecture to ACC, AEB, and LKA are shown below. The I/F or functions to be used can be selected to enable the scalability of this architecture even when combining multiple ADAS Applications or adding Applications in the future.

PLN1 PLN2

[4.1.1] ADAS Application

VMC1 VMC2

[4.1.3] Vehicle-MGR (VMG)

[4.1.4] Actuator

Powertrain Brake Steering Sensors

<span id="page-23-2"></span>**Figure 4.8: Use case: ACC**

24 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

[4.1.2] ADAS-MGR (AMG)

ACL2 STR2 BRK2 VSS2

【legend】

func. I/F Used I/F

Used function

Not used function

Not used I/F I/F func.

ACL1 BRK1 STR1

<span id="page-23-0"></span>**4.3 Scalability**

<span id="page-23-1"></span>**4.3.1 ACC**

Figure [4.8](#page-23-2) shows a use case that uses ACC only.

AEB

<span id="page-24-0"></span>**4.3.2 AEB**

Figure [4.9](#page-24-1) shows a use case that uses AEB only.

PLN1 PLN2

[4.1.1] ADAS Application

VMC1 VMC2

[4.1.3] Vehicle-MGR (VMG)

[4.1.4] Actuator

Powertrain Brake Steering Sensors

<span id="page-24-1"></span>**Figure 4.9: Use case: AEB**

25 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

[4.1.2] ADAS-MGR (AMG)

ACL2 STR2 BRK2 VSS2

【legend】

func. I/F Used I/F

Not used I/F I/F func.

ACL1 BRK1 STR1

vehicle motion control AUTOSAR CP R24-11

Used function

Not used function

LKA

<span id="page-25-0"></span>**4.3.3 LKA**

Figure [4.10](#page-25-1) shows a use case that uses LKA only.

PLN1 PLN2

[4.1.1] ADAS Application

VMC1 VMC2

[4.1.3] Vehicle-MGR (VMG)

[4.1.4] Actuator

Powertrain Brake Steering Sensors

**Figure 4.10: Use case: LKA**

26 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

[4.1.2] ADAS-MGR (AMG)

ACL2 STR2 BRK2 VSS2

【legend】

func. I/F Used I/F

<span id="page-25-1"></span>Not used I/F I/F func.

ACL1 BRK1 STR1

vehicle motion control AUTOSAR CP R24-11

Used function

Not used function

<span id="page-26-0"></span>**5 Description of the Chassis Domain Software**

**Compositions and Components for VMC**

introduced through the Application Interfaces (Figure [5.1](#page-26-2) and Figure [5.2\)](#page-27-0).

The implementation of ADAS functionalities within the Chassis Domain was already

<span id="page-26-2"></span>**Figure 5.1: Chassis Domain Overview**

27 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

**Architecture implementation**

<span id="page-26-1"></span>**5.1 VMC Architecture as new SW-Components**

<span id="page-27-0"></span>**Figure 5.2: Example of a Chassis Domain Structure**

In addition, as mentioned in the example of Chapter 5.1 of [\[1,](#page-15-1) AU-TOSAR\_EXP\_AIChassis], several structures can be discussed to arrange the global

<span id="page-27-1"></span>**Figure 5.3: Example of a dedicated structure of existing AI Chassis domain components**

28 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

**for ADAS purpose**

architecture of the functional components, as in following example (Figure [5.3\)](#page-27-1):

The understanding of the VMC architecture should also be interpreted as another Chassis Domain structure, for which each layer of the VMC architecture can or cannot

**Figure 5.4: New Example of VMC Structure (left) compared to Example of Chassis Do-**

The scope of this document is limited only to the definition of the interfaces between the SW-Components that comprise the VMC architecture: ADAS, AMG, VMG and (existing) Actuators/Sensors. Therefore, the content of each components is left up to project convenience and the way the existing SW-Components is integrated in VMC architecture is not defined in this document. However, in case the VMC architecture is implemented along the existing SW-Components in AI Chassis domain, it will be

• limit the information flow from currently existing Chassis Domain SW-C ports

• consider arbitration gates that will be defined through new SW-Components.

29 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

be composed of other existing Chassis Domain SW-Components.

**Sensors**

**AMG**

**ACC AEB LKA**

**ADAS**

**VMG**

**Actuator**

**train Brake Steering**

**main Structure (right)**

**Power**

needed to:

<span id="page-29-0"></span>**6 Appendix**

<span id="page-29-2"></span>**6.1.1 Premise**

tion halt.

<span id="page-29-1"></span>**6.1 Appendix A: Outage of ADAS Application**

judgment is placed in the ADAS-MGR layer.

Various ADAS Applications are required to stop (or degenerate) its functionality in the event of an abnormality in the ADAS system or under situation that occupants cannot safely use the ADAS function, and so on. Since the stop judgment conditions and stop timing of ADAS Applications differ depending on each application, it is necessary to secure flexibility in application design. From this point of view, this document assumes that the stop judgment function of the ADAS Application is placed in each ADAS Application, and the information providing function that is the judgment material for the stop

<span id="page-29-3"></span>**6.1.2 Classification of information regarding ADAS Application outages**

Figure [6.1](#page-29-4) shows an example of classification of information related to ADAS Applica-

<span id="page-29-4"></span>**Figure 6.1: Classification example of information on ADAS Application halt**

30 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

<span id="page-30-0"></span>**6.1.3 Interface signal listed in Interface list**

Interface list for those shown in Figure [6.2.](#page-30-2)

The interface signals based on the classification examples in Figure [6.1](#page-29-4) are shown in

<span id="page-30-2"></span>**Figure 6.2: Target Interface signal listed in Interface list**

The Interface signals associated with the information classifications excluded from the Interface table in Figure [6.2](#page-30-2) were judged that it was not appropriate to define the standard Interface signal in this Working Group. This is because they are out of scope of this document (see Chapter [1\)](#page-4-0) and ADAS Application's detail behavior differs depending on each OEM company in spite of the same ADAS Application (e.g., ACC, AEB, LKA). However, from the viewpoint of facilitating the addition and modification of functions, which is the aim of this document, it is recommended for OEM companies to define Interface signals based on the same viewpoint within OEM even for excluded information classifications. Below is an example of the definition of Interface signals

**Figure 6.3: Occupants state**

31 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

<span id="page-30-1"></span>**6.1.4 Interface signals not covered by the description**

based on the information classification of "Occupants state".

**source**

**Output** 

ACC AMG m/s^2 init value:0

ACC AMG - 0: Invalid

ACC AMG - 0: Not requested

AEB AMG - 0: Not requested

LKA AMG - 0:Invalid

AMG ACC AEB LKA

AMG ACC AEB LKA

AMG ACC AEB LKA

AMG ACC AEB

AMG ACC AEB LKA

AMG ACC AEB

Indicates a positive value during

Indicates a negative value during

Defined as a value that can be realized within \*\* msec

Defined as a value that can be realized within \*\* msec

acceleration

deceleration

AEB AMG m/s^2 init value:0

AEB AMG - 0: Invalid

•• PROTECTED 関係者外秘#

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

guarantees ACC performance

Indicates whether the ACC target acceleration is valid or invalid

3 〇 ACC status ACC status Indicates the ACC control status ACC AMG - 0: OFF

Indicates whether the ACC standstill control is requested or not

guarantees AEB performance

Indicates whether the AEB target acceleration is valid or invalid

7 〇 AEB status AEB status Indicates the AEB control status AEB AMG - 0: OFF

Indicates whether the AEB standstill control is requested or not

9 PLN1-10 〇 LKA request LKA target curvature Indicates the LKA target curvature LKA AMG 1/m init value:0

Indicates whether the LKA target curvature is valid or invalid

11 〇 LKA status LKA status Indicates the LKA control status LKA AMG - 0:OFF

Indicates the presence or absence of override operation (drive) to stop the AD / ADAS driving support function

Indicates the presence or absence of override operation (braking) to stop the AD / ADAS driving support function

Indicates the presence or absence of override operation (steering) to stop the AD / ADAS driving support function

Driver required acceleration calculated from accelerator pedal operation

Indicates the acceleration required by the driver brake operation

Indicates the upper limit for the powertrain acceleration capability that can be realized as motion control

Indicates the lower limit for the powertrain acceleration capability that can be realized as motion control

Indicates the PT internal status required for coordinating the entire

Indicates the BRK system internal status required for coordinating the entire ADAS system

**Figure 6.4: PLN1, PLN2 (1)**

32 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

ADAS system

<span id="page-31-0"></span>**6.2 Appendix B: Interface list**

2 〇 ACC status ACC target acceleration

4 〇 ACC request ACC standstill control

6 〇 AEB status AEB target acceleration

8 〇 AEB request AEB standstill control

10 〇 LKA request LKA target curvature

1 〇 〇 〇 Driver operation

2 〇 〇 〇 Driver operation

3 〇 〇 〇 Driver operation

4 〇 〇 Driver requested

5 〇 Driver request braking

6 〇 Powertrain acceleration

7 〇 Powertrain acceleration

9 〇 〇 〇 PT system reliability

10 〇 〇 BRK system reliability

1 PLN1-2 〇 ACC request ACC target acceleration Indicates the target acceleration that

request

request

(Drive)

(Braking)

(Steering)

acceleration

acceleration

information

information

capability upper limit

capability lower limit

validity information

5 PLN1-6 〇 AEB request AEB target acceleration Indicates the target acceleration that

validity information

validity information

**PLN1**

**PLN2 (1)**

vehicle motion control AUTOSAR CP R24-11

**dest. Unit Range of expressions**

1: Valid init value:0

1: STANDBY 2: ON init value:0

1: Requested init value:0

1: Valid init value:0

1: Requested init value:0

1:STANDBY 2:ON init value:0

1:Valid init value:0

- 0:Indefinite 1:Not operate 2:Operate init value:0

- 0:Indefinite 1:Not operate 2:Operate init value:0

- 0:Indefinite 1:Not operate 2:Operate init value:0

m/s^2 init value:0

- 0: Initializing 1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0 \*Handled as a set with the state transition diagram

- 0: Initializing 1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0 \*Handled as a set with the state transition diagram

AMG AEB m/s^2 init value:0

AMG ACC m/s^2 init value:0

AMG ACC m/s^2 init value:0

1: 2: ON (Standby) 3:Warning 4:Deceleration preparation (+ Warning) 5:Soft deceleration (+ Warning) 6:Strong deceleration (+ Warning) 7:Vehicle stop hold init value:0

**source**

AMG AEB LKA

AMG ACC AEB LKA

AMG ACC AEB LKA

AMG ACC AEB LKA

AMG ACC AEB

AMG ACC AEB

AMG ACC AEB

AMG AEB LKA

AMG AEB LKA

AMG ACC AEB

AMG ACC AEB LKA

AMG ACC LKA

AMG ACC AEB LKA

AMG ACC AEB LKA

AMG ACC - 0:OFF

AMG LKA m/s^2 init value:0

AMG LKA rad/s init value:0

AMG LKA - 0: Initializing

AEB LKA

Counterclockwise direction is defined

Counterclockwise direction is defined

Counterclockwise direction is defined

Counterclockwise direction is defined

Forward direction is defined as

Forward direction is defined as

Acceleration is defined as positive AMG ACC

as positive

as positive

as positive

positive

as positive

positive

AEB

**Output** 

•• PROTECTED 関係者外秘#

Indicates the STR internal status required for coordinating the entire

Indicates whether or not the braking force stabilization process is operating

Indicates whether or not the driving force stabilization process is operating

Indicates whether or not the steering force stabilization process is operating

Indicates the arbitration result for the PT internal driver request and VMG

Indicates the arbitration result for the BRK internal driver request and VMG

Indicates operation status of standstill

Indicates reliability information of standstill device

Indicates whether or not the driver is holding the steering wheel (judgment simply of whether or not a person is

Indicates the strength of the torque when the driver operates the steering

Indicates whether or not the accelerator pedal is depressed

Indicates whether or not the brake pedal is depressed

Indicates the estimated longitudinal acceleration equivalent to ground that is calculated by VMG

Indicates the estimated vehicle body speed that is calculated by VMG

Indicates the vehicle speed displayed

Indicates the estimated longitudinal acceleration required for coordinating the entire ADAS system

Indicates the estimated lateral acceleration required for coordinating the entire ADAS system

Indicates the estimated vehicle speed required for coordinating the entire

**Figure 6.5: PLN2 (2)**

33 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

Indicates the estimated lateral acceleration equivalent to ground that is calculated by VMG

request

request

device

holding)

wheel

wheel

Estimated yaw rate Indicates the estimated yaw rate that is calculated by VMG

on the meter

ADAS system

18 〇 〇 BRK status Status of vehicle standstill The vehicle is on a standstill condition AMG ACC

Indicates the current shift range calculated by the PT

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

ADAS system

**PLN2 (2)**

11 〇 〇 STR system reliability

12 〇 〇 〇 Operation status of

14 〇 〇 〇 Operation status of

15 〇 〇 〇 Actual shift range

13 〇 Operation status of driving

16 〇 PT status Arbitration result of driving

17 〇 〇 BRK status Arbitration result of

19 〇 〇 BRK status Standstill device

20 〇 〇 BRK status Reliability information of

21 〇 STR status Driver's steering wheel

22 〇 〇 STR status Driver's steering wheel

24 〇 〇 PT status Accelerator pedal ON/OFF

momentum

momentum

momentum

momentum

momentum

momentum

momentum

30 〇 〇 HMI Meter display vehicle

25 〇 BRK status Brake pedal ON/OFF

26 〇 〇 〇 Vehicle

27 〇 Vehicle

28 〇 〇 〇 Vehicle

29 〇 Vehicle

31 〇 〇 〇 Vehicle

32 〇 Vehicle

33 〇 〇 〇 Vehicle

information

braking force stabilization process (longitudinal)

force stabilization process

steering force stabilization

process

information

torque/force request

braking torque

information

standstill device

holding status

operation torque

23 〇 〇 STR status Steering wheel angle Indicates the angle of the steering

information

information

Estimated longitudinal acceleration (ground equivalent)

Estimated vehicle body speed

Reliability information of estimated longitudinal acceleration

Reliability information of estimated lateral acceleration

Reliability information of estimated vehicle speed

Estimated lateral acceleration

speed

vehicle motion control AUTOSAR CP R24-11

**dest. Unit Range of expressions**

- 0: Initializing 1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0 \*Handled as a set with the state transition diagram

- 0: Stopped 1: Operating init value:0

- 0: Stopped 1: Operating init value:0

- 0: Indefinite 1: P 2: R 3: N 4: D 5-7: Spare init value:0

AMG ACC - 0: Driver request selected

- 0:Indefinite 1:Stopped init value:0

- 0: Stopped 1: Operating init value:0

- 0: Normal 1: Temporary failure 2: Failure (confirmed) init value:0

Nm init value:0

rad init value:0

- 0:OFF 1:ON init value:0

> 1:ON init value:0

m/s^2 init value:0

m/s init value:0

m/s init value:0

- 0: Initializing 1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

> 1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

- 0: Initializing 1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

AMG LKA - 0: Not holding steering wheel

1: VMG request selected init value:0

1: Holding steering wheel 2: Indefinite init value:0

- 0: Driver request selected 1: VMG request selected init value:0

1: Operating init value:0

AMG ACC - 0: Stopped

**source**

AMG ACC LKA

Curvature turning to the left is defined

Defined as a value that can be realized within \*\* msec

Defined as a value that can be realized within \*\* msec

Indicates the AMG target curvature AMG VMG 1/m init value:0

as positive

**Output** 

AMG LKA - 0: Initializing

AMG LKA 1/m init value:0

AMG LKA - 0: Initializing

AMG LKA 1/m init value:0

AMG LKA 1/m init value:0

AMG VMG m/s^2 init value:0

AMG VMG m/s^2 init value:0

AMG VMG - 0:Invalid

AMG VMG - 0: Not requested

AMG VMG - 0: Not requested

AMG VMG - 0:Invalid

1:Valid init value:0

1:STANDBY 2:ON 7:Vehicle stop hold init value:0

1: Requested init value:0

1: Requested init value:0

1:STANDBY 2:ON init value:0

1:Valid init value:0

1: 2:ON (Standby) 3:Warning 4:Deceleration preparation (+ Warning) 5:Soft deceleration (+ Warning) 6:Strong deceleration (+ Warning) 7:Vehicle stop hold init value:0

•• PROTECTED 関係者外秘#

Indicates the estimated yaw rate required for coordinating the entire

Indicates the meter display vehicle speed required for coordinating the entire ADAS system

curvature equivalent to ground that is

Indicates the reliability of the estimated curvature required for coordinating the

Indicates the upper limit for the vehicle curvature that can be realized as motion control. This is mainly for trucks, for which following use cases are common. Example use case can be to capture changes in vehicle curvature capabilities due to factors like special actuators (rear axle steering), vehicle configuration (tractor only versus tractor with one or more trailers) or vehicle dynamic conditions (reduced rollover threshold for fully loaded truck versus unloaded truck),

Indicates the lower limit for the vehicle curvature that can be realized as motion control. This is mainly for trucks, for which following use cases are common. Example use case can be to capture changes in vehicle curvature capabilities due to factors like special actuators (rear axle steering), vehicle configuration (tractor only versus tractor with one or more trailers) or vehicle dynamic conditions (reduced rollover threshold for fully loaded truck versus unloaded truck),

Indicates the AMG target acceleration assuming maximum selection with Driver requested acceleration

Indicates the AMG target acceleration assuming minimum selection with Driver requested acceleration

Indicates whether the AMG target acceleration is valid or invalid

4 〇 ACC status ACC status Indicates the ACC control status AMG VMG - 0:OFF

Indicates whether the ACC standstill control is requested or not

6 〇 AEB status AEB status Indicates the AEB control status AMG VMG - 0:OFF

Indicates whether the AEB standstill control is requested or not

Indicates whether the AMG target curvature is valid or invalid

10 〇 LKA status LKA status Indicates the LKA status AMG VMG - 0:OFF

**Figure 6.6: PLN2 (3), VMC1**

34 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

ADAS system

Estimated curvature Indicates the estimated vehicle path

etc.

etc.

calculated by VMG

entire ADAS system

Reliability information of estimated yaw rate

Meter display vehicle speed

Reliability information of estimated curvature

Realizable vehicle curvature - upper limit

Realizable vehicle curvature - lower limit

for maximum selection

for minimum selection

request

request

arbitration

information

AMG target acceleration validity information

**PLN2 (3)**

34 〇 Vehicle

36 〇 Vehicle

37 〇 Vehicle

38 〇 Vehicle

39 〇 Vehicle

3 〇 〇 ACC/AEB

**VMC1**

momentum

momentum

momentum

momentum

momentum

1 VMC1-3 〇 〇 ACC request AMG target acceleration

2 VMC1-3 〇 〇 AEB request AMG target acceleration

status

5 〇 ACC request ACC standstill control

7 〇 AEB request AEB standstill control

8 VMC1-9 〇 LKA request Target curvature after

9 〇 LKA status Target curvature validity

35 〇 〇 HMI Reliability information of

vehicle motion control AUTOSAR CP R24-11

**dest. Unit Range of expressions**

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

- 0: Initializing 1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

> 1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

**source**

VMG AMG ACC

VMG AMG ACC

VMG AMG ACC AEB

VMG AMG ACC AEB

VMG AMG ACC

VMG AMG ACC

VMG AMG ACC AEB LKA

VMG AMG ACC AEB

VMG AMG ACC AEB LKA

VMG AMG ACC

VMG AMG ACC AEB

VMG AMG AEB

VMG AMG AEB LKA

VMG AMG LKA

VMG AMG LKA

VMG AMG AEB LKA

VMG AMG AEB LKA

Acceleration is defined as positive VMG AMG m/s^2 init value:0

Indicates a negative value during

Counterclockwise direction is defined

Counterclockwise direction is defined

Counterclockwise direction is defined

Counterclockwise direction is defined

Forward direction is defined as

deceleration

as positive

as positive

as positive

positive

as positive

**Output** 

•• PROTECTED 関係者外秘#

Defined as a value that can be realized within \*\* msec

Defined as a value that can be realized within \*\* msec

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

Indicates the upper limit for the powertrain acceleration capability that can be realized as motion control

Indicates the lower limit for the powertrain acceleration capability that can be realized as motion control

Indicates the PT internal status required for coordinating the entire

Indicates whether or not the driving force stabilization process is operating

Indicates the arbitration result for the PT internal driver request and VMG

Indicates the current shift range calculated by the PT

Indicates the BRK system internal status required for coordinating the entire ADAS system

Indicates whether or not the braking force stabilization process is operating

Indicates whether or not the brake pedal is depressed

Indicates the arbitration result for the BRK internal driver request and VMG

Indicates the acceleration requested by the driver's braking operation

Indicates whether or not the steering force stabilization process is operating

Indicates whether or not the driver is holding the steering wheel (judgment simply of whether or not a person is

Indicates the strength of the torque when the driver operates the steering

Indicates the estimated longitudinal acceleration equivalent to ground that is calculated by VMG

Indicates the estimated vehicle body speed that is calculated by VMG

**Figure 6.7: VMC2 (1)**

35 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

Indicates the estimated lateral acceleration equivalent to ground that is calculated by VMG

Indicates the STR internal status required for coordinating the entire

request

ADAS system

holding)

wheel

wheel

Estimated yaw rate Indicates the estimated yaw rate that is calculated by VMG

Indicates whether or not the accelerator pedal is depressed

request

ADAS system

Driver required acceleration calculated from accelerator pedal operation

capability upper limit

capability lower limit

force stabilization process

acceleration

information

information

information

information

information

braking torque

acceleration

information

process

holding status

operation torque

Estimated longitudinal acceleration (ground equivalent)

Estimated vehicle body speed

Estimated lateral acceleration

18 〇 〇 STR status Steering wheel angle Indicates the angle of the steering

steering force stabilization

braking force stabilization process

torque/force request

**VMC2 (1)**

1 〇 VMG limit Powertrain acceleration

2 〇 VMG limit Powertrain acceleration

3 〇 PT status Driver requested

4 〇 〇 PT status PT system reliability

5 〇 〇 PT status Operation status of driving

6 〇 PT status Accelerator pedal ON/OFF

7 〇 PT status Arbitiration result of driving

8 〇 〇 〇 PT status Actual shift range

9 〇 〇 BRK status BRK system reliability

10 〇 〇 〇 BRK status Operation status of

11 〇 BRK status Brake pedal ON/OFF

12 〇 〇 BRK status Arbitration result of

13 〇 BRK status Driver request braking

14 〇 〇 STR status STR system reliability

15 〇 〇 〇 STR status Operation status of

16 〇 STR status Driver's steering wheel

17 〇 〇 STR status Driver's steering wheel

momentum

momentum

momentum

momentum

19 VMC2-24 〇 〇 〇 Vehicle

20 VMC2-25 〇 Vehicle

21 VMC2-26 〇 〇 〇 Vehicle

22 VMC2-27 〇 Vehicle

vehicle motion control AUTOSAR CP R24-11

**dest. Unit Range of expressions**

m/s^2 init value:0

m/s^2 init value:0

- 0: Initializing 1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0 \*Handled as a set with the state transition diagram

- 0: Stopped 1: Operating init value:0

- init value:0

- 0: Indefinite 1: P 2: R 3: N 4: D 5-7: Spare init value:0

- 0: Initializing 1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0 \*Handled as a set with the state transition diagram

- 0: Stopped 1: Operating init value:0

m/s^2 init value:0

- 0: Initializing 1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0 \*Handled as a set with the state transition diagram

- 0: Stopped 1: Operating init value:0

Nm init value:0

rad init value:0

VMG AMG m/s^2 init value:0

VMG AMG m/s init value:0

VMG AMG rad/s init value:0

- 0: Not holding steering wheel

> 1: Holding steering wheel 2: Indefinite init value:0

- 0: Brake pedal released (driver braking not requested) 1: Brake pedal depressed (driver braking requested) init value:0

- 0: Driver request selected 1: VMG request selected init value:0

- 0: Driver request selected 1: VMG request selected init value:0

VMG AMG m/s^2 init value:0

**source**

**Output** 

VMG AMG m/s init value:0

VMG AMG - 0: Initializing

VMG AMG - 0: Initializing

VMG AMG - 0: Initializing

VMG AMG - 0: Initializing

VMG AMG - 0: Initializing

VMG AMG - 0: Stopped

VMG AMG - 0: Normal

VMG AMG LKA

VMG AMG LKA

VMG AMG LKA

VMG AMG LKA

•• PROTECTED 関係者外秘#

Forward direction is defined as

Curvature turning to the left is defined

Defined as a value that can be realized within \*\* msec

Defined as a value that can be realized within \*\* msec

as positive

positive

Indicates the vehicle speed displayed

Indicates the estimated longitudinal acceleration required for coordinating the entire ADAS system

Indicates the estimated lateral acceleration required for coordinating the entire ADAS system

Indicates the estimated vehicle speed required for coordinating the entire

Indicates the estimated yaw rate required for coordinating the entire

Indicates the meter display vehicle speed required for coordinating the entire ADAS system

29 〇 〇 BRK status Status of vehicle standstill The vehicle is on a standstill condition VMG AMG - 0:Indefinite

Indicates operation status of standstill

curvature equivalent to ground that is

Indicates the reliability of the estimated curvature required for coordinating the

Indicates the upper limit for the vehicle curvature that can be realized as motion control. This is mainly for trucks, for which following use cases are common. Example use case can be to capture changes in vehicle curvature capabilities due to factors like special actuators (rear axle steering), vehicle configuration (tractor only versus tractor with one or more trailers) or vehicle dynamic conditions (reduced rollover threshold for fully loaded truck versus unloaded truck),

Indicates the lower limit for the vehicle curvature that can be realized as motion control. This is mainly for trucks, for which following use cases are common. Example use case can be to capture changes in vehicle curvature capabilities due to factors like special actuators (rear axle steering), vehicle configuration (tractor only versus tractor with one or more trailers) or vehicle dynamic conditions (reduced rollover threshold for fully loaded truck versus unloaded truck),

**Figure 6.8: VMC2 (2)**

36 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

Indicates reliability information of standstill device

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

on the meter

ADAS system

ADAS system

device

Estimated curvature Indicates the estimated vehicle path

etc.

etc.

calculated by VMG

entire ADAS system

**VMC2 (2)**

23 VMC2-28 〇 HMI Meter display vehicle

momentum

momentum

momentum

momentum

28 〇 〇 HMI Reliability information of

30 〇 〇 BRK status Standstill device

31 〇 〇 BRK status Reliability information of

momentum

momentum

momentum

momentum

24 〇 〇 〇 Vehicle

25 〇 Vehicle

26 〇 〇 〇 Vehicle

27 〇 Vehicle

32 〇 Vehicle

33 〇 Vehicle

34 〇 Vehicle

35 〇 Vehicle

speed

Reliability information of estimated longitudinal acceleration

Reliability information of estimated lateral acceleration

Reliability information of estimated vehicle speed

Reliability information of estimated yaw rate

Meter display vehicle speed

information

standstill device

Reliability information of estimated curvature

Realizable vehicle curvature - upper limit

Realizable vehicle curvature - lower limit

vehicle motion control AUTOSAR CP R24-11

**dest. Unit Range of expressions**

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

1:Stopped init value:0

1: Operating init value:0

1/m init value:0

- 0: Initializing 1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

1/m init value:0

1/m init value:0

1: Temporary failure 2: Failure (confirmed) init value:0

The method of arbitration is the same as Max selection; when the request source Application is switched to the other, use the characteristics of Application information to optimize powertrain control, such as input step value or modulated value for control. → Characteristics of request Application ≒ mode

The method of arbitration is the same as Min selection; when the request source Application is switched to the other, use the characteristics of Application information to optimize powertrain control, such as input step value or modulated value for control. → Characteristics of request Application ≒ mode

A negative value may occur when the accelerator pedal is OFF Negative value amount changes according to the gear ratio

A negative value may occur when the accelerator pedal is OFF Negative value amount changes according to the gear ratio

When there is no driving request from VMG, set as "Driver request selected". The signal is used to secure drivability by adding powertrain status and performing FB control of requested values on VMG side. (Also used for driving force estimated

A negative value may occur Negative value amount changes according to the gear ratio

A negative value may occur Negative value amount changes according to the gear ratio

Defined as a value that can be realized for the vehicle within \*\* msec of the PT receiving the request **\***Defined individually for \*\*

Defined as a value that can be realized for the vehicle within \*\* msec of the PT receiving the request \*Defined individually for \*\*

Defined as a value that can be realized for the vehicle within \*\* msec of the PT receiving the request \*Defined individually for \*\*

Defined as a value that can be realized for the vehicle within \*\* msec of the PT receiving the request \*Defined individually for \*\*

values)

**source**

**Output** 

VMG PT Nm init value:0

VMG PT N init value:0

VMG PT Nm init value:0

VMG PT N init value:0

VMG PT - 0: Mode not requested

VMG PT - 0: Mode not requested

PT VMG - init value:0

PT VMG % init value:0

PT VMG Nm init value:0

PT VMG N init value:0

PT VMG Nm init value:0

PT VMG N init value:0

PT VMG - 0: Indefinite 1: P 2: R 3: N 4: D 5-7: Spare init value:0

PT VMG - 0: Initializing

PT VMG Nm init value:0

PT VMG N init value:0

PT VMG Nm init value:0

PT VMG N init value:0

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

PT VMG - 0: Driver request selected

1: VMG request selected init value:0

1: Mode request A 2: Mode request B ・・・

1: Mode request A 2: Mode request B ・・・

127: Mode request XX init value:0

127: Mode request XX init value:0

•• PROTECTED 関係者外秘#

Indicates the drive shaft total driving torque requested of the PT, assuming the Max selection with the driver request driving torque

Indicates the drive shaft total driving force requested of the PT, assuming the Max selection with the driver request driving force

Indicates the drive shaft total driving torque requested of the PT, assuming the Min selection with the driver request driving torque

Indicates the drive shaft total driving force requested of the PT, assuming the Min selection with the driver request driving force

Indicates the signal for specifying the arbitration method for driver request driving torque and Max selection

arbitration method for driver request driving torque and Min selection

Indicates whether or not the accelerator pedal is depressed

Indicates how much the accelerator pedal is depressed

Indicates the driving torque requested via the accelerator pedal

Indicates the driving force requested via the accelerator pedal

Indicates the selection result for the PT internal driver request and VMG

However, note that since the selection result also includes correction values within the powertrain, this does not necessarily indicate which of the driver request or VMG request is selected

driving torque calculated by the PT

driving force calculated by the PT

Indicates the current shift range calculated by the PT

Indicates the internal status of transmission system

Indicates the upper limit value for the drive shaft total driving torque that the PT can realize at the current gear ratio

Indicates the upper limit value for the drive shaft total driving force that the PT can realize at the current gear ratio

Indicates the lower limit value for the drive shaft total driving torque that the PT can realize at the current gear ratio

Indicates the lower limit value for the drive shaft total driving force that the PT can realize at the current gear ratio

**Figure 6.9: ACL1, ACL2 (1)**

37 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

driving torque

driving torque

request

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

**ACL1**

**ACL2 (1)** 1 ACL2-10 / ACL2-11

2 ACL2-10 / ACL2-11

3A ACL2-10 / ACL2-11

3B ACL2-10 / ACL2-11

4 ACL2-10 / ACL2-11

5A ACL2-10 / ACL2-11

5B ACL2-10 / ACL2-11

6 ACL2-10 / ACL2-11

7 ACL2-10 / ACL2-11

8A ACL2-10 / ACL2-11

8B ACL2-10 / ACL2-11

9A ACL2-10 / ACL2-11

9B ACL2-10 / ACL2-11

1A 〇 VMG request Driving torque for Max

1B 〇 VMG request Driving force for Max

2A 〇 VMG request Driving torque for Min

2B 〇 VMG request Driving force for Min

3 ACL1-1 〇 VMG request Mode for PT Max

selection

selection

selection

selection

selection

4 ACL1-2 〇 VMG request Mode for PT Min selection Indicates the signal for specifying the

ON/OFF information

operation amount

torque

request in PT

information

transmission

upper limit

upper limit

lower limit

lower limit

〇 PT status PT actual driving torque Indicates the current drive shaft total

〇 PT status PT actual driving force Indicates the current drive shaft total

〇 PT status Driver accelerator pedal

〇 PT status Driver accelerator pedal

〇 PT status Driver request driving

〇 PT status Driver request driving force

〇 PT status Selection result of Drive

〇 PT status Actual shift range

〇 PT status Reliability information of

〇 PT limit Realizable driving torque

〇 PT limit Realizable driving force

〇 PT limit Realizable driving torque

〇 PT limit Realizable driving force

vehicle motion control AUTOSAR CP R24-11

**dest. Unit Range of expressions**

The signals of ACL2-1 to ACL2-6, ACL2-8 to ACL2-9 and ACL12 must be made into signals that can be

The method of arbitration is when the request source Application is switch to the other, use the characteristics of Application information to optimize brake control, such as input step value or modulated value for control. → Characteristics of request Application ≒ mode

Defined as a value that can be realized for the vehicle within \*\* msec of the BRK receiving the request \*Defined individually for \*\*

Counterclockwise direction is defined

Differs according to ADAS Application

as positive

used by VMG

**source**

4WD system, differential mechanism PT VMG - 0: Initializing

**Output** 

PT VMG - 0: Initializing

PT VMG - 0: Stopped

VMG BRK Nm init value:0

VMG BRK - 0: Mode not requested

VMG BRK - 0: Not requested

VMG BRK - 0: Not requested

BRK VMG Nm init value:0

BRK VMG Nm init value:0

BRK VMG Nm init value:0

BRK VMG - 0: Initializing

BRK VMG - 0: Stopped

BRK VMG - 0: Stopped

BRK VMG - 0: Normal

VMG STR rad init value:0

VMG STR Nm init value:0

VMG STR - 0: Control not requested

BRK VMG - 0: Brake pedal released

•• PROTECTED 関係者外秘#

Indicate the internal state of the Power Source needed to coordinate the entire

Indicates the internal status of drive

Indicates whether or not the driving force stabilization process is operating

Indicates the braking torque requested of to the BRK, assuming the Min selection with the driver request braking torque

arbitration method for driver request braking torque and Min selection

Indicates the request for the status where braking can be applied immediately

request is requested or not requested

Indicates whether or not the brake pedal is depressed

Indicates the braking torque requested

Indicates the arbitration result for the BRK internal driver request and VMG request as the requested torque value

Indicates the current braking torque (estimated value) calculated by BRK

Indicates whether or not the braking force stabilization process is operating

Indicates operation status of standstill

Indicates reliability information of standstill device

Indicates the target steering wheel angle for the ADAS system

Indicates whether the target steering wheel angle is valid or invalid.

Indicates the upper and lower limit torque (heaviness of steering wheel operation) for steering wheel operation

**Figure 6.10: ACL2 (2), BRK1, BRK2, STR1**

38 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

Indicates the BRK internal status required for coordinating the entire

via the brake pedal

ADAS system

device

assist

braking torque

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

system

ADAS system

**ACL2 (2)**

12 ACL2-10 / ACL2-11

**BRK1**

**BRK2**

**STR1**

10 〇 〇 PT status Reliability information of

11 〇 〇 PT status Reliability information of

1 〇 〇 VMG request Braking torque for brake

3 〇 VMG request Braking preparation

1 BRK2-5 〇 BRK status Brake pedal ON/OFF

2 BRK2-5 〇 〇 BRK status Driver braking request

3 BRK2-5 〇 〇 BRK status Braking request torque

4 BRK2-5 〇 〇 BRK status Braking realized torque

5 〇 〇 BRK status Brake system reliability

6 BRK2-5 〇 〇 〇 BRK status Operation status of

7 BRK2-8 〇 〇 BRK status Standstill device

8 〇 〇 BRK status Reliability information of

1 〇 VMG request Target steering wheel

2 〇 VMG request Steering wheel angle

3 〇 VMG request Steering wheel upper and

Power Source

Drive Line

force stabilization process

〇 〇 PT status Operation status of driving

control

request

4 〇 〇 VMG request Vehicle stop hold request Indicates whether the vehicle stop hold

information

torque

after arbitration

after arbitration

braking force stabilization process (longitudinal)

information

information

angle

control mode

lower limit torque

standstill device

2 BRK1-1 〇 〇 VMG request Mode for brake control Indicates the signal for specifying the

vehicle motion control AUTOSAR CP R24-11

**dest. Unit Range of expressions**

1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0 \*Handled as a set with the state transition diagram

1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0 \*Handled as a set with the state transition diagram

1: Operating init value:0

1: Mode request A 2: Mode request B ・・・

1: Requested init value:0

1: Requested init value:0

1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

1: Operating init value:0

1: Operating init value:0

1: Temporary failure 2: Failure (confirmed) init value:0

1: Control requested 2-7: \*\* init value:0

(driver braking not requested) 1: Brake pedal depressed (driver braking requested) init value:0

127: Mode request XX init value:0

Counterclockwise direction is defined

Counterclockwise direction is defined

Counterclockwise direction is defined

Counterclockwise direction is defined

Acceleration side is defined as

Forward direction is defined as

as positive

as positive

positive

as positive

positive

as positive

**source**

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

**Output** 

STR VMG - 0: Initializing

STR VMG - 0: Stopped

STR VMG Nm init value:0

STR VMG rad init value:0

VMG m/s^2 init value:0

VMG m/s^2 init value:0

VMG m/s init value:0

VMG rad/s init value:0

VMG - 0: Initializing 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

VMG - 0: Initializing 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

VMG - 0: Initializing 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

VMG - 0: Initializing 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0

STR VMG - 0: Not holding steering wheel

•• PROTECTED 関係者外秘#

Indicates the STR internal status required for coordinating the entire

Indicates whether or not the steering force stabilization process is operating

Indicates whether or not the driver is holding the steering wheel (judgment simply of whether or not a person is

Indicates the strength of the torque when the driver operates the steering

Indicates the input from the longitudinal acceleration sensor

Indicates the input from the wheel

Indicates the longitudinal G sensor status required for coordinating the entire ADAS system

Indicates the lateral G sensor status required for coordinating the entire

Indicates the wheel speed sensor status required for coordinating the entire ADAS system

Indicates the yaw rate sensor status required for coordinating the entire

**Figure 6.11: STR2, VSS2**

39 of 39 Document ID 988: AUTOSAR\_CP\_EXP\_AIADASAndVMC

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

holding)

wheel

wheel

Lateral G sensor value Indicates the input from the lateral acceleration sensor

speed sensors

ADAS system

ADAS system

Yaw rate sensor value Indicates the input from the yaw rate sensor

ADAS system

**STR2**

**VSS2**

1 〇 〇 STR status STR system reliability

2 STR2-1 〇 〇 〇 STR status Operation status of

3 STR2-1 〇 STR status Driver's steering wheel

4 STR2-1 〇 〇 STR status Driver's steering wheel

sensor value

sensor value

sensor value

sensor value

sensor value

sensor value

sensor value

sensor value

1 VSS2-5 〇 〇 〇 Vehicle

2 VSS2-6 〇 Vehicle

3 VSS2-7 〇 〇 〇 Vehicle

4 VSS2-8 〇 Vehicle

5 〇 〇 〇 Vehicle

6 〇 Vehicle

7 〇 〇 〇 Vehicle

8 〇 Vehicle

information

process

holding status

operation torque

Longitudinal G sensor value

Wheel speed sensor values

Longitudinal G sensor reliability information

Lateral G sensor reliability information

Wheel speed sensor reliability information

Yaw rate sensor reliability information

5 STR2-1 〇 〇 STR status Steering wheel angle Indicates the angle of the steering

steering force stabilization

vehicle motion control AUTOSAR CP R24-11

**dest. Unit Range of expressions**

1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare init value:0 \*Handled as a set with the state transition diagram

1: Operating init value:0

1: Holding steering wheel 2: Indefinite init value:0