Explanation of Application

Interfaces of the Body and

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Changed Document Status from Final to

• Editorial changes

• Editorial changes

• Editorial changes

5

1 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

published

Comfort Domain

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

**Document Identification No** 268

• Extension of number of ports of Body

• Update of "Antitheft Warning System" functionality Software Component

• Detailed "Operation Mode Manager" signal levels inside "Terminal Clamp

• Updated description for "Convertible

• Update of all functionality Software

• Removed ParkDistance Control

print": all functions impacted

• Inconsistencies fixed between

• Incosistencies fixed between Application Interfaces Master Table and Body Domain Explanatory Document: all

Components Decompositions for better

• Update of all chapters according to the introduction of the concept "port blue

Application Interfaces Master Table and explanatory document for the body domain: all functions impacted

4

composition

• Editorial changes

• Editorial changes

Decomposition

Control" functionality

Control" functionality

functions implacted

readability

functionality

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

5

2 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

Horn, ParkDistanceControl,

Immobilizer, SeatAdjustment,

and RemoteKeyEntry,

• Legal disclaimer revised

• Legal disclaimer revised

KeyPad

• Functions added: ExteriorLights, ATWS,

DefrostControl, TerminalClamp Control,

SeatClimatization, PassiveEntry, Mirror

ConvertibleControl, BodySensors,

• Functions maintance on: Interior Light,

WiperWasher, Central Locking

4

Administration • Initial release

3 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-7-0) 8

[2 Description of Terms and Concepts of the Body- and Comfort Domain](#page-8-0) 9

[3 Decomposition Overview](#page-10-0) 11

[4 Description of Software Compositions and Components](#page-11-0) 12

[4.1 Wiper/Washer](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.1 Rain sensing](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Mirror Adjustment & Tinting](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.1 Mirror Adjustment](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.2 Mirror Tinting](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3 Interior Light](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.3.1 InteriorLightManager](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [4.3.2 Body Sensors for Interior Light \(HMI\)](#page-18-1) . . . . . . . . . . . . . . 19 [4.3.3 CentralLocking \(including Doorlocks\) / Remote Key / PASE](#page-20-0) . . 21 [4.3.4 Exterior Light](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.3.5 Anti-Theft-System](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.3.6 ProfileManager](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.3.7 TerminalClampControl](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . 21 [4.3.8 Inter-Domain Interfaces](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . 22 [4.3.9 Battery Monitor \(Future function\)](#page-21-1) . . . . . . . . . . . . . . . . . 22 [4.3.10 Actuators](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3.11 List of interior light sources - groups of light sources](#page-21-3) . . . . . . 22 [4.3.12 Scope definition / possible future enhancements](#page-23-0) . . . . . . . . 24 [4.3.12.1 Signal qualifiers:](#page-23-1) . . . . . . . . . . . . . . . . . . . . . 24 [4.3.12.2 Timing:](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.3.12.3 Variant handling:](#page-24-1) . . . . . . . . . . . . . . . . . . . . . 25

[4.4 Seat Adjustment](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.4.1 Seat Configurations](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.4.2 Seat Adjustment Decomposition](#page-25-0) . . . . . . . . . . . . . . . . . 26 [4.4.2.1 Body Sensors for Seat Adjustement \(HMI\)](#page-28-0) . . . . . . . 29 [4.4.2.2 Doors, KeylessAccess and RemoteKey](#page-28-1) . . . . . . . . . 29 [4.4.2.3 Inter-DomainInterfaces](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [4.4.2.4 AutoAdjustUserRequestManager](#page-29-1) . . . . . . . . . . . . 30 [4.4.2.5 SeatAxisActuatorAdapter](#page-29-2) . . . . . . . . . . . . . . . . 30 [4.4.2.6 SeatAxisActuator](#page-29-3) . . . . . . . . . . . . . . . . . . . . . 30 [4.4.2.7 SeatAxisMemoryAdapter](#page-29-4) . . . . . . . . . . . . . . . . 30 [4.4.2.8 SeatAdjustManager](#page-30-0) . . . . . . . . . . . . . . . . . . . 31 [4.4.3 Personalization Issues](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [4.4.4 Design Rationale](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.5 Central Locking](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

5 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

[2.1 Objectives](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Acronyms and Abbreviations](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[4.5.1 Central Locking Decomposition main view](#page-31-1) . . . . . . . . . . . . 32 [4.5.2 Explanation of SW-Cs](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [4.5.2.1 CentralLockingMaster](#page-32-1) . . . . . . . . . . . . . . . . . . 33 [4.5.2.2 HMI](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.5.2.3 RemoteKey / Keyless Access](#page-32-3) . . . . . . . . . . . . . . 33 [4.5.2.4 DoorLock](#page-32-4) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.5.2.5 KeyPad Manager](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [4.5.2.6 GloveBox / Tankflap](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [4.5.2.7 Intra-Domain-Interfaces](#page-34-1) . . . . . . . . . . . . . . . . . 35 [4.5.2.8 Inter-Domain-Interfaces](#page-35-0) . . . . . . . . . . . . . . . . . 36 [4.5.2.9 ProfileManager](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . 36 [4.5.3 Further Issues concerning Central Locking](#page-35-2) . . . . . . . . . . . 36 [4.5.3.1 Personalization](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . 36 [4.5.3.2 Mechanical decomposition door](#page-35-4) . . . . . . . . . . . . . 36 [4.5.3.3 Mechanical actions vs. SWCs interfaces \(door only\)](#page-36-0) . 37 [4.5.4 Known Defects](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [4.6 Exterior Light](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [4.6.1 Overview on Exterior Light](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [4.6.1.1 ExteriorLightManager](#page-39-1) . . . . . . . . . . . . . . . . . . 40 [4.6.1.2 ExteriorLightAdapter](#page-39-2) . . . . . . . . . . . . . . . . . . . 40 [4.6.1.3 ExteriorLightActuator](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [4.6.1.4 Body Sensors for Exterior Light \(HMI\)](#page-40-1) . . . . . . . . . 41 [4.6.1.5 Other Functionalities](#page-40-2) . . . . . . . . . . . . . . . . . . . 41 [4.6.2 ExteriorLightManager](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . 41 [4.6.2.1 Remarks](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [4.6.3 BrakeLight Manager](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . 42 [4.6.4 Flash Manager](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [4.6.5 Use case descriptions](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [4.6.5.1 Blink mode transitions](#page-43-1) . . . . . . . . . . . . . . . . . . 44 [4.6.5.2 Timing/Synchronization](#page-44-0) . . . . . . . . . . . . . . . . . 45 [4.6.5.3 Miscellaneous](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [4.6.6 Autolight Adapter](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [4.6.7 Cornering Adapter](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [4.6.8 CHLH Adapter](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [4.6.9 ExteriorLight AdapterFront/Rear/Trailer](#page-47-1) . . . . . . . . . . . . . 48 [4.6.10 Exterior Light Actuator](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [4.6.11 Headlamp-Leveling Manager](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [4.6.12 External interfaces](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [4.6.13 ports to AUTOSAR-Services](#page-50-2) . . . . . . . . . . . . . . . . . . . 51 [4.6.14 Terminology Definitions](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . 52 [4.6.15 List of light sources](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . 56 [4.6.16 Known Deficiencies](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.7 Antitheft Warning System](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.7.1 Alarm triggers](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [4.7.2 Alarm system status indications](#page-57-0) . . . . . . . . . . . . . . . . . 58 [4.7.3 Alarm States](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58

6 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

[4.7.4 Panic Alarm](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [4.7.5 ATWS decomposition](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . 59 [4.8 Horn](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [4.9 Defrost Control](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [4.9.1 Introduction](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [4.9.2 Sensors and actuators overview](#page-61-2) . . . . . . . . . . . . . . . . . 62 [4.9.3 Defrost Control Decomposition](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [4.10 Terminal Clamp Control](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [4.10.1 Explanation of SW-Cs](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65 [4.10.2 Use case descriptions](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [4.10.2.1 Mechanical Cylinder with Accessory](#page-66-1) . . . . . . . . . . 67 [4.10.2.2 Mechanical Cylinder without Accessory](#page-67-0) . . . . . . . . 68 [4.10.2.3 Push Start System](#page-68-0) . . . . . . . . . . . . . . . . . . . . 69 [4.10.2.4 Remote Engine Start System](#page-69-0) . . . . . . . . . . . . . . 70

[4.11 Immobilizer](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [4.11.1 Constraints/Limitations](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [4.12 Seat Climatization](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [4.12.1 Introduction](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [4.12.2 Seat Climatization Decomposition](#page-72-3) . . . . . . . . . . . . . . . . 73 [4.13 PASE \(PASsive Entry\)](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [4.13.1 Introduction](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [4.13.2 PASE Decomposition](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . 75 [4.14 RKE \(Remote Keyless Entry\)](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [4.14.1 Introduction](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [4.14.2 RKE Decomposition](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . 81 [4.15 Convertible Control](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [4.15.1 Introduction](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [4.15.2 Convertible Control decomposition](#page-83-0) . . . . . . . . . . . . . . . . 84 [4.16 BodySensors](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [4.16.1 Introduction](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [4.16.2 BodySensors decomposition](#page-84-2) . . . . . . . . . . . . . . . . . . . 85 [4.17 KeyPad](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86

[5 Additional Information \(Optional\)](#page-86-0) 87

[6 Related Documentation](#page-87-0) 88

7 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

[6.1 Input documents & related standards and norms](#page-87-1) . . . . . . . . . . . . . 88

<span id="page-7-0"></span>**1 Introduction**

This document explains all design decisions that lead to the AI contents.

AI, the information in the AI has to be considered as prior.

In case of inconsistencies between pictures and explanations in this document and the

8 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

<span id="page-8-0"></span>**2 Description of Terms and Concepts of the Body-**

This design standard is the AUTOSAR-architecture (RTE-view) for Software Compositions described in chapter 4. It provides a decomposition into SW-Cs and a list of

This decomposition is limited in granularity to sensor components, adapter compo-

The intent is for the decomposition to get not to atomic SW-Cs but to "purchasable" SW-Cs (as long as these are not sensor/actuator SW-Cs they are realized as AUTOSAR compositions for formal reasons). These SW-Cs will be obtained as a unit so that all the internal (and hence not AUTOSAR standardized) interfaces are controlled by a single vendor, even if there are SW-Cs within the bought unit that reside on different ECUs. All interfaces between SW-Cs from different vendors should be standardized.

In addition, all ports are described, showing their AUTOSAR data qualities. Invalidation (where needed) is defined as in-band invalidation. Init values are specified where appropriate e.g. "off", "idle", "undefined", "unknown", ... Where standardization is in-

SW-C with a dashed line (in opposite to one with a simple line) means that this standardization does not describe it in a more precise level. During the implementation,

9 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

standardized interfaces related to each functionality (like Interior Lights).

nents, the core functionality and actuator components.

appropriate, recommendations may be provided.

this SW-C might be further decomposed.

**and Comfort Domain**

<span id="page-8-1"></span>**2.1 Objectives**

<span id="page-9-0"></span>**2.2 Acronyms and Abbreviations**

ATWS Anti-Theft Warning System BBS Battery Backed Sensor CAN Controller Area Network CHLH Coming Home/Leaving Home

OEM Original Equipment Manufacturer

PATS PATS: Passive Alarm Theft Sensor

HVAC Heating, Ventilation and Air Conditioning

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

10 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

**Abbreviation / Acronym: Description:**

CL Central Locking ECM Engine Control Module GBS Glass Brake Sensor HMI Human Machine Interface

ID Identity IMMO Immobilizer INCL Inclination sensor ISC Interior Scanner LED Light-Emitting Diode LHFD Left Hand Front Door LHRD Left Hand Rear Door

PASE Passive Entry

RF Radio Frequency RHFD Right Hand Front Door RHRD Right Hand Rear Door RKE Remote Keyless Entry

DC Defrost Control SC Seat Climatization SA Seat Adjustment SW-C Software Component

<span id="page-10-0"></span>**3 Decomposition Overview**

Domain.

system.

This section gives an overview of the top level de-composition of the Body and Comfort

**Figure 3.1: Decomposition overview**

The function components from Body and Comfort domain are identified according to the controlled group of actuators (motors, bulbs and other special devices) and type of operations (car access, lighting, comfort, acoustic signalling and other indirect operations like Terminal clamp control or battery monitoring (future function)). These function

The defined subsystems do not always mean a strong link between the included function components. The subsystems are also linked between them by a set of interfaces. For example the Access subsystem is strongly linked with a part of the Visibility sub-

There is a considerable complexity of interconnections inside body domain but also a

11 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

components can be grouped also in different ways considering other criterias.

set of interfaces are provided and required from other domains.

<span id="page-11-0"></span>**4 Description of Software Compositions and**

controls the behaviour of the wipers and washers of a car.

information about the current state of the vehicle.

two times to represent the front and rear washer tank.

WiperWasherManager provides the core functionality.

ronmental and vehicle-related information.

The following Software Compositions and Components were identified in the body- and

The WiperWasher software component group controls the wiper and washer functionality of a car. WiperWasher receives driver wishes, senses the environment and

ExteriorLight provides information about the outside brightness for the Rain Sens-

TerminalClampControl and BatteryMonitor (future function) provide

Rain Sensing, consists of the Rain Sensor and an adaptor component that calculates the wiping requests, considering output from ExteriorLight and other envi-

WasherFluidTank senses the Level of the Washer Fluid container(s), it is instantiated

EnableDisableWiperWasher is an adaptation component that manages the en-

HMI contains all sensor (and switch) components that detect the drivers demands re-

Washer is an actuator component. It provides all the functionality needed for washing. It is reused to represent the front and rear washers, as well as the headlamp washer.

FrontWasher is an actuator component. It contains all funtionality for the washing of

RearWasher is an actuator component. It contains all funtionality for the washing of

WasherHeadLamp is an actuator component. It contains all funtionality for the washing

Wiper is an actuator component. It provides all the functionality needed for the wiping

12 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

of the window. It is instantiated to represent the front and rear washers.

abling of wiper washer functionality according to vehicle specific needs.

Components related to WiperWasher are described in the following sections.

**Components**

comfort domain.

ing component.

lated to WiperWasher.

the windshield.

the rear windshield.

of the Head Lamp.

<span id="page-11-1"></span>**4.1 Wiper/Washer**

FrontWiper is an actuator component. It provides all the functionality needed for the

RearWiper is an actuator component. It provides all the functionality needed for the

NozzleHeater is an actuator component. It contains all functionality to heat the headlamp nozzle, including tubes. This component type is instantiated several times to represent the necessary heater for front and rear washer and for the head lamp washer.

Here below is provided the Wiper Washer SWCs decomposition. Data flows are indi-

**Figure 4.1: WiperWasher**

This section explains the SW-component rain sensing. The following figure gives in-

13 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

sight into the decomposition of the SW-composition rain sensing.

wiping of the windshield.

cated by arrows.

<span id="page-12-0"></span>**4.1.1 Rain sensing**

wiping of the rear windshield.

**Figure 4.2: WiperWasher rain sensing**

Rain sensing can be split up to the basic RainSensor, which delivers some basic information about the detected rain that can be used to calculate / evaluate the need

In the above figure this information is exchanged via the port RainAmountStatus(RainAmntSts). As this information is strongly dependent on the used technology,

AutoWipingEvaluator calculates / evaluates the request for automatic front wiping. It takes several additional environmental information into account, including tempera-

The mirror adjustment and tinting controls the manual and automatic adjustment of the exterior or interior mirrors of the car, respectively, the tinting level of the mirrors based

The functionality has two independent decompositions, one for adjustment and one for

The functionality needs information from other body domain SW-Cs and also interdo-

14 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

tinting. The link between them is the mirror positions and it's movement status.

Components related to MirrorAdjustment are bundled in several Blocks.

for automatic front wiping.

the type of the data-element is currently not binding.

ture, brightness, speed, wiper/washer information.

<span id="page-13-0"></span>**4.2 Mirror Adjustment & Tinting**

on the outside brightness intensity.

main information.

<span id="page-13-1"></span>**4.2.1 Mirror Adjustment**

**Figure 4.3: Mirror Adjustment & Tinting**

15 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

**Figure 4.4: Mirror Adjustment & Tinting**

HMI contains the Mirror Manual Adjustment, detecting the user's demands for manual adjustment and the Mirror Auto Adjustment, the panel with the memory buttons. It

The Profile manager uses information from the key transponder, keyless access and

The Remote key indicates a user request from the remote key and this may trigger the

The Keyless access indicates a user request from keyless access and this may trigger

Inter domain encapsulates SW-Cs that exchange cross-domain information such as selected gear position, operational mode or energy management. Through Inter Do-

16 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Inside MirrorAdjustManager the core functionality is implemented.

detects the user's demands to store and recall mirror positions.

remote key to generate the current driver profile identification.

Auto adjust user request adapter to perform a store or recall.

the Auto adjust user request adapter to perform a store or recall.

main Interfaces inter-domain status information is exchanged.

Central locking status is received from the Central Locking component.

above and requests mirror movements and storing of memory positions.

Components related to Mirror tinting are bundled in several Blocks.

axis with the desired position.

of mirror positions.

<span id="page-16-0"></span>**4.2.2 Mirror Tinting**

of the axis.

The Auto adjust user request adapter combines and prioritizes all the information from

Mirror actuator adapter knows about the electrical and mechanical constraints of each single axis of the mirror. It converts requests from the Mirror adjust manager to commands to each single axis (actuators). It compares the current position of the mirror

Mirror memory adapter is responsible for the actual memory position storage and recall. This may be local or global storage depending on the personalization control strategy. External temperature information is used to compensate storage and re-storage

Mirror Actuator For Adjustment is the software representation of a mechanical actuator. It is able to move one axis of the mirror to a certain direction. It also detects the position

**Figure 4.5: Mirror Tinting**

17 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Inside Tinting Manager the core functionality is implemented.

Based on the information of the Environment Sensing Component, the Tinting Value Manager Component calculates the desired tinting value using the outside brightness

The Inter domain, HMI and Mirror Adjustment Component provide information about

The Mirror Tinting Actuator executes the demands of the Tinting Manager and delivers

The InteriorLight software component group controls the interior light functionality of a car. InteriorLight receives driver wishes, senses the environment and

Components related to InteriorLight are bundled in several Blocks. Arrows indicate

<span id="page-17-1"></span>**Figure 4.6: Interior Light architecture decomposition**

18 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

information.

data flows.

the necessity of automatic tinting.

<span id="page-17-0"></span>**4.3 Interior Light**

TintingStatus information back to the Manager.

controls the behavior of the interior light sources of a car.

<span id="page-18-2"></span>**Figure 4.7: Interior Light architecture decomposition**

Remark: This decomposition [4.6](#page-17-1) and [4.7](#page-18-2) is used for explanation of standardized inter-

Inside InteriorLightManager the core functionality is implemented. Comments 'not further broken down' and "Non atomic SW-C" mean that this standardization does not describe it in a more precise level. During the implementation, this SW-C might be

HMI contains all sensor components that detect the drivers demands related to interior

19 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

light. Please note that "HMI" is used only for non-normative description.

faces

<span id="page-18-0"></span>**4.3.1 InteriorLightManager**

<span id="page-18-1"></span>**4.3.2 Body Sensors for Interior Light (HMI)**

further decomposed

For further decomposition see Figure [4.8,](#page-19-0) whereas usually several SW-C InteriorLight-

• filtering (debouncing) e.g. calculation of stable output values e.g. by debouncing

• failure detection (but no error-handling/ error-compensation) e.g. valid/not valid

<span id="page-19-0"></span>**Figure 4.8: InteriorLight decomposition of HMI**

Note: The HMI SW-C listed in Figure [4.8](#page-19-0) are just a proposition to help the understand-

20 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

ing.

Sensor[IntrLiActr] exist. For Doorlocks please refer to Figure [4.12.](#page-33-1)

• conditioning e.g. calculation of average value

The purpose of the Sensor SW-C (HMI) is to ensure (as far as needed):

• plausibility check as basis for failure detection (implausible)

<span id="page-20-0"></span>**4.3.3 CentralLocking (including Doorlocks) / Remote Key / PASE**

see also separate chapter Central Locking.

<span id="page-20-1"></span>**4.3.4 Exterior Light**

<span id="page-20-2"></span>**4.3.5 Anti-Theft-System**

<span id="page-20-3"></span>**4.3.6 ProfileManager**

<span id="page-20-4"></span>**4.3.7 TerminalClampControl**

document.

Exterior Light.

requests (such as emergency locking requests).

is not an intended feature of this standardized interior light.

details on Anti-Theft-System see according chapter.

The status of ignition key is provided by TerminalClampControl.

Out of Doorlocks the information is generated whether the corresponding door is open or closed as well as information on mechanical door lock(s). For further details

Driver requests to lock or unlock the car might also be provided by Remote Key. Interior light uses only exterior requests (i.e. issued outside of the car) and not internal

Also there is information received from PASE in order to be able to switch on (off)

Note, that interior light may also use the actual door locking status for certain use cases (auto-relocking event starts interior light activity). Reflecting the lock state to the driver

Other blocks like ExteriorLight provide some information as well as Environment Sensing (e.g. Light Sensor) which provides information about the outside brightness.

For further details on the above mentioned functionalities see also separate chapter

One interfaces is provided also by this body and comfort functionalitiy. For further

It is supposed only a single source coordinates profile Ids from certain personalization sources (remote key, keyless etc.). The ProfileManager is NOT in scope of this

21 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

interior lights when a person with PaseIdCard is near the car (leaves the car).

Through Inter-Domain-Interfaces inter-domain status information is exchanged.

Battery Monitor (futur function) provides information about Battery Volt-

[IntrLiActr] (including HazardWarningSwitchIllumination): All interior light actuators are described by the LightSource[IntrLiActr] components where [IntrLiActr] is a placeholder for individual light sources (e.g. CbnLiFrntCen as Cabinlight "Front-Middle") or a group of light sources (e.g. LiForReadingGroup). See next chapter

It might be decomposed into a light actuator type independent and a light actuator type dependent component, where light actuator types include conventional bulbs, LEDs or other decompositions, which allow the switching of lights on a more "generic" level.

The actuator also covers low level functionalities (e.g. measures to prevent flickering due to voltage variations) as well as over-/under voltage compensation. Also hardware dependencies are considered (e.g. is PWM possible for corresponding actuator). Status feedback is generated (only operational/defective; no detailed diagnosis). Actuator SW-Cs do not consider system restrictions (e.g. restrictions due to me-chanical reasons regarding activation of several actuators). This should be task of a separate

Restrictions to Interior Light Actuator: Actuator for IntrLiGroup0..15 is allowed only if

HINT: Please note that HazardWarningSwitchIllumination is also an InteriorLightActuator. There is just one additional port HzrdWarn fed by Exterior Light.

The list below defines individual light sources (like CbnLiFrntRi) as well as functional

22 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Same applies for groups like CbnLiGroup, TrCmptmtGroup, FootwellGroup etc.

<span id="page-21-3"></span>**4.3.11 List of interior light sources - groups of light sources**

groups (e.g. CbnLiGroup) as well as virtual groups (see IntrLiGroup0..15):

<span id="page-21-0"></span>**4.3.8 Inter-Domain Interfaces**

age.

<span id="page-21-2"></span>**4.3.10 Actuators**

Actuator-Adapter SW-C.

all light sources within the group are

1. not part of any other light group

2. not directly used by another light actuator

<span id="page-21-1"></span>**4.3.9 Battery Monitor (Future function)**

for a list of possible effective names.

CabinLights: CbnLiFrntRi (front\_right), CbnLiFrntLe (front\_left), CbnLiFrntCen (front\_center e.g. in the middle), CbnLiMidRi (middle\_right), CbnLiMidLe (middle\_left), CbnLiMidCen (middle\_center), CbnLiReRi (rear\_right), CbnLiReLe (rear\_left), Cbn-

TrunkCompartmentLights: TrCmptmtLiCen (light\_middle), TrCmptmtLiLoRi (lower\_right), TrCmptmtLiLoLe (lower\_left), TrCmptmtLiUpRi (upper\_right), Tr-

FootwellLights: FootwellLiFrntLe (front\_left), FootwellLiFrntCen (front\_middle), FootwellLiFrntRi (front\_right), FootwellLiMidLe (middle\_left), FootwellLiMidCen (middle\_middle), FootwellLiMidRi (middle\_right), FootwellLiReLe (rear\_left), FootwellLiRe-

AshtrayLights: AshtrayLiFrntLe (front\_left), AshtrayLiFrntCen (front\_middle), AshtrayLiFrntRi (front\_right), AshtrayLiMidLe (middle\_left), AshtrayLiMidCen (middle\_middle), AshtrayLiMidRi (middle\_right), AshtrayLiReLe (rear\_left), AshtrayLiRe-

ReadingLights: ReadingLiFrntLe (front\_left), ReadingLiFrntCen (front\_middle), ReadingLiFrntRi (front\_right), ReadingLiReLe (rear\_left), ReadingLiReCen (rear\_middle), ReadingLiReRi (rear\_right), ReadingLiThirdRowLe (ThirdRow\_left), ReadingLThirdRowCen (ThirdRow\_middle), ReadingLiThirdRowRi (ThirdRow\_right)

Note: Front means first row, Rear means second row and at the end is the third row.

CurbLights: CurbLiFrntLe (front\_left), CurbLiFrntRi (front\_right), CurbLiMidLe (middle\_left), CurbLiMidRi (middle\_right), CurbLiReLe (rear\_left), CurbLiReRi (rear\_right)

VanityLights: VanityLiFrntLe (front\_left), VanityLiFrntRi (front\_right), VanityLiMidLe (middle\_left), VanityLiMidRi (middle\_right), VanityLiReLe (rear\_left), VanityLiReRi

CigaretteLighterIlluminationLights: LiForCigaretteLighterIllmnFrntLe (front\_left), Li-ForCigaretteLighterIllmnFrntCen (front\_middle), LiForCigaretteLighterIllmnFrntRi (front\_right), LiForCigaretteLighterIllmnMidLe (middle\_left), LiForCigaretteLighterIllmnMidCen (middle\_middle), LiForCigaretteLighterIllmnMidRi (middle\_right), LiForCigaretteLighterIllmnReLe (rear\_left), LiForCigaretteLighterIllmnReCen (rear\_middle), LiForCigaretteLighterIllmnReRi (rear\_right), LiForCigaretteLighter-

DoorSillIlluminationLights: LiForDoorSillIllmnFrntLe (front\_left), LiForDoorSillIllmnFrntRi (front\_right), LiForDoorSillIllmnMidLe (middle\_left), LiForDoorSillIllmnMidRi (mid-

DoorOpenerIlluminationLights: LiForDoorOpenerIllmnFrntLe (front\_left), LiFor-DoorOpenerIllmnFrntRi (front\_right), LiForDoorOpenerIllmnMidLe (middle\_left), LiForDoorOpenerIllmnMidRi (middle\_right), LiForDoorOpenerIllmnReLe (rear\_left),

23 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

dle\_right), LiForDoorSillIllmnReLe (rear\_left), LiForDoorSillIllmnReRi (rear\_right)

IllmnTrLe (trunk\_left), LiForCigaretteLighterIllmnTrRi (trunk\_right)

LiForDoorOpenerIllmnReRi (rear\_right)

LiReCen (rear\_center)

(rear\_right)

CmptmtLiUpLe (upper\_left)

Cen (rear\_middle), FootwellLiReRi (rear\_right)

Cen (rear\_middle), AshtrayLiReRi (rear\_right)

SafetyBeltLockIlluminationLights: LiForSftyBltLockIllmnFrntLe (front\_left), LiForSfty-BltLockIllmnFrntCen (front\_middle), LiForSftyBltLockIllmnFrntRi (front\_right), LiForSftyBltLockIllmnMidLe (middle\_left), LiForSftyBltLockIllmnMidCen (middle\_middle), Li-ForSftyBltLockIllmnMidRi (middle\_right), LiForSftyBltLockIllmnReLe (rear\_left), Li-

Others: GlvCmptmtLi (GloveCompartmentLight), EngCmptmtLi (EngineCompartment-Light), IgnSwtIllmn (IgnitionSwitchIllumination), SwtIllmnForHzrdWarn (HazardWarn-

Functional groups defined are: CbnLiGroup, TrCmptmtGroup, FootwellGroup, AshtrayLiGroup, LiForReadingGroup, CurbLiGroup, VanityLiGroup, LiForCigaretteLighterIllmnGroup, LiForDoorSillIllmnGroup, LiForDoorOpenerIllmnGroup, LiForSftyBlt-

These groups of interior light interfaces are defined (virtual interior light interfaces):

Each group 0..15 can consist out of any number of above mentioned interior light

As a further example for the application of an "IntrLiGroup" there is the "Battery-Saver Feature" for deactivation of inadvertent loads of interior light (example glove box: lamp(s) might be hardwired activated by a switch. If left open unintentionally a separate actuator could be provided for deactivation of all these hardwired lamps after

The groups of light sources mentioned above (e.g. IntrLiGroup0..15) may be configured by means of "Configuration-Bitfields" (at implementation level) whereas each position corresponds to a certain interior light source. This means that this information might be stored in NVRAM and accessible through calibration and/or diagnostic tools. Also

The intension of this chapter is to clarify what's considered in this standardization document. Also known deficiencies and/or possible future enhancements can be listed

There is only inband invalidation used (see according definitions in AI). Please note that safe communication frame (e.g. measures related to safe transmission of data)

HINT: "inband invalidation" means that there is a special value "invalid" used additional to the "regular" enum-values (where invalidation is necessary). This is in order to

24 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

are considered as implementation related and not scope of this document.

possible is providing this information as static input to Interior Light Manager.

<span id="page-23-0"></span>**4.3.12 Scope definition / possible future enhancements**

ForSftyBltLockIllmnReCen (rear\_middle), LiForSftyBltLockIllmnReRi (rear\_right)

ingSwitchIllumination), ExtrLiSwtIllmn (ExteriorLightSwitchIllumination)

LockIllmnGroup

here.

IntrLiGroup0, IntrLiGroup1, ... IntrLiGroup15

a certain timeout after ignition off).

<span id="page-23-1"></span>**4.3.12.1 Signal qualifiers:**

sources. This is configurable per implementation.

minimize the bitsize of the according interfaces. Contrary to that "outband invalidation" would be useless for the according interfaces because a data element is supposed to

Scope of this document is VFB level. Thus no timing requirements neither on vehicle

Scope of this document is VFB level. Variant handling is regarded as project specific

The SeatAdjustment software component group controls the seat adjustment functionality of a car. SeatAdjustment receives driver wishes, senses the environment

The following table lists the allowed seat names that are defined for use in AUTOSAR systems. The table also shows the name text that should be used for constructing port

The following table lists the allowed axis names that are defined for use in AUTOSAR systems. The table also shows the name text that should be used for constructing port

25 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

function level nor system / implementation level are under consideration.

and controls the behavior of the SeatAdjustment actuators in a car.

and interface references in place of the place holder "[Seat]".

and interface references in place of the place holder "[SeatAxis]".

**Seat Name Reference Text** Driver Seat DrvrSeat Front Passenger Seat PassSeat Front Central Seat SeatRowFirstMid Left Middle Seat SeatRowSecLe Centre Middle Seat SeatRowSecMid Right Middle Seat SeatRowSecRi Left Rear Seat SeatRowThrdLe Centre Rear Seat SeatRowThrdMid Right Rear Seat SeatRowThrdRi

be either invalid or to have a "valid" value.

<span id="page-24-0"></span>**4.3.12.2 Timing:**

<span id="page-24-1"></span>**4.3.12.3 Variant handling:**

(e.g. implementation specific).

<span id="page-24-2"></span>**4.4 Seat Adjustment**

<span id="page-24-3"></span>**4.4.1 Seat Configurations**

**Diagram ID Axis Name Reference Text** Seat Height AxisActrHei Seat Front Height AxisActrHeiFrnt Seat Rear Height AxisActrHeiRe Seat Slide AxisActrSld Seat Back Inclination AxisActrIncl Headrest Height AxisActrHdrestHei Lumbar Extend AxisActrLumExtn Lumbar Height AxisActrLumHei Seat Cushion Extend AxisActrCushExtn Seat Back Top Inclination AxisActrTopIncl Headrest Fold AxisActrHdrestFold Headrest Tilt AxisActrHdrestTilt Seat Back Right Bolster AxisActrBackBlstrRi Seat Back Left Bolster AxisActrBackBlstrLe Seat Cushion Right Bolster AxisActrCushBlstrRi Seat Cushion Left Bolster AxisActrCushBlstrLe

The axis are shown on the diagram below to show the sense of the position data.

**Figure 4.9: SeatAdjustment**

Software Components related to SeatAdjustment are described in the following text.

26 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

<span id="page-25-0"></span>**4.4.2 Seat Adjustment Decomposition**

Arrows indicate data flows.

The Seat Adjustment sub-system is shown in Figure [4.10.](#page-26-0)

<span id="page-26-0"></span>**Figure 4.10: SeatAdjustment SWC decomposition**

The usage of placeholder in brackets [...] for some port names, means that for these

SW-C MmedTelmHmi (HMI) has one port per seat: PanAdjManOfDrvrSeat,

e.g. MmedTelmHmi/PanAdjManOfDrvrSeat -> DrvrSeat/SeatAdjMgr/PanAdj-Man, MmedTelmHmi/PanAdjManOfPassSeat -> PassSeat/SeatAdjMgr/PanAdj-

each SW-C [Seat]MgrOfSeatAdjAutReqByUsr has one port SeatMoveSts AT-TENTION: There is an one-to-one connection between SW-C's [Seat]SeatAdjMgr

e.g. DrvrSeat/SeatAdjMgr/SeatMoveSts -> DrvrSeat/MgrOfDrvSeatAdjAutRe-

27 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

• **DoorLockFrnt** can be instantiated to Driver door and Passenger door;

• **DoorLockRe** can be instantiated to Rear Left and Right doors.

1. individual signals per seat - e.g. see interface SeatAdjMan1:

each SW-C [Seat]SeatAdjMgr has one port PanAdjMan

2. individual signals per seat - e.g. see interface SeatMoveSts1:

each SW-C [Seat]SeatAdjMgr has one port SeatMoveSts

and [Seat]MgrOfSeatAdjAutReqByUsr of EACH SEAT

ports there can be multiple instantiation; in particular:

PanAdjManOfPassSeat, ...

qByUsr/SeatMoveSts,

Please note:

Man, ...

PassSeat/SeatAdjMgr/SeatMoveSts -> PassSeat/MgrOfDrvSeatAdjAutRe-

Taking into consideration DrvSeat SW-C, consider for example the following pos-

• DrvSeat/AxisActrHei/SeatAxisActrAdpr (example of ActuatorAdapter)

• DrvSeat/AxisActrSld/SeatAxisActrAdpr (example of ActuatorAdapter)

• DrvSeat/AxisActrIncl/SeatAxisActrAdpr (example of ActuatorAdapter)

each one of these SWC instances (both Actuator and ActuatorAdapter) has one port

The same situation applies for other SWCs related to different seats like for example,

Of course the same situation applies also for other SWCs related to different seats like

28 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Collecting these indications, the correspondence between ports is, for example:

• PassSeat/AxisActrHei/SeatAxisActr (example of Actuator) and

On the other side the SW-C DrvSeat/SeatAdjMgr has **one port per axis**:

• PassSeat/AxisActrHei/SeatAxisActrAdpr (example of ActuatorAdapter)

3. individual signals per seat & axis - e.g. see interface SeatAxisPosnSts1:

• DrvSeat/AxisActrHei/SeatAxisActr (example of Actuator)

• DrvSeat/AxisActrSld/SeatAxisActr (example of Actuator)

• DrvSeat/AxisActrIncl/SeatAxisActr (example of Actuator)

qByUsr/SeatMoveSts, ...

sible nested SWCs:

• ...

• ...

called SeatAxisPosn

• ...

related to PassSeat SW-C:

• SeatAxisPosnOfAxisActrHei

• SeatAxisPosnOfAxisActrSld

• SeatAxisPosnOfAxisActrIncl

for example PassSeat/SeatAdjMgr.

DrvSeat/AxisActrHei/SeatAxisActr/SeatAxisPosn ->

DrvSeat/SeatAdjMgr/SeatAxisPosnOfAxisActrHei

DrvSeat/AxisActrAdprHei/SeatAxisActrAdpr/SeatAxisPosn ->

and

<span id="page-28-0"></span>**4.4.2.1 Body Sensors for Seat Adjustement (HMI)**

inform the user of the current mode of operation.

easy front entry requests are possible.

a store or recall.

a store or recall.

can be used to over-ride memory adjustment operations.

<span id="page-28-1"></span>**4.4.2.2 Doors, KeylessAccess and RemoteKey**

HMI contains all sensor components that detect the drivers demands related to seat

MassgAdjReq1 enables the user to choose one or more massage programs from a massage control panel (e.g. a switchpack or touch screen menu) and inform the [Seat]/SeatAdjustManager. There may be specific "massage actuators" in addi-

MassgAdjSts1 provides status of the active massage functions back to the HMI to

SeatAdjMan1 enables the user to activate the seat actuator using a manual movement control panel (e.g. a switchpack or touch screen menu) and inform the [Seat]/SeatAdjustManager. This information additionally goes to the [Seat]/ManagerOfSeatAdjustAutoRequestByUser so that manual operations

EntryReq1 detects the users demand for access to the rear seats. This may result in a front seat moving forward. This feature may also be known as auto glide. Similarly,

The Central Locking component provides information about operation of vehicle accesses (doors and locks) that might indicate a need to prepare seats for occupation. The ProfileManager uses information from the key transponder, keyless access and

If the trigger\_source (that is an input from the user to do somenthing) inside the interface LockgCenSts1 indicates a user request from the remote key or keyless entry, this may trigger the [Seat]/ManagerOfSeatAdjustAutoRequestByUser to perform

The CentralLocking indicates a user request from central locking system and this may trigger the [Seat]/ManagerOfSeatAdjustAutoRequestByUser to perform

The DoorSts1 indicates whether the door associated with the seat has been opened or closed and this can be used to trigger seat movements or to prevent movement (Note: for R4.0.3 DoorStsOfDrvrDoorLock, DoorStsOfPassDoorLock, DoorStsOfDoor-LockReLe and DoorStsOfDoorLockReRi are received for each seat also if in a real

29 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

SWC implementation only the related DoorSts is really used).

remote key to generate the current driver profile identification ProfPenSts1.

SeatAdjAut1 indicates the user's demands to store and recall seat positions.

adjustement. Please note that "HMI" is used only for non-normative description.

tion to the defined seat axis. These actuators are not named here.

Inter-DomainInterfaces encapsulates interfaces to SW-Cs that exchange crossdomain information such as vehicle speed, vehicle longitudinal and lateral accelerations, operational modes or energy management status. Inter-domain status informa-

There is a [Seat]/ManagerOfSeatAdjustAutoRequestByUser associated with

The [Seat]/ManagerOfSeatAdjustAutoRequestByUser combines and prioritizes all the information from above and requests seat movements and storing of mem-

There is a [Seat]/[SeatAxis]/SeatAxisActuatorAdapter associated with each axis in every seat that requires seat adjustment control. [Seat]/[SeatAxis]/SeatAxisActuatorAdapter knows about the electrical and mechanical constraints of a single axis of the seat. It converts requests from the [Seat]SeatAdjustManager into commands to a single axis (actuator). It

There is a [Seat]/[SeatAxis]/SeatAxisActuator associated with each axis in

[Seat]/[SeatAxis]/SeatAxisActuator is the software representation of a mechanical actuator. It is able to move one axis of the seat in a certain direction. It also

There is a [Seat]/[SeatAxis]/SeatAxisMemoryAdapter associated with each

[Seat]/[SeatAxis]/SeatAxisMemoryAdapter is responsible for the actual memory position storage and recall. This may be local or global storage depending

30 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

compares the current position of the seat axis with the desired position.

<span id="page-29-0"></span>**4.4.2.3 Inter-DomainInterfaces**

tion is exchanged through Inter-Domain-Interfaces.

<span id="page-29-1"></span>**4.4.2.4 AutoAdjustUserRequestManager**

each seat that requires seat adjustment.

<span id="page-29-2"></span>**4.4.2.5 SeatAxisActuatorAdapter**

<span id="page-29-3"></span>**4.4.2.6 SeatAxisActuator**

every seat that requires seat adjustment control.

axis in every seat that requires seat adjustment control.

detects the position and speed of the axis.

<span id="page-29-4"></span>**4.4.2.7 SeatAxisMemoryAdapter**

on the personalization control strategy.

ory positions.

Finally, the [Seat]/SeatAdjustManager is the core of the seat adjustment implementation. There is a [Seat]/SeatAdjustManager associated with each seat that requires seat adjustment. This component coordinates all the various requests and triggers into a specific control strategy for a seat. It also ensures that seat adjustment is carried out safely and in accordance with feature functional priorities and behaviors.

Known use cases for personalization of the seat adjustment functionality are, for ex-

This design standard is the AUTOSAR-architecture for seat adjustment. It provides a decomposition into SW-Cs and a list of standardized interfaces related to seat adjust-

The decomposition is limited in granularity to sensor components, adapter components, the core functionality and actuator components. It is not intended to focus only on event driven implementations and the standardization should be also open for "cyclic implementations" sending out information periodically (therefore some inter-

Additionally, all ports are described together with AUTOSAR agreed data qualities. Invalidation (where needed) is defined as in-band invalidation. Init values are specified where appropriate e.g. "off", "idle", "undefined", "unknown" ... Where standardization

The decomposition in this state is good enough to gather a common understanding of interfaces for standardization. A finer granularity would not provide greater ease of

By intent the decomposition does not get to atomic SW-Cs but to "purchasable" SW-Cs (although sensor/actuator SW-Cs are realized as AUTOSAR compositions for formal reasons). These SW-Cs will be obtained as a unit so that all the internal (and hence not AUTOSAR standardized) interfaces are controlled by a single vendor, even if there are SW-Cs within the bought unit that reside on different ECUs. All interfaces between

31 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

• Enable/disable certain seat adjustment functionality (e.g. easy entry).

<span id="page-30-0"></span>**4.4.2.8 SeatAdjustManager**

<span id="page-30-1"></span>**4.4.3 Personalization Issues**

<span id="page-30-2"></span>**4.4.4 Design Rationale**

faces contain an "idle" value by intent).

is in-appropriate, recommendations may be provided.

SW-Cs from different vendors should be standardized.

standardization, as noted during exterior light standardization.

ample:

ment.

It is expected that seat adjustment can be personalized.

• Store the preferred seat position of the driver;

The CentralLocking software component group controls the central locking functionality of a car. CentralLocking receives driver wishes, senses the environment

**Figure 4.11: CentralLocking**

The figure above gives only the main view of the decomposition. For better readability it has been chosen to provide in separate paragraphs the further decomposition of

So, for a complete decomposition overview of this functionality, please refer also to the further decomposition of **DoorLock** SWCs and **KeyPadMgr** SWC ports details

The usage of placeholder in brackets [...] for some port names, means that for these

32 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

DoorLock SWCs and KeyPadMgr SWC detail of all the possible ports.

Please note that diagnostic interfaces are not part of the graphics.

ports there can be multiple instantiation; in particular:

and controls the behavior of the central locking sources of a car.

Components related to CentralLocking are bundled in several blocks:

<span id="page-31-1"></span>**4.5.1 Central Locking Decomposition main view**

**Notes related to CL decomposition:**

provided in the following paragraphs.

<span id="page-31-0"></span>**4.5 Central Locking**

• [DoorLockFrnt] can be instantiated to Driver door and Passenger door;

Note: Rear Lid and BackLite Window have dedicated SWCs with single instantiation.

For the detailed usage of these placeholders, please refer to the further decomposition

Inside CentralLockingMaster the core functionality is implemented (not further broken

HMI contains all other sensor components that detect the drivers demands related to central locking. Please note that "HMI" is used only as non-normative description.

Driver requests to access the car might be provided by RemoteKey or Keyless Access

Out of the doorlocks the information of the doorlock status is generated as well as

Lock-commands as well as commands for pull aids and setting the child-protectionmechanism are also sent to the doors. Same applies for RearLid and Back-liteWindow. See also "mechanical decomposition door" and "mechanical events vs. standardized

33 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

• [DoorLockRe] can be instantiated to Rear Left and Right doors.

of DoorLock SWC provided in the following paragraphs.

<span id="page-32-0"></span>**4.5.2 Explanation of SW-Cs**

down).

<span id="page-32-2"></span>**4.5.2.2 HMI**

<span id="page-32-4"></span>**4.5.2.4 DoorLock**

interfaces" (see below).

information on mechanical keys.

<span id="page-32-1"></span>**4.5.2.1 CentralLockingMaster**

<span id="page-32-3"></span>**4.5.2.3 RemoteKey / Keyless Access**

System (including profile information for personalization).

<span id="page-33-1"></span>**Figure 4.12: DoorLock SWC docomposition**

Out of the keypad the request to activate the CL-functionality for doors is generated as

KeyPad is a single SWC (that could be non-atomic) that provides dedicated ports for

34 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

<span id="page-33-0"></span>**4.5.2.5 KeyPad Manager**

well as the request to separately activate rear lid.

front doors, rear doors and rear lid (see figure [4.13\)](#page-34-2).

<span id="page-34-2"></span>**Figure 4.13: CentralLocking dedicated ports**

Other blocks like Glovebox and TankFlap provide status information and (partially) re-

Through Intra-Domain-Interfaces intra-domain information is provided to other body and comfort systems (please note that scope of this section is only central locking).

• Comfort open/close functionality is requested from windows as well as sunroof.

• Visual feedback is requested from Blink Master (see separate documentation for

35 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

ceive locking commands. There is no use case for engine-hood.

<span id="page-34-0"></span>**4.5.2.6 GloveBox / Tankflap**

<span id="page-34-1"></span>**4.5.2.7 Intra-Domain-Interfaces**

ExteriorLight).

Examples:

<span id="page-35-0"></span>**4.5.2.8 Inter-Domain-Interfaces**

<span id="page-35-2"></span>**4.5.3 Further Issues concerning Central Locking**

<span id="page-35-4"></span>**4.5.3.2 Mechanical decomposition door**

<span id="page-35-1"></span>**4.5.2.9 ProfileManager**

<span id="page-35-3"></span>**4.5.3.1 Personalization**

Through Inter-Domain-Interfaces inter-domain status information is exchanged.

It is supposed that the Central Locking Master is able to be personalizabled.

• "Speedlock": lock all doors at (or above) a certain vehicle speed.

• Selective door opening: open only driver door or open all doors.

Known use cases for personalization of central locking functionality are for example:

• Enable/disable certain central locking functionality (e.g. visual feedback).

**Figure 4.14: CentralLocking mechanical relationships**

36 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

It is supposed only a single source coordinates profile Ids from certain personalization sources (remote key, keyless etc.). The ProfileManager is NOT in scope of this section.

<span id="page-36-0"></span>**4.5.3.3 Mechanical actions vs. SWCs interfaces (door only)**

**Figure 4.15: CentralLocking relationships between mechanical actions and related**

The purpose is just to give an idea of relationship between a mechanical action made by the user (on one door) and its "codification" into corresponding signals towards/from

Note: This figure does not have punctual correspondence with the detailed decomposition of the functionality already explained in previous paragraphs, so also the Naming Convention is not applied: the names used have only the goal of giving easy compre-

**Diagnostics:** Diagnostics Ports are not part of this explanatory description. Neverthe-

The ExteriorLight software component group controls the exterior light functionality of a car. ExteriorLight receives driver wishes, senses the environment and

37 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

the CL Manager passing through the "translation" made by Sensors/Actuators.

**SWCs interfaces**

hension of the information.

<span id="page-36-1"></span>**4.5.4 Known Defects**

<span id="page-36-2"></span>**4.6 Exterior Light**

less, diagnostic interfaces/ports are defined (see AI).

controls the behavior of the exterior light sources of a car.

Despite its early introduction to automobiles already more than 100 years ago the exterior light remains a considerably complex functionality with many variations between different manufacturers. Therefore, the driving force behind the chosen decomposition of the exterior light functionality was to find components which can easily be adapted to different light strategies and their implementation and mapped to different vehicle

All described components come with a superset of provided and requested ports. This

<span id="page-37-0"></span>**Figure 4.16: ExteriorLight decomposition**

38 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

should ensure that any variant is supplied with all necessary data.

Components related to ExteriorLight are bundled in several Blocks.

network topologies.

**Figure 4.17: ExteriorLight decomposition**

**Figure 4.18: ExteriorLight decomposition**

39 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

<span id="page-39-3"></span>**Figure 4.19: ExteriorLight decomposition**

Figures [4.16](#page-37-0) to [4.19](#page-39-3) shows the decomposition of exterior light architecture. Arrows

Inside ExteriorLightManager, BrakeLightManager, FlashManager the relevant core functionality is implemented (not further broken down). These Manager components are considered to be configurable. This means, that in principle a standardized implementation should be feasible and its adaptation to OEM specific scenarios should

ExteriorLightAdapter components act as a "translator" between OEM specific interfaces which are likely to change. A common variation point between OEMs is the handling of light substitution in case of errors of the different light sources. This task is designated to the ExteriorLightAdapter components. It should be possible to construct this component in such a manner, that enables an exchange of its failure and replacement strategy by a simple exchange of some configuration tables. Please also note that ExteriorLightAdapter components front and rear are considered to be a component of which multiple instances can co-exist in a vehicle. This is required as it should be possible to run them in a physical front module and another one in a rear

40 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Remark: This decomposition is used for explanation of standardized interfaces

indicate data flows.

<span id="page-39-0"></span>**4.6.1 Overview on Exterior Light**

<span id="page-39-1"></span>**4.6.1.1 ExteriorLightManager**

be possible by configuration.

<span id="page-39-2"></span>**4.6.1.2 ExteriorLightAdapter**

module or any other configuration

ExteriorLightActuator finally addresses all light source components. Please note that ExtrLiActrFrntLe, ExtrLiActrFrntRi, ExtrLiActrReLe, ExtrLiActrReRi, ExtrLiActrTrlr are basically identical instances of a generic SWC ExtrLiActr. These 5 different SWC's

HMI contains software components responsible for collecting the user requests for various light modes such as fog light or high beam. Raw switch inputs are debounced and further abstraction from the switch hardware are provided. Also plausibility and availablitiy check of input signals are made. Please note that "HMI" is used only for

Other blocks like Chassis, Powertrain, TerminalClampControl exchange certain information with Exterior Light. For further details on these functionalities above

The mode masters for light, brake and flash functionality are defined as separate components. Also the ExteriorLightManager component encapsulates the prioritization strategy in case of simultaneous user and/or system requests and might be OEM specific due to company specific prioritization strategy but shall adhere to the interfaces

Its decision is based on engine and clamp status, vehicle speed and a number of (possibly competing) requests for exterior light modes or a subset of these inputs. Safety relevant aspects of exterior light are considered exclusively by the ExteriorLight-Manager; for example: loaddump during cranking or US legal restriction to maximum

Apart from fog light and flash beam the main light functionality handled by the ExteriorLightManager includes low beam, high beam, day time running light, parking light, coming home, leaving home and carfinder. Also the decision on automatic light is taken by the ExteriorLightManager based upon user request and the precondition

The ExteriorLightManager checks the admissibility of the requested light modes e.g. it only sets the "commands" for low beam if OperationMode indicates the ignition is on. It possibly modifies the requested light functionality which would mean in the

41 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

had been created in order to work around limitations of the AI table

<span id="page-40-1"></span>**4.6.1.4 Body Sensors for Exterior Light (HMI)**

<span id="page-40-0"></span>**4.6.1.3 ExteriorLightActuator**

non-normative description.

<span id="page-40-2"></span>**4.6.1.5 Other Functionalities**

<span id="page-40-3"></span>**4.6.2 ExteriorLightManager**

defined in this document.

set by AutolightAdapter.

shown see according documentation.

2 active light sources (see remarks below) .

latter example that a requested low beam results park lights to be activated (due to

The light functionality(ies) with the highest priority of all requested admissible function-

The decision on flash beam is included in the ExteriorLightManager as there are interconnections with other light modes. In US the front beams are limited to 2 at a time by legal restriction. There is a use-case that when foglight and high beam are activated, low beam must be switched off. In other requirements, when high beam and

In order to obtain a ExteriorLightManager component free from competitive functionalities, the computation of the coming home/leaving home (CHLH) and the automatic light preconditions is transferred to other components. However, the final decision e.g. on CHLH modes is part of the ExteriorLightManager in order to avoid lights-off-glitches in the transition from e.g. Lowbeam to ComingHome functionality.

Day time running lights are turned on automatically when the ignition is started and are overridden when regular headlights are activated. Day time running lights typically are high-beam headlamps at reduced intensity or low-beam headlamps at full or reduced

In case there is a legal requirement to switch on lights when it is raining the current

LiDimGlbCmd1 is the command of ExteriorLightManager to give a global exterior and interior light dimming information based on the outside brightness level. It is used

ExteriorLightManager delivers functional state to be displayed by e.g. the MMI. Even with a temporarily switched off functionality, the display should still show the functionality. USE-CASE: a temporarily switched off fog light during flash beam (US) must still be displayed on the MMI. The same applies for light functionality that must be

A separate BrakeLightManager is established due to the fact that the brake light functionality has hardly no or only few functional interaction with the other light and

42 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

ignition is off).

<span id="page-41-0"></span>**4.6.2.1 Remarks**

alities is selected and published via its outputs.

low beam are active, fog light must be switched off.

power. Tail lamps and/or turn signals may also be lit.

e. g. to dim the exterior light depending on outside brightness.

wiping request has to be taken into account.

• Hazard Warning on Emergency Brake

switched off during cranking.

<span id="page-41-1"></span>**4.6.3 BrakeLight Manager**

flash modes like:

Decision on Emergency Brake Situation is considered to be part of Exterior Lighting (other domains like Chassis will provide input information). In case of braking-forcedependent brake light the component calculates the percentage information of the

• car velocity or change of car velocity (to determine a sudden change in car speed

• adaptive cruise control braking requests (e.g. in automated stop-and-go traffic),

• actual (de-)acceleration (HINT: brake pedal angle or change of brake pedal angle

With this information it should be possible to evaluate the brake forces in a brake event and therefore to request certain light effects to be visualized with the aid of the corre-

In case of conventional brake light the binary input from the brake light switch is used one-to-one to zero or full intensity without any further conversion. Please note that BrakeLightsOnRequest is provided by chassis system and indicates system gen-

The physical brake lights may be adaptive, that is they can be activated with different brightness levels or different number (segments) of light sources that are illuminated while braking. That way, different levels of braking emergencies and therefore brake

The flashing functionality is implemented in FlashManager which encapsulates the prioritization strategy in case of simultaneous user and/or system requests. Due to different prioritization strategies it might be necessary that each OEM establishes his own component, however it shall adhere to the interfaces defined in this document.

• generate normal and special blink dynamics for normal operation and driver feed-

The incoming requests are evaluated based on the currently executed blink mode. If necessary, the currently executed mode will be changed to the appropriate mode. The current blink dynamics information will be updated as well depending on the blink

43 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

The FlashManager software component has to perform the following:

• generate the current blink mode from the various requests

brake light intensity. Information required might be:

is supposed not to be required as input information).

due to the braking),

sponding light sources.

<span id="page-42-0"></span>**4.6.4 Flash Manager**

back from

configuration.

**–** blink mode,

**–** clamp status,

**–** blink mode dynamics description.

erated braking (e.g. anti-blocking system).

intensities can be indicated to following traffic.

FlashManager has to set the contents of the IndcrTurnCmd1. Different timing and sequencing of on/off phases of the blinkers must be possible (see below: Timing/Syn-

• IndcrNrPat provides the pattern handle which has to be used during the current

• IndcrCycNotStop: indicator\_cycle is number of remaining cycles to be executed

FlashManager may also set the contents of the IndcrPatCmd1 (e.g. as long as there are "static" indicator patterns used there is no need for usage of this signal).

It is supposed that no complex bit pattern is to be performed by ExteriorLightAc-

The blink mode transition table [4.1](#page-0-0) excerpts below shows the behavior of one sample

CrashWarning CrashWarning IndicatorLeft IndicatorLeft IndicatorRight IndicatorRight Alarm Alarm PanicAlarm PanicAlarm LockingFeedback LockingFeedback ArmingFeedback LockingFeedback KeyLearn LockingFeedback

None None

**Table 4.1: ExteriorLight transition table**

44 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

• IndcrCycForStop: hardstop/softstop on ON or OFF phase of current cycle

• IndcrTrig: the trigger for the blink functionality (stop, left, right, both)

Therefore IndcrTurnCmd1 contains a record with five fields:

• IndcrTelltl: (not) activate telltale

blink sequence

without re- triggering

IndcrPatCmd1 is a record of

<span id="page-43-0"></span>**4.6.5 Use case descriptions**

<span id="page-43-1"></span>**4.6.5.1 Blink mode transitions**

implementation of a FlashManager software component.

**current blink mode Request new blink mode** LockingFeedback HazardWarning HazardWarning

• IndcrNrPat

• TiOn

• TiOff

tuator.

chronization).

**Figure 4.20: Examplary blick mode transition**

Above diagram shows one example of the blink mode transitions, reduced to the known

Transitions take place from "other mode" to the "simple" modes (hazard warning and

Transitions from the simple modes take place when there are no particular requests for that mode or when the other request becomes active. Provided the currently executed state is Indication(left,right), then if the RequestIndicator is removed, a

When hazard\_warning is requested, while IndicationBlinking is active, HazardWarning will be executed until RequestHazardWarning is removed. Then, In-

For different blink requests or other circumstances, different timing and sequencing of

45 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

dicationBlinking will be executed again, if RequestIndicator is still active.

hazard\_warning (right) and indication (left) modes.

indication blinking), depending on the requests.

transition to "other modes" will be executed.

**4.6.5.2.1 Timing information of a blink sequence:**

• lower duty-cycle for hazard-warning at ignition off

• higher frequency when an indicator light is broken

on/off phases of the blinkers must be possible.

<span id="page-44-0"></span>**4.6.5.2 Timing/Synchronization**

• more than one on-off-cycle with different duty-cycles

• trigger a sequence of 3 on/off cycles for alarm blinking

**4.6.5.2.4 Trigger on/off cycles by the Flash Manager directly:**

It must be possible to trigger on/off cycles by the FlashManager directly.

It must be possible to trigger a blink sequence of one or more cycles of a certain

It must be possible to start and re-trigger a continuous blink sequence by the Flash-

• start continuous hazard blinking, it must not be stopped by e.g energy manage-

• start continuous alarm blinking, it may be stopped by certain circumstances, e.g

A change from one blink mode (including off) to another blink mode could always start with the on-phase of the output. The requested indicator pattern must be up to date,

A change from right to left indicator blinking and vice versa could always trigger a new

46 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

**4.6.5.2.2 Trigger a limited number of sequences:**

**4.6.5.2.3 Trigger a continuous blink sequence:**

• submit the on/off commands continuously.

cycle, beginning with the on-phase. (see Figure [4.21\)](#page-46-3).

• trigger only one on/off cycle

ment or mode management

energy management

• submit on and off triggers

when a new blink mode is sent.

**4.6.5.2.4.1 Example Timing Use Case**

pattern.

Manager directly.

<span id="page-46-3"></span>**Figure 4.21: Immediate mode change from left to right indicator**

FlashManager may also set Arming Feedback. (e.g. a LED that shows the activation

EgyMngtSts1 may be used for a change of the duty cycle/level in order to save energy.

TrlrSts1 might be used for the modification of blinking frequency for driver feedback in case of a failure of a trailer indicator. Usage of TrlrSts1 as indication for presence of trailer should be carefully considered as there are different possibilities to generate

• in case of a HW switch the presence of trailer can be detected by reading the

• in case of missing switch the flasher(blinker) still detects the existance of trailer by measuring the current through the bulbs (this is safety requirement). In this

The AutolightAdapter encapsulates the decision on automatic switch on/off the low beams (including other lamps required due to legal regulations like tail lamps, ...).

Inside CorneringAdapter the algorithm is located which decides -depending on var-

47 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

ious input information- on the (de-)activation of static cornering lights.

switch and providing the status to any SW-C who is interested in.

case the provided information to other SW-Cs might lead to errors.

Remark: the evaluation of the "TrailerStatus" is planned for future extensions.

<span id="page-46-0"></span>**4.6.5.3 Miscellaneous**

of the arming system).

<span id="page-46-1"></span>**4.6.6 Autolight Adapter**

<span id="page-46-2"></span>**4.6.7 Cornering Adapter**

this signal:

The Coming Home Leaving Home (CHLH) functionality provides a special light service to the driver. A use case for general CHLH is to illuminate the way home after the driver has turned off the engine and left the car. Therefore e.g the front lights stay activated

The CHLH functionality mainly consists of logic to determine the desired CHLH light request from light switches, general vehicle state information (e.g. clamps) and environmental conditions (e.g. brightness). Usually a timer is spawned to turn the lights off after a certain period of time. The time can be set through configuration by either

• surrounding light characteristics provided by a light sensor (outside brightness)

• remote requests for leaving home functionalities e.g. carfinder (Use case for remote leaving home functionality might be activation of leaving home via remote key before one leaves the house at nighttime to illuminate the way to his car)

• driver requests for general activation of CHLH functionality e.g. through a switch (manual activation of CHLH functionality if further conditions as e.g. engine off

The output of CHLH module is defined as a precondition for the ExteriorLightManager.

A common variation point between OEMs is the handling of light substitution in case of errors of the different light sources. This task is designated to the ExteriorLightAdapter components. It should be possible to construct these components in such a manner, that enables an exchange of its failure and replacement strategy by a simple exchange of some configuration tables. Please also note that ExteriorLightAdapter's are considered to be a component of which multiple instances co-exist in a vehicle. This is required as it should be possible to run e.g. one ExteriorLightAdapterFront in a physical front left ECU and another one in a front right ECU.

The task of the ExteriorLightAdapters is to drive the exterior light actuators (represented by the components in ExteriorLightActuator) via output BriCmd1. The setting of the actuator brightness is mainly based on the light modes. The component receives the light modes as input from the ExteriorLightManager and the blink

48 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Note, that CHLH might also be activated or deactivated via personalization.

• door status information including passenger/driver door and rear lid

• locking feedback as an additional path for the control of CHLH

• clamp information stating the current KL15 condition

<span id="page-47-1"></span>**4.6.9 ExteriorLight AdapterFront/Rear/Trailer**

<span id="page-47-0"></span>**4.6.8 CHLH Adapter**

for a predefined or personalized time.

vehicle coding or personalization.

are fulfilled).

The CHLH module may use inputs from:

**LiFltSts1 of positionlight front\_left**

modes from the FlashManager (via IndcrTurnCmd1). Additionally it receives com-

In addition to the requests mentioned above, the decision, which lights need to be

For each light that is controlled by ExteriorLightAdapter, the software component calculates a brightness value (in percentage relative to the full brightness of the light source), by taking into account all the relevant input values that affect that particular

> **Command for lowbeam**

Left Off Off ok 0% Left Off Off failure 40%

Off On Off <irrelevant> 92%

Off Off On <irrelevant> 100%

**Table 4.2: Example calculation table for low beam light front left**

The ExteriorLightAdapter software component may be instantiated once or several times in a car. Depending on the physical network architecture, there might be only a single instance on a central ECU or several instances distributed on several ECU's. An example with several instances is a car with one ECU that controls the back lights with one instance of ExteriorLightAdapter and two ECUs for the two front light

There are several command interfaces used between ExteriorLightManager and ExteriorLightAdapter. This was done since the main light functionalities shall be activated independently from each other. Thus changes to one light function (e.g. fog light switched on or off) do not affect the state of the other light functionalities (e.g. low beam or high beam). Note, however, that not all combinations might be valid - there might even be country specific limitations on the combination of light functionalities.

There are two main advantages of splitting functionality to different interfaces, compared to a solution where all modes are supported by the same interface using a record

49 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

mands from the BrakeLightManager for the brake lights.

• the country coding and related light specific variant coding,

• whether lights are broken and have to be replaced by other lights.

active at which brightness in a mode depends on:

light. An example table is shown in the table below.

**Command for daytime running**

**light**

systems, with one instance each

• whether a trailer is connected,

**Command for parkinglights**

structure:

and Comfort Domain AUTOSAR CP R24-11

> **BriCmd1 for lowbeam (left)**

replace broken position light

implement daytime running light

low beam

• as explained before, there might be multiple instances of ExteriorLightAdapter that control different lights of the car. Some instances might not need

• a record is sent completely when a single entry changes. It might be more efficient to have independent data on independent interfaces to save communication

In the following paragraphs, all requested ports are listed. The description why the data is needed is intended as a hint for the reader and may not provide all kinds of usage of

The input EgyMngtSts1 may be used in ExteriorLightAdapter to dim certain lights if energy management requests so. A complete deactivation of a function should already be taken into account only by ExteriorLightManager or FlashManager. Note also that the output from ExteriorLightAdapter is a brightness value in percentage relative to the full brightness of the light. Thus ExteriorLightAdapter does not perform dimming due to over-voltage from power supply. This dimming is light type specific and has to be performed by the respective ExteriorLightActuator

For each light that is controlled by ExteriorLightAdapter, the software component calculates a brightness value (in percentage relative to full brightness of the light). Thus, a value of 0% means that the light is switched off, and 100% means that the light has to be lit with full brightness. Brightness values have been chosen since they are independent of the light source implementation (bulb or neon or LED or LED array or xenon or ...). Furthermore, even lamps of the same type may have different voltages

used for full brightness and different response curves for different input voltages.

be set has to be defined and set by the actuator component.

For light sources that do not support dimming (such as some gas emitter lamps) or that support a limited set of brightness values (such as LED array that switch on more or less LEDs), a useful translation from the different dimming factors to the levels that can

All exterior light actuators are described by the ExtrLi-Actr[ext\_light]components (see SWC ExtrLiActrFrntLe, ExtrLiActrFrntRi, ExtrLiActrReLe, ExtrLiActrReRi, ExtrLiActrTrlr in AI table) where [ext\_light] is a placeholder for individual light sources e.g. parking light rear left. It might be decomposed into a light actuator type independent and a light actuator type dependent component, where light actuator types include conventional bulbs, LEDs, neon-, halogen- and xenon-lights, or other decompositions which allow the switching of lights

A SW-C that encapsulates more than one light source with a combination of several single actuators is also possible (example: combined brake-taillamp). In this case the

50 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

all the mode interfaces as input.

the input in the software component.

<span id="page-49-0"></span>**4.6.10 Exterior Light Actuator**

on a more "generic" level.

bandwidth.

components.

combined actuator component has more than one ExtrLiBriActvn port and more

The operational/defective feedback of ExteriorLightActuator is sufficient (e.g. for doubling of blink frequency in case of defective bulb). No use cases are known for different behavior of ExteriorLightManager, Flash Manager, BrakeLight Manager depending on type of failure (open load, short circuit). E.g. to be distinguished only for

The Headlamp-Leveling Manager controls the levelling of the front beams. It's not

The requests and commands for leveling are supposed to be of type percentage (as

The AntiTheftWarningSystem encapsulates the theft protection system of a car and provides the necessary interfaces towards the exterior light. Typically, the arming status of the AntiTheftWarningSystem is given by a visual feedback of the exterior light and, in case of a theft incident, the AntiTheftWarningSystem also requests exterior lighting to guard the car visually (i.e. turning on indicator lamps or flashing them; no other use cases are known besides using turn indicators). Note that AntiTheftWarningSystem only requests an alarm; the visual representation is up to

exterior light. Same applies for the visible feedback request of CentralLocking.

nent may hide multiple crash sensors and provides only a single signal.

applies for the brake pedal switch (see BrakePedalPressed).

<span id="page-50-2"></span>**4.6.13 ports to AUTOSAR-Services**

inside chapter interior light.

TerminalClampControl provides basic information regarding the driver's key position.

The vehicles crash detection system is encapsulated in Safety. Note, that this compo-

Out of Chassis the information is provided whether a trailer is connected. Same

For diagnostic ports and further ports to AUTOSAR-Services see according remarks

51 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Information on whether reverse gear is selected will be provided by Powertrain.

necessary to distinguish leveling value for left and right headlight.

than one LiFlt port.

diagnostic purposes.

<span id="page-50-0"></span>**4.6.11 Headlamp-Leveling Manager**

<span id="page-50-1"></span>**4.6.12 External interfaces**

well as information on car's height inclination.

- - -

- - -

- - -

- - -

2 White Front

2 Red Rear -

1 Red Rear - Centreline

symmetrical - as far apart as practicable

2 or 4 White Front

Note: the terms Beam, Bulb, Lamp, Light, Lighting, Illumination and Signal (or Beams, Bulbs, Lamps, Lights, Lighting, Illumination and Signals) are assumed interchangeable unless specifically stated otherwise. E.g. Stop Lamps are the same as Stop Illumina-

Note: These terms are presented as a guide to help comprehension of the many different names used for similar exterior lighting functions. The guide must not be used

Note: The lamp colours described below are generic terms. "Yellow" may also be known to some territories as "Orange" or "Amber". Reference should be made to legal requirements documentation in order to determine the actual photometric requirements

5

52 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

ID Name and Description No. of lights Colour Location

as a reference source for legislated lighting requirements.

<span id="page-51-0"></span>**4.6.14 Terminology Definitions**

for a colour in any given territory.

2 **Advanced Front Lighting System**

See Advanced Front Lighting System.

See Advanced Front Lighting System.

handbrake) to warn following vehicles.

higher than the other two Brake Lights.

See Centre High Mounted Stop Lamp.

Bulbs illuminate when vehicle braking is applied (not

Single Brake Light mounted at the back of a vehicle

Also known as Static Bending Lamps. Bulbs on front corners of the vehicle that light as the vehicle turns a corner junction in order to illuminate potential obstacles around that corner. There is no movement

Advanced Front Lighting Systems modify headlight output so that the beam pattern is optimized for different driving conditions such as vehicle direction and speed. AFS usually operates on Low Beam and High Beam lighting elements. They may be implemented using dynamic and static systems incorporating Halogen, High Intensity Discharge (HID)/Xenon and Light Emitting Diode (LED) sources

Exterior Light Sources

tion.

1 **AFS**

3 **Backup Lamp(s)**

4 **Beam Steering**

5 **Brake Lights**

7 **CHMSL**

8 **Cornering Lamps**

See Reverse Lighting.

6 **Centre High Mounted Stop Lamp**

of reflector or light source.

Min. 2 White or Yellow Front -

- - -

- White -

- - -

- White -

- - -

Min. 2 Yellow Side at front - as

Min. 2 Yellow Side at front - as

Min. 2 Yellow Front -

Min. 4 Yellow Front and Rear -

4

9 **Daytime Running Lamps**

Running Lamps

See Low Beam

11 **Direction Indicators**

10 **Dipped Beam**

12 **Driving Lights**

13 **DRL**

Combinations of Sidelights and Low Beam automatically turned on when the vehicle is operated, even if it is daylight. Two common variations exist: Scandinavian and Canadian. Indicate in-use vehicle. "Daytime Running Lamps " may exist as separate outputs too besides Low beam and High beam. Also on some cars ( Nissan or VW ) the fog lamps may be used for Daytime

These lamps are located at the corners of the vehicle. Repeaters may also be used on the side, forward of the front doors. Direction Indicators are used in groups (all left lamps or all right lamps) to indicate turning of the vehicle. Additionally, all lamps may be flashed simultaneously to act as Hazard Warning Lights. Direction indicators may also be called Front, Left, Right or Rear Turn Indicators.

Spot lights added to the front of the vehicle to improve forward visibility of ground objects. Should be adjusted so as not to dazzle on-coming traffic.

Modified Low Beam lighting that dynamically steers the beam pattern into turns in the road. This increases effective range of visibility. These systems typically use steering angle and vehicle speed to

Additional front lighting, usually mounted below the High Beam and Dipped Beam sources. These lights are aimed low to improve visibility during fogging conditions and reduce the amount of back scatter to

Front and Rear side marker lamps indicate vehicle's

Common term for Left and Right Direction Indicators at the front of the vehicle. Indicate direction of turn. Front turn signals are usually also used for front

5

53 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Front and Rear side reflex reflectors indicate

See Daytime Running Lamps.

calculate the beam steer angle.

the driver compared to Low Beam.

14 **Dynamic Cornering Lamps**

15 **Front Fog Lights**

16 **Front Side Marker Lamps**

presence and length

17 **Front Side Reflex Reflectors**

hazard warning lights.

18 **Front Turn Signals**

vehicle's presence and length

and Comfort Domain AUTOSAR CP R24-11

> symmetrical - as far apart as practicable

> symmetrical - as far apart as possible

far forward as possible

far forward as possible - facing sideways

symmetrical - as far apart as practicable

4+ Yellow All

4 White Front

Min. 2 White Front -

- - -

- - -

- - -

- - -

Min. 2 Yellow Front and rear -

Min. 1 White On rear - above

Min. 2 White Front -

- - -

5

54 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Min. 2 White or Yellow Front -

4

19 **Hazard Warning Lights**

traffic.

20 **Headlamps**

22 **High Beam**

21 **HIDs**

25 **HMSL**

Simultaneous and synchronous operation of left and right direction indicators, front and rear, to identify a vehicle as disabled and presenting a hazard to other

Common term covering Low Beam and Main Beam.

Forward road illumination used for long distance visibility. Should be turned off when traffic is on-coming to prevent dazzling. Alternatively used as shutter control in order to create low/high beam in some cars ( ex. VW ). Shutter (kind of relay control) is used to separate the low-high beam activities

A light source technology that produces high output illumination suitable for use as Low Beam and High Beam. Usually needs automatic levelling to prevent

See High Intensity Discharge Lamps.

having only one bulb output.

dazzling of on-coming drivers.

See Centre High Mounted Stop Lamp.

See Centre High Mounted Stop Lamp.

Common term for Left Direction Indicators at the front, side and rear of the vehicle. Indicate direction

Illumination of vehicle external license plates on rear

Forward road illumination used when driving at night. Maybe used in traffic with on-coming vehicles.

Indicate vehicle presence and width during driving. May be used when the vehicle is parked to make it visible to other road users. Low power consumption is required to prevent battery discharge. Some systems allow left or right parking lamps to be selected independently to indicate only the

24 **High Mounted Stop Lamp**

26 **Left Turn Indicators**

of turn (to the left).

and front (where fitted).

27 **License Plate Lamp(s)**

28 **Low Beam**

29 **Main Beam**

30 **Parking Lamps**

See High Beam.

traffic-side of parked vehicle.

23 **High Intensity Discharge Lamps**

and Comfort Domain AUTOSAR CP R24-11

> symmetrical (If 4 lamp system, inboard or below Low Beams)

> symmetrical with right indicators

or at side of plate

symmetrical - as far apart as practicable (If 4 lamp system outboard or above High Beams)

symmetrical - as far apart as practicable

1 or 2 Red Rear -

Min. 2 Red Rear -

Min. 2 Yellow Rear -

1 or 2 White Rear

- - -

- - -

- - -

- - -

- - -

Source: SVN1, filename: Terminology Definitions for Body 0.2.doc, Author: John Elvidge,

55 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Min. 2 Red Rear -

Min. 2 Yellow Front and rear -

2 Yellow Side of vehicle -

Min. 2 Red Side at rear - as

Min. 2 Red Side at rear - as

4

32 **Rear Fog Lights**

vehicles.

37 **Rear Reflex Reflectors**

38 **Rear Side Marker Lamps**

presence and length

39 **Rear Side Reflex Reflectors**

Hazard Warning Lights.

40 **Rear Turn Signals**

41 **Reverse Lighting**

42 **Right Turn Indicators**

44 **Side Repeaters**

45 **Sidelights**

46 **Spot Lights**

49 **Stop Lamps**

50 **Tail Lamps**

51 **Turn Lights**

Visteon UK Ltd.

behind.

of turn (to the right).

See Parking Lights.

See Driving Lamps.

47 **Static Bending Lamps** See Cornering Lamps.

48 **Static Cornering Lamps** See Cornering Lamps.

See Brake Lights.

See Direction Indicators.

vehicle's presence and length

Additional bright Tail Lamps used in foggy conditions to indicate the vehicle presence and warn following

Front and Rear side marker lamps indicate vehicle's

Common term for Left and Right Direction Indicators at the rear of the vehicle. Indicate direction of turn. Rear turn signals are usually also used for rear

Lighting to improve visibility of obstacles on the ground behind the vehicle when reversing. Also,

Common term for Right Direction Indicators at the front, side and rear of the vehicle. Indicate direction

Additional Direction Indicators located on the side of the vehicle in front of the front doors. These flash as part of the left and right Turn Signal groups, and when Hazard Warning Lights are operated. They allow vehicles approaching a junction to see the direction indicators of a vehicle from the side.

Indicate vehicle's presence and width to vehicles

alerts vehicles approaching from rear.

These passive reflectors indicate the vehicle presence and width to vehicles behind.

Front and Rear side reflex reflectors indicate

and Comfort Domain AUTOSAR CP R24-11

> symmetrical - as far apart as practicable

> symmetrical - as far apart as practicable

far back as possible

far back as possible - facing sideways

symmetrical - as far apart as practicable

symmetrical with left indicators

symmetrical facing sideways

symmetrical - as far apart as practicable

LightSource[ext\_light] encapsulates different light sources of a vehicle and provides access to these light sources via an implementation independent interface. Implementations which use physical light sources incapable of emitting dimmed light (e.g. Xenon) may define a percentage value, above which the light source is turned on re-

Additional actuators, which are required to put the light source in its operational state

LightSource[ext\_light] is - for the sake of documentation reduction - a "template component": it is only documented once and its instances are listed in the next paragraph, resulting in many components, where [ext\_light] is replaced by the

LightSource[ext\_light] has to be replaced by one the following instances (please note that ExtrLiActrFrntLe, ExtrLiActrFrntRi, ExtrLiActrReLe, ExtrLiActrReRi, ExtrLiActrTrlr are basically identical instances of a generic SWC ExtrLiActr. These 5 different SWC's had been created in order to work around limitations of the AI table. Naturally only the appropriate instances of LightSource[ext\_light] might be used with ExtrLiActrFrntLe, ExtrLiActrFrntRi, ExtrLiActrReLe, ExtrLiActrReRi, Extr-

BrakeLights: BrkLiLe (left), LampForStopOfBrkLiCenHiMntd, BrkLiRi (right), BrkLiTrl-

Indicators: IndcrFrntLe (front\_left), IndcrFrntRi, IndcrSideLe, IndcrSideRi, IndcrReLe,

FogLights: FogLiFrntLe, FogLiFrntRi, FogLiReLe, FogLiReRi, FogLiTrlrLe, FogLiTrlrRi

ParkingLights: PrkgLiFrntLe, PrkgLiFrntRi, PrkgLiReLe, PrkgLiReRi, PrkgLiTrlrLe,

SideMarkers: SideMkrFrntLe, SideMkrFrntRi, SideMkrCeLe, SideMkrCeRi, SideMkr-

CornerMarkers: CornrMkrFrntLe, CornrMkrFrntRi, CornrMkrCeLe, CornrMkrCeRi,

BatterySaver: separate "Actuator" switched from ExteriorLightManager (use case:

56 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

(e.g. the fold-up motor of a lamp) are also encapsulated by this component.

<span id="page-55-0"></span>**4.6.15 List of light sources**

LiActrTrlr):

rLe, BrkLiTrlrRi

PrkgLiTrlrRi

ReLe, SideMkrReRi

CornrMkrReLe, CornrMkrReRi

Lowbeam, ... hardwired directly from switch)

spectively below which the light source is turned off.

name given in the next section (e.g. BrkLiLe).

IndcrReRi (rear\_right), IndcrTrlrLe, IndcrTrlrRi

Headlight: BeamHiLe, BeamHiRi, BeamLoLe, BeamLoRi

Daytime running lights: LiDaytiRunngFrntLe, LiDaytiRunngFrntRi

LicensePlateIllumination: LiVehPlateNr (Vehicle), LiTrlrPlateNr (Trailer)

PuddleLights: PuddleLiFrntLe, PuddleLiFrntRi, PuddleLiReLe, PuddleLiReRi

ReverseLights: LiLeForRvsg, LiRiForRvsg, TrlrLiLeForRvsg, TrlrLiRiForRvsg

Curb lights are not considered for exterior light as they are strongly correlated with

• variant coding also lifecycle dependant modes (like for activation / deactivation of certain blinking functionalities depending on the life-cycle mode e.g disable arming feedback during transportation; same applies for special interfaces needed

• decomposition of sensor and actuator components (e.g. in light-type-dependent

• Adaptive Frontlighting System (AFS) is not standardized (only static cornering lights as part of exterior light standardization is supposed to be sufficient)

ATWS functionality represents an anti-theft warning system which can warn about an unauthorized car access attempt by means of optical and acoustical signals and, in addition, can prevent car's engine from starting. All these decisions are taken based on status of car's openings and based on readings from certain detection means, like

• **anti-theft alarm:** implements the basic function of ATWS, i. e. warning an unau-

• **panic alarm:** provides an alarm warning at driver request (by remote control),

The alarm system can be triggered by a number of inputs as doors (driver door could benefit of a special treatment), hood, trunk, rear window, glass break detection, radio, car inclination, car interior scanner, battery backed sounder, ignition, battery voltage level, fuel lid etc. Any of these sensors will trigger an alarm if armed before. Some sensors, like interior movement detector, inclination modification detector, battery backed

57 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

for factory usage and other than normal operation vehicle modes).

interior light functionality. They will be included in interior light refinement.

<span id="page-56-0"></span>**4.6.16 Known Deficiencies**

Other open Documentation Issues:

• diagnostic coding/interface

and light-type-independent)

<span id="page-56-1"></span>**4.7 Antitheft Warning System**

thorized intrusion into the car

<span id="page-56-2"></span>**4.7.1 Alarm triggers**

car interior scanning sensor or car inclination sensor.

ATWS functionality is split into the following subsystems:

independent of the anti-theft alarm system status

• personalization parameters and interfaces

sounder and so on, can be involved in a more complex communication with the alarm

• change of status from disarmed to armed and vice-versa (arming or disarming

• armed status of ATWS (sensors are monitored to detect intrusions) by flashing a

• indication of alarms occurred in the current armed period of time when the user

• armed by different Central Locking requests sources, auto-arming (ex.rearming if

• disarming by different Central Unlocking request sources or valid ignition key, etc.

• requirement dependent and it is different from sensor to sensor, time and trigger

• different sensors activation during armed state leading to visual and acoustical

Sensors can be temporary excluded by user intervention in disarmed state. Sensors can be in different states at arming and disarming depending on different preconditions

Anti theft system needs supplier dependent implementations for communication with complex sensors (eg. inclination sensor, interior scanner, battery backed sensor, etc.)

• Anti theft system features implementation is subject of international regulations.

58 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

acknowledge) by flashing the lamps and/or chirping the horn;

disarms the system by flashing the lamps or chirping the horn

system.

LED;

<span id="page-57-1"></span>**4.7.3 Alarm States**

dependent

warning.

**Armed**

**Disarmed**

**Prearmed**

**Alarm**

<span id="page-57-0"></span>**4.7.2 Alarm system status indications**

remote unlock but no door opened, etc.)

leading to independent or grouped treatment of them.

-> complex drivers with command and status interfaces.

Panic alarm allows the user to activate the acoustical and visual warning devices installed on the vehicle independent of the ATWS state (arm, disarm, alarm). It is also

In the following figure (Figure [4.22\)](#page-58-2) is provided the main ATWS SWCs decomposition. In the subsequent figure (Figure [4.23\)](#page-59-1) are highlighted ATWS sensors and their

<span id="page-58-2"></span>**Figure 4.22: AntitheftWarningSystem SWCs decomposition**

59 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

possible for the vehicle user to switch off the panic alarm.

<span id="page-58-0"></span>**4.7.4 Panic Alarm**

<span id="page-58-1"></span>**4.7.5 ATWS decomposition**

connection to the Alarm manager.

<span id="page-59-1"></span>**Figure 4.23: AntitheftWarningSystem sensors and connections to AlarmManager**

The Alarm manager has to communicate with an important number of sensors through Sensor Adapter components. These adapter components can be simple one where the sensor itself is a switch type sensor. The complex adapter component deals with sensors where the sensor itself can be controlled using a certain communication line. In this case implementation of a Complex Driver is required. Sensors can be excluded

The ATWS can be split on multiple ECUs taking into account the timing constraints of

Simple sensor adapters can be instantiated according to the number of sensors of this

Horn functionality represents the feature to produce a sound, for warning other cars,

60 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

type using the generic interfaces defined instantiating also the ports.

pedestrians, or for giving information about the car status.

Only one SWC Manager composes the horn decomposition.

or inhibited by the alarm manager or the user.

OEMs.

<span id="page-59-0"></span>**4.8 Horn**

The different inputs of the decomposition are the following:

• ATWS, as acoustical signals for preventing theft

• Remote Key, to use the horn for finding the car.

• An indication of a possible defect of the horn, to the HMI

• Central Door Locking, for information about locking / unlocking status

**Figure 4.24: Horn decomposition**

61 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

• HMI, with a switch

• TerminalClampControl

• Status of Horn actuator

• The horn command to the actuator.

• Exterior lights

• InterDomain

The outputs are:

This chapter describes a basic architecture and gives an overview of the Defrost Control (DC) functionality. The DefrostControl software component group controls the defrost control functionality of a car. DefrostControl receives driver wishes, senses the environment and controls the behavior of the defrost control surfaces of a car. It decomposes Defrost Control functionality into the Defrost Control Manager component, Sensors components (that collect all the possible inputs to stimulate the functionality)

• HMI (which may consist of switches, touch screens or other input / output devices)

• HVAC (because defrosting action might also be initiated by the CabinClimatisa-

• Other Inter-domain interfaces (related to EnergyManagement conditions and Bat-

• [Target]DefrostActuators: they perform the real activation of defrosting action

To clarify some sensors and actuators presence, in particular the usage of a dedicated DefrostTelltaleActuator, it is useful to make some additional consideration, highlighted

Regarding input from **HVAC**, please note that only the relevant interfaces regarding defrost functionality (including visual feedback for cabin climatization ) are considered. Climate control functionality not directly related to defrosting, and particularly fan control, will be part of the decomposition of cabin climatization. Because defrost functionality may often be implemented closely coupled to cabin climate control, also the **HMI** may be combined. In these cases, the cabin climate control may have some form of override on **defrost telltales**. If a "Maximum" function is selected, the defrost telltales may be illuminated even if the system actually performs screen clearing only with

62 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

and Actuators components (which perform DC Manager processed actions).

<span id="page-61-0"></span>**4.9 Defrost Control**

<span id="page-61-2"></span>**4.9.2 Sensors and actuators overview**

blowers and without use of defrost heaters.

Stimulus to DC Manager arrives from the following sources:

From Actuators side, there are two main types considered here:

• DefrostTelltaleActuator: it performs only a visual indication

<span id="page-61-1"></span>**4.9.1 Introduction**

tion)

• TerminalClampControl

teryVoltage level)

here in the following.

**Figure 4.25: DefrostControl**

Another example is for **mirror defrost**. Exterior mirror defrosting may be automatically selected whenever rear screen defrost is selected but the interfaces allow for explicit

Additionally, defrost functions may be timed and the telltale automatically extinguished

In general the **telltale** is always controlled via DC Manager, but initial request causing its activation may arrive from the HMI (that is through a user request of defrosting activation) or from HVAC. In either case, the telltale may report the actual status of the function or it may indicate the "selected" status, keeping the telltale illuminated even if defrosting is suspended for power management reasons (e.g. **Start & Stop** functionality action). In fact, there are in the recent car configurations, use-cases where the telltale indication on cluster regarding defrost status, is different than the real defroster actuator status. For example, during car stops at traffic lights when car engine might be automatically stopped (and started at acceleration) the telltale indication regarding defrost activation must be kept on even if the defrost actuator is stopped for that period

For this specific purpose is present among the Inter-domain Interfaces the Energy-Management input, which takes into account also the AlternatorStatus to know if

The same result applies, as described above, for short voltage drops or peaks, where the telltale must stay on if defrost was activated but without defrost actuator on and this

Considering both use cases above, has been introduced among the actuators, a **De-**

Other Actuator SW-Cs provide the real activation of defrosting action and are related to Front, Rear and Mirror Defroster. For all this Actuators, Voltage input signal is provided, because, in case of short voltage drops or peaks, actuators may be switched off

63 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

independently from the decision of DC Manager, for reducing or saving loads.

reason explains the necessity of Voltage signal in Defrost functionality.

at the end of a defined period or the function may be continuous once initiated.

independent mirror defrost control.

in order to avoid driver confusion.

the alternator is recharging the battery or not.

**frost Telltale Actuator** instantiable SW-C.

In this section is provided the hierarchical decomposition of the Defrost Control functionality divided in Defrost Control Manager, sensor and actuator components. Com-

**Figure 4.26: DefrostControl**

The TerminalClampControl software component group controls the mode change of electric power supply and driving motion power based on direct driver's operation and/or remote operation which is made by driver or driver's equipments. Power management system and powertrain system shall control operation mode compliant with

Components related to TerminalClampControl are bundled in several blocks:

64 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

ponents related to DefrostControl are bundled in several blocks.

<span id="page-63-0"></span>**4.9.3 Defrost Control Decomposition**

<span id="page-63-1"></span>**4.10 Terminal Clamp Control**

the request generated by terminal clamp control function.

Arrows indicate data flows.

**Figure 4.27: TerminalClampControl**

Terminal Clamp Manager arbitrates and controls the change requests of power supply and driving motion power from driver and/or some systems, and generates power supply request which is independent of real request devices such as mechanical key or

It provides the key position in mechanical cylinder which driver changed to, the Terminal Clamp Manager collects this driver's request to change power supply and driving

It detects driver's request to change the operation mode such as "Start" or "Stop", and

65 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

provides the driver's request to Terminal Clamp Manager.

<span id="page-64-0"></span>**4.10.1 Explanation of SW-Cs**

**Terminal Clamp Manager**

**Mechanical Key Cylinder**

Push Start.

motion power.

**SwitchPush**

It provides also the position of driver with remote if he/she is in a car or not.

Power Manager supplies optimally power to whole vehicle systems based on diverse reqesests from other systems related to energy managements in case not only normal

The TerminalClmpModReq1 is the final target mode of power supply and driving motion power generated by Terminal Clamp Manager from view of driver's requests including remote engine starter. Power Manager and powertrain shall control power

The PwrSplySts1 is defined as current power supply mode in Power Manager. It's used by Terminal Clamp Manager to observe the current status of power supply mode.

The PtFlgEngRun1 is status whether engine is running or not. It is used by Terminal

Power Manager and Powertrain shall be informed each mode status of operation in PwrSplySts1 and PtFlgEngRun1 to Terminal Clamp Manager as feedback

It provides a car operation mode related to power supply and traction drive. It could be

In the following picture are detailed all the possible levels of vehicle operation states

66 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

Clamp Manager to observe the current status of driving motion power mode.

driving but also shipping, exhibition display, further more low energy and so on.

supply mode and driving motion power mode by taking into account it.

**PASE**

data.

**Operation Mode Manager**

seen as abstracted car operation mode.

("OperModeSts1") and the possible transition:

**Remote Engine Starter**

It provides request on Engine start/stop by owner.

**Interdomain Power Manager, Powertrain**

**Figure 4.28: OperModeSts1 levels and transition**

This is an example in case of mechanical cylinder with Accessory position. In this use case, TerminalClmpModReq1 states changes as transition of keypositions. To change from "IgnitionOn" to "Start", gear position and clutch pedal (in case manual

67 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

To understand more detail, 4 types of use cases are shown below.

<span id="page-66-1"></span>**4.10.2.1 Mechanical Cylinder with Accessory**

<span id="page-66-0"></span>**4.10.2 Use case descriptions**

transmission) shall be taken care.

**Figure 4.29: TerminalClampControl**

**Figure 4.30: TerminalClampControl**

This is an example in case of mechanical cylinder without Accessory position. In this use case, TerminalClmpModReq1 changes to "Accesory" when a key is inserted, and after a key removed, state changes to "Off" Others are same as in case of Me-

68 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

<span id="page-67-0"></span>**4.10.2.2 Mechanical Cylinder without Accessory**

chanical Cylinder with Accessory.

**Figure 4.31: TerminalClampControl**

This is an example in case of Push Start System. In this use case every transitions of TerminalClmpModReq1 are done by event caused by pushing start/stop. Transmitter Position that means driver has the transmitter shall be taken care because of antitheft issues. Only transmitter position is in vehicle, TerminalClmpModReq1 states

To change from "Off" or "Accessory" to "IgnitionOn", it is required to confirm if GearPosition is Parking or Neutral and braking pedal switch is ON It changes to Start directly

**Figure 4.32: TerminalClampControl**

69 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

as soon as safety confirmed.In case of others, it changes to "Accessory".

<span id="page-68-0"></span>**4.10.2.3 Push Start System**

changes from"Off" to other states.

**Figure 4.33: TerminalClampControl**

This is an example in case of Remote Engine Start System. This system enables to

**Figure 4.34: TerminalClampControl**

Remote Engine Start System has to take care of security and antitheft issue before start engine and during engine running. In case everything is satisfied with security and antitheft issue, Remote Engine Start System requests Terminal Clamp Control to change state to Start. After starting engine system, it changes to "Off" in case Remote Engine Start System request to change to "Off", or timeout defined by system is fired,

70 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

or safety situation is changed by such as driver's operation unexpected.

<span id="page-69-0"></span>**4.10.2.4 Remote Engine Start System**

start engine from remote place using wireless communication.

**Figure 4.35: TerminalClampControl**

Immobilizer represents an anti-theft system, which can prevent the vehicle's engine from starting. Immobilizer receives the driver's intentions, senses the environment and

In case of any attempt for unauthorized engine start, immobilizer requests for visual

All these decisions are taken based on the status of user provided key authorization.

71 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

controls the behavior of immobilizer sources in the vehicle.

Following input interfaces of the Immobilizer decomposition exists:

• Terminal Clamp Control, with operation mode status

• Central locking, with status of central locking request

• ATWS, to provide key authentication status operation

Following outputs interfaces of the Immobilizer decomposition exists:

• Steering Column, with lock state information

and acoustical alarms to be generated.

• PaSE, with key status

• RKE, with key status

• Inter-domain Interfaces

• Horn, for acoustic alarm operation

• HMI, for Immobilizer status display

<span id="page-70-0"></span>**4.11 Immobilizer**

Following interfaces of the Immobilizer decomposition exists:

operation

bilizer diagnostics etc.

indications.

security operations.

The Immobilizer status will be provided to

• HMI, to display Immobilizer status.

• Immobilizer with Fob (with transponder),for getting key code and Fob status

• Immobilizer with ECM (Engine Control Module), for key learning and verification

**Figure 4.36: Immobilizer Decomposition**

The core functionality of Immobilizer is implemented within the Immobilizer Manager. It incorporates the basic functionalities like key learning, learnt key verification, Immo-

In normal mode operation, Immobilizer Manager shall verify the key fob depending on

• ATWS, to process user provided key authentication and exterior light for warning

The data shared between Fob, Immobilizer and ECM shall be encrypted to ensure

72 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

the status of dependent modules and Immobilizer's environment.

• Horn, to arm/diarm the acoustic alarm indication.

ATWS shall use the interface "AntithftPasSts1" to generate a visual alarm with Exterior

The interface "AlrmAcoustCmd1" shall be used to generate an acoustic alarm com-

1. The ports/interfaces between Fob, Immobilizer Manager and ECM use an array type data structure to provide flexibility and ensure signal security (e.g. key learn-

2. Exchange of encrypted data between Fob, Immobilizer and ECM is possible using the array structure. E.g. Possibility of vehicle theft by replacement of immobilizer,

3. Decomposition of Fob (key with transponder) is not part of this immobilizer de-

4. Timing constraints for the Immobilizer system are implementation specific, like

5. Transponder type used has no impact on Immobilizer decomposition architecture.

6. Detailed synchronization of Immobilizer SW-C specification with Remote Keyless

The Seat Climatization functionality provides the possibility of regulating the temperature of the seats inside the car. Regulations for both heating and cooling of the seats

In this section is provided the hierarchical decomposition of the Seat Climatization func-

73 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

tionality divided into Manager SW-C, Sensor and Actuator SW-Cs.

• Timeout implementation for command/Request and the Status.

• End of Immobilizer response and start of ECM new request.

Entry, Passive Access System SW-C specification is to be completed.

• End of Immobilizer request and start of Fob response.

Light (AlmVisCmd1) module.

<span id="page-72-0"></span>**4.11.1 Constraints/Limitations**

ing, key verification).

<span id="page-72-1"></span>**4.12 Seat Climatization**

<span id="page-72-3"></span>**4.12.2 Seat Climatization Decomposition**

<span id="page-72-2"></span>**4.12.1 Introduction**

are included.

composition.

Fob and ECM shall be reduced.

• Inter bit / byte timing for commands.

mand with Horn Control, if the vehicle has no ATWS.

In the decomposition are present also feedback signals from actuator indicating the status/fault of driver. This decomposition is taking car only of the seat climatization of

**Figure 4.37: SeatClimatization Decomposition**

**–** Receives the requests from the user (ReqStage).

**–** Converts the switch status (on/off) into requests (stage 1,2,...). Heating or

**–** Generates the required temperature to the adapter ([OFF, AdapterTemperatureLevel1, AdapterTemperatureLevel2, ...]) , depending on the user request, the occupation of the seat, and the car state (energy management

**–** Controls the Seat Climatization and is furtherly decomposed into Adapter

**–** Controls the cooling/heating element(s) in order to reach the requested tem-

**–** Provides a status of the Seat Climatization to the HMI display.

perature, measured from one or several sensors in the seat.

74 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

main four seats in a car (driver, front passenger, left and right rear passengers).

Arrows indicate data flows.

• **SeatButtonManager**

cooling

• **SeatClimatizationManager**

and operation mode).

SWCs and Actuator SWCs.

• **SeatForClimatization**

• **Adapter**

• **Actuator**

<span id="page-74-1"></span>**4.13.1 Introduction**

<span id="page-74-0"></span>**4.13 PASE (PASsive Entry)**

<span id="page-74-2"></span>**4.13.2 PASE Decomposition**

**–** Cooling (e.g. fan) or heating (e.g. mat) element.

**–** Reports any fault detected (short circuit, open load,...).

**–** Each actuator can control several physical elements (for seat, backrest,...).

The Passive entry functionality represents a locking system which can help the user to enter his car without using his key physically. It requests CentralLockingMaster to lock or unlock the car based on Remote Card Id information and Doors sensors information.

Here in the following is provided the SWCs decomposition for PASE functionality.

**Figure 4.38: PassiveEntry**

75 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

**receiver**

PaseMgr (PassiveEntry-Manager)

PaseMgr (PassiveEntry-Manager)

PaseMgr (PassiveEntry-Manager)

PaseActvn (PassiveEntryActivation)

PaseMgr (PassiveEntry-Manager)

Inter-Domain-Interfaces

**Port emitter Interface Port receiver SW component**

LockgFb (LockingFeedback)

DoorHndl (DoorHandle)

DoorHndlSen (DoorHandle-Sensing)

VehModSts (VehicleModeStatus)

PaseActvn (PaseActivation)

AcsKeyls (AccessKeyless)

5

76 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

LockgFbReq1 (LockingFeedbackRequest)

DoorHndlSts1 (DoorHandleSta-

DoorHndlSen-Sts1 (DoorHandle-SensingStatus)

PaseActvnSts1 (PaseActivation-Status)

LockgCenReq1 (LockingCentral-Request)

VehMod1 (VehicleMode)

tus)

**SW component emitter**

> LockgFb (LockingFeedback)

DoorHndl (DoorHandle)

DoorHndlSen (DoorHandle-Sensing)

VehModSts (VehicleModeStatus)

PaseActvn (PaseActivation)

AcsKeyls (AccessKeyless)

Central-Door-Locking

DoorSnsr (Door sensor)

DoorSnsr (Door sensor)

Inter-Domain-Interfaces

PassiveEntryActi-

vation

PaseMgr (PassiveEntry-Manager)

and Comfort Domain AUTOSAR CP R24-11

> **Comments/justification**

In case of a pull detector implemented on the door handle

In case of a touched sensor implemented on the door handle

This information is needed to know if the vehicle is in factory mode, show room mode, customer mode

Activate or deactivate considering vehicle mode information

Needed to know if a command of locking or unlocking is coming from the Keyless and if it shall be taken into account by PASE

Information needed to know for the following reasons: 1. needed to know if the order sent by PASE has been taken into account 2. needed to know if another order of locking or unlocking has been sent (e.g. synchronization of PASE with mechanical key)

**receiver**

PaseMgr (PassiveEntry-Manager)

PaseKeylsRxn (PassiveEntryKeylessReceiption)

Inter-Domain-Interfaces

PaseKeylsRxn (PassiveEntryKeylessReceiption)

PaseKeylsRxn (PassiveEntryKeylessReceiption)

PaseMgr (PassiveEntry-Manager)

PaseMgr (PassiveEntry-Manager)

4

**Port emitter Interface Port receiver SW component**

TrsmPosnFor-Pase

(TransmissionPositionForPassiveEntry)

TrsmId (TransmissionIdentifier)

DispPaseDfct (DefectDisplay-PassiveEntry)

PaseAcsRemKeyls-ForTrsm (PaseAccessRemoteKeylessFor-Transmission)

TrsmAuthent (TransmissionAuthentication)

PaseAcsRemKeylsRxn (AccessRemotePaseKeylessReception)

5

77 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

TrsmIdFromRxn (Transmission-IdenitifierFrom-Reception)

LocnOfPaseKeyls (LocationOf-PaseKeyless)

TrsmPosn1 (TransmissionPo-

TrsmId1 (TransmissionIdentifier)

DispPaseDfct1 (DisplayPassiveEntryDefect)

LockgCenReq1 (CentralLockingRequest)

TrsmAuthent1 (TransmissionAuthentication)

LockgCenReq1 (CentralLockingRequest)

TrsmId1 (TransmissionIdenitifier)

LocnOf-PaseKeylsSts1 (LocationOf-PaseKeylessSta-

tus)

sition)

**SW component emitter**

PaseKeylsRxn (PassiveEntryKeylessReceiption)

PaseTrsmKeyls (PassiveEntry-TransmissionKey-

less)

PaseMgr (PassiveEntry-Manager)

PaseMgr (PassiveEntry-Manager)

less)

less)

PaseTrsmKeyls (PassiveEntry-TransmissionKey-

PaseTrsmKeyls (PassiveEntry-TransmissionKey-

PaseKeylsRxn (PassiveEntryKeylessReceiption)

PaseKeylsRxn (PassiveEntryKeylessReceiption)

TrsmPosnFor-Pase

(TransmissionPositionForPassiveEntry)

TrsmId (TransmissionIdentifier)

DispPaseDfct (DefectDisplay-PassiveEntry)

PaseAcsRemKeyls-ForTrsm (PaseAccessRemoteKeylessFor-Transmission)

TrsmAuthent (TransmissionAuthentication)

PaseAcsRemKeylsRxn (AccessRemotePaseKeylessReception)

TrsmIdFromRxn (Transmission-IdenitifierFrom-Reception)

LocnOfPaseKeyls (LocationOf-PaseKeyless)

and Comfort Domain AUTOSAR CP R24-11

> **Comments/justification**

Needed to know the position of all transmitters such

• Near or far from the car • rear or front of the car • right or left side of the car • Inside or Outside the car

Needed to know the ID of all transmitters

Needed to know if the Keyless is inside or outside the car

Request of locking or unlocking from the transmitter of

Authentification process between transitter and receiver (device inside the car): Request from the transmission device (Password

PASE

sent)

Request of locking or unlocking from the transmitter to receiver of PASE

The ID of the Pase keyless device is provided to the receiver and from the receiver to the PASE

as

HMI Display of PASE

defects

**receiver**

PaseMgr (PassiveEntry-Manager)

PaseKeylsRxn (PassiveEntryKeylessReceiption)

Inter-Domain-Interfaces

Inter-Domain-Interfaces

Inter-Domain-Interfaces

PaseKeylsRxn (PassiveEntryKeylessReceiption)

4

**Port emitter Interface Port receiver SW component**

TrsmAuthent-FromRxn (TransmissionAuthenticationFrom-Reception)

TrsmAuthent-FromPaseMgr (TransmissionAuthentication-FromPaseMan-

PaseIdCfmd (PaseIdentifier-Comfirmed)

PaseKeylsInvld (PaseKeylessIn-

valid)

PasePanic (PasePanic)

TrsmRxnOf-PasePanic (TransmissionReceptionOfPaseP-

anic)

5

78 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

ager)

TrsmAuthent1 (TransmissionAuthentication)

TrsmAuthent1 (TransmissionAuthentication)

IdCfmdSts1 (IdentifierComfirmedStatus)

PaseKeylsInvld-

(PaseKeylessInvalidStatus)

PasePanicReq1 (PasePanicRequest)

TrsmRxnOf-PasePanicReq1 (TransmissionReceptionOfPasePanicRequest)

Sts1

**SW component emitter**

PaseKeylsRxn (PassiveEntryKeylessReceiption)

PaseMgr (PassiveEntry-Manager)

PaseMgr (PassiveEntry-Manager)

PaseMgr (PassiveEntry-Manager)

PaseKeylsRxn (PassiveEntryKeylessReceiption)

PaseTrsmKeyls (PassiveEntry-TransmissionKey-

less)

TrsmAuthent-FromRxn (TransmissionAuthenticationFrom-Reception)

TrsmAuthent-FromPaseMgr (TransmissionAuthentication-FromPaseMan-

PaseIdCfmd (PaseIdentifier-Comfirmed)

PaseKeylsInvld (PaseKeylessIn-

valid)

PasePanic (PasePanic)

TrsmRxnOf-PasePanic (TransmissionReceptionOfPaseP-

anic)

ager)

and Comfort Domain AUTOSAR CP R24-11

> **Comments/justification**

> Authentification process between receiver and PASE manager: The request originally from the transmission device is sent by the receiption device to PaseMgr (Password sent)

Authentification process between receiver and PASE manager This information contains

• a staus of the process: Ongoing, finished • a status of the authentification process (succeful or failed) • if successful, an answer ciphered to the request of authentification

This information is needed to Confirm to other functionalities that the PASE emmitter is known

Needed to know if the pase Key is valid or not

Needed to transfer the request of the customer from PASE manager to interdomain to have a Panic Request

Needed to receive the panic request of the customer delivered by PASE transmitter

**receiver**

PaseMgr (PassiveEntry-Manager)

Inter-Domain-Interfaces + Seat Adjustment

4

**Port emitter Interface Port receiver SW component**

TrsmPosnFromPaseMgr (TransmissionPositionFromPase-Manager)

DrvgSide (DrivingSide)

Remote keyless entry (RKE) system is a system designed to remotely lock or unlock

• RKE transmission requires two components - a transmitter and a receiver.

**–** Transmitter - RKE key fob, other ID device with RKE integrated

**–** Receiver - Body Control ECU, other ECU with integrated RKE

thieves from intercepting and spoofing the telegrams.

• RKE operates by broadcasting radio waves on a particular frequency unidirec-

• RKE systems implement encryption and rolling code algorithms to prevent car

79 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

TrsmPosn1 (TransmissionPo-

DrvgSide1 (DrivingSide)

sition)

**SW component emitter**

> TrsmPosnFromPaseMgr (TransmissionPositionFromPase-Manager)

DrvgSide (DrivingSide)

<span id="page-78-0"></span>**4.14 RKE (Remote Keyless Entry)**

PaseMgr (PassiveEntry-Manager)

Inter-Domain-Interfaces

<span id="page-78-1"></span>**4.14.1 Introduction**

access to automobiles.

tionally.

**–** lock

**–** unlock

• Typical RKE functions are:

**–** approach light

**–** alarm activation/deactivation

**–** comfort Open (open all windows)

and Comfort Domain AUTOSAR CP R24-11

> **Comments/justification**

Needed to know the position of all transmitters such

• Near or far from the car • rear or front of the car • right or left side of the car This interface is used to communicate the information through the system

as

**–** comfort Close (close all windows)

system.

• door status

display)

**–** window status

**–** service information

∗ fuel status

∗ oil status

∗ car battery info

**–** alarm status

**Figure 4.39: Onedirectional Remote Keyless Entry**

**Figure 4.40: Bidirectional Remote Keyless Entry**

80 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

**–** keyfob -> car (like a unidirectional RKE system)

• Typical BiCom status information transmitted to the keyfob are:

• A BiCom system is the extention of the unidirectional RKE to bidirectional RKE

**–** car -> keyfob (car status information for displaying on the keyfob by LED or

**Figure 4.41: RemoteKeylessEntry**

RKE Manager can be theoretically splitted into two main sections (not highlighted in

81 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

<span id="page-80-0"></span>**4.14.2 RKE Decomposition**

**KeyRemoteManager:**

the decomposition):

• protocol evaluation module

Mainly provide exchanging information with Cryptography and KeyDataManage-

ment SWCs. *This part will be enhanced in a future version*

**–** command execution precondition check

**–** command execution trigger (e.g. CL, CAN, ...)

**–** remark: locking feedback will be requested by CL (flasher, ...)

Justification for this architectural design is, to make a change to a other RKE system easier. All protocol and RKE system relevant parts are located in the protocol evaluation module. The command evaluation module is getting the extracted data in a abstracted form. For changing a RKE system (protocol, cryptograpy, telegram definition) but to keeping the command behavior, only the protocol evaluation module shall

For encryption/decryption of RKE/Bicom telegram, following functions will be con-

82 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

The AUTOSAR RTE [\[1\]](#page-87-2) could be located between both RKE modules.

• command evaluation module

**–** comfort handling

**–** id filtering control

**–** resynchronization

**–** learning procedure

• Cryptography Process Start

• Cryptography Process Stop

• Cryptography Process Status

• Cryptography Process Finished

**–** learning mode detection

**–** store diagnosis relevant data

**–** provide diagnosis relevant functions

**–** learning

**–** diagnosis

be replaced.

**Cryptography:**

sumed:

A separate module is managing the key data. This means it controls writing in a non

Convertible control represents the feature to open or close a roof for a convertible car.

• Convertible sensor, to check if the roof is unlocked ( in case of manual locking

• HMI, to deal with convertible command and the wish to up / down the roof in the

• Parking Aid, to check if an obstacle is near the trunk. In this case, it will not be

83 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

volatile memory and provides some service functions like:

• write key data (notification callback must be provided by RKE)

In this module are collected the following parts of the functionality:

The roof can be a hard or soft roof, with no disctinction.

The different inputs of the decomposition are the following:

system ), and if the roof switch is also locked

• Remote key, to open the roof outside of the car

always possible to open the roof

Only one Manager composes the convertible control decomposition.

• Central door locking, to check if the door / roof can be opened

• status of the key data management module

**KeyDataManagement:**

• read key data

• erase key data

• Receiver mode

<span id="page-82-1"></span>**4.15.1 Introduction**

trunk

• Filtering operation

• validate the key ID

• number of learned keys

**Radio Frequency Communication:**

• Transmission buffer activity

<span id="page-82-0"></span>**4.15 Convertible Control**

• Interdomain, for Energy management, vehicule speed condition, Road condition

• Powertrain, to check which gear is engaged, and if the handbrake is locked

• Wiper Washer and ATWS, to provide a status of the operation progress.

Here in the following is provided the SWCs decomposition for Convertible Control func-

**Figure 4.42: ConvertibleControl**

84 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

• Intradomain, with trailer hitch

• Terminal Clamp control, for operation mode

• Roof convertible command, to command the roof

• Window control, for Window status

• Battery monitor (Future function)

<span id="page-83-0"></span>**4.15.2 Convertible Control decomposition**

and crash status

• Rool hoop status

• Convertible actuator

The outputs are:

tionality.

The BodySensors functionality represents the ability of the system to sense the envi-

**Figure 4.43: BodySensors**

EngHoodSts (EngineHood-Status)

TrlrSwt (TrailerSwitch)

SwtIndcr (TurnSignal-LeverSwitch)

SwtLiAut (AutomaticlightSwitch)

5

85 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

**component receiver**

WiprWshr (WiperWasher)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight) **Comments/justification**

Open or closed

Demand to activate/ deactivate left or right indicator blinking or temporary

blinking left / right

automatic mode

("Autobahnblinken"). As long as direction indication is requested, the corresponding value should be set.

exterior lights request from an

This interface represents the status of the Engine Hood:

Detection of presence of a trailer by switch type detection. Information: Trailer attached 0 means 'not present' 1 means 'present'

**Port emitter Interface Port receiver SW**

EngHoodSts1 (EngineHood-State1)

IndcrTurnReq1 (IndicatorTurn-Request1)

LiExtReq1 (LightExterior-Request1)

TrlrSts1 (TrailerStatus1)

<span id="page-84-0"></span>**4.16 BodySensors**

<span id="page-84-2"></span>**4.16.2 BodySensors decomposition**

EngHoodSts (EngineHood-Status)

TrlrSwt (TrailerSwitch)

SwtIndcr (TurnSignal-LeverSwitch)

SwtLiAut (AutomaticlightSwitch)

<span id="page-84-1"></span>**4.16.1 Introduction**

ronment.

**SW component emitter**

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

**component receiver**

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

ExtrLi (ExteriorLight)

4

SwtLiPosn (PositionlightSwitch)

PrkgLiSwt (Parking-LightSwitch)

SwtFlashBeam (FlashBeam-Switch)

SwtBeamLo (LowBeam-Switch)

SwtBeamHi (HighBeam-Switch)

SwtFogLiFrnt (FrontFoglightSwitch)

SwtFogLiRe (RearFoglightSwitch)

SwtHomeCmngAndHome-Lvng

(ComingHome-LeavingHome-Switch)

SwtForHzrd-Warn (HazardWarningSwitch)

86 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

SwtLi-DaytiRunng (DaytimeRunninglightSwitch)

**Port emitter Interface Port receiver SW**

LiExtReq1 (LightExterior-Request1)

LiExtReq1 (LightExterior-Request1)

LiExtReq1 (LightExterior-Request1)

LiExtReq1 (LightExterior-Request1)

LiExtReq1 (LightExterior-Request1)

LiExtReq1 (LightExterior-Request1)

LiExtReq1 (LightExterior-Request1)

LiExtReq1 (LightExterior-Request1)

LiExtReq1 (LightExterior-Request1)

PrkgLiExtReq1 (ParkingLightExteriorRequest)

**SW component emitter**

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

<span id="page-85-0"></span>**4.17 KeyPad**

SwtLiPosn (PositionlightSwitch)

PrkgLiSwt (Parking-LightSwitch)

SwtFlashBeam (FlashBeam-Switch)

SwtBeamLo (LowBeam-Switch)

SwtBeamHi (HighBeam-Switch)

SwtFogLiFrnt (FrontFoglightSwitch)

SwtFogLiRe (RearFoglightSwitch)

SwtHomeCmngAndHome-Lvng

(ComingHome-LeavingHome-Switch)

SwtForHzrd-Warn (HazardWarningSwitch)

See section [4.5](#page-31-0) Central Locking.

SwtLi-DaytiRunng (DaytimeRunninglightSwitch)

and Comfort Domain AUTOSAR CP R24-11

**Comments/justification**

exterior lights request on

exterior lights request on

exterior lights request on flash

exterior lights request : low

exterior lights request : high

exterior lights request : Front

exterior lights request : Rear

exterior lights request : Day

exterior lights request : Coming home and leaving

exterior lights request :Hazard

position light

parking light

beam

beam

beam

Fog Light

Fog Light

time Light

home light

Warning light

<span id="page-86-0"></span>**5 Additional Information (Optional)**

appropriate, recommendations may be provided.

sub-titles needed.

should be standardized.

them.

This chapter shall contain information that doesn't fit into the previous chapters. Proper

This design standard is the AUTOSAR-architecture for Body domain functionalities. It provides a decomposition into SW-Cs and a list of standardized interfaces related to

Each decomposition is limited in granularity to sensor components, adapter components, the core functionality and actuator components. The intent is for the decomposition to get not to atomic SW-Cs but to "purchasable" SW-Cs. These SW-Cs will be obtained as a unit so that all the internal (and hence not AUTOSAR standardized) interfaces are controlled by a single vendor, even if there are SW-Cs within the bought unit that reside on different ECUs. All interfaces between SW-Cs from different vendors

In addition, all ports are described, showing their AUTOSAR data qualities. Invalidation (where needed) is defined as in-band invalidation. Init values are specified where appropriate e.g. "off", "idle", "undefined", "unknown" ... Where standardization is in-

87 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort

<span id="page-87-0"></span>**6 Related Documentation**

<span id="page-87-2"></span>[1] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-87-1"></span>**6.1 Input documents & related standards and norms**

88 of 88 Document ID 268: AUTOSAR\_CP\_EXP\_AIBodyAndComfort