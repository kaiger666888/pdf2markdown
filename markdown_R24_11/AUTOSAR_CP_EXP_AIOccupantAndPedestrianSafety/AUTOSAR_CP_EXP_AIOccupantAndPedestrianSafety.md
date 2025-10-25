Explanation of Application

Interfaces of Occupant and

Pedestrian Safety Systems

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

5

1 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

published

• Changed Document Status from Final to

Domain

**Document Change History**

<span id="page-0-0"></span>**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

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

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 271

and Pedestrian Safety Systems Domain

• Editorial changes

• Editorial changes

4

2 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

AUTOSAR Release Management

2016-11-30 4.3.0

2014-10-31 4.2.1

2010-02-02 3.1.4

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

and Pedestrian Safety Systems Domain

• Added Crash Status (SWCo 003 CS)

• Updated coordinate reference system

• Corrected location of paragrph related to Sensor Safety Requirements to be in

Detection (SWCo's 302 ROD, 303 POD)

• Added Roll- and Pitch- over Crash

with roll and pitch polarities

Sensor Pool chapter

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

and Pedestrian Safety Systems Domain

[1 Purpose of this Document](#page-4-0) 5

[2 Description of Terms and Concepts](#page-5-0) 6

[3 Architecture Overview](#page-12-0) 13

[4 Description of Software Compositions and Components](#page-14-0) 15

[5 Additional Information](#page-25-0) 26

4 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

[5.1 Detailed Explanation of the Sensor Pool Port Names](#page-25-1) . . . . . . . . . . . 26 [5.2 Detailed Explanation of the Actuator Pool Port Names.](#page-27-0) . . . . . . . . . . 28

[3.1 Variant Handling](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Sensor Pool \(SWCo 001 SP\)](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Actuator Pool \(SWCo 002 AP\)](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3 Crash Status \(SWCo 003 CS\)](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.4 Seat Belt Reminder \(SWCo 102 SBR\)](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [4.4.1 SWC Seat Belt Reminder Calculation](#page-19-1) . . . . . . . . . . . . . . 20 [4.4.2 SWC Seat Belt Reminder Belt State](#page-20-0) . . . . . . . . . . . . . . . 21 [4.4.3 SWC Seat Belt Reminder Warn Control](#page-20-1) . . . . . . . . . . . . . 21 [4.5 Vehicle Crash Detection \(SWCo 301 VCD\)](#page-20-2) . . . . . . . . . . . . . . . . . 21 [4.6 Roll- and Pitch- over Crash Detection \(SWCo's 302 ROD, 303 POD\)](#page-22-0) . . 23 [4.7 Occupant Restraint System Activation \(SWCo 304 ORA\)](#page-22-1) . . . . . . . . . 23 [4.8 Pedestrian Protection Crash Detection \(SWCo 305 PCD\)](#page-23-0) . . . . . . . . . 24 [4.9 Pedestrian Protection System Activation \(SWCo 306 PPA\)](#page-24-0) . . . . . . . . 25 [4.10 Occupant Detection \(SWCo 101 OD\)](#page-24-1) . . . . . . . . . . . . . . . . . . . . 25

[1.1 References](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[2.1 Acronyms and abbreviations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Introduction into domain "Occupant and Pedestrian Safety"](#page-6-0) . . . . . . . 7 [2.3 OPS Phases \(Event Timeline\)](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.3.1 Pre-Crash Phase](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.3.2 Post-Crash Phases:](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.4 Domain Modeling](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.5 Reference System](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.5.1 Reference Coordinate System](#page-9-1) . . . . . . . . . . . . . . . . . . 10 [2.5.2 Naming convention for Seat Positions](#page-10-0) . . . . . . . . . . . . . . 11

**Contents**

and Pedestrian Safety Systems Domain

<span id="page-4-0"></span>**1 Purpose of this Document**

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

<span id="page-4-3"></span>[2] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

trian Safety Systems".

<span id="page-4-1"></span>**1.1 References**

<span id="page-4-2"></span>[1] Generic Structure Template

This document provides background information such as design decisions that lead to the Application Interfaces definition standardized for the domain "Occupant and Pedes-

5 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

and Pedestrian Safety Systems Domain

<span id="page-5-0"></span>**2 Description of Terms and Concepts**

<span id="page-5-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:** AB Airbag

IF Interface

AI Application Interface COOP Critical Out of Position eCall Emergency Call

OD Occupant Detection OOP Out Of Position

SBR Seat Belt Reminder SRS Safety Restraint System SWC Software Component SWCo Software Composition VCD Vehicle Crash Detection ROD Rollover Crash Detection POD Pitchover Crash Detection VH Variant Handling concept

SP Sensor Pool AP Actuator Pool CS Crash Status

ACC Adaptive Cruise Controll RSM Restraint System Monitoring VCP Vehicle Crash Prediction PCP Pedestrian Crash Prediction OPC Occupant Pre Conditioning RSP Restraint System Pre conditioning

VCD Vehicle Crash Detection PCI Post Crash Information

**Terms: Description:**

PPP Pedestrian Protection system Pre conditioning

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Antisubmarine Term used in restraint systems for automotive applications related to an AB that

better position relative to the Front AB. **Table 2.2: Definition of terms in the scope of this Document**

6 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

upon deployment prevents a front row passenger from diving below the dashboard by lifting the person's lower body. Thus the person is brought into a

OPSS OPS Systems

HMI Human Machine Interface

OPS Occupant and Pedestrian Safety

ORA Occupant Restraint Activation PCD Pedestrian Crash Detection

PPA Pedestrian Protection Actuator Activation

and Pedestrian Safety Systems Domain

<span id="page-6-0"></span>**2.2 Introduction into domain "Occupant and Pedestrian Safety"**

ground, as an example in case of a rollover situation.

OPS phases and their corresponding events.

<span id="page-6-1"></span>**2.3 OPS Phases (Event Timeline)**

Explenatory document.

<span id="page-6-2"></span>**2.3.1 Pre-Crash Phase**

**Normal Driving:**

tected

The field of Occupant and Pedestrian Safety aims at protecting both vehicle occupants as well as pedestrians in the eventuality of a crash. In this sense, "crash" is a rather broad term used to categorized situations in which the vehicle is either colliding with an obstacle (frontally, laterally, rear), or with a pedestrian frontally or even against the

The notion of "crash" or "accident" shapes the scope of OPS making it an event driven domain. For example, the event of a vehicle side collision with a light pole would trigger an SRS to deploy a lateral airbag to prevent the occupant being hit by a vehicle structure, like a door or the C-Pillar, which is under deformation due to the struck.

The event oriented nature of OPS systems make it suitable to model the domain as a chain of phases, each of which is entered after a determined event is triggered. The timeline in the next section aims at providing a graphical representation of the main

Figure [2.1](#page-8-1) shows a time line where the most important OPS phases are summarized. A Sensor Signal curve is used representatively to depict different crash phases. Each of the OPS phases is modelled as consisting of two sub-phases which provide further

This OPS phases are available for other domains to know in which phase of the event the vehicle is. A simple Post-Crash / Pre-crash classification is generally sufficent for other domains, however a more refine definition was proposed into previous version of

The Vehicle is in a condition with ignition ON (either in still stand or moving) and there

• Normal driving: in this sub-state no significant probability of crash has been de-

• Normal driving with small risk of crash: in this sub-state there is a small probability for crash, but still the vehicle contact-based crash sensors have not detected the event. In this phase a minimum of crash risk is present, an example would be

7 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

situations where a vehicle Stability Control mechanism is actuating.

detail about the vehicle situation regarding to a crash event situation.

Figure [2.1](#page-8-1) provides the correspondances between thoses two definitions.

The pre-Crash phases can be divided into more refined sub-phases:

is a very low probability of a crash. Sub-phases are:

and Pedestrian Safety Systems Domain

The Vehicle is in a situation out of normal driving conditions, where there exists an indication that the probability of a crash is greater than a certain threshold. Reversible actuators are activated usually in this phase e.g. to bring occupants into a correct seating position for optimal protection by SRS in case of a following crash. Sub-phases

• Still avoidable crash: a pre-crash system has detected a hazard of collision but still evaluates a chance for avoiding a crash, e.g. by means of a haptic warning,

• Non-avoidable crash: a pre-crash system concludes that given the current dynamics of the vehicle and its environment, that a collision cannot be avoided

**In-Crash: Undetermined collision** For Front, Side, Pedestrian and Rear, this phase starts with the first contact of the vehicle with an obstacle, for example another vehicle, or a Vulnerable Road User, for example a pedestrian. For the special case of Rollover and Pitchover, In-Crash is entered after having reached a definite threshold, e.g. inclination angle. In the In-Crash Undetermined collision, the on board crash contact sensors measure activity but it is still too early to conclude about what type of situation the vehicle is in, e.g. in a so called "misuse" situation like a rough road drive, or in a

In the In-Crash Determined collision situation usually the non-reversible actuators are activated. A crash event is further categorized according to its severity, which can range from light (e.g. activate the belt retractor) up to high (e.g. activate second stage

• Return to normal driving conditions in case of light severity In-Crash events, thus

• Post-deployment: first actions are taken after a crash situation has been confirmed. Example actions could be the automatic unlocking of the vehicle doors

• Post-crash: the vehicle has reached again stand still, thus place Emergency Call

8 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

This state is entered after an In-Crash situation that will be followed by:

providing the opportunity to handle multiple crash events

• Reaching Stand Still after an In-Crash situation

• After Restraint actuators have been activated

emergency breaking or evasive maneuvers, among others.

**Pre-Crash:**

anymore.

collision with a rigid object.

<span id="page-7-0"></span>**2.3.2 Post-Crash Phases:**

of an airbag).

**Post-Crash:**

Sub-phases:

**In-Crash: Determined collision**

are:

and Pedestrian Safety Systems Domain

<span id="page-8-1"></span>**Figure 2.1: OPSS Phases**

The scope of the present domain at hand is limited to the Passive Safety Functions.

mation provided from those systems can be used within the OPSS domain.

(named here "Function"), "Sensor" and "Actuator".

Other functions, like those from Driver Assistance systems e.g. ACC or Active Safety systems like ESC are part of Chassis domain and not included here. However, infor-

Figure [2.2](#page-9-2) provides a graphical representation of the OPSS Domain. The Domain Model takes into account on the one hand the event- driven nature as depicted in Figure [2.1](#page-8-1) as well as the AUTOSAR categorization for SW Components "Application"

9 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

<span id="page-8-0"></span>**2.4 Domain Modeling**

and Pedestrian Safety Systems Domain

<span id="page-9-2"></span>**Figure 2.2: OPSS Domain Model**

In order to ensure consistent interpretation of the Interface Elements for the OPSS Domain, a series of state of the art reference systems have been adopted. Following

10 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

The coordinate reference system used in the OPSS is shown in Figure [2.3:](#page-10-1)

<span id="page-9-0"></span>**2.5 Reference System**

is a short summary of them.

<span id="page-9-1"></span>**2.5.1 Reference Coordinate System**

and Pedestrian Safety Systems Domain

<span id="page-10-1"></span>**Figure 2.3: Coordinate Reference System for OPSS**

This Coordinate Reference System is of relative nature, as opposed to alternative fixedpoint Coordinate Systems, like a Center of Gravity-based system. For OPS domain, the primary relevance is the ability to determine in the first place the direction of vehicle deformation, while on the second place its corresponding severity. For example, the direction of vehicle deformation in a Front Crash event would determine that the possible Restraint System Actuators to get activated are only the Belt Retractors and Airbags; while the severity of the impact, which can be measured in terms of vehicle deformation, would determine which concrete Belt Retractors and / or Airbags should

For the naming of the seat positions, e.g. for the purpose of the Seat Belt Reminder function, or for the interpretation of the Actuator Positions in the vehicle, the reference system depicted in Figure [2.4](#page-11-0) has been adopted. The convention provides for a unique naming of the second and third seat rows in the vehicle, but allows some flexibility in the naming of the first row. The flexibility for the first row is required in the OPS Domain, as important functionalities are often to be coupled to the Driver or Passenger Side, and should always stay consistent with the corresponding occupant position in Right or Left Steering vehicles, like e.g. driver specific actuators; while other functionalities might be dependent on an absolute vehicle side, i.e. left or right, regardless of a vehicle being

11 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

be deployed.

Right or Left Steering.

<span id="page-10-0"></span>**2.5.2 Naming convention for Seat Positions**

and Pedestrian Safety Systems Domain

<span id="page-11-0"></span>**Figure 2.4: Reference System for naming of Occupant Seating Positions in the vehicle**

12 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

and Pedestrian Safety Systems Domain

In order to standardize Application Interfaces, the OPS Domain Model has been split into exemplary SW Compositions, following the principles as detailed above Fig-

<span id="page-12-1"></span>**Figure 3.1: OPSS SWCo Decomposition (Exemplary)**

The SW Compositions from Figure [3.1](#page-12-1) can be interconnected among each other as well as with other AUTOSAR Domains (e.g. Chassis Domain). An overview of these connections is depicted in Figure [3.2.](#page-13-1) The SWCo's with grey background are not included in the current standardization, but will be standardized in the future. A special case is the Occupant Detection SWCo, where some interfaces are already defined

13 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

within this release while others will be standardized in the future.

<span id="page-12-0"></span>**3 Architecture Overview**

ure [2.1\)](#page-8-1).

and Pedestrian Safety Systems Domain

<span id="page-13-1"></span>**Figure 3.2: Overall SW Composition and Interaction with other Domains**

The OPS Autosar IF's as explained in this document represent the most typical applications of state of the art restraint systems. This does not imply that any OPS system implementing Autosar IF's will have exactly the same IF blueprint as any other system. In the practice there will be many variants reflecting the requirements posed to the implementation of the particular restraint system. In order to handle these variants, the Autosar metamodel provides a modelling concept that makes it feasible to model such

For OPS systems there are no fixed variants for the current release, but this might be

14 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

diversity in the interface elements. Please refer to [\[1\]](#page-4-2) for more information.

<span id="page-13-0"></span>**3.1 Variant Handling**

extended or implemented in the future.

and Pedestrian Safety Systems Domain

<span id="page-14-0"></span>**4 Description of Software Compositions and**

The OPS Domain implements its detection function based on state of the art sensing technologies for the In-Crash functions and advanced sensing for the Normal Driving

For In-Crash functions, the sensor technologies and its potential locations can be seen on Figure [4.1.](#page-14-2) The location naming adopted is valid for both left and right side steering

<span id="page-14-2"></span>**Figure 4.1: Sensor Location in the vehicle for In-Crash functions.**

15 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

Following is a detailed view of the SWCo depicted on Figure [3.1.](#page-12-1)

**Components**

and Pre-Crash functions.

wheel vehicles.

<span id="page-14-1"></span>**4.1 Sensor Pool (SWCo 001 SP)**

and Pedestrian Safety Systems Domain

The Sensors are modelled as SWC's that belong to a Sensor Pool SW-Composition. For acceleration measuring sensors, following groups can be identified for standard-

• Acceleration Internal: this is a group of sensors built-in into a Control Unit located typically in a well protected position in the interior of the vehicle, e.g. the vehicle

**–** Acceleration Low Range: typical measuring range around +/-10g

**–** Acceleration Mid Range: typical measuring range around +/-100g

suring range than the internal sensors, for example, +/-800 g.

**–** Acceleration Central: this is the default type of sensors, with a typical mea-

• Acceleration External: this is the group of sensors mounted in the periphery of the vehicle. They can be either mono axial or biaxial, e.g. longitudinal and lateral measurement, or only longitudinal or only lateral. Due to their exposure to the surroundings of the car, these sensors are characterized by much higher mea-

The sensor data, both for the external and internal ranges can be either raw values or

The SWC's of the Sensor Pool Composition can also be categorized according to their sensing technology. In principle any Sensor SWC in the OPSS Domain belongs

1. Acceleration: the sensor SWC's in this category measure the deceleration of the vehicle structure in the event of a vehicle crash event, along a defined axis (e.g. vehicle X-axis). The sensors can be mounting at different locations in the car, e.g. in the tunnel, on the vehicle Front-End, on the B-Pillar, among others. For a

2. Pressure: the sensor SWC's in this category measure the differential pressure caused by the intrusion and/or deformation of a cavity section in the vehicle structure, most typical is the door cavity space. Typical measuring range is from

3. Temperature: the sensor SWC's in this category measure the environment or material temperature at a defined location in the vehicle. Typical mounting position for this sensor is the vehicle Front-End, where the sensor measures a local temperature that can be used as input e.g. for a Pedestrian Protection Crash Detection function (please refer to [4.8\)](#page-23-0). For a complete description please refer

4. Buckle state: the sensor SWC's in this category detect the state of the Safety Belts in the different seating positions in the vehicle to determine their Buckle State. Depending on the state, a SBR SWC can decide to provide a safety warning to the vehicle passengers to alert about this state (please refer to [4.4\)](#page-19-0). For a

16 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

-50 ‰..+150 ‰. For a complete description please refer to [5.1](#page-25-1)

ization:

tunnel (please refer to Figure [4.1\)](#page-14-2).

suring range around +/-200 g.

filtered values, depending on the application.

uniquely to one of the following sensor types:

complete description please refer to [5.1](#page-25-1)

complete description please refer to [5.1](#page-25-1)

to [5.1](#page-25-1)

and Pedestrian Safety Systems Domain

5. Rotation: the sensor SWC's in this category measure the rotation rate of the vehicle along a defined axis (e.g. roll rate rotation over the X-axis). Typical mounting position for this sensor is the vehicle Center of Gravity. For a complete description

For a detailed description of the Sensor SWC's modelled in the AI Specification (see [\[2\]](#page-4-3)) please refer to [5.1.](#page-25-1) Please refer to the "Sensor Type" column in order to

Actuators are restraint means aimed at either absorbing crash energy or limiting the free motion of the person during crash events. Depending on the functionality of the SWC, there will be different actuators employed. For example, for Pedestrian Protection, the actuators are external to the vehicle and take the form of airbags or other

On Figure [4.2](#page-16-1) it can be found an overview of common restraint actuators and their typical mounting location. The location naming adopted is valid for both left and right

<span id="page-16-1"></span>**Figure 4.2: Actuator Location in the vehicle for Occupant Protection In-Crash functions**

All actuators are optional, i.e. the actual actuator setup for a concrete Occupant and

17 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

Pedestrian Protection Safety System is project-specific.

deformable elements, like a motor hood lifting device (please refer Figure [4.2\)](#page-16-1).

please refer to [5.1](#page-25-1)

side steering wheel vehicles.

uniquely identify any Sensor SWC's listed in [5.1.](#page-25-1)

<span id="page-16-0"></span>**4.2 Actuator Pool (SWCo 002 AP)**

and Pedestrian Safety Systems Domain

Depending on the actuator's physical capabilities, the respective activation interface is quite simple (e.g. Boolean for activation (yes/no)). For more complex restraint devices, there might be additional control signals e.g. special adjustment control interfaces for belt load limitation at predefined force levels or airbag inflation control interfaces based on volume or stiffness target values. The control interfaces for complex Actuators provide for a finer deployment control of the Actuator, as opposed to a simple binary "deploy or not deploy" activation interface. These actuators can be deployed according to different degrees of activation, e.g. from "Low Activation" up to "Full Activation".

The actuators in Figure [4.2](#page-16-1) can also be categorized into two main groups: Reversible and Non-Reversible actuators. Reversible actuators are those which can be activated an unlimited number of times, like for example reversible Belt Retractors; while Non-Reversible actuators can be deployed only once, like for example the Front Airbags. With the only exemption of the Airbag Actuators, all other Actuators can be either Re-

The SWC's of the Actuator Pool Composition can also be categorized according to their restraint technology. In principle any Actuator SWC in the OPSS Domain belongs

1. Airbag: the actuator SWC's in this category are inflatable bags that are blew-up with high pressure gas in order to secure a quick inflation time thus the vehicle passengers are protected with a soft interface before getting in contact with hard elements of the vehicle structure, like e.g. a vehicle B- Pillar in the case of a

2. Roll bar: the actuator SWC's in this category are typically strong metal bars able to withstand the weight of the vehicle should it suffer a roll over accident and thus avoid contact of the upper body of vehicle passengers against the ground. For a

3. Head Rest: the actuator SWC's in this category are moveable seat head rest elements that are brought up to the correct height to keep the head of the seating passenger away from being strongly pulled backwards in the event of a crash, for example during a rear impact or during the head re-bound phase in a frontal

4. Belt Tensioner: the actuator SWC's in this category are belt rolling devices that are able to quickly pull back the seat belt and thus bring the seating person to an optimal position to protect against the crash, for example, pull away from the instrument panel during a front crash, thus providing more free space for an airbag

5. Belt Limiter: the actuator SWC's in this category are force limiting devices that are aimed to soften the force applied by the seat belt when pulling back the passenger to a safe seating position. This is done with the goal of avoiding injuries exerted to the passenger upper body regions, in particular for small/thin persons, due to the high restraint force of typical Belt Tensioner actuators. For a complete description

18 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

severe side crash event. For a complete description please refer to [5.2](#page-27-0)

versible or Non-Reversible, depending on the specific project implementation.

uniquely to one of the following actuator types:

complete description please refer to [5.2](#page-27-0)

please refer to [5.2](#page-27-0)

crash. For a complete description please refer to [5.2](#page-27-0)

to inflate. For a complete description please refer to [5.2](#page-27-0)

and Pedestrian Safety Systems Domain

6. Anchor Fitting Tensioner: the actuator SWC's in this category are belt retracting devices that are able to quickly pull back the seat belt on the anchor fitting point and thus keep the seating person in an optimal position to protect against the crash, for example, avoid that the person slides away from the seat surface due

7. Buckle Retractor: the actuator SWC's in this category are belt retractoring devices that are able to quickly pull back the seat belt on the belt buckle point and thus keep the seating person in an optimal position to protect against the crash, for example, avoid that the person slides away from the seat surface due to the

8. Motor Hood: the actuator SWC's in this category are devices that lift the vehicle motor hood/bonet in order to avoid direct contact from a colliding Pedestrian and the vehicle motor/engine block. For a complete description please refer to [5.2](#page-27-0)

9. Others: Fuel Pump Cut-Off, Battery Cut-Off. These are additional SWC's that implement special safety functions like cutting the Battery electrical connection to the vehicle or stopping the vehicle Fuel Pump, e.g. in the event of a crash, in order to prevent fuel to be pumped on the street due to an activated fuel pump.

For a detailed description of the Actuators SWC's modelled in the AI Specification (see [\[2\]](#page-4-3)) please refer to [5.2.](#page-27-0) Please refer to the "Actuator Type" column in order to

Based on the OPS phases as described on [2.3](#page-6-1) a crash event is modeled in a simplified way by means of sub-phases of crash activity. The CS SWCo is responsible for collecting the crash relevant information coming from the relevant sub systems of the vehicle and merging that information into an Autosar IF. The CS SWCo detailed here

Note: Previous version of Explanatory document was proposing a more refined defini-

19 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

CrashSt1 Value State Possible action (example)

2 Post-Crash Automatic door unlocking

tion. Figure [2.1,](#page-8-1) provides the correspondances between thoses two definitions.

to the crash impact force. For a complete description please refer to [5.2](#page-27-0)

crash impact force. For a complete description please refer to [5.2](#page-27-0)

For a complete description please refer to [5.2](#page-27-0)

basically consists of a provider port with the following data:

This SWCo 003 CS will be part of a future release.

1 Pre-Crash None

uniquely identify any Sensor SWC's listed in [5.1.](#page-25-1)

<span id="page-18-0"></span>**4.3 Crash Status (SWCo 003 CS)**

and Pedestrian Safety Systems Domain

Emergency call Warning light

<span id="page-19-0"></span>**4.4 Seat Belt Reminder (SWCo 102 SBR)**

indication/warning functionality.

seats without an Occupant Sensing System.

<span id="page-19-1"></span>**4.4.1 SWC Seat Belt Reminder Calculation**

is not belted.

The Seat Belt Reminder functionality is split into three components for the purpose of standardization. The logic behind the modularization is the representation of the functionality of warning when a passenger is not buckled, provided occupant detection is available for that seating position, as well as also informing whether the seat belt is buckled or not for the rest of the seating places (those without occupant detection). In addition, the SBR has a "Warn Control" component which takes care on conditioning the information for the Human Machine Interface elements for realization of the

<span id="page-19-2"></span>**Figure 4.3: Seat Belt Reminder Model**

As can be seen in Figure [4.3,](#page-19-2) the SBR calculation and SBR belt state SWC's share a number of common interface signals. The main difference between these two SWC's, from the interface point of view, is the usage of Occupant Presence State for the SBR calculation for seats with Occupant Sensing Systems or SBR Belt State Sensing for

This SWC is responsible for the evaluation of the status of the Belt Lock in accordance with the information of Occupant Presence, as well as other conditions related to the vehicle motion state, e.g. warn only when the vehicle is being driven and a passenger

20 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

and Pedestrian Safety Systems Domain

<span id="page-20-0"></span>**4.4.2 SWC Seat Belt Reminder Belt State**

seat positions have changed the buckle state.

<span id="page-20-1"></span>**4.4.3 SWC Seat Belt Reminder Warn Control**

collision directions:

<span id="page-20-2"></span>**4.5 Vehicle Crash Detection (SWCo 301 VCD)**

• Front, e.g. Front Left, Front Middle, Front Right

• Rear, e.g. Rear Left, Rear Middle, Rear Right; and

• Lateral (Side), e.g. Left Middle, Right Forward, etc.

This SWC is responsible for detecting the Belt Lock state for seat places where no Occupant Presence information is available, as well as evaluating other conditions related to the vehicle motion state, e.g. display only when the vehicle is being driven and some

This SWC is responsible for conditioning the information of the SBR SWCo's for Calculation and Belt State for the further usage in Human Machine Interface SWCo's.

The VCD SWCo has the main goal of detecting vehicle collision events arising on the

The crash detection function implemented by VCD bases mainly on the information delivered by the sensors of the Sensor Pool SWCo (please refer to chapter section [4.1\)](#page-14-1). In addition, VCD can receive and use further information delivered by other sources in the vehicle, typical case are Vehicle Dynamics signals made available by Chassis components like an Electronic Stability Control device, or Environmental Information like e.g. collision object angle delivered by a forward looking Driver Assistance System.

In order to detect a crash event, VCD provides at least one of the following interfaces:

general crashworthiness behavior of the vehicle, among others.

• Crash Severity: this is an estimation of the intensity of a crash event, which depends on a number of factors, for example relative velocity between a vehicle and a crash partner, vehicle mass ratio between a vehicle and its crash partner,

In general terms, the Crash Severity is a value that ranges from 0% for no crash over "Low" for crash events that imply low energy exchange between the crash partners up to "Very High" (100% highest detectable severity) for those events that lead to a high damage in the vehicle structure as well as to the occupants.

• Crash Impact Location: this is an estimation of the geometrical region in the vehicle perimeter where the crash event takes place, e.g. Crash Deformation due to a lateral crash impact on the Left Side Middle of the vehicle. Please refer to Figure [4.4](#page-22-2) for an overview. As the Crash Location cannot be determined with exactitude in real time, the concept shown on the figure aims at estimating roughly

21 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

and Pedestrian Safety Systems Domain

the Impact Location based on bits identifying the perimeter area. Depending on the vehicle sensing architecture, supplementary information can be provided to

For example, if a crash event covers the full left part of the Front vehicle, both Bit0 and Bit1 would be set active while Bit2 is inactive. In case the impact location cannot be determined accurately, all bits are set (e.g. in a system where only one satellite sensor is equipped). For other examples please refer to Table [4.1](#page-0-0) and

the VCD SWCo for better estimation of the impact location.

Binary 011 Back and middle left side impact

Binary 101 Back and forward left side impact Binary 110 Middle and forward left side impact

Binary 111 Back, middle and forward left side impact (i.e. full lateral

Binary 111 Front left, middle and right impact (i.e. full frontal impact) **Table 4.2: Collision Front (would be symmetrical situation for the rear of the vehicle)**

22 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

**Table 4.1: Collision Side Left (would be symmetrical situation for the right side of the**

impact)

Binary 100 Forward left side impact

**Bit2, Bit1, Bit0 Interpretation** Binary 000 No crash impact Binary 001 Back left side impact Binary 010 Middle left side impact

**Bit2, Bit1, Bit0 Interpretation** Binary 000 No crash impact Binary 001 Front left impact Binary 010 Front middle impact Binary 011 Front left and middle impact

Binary 100 Front right impact Binary 101 Front left and right impact Binary 110 Front right and middle impact

Table [4.2.](#page-0-0)

**vehicle)**

and Pedestrian Safety Systems Domain

<span id="page-22-2"></span>**Figure 4.4: Definition of Crash Impact Location around the vehicle perimeter**

<span id="page-22-0"></span>**4.6 Roll- and Pitch- over Crash Detection (SWCo's 302 ROD, 303**

The ROD and POD SWCo's are components that aim at the detection of strong rotatory events in which the vehicle turns itself around the X- (rollover) or Y- axis (pitchover).

The main input for the ROD and POD functions is the information delivered by sensors measuring the vehicle rotatory velocity, as summarized on Chapter [4.1.](#page-14-1) By means of this type of sensors, the SWCo will determine if a critical inclination angle will be reached and/or surpassed, which will result in the vehicle turning around the measurement axis. To support such determination, ROD and POD utilize additional sensors like low- and mid-g lateral and longitudinal acceleration sensors mounted on the vehi-

ROD and POD SWCo's provide information relative to the rotation situation, e.g. whether the vehicle turns left/right for rollover, or forward(downward) / back-

The ORA SWCo is responsible for the Deployment Strategy of the restraint systems in the vehicle, based in the first place on the information provided by the Crash Detection function VCD and the RollOver/PitchOver detection function (ROD/POD), and on the second place based on additional information, like Occupant Status information (e.g. buckled / not buckled) provided by an Occupant Detection SWCo (please refer to section [4.10\)](#page-24-1). Furthermore, ORA can also process external incoming information

23 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

<span id="page-22-1"></span>**4.7 Occupant Restraint System Activation (SWCo 304 ORA)**

ward(upward) for pitchover. See [2.5.1](#page-9-1) for more details.

**POD)**

cle center of gravity.

and Pedestrian Safety Systems Domain

coming like Vehicle Dynamics information or Environmental Information delivered by other components in the vehicle, like e.g. Chassis or Driver Assistance Components.

• Decision on which concrete Actuators from the Actuator Pool (SWCo 002 AP) are

• Activation timing for the selected actuators, i.e. decision of the point of time at which a determined actuator should be deployed, as well as definition of the sequence of activation over time. For example, ORA might decide that the deployment of the Belt Retractor on the driver side has to be followed by the deployment of a Knee Airbag in the Driver compartment, which in turn should be followed by the activation of the first stage of a Front Airbag; all this at different points in time.

<span id="page-23-0"></span>**4.8 Pedestrian Protection Crash Detection (SWCo 305 PCD)**

The Pedestrian Crash Detection is done based on information delivered by state of the art sensors, which reside in the Sensor Pool SWco (please refer to chapter section [4.1\)](#page-14-1). The sensors are placed in several locations in the vehicle, as shown in Figure [4.1.](#page-14-2)

Following the same principle as the counterpart SWCo for Occupant Safety VCD, the

• Pedestrian Crash Severity: this is an estimation of the intensity of a crash event, which depends on a number of factors, like velocity of the vehicle, vehicle mass, pedestrian crashworthiness behavior of the vehicle (e.g. stiff or soft Front End),

In general terms, the Crash Severity is a value that ranges from "Low" for crash events that imply low impact energy transferred by the vehicle to the Pedestrian, to "Very High" for those events that lead to a potential high injury of the Pedes-

• Pedestrian Crash Impact Location: this is an estimation of the geometrical region in the vehicle Front where the crash event takes place, e.g. from -100% to +100% covering the vehicle front. Depending on the vehicle sensing architecture, supplementary information can be provided to the PCD system for better estimation

The PCD SWCo can use additional information like a Front End temperature sensor,

24 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

or the Vehicle Longitudinal Velocity provided by a Chassis Component.

The Deployment Strategy is composed of the elements:

to be activated (deployed), please refer to [4.2.](#page-16-0)

PCD SWCo calculates at least one of the following interfaces:

among others.

of the impact location.

trian.

and Pedestrian Safety Systems Domain

<span id="page-24-0"></span>**4.9 Pedestrian Protection System Activation (SWCo 306 PPA)**

refer to Figure [4.2](#page-16-1) for an overview of the Pedestrian Actuator SWCo's.

namic information, like longitudinal velocity.

OD SWCo, its current purpose is to:

to [4.1\)](#page-14-1)

<span id="page-24-1"></span>**4.10 Occupant Detection (SWCo 101 OD)**

complete list of Presence Status classification elements.

Forward Face", "empty", "Adult 95% Person", etc;

Following are the Inputs to the OD SWCo (not limited to):

• Information delivered by Occupant Presence Sensors

• Determine the Occupant Weight on any seat in the vehicle;

The PPA SWCo has the task to implement the deployment strategy of the Pedestrian Protection Actuators based on the information provided by the PCD SWCo. Please

Additional to the PCD information, the PPA SWCo can evaluate additional vehicle dy-

The OD SWCo has the main goal of detecting the presence of an Occupant on a seat place in the vehicle. Furthermore, OD does a classification of the Occupant into one of several Presence Status, e.g. "Seat empty", "Child Seat", etc. Please refer to [\[2\]](#page-4-3) for a

The occupant detection function performed by OD bases mainly on the information delivered by Occupant Presence Sensors, which are not in the scope neither of this explanatory document nor of the main AI Specification document. For the purpose of completeness, the OD SWCo was only partly modeled in the previously mentioned documents, in order to be able to provide a more complete view of the VCD and ORA SWCo's. Given this general limitation about the incompleteness of the modeling of the

• Classify the Occupant of any seat in the vehicle into a class, e.g. "Child Seat

• Determine the Occupant Out-of-Position seating position, e.g. Occupant in Critical Out of Position (i.e. Occupant seating very close to Airbag opening location on Front dashboard), Occupant Out of Position (Occupant seating close to Airbag opening location on Front dashboard, but not too close), Occupant In Position (Occupant seating at enough distance from Airbag opening location on Front

• Seat Belt status and Seat Fixation status, e.g. from the Sensor Pool (please refer

25 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

dashboard). Please refer to [\[2\]](#page-4-3) for a complete list of possible states.

and Pedestrian Safety Systems Domain

Acceleration Longitudinal Bumper Front Mid Left

Acceleration Longitudinal Bumper Front Mid

Acceleration Lateral Front Door Left

Buckle Not relevant First Seat Row Mid

Buckle Not relevant Second Seat

Buckle Not relevant Second Seat

Buckle Not relevant Third Seat

Buckle Not relevant Third Seat

Tunnel)

Tunnel)

Tunnel)

seat

Row

Row

Row

Row

Row

Left

Mid

Right

Left

Mid

<span id="page-25-0"></span>**5 Additional Information**

to [\[2\]](#page-4-3)

dLe

SnsrAOnBmpAtFrntMi-

<span id="page-25-1"></span>**5.1 Detailed Explanation of the Sensor Pool Port Names**

**SWC Name (Provider) Sensor Port Name Sensor Type Sensing**

AOnBmpAtFrntMi-

dLe1

MidRi1

tLe1

SnsrAOnBmpAtFrntMidRi AOnBmpAtFrnt-

SnsrAOnDoorAtFrntLe ALatOnDoorAtFrn-

BltLockAtRowFirstMid BltLockStAtRowFirst-

BltLockAtRowSecLe BltLockStAtRowSe-

BltLockAtRowThrdMid BltLockStAtRowThrd-

BltLockAtRowSecMid BltLockStA-

BltLockAtRowThrdLe BltLockStA-

Mid

cLe

Mid

tRowSecMid

tRowThrdLe

Following is a list of all Port Names of the Sensor Pool, please refer to Figure [4.1](#page-14-2) and

SnsrAOnBmpAtFrntLe AOnBmpAtFrntLe1 Acceleration Longitudinal Bumper Front Left

SnsrAOnBmpAtFrntMid AOnBmpAtFrntMid1 Acceleration Longitudinal Bumper Front Middle

SnsrAOnBmpAtFrntRi AOnBmpAtFrntRi1 Acceleration Longitudinal Bumper Front Right SnsrAAtFrntLe ALgtAtFrntLe1 Acceleration Longitudinal Front End Front Left SnsrAAtFrntMid ALgtAtFrntMid1 Acceleration Longitudinal Front End Front Mid SnsrAAtFrntRi ALgtAtFrntRi1 Acceleration Longitudinal Front End Front Right

SnsrAOnDoorAtFrntRi ALatOnDoorAtFrntRi1 Acceleration Lateral Front Door Right SnsrAOnDoorAtReLe ALatOnDoorAtReLe1 Acceleration Lateral Rear Door Left SnsrAOnDoorAtReRi ALatOnDoorAtReRi1 Acceleration Lateral Rear Door Right SnsrAAtReLe ALgtAtReLe1 Acceleration Longitudinal Rear End Rear Left SnsrAAtRearMid ALgtAtRearMid1 Acceleration Longitudinal Rear End Rear Mid SnsrAAtReRi ALgtAtReRi1 Acceleration Longitudinal Rear End Rear Right

SnsrALgtAtCen ALgtAtCen1 Acceleration Longitudinal Center (e.g.

SnsrALatAtCen ALatAtCen1 Acceleration Lateral Center (e.g.

SnsrAUpwAtCen AUpwAtCen1 Acceleration Upwards Center (e.g.

BltLockAtDrvr BltLockStAtDrvr Buckle Not relevant Driver Seat

BltLockAtPass BltLockStAtPass Buckle Not relevant Passenger

BltLockAtRowSecRi BltLockStAtRowSecRi Buckle Not relevant Second Seat

5

26 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

SnsrPInDoorAtFrntLe PInDoorAtFrntLe Pressure Door Front Left SnsrPInDoorAtFrntRi PInDoorAtFrntRi Pressure Door Front Right SnsrPInDoorAtReLe PInDoorAtReLe Pressure Door Rear Left SnsrPInDoorAtReRi PInDoorAtReRi Pressure Door Rear Right

**Direction**

and Pedestrian Safety Systems Domain

AUTOSAR CP R24-11

**Location Detailed**

**Location**

Right

Buckle Not relevant Third Seat

Acceleration Longitudinal Center (e.g.

Acceleration Lateral Center (e.g.

Acceleration Upwards Center (e.g.

Acceleration Upwards Center (e.g.

Tunnel)

Tunnel)

Tunnel)

Tunnel)

Tunnel)

Tunnel)

Tunnel)

Tunnel)

Tunnel)

Acceleration Longitudinal Front Door Left

4

SnsrTAtBmp TAtBmp Temperature Not relevant Bumper

SnsrAAtFrntLe ALatAtFrntLe1 Acceleration Lateral Frent End Left SnsrAAtFrntMid ALatAtFrntMid1 Acceleration Lateral Front End Mid SnsrAAtFrntRi ALatAtFrntRi1 Acceleration Lateral Front End Right

SnsrAOnDoorAtFrntRi ALgtOnDoorAtFrntRi1 Acceleration Longitudinal Front Door Right SnsrAOnDoorAtReLe ALgtOnDoorAtReLe1 Acceleration Longitudinal Rear Door Left SnsrAOnDoorAtReRi ALgtOnDoorAtReRi1 Acceleration Longitudinal Rear Door Right SnsrAAtReLe ALatAtReLe1 Acceleration Lateral Rear End Left SnsrAAtReMid ALatAtReMid1 Acceleration Lateral Rear End Mid SnsrAAtReRi ALatAtReRi1 Acceleration Lateral Rear End Right SnsrAAtApilLe ALatAtApilLe1 Acceleration Lateral A Pillar Left SnsrAAtApilLe ALgtAtApilLe1 Acceleration Longitudinal A Pillar Left SnsrAAtApilRi ALatAtApilRi1 Acceleration Lateral A Pillar Right SnsrAAtApilRi ALgtAtApilRi1 Acceleration Longitudinal A Pillar Right SnsrAAtBpilLe ALatAtBpilLe1 Acceleration Lateral B Pillar Left SnsrAAtBpilLe ALgtAtBpilLe1 Acceleration Longitudinal B Pillar Left SnsrAAtBpilRi ALatAtBpilRi1 Acceleration Lateral B Pillar Right SnsrAAtBpilRi ALgtAtBpilRi1 Acceleration Longitudinal B Pillar Right SnsrAAtCpilLe ALatAtCpilLe1 Acceleration Lateral C Pillar Left SnsrAAtCpilLe ALgtAtCpilLe1 Acceleration Longitudinal C Pillar Left SnsrAAtCpilRi ALatAtCpilRi1 Acceleration Lateral C Pillar Right SnsrAAtCpilRi ALgtAtCpilRi1 Acceleration Longitudinal C Pillar Right

BltLockAtRowThrdRi BltLockStA-

SnsrAOnDoorAtFrntLe ALgtOnDoorAtFrn-

SnsrRngMidForALgtAt-

SnsrRngMidForALatAt-

SnsrRngMidForAUpwAt-

SnsrRngLoForAtUpwAt-

SnsrYawRateAtCen (Future Release)

Cen

Cen

Cen

Cen

tRowThrdRi

tLe1

ALgtAtCenWithRng-

ALatAtCenWithRng-

AUpwAtCenWithRng-

AUpwAtCenWithRn-

SnsrRngLoForALgtAtCen ALgtAtCenWithRngLo Acceleration Longitudinal Center (e.g.

SnsrRngLoForALatAtCen ALatAtCenWithRngLo Acceleration Lateral Center (e.g.

SnsrPitchRateAtCen PitchRateAtCen Acceleration Rotational Center (e.g.

SnsrRollRateAtCen RollRateAtCen Acceleration Rotational Center (e.g.

YawRateAtCen Acceleration Rotational Center (e.g.

**Table 5.1: Sensor Pool Port Names**

27 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

Mid

Mid

Mid

gLo

and Pedestrian Safety Systems Domain

Row

AUTOSAR CP R24-11

Right

<span id="page-27-0"></span>**5.2 Detailed Explanation of the Actuator Pool Port Names.**

**Actuator Port Name Interface Type Actuator Type Location Detailed**

to [\[2\]](#page-4-3)

PedProtn

PedProtn

PedProtn

PedProtn

PedProtn

PedProtn

PedProtn

PedProtn

Protn

Protn

Drvr

FirstMid

Pass

Drvr

Drvr

Pass

Pass

tRowFirstMid

ActvtOfActrAtHoodFor-

ActvtOfActrAtApilLeFor-

ActvtOfActrAtApilRiFor-

ActvtOfActrAtRoofFor-

ActvtOfActrAtBmpFor-

CtrlOfActrAtApilLeFor-

CtrlOfActrAtApilLeFor-

CtrlOfActrAtApilRiFor-

CtrlOfActrAtRoofForPed-

CtrlOfActrAtBmpForPed-

ActvtOfActrAirbFrntAt-

ActvtOfActrAirbFrntAtRowFirstMid

CtrlOfActrAirbFrntAtRow-

ActvtOfActrAirbFrntAt-

ActvtOfActrKneeProtnAt-

CtrlOfActrKneeProtnAt-

ActvtOfActrKneeProtnA-

CtrlOfActrKneeProtnAtRowFirstMid

ActvtOfActrKneeProtnAt-

CtrlOfActrKneeProtnAt-

Following is a list of all Port Names of the Actuator Pool, please refer to Figure [4.2](#page-16-1) and

Activation e.g. Motor Hood Front End Pedestrian

Activation e.g. Airbag A Pillar Pedestrian

Activation e.g. Airbag A Pillar Pedestrian

Activation e.g. Airbag Roof Pedestrian

Activation e.g. Airbag Bumper Pedestrian

Control e.g. Motor Hood Front End Pedestrian

Control e.g. Airbag A Pillar Pedestrian

Control e.g. Airbag A Pillar Pedestrian

Control e.g. Airbag Roof Pedestrian

Control e.g. Airbag Bumper Pedestrian

Activation Airbag Driver Side Crash

Activation Airbag First Seat Row Mid Crash

Control Airbag First Seat Row Mid Crash

side

side

Activation Airbag Driver Side Crash

Control Airbag Driver Side Crash

Activation Airbag First Seat Row Mid Crash

Control Airbag First Seat Row Mid Crash

side

side

CtrlOfActrAirbFrntAtDrvr Control Airbag Driver Side Crash

Activation Airbag Passenger

Activation Airbag Passenger

Control Airbag Passenger

ActvtOfActrCurtAirbAtLe Activation Airbag Left End Left Crash

CtrlOfActrCurtAirbAtLe Control Airbag Left End Left Crash

ActvtOfActrCurtAirbAtRi Activation Airbag Right End Right Crash

5

28 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

CtrlOfActrAirbFrntAtPass Control Airbag Passenger

and Pedestrian Safety Systems Domain

**Location**

AUTOSAR CP R24-11

**Purpose**

Protection

Protection

Protection

Protection

Protection

Protection

Protection

Protection

Protection

Protection

Restraint

Restraint

Restraint

Restraint

Crash Restraint

Crash Restraint

Restraint

Restraint

Restraint

Restraint

Crash Restraint

Crash Restraint

Restraint

Restraint

Restraint

4

Activation e.g. Airbag Driver Side Crash

Control e.g. Airbag Driver Side Crash

side

side

Row

Row

Row

Row

Row

Row

Row

Row

side

side

Row

Row

Row

Row

Row

Row

Row

Row

Activation Airbag Driver Side Crash

CtrlOfActrCurtAirbAtRi Control Airbag Right End Right Crash

Activation e.g. Airbag Passenger

Control e.g. Airbag Passenger

Activation e.g. Airbag Second Seat

Control e.g. Airbag Second Seat

Activation e.g. Airbag Second Seat

Control e.g. Airbag Second Seat

Activation e.g. Airbag Third Seat

Control e.g. Airbag Third Seat

Activation e.g. Airbag Third Seat

Control e.g. Airbag Third Seat

CtrlOfActrAirbSideAtDrvr Control Airbag Driver Side Crash

Activation Airbag Passenger

Activation Airbag Second Seat

Control Airbag Second Seat

Activation Airbag Second Seat

Control Airbag Second Seat

Activation Airbag Third Seat

Control Airbag Third Seat

Activation Airbag Third Seat

Control Airbag Third Seat

ActvtOfActrRollbarAtLe Activation Rollbar Left End Left Rollover

CtrlOfActrRollbarAtRi Activation Rollbar Right End Right Rollover

ActvtOfActrHdrestAtDrvr Activation Head Rest Driver Side Crash

5

29 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

CtrlOfActrAirbSideAtPass Control Airbag Passenger

ActvtOfActrPelvProtnAt-

CtrlOfActrPelvProtnAt-

ActvtOfActrPelvProtnAt-

CtrlOfActrPelvProtnAt-

ActvtOfActrPelvProtnA-

CtrlOfActrPelvProtnA-

ActvtOfActrPelvProtnA-

CtrlOfActrPelvProtnA-

ActvtOfActrPelvProtnA-

CtrlOfActrPelvProtnAtRowThrdLe

ActvtOfActrPelvProtnA-

CtrlOfActrPelvProtnA-

ActvtOfActrAirbSideAt-

ActvtOfActrAirbSideAt-

ActvtOfActrAirb-SideAtRowSecLe

CtrlOfActrAirb-SideAtRowSecLe

ActvtOfActrAirb-SideAtRowSecRi

CtrlOfActrAirb-SideAtRowSecRi

ActvtOfActrAirb-SideAtRowThrdLe

CtrlOfActrAirb-SideAtRowThrdLe

ActvtOfActrAirb-SideAtRowThrdRi

CtrlOfActrAirb-SideAtRowThrdRi

Drvr

Drvr

Pass

Pass

tRowSecLe

tRowSecLe

tRowSecRi

tRowSecRi

tRowThrdLe

tRowThrdRi

tRowThrdRi

Drvr

Pass

and Pedestrian Safety Systems Domain

AUTOSAR CP R24-11

Restraint

Restraint

Restraint

Crash Restraint

Crash Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Crash Restraint

Crash Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Protection

Protection

Restraint

Left Crash

Left Crash

Right Crash

Right Crash

Left Crash

Left Crash

Right Crash

Right Crash

Left Crash

Left Crash

Right Crash

Right Crash

Left Crash

Left Crash

Right Crash

Right Crash

4

Activation Head Rest First Seat Row Mid Crash

Control Head Rest First Seat Row Mid Crash

side

side

Row

Row

Row

Row

Row

Row

Row

Row

Row

Row

Row

Row

Activation Belt Tensioner Driver Side Crash

Activation Belt Tensioner First Seat Row Mid Crash

Control Belt Tensioner First Seat Row Mid Crash

side

side

Row

CtrlOfActrHdrestAtDrvr Control Head Rest Driver Side Crash

ActvtOfActrPort Activation Head Rest Location Crash

CtrlOfActrPort Control Head Rest Location Crash

Activation Head Rest Second Seat

Control Head Rest Second Seat

Activation Head Rest Second Seat

Control Head Rest Second Seat

Activation Head Rest Second Seat

Control Head Rest Second Seat

Activation Head Rest Third Seat

Control Head Rest Third Seat

Activation Head Rest Third Seat

Control Head Rest Third Seat

Activation Head Rest Third Seat

Control Head Rest Third Seat

ActvtOfActrFuCutOff Activation Not relevant Not relevant Crash

ActvtOfActrBattCutOff Activation Not relevant Not relevant Crash

CtrlOfActrBltTensrAtDrvr Control Belt Tensioner Driver Side Crash

Activation Belt Tensioner Passenger

Control Belt Tensioner Passenger

Activation Belt Tensioner Second Seat

5

30 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

ActvtOfActrHdrestAtPass Activation Head Rest Passenger

CtrlOfActrHdrestAtPass Control Head Rest Passenger

ActvtOfActrHdrestAtRow-

CtrlOfActrHdrestAtRow-

ActvtOfActrHdrestAtRowSecLe

CtrlOfActrHdrestAtRowSecLe

ActvtOfActrHdrestAtRowSecMid

CtrlOfActrHdrestAtRowSecMid

ActvtOfActrHdrestAtRowSecRi

CtrlOfActrHdrestAtRowSecRi

ActvtOfActrHdrestAtRowThrdLe

CtrlOfActrHdrestAtRowThrdLe

ActvtOfActrHdrestAtRowThrdMid

CtrlOfActrHdrestAtRowThrdMid

ActvtOfActrHdrestAtRowThrdRi

CtrlOfActrHdrestAtRowThrdRi

ActvtOfActrBltTensrAt-

ActvtOfActrBltTensrAtRowFirstMid

CtrlOfActrBltTensrAtRow-

ActvtOfActrBltTensnrAt-

CtrlOfActrBltTensnrAt-

ActvtOfActrBltTensnrA-

Drvr

FirstMid

Pass

Pass

tRowSecLe

FirstMid

FirstMid

and Pedestrian Safety Systems Domain

AUTOSAR CP R24-11

Restraint

Restraint

Restraint

Restraint

Restraint

Crash Restraint

Crash Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Protection

Protection

Restraint

Restraint

Restraint

Restraint

Crash Restraint

Crash Restraint

Restraint

Left Crash

Left Crash

Left Crash

Mid Crash

Mid Crash

Right Crash

Right Crash

Left Crash

Left Crash

Mid Crash

Mid Crash

Right Crash

Right Crash

4

Row

Row

Row

Row

Row

Row

Row

Row

Row

Row

Row

Passenger side

Passenger side

Second Seat Row

Second Seat Row

Second Seat Row

Second Seat Row

Second Seat Row

Second Seat Row

Third Seat Row

Third Seat Row

Third Seat Row

Third Seat Row

Third Seat Row

Third Seat Row

Control Belt Tensioner Second Seat

Activation Belt Tensioner Second Seat

Control Belt Tensioner Second Seat

Activation Belt Tensioner Second Seat

Control Belt Tensioner Second Seat

Activation Belt Tensioner Third Seat

Control Belt Tensioner Third Seat

Activation Belt Tensioner Third Seat

Control Belt Tensioner Third Seat

Activation Belt Tensioner Third Seat

Control Belt Tensioner Third Seat

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

Tensioner

5

31 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

Activation Anchor Fitting

Control Anchor Fitting

Activation Anchor Fitting

Control Anchor Fitting

Activation Anchor Fitting

Control Anchor Fitting

Activation Anchor Fitting

Control Anchor Fitting

Activation Anchor Fitting

Control Anchor Fitting

Activation Anchor Fitting

Control Anchor Fitting

Activation Anchor Fitting

Control Anchor Fitting

Activation Anchor Fitting

Control Anchor Fitting

Activation Anchor Fitting

Control Anchor Fitting

CtrlOfActrBltTensnrA-

ActvtOfActrBltTensnrA-

CtrlOfActrBltTensnrAtRowSecMid

ActvtOfActrBltTensnrA-

CtrlOfActrBltTensnrA-

ActvtOfActrBltTensnrA-

CtrlOfActrBltTensnrAtRowThrdLe

ActvtOfActrBltTensnrAtRowThrdMid

CtrlOfActrBltTensnrAtRowThrdMid

ActvtOfActrBltTensnrA-

CtrlOfActrBltTensnrAtRowThrdRi

ActvtOfActrAnchrfitgTen-

CtrlOfActrAnchrfitgTen-

ActvtOfActrAnchrfitgTensnrAtRowFirstMid

CtrlOfActrAnchrfitgTensnrAtRowFirstMid

ActvtOfActrAnchrfitgTen-

CtrlOfActrAnchrfitgTen-

ActvtOfActrAnchrfitgTensnrAtRowSecLe

CtrlOfActrAnchrfitgTensnrAtRowSecLe

ActvtOfActrAnchrfitgTensnrAtRowSecMid

CtrlOfActrAnchrfitgTensnrAtRowSecMid

ActvtOfActrAnchrfitgTensnrAtRowSecRi

CtrlOfActrAnchrfitgTensnrAtRowSecRi

ActvtOfActrAnchrfitgTensnrAtRowThrdLe

CtrlOfActrAnchrfitgTensnrAtRowThrdLe

ActvtOfActrAnchrfitgTensnrAtRowThrdMid

CtrlOfActrAnchrfitgTensnrAtRowThrdMid

ActvtOfActrAnchrfitgTensnrAtRowThrdRi

CtrlOfActrAnchrfitgTensnrAtRowThrdRi

tRowSecLe

tRowSecMid

tRowSecRi

tRowSecRi

tRowThrdLe

tRowThrdRi

snrAtDrvr

snrAtDrvr

snrAtPass

snrAtPass

and Pedestrian Safety Systems Domain

AUTOSAR CP R24-11

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Crash Restraint

Crash Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Left Crash

Mid Crash

Mid Crash

Right Crash

Right Crash

Left Crash

Left Crash

Mid Crash

Mid Crash

Right Crash

Right Crash

Left Crash

Left Crash

Mid Crash

Mid Crash

Right Crash

Right Crash

Left Crash

Left Crash

Mid Crash

Mid Crash

Right Crash

Right Crash

Driver Side Crash

Driver Side Crash

First Seat Row Mid Crash

First Seat Row Mid Crash

4

Activation Belt Limiter First Seat Row Mid Crash

Control Belt Limiter First Seat Row Mid Crash

side

side

Row

Row

Row

Row

Row

Row

Row

Row

Row

Row

Row

Row

Activation Buckle Retractor Driver Side Crash

Activation Buckle Retractor First Seat Row Mid Crash

Control Buckle Retractor First Seat Row Mid Crash

side

side

Row

Row

Row

Row

Row

ActvtOfActrBltLimrAtDrvr Activation Belt Limiter Driver Side Crash

CtrlOfActrBltLimrAtDrvr Control Belt Limiter Driver Side Crash

Activation Belt Limiter Second Seat

Control Belt Limiter Second Seat

Activation Belt Limiter Second Seat

Control Belt Limiter Second Seat

Activation Belt Limiter Second Seat

Control Belt Limiter Second Seat

Activation Belt Limiter Third Seat

Control Belt Limiter Third Seat

Activation Belt Limiter Third Seat

Control Belt Limiter Third Seat

Activation Belt Limiter Third Seat

Control Belt Limiter Third Seat

CtrlOfActrBucRtrtrAtDrvr Control Buckle Retractor Driver Side Crash

Activation Buckle Retractor Passenger

Activation Buckle Retractor Second Seat

Control Buckle Retractor Second Seat

Activation Buckle Retractor Second Seat

Control Buckle Retractor Second Seat

Activation Buckle Retractor Second Seat

5

32 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

CtrlOfActrBucRtrtrAtPass Control Buckle Retractor Passenger

ActvtOfActrBltLimrAtPass Activation Belt Limiter Passenger

CtrlOfActrBltLimrAtPass Control Belt Limiter Passenger

ActvtOfActrBltLimrAtRow-

CtrlOfActrBltLimrAtRow-

ActvtOfActrBltLimrAtRowSecLe

CtrlOfActrBltLimrAtRowSecLe

ActvtOfActrBltLimrAtRowSecMid

CtrlOfActrBltLimrAtRowSecMid

ActvtOfActrBltLimrAtRowSecRi

CtrlOfActrBltLimrAtRowSecRi

ActvtOfActrBltLimrAtRowThrdLe

CtrlOfActrBltLimrAtRowThrdLe

ActvtOfActrBltLimrAtRowThrdMid

CtrlOfActrBltLimrAtRowThrdMid

ActvtOfActrBltLimrAtRowThrdRi

CtrlOfActrBltLimrAtRowThrdRi

Drvr

FirstMid

tRowSecLe

tRowSecRi

Pass

ActvtOfActrBucRtrtrAt-

ActvtOfActrBucRtrtrAtRowFirstMid

CtrlOfActrBucRtrtrAtRow-

ActvtOfActrBucRtrtrAt-

ActvtOfActrBucRtrtrA-

CtrlOfActrBucRtrtrAtRowSecLe

ActvtOfActrBucRtrtrAtRowSecMid

CtrlOfActrBucRtrtrAtRowSecMid

ActvtOfActrBucRtrtrA-

FirstMid

FirstMid

and Pedestrian Safety Systems Domain

AUTOSAR CP R24-11

Restraint

Restraint

Restraint

Restraint

Crash Restraint

Crash Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Crash Restraint

Crash Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Left Crash

Left Crash

Mid Crash

Mid Crash

Right Crash

Right Crash

Left Crash

Left Crash

Mid Crash

Mid Crash

Right Crash

Right Crash

Left Crash

Left Crash

Mid Crash

Mid Crash

Right Crash

4

Row

Row

Row

Row

Row

Row

Row

Control Buckle Retractor Second Seat

Activation Buckle Retractor Third Seat

Control Buckle Retractor Third Seat

Activation Buckle Retractor Third Seat

Control Buckle Retractor Third Seat

Activation Buckle Retractor Third Seat

Control Buckle Retractor Third Seat

**Table 5.2: Actuator Pool Port Names**

33 of 33 Document ID 271: AUTOSAR\_CP\_EXP\_AIOccupantAndPedestrianSafety

CtrlOfActrBucRtrtrAtRowSecRi

ActvtOfActrBucRtrtrAtRowThrdLe

CtrlOfActrBucRtrtrAtRowThrdLe

ActvtOfActrBucRtrtrAtRowThrdMid

CtrlOfActrBucRtrtrAtRowThrdMid

ActvtOfActrBucRtrtrA-

CtrlOfActrBucRtrtrAtRowThrdRi

tRowThrdRi

and Pedestrian Safety Systems Domain

AUTOSAR CP R24-11

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Restraint

Right Crash

Left Crash

Left Crash

Mid Crash

Mid Crash

Right Crash

Right Crash