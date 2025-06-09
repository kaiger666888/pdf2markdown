terfaces of Occupant and Pe-

destrian Safety Systems Do-

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Editorial changes

CS)

POD)

Changed Document Status from

Added Crash Status (SWCo 003

 Added Roll- and Pitch- over Crash Detection (SWCo's 302 ROD, 303

 Updated coordinate reference system with roll and pitch polarities.

 Corrected location of paragraph related to Sensor Safety Requirements to be in Sensor Pool chapter

**Document Title** Explanation of Application In-

**Document Change History**

main

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

**Document Identification No** 271

1 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

Initial release

**Document Change History**

**Date Release Changed by Change Description**

Administration

2010-02-02 3.1.4 AUTOSAR

2 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

3 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

1 Purpose of this Document [....................................................................................](#page-4-0) 5

2 [Description of Terms and Concepts......................................................................](#page-4-2) 5

3 [Architecture Overview.........................................................................................](#page-11-0) 12

4 [Description of Software Compositions and Components....................................](#page-13-0) 14

3.1 Variant Handling [...........................................................................................](#page-12-0) 13

4.1 [Sensor Pool \(SWCo 001 SP\)........................................................................](#page-13-1) 14 4.2 [Actuator Pool \(SWCo 002 AP\)......................................................................](#page-15-0) 16 4.3 Crash Status (SWCo 003 CS) [......................................................................](#page-17-0) 18 4.4 [Seat Belt Reminder \(SWCo 102 SBR\)..........................................................](#page-18-0) 19 4.4.1 [SWC Seat Belt Reminder Calculation.....................................................](#page-19-0) 20 4.4.2 [SWC Seat Belt Reminder Belt State.......................................................](#page-19-1) 20 4.4.3 [SWC Seat Belt Reminder Warn Control](#page-19-2) ................................................. 20 4.5 [Vehicle Crash Detection \(SWCo 301 VCD\)](#page-20-0) .................................................. 21 4.6 Roll- and Pitch- [over Crash Detection \(SWCo's 302 ROD, 303 POD\)..........](#page-22-0) 23 4.7 [Occupant Restraint System Activation \(SWCo 304 ORA\)](#page-22-1) ............................ 23 4.8 [Pedestrian Protection Crash Detection \(SWCo 305 PCD\)............................](#page-23-0) 24 4.9 [Pedestrian Protection System Activation \(SWCo 306 PPA\)](#page-23-1) ......................... 24 4.10 [Occupant Detection \(SWCo 101 OD\)](#page-24-0) ..................................................... 25

1.1 References [.....................................................................................................](#page-4-1) 5

2.1 List of terms and abbreviations [.......................................................................](#page-4-3) 5 2.2 [Introduction into domain "Occupant and Pedestrian Safety"...........................](#page-5-0) 6 2.3 OPS Phases (Event Timeline) [........................................................................](#page-5-1) 6 2.3.1 Pre-Crash Phase [......................................................................................](#page-5-2) 6 2.3.2 [Post-Crash Phases:..................................................................................](#page-6-0) 7 2.4 [Domain Modeling............................................................................................](#page-7-0) 8 2.5 Reference System [..........................................................................................](#page-8-0) 9 2.5.1 [Reference Coordinate System..................................................................](#page-8-1) 9 2.5.2 [Naming convention for Seat Positions](#page-9-0) .................................................... 10

**Table of Contents**

4 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

5 [Additional Information.........................................................................................](#page-25-0) 26

5.1 [Detailed Explanation of the Sensor Pool Port Names...................................](#page-25-1) 26 5.2 [Detailed Explanation of the Actuator Pool Port Names.................................](#page-26-0) 27

and Pedestrian Safety Systems Domain

This document provides background information such as design decisions that lead to the Application Interfaces definition standardized for the domain "Occupant and

<span id="page-4-5"></span>[1] AUTOSAR Table of Application Interface AUTOSAR\_MOD\_AITable

<span id="page-4-4"></span>[2] AUTOSAR\_TPS\_GenericStructureTemplate.pdf chapter 12

<span id="page-4-2"></span>**2 Description of Terms and Concepts** 

<span id="page-4-3"></span>**2.1 List of terms and abbreviations**

HMI Human Machine Interface

OPS Occupant and Pedestrian Safety

PPA Pedestrian Protection Actuator Activation

ORA Occupant Restraint Activation PCD Pedestrian Crash Detection

AI Application Interface COOP Critical Out of Position eCall Emergency Call

OD Occupant Detection OOP Out Of Position

SBR Seat Belt Reminder SRS Safety Restraint System SWC Software Component SWCo Software Composition VCD Vehicle Crash Detection ROD Rollover Crash Detection POD Pitchover Crash Detection

VH Variant Handling concept

ACC Adaptive Cruise Controll RSM Restraint System Monitoring VCP Vehicle Crash Prediction PCP Pedestrian Crash Prediction OPC Occupant Pre Conditioning RSP Restraint System Pre conditioning

VCD Vehicle Crash Detection PCI Post Crash Information

PPP Pedestrian Protection system Pre conditioning

SP Sensor Pool AP Actuator Pool CS Crash Status

OPSS OPS Systems

<span id="page-4-0"></span>**1 Purpose of this Document**

Pedestrian Safety Systems".

AB Airbag

IF Interface

<span id="page-4-1"></span>**1.1 References**

5 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

Antisubmarine Term used in restraint systems for automotive applications related to an

AB that upon deployment prevents a front row passenger from diving below the dashboard by lifting the person's lower body. Thus, the person

is brougth into a better position relative to the main Front AB

and Pedestrian Safety Systems Domain

<span id="page-5-0"></span>**2.2 Introduction into domain "Occupant and Pedestrian Safety"**

against the ground, as an example in case of a rollover situation.

OPS phases and their corresponding events.

<span id="page-5-1"></span>**2.3 OPS Phases (Event Timeline)**

version of Explenatory document.

<span id="page-5-2"></span>**2.3.1 Pre-Crash Phase**

**Normal Driving:** 

**Pre-Crash:** 

phases are:

detected

The field of Occupant and Pedestrian Safety aims at protecting both vehicle occupants as well as pedestrians in the eventuality of a crash. In this sense, "crash" is a rather broad term used to categorized situations in which the vehicle is either colliding with an obstacle (frontally, laterally, rear), or with a pedestrian frontally or even

The notion of "crash" or "accident" shapes the scope of OPS making it an event driven domain. For example, the event of a vehicle side collision with a light pole would trigger an SRS to deploy a lateral airbag to prevent the occupant being hit by a vehicle structure, like a door or the C-Pillar, which is under deformation due to the struck. The event oriented nature of OPS systems make it suitable to model the domain as a chain of phases, each of which is entered after a determined event is triggered. The timeline in the next section aims at providing a graphical representation of the main

[Figure 1](#page-7-1) shows a time line where the most important OPS phases are summarized. A Sensor Signal curve is used representatively to depict different crash phases. Each of the OPS phases is modelled as consisting of two sub-phases which provide further

This OPS phases are available for other domains to know in which phase of the event the vehicle is. A simple Post-Crash / Pre-crash classification is generally sufficent for other domains, however a more refine definition was proposed into previous

The Vehicle is in a condition with ignition ON (either in still stand or moving) and

Normal driving: in this sub-state no significant probability of crash has been

 Normal driving with small risk of crash: in this sub-state there is a small probability for crash, but still the vehicle contact-based crash sensors have not detected the event. In this phase a minimum of crash risk is present, an example would be situations where a vehicle Stability Control mechanism is actuating.

detail about the vehicle situation regarding to a crash event situation.

[Figure 1](#page-7-1) provides the correspondances between thoses two definitions.

The pre-Crash phases can be divided into more refined sub-phases:

there is a very low probability of a crash. Sub-phases are:

6 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

The Vehicle is in a situation out of normal driving conditions, where there exists an indication that the probability of a crash is greater than a certain threshold. Reversible actuators are activated usually in this phase e.g. to bring occupants into a correct seating position for optimal protection by SRS in case of a following crash. Sub-

and Pedestrian Safety Systems Domain

 Still avoidable crash: a pre-crash system has detected a hazard of collision but still evaluates a chance for avoiding a crash, e.g. by means of a haptic warn-

 Non-avoidable crash: a pre-crash system concludes that given the current dynamics of the vehicle and its environment, that a collision cannot be avoided

For Front, Side, Pedestrian and Rear, this phase starts with the first contact of the vehicle with an obstacle, for example another vehicle, or a Vulnerable Road User, for example a pedestrian. For the special case of Rollover and Pitchover, In-Crash is entered after having reached a definite threshold, e.g. inclination angle. In the In-Crash Undetermined collision, the on board crash contact sensors measure activity but it is still too early to conclude about what type of situation the vehicle is in, e.g. in a so called "misuse" situation like a rough road drive, or in a collision with a rigid ob-

In the In-Crash Determined collision situation usually the non-reversible actuators are activated. A crash event is further categorized according to its severity, which can range from light (e.g. activate the belt retractor) up to high (e.g. activate second stage

Return to normal driving conditions in case of light severity In-Crash events,

 Post-deployment: first actions are taken after a crash situation has been confirmed. Example actions could be the automatic unlocking of the vehicle doors Post-crash: the vehicle has reached again stand still, thus place Emergency

This state is entered after an In-Crash situation that will be followed by:

 Reaching Stand Still after an In-Crash situation After Restraint actuators have been activated

thus providing the opportunity to handle multiple crash events

ing, emergency breaking or evasive maneuvers, among others.

anymore.

ject.

of an airbag).

**Post-Crash:** 

Sub-phases:

Call

**In-Crash: Undetermined collision**

<span id="page-6-0"></span>**2.3.2 Post-Crash Phases:**

**In-Crash: Determined collision**

7 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

8 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

Restraint System Sensor, e.g. ECU sensor, roll sensor, etc.

**Figure 1. OPSS Phases**

The scope of the present domain at hand is limited to the Passive Safety Functions. Other functions, like those from Driver Assistance systems e.g. ACC or Active Safety systems like ESC are part of Chassis domain and not included here. However, infor-

[Figure 2](#page-8-2) provides a graphical representation of the OPSS Domain. The Domain Model takes into account on the one hand the event-driven nature as depicted i[nFigure 1](#page-7-1) as well as the AUTOSAR categorization for SW Components "Application"

mation provided from those systems can be used within the OPSS domain.

(named here "Function"), "Sensor" and "Actuator".

Normal Drivng Pre-Crash In-Crash Post -Crash

**system actuators)** <sup>t</sup>

cu (cr.undet) t

normal Small R. avoidable unavoidable undet. conf. post -deploy post-crash 0 1 2 3 4. 5. 6 7

t

**Estimated Crash Probability from** 

**with additional In-Crash sensor info**

**Pre-Crash combined** 

Crash probability calculated by e.g. vehicle dynamics, pre-crash systems Combined probability of Restraint System with other systems e.g. veh. dynamics

Pre-Crash Post -Crash 1 2

**t a**

cd (cr.determ.)

**(activation of restraint** 

**Restraint System Sensor Signals, e.g. g-sensor, roll sensor, etc.**

t 0

<sup>p</sup>(estim. Crash prob. surpasses threshold) (first contact)

<span id="page-7-1"></span>8

<span id="page-7-0"></span>**2.4 Domain Modeling**

Refined definition

CrashSt1

*Occupant & Pedestrian Safety Systems* 

*Topic: Event Timeline*

**1.0**

**0.0**

**Estimated Crash Probability Threshold**

**Sensor Signal Amplitude**

**Deployment needed Threshold**

**Crash Detection Threshold**

**Estimated Crash Probability**

and Pedestrian Safety Systems Domain

AUTOSAR CP R19-11

time

**tnm (no movement)** time

In-Crash Functions

Actuators Actuators I/F to other

Pre-Crash Functions

Normal Driving Pre-crash In-Crash Post-crash

I/F to other domains

Sensors Sensors

I/F from other domains

**Figure 2. OPSS Domain Model**

In order to ensure consistent interpretation of the Interface Elements for the OPSS Domain, a series of state of the art reference systems have been adopted. Following

The coordinate reference system used in the OPSS is shown in [Figure 3:](#page-9-1)

9 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

<span id="page-8-2"></span>3

Legend:

<span id="page-8-0"></span>**2.5 Reference System**

is a short summary of them.

I/F : interface

<span id="page-8-1"></span>**2.5.1 Reference Coordinate System**

I/F from other domains

–

Sensors

domains

*Occupant & Pedestrian Safety Systems* 

*Topic: Proposal Domain Model*

Normal Driving Functions

Actuators I/F to other

and Pedestrian Safety Systems Domain

AUTOSAR CP R19-11

Post-Crash Functions

> Sensors

Functions

Actuators

domains

10 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

**Figure 3. Coordinate Reference System for OPSS**

Roll right: signal positive

<span id="page-9-1"></span>This Coordinate Reference System is of relative nature, as opposed to alternative fixed-point Coordinate Systems, like a Center of Gravity-based system. For OPS domain, the primary relevance is the ability to determine in the first place the direction of vehicle deformation, while on the second place its corresponding severity. For example, the direction of vehicle deformation in a Front Crash event would determine that the possible Restraint System Actuators to get activated are only the Belt Retractors and Airbags; while the severity of the impact, which can be measured in terms of vehicle deformation, would determine which concrete Belt Retractors and / or Airbags

For the naming of the seat positions, e.g. for the purpose of the Seat Belt Reminder function, or for the interpretation of the Actuator Positions in the vehicle, the reference system depicted in [Figure 4](#page-10-0) has been adopted. The convention provides for a unique naming of the second and third seat rows in the vehicle, but allows some flexibility in the naming of the first row. The flexibility for the first row is required in the OPS Domain, as important functionalities are often to be coupled to the Driver or Passenger Side, and should always stay consistent with the corresponding occupant position in Right or Left Steering vehicles, like e.g. driver specific actuators; while other functionalities might be dependent on an absolute vehicle side, i.e. left or right,

should be deployed.

<span id="page-9-0"></span>**2.5.2 Naming convention for Seat Positions**

regardless of a vehicle being Right or Left Steering.

and Pedestrian Safety Systems Domain

Pitch downward: signal positive

11 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

13

*Occupant & Pedestrian Safety Systems* 

Vehicle top view

*Topic: Reference System for Occupant Seating Positions*

Second Row

Third Row

Driver side Pass side First Row

Left side Right side

Middle

e.g. Right SeatPosition Second Row

<span id="page-10-0"></span>**Figure 4. Reference System for naming of Occupant Seating Positions in the vehicle**

and Pedestrian Safety Systems Domain

Occupant Restraint System Activation Pedestrian Protection System Activation

SWCo 304 ORA

SWCo 306 PPA

Airbag Belt retractor

Rollover Crash Detection

SWCo 302 ROD

In order to standardize Application Interfaces, the OPS Domain Model has been split into exemplary SW Compositions, following the principles as detailed above [Figure](#page-7-1) 

> Occupant preconditioning

SWCo 201 OPC

Restraint system Preconditioning

SWCo 202 RSP

Domain Pedestrian

Crash Status

Information to other domains

**Figure 5. OPSS SWCo Decomposition (Exemplary)**

<span id="page-11-1"></span>The SW Compositions from [Figure 5](#page-11-1) can be interconnected among each other as well as with other AUTOSAR Domains (e.g. Chassis Domain). An overview of these connections is depicted in [Figure 6.](#page-12-1) The SWCo's with grey background are not included in the current standardization, but will be standardized in the future. A special case is the Occupant Detection SWCo, where some interfaces are already defined

Pedestrian Protection System Preconditioning

SWCo 203 PPP

Vehicle Crash Detection

SWCo 301 VCD

Pitchover Crash Detection

SWCo 303 POD

Crash Detection

SWCoo 003 CS

SWCo 305 PCD

Normal Driving Pre-crash In-Crash Post-crash

<span id="page-11-0"></span>**3 Architecture Overview**

*SWCo Decomposition*

SWCo 101 OD

Occupant Detection

Seat Belt Reminder

SWCo 102 SBR

SWCo 103 RSM

Sensor Pool

Buckle Switch

satellites Roll Sensors

Restraint System Monitoring

Acceleration

Pressure Sensors

*Occupant & Pedestrian Safety Systems* 

Vehicle Crash Prediction with Chassis Domain

SWCo 104 VCP

Pedestrian Crash Prediction with Chassis

SWCo 105 PCP

SWCoo 001 SP

Optional

sensors

within this release while others will be standardized in the future.

[1\)](#page-7-1).

8

12 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

AUTOSAR CP R19-11

Post-Crash Information to HMI Domain

Actuator PoolSWCoo 002 AP

Active Hood Optional actuators

SWCo 401 PCI

ORA

PPA

Body Domain

VCD

ROD

POD

PCD

Chassis Domain

Normal Driving Pre-crash In-Crash Post-crash

OPC

PPP

Body Domain

**Figure 6. Overall SW Composition and Interaction with other Domains**

The OPS Autosar IF's as explained in this document represent the most typical applications of state of the art restraint systems. This does not imply that any OPS system implementing Autosar IF's will have exactly the same IF blueprint as any other system. In the practice there will be many variants reflecting the requirements posed to the implementation of the particular restraint system. In order to handle these variants, the Autosar metamodel provides a modelling concept that makes it feasible to model such diversity in the interface elements. Please refer to [\[2\]](#page-4-4) for more infor-

For OPS systems there are no fixed variants for the current release, but this might be

13 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

11

mation.

<span id="page-12-1"></span><span id="page-12-0"></span>**3.1 Variant Handling**

Body Domain

Chassis Domain

*Occupant & Pedestrian Safety Systems Overall SW Composition Use Case*

VCP RSP

HMI Domain

SP provide IF's to all Detection SWCo's, e.g. VCD AP receive IF's from all Actuation SWCo's, e.g. ORA CS provide IF's to other Domains, e.g. Chassis and Body

Note, special case Sensor Pool SWCo (SP) and Actuator Pool (AP):

OD

PCP

SBR

RSM

extended or implemented in the future.

and Pedestrian Safety Systems Domain

AUTOSAR CP R19-11

PCI

HMI Domain

CS SP AP

Body Domain

<span id="page-13-0"></span>**4 Description of Software Compositions and Components**

The OPS Domain implements its detection function based on state of the art sensing technologies for the In-Crash functions and advanced sensing for the Normal Driving

For In-Crash functions, the sensor technologies and its potential locations can be seen on [Figure 7.](#page-13-2) The location naming adopted is valid for both left and right side

-> Yaw Rate (ω\_Z), Central Roll Rate(ω\_X), Central Pitch Rate (ω\_Y)

Following is a detailed view of the SWCo depicted on [Figure 5.](#page-11-1)

<span id="page-13-1"></span>**4.1 Sensor Pool (SWCo 001 SP)**

**Peripheral Acceleration Sensors**

**Acceleration Sensors in Doors**

**Central Acceleration Sensors** -> longitudinal / lateral / upwards

**Pressure Sensors in Doors**

**Temperature Sensors**  -> front bumper temperature

-> A-/B-/C- Pillar left/right

-> front door left/right, back door left/right

**Central Yaw-/ Roll-/Pitch Rate Sensors** 

-> front door left/right, back door left/right

**Acceleration Sensors in A -, B - and C- Pillar**

-> front left/middle/right, rear left/middle/right **Acceleration Sensors in Front Bumper** -> left, mid left, middle, mid right and right

and Pre-Crash functions.

steering wheel vehicles.

<span id="page-13-2"></span>14 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

**Figure 7. Sensor Location in the vehicle for In-Crash functions.** 

X…Longitudinal (Driving Direction), Y…Lateral, Z…Upwards

Y

Z

X

and Pedestrian Safety Systems Domain

The Sensors are modelled as SWC's that belong to a Sensor Pool SW-Composition. For acceleration measuring sensors, following groups can be identified for standardi-

 Acceleration Internal: this is a group of sensors built-in into a Control Unit located typically in a well protected position in the interior of the vehicle, e.g. the

o Acceleration Low Range: typical measuring range around +/-10g o Acceleration Mid Range: typical measuring range around +/-100g

 Acceleration External: this is the group of sensors mounted in the periphery of the vehicle. They can be either mono axial or biaxial, e.g. longitudinal and lateral measurement, or only longitudinal or only lateral. Due to their exposure to the surroundings of the car, these sensors are characterized by much higher

measuring range than the internal sensors, for example, +/-800 g.

The sensor data, both for the external and internal ranges can be either raw values

The SWC's of the Sensor Pool Composition can also be categorized according to their sensing technology. In principle any Sensor SWC in the OPSS Domain belongs

1) Acceleration: the sensor SWC's in this category measure the deceleration of the vehicle structure in the event of a vehicle crash event, along a defined axis (e.g. vehicle X-axis). The sensors can be mounting at different locations in the car, e.g. in the tunnel, on the vehicle Front-End, on the B-Pillar, among others.

2) Pressure: the sensor SWC's in this category measure the differential pressure caused by the intrusion and/or deformation of a cavity section in the vehicle structure, most typical is the door cavity space. Typical measuring range is

3) Temperature: the sensor SWC's in this category measure the environment or material temperature at a defined location in the vehicle. Typical mounting position for this sensor is the vehicle Front-End, where the sensor measures a local temperature that can be used as input e.g. for a Pedestrian Protection Crash Detection function (please refer to [4.8\)](#page-23-0). For a complete description

4) Buckle state: the sensor SWC's in this category detect the state of the Safety Belts in the different seating positions in the vehicle to determine their Buckle State. Depending on the state, a SBR SWC can decide to provide a safety warning to the vehicle passengers to alert about this state (please refer to [4.4\)](#page-18-0).

5) Rotation: the sensor SWC's in this category measure the rotation rate of the vehicle along a defined axis (e.g. roll rate rotation over the X-axis). Typical mounting position for this sensor is the vehicle Center of Gravity. For a com-

from -50 ‰ ..+150 ‰. For a complete description please refer to [5.1](#page-25-1)

o Acceleration Central: this is the default type of sensors, with a typical

vehicle tunnel (please refer to [Figure 7\)](#page-13-2).

or filtered values, depending on the application.

uniquely to one of the following sensor types:

please refer to [5.1](#page-25-1)

For a complete description please refer to [5.1](#page-25-1)

For a complete description please refer to [5.1](#page-25-1)

plete description please refer to [5.1](#page-25-1)

identify any Sensor SWC's listed in [5.1.](#page-25-1)

measuring range around +/-200 g.

zation:

15 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

For a detailed description of the Sensor SWC's modelled in the AI Table (see [\[1\]\)](#page-4-5) please refer to [5.1.](#page-25-1) Please refer to the "Sensor Type" column in order to uniquely

and Pedestrian Safety Systems Domain

Actuators are restraint means aimed at either absorbing crash energy or limiting the free motion of the person during crash events. Depending on the functionality of the SWC, there will be different actuators employed. For example, for Pedestrian Protection, the actuators are external to the vehicle and take the form of airbags or other

On [Figure 8](#page-15-1) it can be found an overview of common restraint actuators and their typical mounting location. The location naming adopted is valid for both left and right side

deformable elements, like a motor hood lifting device (please refer [Figure 8\)](#page-15-1).

Curtain AB

Front AB

Belt retractor

Side - AB Pelvis AB Anchor fitting retractor

Motor Hood Actuator, e.g. AB or active motor hood

<span id="page-15-0"></span>**4.2 Actuator Pool (SWCo 002 AP)**

steering wheel vehicles.

Thorax / Head AB

Knee Protection

External AB or other deformable device, e.g. Left A-Pillar, right A-Pillar, Roof/Windshield

Head Rest

16 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

<span id="page-15-1"></span>**Figure 8. Actuator Location in the vehicle for Occupant Protection In-Crash functions**

Y

Z

All actuators are optional, i.e. the actual actuator setup for a concrete Occupant and

Depending on the actuator's physical capabilities, the respective activation interface is quite simple (e.g. Boolean for activation (yes/no)). For more complex restraint devices, there might be additional control signals e.g. special adjustment control inter-

Pedestrian Protection Safety System is project-specific.

and Pedestrian Safety Systems Domain

Antisubmarine Cushion (see section Terms and Abbr[. 2.1\)](#page-4-3)

Active Bumper: to rotate pedestrian in case of contact with vehicle

Buckle retractor

Roll bar

AUTOSAR CP R19-11

Battery cut off

Fuel cut off

X

faces for belt load limitation at predefined force levels or airbag inflation control interfaces based on volume or stiffness target values. The control interfaces for complex Actuators provide for a finer deployment control of the Actuator, as opposed to a simple binary "deploy or not deploy" activation interface. These actuators can be deployed according to different degrees of activation, e.g. from "Low Activation" up to

The actuators in [Figure 8](#page-15-1) can also be categorized into two main groups: Reversible and Non-Reversible actuators. Reversible actuators are those which can be activated an unlimited number of times, like for example reversible Belt Retractors; while Non-Reversible actuators can be deployed only once, like for example the Front Airbags. With the only exemption of the Airbag Actuators, all other Actuators can be either Reversible or Non-Reversible, depending on the specific project implementation.

The SWC's of the Actuator Pool Composition can also be categorized according to their restraint technology. In principle any Actuator SWC in the OPSS Domain be-

1) Airbag: the actuator SWC's in this category are inflatable bags that are blewup with high pressure gas in order to secure a quick inflation time thus the vehicle passengers are protected with a soft interface before getting in contact with hard elements of the vehicle structure, like e.g. a vehicle B-Pillar in the case of a severe side crash event. For a complete description please refer to

2) Roll bar: the actuator SWC's in this category are typically strong metal bars able to withstand the weight of the vehicle should it suffer a roll over accident and thus avoid contact of the upper body of vehicle passengers against the

3) Head Rest: the actuator SWC's in this category are moveable seat head rest elements that are brought up to the correct height to keep the head of the seating passenger away from being strongly pulled backwards in the event of a crash, for example during a rear impact or during the head re-bound phase

4) Belt Tensioner: the actuator SWC's in this category are belt rolling devices that are able to quickly pull back the seat belt and thus bring the seating person to an optimal position to protect against the crash, for example, pull away from the instrument panel during a front crash, thus providing more free space for

5) Belt Limiter: the actuator SWC's in this category are force limiting devices that are aimed to soften the force applied by the seat belt when pulling back the passenger to a safe seating position. This is done with the goal of avoiding injuries exerted to the passenger upper body regions, in particular for small/thin persons, due to the high restraint force of typical Belt Tensioner actuators. For

6) Anchor Fitting Tensioner: the actuator SWC's in this category are belt retracting devices that are able to quickly pull back the seat belt on the anchor fitting point and thus keep the seating person in an optimal position to protect against the crash, for example, avoid that the person slides away from the seat surface due to the crash impact force. For a complete description please

ground. For a complete description please refer to [5.2.](#page-26-0)

a complete description please refer to [5.2](#page-26-0)

in a frontal crash. For a complete description please refer to [5.2](#page-26-0)

an airbag to inflate. For a complete description please refer to [5.2](#page-26-0)

longs uniquely to one of the following actuator types:

"Full Activation".

[5.2](#page-26-0)

refer to [5.2](#page-26-0)

17 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

7) Buckle Retractor: the actuator SWC's in this category are belt retractoring devices that are able to quickly pull back the seat belt on the belt buckle point and thus keep the seating person in an optimal position to protect against the crash, for example, avoid that the person slides away from the seat surface due to the crash impact force. For a complete description please refer to [5.2](#page-26-0) 8) Motor Hood: the actuator SWC's in this category are devices that lift the vehicle motor hood/bonet in order to avoid direct contact from a colliding Pedestrian and the vehicle motor/engine block. For a complete description please refer

9) Others: Fuel Pump Cut-Off, Battery Cut-Off. These are additional SWC's that implement special safety functions like cutting the Battery electrical connection to the vehicle or stopping the vehicle Fuel Pump, e.g. in the event of a crash, in order to prevent fuel to be pumped on the street due to an activated fuel

For a detailed description of the Actuators SWC's modelled in the AI Table (see [\[1\]\)](#page-4-5) please refer to [5.2.](#page-26-0) Please refer to the "Actuator Type" column in order to uniquely

Based on the OPS phases as described on [2.3](#page-5-1) a crash event is modeled in a simplified way by means of sub-phases of crash activity. The CS SWCo is responsible for collecting the crash relevant information coming from the relevant sub systems of the vehicle and merging that information into an Autosar IF. The CS SWCo detailed here

CrashSt1 Value State Possible action (example)

Note: Previous version of Explanatory document was proposing a more refined defi-

nition. [Figure 1,](#page-7-1) provides the correspondances between thoses two definitions.

pump. For a complete description please refer to [5.2](#page-26-0)

basically consists of a provider port with the following data:

1 Pre-Crash None

to [5.2](#page-26-0)

identify any Sensor SWC's listed in [5.1.](#page-25-1)

<span id="page-17-0"></span>**4.3 Crash Status (SWCo 003 CS)**

2 Post-Crash

This SWCo 003 CS will be part of a future release.

18 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

Automatic door unlocking

Emergency call Warning light

SBR warn control

belt status Belt Lock State to display

<span id="page-18-0"></span>**4.4 Seat Belt Reminder (SWCo 102 SBR)**

*Decomposition Seat Belt Reminder (SWCo 102 SBR)*

SBR calculation

cation/warning functionality.

Belt Lock State

Occupant Presence

Additional Vehicle Information

The Seat Belt Reminder functionality is split into three components for the purpose of standardization. The logic behind the modularization is the representation of the functionality of warning when a passenger is not buckled, provided occupant detection is available for that seating position, as well as also informing whether the seat belt is buckled or not for the rest of the seating places (those without occupant detection). In addition, the SBR has a "Warn Control" component which takes care on conditioning the information for the Human Machine Interface elements for realization of the indi-

Warning State

19 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

**-**

<span id="page-18-1"></span>4 2008/01/11 WP10.4 - Seat Belt Reminder IF - Diskussion paper

for seats without an Occupant Sensing System.

SBR

**AUTOSAR Confidential -**

**Figure 9. Seat Belt Reminder Model**

As can be seen in [Figure 9,](#page-18-1) the SBR calculation and SBR belt state SWC's share a number of common interface signals. The main difference between these two SWC's, from the interface point of view, is the usage of Occupant Presence State for the SBR calculation for seats with Occupant Sensing Systems or SBR Belt State Sensing

Change Info on Belt Lock State

and Pedestrian Safety Systems Domain

AUTOSAR CP R19-11

SBR Warn Request to HMI

Request of display Belt Lock State

<span id="page-19-0"></span>**4.4.1 SWC Seat Belt Reminder Calculation**

<span id="page-19-1"></span>**4.4.2 SWC Seat Belt Reminder Belt State**

and some seat positions have changed the buckle state.

<span id="page-19-2"></span>**4.4.3 SWC Seat Belt Reminder Warn Control**

passenger is not belted.

This SWC is responsible for the evaluation of the status of the Belt Lock in accordance with the information of Occupant Presence, as well as other conditions related to the vehicle motion state, e.g. warn only when the vehicle is being driven and a

This SWC is responsible for detecting the Belt Lock state for seat places where no Occupant Presence information is available, as well as evaluating other conditions related to the vehicle motion state, e.g. display only when the vehicle is being driven

This SWC is responsible for conditioning the information of the SBR SWCo's for Calculation and Belt State for the further usage in Human Machine Interface SWCo's.

20 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

<span id="page-20-0"></span>**4.5 Vehicle Crash Detection (SWCo 301 VCD)**

 Front, e.g. Front Left, Front Middle, Front Right Rear, e.g. Rear Left, Rear Middle, Rear Right; and Lateral (Side), e.g. Left Middle, Right Forward, etc.

collision directions:

tance System.

the occupants.

[ble 1](#page-21-1) and [Table 2.](#page-21-2)

es:

The VCD SWCo has the main goal of detecting vehicle collision events arising on the

The crash detection function implemented by VCD bases mainly on the information delivered by the sensors of the Sensor Pool SWCo (please refer to chapter section [4.1\)](#page-13-1). In addition, VCD can receive and use further information delivered by other sources in the vehicle, typical case are Vehicle Dynamics signals made available by Chassis components like an Electronic Stability Control device, or Environmental Information like e.g. collision object angle delivered by a forward looking Driver Assis-

In order to detect a crash event, VCD provides at least one of the following interfac-

partner, general crashworthiness behavior of the vehicle, among others.

 Crash Severity: this is an estimation of the intensity of a crash event, which depends on a number of factors, for example relative velocity between a vehicle and a crash partner, vehicle mass ratio between a vehicle and its crash

In general terms, the Crash Severity is a value that ranges from 0% for no crash over "Low" for crash events that imply low energy exchange between the crash partners up to "Very High" (100% highest detectable severity) for those events that lead to a high damage in the vehicle structure as well as to

 Crash Impact Location: this is an estimation of the geometrical region in the vehicle perimeter where the crash event takes place, e.g. Crash Deformation due to a lateral crash impact on the Left Side Middle of the vehicle. Please refer to [Figure 10](#page-21-0) for an overview. As the Crash Location cannot be determined with exactitude in real time, the concept shown on the figure aims at estimating roughly the Impact Location based on bits identifying the perimeter area. Depending on the vehicle sensing architecture, supplementary information can be provided to the VCD SWCo for better estimation of the impact location. For example, if a crash event covers the full left part of the Front vehicle, both Bit0 and Bit1 would be set active while Bit2 is inactive. In case the impact location cannot be determined accurately, all bits are set (e.g. in a system where only one satellite sensor is equipped). For other examples please refer to [Ta-](#page-21-1)

21 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

**Bit2, Bit1, Bit0 Interpretation** Binary 000 No crash impact Binary 001 Back left side impact Binary 010 Middle left side impact

**Bit2, Bit1, Bit0 Interpretation** Binary 000 No crash impact Binary 001 Front left impact Binary 010 Front middle impact

Binary 100 Front right impact

Bits of Left impact location Bits of Rear impact location Bits of Right impact location Bits of Front impact location

**Bit 0**

**Bit 1**

**Bit 2**

Binary 011 Back and middle left side impact

Binary 101 Back and forward left side impact Binary 110 Middle and forward left side impact

<span id="page-21-1"></span>Binary 111 Back, middle and forward left side impact (i.e. full lateral impact) **Table 1. Collision Side Left (would be symmetrical situation for the right side of the vehicle)**

Binary 111 Front left, middle and right impact (i.e. full frontal impact)

<span id="page-21-2"></span>**Table 2. Collision Front (would be symmetrical situation for the rear of the vehicle)**

**Bit 0 Bit 1 Bit 2**

Binary 100 Forward left side impact

Binary 011 Front left and middle impact

Binary 101 Front left and right impact Binary 110 Front right and middle impact

22 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

<span id="page-21-0"></span>**Figure 10. Definition of Crash Impact Location around the vehicle perimeter.**

**Bit 0 Bit 1 Bit 2**

and Pedestrian Safety Systems Domain

AUTOSAR CP R19-11

**Bit 0**

**Bit 1**

**Bit 2**

<span id="page-22-0"></span>**4.6 Roll- and Pitch- over Crash Detection (SWCo's 302 ROD, 303** 

The ROD and POD SWCo's are components that aim at the detection of strong rotatory events in which the vehicle turns itself around the X- (rollover) or Y- axis (pitch-

The main input for the ROD and POD functions is the information delivered by sensors measuring the vehicle rotatory velocity, as summarized on Chapter [4.1.](#page-13-1) By means of this type of sensors, the SWCo will determine if a critical inclination angle will be reached and/or surpassed, which will result in the vehicle turning around the measurement axis. To support such determination, ROD and POD utilize additional sensors like low- and mid-g lateral and longitudinal acceleration sensors mounted on

ROD and POD SWCo's provide information relative to the rotation situation, e.g. whether the vehicle turns left/right for rollover, or forward(downward) / back-

The ORA SWCo is responsible for the Deployment Strategy of the restraint systems in the vehicle, based in the first place on the information provided by the Crash Detection function VCD and the RollOver/PitchOver detection function (ROD/POD), and on the second place based on additional information, like Occupant Status information (e.g. buckled / not buckled) provided by an Occupant Detection SWCo (please refer to section [4.10\)](#page-24-1). Furthermore, ORA can also process external incoming information coming like Vehicle Dynamics information or Environmental Information delivered by other components in the vehicle, like e.g. Chassis or Driver Assistance

Decision on which concrete Actuators from the Actuator Pool (SWCo 002 AP)

 Activation timing for the selected actuators, i.e. decision of the point of time at which a determined actuator should be deployed, as well as definition of the sequence of activation over time. For example, ORA might decide that the deployment of the Belt Retractor on the driver side has to be followed by the deployment of a Knee Airbag in the Driver compartment, which in turn should be followed by the activation of the first stage of a Front Airbag; all this at different

<span id="page-22-1"></span>**4.7 Occupant Restraint System Activation (SWCo 304 ORA)**

**POD)**

the vehicle center of gravity.

Components.

points in time.

ward(upward) for pitchover. See [2.5.1](#page-8-1) for more details.

The Deployment Strategy is composed of the elements:

are to be activated (deployed), please refer to [4.2.](#page-15-0)

over).

23 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

<span id="page-23-0"></span>**4.8 Pedestrian Protection Crash Detection (SWCo 305 PCD)**

PCD SWCo calculates at least one of the following interfaces:

better estimation of the impact location.

dynamic information, like longitudinal velocity.

Front End), among others.

of the Pedestrian.

[ure 7.](#page-13-2)

The Pedestrian Crash Detection is done based on information delivered by state of the art sensors, which reside in the Sensor Pool SWco (please refer to chapter section [4.1\)](#page-13-1). The sensors are placed in several locations in the vehicle, as shown in [Fig-](#page-13-2)

Following the same principle as the counterpart SWCo for Occupant Safety VCD, the

 Pedestrian Crash Severity: this is an estimation of the intensity of a crash event, which depends on a number of factors, like velocity of the vehicle, vehicle mass, pedestrian crashworthiness behavior of the vehicle (e.g. stiff or soft

In general terms, the Crash Severity is a value that ranges from "Low" for crash events that imply low impact energy transferred by the vehicle to the Pedestrian, to "Very High" for those events that lead to a potential high injury

 Pedestrian Crash Impact Location: this is an estimation of the geometrical region in the vehicle Front where the crash event takes place, e.g. from -100% to +100% covering the vehicle front. Depending on the vehicle sensing architecture, supplementary information can be provided to the PCD system for

The PCD SWCo can use additional information like a Front End temperature sensor,

The PPA SWCo has the task to implement the deployment strategy of the Pedestrian Protection Actuators based on the information provided by the PCD SWCo. Please

Additional to the PCD information, the PPA SWCo can evaluate additional vehicle

or the Vehicle Longitudinal Velocity provided by a Chassis Component.

refer to [Figure 8](#page-15-1) for an overview of the Pedestrian Actuator SWCo's.

<span id="page-23-1"></span>**4.9 Pedestrian Protection System Activation (SWCo 306 PPA)**

24 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

<span id="page-24-1"></span><span id="page-24-0"></span>**4.10 Occupant Detection (SWCo 101 OD)**

the OD SWCo, its current purpose is to:

refer to [4.1\)](#page-13-1)

[\[1\]](#page-4-5) for a complete list of Presence Status classification elements.

Forward Face", "empty", "Adult 95% Person", etc;

Following are the Inputs to the OD SWCo (not limited to):

Information delivered by Occupant Presence Sensors

Determine the Occupant Weight on any seat in the vehicle;

The OD SWCo has the main goal of detecting the presence of an Occupant on a seat place in the vehicle. Furthermore, OD does a classification of the Occupant into one of several Presence Status, e.g. "Seat empty", "Child Seat", etc. Please refer to

The occupant detection function performed by OD bases mainly on the information delivered by Occupant Presence Sensors, which are not in the scope neither of this explanatory document nor of the main AI Table document. For the purpose of completeness, the OD SWCo was only partly modeled in the previously mentioned documents, in order to be able to provide a more complete view of the VCD and ORA SWCo's. Given this general limitation about the incompleteness of the modeling of

Classify the Occupant of any seat in the vehicle into a class, e.g. "Child Seat

 Determine the Occupant Out-of-Position seating position, e.g. Occupant in Critical Out of Position (i.e. Occupant seating very close to Airbag opening location on Front dashboard), Occupant Out of Position (Occupant seating close to Airbag opening location on Front dashboard, but not too close), Occupant In Position (Occupant seating at enough distance from Airbag opening location on Front dashboard). Please refer to [\[1\]](#page-4-5) for a complete list of possible states.

Seat Belt status and Seat Fixation status, e.g. from the Sensor Pool (please

25 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

<span id="page-25-0"></span>**5 Additional Information**

<span id="page-25-1"></span>**5.1 Detailed Explanation of the Sensor Pool Port Names.**

Following is a list of all Port Names of the Sensor Pool, please refer to [Figure 7](#page-13-2) and to [\[1\]](#page-4-5)

SnsrAOnBmpAtFrntLe AOnBmpAtFrntLe1 Acceleration Longitudinal Bumper Front Left SnsrAOnBmpAtFrntMidLe AOnBmpAtFrntMidLe1 Acceleration Longitudinal Bumper Front Mid Left SnsrAOnBmpAtFrntMid AOnBmpAtFrntMid1 Acceleration Longitudinal Bumper Front Middle SnsrAOnBmpAtFrntMidRi AOnBmpAtFrntMidRi1 Acceleration Longitudinal Bumper Front Mid Right SnsrAOnBmpAtFrntRi AOnBmpAtFrntRi1 Acceleration Longitudinal Bumper Front Right SnsrAAtFrntLe ALgtAtFrntLe1 Acceleration Longitudinal Front End Front Left SnsrAAtFrntMid ALgtAtFrntMid1 Acceleration Longitudinal Front End Front Mid SnsrAAtFrntRi ALgtAtFrntRi1 Acceleration Longitudinal Front End Front Right SnsrAOnDoorAtFrntLe ALatOnDoorAtFrntLe1 Acceleration Lateral Front Door Left SnsrAOnDoorAtFrntRi ALatOnDoorAtFrntRi1 Acceleration Lateral Front Door Right SnsrAOnDoorAtReLe ALatOnDoorAtReLe1 Acceleration Lateral Rear Door Left SnsrAOnDoorAtReRi ALatOnDoorAtReRi1 Acceleration Lateral Rear Door Right SnsrAAtReLe ALgtAtReLe1 Acceleration Longitudinal Rear End Rear Left SnsrAAtReMid ALgtAtReMid1 Acceleration Longitudinal Rear End Rear Mid SnsrAAtReRi ALgtAtReRi1 Acceleration Longitudinal Rear End Rear Right

SnsrALgtAtCen ALgtAtCen1 Acceleration Longitudinal Center (e.g. Tunnel) SnsrALatAtCen ALatAtCen1 Acceleration Lateral Center (e.g. Tunnel) SnsrAUpwAtCen AUpwAtCen1 Acceleration Upwards Center (e.g. Tunnel) SnsrPInDoorAtFrntLe PInDoorAtFrntLe Pressure Door Front Left SnsrPInDoorAtFrntRi PInDoorAtFrntRi Pressure Door Front Right SnsrPInDoorAtReLe PInDoorAtReLe Pressure Door Rear Left SnsrPInDoorAtReRi PInDoorAtReRi Pressure Door Rear Right

BltLockAtRowFirstMid BltLockStAtRowFirstMid Buckle Not relevant First Seat Row Mid BltLockAtPass BltLockStAtPass Buckle Not relevant Passenger seat BltLockAtRowSecLe BltLockStAtRowSecLe Buckle Not relevant Second Seat Row Left BltLockAtRowSecMid BltLockStAtRowSecMid Buckle Not relevant Second Seat Row Mid BltLockAtRowSecRi BltLockStAtRowSecRi Buckle Not relevant Second Seat Row Right BltLockAtRowThrdLe BltLockStAtRowThrdLe Buckle Not relevant Third Seat Row Left BltLockAtRowThrdMid BltLockStAtRowThrdMid Buckle Not relevant Third Seat Row Mid BltLockAtRowThrdRi BltLockStAtRowThrdRi Buckle Not relevant Third Seat Row Right

SnsrAAtFrntLe ALatAtFrntLe1 Acceleration Lateral Front End Left SnsrAAtFrntMid ALatAtFrntMid1 Acceleration Lateral Front End Mid SnsrAAtFrntRi ALatAtFrntRi1 Acceleration Lateral Front End Right SnsrAOnDoorAtFrntLe ALgtOnDoorAtFrntLe1 Acceleration Longitudinal Front Door Left SnsrAOnDoorAtFrntRi ALgtOnDoorAtFrntRi1 Acceleration Longitudinal Front Door Right SnsrAOnDoorAtReLe ALgtOnDoorAtReLe1 Acceleration Longitudinal Rear Door Left SnsrAOnDoorAtReRi ALgtOnDoorAtReRi1 Acceleration Longitudinal Rear Door Right SnsrAAtReLe ALatAtReLe1 Acceleration Lateral Rear End Left SnsrAAtReMid ALatAtReMid1 Acceleration Lateral Rear End Mid SnsrAAtReRi ALatAtReRi1 Acceleration Lateral Rear End Right SnsrAAtApilLe ALatAtApilLe1 Acceleration Lateral A Pillar Left SnsrAAtApilLe ALgtAtApilLe1 Acceleration Longitudinal A Pillar Left SnsrAAtApilRi ALatAtApilRi1 Acceleration Lateral A Pillar Right SnsrAAtApilRi ALgtAtApilRi1 Acceleration Longitudinal A Pillar Right SnsrAAtBpilLe ALatAtBpilLe1 Acceleration Lateral B Pillar Left SnsrAAtBpilLe ALgtAtBpilLe1 Acceleration Longitudinal B Pillar Left SnsrAAtBpilRi ALatAtBpilRi1 Acceleration Lateral B Pillar Right SnsrAAtBpilRi ALgtAtBpilRi1 Acceleration Longitudinal B Pillar Right SnsrAAtCpilLe ALatAtCpilLe1 Acceleration Lateral C Pillar Left SnsrAAtCpilLe ALgtAtCpilLe1 Acceleration Longitudinal C Pillar Left SnsrAAtCpilRi ALatAtCpilRi1 Acceleration Lateral C Pillar Right SnsrAAtCpilRi ALgtAtCpilRi1 Acceleration Longitudinal C Pillar Right SnsrRngMidForALgtAtCen ALgtAtCenWithRngMid Acceleration Longitudinal Center (e.g. Tunnel) SnsrRngMidForALatAtCen ALatAtCenWithRngMid Acceleration Lateral Center (e.g. Tunnel) SnsrRngMidForAUpwAtCen AUpwAtCenWithRngMid Acceleration Upwards Center (e.g. Tunnel) SnsrRngLoForALgtAtCen ALgtAtCenWithRngLo Acceleration Longitudinal Center (e.g. Tunnel) SnsrRngLoForALatAtCen ALatAtCenWithRngLo Acceleration Lateral Center (e.g. Tunnel) SnsrRngLoForAUpwAtCen AUpwAtCenWithRngLo Acceleration Upwards Center (e.g. Tunnel) SnsrPitchRateAtCen PitchRateAtCen Acceleration Rotational Center (e.g. Tunnel) SnsrRollRateAtCen RollRateAtCen Acceleration Rotational Center (e.g. Tunnel) SnsrYawRateAtCen (Future Release) YawRateAtCen Acceleration Rotational Center (e.g. Tunnel)

BltLockAtDrvr BltLockStAtDrvr Buckle Not relevant Driver Seat

SnsrTAtBmp TAtBmp Temperature Not relevant Bumper

**SWC Name (Provider) Sensor Port Name Sensor Type Sensing direction Location Detailed Location**

26 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

<span id="page-26-0"></span>**5.2 Detailed Explanation of the Actuator Pool Port Names.**

**Actuator Port Name Interface type Actuator type Location Detailed** 

to [\[1\]](#page-4-5)

Following is a list of all Port Names of the Actuator Pool, please refer to [Figure 8](#page-15-1) and

ActvtOfActrAtHoodForPedProtn Activation e.g. Motor Hood Front End Pedestrian Protection ActvtOfActrAtApilLeForPedProtn Activation e.g. Airbag A Pillar Pedestrian Protection ActvtOfActrAtApilRiForPedProtn Activation e.g. Airbag A Pillar Pedestrian Protection ActvtOfActrAtRoofForPedProtn Activation e.g. Airbag Roof Pedestrian Protection ActvtOfActrAtBmpForPedProtn Activation e.g. Airbag Bumper Pedestrian Protection CtrlOfActrAtHoodForPedProtn Control e.g. Motor Hood Front End Pedestrian Protection CtrlOfActrAtApilLeForPedProtn Control e.g. Airbag A Pillar Pedestrian Protection CtrlOfActrAtApilRiForPedProtn Control e.g. Airbag A Pillar Pedestrian Protection CtrlOfActrAtRoofForPedProtn Control e.g. Airbag Roof Pedestrian Protection CtrlOfActrAtBmpForPedProtn Control e.g. Airbag Bumper Pedestrian Protection ActvtOfActrAirbFrntAtDrvr Activation Airbag Driver Side Crash Restraint CtrlOfActrAirbFrntAtDrvr Control Airbag Driver Side Crash Restraint ActvtOfActrAirbFrntAtRowFirstMid Activation Airbag First Seat Row Mid Crash Restraint CtrlOfActrAirbFrntAtRowFirstMid Control Airbag First Seat Row Mid Crash Restraint ActvtOfActrAirbFrntAtPass Activation Airbag Passenger side Crash Restraint CtrlOfActrAirbFrntAtPass Control Airbag Passenger side Crash Restraint ActvtOfActrKneeProtnAtDrvr Activation Airbag Driver Side Crash Restraint CtrlOfActrKneeProtnAtDrvr Control Airbag Driver Side Crash Restraint ActvtOfActrKneeProtnAtRowFirstMid Activation Airbag First Seat Row Mid Crash Restraint CtrlOfActrKneeProtnAtRowFirstMid Control Airbag First Seat Row Mid Crash Restraint ActvtOfActrKneeProtnAtPass Activation Airbag Passenger side Crash Restraint CtrlOfActrKneeProtnAtPass Control Airbag Passenger side Crash Restraint ActvtOfActrCurtAirbAtLe Activation Airbag Left End Left Crash Restraint CtrlOfActrCurtAirbAtLe Control Airbag Left End Left Crash Restraint ActvtOfActrCurtAirbAtRi Activation Airbag Right End Right Crash Restraint CtrlOfActrCurtAirbAtRi Control Airbag Right End Right Crash Restraint ActvtOfActrPelvProtnAtDrvr Activation e.g. Airbag Driver Side Crash Restraint CtrlOfActrPelvProtnAtDrvr Control e.g. Airbag Driver Side Crash Restraint ActvtOfActrPelvProtnAtPass Activation e.g. Airbag Passenger side Crash Restraint CtrlOfActrPelvProtnAtPass Control e.g. Airbag Passenger side Crash Restraint ActvtOfActrPelvProtnAtRowSecLe Activation e.g. Airbag Second Seat Row Left Crash Restraint CtrlOfActrPelvProtnAtRowSecLe Control e.g. Airbag Second Seat Row Left Crash Restraint ActvtOfActrPelvProtnAtRowSecRi Activation e.g. Airbag Second Seat Row Right Crash Restraint CtrlOfActrPelvProtnAtRowSecRi Control e.g. Airbag Second Seat Row Right Crash Restraint ActvtOfActrPelvProtnAtRowThrdLe Activation e.g. Airbag Third Seat Row Left Crash Restraint CtrlOfActrPelvProtnAtRowThrdLe Control e.g. Airbag Third Seat Row Left Crash Restraint ActvtOfActrPelvProtnAtRowThrdRi Activation e.g. Airbag Third Seat Row Right Crash Restraint CtrlOfActrPelvProtnAtRowThrdRi Control e.g. Airbag Third Seat Row Right Crash Restraint ActvtOfActrAirbSideAtDrvr Activation Airbag Driver Side Crash Restraint CtrlOfActrAirbSideAtDrvr Control Airbag Driver Side Crash Restraint ActvtOfActrAirbSideAtPass Activation Airbag Passenger side Crash Restraint CtrlOfActrAirbSideAtPass Control Airbag Passenger side Crash Restraint ActvtOfActrAirbSideAtRowSecLe Activation Airbag Second Seat Row Left Crash Restraint CtrlOfActrAirbSideAtRowSecLe Control Airbag Second Seat Row Left Crash Restraint ActvtOfActrAirbSideAtRowSecRi Activation Airbag Second Seat Row Right Crash Restraint CtrlOfActrAirbSideAtRowSecRi Control Airbag Second Seat Row Right Crash Restraint ActvtOfActrAirbSideAtRowThrdLe Activation Airbag Third Seat Row Left Crash Restraint CtrlOfActrAirbSideAtRowThrdLe Control Airbag Third Seat Row Left Crash Restraint ActvtOfActrAirbSideAtRowThrdRi Activation Airbag Third Seat Row Right Crash Restraint CtrlOfActrAirbSideAtRowThrdRi Control Airbag Third Seat Row Right Crash Restraint

27 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

AUTOSAR CP R19-11

**Purpose**

**Location**

**Actuator Port Name Interface type Actuator type Location Detailed** 

ActvtOfActrRollbarAtLe Activation Rollbar Left End Left Rollover Protection ActvtOfActrRollbarAtRi Activation Rollbar Right End Right Rollover Protection ActvtOfActrHdrestAtDrvr Activation Head Rest Driver Side Crash Restraint CtrlOfActrHdrestAtDrvr Control Head Rest Driver Side Crash Restraint ActvtOfActrHdrestAtRowFirstMid Activation Head Rest First Seat Row Mid Crash Restraint CtrlOfActrHdrestAtRowFirstMid Control Head Rest First Seat Row Mid Crash Restraint ActvtOfActrHdrestAtPass Activation Head Rest Passenger side Crash Restraint CtrlOfActrHdrestAtPass Control Head Rest Passenger side Crash Restraint ActvtOfActrHdrestAtRowSecLe Activation Head Rest Second Seat Row Left Crash Restraint CtrlOfActrHdrestAtRowSecLe Control Head Rest Second Seat Row Left Crash Restraint ActvtOfActrHdrestAtRowSecMid Activation Head Rest Second Seat Row Mid Crash Restraint CtrlOfActrHdrestAtRowSecMid Control Head Rest Second Seat Row Mid Crash Restraint ActvtOfActrHdrestAtRowSecRi Activation Head Rest Second Seat Row Right Crash Restraint CtrlOfActrHdrestAtRowSecRi Control Head Rest Second Seat Row Right Crash Restraint ActvtOfActrHdrestAtRowThrdLe Activation Head Rest Third Seat Row Left Crash Restraint CtrlOfActrHdrestAtRowThrdLe Control Head Rest Third Seat Row Left Crash Restraint ActvtOfActrHdrestAtRowThrdMid Activation Head Rest Third Seat Row Mid Crash Restraint CtrlOfActrHdrestAtRowThrdMid Control Head Rest Third Seat Row Mid Crash Restraint ActvtOfActrHdrestAtRowThrdRi Activation Head Rest Third Seat Row Right Crash Restraint CtrlOfActrHdrestAtRowThrdRi Control Head Rest Third Seat Row Right Crash Restraint ActvtOfActrFuCutOff Activation Not relevant Not relevant Crash Protection ActvtOfActrBattCutOff Activation Not relevant Not relevant Crash Protection ActvtOfActrBltTensnrAtDrvr Activation Belt Tensioner Driver Side Crash Restraint CtrlOfActrBltTensnrAtDrvr Control Belt Tensioner Driver Side Crash Restraint ActvtOfActrBltTensnrAtRowFirstMid Activation Belt Tensioner First Seat Row Mid Crash Restraint CtrlOfActrBltTensnrAtRowFirstMid Control Belt Tensioner First Seat Row Mid Crash Restraint ActvtOfActrBltTensnrAtPass Activation Belt Tensioner Passenger side Crash Restraint CtrlOfActrBltTensnrAtPass Control Belt Tensioner Passenger side Crash Restraint ActvtOfActrBltTensnrAtRowSecLe Activation Belt Tensioner Second Seat Row Left Crash Restraint CtrlOfActrBltTensnrAtRowSecLe Control Belt Tensioner Second Seat Row Left Crash Restraint ActvtOfActrBltTensnrAtRowSecMid Activation Belt Tensioner Second Seat Row Mid Crash Restraint CtrlOfActrBltTensnrAtRowSecMid Control Belt Tensioner Second Seat Row Mid Crash Restraint ActvtOfActrBltTensnrAtRowSecRi Activation Belt Tensioner Second Seat Row Right Crash Restraint CtrlOfActrBltTensnrAtRowSecRi Control Belt Tensioner Second Seat Row Right Crash Restraint ActvtOfActrBltTensnrAtRowThrdLe Activation Belt Tensioner Third Seat Row Left Crash Restraint CtrlOfActrBltTensnrAtRowThrdLe Control Belt Tensioner Third Seat Row Left Crash Restraint ActvtOfActrBltTensnrAtRowThrdMid Activation Belt Tensioner Third Seat Row Mid Crash Restraint CtrlOfActrBltTensnrAtRowThrdMid Control Belt Tensioner Third Seat Row Mid Crash Restraint ActvtOfActrBltTensnrAtRowThrdRi Activation Belt Tensioner Third Seat Row Right Crash Restraint CtrlOfActrBltTensnrAtRowThrdRi Control Belt Tensioner Third Seat Row Right Crash Restraint ActvtOfActrAnchrfitgTensnrAtDrvr Activation Anchor Fitting Tensioner Driver Side Crash Restraint CtrlOfActrAnchrfitgTensnrAtDrvr Control Anchor Fitting Tensioner Driver Side Crash Restraint ActvtOfActrAnchrfitgTensnrAtRowFirstMid Activation Anchor Fitting Tensioner First Seat Row Mid Crash Restraint CtrlOfActrAnchrfitgTensnrAtRowFirstMid Control Anchor Fitting Tensioner First Seat Row Mid Crash Restraint ActvtOfActrAnchrfitgTensnrAtPass Activation Anchor Fitting Tensioner Passenger side Crash Restraint CtrlOfActrAnchrfitgTensnrAtPass Control Anchor Fitting Tensioner Passenger side Left Crash Restraint ActvtOfActrAnchrfitgTensnrAtRowSecLe Activation Anchor Fitting Tensioner Second Seat Row Left Crash Restraint CtrlOfActrAnchrfitgTensnrAtRowSecLe Control Anchor Fitting Tensioner Second Seat Row Mid Crash Restraint ActvtOfActrAnchrfitgTensnrAtRowSecMid Activation Anchor Fitting Tensioner Second Seat Row Mid Crash Restraint CtrlOfActrAnchrfitgTensnrAtRowSecMid Control Anchor Fitting Tensioner Second Seat Row Mid Crash Restraint ActvtOfActrAnchrfitgTensnrAtRowSecRi Activation Anchor Fitting Tensioner Second Seat Row Right Crash Restraint CtrlOfActrAnchrfitgTensnrAtRowSecRi Control Anchor Fitting Tensioner Second Seat Row Right Crash Restraint ActvtOfActrAnchrfitgTensnrAtRowThrdLe Activation Anchor Fitting Tensioner Third Seat Row Left Crash Restraint CtrlOfActrAnchrfitgTensnrAtRowThrdLe Control Anchor Fitting Tensioner Third Seat Row Left Crash Restraint ActvtOfActrAnchrfitgTensnrAtRowThrdMid Activation Anchor Fitting Tensioner Third Seat Row Mid Crash Restraint CtrlOfActrAnchrfitgTensnrAtRowThrdMid Control Anchor Fitting Tensioner Third Seat Row Mid Crash Restraint ActvtOfActrAnchrfitgTensnrAtRowThrdRi Activation Anchor Fitting Tensioner Third Seat Row Right Crash Restraint CtrlOfActrAnchrfitgTensnrAtRowThrdRi Control Anchor Fitting Tensioner Third Seat Row Right Crash Restraint

28 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

AUTOSAR CP R19-11

**Purpose**

**Location**

**Actuator Port Name Interface type Actuator type Location Detailed** 

ActvtOfActrBltLimrAtDrvr Activation Belt Limiter Driver Side Crash Restraint CtrlOfActrBltLimrAtDrvr Control Belt Limiter Driver Side Crash Restraint ActvtOfActrBltLimrAtRowFirstMid Activation Belt Limiter First Seat Row Mid Crash Restraint CtrlOfActrBltLimrAtRowFirstMid Control Belt Limiter First Seat Row Mid Crash Restraint ActvtOfActrBltLimrAtPass Activation Belt Limiter Passenger side Crash Restraint CtrlOfActrBltLimrAtPass Control Belt Limiter Passenger side Crash Restraint ActvtOfActrBltLimrAtRowSecLe Activation Belt Limiter Second Seat Row Left Crash Restraint CtrlOfActrBltLimrAtRowSecLe Control Belt Limiter Second Seat Row Left Crash Restraint ActvtOfActrBltLimrAtRowSecMid Activation Belt Limiter Second Seat Row Mid Crash Restraint CtrlOfActrBltLimrAtRowSecMid Control Belt Limiter Second Seat Row Mid Crash Restraint ActvtOfActrBltLimrAtRowSecRi Activation Belt Limiter Second Seat Row Right Crash Restraint CtrlOfActrBltLimrAtRowSecRi Control Belt Limiter Second Seat Row Right Crash Restraint ActvtOfActrBltLimrAtRowThrdLe Activation Belt Limiter Third Seat Row Left Crash Restraint CtrlOfActrBltLimrAtRowThrdLe Control Belt Limiter Third Seat Row Left Crash Restraint ActvtOfActrBltLimrAtRowThrdMid Activation Belt Limiter Third Seat Row Mid Crash Restraint CtrlOfActrBltLimrAtRowThrdMid Control Belt Limiter Third Seat Row Mid Crash Restraint ActvtOfActrBltLimrAtRowThrdRi Activation Belt Limiter Third Seat Row Right Crash Restraint CtrlOfActrBltLimrAtRowThrdRi Control Belt Limiter Third Seat Row Right Crash Restraint ActvtOfActrBucRtrctrAtDrvr Activation Buckle Retractor Driver Side Crash Restraint CtrlOfActrBucRtrctrAtDrvr Control Buckle Retractor Driver Side Crash Restraint ActvtOfActrBucRtrctrAtRowFirstMid Activation Buckle Retractor First Seat Row Mid Crash Restraint CtrlOfActrBucRtrctrAtRowFirstMid Control Buckle Retractor First Seat Row Mid Crash Restraint ActvtOfActrBucRtrctrAtPass Activation Buckle Retractor Passenger side Crash Restraint CtrlOfActrBucRtrctrAtPass Control Buckle Retractor Passenger side Crash Restraint ActvtOfActrBucRtrctrAtRowSecLe Activation Buckle Retractor Second Seat Row Left Crash Restraint CtrlOfActrBucRtrctrAtRowSecLe Control Buckle Retractor Second Seat Row Left Crash Restraint ActvtOfActrBucRtrctrAtRowSecMid Activation Buckle Retractor Second Seat Row Mid Crash Restraint CtrlOfActrBucRtrctrAtRowSecMid Control Buckle Retractor Second Seat Row Mid Crash Restraint ActvtOfActrBucRtrctrAtRowSecRi Activation Buckle Retractor Second Seat Row Right Crash Restraint CtrlOfActrBucRtrctrAtRowSecRi Control Buckle Retractor Second Seat Row Right Crash Restraint ActvtOfActrBucRtrctrAtRowThrdLe Activation Buckle Retractor Third Seat Row Left Crash Restraint CtrlOfActrBucRtrctrAtRowThrdLe Control Buckle Retractor Third Seat Row Left Crash Restraint ActvtOfActrBucRtrctrAtRowThrdMid Activation Buckle Retractor Third Seat Row Mid Crash Restraint CtrlOfActrBucRtrctrAtRowThrdMid Control Buckle Retractor Third Seat Row Mid Crash Restraint ActvtOfActrBucRtrctrAtRowThrdRi Activation Buckle Retractor Third Seat Row Right Crash Restraint CtrlOfActrBucRtrctrAtRowThrdRi Control Buckle Retractor Third Seat Row Right Crash Restraint

29 of 29 Document ID 271: AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety - AUTOSAR confidential -

and Pedestrian Safety Systems Domain

**Location**

AUTOSAR CP R19-11

**Purpose**