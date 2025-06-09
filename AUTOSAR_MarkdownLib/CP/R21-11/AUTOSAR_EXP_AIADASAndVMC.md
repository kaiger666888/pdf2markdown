• Add Curvature request interface • Add interface list as appendix

speed limit

Initial release

• Expand ADAS function scope: ACC to include standstill, LKA to remove

Explanation of Application

motion control

**Document Change History**

1 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Interface of AD/ADAS vehicle

**Document Title**

2021-11-25 R21-11

2020-11-30 R20-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 988

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Description of Terms and Concepts](#page-4-0) 5

[3 Related Documentation](#page-14-0) 15

[4 Architecture Overview](#page-15-0) 16

[5 Description of the Chassis Domain Software Compositions and Components for](#page-25-0)

[VMC Architecture implementation](#page-25-0) 26

[5.1 VMC Architecture as new SW-Components](#page-25-1) . . . . . . . . . . . . . . . 26

[6 Appendix: Interface list](#page-28-0) 29

3 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

[4.1 Functional Structure](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.1 ADAS Application](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.2 ADAS-MGR](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.1.3 Vehicle-MGR](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.1.4 Actuator](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.2 Interface](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3 Scalability](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.3.1 ACC](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.3.2 AEB](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.3.3 LKA](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[2.1 Axis System](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Definitions](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2.1 Centre of gravity of passenger car](#page-5-1) . . . . . . . . . . . . . . . 6 [2.2.2 Polar coordinate system](#page-6-0) . . . . . . . . . . . . . . . . . . . . . 7 [2.2.3 Vehicle acceleration/propulsive force direction](#page-6-1) . . . . . . . . 7 [2.2.4 Cant direction](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2.5 Steering wheel angle](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . 8 [2.2.6 Road Variables](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.7 Curvature request](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.8 Definition of the car surroundings](#page-10-0) . . . . . . . . . . . . . . . 11 [2.3 Acronyms and Abbreviations](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.4 General remarks](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.4.2 Sensor signals](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.4.3 Functional Safety](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.4.4 Assumption for ADAS application](#page-13-4) . . . . . . . . . . . . . . . 14

**Table of Contents**

[3.1.3] Vehicle-MGR (VMG)

[3.1.4] Actuators

This document explains the pattern for architecture of the Vehicle Motion Control Interface and its software components, as well as the design decisions that leads to an update of the Application Interface within Chassis Domain, as depicted in Figure [1.1.](#page-3-1)

models Plant models

<span id="page-3-1"></span>**Figure 1.1: Scope of this document**

The scope of the vehicle control functions in this document is "Implementation of ADAS requirements" only. The document will focus on a recommended signal cascading architecture for ADAS function (particularly for ACC, AEB and LKA functions), for which new SW-Components will be created. For other chassis components, including vehicle

The purpose of defining the architecture (functional structure, I/F) in this document is to improve customer convenience in function development and development efficiency in no-competitive areas by achieving the ease of function update change, the ease of

4 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

stabilization controls (ABS/TCS, etc.), refer to [\[1,](#page-14-1) AUTOSAR\_EXP\_AIChassis].

design and verification and the ease of mutual understanding.

[3.1.2] ADAS-MGR (AMG)

Scope: Vehicle control functions

[3.1.1] ADAS Applications

<span id="page-3-0"></span>**1 Introduction**

ADAS

Sensors Fusion

Environmental

<span id="page-4-0"></span>**2 Description of Terms and Concepts**

for basic Centre of Gravity has to be decided on project level.

basis for this alignment and detection of conflicts.

<span id="page-4-1"></span>**2.1 Axis System**

This document refers to the formulation of unified Application Interfaces of the Domain Chassis in the frame of a specific pattern implementation of Advanced Driver Assistance Systems (ADAS) with a specific Vehicle Motion Control interface. The results of the Domain Chassis shall be aligned with the other domains, e.g. Body, Powertrain, Occupant and Pedestrian Safety. The Application Interface Table represents a good

The standard coordinate system used by the Chassis Domain refers to the International Standard [\[2,](#page-14-2) ISO 8855]. Whether a fixed geometry point (e.g. near to the average Centre of Gravity (CoG) of all variants of a vehicle type) is used as a reference point

5 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-5-0"></span>**2.2 Definitions**

With the car moving forward:

<span id="page-5-1"></span>**2.2.1 Centre of gravity of passenger car**

• x is positive to the front of the car

• y is positive to the left of the car

• z is positive to the top of the car

• Yaw is positive in a left-hand bend

The car's chassis-fixed coordinate system's origin lies in the middle of the Front Axle (FA) see Figure [2.1.](#page-5-2) The car's Centre of gravity is defined as the origin of a chassisfree coordinate-system that is positioned relative to the FA co-ordinate system. The

• Roll is positive in a left-hand bend, when the car body tips to the right-hand side

<span id="page-5-2"></span>**Figure 2.1: Definition of a car's Centre of Gravity (CoG)**

6 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

orientations of both these co-ordinate systems' axes are defined as follows:

• Pitch is positive when a car is braking and the car body tips forward

<span id="page-6-0"></span>**2.2.2 Polar coordinate system**

The polar coordinate system is defined as follows:

• With the vehicle moving forward, φ is positive in the counter clockwise direction

r +

Top view

(Same as Cartesian coordinate system)

**Figure 2.2: Polar coordinates system**

**Figure 2.3: Plus, or minus sign of vehicle acceleration/propulsive force**

7 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

+ φ

<span id="page-6-1"></span>**2.2.3 Vehicle acceleration/propulsive force direction**

+

Deceleration is expressed as negative value.

Lateral

+

Longitudinal

+ Cant (Same as roll)

**Figure 2.4: Plus, or minus sign of cant**

**Figure 2.5: Plus, or minus sign of steering wheel angle**

8 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

(Same as yaw)

+ -

<span id="page-7-0"></span>**2.2.4 Cant direction**

<span id="page-7-1"></span>**2.2.5 Steering wheel angle**

+

Yaw angle

Road curvature +

Centre of the lane

**Figure 2.6: Variables of road**

9 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Right edge of the lane

<span id="page-8-0"></span>**2.2.6 Road Variables**

+

Offset

Left edge of the lane

Based on the desired trajectory from vehicle position, calculate corresponding curva-

**Figure 2.7: Curvature request**

Path curvature request is defined relative to the trajectory on a fixed point, which unless

10 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-9-0"></span>**2.2.7 Curvature request**

otherwise stated, is the CoG.

ture request.

<span id="page-10-0"></span>**2.2.8 Definition of the car surroundings**

**Figure 2.8: Definition of car surrounding for ACC**

11 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

**Figure 2.9: Definition of predicted course**

12 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-12-0"></span>**2.3 Acronyms and Abbreviations**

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

13 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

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

Please also refer to [\[3,](#page-14-3) AUTOSAR\_TR\_Glossary] for explanation of commonly used

The logical architectures proposed do not restrict the development or products of com-

• Pre-processed signal: Pre-processed sensor data. Abstraction of sensor hard-

• Fused signal: Several sensor signals are processed to generate a fused signal

Raw signals (raw data) should not be used as standard I/F because they are hardware

Most ADAS domain signals are considered as relevant to safety. It is assumed that in this document, reliable methods of communication are available. No specification of

Dynamic design and safety concepts are not considered in this document. In order to prove that the discussed use cases are safety compliant (in accordance with the definition of [\[4,](#page-14-4) ISO 26262], [\[5,](#page-14-5) ISO 21448], etc.), studies across all applicable domains

This document applies the architecture to three ADAS applications (ACC, AEB, and

• LKA: Applies to lane keeping assist functions on highways or motorways in ideal

14 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

• ACC: Applies to all vehicle speed ranges including standstill condition.

In ADAS, signals of different processing levels are handled for I/F definition.

• Raw signal: Raw sensor data without pre-processing

communication methods is provided in this document.

<span id="page-13-4"></span>**2.4.4 Assumption for ADAS application**

will be necessary, and these must be performed at the project level.

Assumptions for these three applications are shown below:

• AEB: Does not include restarting after stopping.

<span id="page-13-0"></span>**2.4 General remarks**

panies or organizations participating in AUTOSAR.

<span id="page-13-1"></span>**2.4.1 Limitations**

<span id="page-13-2"></span>**2.4.2 Sensor signals**

<span id="page-13-3"></span>**2.4.3 Functional Safety**

grip condition.

ware

dependent.

LKA).

[\[6,](#page-14-6) "JASPAR Standards Document: ST-AVI-1"] is also used as a reference for this

<span id="page-14-2"></span>[2] ISO 8855:2011, Road vehicles – Vehicle dynamics and road-holding ability – Vo-

<span id="page-14-1"></span>[1] Explanation of Application Interfaces of the Chassis Domain

<span id="page-14-4"></span>[4] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-14-5"></span>[5] ISO/PAS 21448:2019 – Road vehicles – Safety of the intended functionality

<span id="page-14-6"></span>[6] JASPAR Standards Document: ST-AVI-1 – AD/ADAS Vehicle Motion Control In-

15 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-14-0"></span>**3 Related Documentation**

AUTOSAR\_EXP\_AIChassis

AUTOSAR\_TR\_Glossary

terface Specification Ver. 2.0 <https://www.jaspar.jp/en>

document.

cabulary

<span id="page-14-3"></span>[3] Glossary

<http://www.iso.org>

<http://www.iso.org>

<http://www.iso.org>

This document defines the vehicle control functions for ADAS in four layers. (Thick

A MGR layer is set for each ADAS and actuator system and the I/F between each layer is standardized in order to loosen the relationship between the ADAS applications and actuators, and reduce the effect that adding or changing functions for one element has on another. For example, the effect of adding or changing a function for the ADAS system can be absorbed in the ADAS-MGR layer. ADAS-MGR can communicate with Vehicle-MGR via the standardized I/F, which reduces the effects on subsequent functions. Also, it can make it easier to add and/or change actuators without drastically affecting the Vehicle-MGR; the reduction in interdependency can also simplify func-

The whole ADAS architecture consists of the four layers above, ADAS sensor layer and fusion layer. Examples of ADAS sensors include vision sensors (e.g., camera), radar, and LiDAR. ADAS sensors monitor the vehicle surroundings and send raw signals (raw data) or pre-processed signals to the fusion layer. The fusion layer fuses signals from each sensor to recognize surrounding conditions. The recognition results are sent to

This document does not cover ADAS sensors and fusion layers that do not have a direct I/F with vehicle control, as described in Figure [1.1.](#page-3-1) As a general rule, where

16 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

possible, interaction between the actuators is avoided in the VMC architecture.

<span id="page-15-0"></span>**4 Architecture Overview**

4. Domain Actuators (+ related Domain Sensors)

<span id="page-15-1"></span>**4.1 Functional Structure**

bordered frame in Figure [4.1\)](#page-16-0).

tional safety analysis of the system.

the ADAS application layer.

1. ADAS Application

2. ADAS-MGR

3. Vehicle-MGR

**PLN PL**a**N**

**VMC V**ehicle **M**otion **C**ontrol **ACL AC**ce**L**eration **BRK BR**a**K**e **STR ST**ee**R**ing

**VSS V**ehicle **S**tate **S**ensors

**Term**

[3.1.1] ADAS Application

PLN1 PLN2

ADAS Sensors

Fusion

Table [4.1](#page-16-1) shows the main I/Fs between layers.

ABS Antilock Braking System

\* PLN2 and VMC1 is not yet defined in this document

<span id="page-16-1"></span>**I/F Explanation**

[3.1.2] ADAS-MGR (AMG)

[3.1.3] Vehicle-MGR (VMG)

ACL2 STR2 BRK2 VSS2

ACL1 BRK1 STR1

PLN1 I/F from ADAS application layer to ADAS-MGR layer PLN2 I/F from ADAS-MGR layer to ADAS application layer VMC1 I/F from ADAS-MGR layer to Vehicle-MGR layer VMC2 I/F from Vehicle-MGR layer to ADAS-MGR layer

ACL1 I/F from Vehicle-MGR layer to Actuator layer (Powertrain) ACL2 I/F from Actuator layer (Powertrain) to Vehicle-MGR layer BRK1 I/F from Vehicle-MGR layer to Actuator layer (Brake) BRK2 I/F from Actuator layer (Brake) to Vehicle-MGR layer STR1 I/F from Vehicle-MGR layer to Actuator layer (Steering) STR2 I/F from Actuator layer (Steering) to Vehicle-MGR layer VSS2 I/F from Actuator layer (Sensor) to Vehicle-MGR layer

VMC1 VMC2

[3.1.4] Actuator Powertrain Brake Steering Sensors

<span id="page-16-0"></span>**Figure 4.1: Functional architecture of vehicle control**

**Table 4.1: Main I/Fs between layers**

17 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-17-0"></span>**4.1.1 ADAS Application**

ACC State Management (ON/OFF/STANDBY)

ACC Failure Diagnosis

<span id="page-17-2"></span>**Function**

and/or comfort.

ACC Acceleration Req. Calculation

The functions of the ADAS application are shown in Figure [4.2](#page-17-1) and Table [4.2.](#page-17-2)

AEB State Management

(ON/OFF)

AEB Failure Diagnosis

to ADAS-MGR from ADAS-MGR

<span id="page-17-1"></span>**Figure 4.2: ADAS application functions**

Based on a driver assist request via a user interface, such as a switch and/or recognition sensor information, each ADAS application requests as individual kinematic plan (longitudinal acceleration/deceleration, Curvature request, etc.) for complying with regulation as well as securing safety

**Table 4.2: Functional description of ADAS Application**

18 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Each ADAS application performs failure detection and internal state management by itself. Each ADAS application acts based on status of the ADAS application selected by ADAS-MGR.

\**The external stop function is undecided and needs further discussion.*

Each ADAS application act based on the external stop request.

ACC Acceleration Req. Calculation

Driver SW input Recognition sensor info.

vehicle motion control AUTOSAR CP R21-11

> LKA Curvature request, Requirement Calculation

LKA State Management

(ON/OFF) LKA Failure Diagnosis

Acknowledgement/notific ation of ADAS application

・Judgement of driver

・Discrimination among ADAS applications

to Vehicle-MGR from Vehicle-MGR

**Figure 4.3: ADAS-MGR functions**

ADAS-MGR arbitrates individual requested kinematic plans from each ADAS application and in-

ADAS-MGR requests Vehicle-MGR for arbitration mode of the requested kinematic plan (including

ADAS-MGR judges the override by the drivers acceleration/braking/steering maneuver based on the vehicle state, and informs each ADAS application of the results of arbitration of the kinematic

ADAS-MGR judge witch ADAS application cancel by witch level based on vehicle status and

**Table 4.3: Functional description of ADAS-MGR**

19 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

tegrates ADAS kinematic plan for securing safety and/or comfort.

\**The external stop function is undecided and needs further discussion.*

inform to each ADAS application \*discussion need to be continued.

preparations for the kinematic plan) and driver operations.

plan request and the selected ADAS application.

status

from ADAS Application to ADAS Application

override

<span id="page-18-0"></span>**4.1.2 ADAS-MGR**

requirement

acceleration

acceleration

**Function**

Arbitrate ADAS application

・Prioritize and select request Longitudinal acceleration

・Generate target longitudinal

・Complement target longitudinal

・Determine upper and lowe limit torque for steering assist according to each application

vehicle motion control AUTOSAR CP R21-11

\*This part is undecided and needs further

external stop judgment

・Driver operation stop

・Actuator system stop

・Vehicle sensor stop

discussion.

judgment

judgment

judgment

ADAS application

<span id="page-19-0"></span>**4.1.3 Vehicle-MGR**

Realizing ADAS application requirements

・Driving feedback controller

・Braking feedback controller

・Steering feedback

Torque Distribution PT

driver operation request.

and BRK

**Function**

Change dimension for ACT target value

from ADAS-MGR to ADAS-MGR

controller Vehicle sensor status

to each actuator from each actuator from each vehicle Sensor

**Figure 4.4: Vehicle-MGR functions**

Vehicle-MGR calculates/distributes the motion request (driving, braking, steering) for the actuator

Vehicle-MGR requests each actuator for the arbitration mode between the motion request and

Vehicle-MGR informs ADAS-MGR of the vehicle status based on each actuator system status and

**Table 4.4: Functional description of Vehicle-MGR**

20 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Notification actuator system availability for ADAS request

Actuator status interpretation

・Stability control

・PT, BRK, STR failure

・Driving acceleration ・Braking acceleration

system in order to realize the kinematic plan requested by ADAS-MGR.

momentum sensing information that have been processed if needed.

・Yaw rate

vehicle motion control AUTOSAR CP R21-11

interpretation

Processing and normalization of vehicle sensor info. ・Generate vehicle speed for display

Actuator system realizes vehicle motion request (driving, braking, steering) based on driver oper-

Actuator system notifies Vehicle-MGR of ON/OFF information about driver operation (accelerator

**Table 4.5: Functional description of actuator system**

force

**Figure 4.5: Powertrain system functions**

force

**Figure 4.6: Brake system functions**

21 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Realization of braking

from Vehicle-MGR to Vehicle-MGR

Realization of driving

PT capability information and fail

diagnostic

Brake capability information and fail

diagnostic

from Vehicle-MGR to Vehicle-MGR

Actuator system notifies Vehicle-MGR of status of actuator system (driving, braking, steering).

Actuator system notifies Vehicle-MGR of information about vehicle momentum.

Actuator system realizes vehicle motion request (driving, braking, steering) from Vehicle-MGR. Each actuator system realizes vehicle motion request based on arbitration request from Vehicle-

<span id="page-20-0"></span>**4.1.4 Actuator**

**Function**

ation.

MGR.

a) Powertrain

Accelerator pedal

b) Brake

Brake pedal

pedal, brake pedal, holding steering wheel).

The actuator system consists of following sub-systems.

Arbitration of driving

torque/force

Arbitration of braking

torque

STR capability information and fail

diagnostic

Arbitration of steering Realization of steering

For details, please refer to Chapter [6](#page-28-0) Appendix: Interface list.

angle

**Figure 4.7: Steering system functions**

22 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

from Vehicle-MGR to Vehicle-MGR

c) Steering

Steering wheel

<span id="page-21-0"></span>**4.2 Interface**

ACC

Use cases of applying this architecture to ACC, AEB, and LKA are shown below. The I/F or functions to be used can be selected to enable the scalability of this architecture even when combining multiple ADAS applications or adding applications in the future.

[3.1.1] ADAS Application

PLN1 PLN2

[3.1.2] ADAS-MGR (AMG)

[3.1.3] Vehicle-MGR (VMG)

ACL2 STR2 BRK2 VSS2

【legend】

func. I/F Used I/F

Used function

Not used function

Not used I/F I/F func.

ACL1 BRK1 STR1

VMC1 VMC2

[3.1.4] Actuator

Powertrain Brake Steering Sensors

<span id="page-22-2"></span>**Figure 4.8: Use case: ACC**

23 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-22-0"></span>**4.3 Scalability**

<span id="page-22-1"></span>**4.3.1 ACC**

Figure [4.8](#page-22-2) shows a use case that uses ACC only.

AEB

<span id="page-23-0"></span>**4.3.2 AEB**

Figure [4.9](#page-23-1) shows a use case that uses AEB only.

[3.1.1] ADAS Application

PLN1 PLN2

[3.1.2] ADAS-MGR (AMG)

[3.1.3] Vehicle-MGR (VMG)

ACL2 STR2 BRK2 VSS2

【legend】

func. I/F Used I/F

Not used I/F I/F func.

ACL1 BRK1 STR1

VMC1 VMC2

[3.1.4] Actuator

Powertrain Brake Steering Sensors

<span id="page-23-1"></span>**Figure 4.9: Use case: AEB**

24 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

vehicle motion control AUTOSAR CP R21-11

Used function

Not used function

LKA

<span id="page-24-0"></span>**4.3.3 LKA**

Figure [4.10](#page-24-1) shows a use case that uses LKA only.

[3.1.1] ADAS Application

PLN1 PLN2

[3.1.2] ADAS-MGR (AMG)

[3.1.3] Vehicle-MGR (VMG)

ACL2 STR2 BRK2 VSS2

【legend】

func. I/F Used I/F

<span id="page-24-1"></span>Not used I/F I/F func.

ACL1 BRK1 STR1

VMC1 VMC2

[3.1.4] Actuator

Powertrain Brake Steering Sensors

**Figure 4.10: Use case: LKA**

25 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

vehicle motion control AUTOSAR CP R21-11

Used function

Not used function

<span id="page-25-0"></span>**5 Description of the Chassis Domain Software**

**Compositions and Components for VMC**

The implementation of ADAS functionalities within the Chassis Domain was already introduced through the introduction of Application Interfaces (Figure [5.1](#page-25-2) and Figure

<span id="page-25-2"></span>**Figure 5.1: Chassis Domain Overview**

26 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

**Architecture implementation**

[5.2\)](#page-26-0).

<span id="page-25-1"></span>**5.1 VMC Architecture as new SW-Components**

<span id="page-26-0"></span>**Figure 5.2: Example of a Chassis Domain Structure**

In addition, as mentioned in the example of Chapter 5.1 of [\[1,](#page-14-1) AU-TOSAR\_EXP\_AIChassis], several structures can be discussed to arrange the global

<span id="page-26-1"></span>**Figure 5.3: Example of a dedicated structure of existing AI Chassis domain components**

27 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

**for ADAS purpose**

architecture of the functional components, as in following example (Figure [5.3\)](#page-26-1):

The understanding of the VMC architecture should also be interpreted as another Chassis Domain structure, for which each layer of the VMC architecture can or cannot

**Figure 5.4: New Example of VMC Structure (left) compared to Example of Chassis Do-**

The scope of this document is limited only to the definition of the interfaces between the SW-Components that comprise the VMC architecture: ADAS, AMG, VMG and (existing) Actuators/Sensors. Therefore, the content of each components is left up to project convenience and the way the existing SW-Components is integrated in VMC architecture is not defined in this document. However, in case the VMC architecture is implemented along the existing SW-Components in AI Chassis domain, it will be

• limit the information flow from currently existing Chassis Domain SW-C ports

• consider arbitration gates that will be defined through new SW-Components.

28 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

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

**source**

**Output** 

ACC AMG m/s^2 \*init value:0

ACC AMG - 0: Invalid

ACC AMG - 0: Not requested

AEB AMG m/s^2 \*init value:0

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

Indicates whether the LKA target curvature is valid or invalid

11 〇 LKA status LKA status Indicates the LKA control status LKA AMG - 0: OFF

Indicates the drive shaft total driving torque requested of the PT, assuming the Max selection with the driver request driving torque

Indicates the drive shaft total driving force requested of the PT, assuming the Max selection with the driver request driving force

Indicates the drive shaft total driving torque requested of the PT, assuming the Min selection with the driver request driving torque

Indicates the drive shaft total driving force requested of the PT, assuming the Min selection with the driver request driving force

Indicates the signal for specifying the arbitration method for driver request driving torque and Max selection

arbitration method for driver request driving torque and Min selection

**Figure 6.1: PLN1, ACL1**

29 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

The method of arbitration is the same as Max selection; when the request source application is switched to the other, use the characteristics of application information to optimize powertrain control, such as input step value or modulated value for control. → Characteristics of request application ≒ mode

The method of arbitration is the same as Min selection; when the request source application is switched to the other, use the characteristics of application information to optimize powertrain control, such as input step value or modulated value for control. → Characteristics of request application ≒ mode

driving torque

driving torque

〇 VMG request Mode for PT Min selection Indicates the signal for specifying the

9 〇 LKA request LKA target curvature Indicates the LKA target curvature LKA AMG 1/m \*init value:0

<span id="page-28-0"></span>**6 Appendix: Interface list**

2 〇 ACC status ACC target acceleration

**PLN1**

4 〇 ACC request ACC standstill control

6 〇 AEB status AEB target acceleration

8 〇 AEB request AEB standstill control

10 〇 LKA request LKA target curvature

1A 〇 VMG request Driving torque for Max

1B 〇 VMG request Driving force for Max

2A 〇 VMG request Driving torque for Min

2B 〇 VMG request Driving force for Min

〇 VMG request Mode for PT Max

3 ACL1- 1A

**ACL1**

4 ACL1- 2A

1 PLN1-2 〇 ACC request ACC target acceleration Indicates the target acceleration that

validity information

5 PLN1-6 〇 AEB request AEB target acceleration Indicates the target acceleration that

validity information

request

request

selection

selection

selection

selection

selection

validity information

vehicle motion control AUTOSAR CP R21-11

**dest. Unit Range of expressions**

1: Valid \*init value:0

1: STANDBY 2: ON \*init value:0

1: Requested \*init value:0

1: Valid \*init value:0

1: 2:ON (Standby) 3:Warning 4:Deceleration preparation (+ Warning) 5:Soft deceleration (+ Warning) 6:Strong deceleration (+ Warning) 7:Vehicle stop hold \*init value:0

AEB AMG - 0: Not requested

LKA AMG - 0: Invalid

VMG PT Nm \*init value:0

VMG PT N \*init value:0

VMG PT Nm \*init value:0

VMG PT N \*init value:0

VMG PT - 0: Mode not requested

VMG PT - 0: Mode not requested

1: Mode request A 2: Mode request B ・・・

1: Mode request A 2: Mode request B ・・・

127: Mode request XX \*init value:0

127: Mode request XX \*init value:0

1: Requested \*init value:0

1: STANDBY 2: ON \*init value:0

1: Valid \*init value:0

**source**

A negative value may occur when the accelerator pedal is OFF Negative value amount changes according to the gear ratio

A negative value may occur when the accelerator pedal is OFF Negative value amount changes according to the gear ratio

When there is no driving request

set as "Driver request selected". The signal is used to secure drivability by adding powertrain status and performing FB control of requested values on VMG side. (Also used for driving force estimated

A negative value may occur Negative value amount changes according to the gear ratio

A negative value may occur Negative value amount changes according to the gear ratio

Defined as a value that can be realized for the vehicle within \*\* msec of the PT receiving the request \*Defined individually for \*\*

Defined as a value that can be realized for the vehicle within \*\* msec of the PT receiving the request \*Defined individually for \*\*

Defined as a value that can be realized for the vehicle within \*\* msec of the PT receiving the request \*Defined individually for \*\*

Defined as a value that can be realized for the vehicle within \*\* msec of the PT receiving the request \*Defined individually for \*\*

A2-1 to A2-8 and A2-10 signals must be set as signals for judging whether VMG should be used

from VMG,

values)

**Output** 

PT VMG - \*init value:0

PT VMG % \*init value:0

PT VMG Nm \*init value:0

PT VMG N \*init value:0

PT VMG Nm

PT VMG N

PT VMG Nm

PT VMG N

PT VMG Nm

PT VMG N

PT VMG - 0: Initializing

PT VMG - 0: Stopped

1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*Handled as a set with the state transition diagram

1: Operating

PT VMG - 0: Indefinite 1: P 2: R 3: N 4: D 5-7: Spare \*init value:0

PT VMG - 0: Driver request selected

1: VMG request selected \*init value:0

•• PROTECTED 関係者外秘#

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

request

ratio

ratio

ratio

ratio

ADAS system

operating

Indicates whether or not the accelerator pedal is depressed

Indicates the driving torque requested via the accelerator pedal

Indicates how much the accelerator pedal is depressed

Indicates the driving force requested via the accelerator pedal

Indicates the selection result for the PT internal driver request and VMG

driving torque calculated by the PT

driving force calculated by the PT

Indicates the current shift range calculated by the PT

Indicates the upper limit value for the drive shaft total driving torque that the PT can realize at the current gear

Indicates the upper limit value for the drive shaft total driving force that the PT can realize at the current gear

Indicates the lower limit value for the drive shaft total driving torque that the PT can realize at the current gear

Indicates the lower limit value for the drive shaft total driving force that the PT can realize at the current gear

Indicates the PT internal status required for coordinating the entire

Indicates whether or not the driving force stabilization process is

**Figure 6.2: ACL2**

30 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

However, note that since the selection result also includes correction values within the powertrain, this does not necessarily indicate which of the driver request or VMG request is selected

1 ACL2-9 〇 PT status Driver accelerator pedal

**ACL2**

2 ACL2-9 〇 PT status Driver accelerator pedal

3A ACL2-9 〇 PT status Driver request driving

3B ACL2-9 〇 PT status Driver request driving

4 ACL2-9 〇 PT status Selection result of Drive

6 ACL2-9 〇 PT status Actual shift range

7A ACL2-9 〇 PT limit Realizable driving torque

7B ACL2-9 〇 PT limit Realizable driving force

8A ACL2-9 〇 PT limit Realizable driving torque

8B ACL2-9 〇 PT limit Realizable driving force

9 〇 〇 PT status PT system reliability

10 ACL2-9 〇 〇 PT status Operation status of

ON/OFF information

operation amount

torque

force

request in PT

5 ACL2-9 〇 PT status PT actual driving torque Indicates the current drive shaft total

5 ACL2-9 〇 PT status PT actual driving force Indicates the current drive shaft total

information

upper limit

upper limit

lower limit

lower limit

information

driving force stabilization process

vehicle motion control AUTOSAR CP R21-11

**dest. Unit Range of expressions**

**source**

The method of arbitration is when the request source application is switch to the other, use the characteristics of application information to optimize brake control, such as input step value or modulated value for control. → Characteristics of request application ≒ mode

Defined as a value that can be realized for the vehicle within \*\* msec of the BRK receiving the request \*Defined individually for \*\*

Counterclockwise direction is defined

Differs according to ADAS application

as positive

**Output** 

VMG BRK Nm \*init value:0

VMG BRK - 0: Mode not requested

VMG BRK - 0: Not requested

VMG BRK - 0: Not requested

BRK VMG Nm

BRK VMG Nm

BRK VMG Nm

BRK VMG - 0: Initializing

BRK VMG - 0: Stopped

VMG STR rad \*init value:0

VMG STR Nm \*init value:0

VMG STR - 0: Control not requested

BRK VMG - 0: Brake pedal released

•• PROTECTED 関係者外秘#

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

braking torque

immediately

Vehicle stop hold request Indicates whether the vehicle stop

value

ADAS system

operating

requested

Indicates the braking torque requested of to the BRK, assuming the Min selection with the driver request braking torque

arbitration method for driver request braking torque and Min selection

Indicates the request for the status where braking can be applied

hold request is requested or not

Indicates whether or not the brake pedal is depressed

Indicates the arbitration result for the BRK internal driver request and VMG request as the requested torque

Indicates the current braking torque (estimated value) calculated by BRK

Indicates the BRK internal status required for coordinating the entire

Indicates whether or not the braking force stabilization process is

Indicates the target steering wheel angle for the ADAS system

Indicates whether the target steering wheel angle is valid or invalid.

Indicates the upper and lower limit torque (heaviness of steering wheel operation) for steering wheel operation assist

**Figure 6.3: BRK1, BRK2, STR1**

31 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Indicates the braking torque requested via the brake pedal

1 〇 〇 VMG request Braking torque for brake

3 〇 VMG request Braking preparation

request

〇 BRK status Brake pedal ON/OFF

〇 〇 BRK status Driver braking request torque

〇 〇 BRK status Braking request torque

〇 〇 BRK status Braking realized torque

〇 〇 BRK status Operation status of

1 〇 VMG request Target steering wheel

2 〇 VMG request Steering wheel angle

3 〇 VMG request Steering wheel upper and

5 〇 〇 BRK status Brake system reliability

4 〇 〇 VMG

2 BRK1- 1

**BRK1**

1 BRK2- 5

**BRK2**

2 BRK2- 5

3 BRK2- 5

4 BRK2- 5

6 BRK2- 5

**STR1**

control

request

information

after arbitration

after arbitration

information

angle

control mode

lower limit torque

braking force stabilization process (longitudinal)

〇 〇 VMG request Mode for brake control Indicates the signal for specifying the

vehicle motion control AUTOSAR CP R21-11

**dest. Unit Range of expressions**

1: Mode request A 2: Mode request B ・・・

1: Requested \*init value:0

1: Requested \*init value:0

(driver braking not requested) 1: Brake pedal depressed (driver braking requested)

1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare

1: Operating

1: Control requested 2-7: \*\* \*init value:0

127: Mode request XX \*init value:0

**source**

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

Vehicle sensor

Counterclockwise direction is defined

Counterclockwise direction is defined as positive

Acceleration side is defined as

Forward direction is defined as

Counterclockwise direction is defined

Counterclockwise direction is defined

as positive

positive

as positive

positive

as positive

**Output** 

STR VMG - 0: Initializing

STR VMG - 0: Stopped

STR VMG Nm \*init value:0

STR VMG rad \*init value:0

VMG m/s^2 \*init value:0

VMG m/s^2 \*init value:0

VMG m/s \*init value:0

VMG rad/s \*init value:0

VMG - 0: Initializing 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*init value:0

VMG - 0: Initializing 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*init value:0

VMG - 0: Initializing 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*init value:0

VMG - 0: Initializing 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*init value:0

STR VMG - 0: Not holding steering wheel

•• PROTECTED 関係者外秘#

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

ADAS system

operating

holding)

wheel

wheel

Lateral G sensor value Indicates the input from the lateral acceleration sensor

speed sensors

ADAS system

ADAS system

Yaw rate sensor value Indicates the input from the yaw rate sensor

Indicates the STR internal status required for coordinating the entire

Indicates whether or not the steering force stabilization process is

Indicates whether or not the driver is holding the steering wheel (judgment simply of whether or not a person is

Indicates the strength of the torque when the driver operates the steering

Indicates the input from the longitudinal acceleration sensor

Indicates the input from the wheel

Indicates the longitudinal G sensor status required for coordinating the entire ADAS system

Indicates the lateral G sensor status required for coordinating the entire

Indicates the wheel speed sensor status required for coordinating the entire ADAS system

Indicates the yaw rate sensor status required for coordinating the entire

**Figure 6.4: STR2, VSS1**

32 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

1 〇 〇 STR status STR system reliability

2 STR2- 1

**STR2**

3 STR2- 1

4 STR2- 1

5 STR2- 1

1 VSS2- 5

**VSS2**

2 VSS2- 6

3 VSS2- 7

4 VSS2- 8

〇 〇 〇 Vehicle sensor value

〇 〇 〇 Vehicle sensor value

5 〇 〇 〇 Vehicle

6 〇 Vehicle

7 〇 〇 〇 Vehicle

8 〇 Vehicle

〇 Vehicle sensor value

〇 Vehicle sensor value

> sensor value

> sensor value

> sensor value

> sensor value

information

〇 STR status Operation status of

process

operation torque

Longitudinal G sensor value

Wheel speed sensor values

Longitudinal G sensor reliability information

Lateral G sensor reliability information

Wheel speed sensor reliability information

Yaw rate sensor reliability information

〇 STR status Driver's steering wheel holding status

〇 〇 STR status Driver's steering wheel

steering force stabilization

〇 〇 STR status Steering wheel angle Indicates the angle of the steering

vehicle motion control AUTOSAR CP R21-11

**dest. Unit Range of expressions**

1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*Handled as a set with the state transition diagram \*init value:0

1: Operating \*init value:0

1: Holding steering wheel 2: Indefinite \*init value:0

•• PROTECTED 関係者外秘# AUTOSAR CP R21-11

Defined as a value that can be realized within \*\* msec

Defined as a value that can be realized within \*\* msec

**source**

VMG AMG ACC

VMG AMG ACC

VMG AMG ACC AEB

VMG AMG ACC AEB

VMG AMG ACC -

VMG AMG ACC AEB

VMG AMG ACC

VMG AMG ACC AEB

VMG AMG ACC AEB

VMG AMG ACC

VMG AMG ACC AEB

VMG AMG AEB m/s^2

VMG AMG LKA AEB

VMG AMG LKA

VMG AMG LKA

VMG AMG LKA AEB

VMG AMG LKA AEB

Indicates a negative value during

Counterclockwise direction is defined

Counterclockwise direction is defined

as positive

as positive

**Figure 6.5: VSS2(1)**

33 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

deceleration

**Output** 

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

ADAS system

operating

request

operating

request

ADAS system

operating

holding)

wheel

wheel

Indicates the upper limit for the longitudinal acceleration that can be realized as motion control

Indicates the lower limit for the longitudinal acceleration that can be realized as motion control

Indicates the PT internal status required for coordinating the entire

Indicates whether or not the driving force stabilization process is

Indicates the arbitration result for the PT internal driver request and VMG

Indicates the current shift range calculated by the PT

Indicates the BRK system internal status required for coordinating the entire ADAS system

Indicates whether or not the braking force stabilization process is

Indicates whether or not the brake pedal is depressed

Indicates the arbitration result for the BRK internal driver request and VMG

Indicates the acceleration requested by the driver's braking operation

Indicates the STR internal status required for coordinating the entire

Indicates whether or not the steering force stabilization process is

Indicates whether or not the driver is holding the steering wheel (judgment simply of whether or not a person is

Indicates the strength of the torque when the driver operates the steering

Indicates whether or not the accelerator pedal is depressed

1 〇 VMG limit Realizable longitudinal

**VMC2 (1)**

2 〇 VMG limit Realizable longitudinal

3 〇 〇 PT status PT system reliability

4 〇 〇 〇 PT status Operation status of

5 〇 PT status Accelerator pedal

6 〇 PT status Arbitiration result of

7 〇 PT status Actual shift range

8 〇 〇 BRK status BRK system reliability

9 〇 〇 〇 BRK status Operation status of

10 〇 BRK status Brake pedal ON/OFF

11 〇 〇 BRK status Arbitration result of

12 〇 BRK status Driver request braking

13 〇 〇 STR status STR system reliability

14 〇 〇 〇 STR status Operation status of

15 〇 STR status Driver's steering wheel

16 〇 〇 STR status Driver's steering wheel

acceleration upper limit

acceleration lower limit

driving force stabilization

ON/OFF information

driving torque/force request

information

information

process

information

braking torque

acceleration

information

process

holding status

operation torque

17 〇 〇 STR status Steering wheel angle Indicates the angle of the steering

steering force stabilization

braking force stabilization

information

process

vehicle motion control

**dest. Unit Range of expressions**

m/s^2 \*init value:0

m/s^2 \*init value:0

- 0: Initializing 1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*Handled as a set with the state transition diagram

- 0: Stopped 1: Operating

- 0: P 1: R 2: N 3: D 4-7: Spare

- 0: Initializing 1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*Handled as a set with the state transition diagram

- 0: Stopped 1: Operating

- 0: Initializing 1: Calibrating 2: Normal 3: Under protection control 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*Handled as a set with the state transition diagram \*init value:0

- 0: Stopped 1: Operating \*init value:0

Nm \*init value:0

rad \*init value:0

- 0: Not holding steering wheel

> 1: Holding steering wheel 2: Indefinite \*init value:0

- 0: Brake pedal released (driver braking not requested) 1: Brake pedal depressed (driver braking requested)

- 0: Driver request selected 1: VMG request selected

- 0: Driver request selected 1: VMG request selected \*init value:0

**source**

Acceleration is defined as positive VMG AMG m/s^2 \*init value:0

Counterclockwise direction is defined

Counterclockwise direction is defined

Forward direction is defined as

Forward direction is defined as

as positive

positive

as positive

positive

**Output** 

VMG AMG m/s^2 \*init value:0

VMG AMG m/s \*init value:0

VMG AMG rad/s \*init value:0

VMG AMG m/s \*init value:0

VMG AMG - 0: Initializing

VMG AMG - 0: Initializing

VMG AMG - 0: Initializing

VMG AMG - 0: Initializing

VMG AMG - 0: Initializing

VMG AMG - 0: Inactive

•• PROTECTED 関係者外秘#

**No Set ACC AEB LKA Type Data name Explanation Supplementary information Output** 

Estimated yaw rate Indicates the estimated yaw rate that is calculated by VMG

on the meter

Indicates the estimated longitudinal acceleration equivalent to ground that is calculated by VMG

Indicates the estimated vehicle body speed that is calculated by VMG

Indicates the vehicle speed displayed

Indicates the estimated longitudinal acceleration required for coordinating the entire ADAS system

Indicates the estimated lateral acceleration required for coordinating the entire ADAS system

Indicates the estimated vehicle speed required for coordinating the entire ADAS system

Indicates the estimated yaw rate required for coordinating the entire

Indicates the meter display vehicle speed required for coordinating the entire ADAS system

**Figure 6.6: VSS2(2)**

34 of 34 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

ADAS system

condition

Indicates the estimated lateral acceleration equivalent to ground that is calculated by VMG

18 VMC2- 23

**VMC2 (2)**

19 VMC2- 24

20 VMC2- 25

21 VMC2- 26

22 VMC2- 27

〇 〇 〇 Vehicle

〇 〇 〇 Vehicle

23 〇 〇 〇 Vehicle

24 〇 Vehicle

25 〇 〇 〇 Vehicle

26 〇 Vehicle

momentum

momentum

momentum

momentum

momentum

momentum

27 〇 HMI Reliability information of

〇 HMI Meter display vehicle speed

〇 Vehicle momentum

〇 Vehicle momentum Estimated longitudinal acceleration (ground equivalent)

Estimated vehicle body

Reliability information of estimated longitudinal acceleration

Reliability information of estimated lateral acceleration

Reliability information of estimated vehicle spped

Reliability information of estimated yaw rate

Meter display vehicle speed

28 〇 〇 BRK status Status of vehicle standstill The vehicle is on a standstill

Estimated lateral acceleration

speed

vehicle motion control AUTOSAR CP R21-11

**dest. Unit Range of expressions**

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*init value:0

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*init value:0

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*init value:0

1: Calibrating 2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*init value:0

2: Normal 4: Invalid (before confirmation) 5: Failure (confirmed) 6-F: Spare \*init value:0

1: Active 2: Standstill condition \*init value:0