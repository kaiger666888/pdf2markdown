Explanation of Application

motion control

**Document Change History**

1 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Initial release

Interface of AD/ADAS vehicle

**Document Title**

2020-11-30 R20-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 988

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Description of Terms and Concepts](#page-4-0) 5

[3 Related Documentation](#page-13-0) 14

[4 Architecture Overview](#page-14-0) 15

[5 Description of the Chassis Domain Software Compositions and Components for](#page-24-0)

[VMC Architecture implementation](#page-24-0) 25

[5.1 VMC Architecture as new SW-Components](#page-24-1) . . . . . . . . . . . . . . . 25

3 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

[4.1 Functional Structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.1 ADAS Application](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.1.2 ADAS-MGR](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.3 Vehicle-MGR](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.1.4 Actuator](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.2 Scalability](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.2.1 ACC](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.2.2 AEB](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.2.3 LKA](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[2.1 Axis System](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Definitions](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2.1 Centre of gravity of passenger car](#page-5-1) . . . . . . . . . . . . . . . 6 [2.2.2 Polar coordinate system](#page-6-0) . . . . . . . . . . . . . . . . . . . . . 7 [2.2.3 Vehicle acceleration/propulsive force direction](#page-6-1) . . . . . . . . 7 [2.2.4 Cant direction](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2.5 Steering wheel angle](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . 8 [2.2.6 Road Variables](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.7 Definition of the car surroundings](#page-9-0) . . . . . . . . . . . . . . . 10 [2.3 Acronyms and Abbreviations](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.4 General remarks](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.4.2 Sensor signals](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.4.3 Functional Safety](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.4.4 Assumption for ADAS application](#page-12-4) . . . . . . . . . . . . . . . 13

**Table of Contents**

[3.1.3] Vehicle-MGR (VMG)

[3.1.4] Actuators

This document explains the pattern for architecture of the Vehicle Motion Control Interface and its software components, as well as the design decisions that leads to an update of the Application Interface within Chassis Domain, as depicted in Figure [1.1.](#page-3-1)

models Plant models

<span id="page-3-1"></span>**Figure 1.1: Scope of this document**

The scope of the vehicle control functions in this document is "Implementation of ADAS requirements" only. The document will focus on a recommended signal cascading architecture for ADAS function (particularly for ACC, AEB and LKA functions), for which new SW-Components will be created. For other chassis components, including vehicle

The purpose of defining the architecture (functional structure, I/F) in this document is to improve customer convenience in function development and development efficiency in no-competitive areas by achieving the ease of function update change, the ease of

4 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

stabilization controls (ABS/TCS, etc.), refer to [\[1,](#page-13-1) AUTOSAR\_EXP\_AIChassis].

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

The standard coordinate system used by the Chassis Domain refers to the International Standard [\[2,](#page-13-2) ISO 8855]. Whether a fixed geometry point (e.g. near to the average Centre of Gravity (CoG) of all variants of a vehicle type) is used as a reference point

5 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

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

6 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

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

7 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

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

8 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

(Same as yaw)

+ -

<span id="page-7-0"></span>**2.2.4 Cant direction**

<span id="page-7-1"></span>**2.2.5 Steering wheel angle**

+

Yaw angle

Road curvature +

Centre of the lane

**Figure 2.6: Variables of road**

9 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Right edge of the lane

<span id="page-8-0"></span>**2.2.6 Road Variables**

+

Offset

Left edge of the lane

<span id="page-9-0"></span>**2.2.7 Definition of the car surroundings**

**Figure 2.7: Definition of car surrounding for ACC**

10 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

**Figure 2.8: Definition of predicted course**

11 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-11-0"></span>**2.3 Acronyms and Abbreviations**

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

12 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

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

Please also refer to [\[3,](#page-13-3) AUTOSAR\_TR\_Glossary] for explanation of commonly used

This Explanatory is set to status "'draft"' in R20-11. Detail I/Fs are not defined.

In ADAS, signals of different processing levels are handled for I/F definition.

• Raw signal: Raw sensor data without pre-processing

communication methods is provided in this document.

<span id="page-12-4"></span>**2.4.4 Assumption for ADAS application**

will be necessary, and these must be performed at the project level.

• ACC: Does not include the operating range of 30 km/h or less.

• LKA: Does not include the operating range of 65 km/h or less.

Assumptions for these three applications are shown below:

• AEB: Does not include restarting after stopping.

The logical architectures proposed do not restrict the development or products of com-

• Pre-processed signal: Pre-processed sensor data. Abstraction of sensor hard-

• Fused signal: Several sensor signals are processed to generate a fused signal

Raw signals (raw data) should not be used as standard I/F because they are hardware

Most ADAS domain signals are considered as relevant to safety. It is assumed that in this document, reliable methods of communication are available. No specification of

Dynamic design and safety concepts are not considered in this document. In order to prove that the discussed use cases are safety compliant (in accordance with the definition of [\[4,](#page-13-4) ISO 26262], [\[5,](#page-13-5) ISO 21448], etc.), studies across all applicable domains

This document applies the architecture to three ADAS applications (ACC, AEB, and

13 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-12-0"></span>**2.4 General remarks**

panies or organizations participating in AUTOSAR.

<span id="page-12-1"></span>**2.4.1 Limitations**

<span id="page-12-2"></span>**2.4.2 Sensor signals**

<span id="page-12-3"></span>**2.4.3 Functional Safety**

LKA) as a first version.

ware

dependent.

[\[6,](#page-13-6) "JASPAR Standards Document: ST-AVI-1"] is also used as a reference for this

<span id="page-13-2"></span>[2] ISO 8855:2011, Road vehicles – Vehicle dynamics and road-holding ability – Vo-

<span id="page-13-1"></span>[1] Explanation of Application Interfaces of the Chassis Domain

<span id="page-13-4"></span>[4] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

<span id="page-13-5"></span>[5] ISO/PAS 21448:2019 – Road vehicles – Safety of the intended functionality

<span id="page-13-6"></span>[6] JASPAR Standards Document: ST-AVI-1 – AD/ADAS Vehicle Control Interface

14 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-13-0"></span>**3 Related Documentation**

AUTOSAR\_EXP\_AIChassis

AUTOSAR\_TR\_Glossary

document.

cabulary

<span id="page-13-3"></span>[3] Glossary

<http://www.iso.org>

<http://www.iso.org>

<http://www.iso.org>

Specification Ver. 1.0 <https://www.jaspar.jp/en>

This document defines the vehicle control functions for ADAS in four layers. (Thick

A MGR layer is set for each ADAS and actuator system and the I/F between each layer is standardized in order to loosen the relationship between the ADAS applications and actuators, and reduce the effect that adding or changing functions for one element has on another. For example, the effect of adding or changing a function for the ADAS system can be absorbed in the ADAS-MGR layer. ADAS-MGR can communicate with Vehicle-MGR via the standardized I/F, which reduces the effects on subsequent functions. Also, it can make it easier to add and/or change actuators without drastically affecting the Vehicle-MGR; the reduction in interdependency can also simplify func-

The whole ADAS architecture consists of the four layers above, ADAS sensor layer and fusion layer. Examples of ADAS sensors include vision sensors (e.g., camera), radar, and LiDAR. ADAS sensors monitor the vehicle surroundings and send raw signals (raw data) or pre-processed signals to the fusion layer. The fusion layer fuses signals from each sensor to recognize surrounding conditions. The recognition results are sent to

This document does not cover ADAS sensors and fusion layers that do not have a direct I/F with vehicle control, as described in Figure [1.1.](#page-3-1) As a general rule, where

15 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

possible, interaction between the actuators is avoided in the VMC architecture.

<span id="page-14-0"></span>**4 Architecture Overview**

4. Domain Actuators (+ related Domain Sensors)

<span id="page-14-1"></span>**4.1 Functional Structure**

bordered frame in Figure [4.1\)](#page-15-0).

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

Table [4.1](#page-15-1) shows the main I/Fs between layers.

ABS Antilock Braking System

<span id="page-15-1"></span>**I/F Explanation**

[3.1.2] ADAS-MGR (AMG)

[3.1.3] Vehicle-MGR (VMG)

ACL2 STR2 BRK2 VSS2

ACL1 BRK1 STR1

PLN1 I/F from ADAS application layer to ADAS-MGR layer PLN2 I/F from ADAS-MGR layer to ADAS application layer VMC1 I/F from ADAS-MGR layer to Vehicle-MGR layer VMC2 I/F from Vehicle-MGR layer to ADAS-MGR layer

ACL1 I/F from Vehicle-MGR layer to Actuator layer (Powertrain) ACL2 I/F from Actuator layer (Powertrain) to Vehicle-MGR layer BRK1 I/F from Vehicle-MGR layer to Actuator layer (Brake) BRK2 I/F from Actuator layer (Brake) to Vehicle-MGR layer STR1 I/F from Vehicle-MGR layer to Actuator layer (Steering) STR2 I/F from Actuator layer (Steering) to Vehicle-MGR layer VSS2 I/F from Actuator layer (Sensor) to Vehicle-MGR layer

VMC1 VMC2

[3.1.4] Actuator Powertrain Brake Steering Sensors

<span id="page-15-0"></span>**Figure 4.1: Functional architecture of vehicle control**

**Table 4.1: Main I/Fs between layers**

16 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-16-0"></span>**4.1.1 ADAS Application**

ACC State Management (ON/OFF/STANDBY)

ACC Failure Diagnosis

<span id="page-16-2"></span>**Function**

ACC

Req. Calculation

Acceleration

The functions of the ADAS application are shown in Figure [4.2](#page-16-1) and Table [4.2.](#page-16-2)

(ON/OFF)

AEB Failure Diagnosis

AEB State Management

to ADAS-MGR from ADAS-MGR

<span id="page-16-1"></span>**Figure 4.2: ADAS application functions**

Based on a driver assist request via a user interface, such as a switch and/or recognition sensor information, each ADAS application requests as individual kinematic plan (longitudinal accelera-

**Table 4.2: Functional description of ADAS Application**

17 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Each ADAS application performs failure detection and internal state management by itself. Each ADAS application acts based on status of the ADAS application selected by ADAS-MGR.

ACC

Req. Calculation

Acceleration

Driver SW input Recognition sensor info.

tion/deceleration, etc.) for securing safety and/or comfort.

\**The external stop function is undecided and needs further discussion.*

Each ADAS application act based on the external stop request.

vehicle motion control AUTOSAR CP R20-11

LKA

LKA State Management

(ON/OFF)

LKA Failure Diagnosis

Requirement Calculation

Acknowledgement/notific ation of ADAS application

・Judgement of driver

・Discrimination among ADAS applications

to Vehicle-MGR from Vehicle-MGR

**Figure 4.3: ADAS-MGR functions**

ADAS-MGR arbitrates individual requested kinematic plans from each ADAS application and in-

ADAS-MGR requests Vehicle-MGR for arbitration mode of the requested kinematic plan (including

ADAS-MGR performs the driver override judgment based on the vehicle state, and informs each ADAS application of the results of arbitration of the kinematic plan request and the selected ADAS

ADAS-MGR judge witch ADAS application cancel by witch level based on vehicle status and

**Table 4.3: Functional description of ADAS-MGR**

18 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

tegrates ADAS kinematic plan for securing safety and/or comfort.

\**The external stop function is undecided and needs further discussion.*

inform to each ADAS application \*discussion need to be continued.

preparations for the kinematic plan) and driver operations.

status

from ADAS Application to ADAS Application

override

<span id="page-17-0"></span>**4.1.2 ADAS-MGR**

requirement

acceleration

acceleration

**Function**

application.

Arbitrate ADAS application

・Prioritize and select request Longitudinal acceleration

・Generate target longitudinal

・Complement target longitudinal

・Determine upper and lowe limit torque for steering assist according to each application

vehicle motion control AUTOSAR CP R20-11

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

<span id="page-18-0"></span>**4.1.3 Vehicle-MGR**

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

19 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

Notification actuator system availability for ADAS request

Actuator status interpretation

・Stability control

・PT, BRK, STR failure

・Driving acceleration ・Braking acceleration

system in order to realize the kinematic plan requested by ADAS-MGR.

momentum sensing information that have been processed if needed.

・Yaw rate

vehicle motion control AUTOSAR CP R20-11

interpretation

Processing and normalization of vehicle sensor info. ・Generate vehicle speed for display

Actuator system realizes vehicle motion request (driving, braking, steering) based on driver oper-

Actuator system notifies Vehicle-MGR of ON/OFF information about driver operation (accelerator

**Table 4.5: Functional description of actuator system**

force

**Figure 4.5: Powertrain system functions**

force

**Figure 4.6: Brake system functions**

20 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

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

<span id="page-19-0"></span>**4.1.4 Actuator**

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

angle

**Figure 4.7: Steering system functions**

21 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

from Vehicle-MGR to Vehicle-MGR

c) Steering

Steering wheel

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

<span id="page-21-2"></span>**Figure 4.8: Use case: ACC**

22 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

<span id="page-21-0"></span>**4.2 Scalability**

<span id="page-21-1"></span>**4.2.1 ACC**

Figure [4.8](#page-21-2) shows a use case that uses ACC only.

AEB

<span id="page-22-0"></span>**4.2.2 AEB**

Figure [4.9](#page-22-1) shows a use case that uses AEB only.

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

<span id="page-22-1"></span>**Figure 4.9: Use case: AEB**

23 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

vehicle motion control AUTOSAR CP R20-11

Used function

Not used function

LKA

<span id="page-23-0"></span>**4.2.3 LKA**

Figure [4.10](#page-23-1) shows a use case that uses LKA only.

[3.1.1] ADAS Application

PLN1 PLN2

[3.1.2] ADAS-MGR (AMG)

[3.1.3] Vehicle-MGR (VMG)

ACL2 STR2 BRK2 VSS2

【legend】

func. I/F Used I/F

<span id="page-23-1"></span>Not used I/F I/F func.

ACL1 BRK1 STR1

VMC1 VMC2

[3.1.4] Actuator

Powertrain Brake Steering Sensors

**Figure 4.10: Use case: LKA**

24 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

vehicle motion control AUTOSAR CP R20-11

Used function

Not used function

<span id="page-24-0"></span>**5 Description of the Chassis Domain Software**

**Compositions and Components for VMC**

The implementation of ADAS functionalities within the Chassis Domain was already introduced through the introduction of Application Interfaces (Figure [5.1](#page-24-2) and Figure

<span id="page-24-2"></span>**Figure 5.1: Chassis Domain Overview**

25 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

**Architecture implementation**

[5.2\)](#page-25-0).

<span id="page-24-1"></span>**5.1 VMC Architecture as new SW-Components**

<span id="page-25-0"></span>**Figure 5.2: Example of a Chassis Domain Structure**

In addition, as mentioned in the example of Chapter 5.1 of [\[1,](#page-13-1) AU-TOSAR\_EXP\_AIChassis], several structures can be discussed to arrange the global

<span id="page-25-1"></span>**Figure 5.3: Example of a dedicated structure of existing AI Chassis domain components**

26 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

**for ADAS purpose**

architecture of the functional components, as in following example (Figure [5.3\)](#page-25-1):

The understanding of the VMC architecture should also be interpreted as another Chassis Domain structure, for which each layer of the VMC architecture can or cannot

**Figure 5.4: New Example of VMC Structure (left) compared to Example of Chassis Do-**

The scope of this document is limited only to the definition of the interfaces between the SW-Components that comprise the VMC architecture: ADAS, AMG, VMG and (existing) Actuators/Sensors. Therefore, the content of each components is left up to project convenience and the way the existing SW-Components is integrated in VMC architecture is not defined in this document. However, in case the VMC architecture is implemented along the existing SW-Components in AI Chassis domain, it will be

• limit the information flow from currently existing Chassis Domain SW-C ports

• consider arbitration gates that will be defined through new SW-Components.

27 of 27 Document ID 988: AUTOSAR\_EXP\_AIADASAndVMC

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