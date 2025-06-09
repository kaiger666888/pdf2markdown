1 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**Document Title** Safety Use Case Example

**Document Change History**

No content changes

Final to published

Editorial changes

Editorial changes

Editorial changes

Initial Release

Changed Document Status from

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 641

2 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

3 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

1 Introduction [......................................................................................................](#page-5-0) 6 2 Item Description [...............................................................................................](#page-6-0) 7 2.1 [Functional Behavior......................................................................................](#page-6-1) 7 2.2 Preliminary Architecture [...............................................................................](#page-7-0) 8 2.3 [Assumptions and Limitations of Exemplary Safety Analysis.......................](#page-9-0) 10 3 Safety Concept on Vehicle Level [...................................................................](#page-11-0) 12 3.1 [Outcome of Hazard Analysis and Risk Assessment...................................](#page-11-1) 12 3.2 [Relevant Failure Modes..............................................................................](#page-11-2) 12 3.3 Functional Safety Concept [.........................................................................](#page-12-0) 13

3.3.1 [FunSafReq01-01:..............................................................................](#page-12-1) 13 3.3.2 [FunSafReq01-02:..............................................................................](#page-12-2) 13 3.3.3 [FunSafReq01-03:..............................................................................](#page-12-3) 13

3.4.1 [Warning and Degradation Concept](#page-13-0) ................................................... 14 3.4.2 [Technical Safety Requirements \(on Vehicle Level\)...........................](#page-13-1) 14 *3.4.3* [Allocation of \(Functional\) System Safety Requirements....................](#page-15-0) 16

4.6.1 Reading Light Switch State [...............................................................](#page-22-1) 23 4.6.2 [Reading Ignition Key State \(via Body Controller\)](#page-22-2) .............................. 23 4.6.3 [Activating Lights \(physical\)................................................................](#page-22-3) 23 4.6.4 Monitoring Lights [...............................................................................](#page-22-4) 23 4.6.5 Providing Driver Feedback [................................................................](#page-22-5) 23 4.6.6 Controlling Lights (logical) [.................................................................](#page-23-0) 24

5.1.1 [Software Components.......................................................................](#page-26-0) 27 5.1.2 [RTE Runtime Environment................................................................](#page-26-1) 27 5.1.3 AUTOSAR BSW View [.......................................................................](#page-27-0) 28 5.1.4 [General Overview of BSW Function..................................................](#page-28-0) 29

5.2.1 [HW Failure Modes.............................................................................](#page-30-1) 31 5.2.2 [SW Failure Modes.............................................................................](#page-30-2) 31

[CAN\\_CL15 to the logical CL15\\_01 message shall be ensured.........](#page-33-0) 34

[application-SWCs properly................................................................](#page-34-0) 35

Level) [................................................................................................](#page-16-0) 17

3.4 [Safety Requirements on Vehicle Level.......................................................](#page-12-4) 13

3.4.4 [Summary of Technical System Safety Requirements \(Vehicle](#page-16-0) 

4 [Technical Safety Concept on FLM-ECU Level...............................................](#page-18-0) 19 4.1 [Assumptions and Limitations on ECU Level...............................................](#page-18-1) 19 4.2 [Safety Goals to be Fulfilled.........................................................................](#page-18-2) 19 4.3 [Relevant System Safety Requirements](#page-18-3) ...................................................... 19 4.4 Overview of Concept on ECU Level [...........................................................](#page-18-4) 19 4.5 Requirements on ECU Level [......................................................................](#page-20-0) 21 4.6 [ECU Functionality.......................................................................................](#page-22-0) 23

5 [SW Architecture and SW Safety Requirements](#page-24-0) ............................................. 25 5.1 Software Architecture [.................................................................................](#page-24-1) 25

5.2 [Failure Modes.............................................................................................](#page-30-0) 31

5.3 [Software Aspects and Potential Failure Modes](#page-32-0) .......................................... 33 5.3.1 [Analysis of ECU02 The correct transformation of CAN BUS](#page-33-0) 

5.3.2 [Analysis of ECU03 The correct routing of the CL15\\_01 message](#page-34-0)  [through the AUTOSAR BSW/RTE shall be ensured. The signal](#page-34-0) 

[CL15\\_01.CL15ON is to be extracted and provided to the](#page-34-0) 

**Table of Contents**

4 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

5.3.3 [Analysis of ECU27 The transmission of CL15\\_01.CL15ON](#page-35-0) 

5.3.4 [Analysis of ECU04 The ECU shall detect any potential](#page-36-0) 

5.3.7 [Analysis of ECU08 The correct transformation of the](#page-39-0) 

[between sender and receiver must be ensured \(ASIL B\).](#page-35-0) ................. 36

[lead to a violation of the safety goal.](#page-36-0) ................................................. 37

[shall be ensured................................................................................](#page-37-0) 38

[input port and pin shall be ensured.](#page-38-0) .................................................. 39

ensured. [............................................................................................](#page-39-0) 40

[AUTOSAR BSW/RTE shall be ensured.](#page-40-0) ........................................... 41

[LB\\_OFF that could lead to a violation of the safety goal.](#page-41-0) .................. 42

[LB\\_OFF and CL15ON status as specified.........................................](#page-42-0) 43

[timing as specified.............................................................................](#page-43-0) 44

[communication faults affecting the signal CL15ON that could](#page-36-0) 

5.3.5 [Analysis of ECU06 The correct reading of the HW\\_LB\\_OFF input](#page-37-0) 

5.3.6 [Analysis of ECU07 The correct configuration of the HW\\_LB\\_OFF](#page-38-0) 

[HW\\_LB\\_OFF input to the logical LB\\_OFF signal shall be](#page-39-0) 

5.3.8 [Analysis of ECU09 The correct routing of LB\\_OFF through the](#page-40-0) 

5.3.10 [Analysis of ECU12 The Application-SWC shall determine the](#page-42-0) 

5.3.9 [Analysis of ECU10 The ECU shall detect potential faults affecting](#page-41-0) 

5.3.11 [Analysis of ECU13 The Application-SWC shall evaluate the light](#page-43-0)  [request conditions based on LB\\_OFF and CL15ON and their](#page-43-0) 

5.3.12 [Analysis of ECU14 The Application-SWC shall set or reset the](#page-44-0)  [light on command \(Lights\\_ON\) based on the LB\\_OFF and](#page-44-0)  [CL15ON evaluation results or if any fault is detected -](#page-44-0) set the [light on command, if a communication fault of CL15\\_01 message](#page-44-0)  is detected continuously for [more than 200ms or set the light on](#page-44-0)  [command, if a fault on LB\\_OFF is detected continuously for more](#page-44-0)  [than 200ms........................................................................................](#page-44-0) 45

5.3.13 [Analysis of ECU15 The Application-SWC shall activate both](#page-45-0) 

5.3.14 [Analysis of ECU16 The correct powering of the bulbs according](#page-46-0)  [to the Lightsreqest and the specification are to be signaled via](#page-46-0) 

5.3.16 [Analysis of ECU17 The correct routing of the set\\_pwm request to](#page-48-0) 

5.3.17 [Analysis of ECU20 When the bulbs are powered, the Application-](#page-49-0)

5.3.18 [Analysis of ECU30 When the bulbs are powered, the Actuator-](#page-50-0)[SWC shall read and provide the status of the bulbs](#page-50-0) 

5.3.19 [Analysis of ECU21 Detected faults shall be signaled via CAN](#page-51-0) 

5.3.20 [Analysis of ECU23 The Actuator-SWC shall initiate a diagnosis](#page-52-0)  [of each element of the bulb health measurement path and](#page-52-0) 

5.3.15 [Analysis of ECU 29 The correct transformation of the logical](#page-47-0) 

[detected continuously for 200ms \(read\\_current\\_L,](#page-45-0) 

[daytime running lights \(DRL\\_ON\) if a failure of both LB bulbs is](#page-45-0) 

read\_current\_R). [...............................................................................](#page-45-0) 46

set\_pwm command. [..........................................................................](#page-46-0) 47

[PWM-l-Signal to the SPI BUS message shall be ensured.................](#page-47-0) 48

[the µC SPI output shall be ensured...................................................](#page-48-0) 49

[SWC shall evaluate the status of the bulbs.](#page-49-0) ...................................... 50

[\(read\\_current\\_L, read\\_current\\_R\).....................................................](#page-50-0) 51

[BUS LBFailure...................................................................................](#page-51-0) 52

evaluate the results. [..........................................................................](#page-52-0) 53

5 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

5.3.21 [Analysis of ECU24 The correct routing of bulb health](#page-53-0) 

[measurement values read\\_current\\_L, read\\_current\\_R through](#page-53-0) 

5.3.22 [Analysis of ECU25 The ADC-HW shall convert the measured](#page-54-0) 

 Conclusion [.....................................................................................................](#page-56-0) 57 6.1 [Potential Safety Improvement for Future AUTOSAR Releases..................](#page-56-1) 57 [Abbreviation/Glossary....................................................................................](#page-58-0) 59 [References.....................................................................................................](#page-59-0) 60 Figures and Tables [........................................................................................](#page-60-0) 61

5.3.23 [Analysis of ECU26 The correct data exchange \(timing and](#page-55-0) 

[the AUTOSAR BSW/RTE shall be ensured.......................................](#page-53-0) 54

[current to read\\_current\\_L, read\\_current\\_R](#page-54-0) ....................................... 55

[content\) between the SW-components shall be ensured.](#page-55-0) ................. 56

6 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

This document shows major analysis steps of an exemplary system using AUTOSAR from a functional safety point of view. The example used within the following document bases upon the AUTOSAR guided tour example Front Light Management. Additional constraints were added whenever needed for analysis or concept

1. Build up a relevant use case in an AUTOSAR environment for a functional

2. Provide an example to discuss and verify safety related concepts within

3. Identify improvement potential with respect to functional safety aspects in the

4. Propose improvements or additional concepts in AUTOSAR, required for

5. Create input for the concept: "Safety Related Extension for Methodology and

6. Provide a guideline for safety analyses on top of the AUTOSAR methodology.

The example is prepared in context of the ISO 26262 requirements, but is focused on the AUTOSAR relevant parts. Although it could be seen as a basic guideline for safety analysis on top of AUTOSAR methodology, it just touches the main topics roughly. Further details (e.g. a detailed list of software safety requirements or examples for safety analysis measures) could be added in a next development step.

*Note: Implementation constraints do not necessarily match with an existing* 

current AUTOSAR specifications and methodology.

<span id="page-5-0"></span>**1 Introduction**

The present report intends to

safety analysis.

safety architectures.

This example covers aspects like

*implementation.*

The functional safety concept

 The technical safety concept on system level The technical safety concept on ECU level

Safety aspects on AUTOSAR basic software level.

AUTOSAR.

Templates".

discussion.

7 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**AND**

Light switch ON

The general feature of a low beam function is to illuminate the roadway in the dark. In addition the low beam informs other road users about a vehicle approaching.

> **Turn-on Conditions**

**Turn-off Conditions**

**OR** CL15 OFF

Light switch OFF

Activation/Deactivation conditions are summarized in the following table.

Light switch (LS) CL15 ON

The item chosen for this example primarily equals the AUTOSAR guided tour example Front Light Management. Whenever additional definitions were needed,

The current example's scope focuses on a very limited functional part of the front light, namely the low beam feature. All other light functionalities e.g. parking orientation light, fog lights, etc. are excluded. In exception, daytime running lights are named as a possible fallback solution and therefore are integrated in the following figures. However, details of controlling day time running lights are not part of this

All vehicle level parts contributing to a Front Light Management will be considered here as "the system" (see [Figure 1\)](#page-6-2). This includes the Front Light Management ECU as well as relevant sensors, actuators, display and powering parts facilitating the

information supporting clarification of safety related topics was added.

<span id="page-6-0"></span>**2 Item Description**

example.

Front Light Management.

<span id="page-6-2"></span>**Figure 1: Front Light Management and System Overview**

**Function Operating** 

<span id="page-6-3"></span>**Table 1: Operating Elements and Functional Behavior**

**Elements** 

<span id="page-6-1"></span>**2.1 Functional Behavior** 

Low Beam

8 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

The low beam can be turned on by a light switch while clamp 15 (CL15) is activated via Ignition Key. Any malfunction of low beam lights shall be indicated to the driver.

As additional function, the daytime running light is available as part of the Front Light Management system. Furthermore, all relevant normative regulations available for

Based on this nominal function the following functions and associated functional

a. The Front Light Manager shall evaluate the Ignition Key position.

b. Only if the LS switch status changes from OFF to ON the Front Light

c. If the LS switch status changes from ON to OFF the Front Light

a. The Front Light Manager shall activate the low beam light, if the Ignition

b. The Front Light Manager shall deactivate the low beam light if the Ignition Key position is OFF or a switch event (OFF) is detected.

b. The Front Light Manager shall indicate failures of the low beam lights,

a. The Front Light Manager shall activate the daytime running lights in

b. The Front Light Manager shall read the LS switch position

Manager shall create a switch event (ON).

Manager shall create a switch event (OFF).

a. The Front Light Manager shall evaluate the LS switch status.

Key position is ON and a light switch event is detected,

a. The Front Light Manager shall supervise the low beam lights

The following figure shows the assumed system architecture including system

the low beam function are to be applied.

1. detection of low beam light request

2. evaluation of low beam light request

4. monitoring of low beam light function

5. activation of daytime running lights

<span id="page-7-0"></span>**2.2 Preliminary Architecture**

Front Light Management ECU

Headlights, left and right

Ignition Key (via Body Controller)

Daytime Running Lights, left and right

Light Switch (LS)

Power Supply

elements like

HMI

e.g. current failure or bulb failure.

case of a low beam lights failure.

3. control of low beam lights

requirements are derived:

9 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

The technical interfacing of system elements with Front Light Management ECU is

System Element Interface to FLM ECU

HMI CAN interface

A communication focused view of the technical interfacing is shown in [Figure 3.](#page-9-1)

CAN interface

Light switch position (LS) DIO

Head light control left PWM Head light control right PWM Daytime running lights (L&R) PWM Power Supply Analog

Ignition Key position (CL15) (via

<span id="page-8-0"></span>**Figure 2: Preliminary Architecture Front Light Management**

assumed as shown in [Figure 2](#page-8-0) and [Table 2.](#page-8-1)

Body Controller)

<span id="page-8-1"></span>**Table 2: Interfaces of FLM ECU**

10 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-9-1"></span>**Figure 3: Preliminary Architecture Front Light Management (communication focused view)**

<span id="page-9-0"></span>**2.3 Assumptions and Limitations of Exemplary Safety Analysis**

1. Implementation of Front Light Management software on **one ECU**

faults. It is assumed that mechanisms like ECC are available. 5. Hardware means for **memory partitioning** are available (e.g. MPU)

diagnostics of sensors is not in focus.

specific AUTOSAR software safety questions:

1. Assuming that the ECU is working as required:

assumed:

ISO26262.

As starting point for the example the following configuration of the system is

2. Activation of light via switch which provides **one output** that is a digital I/O.

Note: Common types of this kind of light switch provide analogue or up to 4 digital outputs with a logic table to validate the status. The intention of this example is to show the data flow through the software architecture. Hardware

3. **Emergency light** functionality (in case of e.g. µC operation failures) is provided by hardware and not intended to use AUTOSAR software parts. 4. All **memory** (volatile and non-volatile) is **protected** against reversible transient

6. The Front Light Management software is integrated on a system with BSW modules which do not comply with an ASIL rating according to ISO26262. 7. The analysis of failure modes of the microcontroller is performed and safety measures are defined and implemented. This analysis is based on data provided by the supplier e.g. a safety manual and the requirements of

Additionally, subsequent constraints are defined to keep the focus of the example to

a. The ECU is waking up; running and going to sleep correctly (The example does not focus on mode management or state management.). b. The necessary communication network is available, up and running

correctly (The example does not focus on COM management).

2. Failures in the board wiring system, battery or power supply are not considered. Even though the battery is external to the Front Light Management (FLM), its failures will directly affect the FLM and any other vehicle's electronics systems. However, failure in the 12V supply will affect

c. The necessary BSW modules are triggered as required.

many functions in the car (breaks, engine etc.) so we assume a vehicle wide

3. Failure of power supply of low beam lights is not considered. Typically there is

4. A startup test of the bulbs is assumed to be in place. The design and

5. The light switch signal (LS) is already filtered/de-bounced. Furthermore it is assumed that the signal is provided in an adequate quality to match requirements of ISO 26262 (e.g. required failure rate, process requirements for hardware development see ISO 26262, part 5) (to simplify the example).

solution to handle these failures.

a separate power supply for left and right low beam.

implementation of it is not part of the example.

11 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

12 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-11-0"></span>**3 Safety Concept on Vehicle Level**

*development, explicitly.*

output of a hazard and risk assessment:

road and collide with environmental parts.

conditions (night, fog, etc.).

critical situation.

concept advisement.

**Safe State:** Low beam activated

**Fault Tolerance Time:** 500 ms

<span id="page-11-2"></span>**3.2 Relevant Failure Modes**

malfunctions (MF):

**Hazard H1:** *Total loss of low beam (ASIL B)*

**Exceptions and Boundary Conditions to H1:** 

**Safety Goal SG01:** Prevent total loss of low beam

function which is used to turn lights on

MF03: Failure of the activated lights

typically created by the OEM and partially provided to a supplier.

<span id="page-11-1"></span>**3.1 Outcome of Hazard Analysis and Risk Assessment**

The following chapter outlines the safety analysis on vehicle level and its result

*Note: This structure of safety analysis cannot be mapped 1 by 1 to the structure in ISO 26262 [1], since the norm does not include the different possible scopes of* 

For this example, it is supposed the following hazard and attributes were identified as

This hazard potentially could cause the driver to lose control of the vehicle, leave the

The loss of low beam is only to be seen as a risk in case of bad viewing

The loss of low beam on a curvy, unlighted rural road is evaluated as a most

 The loss of only one low beam is not considered to be directly leading to a hazardous situation. However, it is a latent fault and will be included in the

**ASIL:** The ASIL B rating is based on the severity rate the exposure rate and the

(Loss of low beam during night drive with activated lights shall be considered.)

*Note: Additional hazards could be assumed. However, to limit our example it is assumed to be the only relevant hazard. For the following discussion of AUTOSAR* 

The safety goal SG01 can be violated through one or more of the following

 MF01: Failure of the detection of the turn-on/ turn-off conditions of lights MF02: Failure of the evaluation and implementation of the light request

*features it seems not to be helpful to include additional risks at this point in time.*

controllability identified during hazard analysis and risk assessment.

13 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-12-0"></span>**3.3 Functional Safety Concept**

particular vehicle architecture.

<span id="page-12-5"></span>**Figure 4: Functional Safety Architecture**

<span id="page-12-1"></span>**3.3.1 FunSafReq01-01:** 

<span id="page-12-2"></span>**3.3.2 FunSafReq01-02:** 

<span id="page-12-3"></span>**3.3.3 FunSafReq01-03:** 

driver. (ASIL B)

*Note:*

The outcome of the function description, the safety goal as well as the top level safety requirements, is a functional safety architecture that will be mapped to one

FLM shall detect any valid turn on condition of low beam correctly. (ASIL B)

FLM shall verify the validity for any LB lights request received and activate or

Relates to MF02: Switching lights off without receiving a "valid LB lights OFF" request

FLM shall detect failures of the activated low beam and signal malfunctions to the

*Valid LB lights ON request => "CL15 is ON & light switch changes from OFF to ON"*

As part of the vehicle level safety analysis a warning and degradation concept is defined according to the available system architecture. The Technical Safety Requirements on vehicle level are derived from Functional Safety Requirements and assumptions of preliminary architecture (see [2.2\)](#page-7-0) and marked with SysSafReq IDs.

*Valid LB lights OFF request => "light switch changes from ON to OFF"*

Relates to MF01: No LB after a "valid LB lights ON" request.

deactivate the low beam accordingly. (ASIL B)

Relates to MF03: Failure of the activated lights

<span id="page-12-4"></span>**3.4 Safety Requirements on Vehicle Level**

14 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

*Note: The process of generating Technical Safety Requirements is not part of this document and therefore not described in the following. These vehicle level requirements are used for demonstration of the several requirements levels. They* 

For the low beam lights the following 2-step degradation concept shall be

 A warning shall be provided to the driver, indicating partial loss of low beam, while low beam is requested but not successfully activated (fault detected).

Day time running lights shall be activated, whenever low beam is requested

A warning shall be provided to the driver, indicating loss of low beam and

*Note: This kind of usage of day time running light as fallback is just used as an example to demonstrate a degraded function. This solution is probably not* 

*Note: Additional driver assistance functions could be activated in this mode to* 

The following technical safety requirements are derived within this exemplary

The CAN connected Body Controller shall signal Ignition Key clamp 15 status via CAN bus message CL15\_01 (CAN-message: CL15\_01, CAN signal: CL15ON

*Note: CAN message details are defined in CAN DB (frequency, inhibit time, signal* 

The light switch shall signal the state of the switch via digital HW line HW\_LB\_OFF

(Boolean, '1' if clamp 15 is set to on, '0' if clamp 15 is set to off)). (ASIL B)

(0=0V if lights on are requested, 1=5V if lights off are requested). (ASIL B)

activation of daytime running lights, while low beam is requested.

*are neither completely analyzed nor mapped from a real implementation.*

See nominal function within item description (see [2\)](#page-6-0).

<span id="page-13-0"></span>**3.4.1 Warning and Degradation Concept**

Degraded Mode Step 1 - loss of **one** low beam:

Degraded Mode Step 2 - loss of **both** low beams:

*suitable under homologation aspects.*

analysis based on determination in [3.3:](#page-12-0)

*type) as part of the nominal function.* 

**3.4.2.1 SysSafReq01** 

**3.4.2.2 SysSafReq02** 

The second low beam still fulfills its function.

but not successfully activated (fault detected).

*assist the driver, but this is not part of this example.*

<span id="page-13-1"></span>**3.4.2 Technical Safety Requirements (on Vehicle Level)**

implemented:

Normal Mode:

15 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

Failures within the light switch shall lead to the digital HW line HW\_LB\_OFF set to 0.

FLM ECU shall ensure that the limits (like voltage and PWM) to power the LB bulbs are kept, while FLM ECU detects that the condition for powering the bulbs is fulfilled

While CL15ON==1, FLM ECU shall switch the light off only if HW\_LB\_OFF ==1 condition is true continuously for 20ms (CAN message: CL15\_01; CAN signal: CL15ON Boolean, '1' if clamp 15 is set to on, '0' if clamp 15 is set to off). (ASIL B)

*Note: The timing condition to wait for a stable condition for some milliseconds is included to de-bounce the signal value. The particular value of 20ms is taken as* 

FLM ECU shall detect circuit failures (bulbs, fuses, wiring-oc/sc) and signal them via CAN (CAN message: LightStatus\_01, CAN signal: LBFailure (2 bit, 01 in case left LB

FLM ECU shall activate both daytime running lights (DRL) if a failure of both LB bulbs

*Note: The FTT budget is allocated the following way: 200ms failure detection time + conservative 200ms time interval until halogen bulb reaches full intensity (failure* 

FLM ECU shall use independent circuits to power left and right bulbs such that no

HMI shall display bulb outage information according to the signal LBFailure received via CAN (CAN message: LightStatus\_01, CAN signal: LBFailure (2 bit, 01 in case left

*Note: For this measure the FTT is not relevant since it is a measure against latent failures. A relevant time here can be calculated (diagnosis interval). The measure against a double bulb failure (where FTT is relevant) is the activation of the daytime running light. As a measure against latent faults the ASIL is reduced* 

*experts' experience. Another value could be used instead, as well.* 

fails, 10 in case right LB fails, 11 in case both LB fail)). (ASIL B)

**3.4.2.3 SysSafReq03**

**3.4.2.4 SysSafReq04** 

**3.4.2.5 SysSafReq05** 

**3.4.2.6 SysSafReq06** 

**3.4.2.7 SysSafReq07** 

**3.4.2.8 SysSafReq08**

**3.4.2.9 SysSafReq09** 

is detected continuously for 200ms. (ASIL B)

*according to ISO 26262-4:2011(E) 6.4.4.4.*

single fault can cause a total loss of low beam. (ASIL B)

LB fails, 10 in case right LB fails, 11 in case both LB fail)). (ASIL A)

*reaction) + 100ms buffer = 500ms.*

(as defined as part of nominal function). (ASIL B)

(ASIL B)

16 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

The data transmission via CAN between sender and receiver must be ensured for CAN message: CL15\_01 CAN signal: CL15ON Boolean, ('1' if clamp 15 is set to on,

*Note: For this measure all relevant failure modes known for data exchange (see* 

The data transmission via CAN between sender and receiver must be ensured for CAN message: LightStatus\_01, CAN signal: LBFailure (2 bit, 01 in case left LB fails,

*Comment: For this measure all relevant failure modes known for data exchange (see* 

FLM ECU shall activate low beam lights if a communication fault regarding message

*Note: The FTT budget is allocated the following way: 200ms failure detection time + conservative 200ms time interval until halogen bulb reaches full intensity (failure* 

activate both daytime running lights (DRL) if a communication fault regarding

In the next step all system safety requirements need to be allocated to an

message LightStatus\_01 is detected continuously for 200ms and

provide a text message to the driver like 'Light system defect'.

<span id="page-15-0"></span>*3.4.3* **Allocation of (Functional) System Safety Requirements**

**3.4.2.10 SysSafReq10** 

**3.4.2.11 SysSafReq11** 

**3.4.2.12 SysSafReq12** 

**3.4.2.13 SysSafReq13** 

FLM ECU shall

'0' if clamp 15 is set to off). (ASIL B)

*ISO 26262-6) should be considered.*

*reaction) + 100ms buffer = 500ms.*

CL15\_01 is detected continuously for 200ms.

architectural system element (see [Figure 5\)](#page-16-1).

*ISO26262 part 6) should be considered.*

10 in case right LB fails, 11 in case both LB fail). (ASIL A)

17 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

line HW\_LB\_OFF set to 0. FunSafReq01-02 ASIL B Light

<span id="page-16-1"></span>**Figure 5: Allocation of Functional Blocks to Preliminary Architecture**

**ID System Safety Requirement Supports** 

The Body Control Unit shall signal clamp 15 status via CAN bus message CL15\_01 (CAN-message: CL15\_01, CAN-Signal: CL15ON (Boolean, '1' if clamp 15 is set to

*Note: CAN message details are defined in CAN DB (frequency, inhibit time, signal type) as part of the* 

The light switch shall signal the state of the switch via digital HW line HW\_LB\_OFF (0=0V if lights on are

Failures within the light switch shall lead to the digital HW

FLM ECU shall ensure that the limits (voltage, PWM ) to power the LB bulbs are kept, while FLM ECU detects that condition for powering the bulbs is fulfilled (as defined as

While CL15ON==1 FLM ECU shall switch the light off only if HW\_LB\_OFF ==1 condition is true continuously for 20ms (CAN-message: CL15\_01 CAN-Signal: CL15ON Boolean, '1' if clamp 15 is set to on '0' if clamp

*Note: The timing condition to wait for a stable condition for some milliseconds is included to de-bounce the signal value. The particular value of 20ms is taken as experts' experience. Another value could be used instead, as* 

requested, 1=5V if lights off are requested).

on, '0' if clamp 15 is set to off)).

*nominal function.*

part of nominal function).

15 is set to off).

*well.*

summarized in **[Table 3](#page-17-0)**.

SysSaf Req01

SysSaf Req02

SysSaf Req03

SysSaf Req04

SysSaf Req05

<span id="page-16-0"></span>**3.4.4 Summary of Technical System Safety Requirements (Vehicle Level)**

The overall mapping of System Safety Requirements to Functional Safety Requirements (vehicle level) as well as the allocation to system elements is

> **Functional Safety Req.**

**ASIL Item**

Switch

Switch

FunSafReq01-01 ASIL B BC-ECU

FunSafReq01-01 ASIL B Light

FunSafReq01-02 ASIL B FLM ECU

FunSafReq01-02 ASIL B FLM ECU

**IDs**

FunSafReq01-03 ASIL A FLM ECU

FunSafReq01-03 ASIL B FLM ECU

FunSafReq01-02 ASIL B FLM ECU

FunSafReq01-03 ASIL A HMI

FLM ECU BC-ECU

FLM ECU

FLM ECU

FunSafReq01-02 ASIL B

FunSafReq01-02 ASIL B FLM ECU

FunSafReq01-03 ASIL A HMI

FunSafReq01-03 ASIL A HMI

**ASIL Item**

**Functional Safety Req.** 

**IDs**

18 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**ID System Safety Requirement Supports** 

FLM ECU shall detect circuit failures (bulbs, fuses, wiring-oc/sc) and signal them via CAN (CAN-message: LightStatus\_01, CAN-Signal: LBFailure (2 bit, 01 in case left LB fails, 10 in case right LB fails, 11 in case both LB

FLM ECU shall activate both daytime running lights (DRL) if a failure of both LB bulbs is detected

*Note: The FTT budget is allocated the following way: 200ms failure detection time + conservative 200ms time interval until halogen bulb reaches full intensity (failure* 

FLM ECU shall use independent circuits to power left and right bulbs such that no single fault can cause a total

HMI shall display bulb outage information according to the signal LBFailure received via CAN (CAN-message: LightStatus\_01, CAN-Signal: LBFailure (2 bit, 01 in case left LB fails, 10 in case right LB fails, 11 in case both LB

*Note: For this measure the FTT is not relevant since it is a measure against latent failures. A relevant time here can be calculated (diagnosis interval). The measure against a double bulb failure (where FTT is relevant) is the activation of the daytime running light. As a measure against latent faults the ASIL is reduced according to ISO* 

The data transmission of CL15\_01.CL15ON between

*Comment: For this measure all relevant failure modes known for data exchange (see ISO 26262-6) should be* 

FLM ECU shall activate low beam lights if a communication fault regarding message CL15\_01 is

*Note: The FTT budget is allocated the following way: 200ms failure detection time + conservative 200ms time interval until halogen bulb reaches full intensity (failure* 

The data transmission of LightStatus\_01.LBFailure

*Comment: For this measure all relevant failure modes known for data exchange (see ISO 26262-6) should be* 

 activate both daytime running lights (DRL) if a communication fault regarding message LightStatus\_01 is detected continuously for

provide a text message to the driver like 'Light

<span id="page-17-0"></span>**Table 3: Summary of Technical System Safety Requirements**

between sender and receiver must be ensured.

SysSaf Req06

SysSaf Req07

SysSaf Req08

SysSaf Req09

SysSaf Req10

SysSaf Req12

SysSaf Req11

SysSaf Req13

fail.

continuously for 200ms.

loss of low beam.

*26262-4:2011(E) 6.4.4.4.*

*considered*.

*considered.*

FLM ECU shall

sender and receiver must be ensured.

detected continuously for 200ms.

*reaction) + 100ms buffer = 500ms.*

200ms and

system defect'.

fail)).

*reaction) + 100ms buffer = 500ms.*

19 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

This block diagram shows the elements on ECU level involved in fulfilling the safety goal including the ASIL allocation to input, processing, output, and warning elements.

<span id="page-18-0"></span>**4 Technical Safety Concept on FLM-ECU Level**

The safety concept on FLM-ECU level bases on the following assumptions: 1. According to AUTOSAR methodology, BSW is running cyclically.

<span id="page-18-1"></span>**4.1 Assumptions and Limitations on ECU Level**

RAM of the I/O hardware abstraction (HWA). 3. Incoming CAN messages generate an interrupt.

mode management or state management).

perform any scaling (transformation of data).

lights but on a separately dedicated SPI.

<span id="page-18-3"></span>**4.3 Relevant System Safety Requirements**

<span id="page-18-4"></span>**4.4 Overview of Concept on ECU Level**

The relevant system safety requirements are listed in [3.4.4.](#page-16-0)

6. The necessary BSW modules are triggered as required.

(no focus here on COM management).

created by a supplier.

*vice versa.*

<span id="page-18-2"></span>**4.2 Safety Goals to be Fulfilled**

The relevant safety goals are defined in [3.1.](#page-11-1)

The following chapter outlines the safety analysis on ECU level and its result typically

2. HW signals are read cyclically and are available as client/server signals in

4. The ECU is waking up, running and going to sleep correctly (no focus here on

5. The necessary communication network is available, up and running correctly,

7. RTE is used as medium for transmission of data and messages and does not

8. Daytime running lights are technically in the same way connected like head

*Note: In this case a cross-wiring could help for diagnostics of broken wiring harness, if left headlight cable controls right side daytime running light and* 

20 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

The functionality "Headlight" (ASIL B) is decomposed into two separate headlights

The assumption in the current example is: "a loss of set\_pwm does not directly lead to "*Total loss of low beam (H1)"* Therefore the common SPI "bus" for controlling the

"Set\_pwm" is used to create a rectangular pulse wave whose pulse width is modulated to control headlights via smart high side driver (see [Figure 6](#page-19-0) rightmost

1. Startup self-diagnosis detects faults of the SPI connection with sufficient coverage with feedback to the driver (during stand still, before any hazardous

2. The "read back" path read\_current\_R and read\_current\_L provides feedback

3. If the "read back" path shows a difference to the activation path request, an appropriate, safe reaction (in this case Day Time Running Lights set to ON if LS ON was detected), has to be implemented, independent of the set\_pwm

5. Furthermore, the LB activation path controls the activation, and the feedback path (ASIL B) informs before any dangerous (darkness) situation about the success. A single corrupted set\_pwm message (each LB gets a separate

whether a light request was transferred successfully or not.

4. So, the "activation path SPI" can be implemented as QM path.

request) would affect only one of both head lights

(2x ASIL A(B)) to provide redundancy as shown in [Figure 6.](#page-19-0)

<span id="page-19-0"></span>**Figure 6: Block Diagram on ECU Level**

headlights is QM rated.

driving situation).

command.

side)

Rationale:

21 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-20-0"></span>**4.5 Requirements on ECU Level**

**ECU Safety Requirement ID**

The following list summarizes safety requirements on ECU level. Based on these software requirements additional requirements on basic software modules have to be

The granularity of the derived SW requirements will stay very limited to keep the example understandable. Safety related software components shall be developed

> Reading HW + SW driver

Diagnostics HW

Reading HW

SW

SW

**Domain ASIL ECU** 

Reading HW QM(B) Reading Ign.-

Reading SW QM(B) Reading Ign.-

Reading SW QM(B) Reading Light

- SW QM(B) Reading Light

Reading SW QM(B) Reading Light

Processing SW B Reading Light

Processing SW B Controlling

Processing SW B Controlling

Diagnostics SW B(B) Controlling

**Functionality**

Reading *ECU* B SysSafReq05

Key State

Key State

Reading *ECU* B SysSafReq05

Request

Request

Request

Lights

Processing B SysSafReq04

Request

Lights

Lights

QM(B) I/O Filtering (Not part of example, see assumptions)

QM(B) Reading Ign.- Key State

B(B) Controlling Lights

**Related AUTOSAR Component**

CAN-Transceiver/- Controller

CAN-Transceiver/- Controller

RTE, Application-SWC, Com Stack (Can Driver, CaniF, Com, PduR) RTE

COM Stack (Can Driver, CaniF, Com, PduR) RTE

I/O Stack (Dio & Port)

I/O Stack (Dio & Port)

I/O Stack (I/O HW abstraction)

I/O Stack (I/O HW abstraction), RTE

Application-SWC SysSafReq05

Application-SWC SysSafReq04

Application-SWC SysSafReq05,

Application-SWC, RTE, Sensor-SWC, I/O Stack (I/O HW abstraction)

**System Safety Requirement**

SysSafReq05

SysSafReq05

SysSafReq05

SysSafReq05

SysSafReq05

SysSafReq05

SysSafReq05

SysSafReq05

SysSafReq05 SysSafReq06

SysSafReq04

SysSafReq05

SysSafReq12

derived. This step is not provided in detail within this document.

according to the highest ASIL rating of assigned requirements.

**Block**

**ECU Safety Requirement Functional** 

*The CAN message CAN BUS CAN\_CL15*

CAN\_CL15 to the logical CL15\_01 message

through the AUTOSAR BSW/RTE shall be ensured. The signal CL15\_01.CL15ON is to be extracted and provided to the Application-

communication faults affecting the signal CL15ON that could lead to a violation of the

*The ECU shall determine the status of the light switch input HW\_LB\_OFF correctly.* 

HW\_LB\_OFF input to the logical LB\_OFF

LB\_OFF that could lead to a violation of the

*The Application SWCs shall evaluate the light request and initiate the powering of* 

request conditions based on LB\_OFF and CL15ON and their timing as specified.

> set or reset the light on command (Lights\_ON) based on the LB\_OFF and CL15ON evaluation results or

> set the light on command, if a communication fault of CL15\_01 message is detected continuously for more than

> set the light on command, if a fault on LB\_OFF is detected continuously for more than

*shall be received correctly.*

ECU01 The correct reading of the (physical) CAN BUS CAN\_CL15 shall be ensured.

ECU02 The correct transformation of CAN BUS

ECU03 The correct routing of the CL15\_01 message

ECU04 The ECU shall detect any potential

ECU06 The correct reading of the HW\_LB\_OFF input shall be ensured.

ECU07 The correct configuration of the HW\_LB\_OFF input port and pin shall be ensured.

ECU08 The correct transformation of the

ECU09 The correct routing of LB\_OFF through the AUTOSAR BSW/RTE shall be ensured.

ECU10 The ECU shall detect potential faults affecting

*the bulbs as specified.*

ECU12 The Application-SWC shall determine the LB\_OFF and CL15ON status as specified.

ECU13 The Application-SWC shall evaluate the light

if any fault is detected

200ms or

200ms.

signal shall be ensured.

safety goal.

ECU14 The Application-SWC shall

shall be ensured.

SWCs properly.

safety goal.

Application-SWC SysSafReq07,

Application-SWC SysSafReq06

Actuator-SWC SysSafReq04

- SysSafReq04

- SysSafReq08

Application-SWC SysSafReq06

- SysSafReq08

ADC driver SysSafReq06

Application-SWC SysSafReq10

Application-SWC SysSafReq11

Application-SWC SysSafReq04

Application-SWC, RTE, Com Stack

I/O HW abstraction, SPI driver

I/O Stack (I/O HW abstraction), driver, RTE

Application-SWC

Lights Application-SWC SysSafReq06

Actuator-SWC, RTE, I/O HW abstraction, SPI driver

**System Safety Requirement**

SysSafReq12

SysSafReq04

SysSafReq06

SysSafReq06

SysSafReq06

**Related AUTOSAR Component**

22 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

Monitoring SW A(B)

**ECU Safety Requirement ID**

**ECU Safety Requirement Functional** 

ECU15 The Application-SWC shall activate both

ECU30 When the bulbs are powered, the Actuator-

ECU16 The correct powering of the bulbs according to

ECU17 The correct routing of the set\_pwm request to the µC SPI output shall be ensured.

ECU18 The correct routing of the µC set\_pwm request

ECU19 The ECU shall provide 2 independent HW

ECU20 When the bulbs are powered, the Application-

ECU21 Detected faults shall be signaled via CAN BUS LBFailure.

ECU22 The ECU shall provide 2 independent

ECU23 The ECU shall detect faults of the bulb health

ECU25 The ADC shall convert the measured current to read\_current\_L, read\_current\_R

ECU26 The correct data exchange (timing and

ECU27 The transmission of CL15\_01.CL15ON

ECU28 The transmission of LightStatus\_01.LBFailure

ECU29 The correct transformation of the logical

ECU30 When the bulbs are powered, the Actuator-

<span id="page-21-0"></span>**Table 4: Requirements on ECU Level**

tolerant time (FTT).

ECU24 The correct routing of bulb health

*communication*

be ensured.

ensured.

ensured.

be ensured.

read\_current\_R).

read\_current\_R).

*ensured.*

*failure.*

the bulbs.

daytime running lights (DRL\_ON) if a failure of both LB bulbs is detected continuously for 200ms (read\_current\_L, read\_current\_R)

SWC shall read back current and provide the status of the bulbs (read\_current\_L,

*The correct powering of the bulbs according to the specification shall be* 

the light request and the specification are to be signaled via set\_pwm command.

to the high side drivers and the correct transformation of the set\_pwm request to the physical outputs PWM\_headlight left, PWM\_headlight right shall be ensured.

paths for powering the bulbs, one for the left bulb (PWM\_headlight left), and one for the right bulb (PWM\_headlight right).

*The ECU shall supervise the status of the bulbs and inform the driver in case of a* 

SWC shall evaluate the status of the bulbs (read\_current\_L, read\_current\_R).

channels for measuring the current HW\_current left, HW\_current right of each of

measurement path (µC HW, ECU HW, vehicle wiring harness) in correspondence of the fault

*SWCs internal above RTE and* 

content) between the SW-components shall

between sender and receiver must be

between sender and receiver must be

PWM-l-signal to the SPI BUS message shall

SWC shall read back current and provide the status of the bulbs (read\_current\_L,

measurement values read\_current\_L, read\_current\_R through the AUTOSAR BSW/RTE shall be ensured.

**Block**

**Domain ASIL ECU** 

A(B)

Processing SW B Controlling

Controlling SW QM(B) Activating

Controlling SW QM(B) Activating

Controlling HW QM(B) Activating

A(B)

A(B)

A(B)

Monitoring SW QM(B) Monitoring

Processing SW B Controlling

Reading SW B Reading Ign.-

Controlling SW QM(B) Activating

SW A Providing

A(B)

A(B) A(B)

SW A Providing

Monitoring SW A(B)

Controlling HW A(B)

Monitoring B

Monitoring SW A(B)

Monitoring HW A(B)

SW

SW

Controlling Driver Feedback

Diagnostics HW

Monitoring HW

Controlling Driver Feedback

**Functionality**

Lights

Monitoring Lights

Controlling B SysSafReq04

Lights

Lights

Lights

Activating Lights

Monitoring Lights

Driver Feedback

Lights

Lights

Key State

Driver Feedback

Lights

Monitoring

Monitoring Lights

B Monitoring Lights

Monitoring Lights

23 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

The following chapter is structured according to the functional blocks (see [Figure 5\)](#page-16-1), e.g. Reading Light Request, Reading Ignition Key State, etc. It describes signal interfacing at the boundary of the ECU, outlining how the input signals are transformed from the physical hardware input to the logical software input and from

Involved SW modules: DIO Driver/Handler, RTE, SwitchEvent (Sensor-SWC).

Involved SW modules: CAN driver and interface, PDU Router, AUTOSAR COM,

Involved SW modules: HeadLight (Actuator-SWC control path), RTE, SPI-

Involved SW modules: HeadLight (Actuator-SWC read back path), RTE, ADC-

*Note: This ASIL is allocated to the signal content only and not to the whole CAN bus or bus* 

Involved SW modules: CAN driver and interface, PDU Router, AUTOSAR COM,

<span id="page-22-0"></span>**4.6 ECU Functionality**

the logical software output to the hardware output.

(On HW level, it is currently realized as single digital input.)

<span id="page-22-2"></span>**4.6.2 Reading Ignition Key State (via Body Controller)**

Physical outputs: PWM\_headlight left, PWM\_headlight right (QM)

Physical inputs: HW\_current left, HW\_current right (ASIL A(B)).

(The high side drivers create the PWM signal according to the SPI request.)

<span id="page-22-1"></span>**4.6.1 Reading Light Switch State**

Physical input: CAN BUS CAN\_CL15 Logical input: CL15\_01 (ASIL B)

RTE, Light Request (Application SWC).

<span id="page-22-3"></span>**4.6.3 Activating Lights (physical)**

**4.6.3.2 Daytime Running Lights**

<span id="page-22-5"></span>**4.6.5 Providing Driver Feedback**

Physical output: CAN bus (ASIL A)

Logical output: LBFailure

RTE, FLM (Application-SWC).

Physical outputs: Daytime running lights Logical outputs: Not part of the example

Involved SW modules: Not part of the example

Logical inputs: Read\_current\_L, read\_current\_R

**4.6.3.1 Low Beam Lights**

Logical outputs: Set\_pwm

<span id="page-22-4"></span>**4.6.4 Monitoring Lights**

Driver/Handler

Driver/Handler.

*interface.* 

Physical input: HW\_LB\_OFF

Logical input: LB\_OFF

24 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-23-0"></span>**4.6.6 Controlling Lights (logical)**

[4.6.5.](#page-22-5)

Physical input: none Physical output: none

The logical part of controlling lights is covered by SW only. For details see SW architecture in [Figure 8.](#page-25-0) Logical input is provided according to the overview in [4.6.1](#page-22-1) -

Involved SW modules: Switch-Event (Sensor-SWC), LightRequest (Application-

SWC), FLM (Application-SWC), Headlight (Actuator-SW-C) RTE

25 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

The following picture shows the example of related software components integrated

<span id="page-24-0"></span>**5 SW Architecture and SW Safety Requirements**

and timing behavior, documented within a communication diagram [\(Figure 9\)](#page-25-1).

reference will be provided.

<span id="page-24-2"></span>**Figure 7: Block Diagram on SW Architecture Level**

into a standard AUTOSAR architecture (see [2]).

<span id="page-24-1"></span>**5.1 Software Architecture**

Two objectives shall be supported within this chapter: First it shall provide an overview of the abstract software system, including its main software components (SWCs) and the involved AUTOSAR BSW modules in a hierarchical structure [\(Figure](#page-24-2)  [7,](#page-24-2) [Figure 8\)](#page-25-0). This will include static aspects such as interfaces and data paths of all main software components as well as dynamic aspects such as process sequences

Second, it will support the identification of the potential failure modes for each defined safety requirement on ECU level and how they can be detected by adequate safety measures. Finally, in case of already existing safety measures in AUTOSAR a

26 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

FLM shall be integrated in an existing ECU with AUTOSAR SW architecture, using

<span id="page-25-0"></span>**Figure 8: SW Components and Involved AUTOSAR BSW Modules**

an AUTOSAR BSW-Stack.

It shall consist of 4 SW components: Sensor SWC (SwitchEvent) Application SWC (LightRequest)

 Application SWC (FLM) Actuator SWC (Headlight)

<span id="page-25-1"></span>**Figure 9: SWC Communication-Diagram via RTE**

27 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

e. ensures limitation of bulb control (voltage, PWM) *(Set Bulb Values)*

The RTE is the realization of the interface of the AUTOSAR Virtual Function Bus (VFB). The RTE provides the infrastructure services that enable communication between AUTOSAR software-components as well as acting as the means by which AUTOSAR software-components access basic software modules including the OS

<span id="page-26-0"></span>**5.1.1 Software Components**

a. Sensor SWC:

*HW\_LB\_OFF\_State)*

a. Application SWC

*3. FLM (Front Light Manager)* a. Application SWC

a. Actuator SWC

*Values)*

and communication service.

<span id="page-26-1"></span>**5.1.2 RTE Runtime Environment**

c. controls the front lights

*1. SwitchEvent*

*2. LightRequest*

*4. Headlight*

The following software components are defined to provide the headlight function

c. check\_switch(): read HW\_LB\_OFF *(Read HW\_LB\_OFF)*

d. stores state of HW\_LB\_OFF *(HW\_LB\_OFF\_State)*

*Status HW\_LB\_OFF; HW\_LB\_OFF\_State)*

read "Light Request" data *(Get Light Request)*

sent to "Headlight"*( LB Activation/Deactivation Request)*

of the bulbs on request *(Status & Availability of the bulbs)*

g. is responsible for entries in DEM *([LB Fault] Send new DEM Entry)*

*CL15\_01; CAN\_Signal CL15\_01)* 

table to "FLM" *(LR Data)*

*& Availability of the bulbs)*

*Failure Message to HMI)*

b. event triggered, on request of LightRequest *(Check Status HW\_LB\_OFF;* 

b. LightRequest: checks status of HW\_LB\_OFF (check\_switch) *(Check* 

c. reads relevant CAN signals of message CL15\_01 *(Read CAN\_Signal* 

d. sends on demand a light request according to the nominal function

b. monitors the status and availability of the bulbs (read-back path) *(Status* 

c. cyclic request for getting light request information from "LightRequest",

d. sends a signal to HMI (Head Unit) in case of failure of bulbs *([LB Fault]* 

e. when the conditions are fulfilled, low beam bulb activation request is

f. sends daytime running light activation request to "Headlight" in case both low beam bulbs are defect *([LB Fault] Daytime Running Light Activation)*

b. is able to provide the current light status(from 4.d.) and the availability

d. checks the read-back path cyclically (physical details of the lamps are available) only if FLM already requested headlight activation *([LB Activation Request] Request Control Values; ([LB Activation Request] Read Control* 

28 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

The following basic software modules were identified as relevant with respect to the

The following picture and description is focused on communication and signal flow

<span id="page-27-0"></span>**5.1.3 AUTOSAR BSW View**

from and to related software components.

<span id="page-27-1"></span>**Figure 10: Communication Channels via AUTOSAR BSW Modules**

**5.1.3.1 Basic Software Components**

architecture and function of the example:

 COM Manager AUTOSAR COM CAN State Manager

 PDU Router CAN Interface CAN Driver

 CAN Transceiver Driver SPI Driver /Handler

 ADC-Driver /Handler ECU State Manager

 BSW Manager AUTOSAR OS

DIO and Port Driver /Handler

29 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-28-0"></span>**5.1.4 General Overview of BSW Function**

not software components or runnable entities.

communication modes of CAN Network.

Networks to the Communication Manager (ComM) module.

upper communication modules of the AUTOSAR COM stack.

**5.1.4.1 COM Manager**

**5.1.4.2 AUTOSAR COM** 

**5.1.4.3 CAN State Manager**

for RTE etc.)

signals.

CAN Networks.

and FrNm).

**5.1.4.4 PDU Router**

routing on-the-fly.

**5.1.4.5 CAN Interface**

information please use the AUTOSAR specification.

provided as a rough overview within the following subchapters.

The main functionality of AUTOSAR BSW modules which is used in this example is

The ComM module controls basic software modules relating to communication and

The ComM module collects the bus communication access requests from communication requestors and coordinates the bus communication access requests.

The ComM module uses the API of the CAN State Manager module to request

Monitors the received signals (signals timeout) filter mechanisms for incoming

The CAN State Manager module uses the API of the CAN Interface module to control the operating modes of the CAN Controllers and CAN Transceivers assigned to the

The CAN State Manager module notifies the current communication mode of its CAN

The PDU Router module provides services for routing of I-PDUs using the following module types: Communication interface modules (e.g. Com, LinIf, CanIf, CanNm, FrIf

 Provides routing of PDUs between different abstract communication controllers and upper layers; Scale of the PDU Router is ECU specific (down to no size if e.g. only one communication controller exists); Provides transport protocol

The CAN Interface module is located between CAN Driver and upper communication service layer. It represents the interface to the services of the CAN Driver and the

The ComM module receives any communication request from SW-C

AUTOSAR COM is located between RTE and PDU-Router. It provides different features that affect the communication (e.g. packing/unpacking PDUs, data interface

Comment: BSW function is not described in detail and not complete. For further

30 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

Its responsibility is to arbitrate mode requests from application layer SW-Cs or other BSW modules based on simple rules, and perform actions based on the arbitration

The CAN Driver performs the hardware access and offers a hardware independent API to the upper layers. The only upper layer with access to CAN Driver is the CAN

It abstracts from the ECU layout by using APIs of MCAL layer to access the CAN

The SPI Handler/Driver provides services for reading from and writing to devices

It provides access to SPI communication to several users (e.g. EEPROM,

It also provides the required mechanism to configure the on chip SPI peripheral.

The DIO Driver provides services for reading and writing to/from (DIO Channels

The DIO Driver works on pins and ports which are configured by the PORT driver for

For this reason, there is no configuration and initialization of this port structure in the

The ECU Manager module is a basic software module that manages common

Initializes and de-initializes the OS, the SchM and the BswM as well as some

Provides measurement values (current reading) to the SW.

aspects of ECU states. Specifically, the ECU Manager module:

Configures the ECU for SLEEP and SHUTDOWN when requested.

Calls the functions of the CAN Interface module for notifying events.

The CAN Transceiver driver abstracts the CAN Transceiver hardware. It offers a hardware independent interface to the higher layers.

Controls the behavior and state of the CAN Controllers.

**5.1.4.6 CAN Driver**

Initiates transmissions.

**5.1.4.7 CAN Transceiver Driver**

Transceiver hardware.

connected via SPI busses.

this purpose.

**5.1.4.10 ADC Driver**

**5.1.4.11 ECU State Manager**

**5.1.4.12 BSW Manager**

result.

basic software driver modules.

Coordinates multi cores of an ECU.

Manages all wakeup events on the ECU.

DIO Driver.

**5.1.4.8 SPI Driver / SPI Handler**

Watchdog, I/O ASICs).

**5.1.4.9 DIO and Port Driver / Handler**

(Pins), DIO Ports, DIO Channel Groups).

Interface.

31 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

Organizes mode handling and mode related interaction of SW-Cs and the BSW

a. random hardware failures that can occur unpredictably during the lifetime of a

b. systematic failures which are related in a deterministic way to a certain cause, that can only be eliminated by a change of the design or of the manufacturing process, operational procedures, documentation or other relevant factors.

*Note: The focus in this chapter will be on systematic software failures because of the* 

HW failure modes are not part of SW safety analysis. Therefore they are not further

For reference of software failure modes see ISO 26262-6:2011(E) Annex D [1]. To handle the results and reduce duplicate entries in the analysis results, the failure modes are clustered into 4 categories – "data integrity, initialization & configuration

data", "data exchange", "timing & control flow", "data processing" (see [Table 5\)](#page-31-0).

Controls protection features (timing protection/memory protection).

ISO 26262 [1] distinguishes between two different causes for failures:

hardware element and that follow a probability distribution, and

modules.

**5.1.4.13 Autosar OS**

<span id="page-30-0"></span>**5.2 Failure Modes**

*general scope of AUTOSAR.*

<span id="page-30-1"></span>**5.2.1 HW Failure Modes**

<span id="page-30-2"></span>**5.2.2 SW Failure Modes**

detailed here in this AUTOSAR context.

For details see ISO 26262-5:2011(E) ANNEX B and D [1].

Monitors changes of the ECU state machine.

 Manages the scheduling of tasks and events. Manages the data flow between different tasks. Provides features for monitoring and error handling.

**Potential Cause(s) of Failure**

**Data Exchange**

x

x

**Timing**

**Flow**

**Data Processing**

**& Control** 

**Data Integrity**

**Initialization &** 

**Configuration** 

**Data**

**Memory**

x x

32 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**Data Integrity - Initialization & Configuration Data** also covers specific

configuration data that is not applied at all or misapplied to e.g. a peripheral.

Data Integrity summarizes all failure modes related to corrupted **memory** or

**Data Integrity - Memory** covers all failure modes considering corruption of software data at one particular memory address (register, global or static variables, and

**Generic Failure Modes**

Corruption of memory content

*data can be already corrupted*

Corruption of transmitted data

early or late, incorrect frequency

<span id="page-31-0"></span>**Table 5: Overview of Failure Mode Clustering**

**initialization and configuration data**.

**5.2.2.1 Data Integrity**

program code).

Aspect "DataIntegrity: *simple memory corruption*

Aspect "Init&ConfigData" *already applied initialization can be corrupted on e.g. the peripheral or the configuration "source"* 

Memory partitioning fault x Memory access fault x

*not data in RAM but "transmitted data" disturbed on the wire or* 

Execution timing incorrect, executes too slow or too fast or too

*while transmission between SW elements (via RTE)*

Incorrect addressing of transmitted data x Blocking access to a communication channel x

Delay of transmitted data x Inconsistency of transmitted data x Incorrect transmitted data value (above or below range) x Incorrect sequence of transmitted data x Insertion of transmitted data x Masquerade of transmitted data x Missing transmitted data / Loss of transmitted data x Repetition of transmitted data x

Erroneous data processing (SW logic failure) x Incomplete execution due to unexpected termination x

No execution x Non-terminating calculation x

33 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

Data Exchange covers all failure modes considering data transmission between

*Note: The initial physical (CAN/FlexRay) Bus based meaning is extended onto the VFB of AUTOSAR. Therefore, it covers in this view also intra-ECU communication,* 

Timing and Control Flow cover all failure modes considering execution timing and

Data Processing covers all failure modes considering logical software failures like

Currently no pure software safety requirements are derived from ECU-level safety

The following failure mode assignment is based on the clustering described in [5.2.2.](#page-30-2) For all listed ECU level requirements potential failure modes are identified and some related, often implemented safety measures are shown. This overview shall illustrate the relation of failure modes and safety measures as well as usage of safety measures in a safety concept. Furthermore a mapping to specified AUTOSAR safety measures is included. For details how to use these AUTOSAR mechanisms see [3]. Those points with no mapping to existing AUTOSAR mechanisms or with identified limitations could be used to identify topics for further possible improvement of

*Note: If the following tables include a n/a entry this means that the selected aspect is* 

*Note: The following analysis result is structured according to the related input signal. Therefore, the IDs of linked ECU level requirements are not following a strict order.*

Here only software safety mechanisms for certain failure modes are described.

sender and receiver (Intra-ECU: SWC, BSW, CDD (Inter-ECU: SWC))

**5.2.2.2 Data Exchange**

*meaning SW-C to SW-C messages via RTE.*

e.g. wrong implementation of any algorithms, filters etc.

<span id="page-32-0"></span>**5.3 Software Aspects and Potential Failure Modes**

**5.2.2.3 Timing & Control Flow**

requirements within this document.

AUTOSAR specification (see 6).

*not relevant in regard to the analyzed requirement.*

**5.2.2.4 Data Processing**

sequence order.

> **AUTOSAR Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

WdgM

34 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct transformation of CAN BUS CAN\_CL15 to the logical** 

**Failure Mode Example Safety Measures**

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

internal watchdog a) direct reset b) "top level interrupt" which cannot be blocked by "locked interrupts" (machine dependent) external watchdog direct reset

1. ECC(random HW faults, no protection against SW failures)

> modification of the source data or even of

protection mechanisms (MPU, MMU, register protection): protection against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

2. CRC (detect

the applied configuration in the Peripheral) 3. Duplication of the source configuration data(compare it before it will be applied) 4. HW-supported

<span id="page-33-0"></span>**5.3.1 Analysis of ECU02**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Data Integrity**

**M**

o

**emory**

**Initialization &**

x

o

x

<span id="page-33-1"></span>**Table 6: Analysis of ECU02** 

o

**Configuration Data**

**CL15\_01 message shall be ensured.**

**Rational/**

Wrong/missing initialization or unwanted re-configuration

of HW will lead to unpredictable CAN HW

Interrupt mode:

preemption etc.

unexpected long/often locked interrupts or wrong interrupt prioritization can lead to "ignored" CAN "data available" triggers Polling mode:

The poll frequency/timing can be affected by wrong OS scheduling/task prioritization configuration, unexpected

behavior

> **AUTOSAR Mechanisms**

E2E

WdgM CRC lib

CRC via COM stack (only if BSW is developed for same

E2E protection via

Data repetition via COM stack (only if BSW is developed for same ASIL)

ASIL),

E2E lib,

WdgM OS-Timing protection (Weakness1: a "trusted" BSW can overrun/disable such mechanisms by accident Weakness2: OStiming protection potentially not fully sufficient from ISO 26262 [1] perspective)

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary)

35 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct routing of the CL15\_01 message through the AUTOSAR BSW/RTE shall be ensured. The signal CL15\_01.CL15ON is to be** 

> **possible Safety Measures**

1. ECC(random HW faults, no SW feature) 2. MPU, MMU (protect against unwanted

3. E2E protection(detect modification of data) Note: routing here up to the SW-C would mean to apply E2E protection wrapper not COM callouts (if BSW has lower ASIL than required for the protected data)

1. WdgM (maybe to check whether initialization took place only once)

> configuration source data to check their integrity (not enforced by AUTOSAR, feedback mechanism

2. CRC inside

missing) 3. ECC(random HW faults, no protection against SW failures)

1. Checksum for the Message/Signal (as part of the data but not the CAN CRC), 2. Message repetition, 3. Message counter, 4. E2E protection

1. WdgM (WdgTrigger interfaces weak, every code part in BSW can re-trigger unintended 2. OS-Timing protection (ComStack integrated "data deadline monitoring" with limitation) 3. Proprietary OS "safety" extensions that grant freedom from interference also on

BSW.

writing)

**extracted and provided to the application-SWCs properly.**

**Rational/**

other and

stack.

COM

**Failure Mode Example**

Several COM stack & RTE modules interfere with each

Wrong/missing initialization or unwanted re-configuration of CanDrv, CanIf, PduR,

Corruption of the message

Wrong/missing scheduling of CanDrv, PduR, Com, RTE

could take place.

filter/translate/modify common data. This implies storing the data (registers, stack etc.) which makes them (illegally) accessible also from outside the COM

<span id="page-34-0"></span>**5.3.2 Analysis of ECU03**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Data Integrity**

**M**

x

x

x

x

**emory**

**Initialization &**

**Configuration Data**

> **AUTOSAR Mechanisms**

> > **AUTOSAR Mechanisms**

CRC via COM stack (only if BSW is developed for same

E2E protection via

Data repetition via COM stack (only if BSW is developed for same ASIL)

ASIL),

E2E lib,

36 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

<span id="page-35-1"></span>**Table 7: Analysis of ECU03**

**Potential Cause(s) of Failure**

**Data Exchange**

x

o

<span id="page-35-2"></span>**Table 8: Analysis of ECU27**

o

**Timing &** 

**Control Flow**

**Data Integrity**

**M**

o

**emory**

**Initialization &**

o

**Configuration Data**

<span id="page-35-0"></span>**5.3.3 Analysis of ECU27**

**Control Flow**

**Data Processing** 

x

**Data Integrity**

**Memory**

**Initialization &**

**Configuration Data**

**Rational/**

fail

**must be ensured (ASIL B).**

**Data Processing** 

**Rational/**

**Failure Mode Example**

Extraction of the signal from the bit stream in BSW can

RTE data conversion/ filtering is not used here **possible Safety Measures**

Faults can be detected by

E2E protection

**The transmission of CL15\_01.CL15ON between sender and receiver** 

**Failure Mode Example Safety Measures**

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

1. Checksum for the Message/Signal (as part of the data but not the CAN CRC), 2. Message repetition, 3. Message counter, 4. E2E protection

> **AUTOSAR Mechanisms**

WdgM OS-Timing protection (Weakness1: a "trusted" BSW can overrun/disable such mechanisms by accident Weakness2: OStiming protection potentially not fully sufficient from ISO 26262 [1] perspective)

**The ECU shall detect any potential communication faults affecting the** 

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger

unintended) OS-Timing protection Weakness: "trusted" SW can overrun/disable such mechanisms by accident. Proprietary OS "safety" extensions that grant freedom from interference

also on BSW.

Review, tests n/a

**signal CL15ON that could lead to a violation of the safety goal.**

**Failure Mode Example Safety Measures**

37 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-36-0"></span>**5.3.4 Analysis of ECU04**

**Rational/**

The diagnostics can be "not executed" or executed with the

For example the diagnostic function implementation could fail(not catch the faults)

wrong timing

**Potential Cause(s) of Failure**

**Data Exchange**

o

**Timing &** 

x

<span id="page-36-1"></span>**Table 9: Analysis of ECU04**

x

**Control Flow**

**Data Processing** 

**Data Integrity**

**M**

o

**emory**

**Initialization &**

o

**Configuration Data**

> **AUTOSAR Mechanisms**

No special AUTOSAR mechanism needed only "basics of MCAL"

No special AUTOSAR mechanism needed only "basics of MCAL"

n/a

38 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct reading of the HW\_LB\_OFF input shall be ensured.**

**Failure Mode Example safety measures**

Multiple reading on SW-C level to discover "latent disturbance" (e.g. stack

Reading the signal through ADC and DIO and compare

"Write protection" against unwanted "PinSet" or "pinReconfigre"(direction in<->out, Pull-up/down…) is not provided by AUTOSAR "detection" can be done proprietary e.g. by CRC of the config register.

Pin can be configured in Interrupt Mode (if supported by the µC) so the user will be notified on each change. Background "poll state changes just to check whether interrupts are "lost" Pin reading can be used in polling mode=> Supervision of the timing/read frequency needs to be done by **WdgM** 

issues)

the results

n/a n/a n/a

n/a n/a n/a

**or OS SC3**

consistent

DIO

ReadChannel( ) + ReadGroup( ) and compare the appropriate Pin status to ensure correct reading in

features(supervise the "reader SW-C" synch between update rate and reading frequency)

Proprietary implementations in DIO, and the upper layers (correct hand shake) can ensure that the data processing of each module and the RAM content itself is

<span id="page-37-0"></span>**5.3.5 Analysis of ECU06**

**Rational/**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Data Integrity**

**M**

x

o

o

x

x

<span id="page-37-1"></span>**Table 10: Analysis of ECU06**

**emory**

**Initialization &**

**Configuration Data**

> **AUTOSAR Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

39 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct configuration of the HW\_LB\_OFF input port and pin shall** 

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

1. ECC(random HW faults, no protection against SW failures)

> modification of the source data or even of

protection mechanisms (MPU, MMU, register protection): protection against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

2. CRC (detect

the applied configuration in the peripheral) 3. Duplication of the source configuration data(compare it before it will be applied) 4. HW-supported

**Failure Mode Example Safety Measures**

Wrong/missing initialization or unwanted re-configuration of HW will lead to unpredictable HW PIN/PORT behavior

<span id="page-38-0"></span>**5.3.6 Analysis of ECU07**

**be ensured.**

**Rational/**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

x

o

o

<span id="page-38-1"></span>**Table 11: Analysis of ECU07**

o

**Data Integrity**

**Memory Initialization &**

o

> **AUTOSAR Mechanisms**

E2E

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary)

40 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct transformation of the HW\_LB\_OFF input to the logical** 

**Failure Mode Example Safety Measures**

The pre-condition for a correct transformation (well working HW) is a correct initialization and configuration of the HW

n/a n/a n/a

6.

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

1. ECC(random HW faults, no protection against SW failures)

> modification of the source data or even of

protection mechanisms (MPU, MMU, register protection): protection against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

2. CRC (detect

the applied configuration in the peripheral) 3. Duplication of the source configuration data(compare it before it will be applied) 4. HW-supported

<span id="page-39-0"></span>**5.3.7 Analysis of ECU08**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Data Integrity**

**M**

o

**emory**

**Initialization &**

x

o

o

<span id="page-39-1"></span>**Table 12: Analysis of ECU08**

o

**Configuration Data**

**LB\_OFF signal shall be ensured.**

**Rational/**

> **AUTOSAR Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary)

41 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct routing of LB\_OFF through the AUTOSAR BSW/RTE shall** 

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

ECC(random HW faults) MPU(protect against unwanted writing

**Failure Mode Example Safety Measures**

<span id="page-40-0"></span>**5.3.8 Analysis of ECU09**

**be ensured.**

**Rational/**

other and

Several I/O stack & RTE modules interfere with each

filter/translate/modify common data. This implies storing the data (registers, stack etc.)which makes them (illegally)accessible also from outside the I/O stack.

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

**Data Integrity**

**Memory Initialization &**

x

o

o

o

<span id="page-40-1"></span>**Table 13: Analysis of ECU09**

o

> **AUTOSAR Mechanisms**

WdgM OS-Timing protection (Weakness1: a "trusted" BSW can overrun/disable such mechanisms by accident Weakness2: OStiming protection potentially not fully sufficient from ISO 26262 [1] perspective)

**The ECU shall detect potential faults affecting LB\_OFF that could lead** 

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

1. WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended) 2. OS-Timing protection with limitation 3. Proprietary OS "safety" extensions that grant freedom from interference also on

BSW.

Review, tests n/a

**Failure Mode Example Safety Measures**

42 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-41-0"></span>**5.3.9 Analysis of ECU10**

**Potential Cause(s) of Failure**

**Data Exchange**

o

**Timing &** 

x

<span id="page-41-1"></span>**Table 14: Analysis of ECU10**

x

**Control Flow**

**Data Processing** 

**Configuration Data**

o

**Data Integrity**

**Memory Initialization &**

o

**to a violation of the safety goal.**

**Rational/**

The diagnostics can be "not executed" or executed with the

For example the diagnostic function implementation could fail (not catch the faults)

wrong timing

> **AUTOSAR Mechanisms**

[ECU26](#page-55-1)

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended), OS\_Timing protection Weakness: a "trusted" BSW can overrun/disable such mechanisms by accident

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended)

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

**The Application-SWC shall determine the LB\_OFF and CL15ON status** 

1. ECC(random HW faults), 2. CRC checks, data duplication, Plausibility

Details see [ECU26](#page-55-1) Details see

Watchdog, HW-timer based

mechanisms.

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

n/a n/a n/a

**Failure Mode Example Safety Measures**

43 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-42-0"></span>**5.3.10 Analysis of ECU12**

**as specified.**

**Rational/**

affected

[ECU26](#page-55-1)

Data Integrity in BSW is ensured by the previous requirements and

mechanisms, Data Integrity of SW-C private data can still be

Correct vertical data exchange is ensured by previous requirements and mechanisms (CL15ON comes in vertical from BSW), horizontal (RTE) can be affected details see

Timing protection mechanisms that rely on proper interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do that)

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

**Data Integrity**

**Memory Initialization &**

x

o

x

x

<span id="page-42-1"></span>**Table 15: Analysis of ECU12**

x

> **AUTOSAR Mechanisms**

[ECU26](#page-55-1)

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigge unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/disable such mechanisms by accident

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended)

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

44 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The Application-SWC shall evaluate the light request conditions based** 

1. ECC(random HW faults), 2. CRC checks, data duplication, plausibility

details see [ECU26](#page-55-1) details see

Watchdog, HW-timer based

mechanisms.

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. Counter/Key based controlFlow monitoring

checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

n/a n/a n/a

**on LB\_OFF and CL15ON and their timing as specified.**

**Failure Mode Example Safety Measures**

**Rational/**

affected

Data Integrity in BSW is ensured by the previous requirements and

mechanisms, Data Integrity of SW-C private data can still be

Horizontal data exchange (RTE) can be affected details see [ECU26](#page-55-1)

Timing protection mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do that)

<span id="page-43-0"></span>**5.3.11 Analysis of ECU13**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

**Data Integrity**

**Memory Initialization &**

x

o

x

x

<span id="page-43-1"></span>**Table 16: Analysis of ECU13**

x

> **AUTOSAR Mechanisms**

[ECU26](#page-55-1)

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/disable such mechanisms by accident

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended)

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

45 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The Application-SWC shall set or reset the light on command** 

**Failure Mode Example Safety Measures**

1. ECC(random HW faults), 2. CRC checks, data duplication, plausibility

Details see [ECU26](#page-55-1) Details see

Watchdog, HW-timer based

mechanisms.

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

n/a n/a n/a

**(Lights\_ON) based on the LB\_OFF and CL15ON evaluation results or if any fault is detected - set the light on command, if a communication fault of CL15\_01 message is detected continuously for more than 200ms or set the light on command, if a fault on LB\_OFF is detected** 

<span id="page-44-0"></span>**5.3.12 Analysis of ECU14**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

**Data Integrity**

**Memory Initialization &**

x

o

x

x

<span id="page-44-1"></span>**Table 17: Analysis of ECU14**

x

**continuously for more than 200ms.**

**Rational/**

affected

Data integrity in BSW is ensured by the previous requirements and

mechanisms, data integrity of SW-C private data can still be

Horizontal data exchange (RTE) can be affected details see [ECU26](#page-55-1)

Timing protection mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do that)

> **AUTOSAR Mechanisms**

[ECU26](#page-55-1)

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection - Weakness: a "trusted" BSW can overrun/disable such mechanisms by accident

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended)

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection

46 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The Application-SWC shall activate both daytime running lights (DRL\_ON) if a failure of both LB bulbs is detected continuously for** 

**Failure Mode Example Safety Measures**

1. ECC(random HW faults), 2. CRC checks, data duplication, plausibility

Details see [ECU26](#page-55-1) Details see

Watchdog, HW-timer based

mechanisms.

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

n/a n/a n/a

**200ms (read\_current\_L, read\_current\_R).**

Data integrity in BSW is ensured by the previous requirements and

mechanisms, data integrity of SW-C private data can still be

Horizontal data exchange (RTE) can be affected details see [ECU26](#page-55-1)

Timing protection mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do that), The SW-C can rely on a frequent and guarantied "Runnable call/execution" => counts the timing then derived

The SW-C internal realization can contain systematic faults

**Rational/**

affected

from it

x

<span id="page-45-0"></span>**5.3.13 Analysis of ECU15**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

**Data Integrity**

**Memory Initialization &**

x

o

x

x

<span id="page-45-1"></span>**Table 18: Analysis of ECU15**

> **AUTOSAR Mechanisms**

CRC-Lib

WdgM

47 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct powering of the bulbs according to the Lightsreqest and** 

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

cmd API

CRC check of the Configuration parameter

Watchdog to ensure at least a " netime" execution of the

**the specification are to be signaled via set\_pwm command.**

**Failure Mode Example Safety Measures**

**Rational/**

<span id="page-46-0"></span>**5.3.14 Analysis of ECU16**

**Potential Cause(s) of Failure**

**Data Exchange**

o

**Timing &** 

x

<span id="page-46-1"></span>**Table 19: Analysis of ECU16**

**Control Flow**

**Data Processing** 

o

**Configuration Data**

x

**Data Integrity**

**Memory Initialization &**

o

> **AUTOSAR Mechanisms**

E2E

WdgM

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

48 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct transformation of the logical PWM-l-Signal to the SPI BUS** 

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

Internal watchdog a) direct reset b) "top level interrupt" which cannot be blocked by "locked interrupts" (machine dependent)

> External watchdog direct reset

1. ECC(random HW faults, no protection against SW failures)

> modification of the source data or even of

protection mechanisms (MPU, MMU, register protection): protection against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

2. CRC (detect

the applied configuration in the Peripheral) 3. Duplication of the source configuration data(compare it before it will be applied) 4. HW-supported

**Failure Mode Example Safety Measures**

Wrong/missing initialization or unwanted re-configuration of HW will lead to unpredictable

SPI HW behavior

Interrupt mode:

triggers

Polling mode:

preemption etc.

unexpected long/often locked interrupts or wrong interrupt prioritization can lead to "ignored" SPI "data available"

The poll frequency/timing can be affected by wrong OS scheduling/task prioritization configuration, unexpected

<span id="page-47-0"></span>**5.3.15 Analysis of ECU 29**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Data Integrity**

**M**

o

**emory**

**Initialization &**

x

o

x

<span id="page-47-1"></span>**Table 20: Analysis of ECU29**

o

**Configuration Data**

**message shall be ensured.**

**Rational/**

> **AUTOSAR Mechanisms**

n/a

WdgM CRC lib

specify WdgM usage inside BSW, each watch point would have to be added project specifically; this is the opposite of a re-usable generic BSW. Therefore an "activity/update" counter mechanism potentially has to be part of the transmitted content

49 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct routing of the set\_pwm request to the µC SPI output shall** 

Read the SPI output back in

1. WdgM (maybe to check whether initialization took place only once)

> configuration source data to check their integrity(not enforced by AUTOSAR, feedback mechanism

HW protection of the µC no specific AUTOSAR feature available because MPU usage in BSW not specified

Watchdog AUTOSAR doesn't

n/a

"LoopBack mode" Mirror The SPI Output Define a protocol that requires an answer from the receiver (received "Bit" and "answer the cmd")

2. CRC inside

missing) 3. ECC(random HW faults, no protection against SW failures)

n/a n/a n/a

**Failure Mode Example Safety Measures**

The CDD and SpiDrv modules interfere with each other and filter/translate/modify common data. This implies storing the data (registers, stack etc.)which makes them (illegally)accessible also from outside the direct data flow

Wrong/missing initialization or unwanted re-configuration of

Wrong/missing scheduling of

A Pin usually used as CS Pin can by modified by accident as part of an illegal DIO "request" or even more worse by direct access to the Port/Pin

<span id="page-48-0"></span>**5.3.16 Analysis of ECU17**

**be ensured.**

**Rational/**

SpiDrv

SpiDrv

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

**Data Integrity**

**Memory Initialization &**

x

x

o

x

<span id="page-48-1"></span>**Table 21: Analysis of ECU17**

x

> **AUTOSAR Mechanisms**

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

Details see 5.2.26 Analysis of [ECU26](#page-55-1)

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/disable such mechanisms by accident

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended)

50 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**When the bulbs are powered, the Application-SWC shall evaluate the** 

1. ECC(random HW faults), 2. CRC checks, data duplication, plausibility

Details see 5.2.26 Analysis

Watchdog, HW-timer based

checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different

n/a n/a n/a

of [ECU26](#page-55-1)

mechanisms.

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

**Failure Mode Example Safety Measures**

<span id="page-49-0"></span>**5.3.17 Analysis of ECU20**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Data Integrity**

**Me**

x

o

x

x

<span id="page-49-1"></span>**Table 22: Analysis of ECU20**

**mory**

**Initialization &**

**Configuration Data**

**status of the bulbs.**

**Rational/**

affected

from it

x

Data Integrity in BSW is ensured by the previous requirements and

mechanisms, data integrity of SW-C private data can still be

Horizontal data exchange (RTE) can be affected details see [ECU26](#page-55-1)

Timing protection mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do that), The SW-C can rely on a frequent and guarantied "Runnable call/execution" => counts the timing then derived

The SW-C internal realization can contain systematic faults

> **AUTOSAR Mechanisms**

[ECU26](#page-55-1)

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/disable such mechanisms by accident

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended)

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

51 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**When the bulbs are powered, the Actuator-SWC shall read and provide** 

1. ECC(random HW faults), 2. CRC checks, data duplication, plausibility

Details [ECU26](#page-55-1) Details see

checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

n/a n/a n/a

Watchdog, HW-timer based mechanisms.

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

**the status of the bulbs (read\_current\_L, read\_current\_R).**

**Failure Mode Example Safety Measures**

**Rational/**

affected

from it

x

Data integrity in BSW is ensured by the previous requirements and

mechanisms, data integrity of SW-C private data can still be

Horizontal data exchange (RTE) can be affected. Details see [ECU26](#page-55-1)

Timing protection mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do that), The SW-C can rely on a frequent and guarantied "Runnable call/execution" => counts the timing then derived

The SW-C internal realization can contain systematic faults

<span id="page-50-0"></span>**5.3.18 Analysis of ECU30**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

**Data Integrity**

**Memory Initialization &**

x

o

x

x

<span id="page-50-1"></span>**Table 23: Analysis of ECU20a**

> **AUTOSAR Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

CRC via COM stack (only if BSW is developed for same

E2E protection via

Data repetition via COM stack (only if BSW is developed for same ASIL)

ASIL),

E2E lib,

52 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

n/a n/a n/a

n/a n/a n/a

<span id="page-51-0"></span>**5.3.19 Analysis of ECU21**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

x

x

o

<span id="page-51-1"></span>**Table 24: Analysis of ECU21**

o

**Data Integrity**

**Memory Initialization &**

o

**Detected faults shall be signaled via CAN BUS LBFailure.**

**Failure Mode Example Safety Measures**

Wrong/missing initialization or unwanted re-configuration of HW will lead to unpredictable

Corruption of the message

could take place.

CAN HW behavior

n/a n/a n/a

1. ECC(random HW faults, no protection against SW failures)

> modification of the source data or even of

protection mechanisms (MPU, MMU, register protection): protection against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

2. CRC (detect

the applied configuration in the peripheral) 3. Duplication of the source configuration data(compare it before it will be applied) 4. HW-supported

1. Checksum for the message/signal (as part of the data but not the CAN CRC), 2. Message repetition, 3. Message counter, 4. E2E protection

**Rational/**

> **AUTOSAR Mechanisms**

[ECU26](#page-55-1)

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/disable such mechanisms by accident

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended)

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

53 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The Actuator-SWC shall initiate a diagnosis of each element of the bulb** 

1. ECC(random HW faults), 2. CRC checks, data duplication, plausibility

details see [ECU26](#page-55-1) details see

Watchdog, HW-timer based

mechanisms.

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

n/a n/a n/a

**health measurement path and evaluate the results.**

**Failure Mode Example Safety Measures**

**Rational/**

affected

from it

x

Data integrity in BSW is ensured by the previous requirements and

mechanisms, data integrity of SW-C private data can still be

Horizontal data exchange (RTE) can be affected details see [ECU26](#page-55-1)

Timing protection mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do that), The SW-C can rely on a frequent and guarantied "Runnable call/execution" => counts the timing then derived

The SW-C internal realization can contain systematic faults

<span id="page-52-0"></span>**5.3.20 Analysis of ECU23**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

**Data Integrity**

**Memory Initialization &**

x

o

x

x

> **AUTOSAR Mechanisms**

MPU(protect against unwanted writing, NOT SPECIFIED by AUTOSAR on BSW)

**The correct routing of bulb health measurement values read\_current\_L,** 

ECC(random HW faults) MPU(protect against unwanted writing),

eadout=>routing=> comparison against expected value

into ADC =>

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

n/a n/a n/a

Data duplication in/on MCAL routing through two different channels (BSW and CDD) and result comparison on receiver side, data injection

**read\_current\_R through the AUTOSAR BSW/RTE shall be ensured.**

**Failure Mode Example Safety Measures**

54 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-53-1"></span>**Table 25: Analysis of ECU23**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

**Data Integrity**

**Memory Initialization &**

x

o

o

o

<span id="page-53-2"></span>**Table 26: Analysis of ECU24**

o

<span id="page-53-0"></span>**5.3.21 Analysis of ECU24**

**Rational/**

Several I/O stack modules & RTE interfere with each other and filter/translate/modify common data. This implies storing the data (registers, stack etc.) which makes them (illegally) accessible also from outside the I/O stack.

> **AUTOSAR Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

specified for BSW modules)

HWTestManager (currently not released yet) could control the activity, MCAL "HWselfTest" Interfaces (currently not specified) could support the activity Implementation currently only via ComplexDeviceDriv er and ECU HW\_abstraction SW-C, controlled through Actuator-SW-C via AUTOSAR interfaces

55 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The ADC-HW shall convert the measured current to read\_current\_L,** 

**Failure Mode Example Safety Measures**

Wrong/missing initialization or unwanted re-configuration of HW will lead to unpredictable

Only relevant if the peripheral is actively triggered by SW

If e.g. an ADC is not working well it will not report a valid bulb health state.

ADC HW behavior

n/a n/a n/a

n/a n/a n/a

results

diagnosis

1. ECC(random HW faults, no protection against SW failures)

> modification of the source data or even of

protection mechanisms (MPU, MMU, register protection…): protection against reinitialization 5. WdgM (maybe to check whether initialization took place only once)

Use two independent ADCs and compare the results, do ADC self-diagnosis by sampling known data and compare against expected

trigger built in ADC HW self-

Timing supervision WdgM (currently not

2. CRC (detect

the applied configuration in the peripheral) 3. Duplication of the source configuration data(compare it before it will be applied) 4. HW-supported

<span id="page-54-0"></span>**5.3.22 Analysis of ECU25**

**Potential Cause(s) of Failure**

**Data Exchange**

**Timing &** 

**Control Flow**

**Data Processing** 

**Configuration Data**

x

o

x

<span id="page-54-1"></span>**Table 27: Analysis of ECU25**

x

**Data Integrity**

**Memory Initialization &**

o

**read\_current\_R**

**Rational/**

> **AUTOSAR Mechanisms**

E2E protection via

E2E lib

56 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

**The correct data exchange (timing and content) between the SW-**

**Failure Mode Example Safety Measures**

n/a n/a n/a

n/a n/a n/a

MPU,

n/a n/a n/a

n/a n/a n/a

E2E protection, MessageCounter,

safe path through RTE

<span id="page-55-0"></span>**5.3.23 Analysis of ECU26**

**Potential Cause(s) of Failure**

**Data Exchange**

x

**Timing &** 

o

<span id="page-55-2"></span>**Table 28: Analysis of ECU26**

**Control Flow**

**Data Processing** 

<span id="page-55-1"></span>o

**Data Integrity**

**M**

o

**emory**

**Initialization &**

o

**Configuration Data**

**components shall be ensured.**

**Rational/**

57 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

Currently, no AUTOSAR requirements exist which demand to use timing supervision or control flow monitoring points in BSW components. The usage of WdgM in BSW

The compliance with ISO 26262 [1] requirements within an AUTOSAR context requires the fulfillment of freedom from interference (FFI) in case of mixed ASILs for

countermeasures for all FFI objects (timing and execution; memory; exchange of

Within the example one of the aspects was to show by what means the existing

analysis of required safety measures and already existing safety measures by

improvement within the current AUTOSAR release were identified.

In chapter "*SW aspects and potential failure modes*" of this document, an exemplary

AUTOSAR was shown. However, based on this example, several points for potential

<span id="page-56-1"></span>**6.1 Potential Safety Improvement for Future AUTOSAR Releases**

The following aspects are worth to be considered in following AUTOSAR Releases.

The API should be extended in a generic way to support µC/peripheral specific HW

The specification shall be extended by a check of the applied configuration (already assigned to the HW peripheral) against reference configuration data (e.g. from NVM).

The current BSW specification does not define detailed measures how to utilize an

Potential risk: A fault in BSW can trigger unwanted Wdg activities and therefore the WdgM would be no longer independent. It is then not usable anymore as measure to

Be implemented in a way that guarantees FFI. (e. g. allows usage of an MPU in

The BSW Distribution in Safety Systems (see [4] chapter 3 "BSW Distribution in Safety Systems) provides a kind of work-around but no generic "built-in" solution. A consequently applicable concept for partitioning in all levels of granularity is

Be developed accordingly to the highest required ASIL of the Appl. SW or

Diagnostics for HW configuration, e.g. read back of configuration registers, are currently not supported by the MCAL, but are needed for technical safety measures.

Therefore, safety measures have to be identified to provide appropriate

application SWCs as well as AUTOSAR RTE and BSWs.

AUTOSAR releases can support the requirements for FFI.

information) according to ISO 26262-6 [1].

They are highlighted within the next subsection.

self-diagnosis (SW or HW driven)

**MPU usage in BSW** 

guarantee FFI.

BSW).

MPU already on BSW level.

An unrestricted BSW must either

required, (horizontal, vertical or both).

**Timing supervision of BSW** 

<span id="page-56-0"></span>**6 Conclusion**

**MCAL**

58 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

modules is not specified by the AUTOSAR specification. It is not forbidden but also not mandatory, so "out of the box" generic BSW stacks cannot be configured to use such a feature. Applying the WdgM for that purpose means a modification of BSW in

Call by reference APIs (COMStack) require access to the source/target data location

Principle API design weakness requires project specific consideration, and therefore

In principle it is required to support the proposed mechanisms mentioned in ISO 26262-6:2011(E) Annex D "Freedom from interference between software elements"

[1] considering mixed criticality parts in AUTOSAR SW-Cs, RTE and BSW.

each single application. Re-usable SW should provide this out of the box and

even though e.g. sender/receiver are ASIL-X and COM is QM.

configurable to specific conditions

potentially proprietary extensions.

**API definition rules**

Integrity Level

Components

lights

Short circuit

Manufacturer

The Function High Beam

59 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-58-0"></span>**7 Abbreviation/Glossary**

High Beam German

**Abbreviation Translation (German) Explanation/Comment** ADC Analog-Digital Converter

CAN Controller Area Network DRL German "Tagfahrlicht" Daytime Running Light DIO Digital Input/Output ECU Electronic Control Unit FLM Front Light Management

FSC Functional Safety Concept FTT German "Fehlertoleranzzeit" Fault Tolerance Time Head Light German "Scheinwerfer" The physical part of head

ASIL Automotive Safety

BCU Body Control Unit BSW Basic Software

FS Functional Safety

"Aufblendlicht/Fernlicht"

HW Hardware

LS Light Switch oc/sc Open circuit/

HWA Hardware Abstraction

OEM Original Equipment

OS Operating System QM Quality Management RTE Runtime Environment SPI Serial Peripheral Interface SWC Software Component VFB Virtual Function Bus

LB German "Abblendlicht" The Function Low Beam

60 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

<span id="page-59-0"></span>**8 References**

[2] Layered Software Architecture

[4] Guide to BSW Distribution

[1] ISO26262 International Standard, First edition 2011-11-15

[3] Overview of Functional Safety Measures in AUTOSAR

61 of 61 Document ID 641: AUTOSAR\_EXP\_SafetyUseCase - AUTOSAR Confidential -

[Figure 1: Front Light Management and System Overview..........................................](#page-6-2) 7 [Figure 2: Preliminary Architecture Front Light Management.......................................](#page-8-0) 9

[Figure 4: Functional Safety Architecture...................................................................](#page-12-5) 13 [Figure 5: Allocation of Functional Blocks to Preliminary Architecture](#page-16-1) ....................... 17 Figure 6: Block Diagram on ECU Level [....................................................................](#page-19-0) 20 [Figure 7: Block Diagram on SW Architecture Level..................................................](#page-24-2) 25 [Figure 8: SW Components and Involved AUTOSAR BSW Modules](#page-25-0) ........................ 26 [Figure 9: SWC Communication-Diagram via RTE....................................................](#page-25-1) 26 [Figure 10: Communication Channels via AUTOSAR BSW Modules](#page-27-1) ........................ 28

[Table 1: Operating Elements and Functional Behavior](#page-6-3) .............................................. 7 Table 2: Interfaces of FLM ECU [.................................................................................](#page-8-1) 9 [Table 3: Summary of Technical System Safety Requirements.................................](#page-17-0) 18 Table 4: Requirements on ECU Level [......................................................................](#page-21-0) 22 Table 5: Overview of Failure [Mode Clustering..........................................................](#page-31-0) 32 [Table 6: Analysis of ECU02......................................................................................](#page-33-1) 34 [Table 7: Analysis of ECU03......................................................................................](#page-35-1) 36 [Table 8: Analysis of ECU27......................................................................................](#page-35-2) 36 [Table 9: Analysis of ECU04......................................................................................](#page-36-1) 37 [Table 11: Analysis of ECU06....................................................................................](#page-37-1) 38 [Table 12: Analysis of ECU07....................................................................................](#page-38-1) 39 [Table 13: Analysis of ECU08....................................................................................](#page-39-1) 40 [Table 14: Analysis of ECU09....................................................................................](#page-40-1) 41 [Table 15: Analysis of ECU10....................................................................................](#page-41-1) 42 [Table 17: Analysis of ECU12....................................................................................](#page-42-1) 43 [Table 18: Analysis of ECU13....................................................................................](#page-43-1) 44 [Table 19: Analysis of ECU14....................................................................................](#page-44-1) 45 [Table 20: Analysis of ECU15....................................................................................](#page-45-1) 46 [Table 21: Analysis of ECU16....................................................................................](#page-46-1) 47 [Table 22: Analysis of ECU29....................................................................................](#page-47-1) 48 [Table 23: Analysis of ECU17....................................................................................](#page-48-1) 49 [Table 24: Analysis of ECU20....................................................................................](#page-49-1) 50 [Table 25: Analysis of ECU20a..................................................................................](#page-50-1) 51 [Table 26: Analysis of ECU21....................................................................................](#page-51-1) 52 [Table 27: Analysis of ECU23....................................................................................](#page-53-1) 54 [Table 28: Analysis of ECU24....................................................................................](#page-53-2) 54 [Table 29: Analysis of ECU25....................................................................................](#page-54-1) 55 [Table 28: Analysis of ECU26....................................................................................](#page-55-2) 56

focused view) [............................................................................................](#page-9-1) 10

[Figure 3: Preliminary Architecture Front Light Management \(communication](#page-9-1) 

<span id="page-60-0"></span>**9 Figures and Tables**

**Figures**

**Tables**