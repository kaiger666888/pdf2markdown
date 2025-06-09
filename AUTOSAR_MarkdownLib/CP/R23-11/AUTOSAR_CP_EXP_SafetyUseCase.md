**Document Title** Safety Use Case Example

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Editorial changes

• Initial release

1 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

published

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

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

**Document Identification No** 641

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-6-0) 7

[2 Item Description](#page-7-0) 8

[3 Safety Concept on Vehicle Level](#page-12-0) 13

[3.1 Outcome of Hazard Analysis and Risk Assessment](#page-12-1) . . . . . . . . . . . . 13 [3.2 Relevant Failure Modes](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.3 Functional Safety Concept](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.3.1 FunSafReq01-01:](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.3.2 FunSafReq01-02:](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.3.3 FunSafReq01-03:](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [3.4 Safety Requirements on Vehicle Level](#page-14-1) . . . . . . . . . . . . . . . . . . . 15 [3.4.1 Warning and Degradation Concept](#page-14-2) . . . . . . . . . . . . . . . . 15 [3.4.2 Technical Safety Requirements \(on Vehicle Level\)](#page-15-0) . . . . . . . 16 [3.4.2.1 SysSafReq01](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . 16 [3.4.2.2 SysSafReq02](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . 16 [3.4.2.3 SysSafReq03](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . 16 [3.4.2.4 SysSafReq04](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . 16 [3.4.2.5 SysSafReq05](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [3.4.2.6 SysSafReq06](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . 17 [3.4.2.7 SysSafReq07](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . 17 [3.4.2.8 SysSafReq08](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . 17 [3.4.2.9 SysSafReq09](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . 17 [3.4.2.10 SysSafReq10](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [3.4.2.11 SysSafReq11](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [3.4.2.12 SysSafReq12](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . 18 [3.4.2.13 SysSafReq13](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . 18 [3.4.3 Allocation of \(Functional\) System Safety Requirements](#page-17-4) . . . . 18

[3.4.4 Summary of Technical System Safety Requirements \(Vehicle](#page-18-0)

[4.1 Assumptions and Limitations on ECU Level](#page-21-1) . . . . . . . . . . . . . . . . 22 [4.2 Safety Goals to be Fulfilled](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.3 Relevant System Safety Requirements](#page-21-3) . . . . . . . . . . . . . . . . . . . 22 [4.4 Overview of Concept on ECU Level](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [4.5 Requirements on ECU Level](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [4.6 ECU Functionality](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.6.1 Reading Light Switch State](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [4.6.2 Reading Ignition Key State \(via Body Controller\)](#page-27-1) . . . . . . . . 28 [4.6.3 Activating Lights \(physical\)](#page-27-2) . . . . . . . . . . . . . . . . . . . . 28

[4 Technical Safety Concept on FLM-ECU Level](#page-21-0) 22

3 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

[Level\)](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[2.1 Functional Behavior](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Preliminary Architecture](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.3 Assumptions and Limitations of Exemplary Safety Analysis](#page-10-0) . . . . . . . 11

**Contents**

[4.6.3.1 Low Beam Lights](#page-27-3) . . . . . . . . . . . . . . . . . . . . . 28 [4.6.3.2 Daytime Running Lights](#page-27-4) . . . . . . . . . . . . . . . . . 28 [4.6.4 Monitoring Lights](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.6.5 Providing Driver Feedback](#page-28-1) . . . . . . . . . . . . . . . . . . . . 29 [4.6.6 Controlling Lights \(logical\)](#page-28-2) . . . . . . . . . . . . . . . . . . . . . 29

[5 SW Architecture and SW Safety Requirements](#page-29-0) 30

[5.1 Software Architecture](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [5.1.1 Software Components](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [5.1.2 RTE Runtime Environment](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33 [5.1.3 AUTOSAR BSW View](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33 [5.1.3.1 Basic Software Components](#page-33-0) . . . . . . . . . . . . . . 34 [5.1.4 General Overview of BSW Function](#page-34-0) . . . . . . . . . . . . . . . 35 [5.1.4.1 COM Manager](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . 35 [5.1.4.2 AUTOSAR COM](#page-34-2) . . . . . . . . . . . . . . . . . . . . . 35 [5.1.4.3 CAN State Manager](#page-34-3) . . . . . . . . . . . . . . . . . . . 35 [5.1.4.4 PDU Router](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [5.1.4.5 CAN Interface](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . 36 [5.1.4.6 CAN Driver](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . 36 [5.1.4.7 CAN Transceiver Driver](#page-35-3) . . . . . . . . . . . . . . . . . 36 [5.1.4.8 SPI Driver / SPI Handler](#page-35-4) . . . . . . . . . . . . . . . . . 36 [5.1.4.9 DIO and Port Driver / Handler](#page-36-0) . . . . . . . . . . . . . . 37 [5.1.4.10 ADC Driver](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37 [5.1.4.11 ECU State Manager](#page-36-2) . . . . . . . . . . . . . . . . . . . 37 [5.1.4.12 BSW Manager](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . 37 [5.1.4.13 Autosar OS](#page-36-4) . . . . . . . . . . . . . . . . . . . . . . . . 37

[5.2 Failure Modes](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [5.2.1 HW Failure Modes](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [5.2.2 SW Failure Modes](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [5.2.2.1 Data Integrity](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [5.2.2.2 Data Exchange](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [5.2.2.3 Timing & Control Flow](#page-39-1) . . . . . . . . . . . . . . . . . . 40 [5.2.2.4 Data Processing](#page-39-2) . . . . . . . . . . . . . . . . . . . . . 40

[5.3 Software Aspects and Potential Failure Modes](#page-39-3) . . . . . . . . . . . . . . . 40 [5.3.1 Analysis of ECU02 - The correct transformation of CAN BUS](#page-40-0)

[5.3.2 Analysis of ECU03 - The correct routing of the CL15\\_01 mes-](#page-41-0)

[5.3.3 Analysis of ECU27 - The transmission of CL15\\_01.CL15ON](#page-43-0)

[5.3.4 Analysis of ECU04 - The ECU shall detect any potential com-](#page-43-1)

4 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

[CAN\\_CL15 to the logical CL15\\_01 message shall be ensured.](#page-40-0) 41

[to the application-SWCs properly.](#page-41-0) . . . . . . . . . . . . . . . . 42

[between sender and receiver must be ensured \(ASIL B\).](#page-43-0) . . . 44

[to a violation of the safety goal.](#page-43-1) . . . . . . . . . . . . . . . . . . 44

[sage through the AUTOSAR BSW/RTE shall be ensured.](#page-41-0) [The signal CL15\\_01.CL15ON is to be extracted and provided](#page-41-0)

[munication faults affecting the signal CL15ON that could lead](#page-43-1)

[5.3.5 Analysis of ECU06 - The correct reading of the HW\\_LB\\_OFF](#page-45-0)

[5.3.6 Analysis of ECU07 - The correct configuration of the HW\\_](#page-47-0)

[5.3.7 Analysis of ECU08 - The correct transformation of the HW\\_](#page-48-0)

[5.3.8 Analysis of ECU09 - The correct routing of LB\\_OFF through](#page-49-0)

[5.3.9 Analysis of ECU10 - The ECU shall detect potential faults](#page-49-1)

[5.3.10 Analysis of ECU12 - The Application-SWC shall determine](#page-51-0)

[5.3.11 Analysis of ECU13 - The Application-SWC shall evaluate the](#page-52-0)

[5.3.12 Analysis of ECU14 - The Application-SWC shall set or re-](#page-54-0)

[5.3.13 Analysis of ECU15 - The Application-SWC shall activate both](#page-55-0)

[5.3.14 Analysis of ECU16 - The correct powering of the bulbs ac-](#page-57-0)

[5.3.15 Analysis of ECU 29 - The correct transformation of the logical](#page-58-0)

[5.3.16 Analysis of ECU17 - The correct routing of the set\\_pwm re-](#page-59-0)

[5.3.17 Analysis of ECU20 - When the bulbs are powered, the](#page-61-0)

[5.3.18 Analysis of ECU30 - When the bulbs are powered, the](#page-62-0)

[5.3.19 Analysis of ECU21 - Detected faults shall be signaled via](#page-64-0)

[5.3.20 Analysis of ECU23 - The Actuator-SWC shall initiate a diag-](#page-65-0)

5 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

[input shall be ensured.](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46

[LB\\_OFF input port and pin shall be ensured.](#page-47-0) . . . . . . . . . . 48

[LB\\_OFF input to the logical LB\\_OFF signal shall be ensured.](#page-48-0) . 49

[the AUTOSAR BSW/RTE shall be ensured.](#page-49-0) . . . . . . . . . . . 50

[goal.](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50

[the LB\\_OFF and CL15ON status as specified.](#page-51-0) . . . . . . . . . 52

[their timing as specified.](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . 53

[continuously for more than 200ms.](#page-54-0) . . . . . . . . . . . . . . . . 55

[current\\_R\).](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56

[signaled via set\\_pwm command.](#page-57-0) . . . . . . . . . . . . . . . . . 58

[PWM-l-Signal to the SPI BUS message shall be ensured.](#page-58-0) . . . 59

[quest to the uC SPI output shall be ensured.](#page-59-0) . . . . . . . . . . 60

[Application-SWC shall evaluate the status of the bulbs.](#page-61-0) . . . . 62

[\(read\\_current\\_L, read\\_current\\_R\).](#page-62-0) . . . . . . . . . . . . . . . . 63

[CAN BUS LBFailure.](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65

[and evaluate the results.](#page-65-0) . . . . . . . . . . . . . . . . . . . . . 66

[Actuator-SWC shall read and provide the status of the bulbs](#page-62-0)

[nosis of each element of the bulb health measurement path](#page-65-0)

[affecting LB\\_OFF that could lead to a violation of the safety](#page-49-1)

[light request conditions based on LB\\_OFF and CL15ON and](#page-52-0)

[set the light on command \(Lights\\_ON\) based on the LB\\_OFF](#page-54-0) [and CL15ON evaluation results or if any fault is detected - set](#page-54-0) [the light on command, if a communication fault of CL15\\_01](#page-54-0) [message is detected continuously for more than 200ms or](#page-54-0) [set the light on command, if a fault on LB\\_OFF is detected](#page-54-0)

[daytime running lights \(DRL\\_ON\) if a failure of both LB bulbs](#page-55-0) [is detected continuously for 200ms \(read\\_current\\_L, read\\_](#page-55-0)

[cording to the Lightsreqest and the specification are to be](#page-57-0)

[5.3.21 Analysis of ECU24 - The correct routing of bulb health mea-](#page-66-0)

[5.3.22 Analysis of ECU25 - The ADC-HW shall convert the mea-](#page-67-0)

[5.3.23 Analysis of ECU26 - The correct data exchange \(timing and](#page-68-0)

[6.1 Potential Safety Improvement for Future AUTOSAR Releases](#page-69-1) . . . . . . 70

[6 Conclusion](#page-69-0) 70

[7 Abbreviation/Glossary](#page-71-0) 72

[8 References](#page-72-0) 73

[9 Figures and Tables](#page-73-0) 74

6 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

[8.1 Input documents & related standards and norms](#page-72-1) . . . . . . . . . . . . . 73

[surement values read\\_current\\_L, read\\_current\\_R through](#page-66-0)

[the AUTOSAR BSW/RTE shall be ensured.](#page-66-0) . . . . . . . . . . . 67

[sured current to read\\_current\\_L, read\\_current\\_R](#page-67-0) . . . . . . . . 68

[content\) between the SW-components shall be ensured.](#page-68-0) . . . 69

<span id="page-6-0"></span>**1 Introduction**

The present report intends to

analysis.

TOSAR.

architectures.

Templates".

tation.

This example covers aspects like

• The functional safety concept

• The technical safety concept on system level

• Safety aspects on AUTOSAR basic software level.

• The technical safety concept on ECU level

This document shows major analysis steps of an exemplary system using AUTOSAR from a functional safety point of view. The example used within the following document bases upon the AUTOSAR guided tour example Front Light Management. Additional

• Build up a relevant use case in an AUTOSAR environment for a functional safety

• Provide an example to discuss and verify safety related concepts within AU-

• Identify improvement potential with respect to functional safety aspects in the

• Propose improvements or additional concepts in AUTOSAR, required for safety

• Create input for the concept: "Safety Related Extension for Methodology and

• Provide a guideline for safety analyses on top of the AUTOSAR methodology.

The example is prepared in context of the ISO 26262 requirements, but is focused on the AUTOSAR relevant parts. Although it could be seen as a basic guideline for safety analysis on top of AUTOSAR methodology, it just touches the main topics roughly. Further details (e.g. a detailed list of software safety requirements or examples for

Note: Implementation constraints do not necessarily match with an existing implemen-

7 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

safety analysis measures) could be added in a next development step.

constraints were added whenever needed for analysis or concept discussion.

current AUTOSAR specifications and methodology.

<span id="page-7-0"></span>**2 Item Description**

Light Management.

The item chosen for this example primarily equals the AUTOSAR guided tour example Front Light Management. Whenever additional definitions were needed, information

The current example's scope focuses on a very limited functional part of the front light, namely the low beam feature. All other light functionalities e.g. parking orientation light, fog lights, etc. are excluded. In exception, daytime running lights are named as a possible fallback solution and therefore are integrated in the following figures. However,

All vehicle level parts contributing to a Front Light Management will be considered here as "the system" (see [Figure](#page-7-1) [2.1\)](#page-7-1). This includes the Front Light Management ECU as well as relevant sensors, actuators, display and powering parts facilitating the Front

<span id="page-7-1"></span>**Figure 2.1: Front Light Management and System Overview**

8 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

details of controlling day time running lights are not part of this example.

supporting clarification of safety related topics was added.

Light switch OFF

**OR** CL15 OFF

<span id="page-8-0"></span>**2.1 Functional Behavior**

low beam function are to be applied.

1. detection of low beam light request

2. evaluation of low beam light request

4. monitoring of low beam light function

current failure or bulb failure.

3. control of low beam lights

ager shall create a switch event (ON).

shall create a switch event (OFF).

quirements are derived:

The general feature of a low beam function is to illuminate the roadway in the dark. In addition the low beam informs other road users about a vehicle approaching. Activa-

**AND**

**Table 2.1: Operating Elements and Functional Behavior**

The low beam can be turned on by a light switch while clamp 15 (CL15) is activated via

As additional function, the daytime running light is available as part of the Front Light Management system. Furthermore, all relevant normative regulations available for the

Based on this nominal function the following functions and associated functional re-

(a) The Front Light Manager shall evaluate the Ignition Key position.

(b) The Front Light Manager shall read the LS switch position

(a) The Front Light Manager shall evaluate the LS switch status.

position is ON and a light switch event is detected,

Key position is OFF or a switch event (OFF) is detected.

(a) The Front Light Manager shall supervise the low beam lights

(b) Only if the LS switch status changes from OFF to ON the Front Light Man-

(c) If the LS switch status changes from ON to OFF the Front Light Manager

(a) The Front Light Manager shall activate the low beam light, if the Ignition Key

(b) The Front Light Manager shall deactivate the low beam light if the Ignition

(b) The Front Light Manager shall indicate failures of the low beam lights, e.g.

9 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

Ignition Key. Any malfunction of low beam lights shall be indicated to the driver.

Light switch ON

<span id="page-8-1"></span>**Function Operating Elements Turn-on Conditions Turn-off Conditions**

tion/Deactivation conditions are summarized in the following table.

Low Beam Light switch (LS) CL15 ON

5. activation of daytime running lights

<span id="page-9-0"></span>**2.2 Preliminary Architecture**

• Front Light Management ECU

• Ignition Key (via Body Controller)

• Daytime Running Lights, left and right

assumed as shown in [Figure](#page-9-1) [2.2](#page-9-1) and [Table](#page-10-1) [2.2.](#page-10-1)

• Headlights, left and right

• Light Switch (LS)

• Power Supply

ments like

• HMI

a low beam lights failure.

(a) The Front Light Manager shall activate the daytime running lights in case of

The following figure shows the assumed system architecture including system ele-

<span id="page-9-1"></span>**Figure 2.2: Preliminary Architecture Front Light Management**

The technical interfacing of system elements with Front Light Management ECU is

10 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

<span id="page-10-1"></span>**System Element Interface to FLM ECU**

**Table 2.2: Interfaces of FLM ECU**

<span id="page-10-2"></span>**Figure 2.3: Preliminary Architecture Front Light Management (communication focused**

<span id="page-10-0"></span>**2.3 Assumptions and Limitations of Exemplary Safety Analysis**

2. Activation of light via switch which provides **one output** that is a digital I/O.

Note: Common types of this kind of light switch provide analogue or up to 4 digital outputs with a logic table to validate the status. The intention of this example is to show the data flow through the software architecture. Hardware diagnostics of

3. **Emergency light** functionality (in case of e.g. µC operation failures) is provided

11 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

1. Implementation of Front Light Management software on **one ECU**

by hardware and not intended to use AUTOSAR software parts.

As starting point for the example the following configuration of the system is assumed:

A communication focused view of the technical interfacing is shown in [Figure](#page-10-2) [2.3.](#page-10-2)

Light switch position (LS) DIO

**view)**

sensors is not in focus.

Ignition Key position (CL15) (via Body Controller) CAN interface HMI CAN interface Head light control left PWM Head light control right PWM Daytime running lights (L&R) PWM Power Supply Analog

4. All **memory** (volatile and non-volatile) is **protected** against reversible transient

6. The Front Light Management software is integrated on a system with BSW mod-

7. The analysis of failure modes of the microcontroller is performed and safety measures are defined and implemented. This analysis is based on data provided by

Additionally, subsequent constraints are defined to keep the focus of the example to

does not focus on mode management or state management.).

(The example does not focus on COM management).

(c) The necessary BSW modules are triggered as required.

separate power supply for left and right low beam.

velopment see ISO 26262, part 5) (to simplify the example).

tation of it is not part of the example.

(a) The ECU is waking up; running and going to sleep correctly (The example

(b) The necessary communication network is available, up and running correctly

2. Failures in the board wiring system, battery or power supply are not considered. Even though the battery is external to the Front Light Management (FLM), its failures will directly affect the FLM and any other vehicle's electronics systems. However, failure in the 12V supply will affect many functions in the car (breaks,

engine etc.) so we assume a vehicle wide solution to handle these failures.

3. Failure of power supply of low beam lights is not considered. Typically there is a

4. A startup test of the bulbs is assumed to be in place. The design and implemen-

5. The light switch signal (LS) is already filtered/de-bounced. Furthermore it is assumed that the signal is provided in an adequate quality to match requirements of ISO 26262 (e.g. required failure rate, process requirements for hardware de-

12 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

faults. It is assumed that mechanisms like ECC are available.

5. Hardware means for **memory partitioning** are available (e.g. MPU)

ules which do not comply with an ASIL rating according to ISO26262.

the supplier e.g. a safety manual and the requirements of ISO26262.

specific AUTOSAR software safety questions:

1. Assuming that the ECU is working as required:

<span id="page-12-0"></span>**3 Safety Concept on Vehicle Level**

created by the OEM and partially provided to a supplier.

output of a hazard and risk assessment:

**Hazard H1:** Total loss of low beam (ASIL B)

road and collide with environmental parts.

(night, fog, etc.).

critical situation.

**Safe State:** Low beam activated

**Fault Tolerance Time:** 500 ms

advisement.

**Exceptions and Boundary Conditions to H1:**

ment, explicitly.

The following chapter outlines the safety analysis on vehicle level and its result typically

Note: This structure of safety analysis cannot be mapped 1 by 1 to the structure in ISO 26262 [\[1\]](#page-72-2), since the norm does not include the different possible scopes of develop-

For this example, it is supposed the following hazard and attributes were identified as

This hazard potentially could cause the driver to lose control of the vehicle, leave the

• The loss of low beam is only to be seen as a risk in case of bad viewing conditions

• The loss of low beam on a curvy, unlighted rural road is evaluated as a most

• The loss of only one low beam is not considered to be directly leading to a hazardous situation. However, it is a latent fault and will be included in the concept

**ASIL:** The ASIL B rating is based on the severity rate the exposure rate and the con-

(Loss of low beam during night drive with activated lights shall be considered.)

tures it seems not to be helpful to include additional risks at this point in time.

Note: Additional hazards could be assumed. However, to limit our example it is assumed to be the only relevant hazard. For the following discussion of AUTOSAR fea-

13 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

trollability identified during hazard analysis and risk assessment.

**Safety Goal SG01:** Prevent total loss of low beam

<span id="page-12-1"></span>**3.1 Outcome of Hazard Analysis and Risk Assessment**

<span id="page-13-0"></span>**3.2 Relevant Failure Modes**

which is used to turn lights on

<span id="page-13-1"></span>**3.3 Functional Safety Concept**

vehicle architecture.

<span id="page-13-2"></span>**3.3.1 FunSafReq01-01:**

<span id="page-13-3"></span>**3.3.2 FunSafReq01-02:**

the low beam accordingly. (ASIL B)

• MF03: Failure of the activated lights

(MF):

The safety goal SG01 can be violated through one or more of the following malfunctions

• MF02: Failure of the evaluation and implementation of the light request function

The outcome of the function description, the safety goal as well as the top level safety requirements, is a functional safety architecture that will be mapped to one particular

<span id="page-13-4"></span>**Figure 3.1: Functional Safety Architecture**

FLM shall verify the validity for any LB lights request received and activate or deactivate

14 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

FLM shall detect any valid turn on condition of low beam correctly. (ASIL B)

Relates to MF01: No LB after a "valid LB lights ON" request.

• MF01: Failure of the detection of the turn-on/ turn-off conditions of lights

Relates to MF02: Switching lights off without receiving a "valid LB lights OFF" request

FLM shall detect failures of the activated low beam and signal malfunctions to the

Valid LB lights ON request => "CL15 is ON & light switch changes from OFF to ON"

As part of the vehicle level safety analysis a warning and degradation concept is defined according to the available system architecture. The Technical Safety Requirements on vehicle level are derived from Functional Safety Requirements and assumptions of preliminary architecture (see [section](#page-9-0) [2.2\)](#page-9-0) and marked with SysSafReq IDs.

Note: The process of generating Technical Safety Requirements is not part of this document and therefore not described in the following. These vehicle level requirements are used for demonstration of the several requirements levels. They are neither

For the low beam lights the following 2-step degradation concept shall be implemented:

• A warning shall be provided to the driver, indicating partial loss of low beam, while

• Day time running lights shall be activated, whenever low beam is requested but

15 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

low beam is requested but not successfully activated (fault detected).

Valid LB lights OFF request => "light switch changes from ON to OFF"

<span id="page-14-0"></span>**3.3.3 FunSafReq01-03:**

Relates to MF03: Failure of the activated lights

<span id="page-14-1"></span>**3.4 Safety Requirements on Vehicle Level**

completely analyzed nor mapped from a real implementation.

• See nominal function within item description (see [chapter](#page-7-0) [2\)](#page-7-0).

<span id="page-14-2"></span>**3.4.1 Warning and Degradation Concept**

Degraded Mode Step 1 - loss of **one** low beam:

Degraded Mode Step 2 - loss of **both** low beams:

not successfully activated (fault detected).

• The second low beam still fulfills its function.

driver. (ASIL B)

Normal Mode:

Note:

• A warning shall be provided to the driver, indicating loss of low beam and activa-

Note: This kind of usage of day time running light as fallback is just used as an example to demonstrate a degraded function. This solution is probably not suitable under

Note: Additional driver assistance functions could be activated in this mode to assist

The following technical safety requirements are derived within this exemplary analysis

The CAN connected Body Controller shall signal Ignition Key clamp 15 status via CAN bus message CL15\_01 (CAN-message: CL15\_01, CAN signal: CL15ON (Boolean, '1'

Note: CAN message details are defined in CAN DB (frequency, inhibit time, signal

The light switch shall signal the state of the switch via digital HW line HW\_LB\_OFF

Failures within the light switch shall lead to the digital HW line HW\_LB\_OFF set to 0.

FLM ECU shall ensure that the limits (like voltage and PWM) to power the LB bulbs are kept, while FLM ECU detects that the condition for powering the bulbs is fulfilled (as

16 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

(0=0V if lights on are requested, 1=5V if lights off are requested). (ASIL B)

tion of daytime running lights, while low beam is requested.

homologation aspects.

<span id="page-15-1"></span>**3.4.2.1 SysSafReq01**

<span id="page-15-2"></span>**3.4.2.2 SysSafReq02**

<span id="page-15-3"></span>**3.4.2.3 SysSafReq03**

<span id="page-15-4"></span>**3.4.2.4 SysSafReq04**

defined as part of nominal function). (ASIL B)

(ASIL B)

the driver, but this is not part of this example.

based on determination in [section](#page-13-1) [3.3:](#page-13-1)

type) as part of the nominal function.

<span id="page-15-0"></span>**3.4.2 Technical Safety Requirements (on Vehicle Level)**

if clamp 15 is set to on, '0' if clamp 15 is set to off)). (ASIL B)

<span id="page-16-0"></span>**3.4.2.5 SysSafReq05**

<span id="page-16-1"></span>**3.4.2.6 SysSafReq06**

<span id="page-16-2"></span>**3.4.2.7 SysSafReq07**

<span id="page-16-3"></span>**3.4.2.8 SysSafReq08**

<span id="page-16-4"></span>**3.4.2.9 SysSafReq09**

26262-4:2018(E) 6.4.2.5.

is detected continuously for 200ms. (ASIL B)

single fault can cause a total loss of low beam. (ASIL B)

LB fails, 10 in case right LB fails, 11 in case both LB fail)). (ASIL A)

reaction) + 100ms buffer = 500ms.

While CL15ON==1, FLM ECU shall switch the light off only if HW\_LB\_OFF ==1 condition is true continuously for 20ms (CAN message: CL15\_01; CAN signal: CL15ON

Note: The timing condition to wait for a stable condition for some milliseconds is included to de-bounce the signal value. The particular value of 20ms is taken as experts'

FLM ECU shall detect circuit failures (bulbs, fuses, wiring-oc/sc) and signal them via CAN (CAN message: LightStatus\_01, CAN signal: LBFailure (2 bit, 01 in case left LB

FLM ECU shall activate both daytime running lights (DRL) if a failure of both LB bulbs

Note: The FTT budget is allocated the following way: 200ms failure detection time + conservative 200ms time interval until halogen bulb reaches full intensity (failure

FLM ECU shall use independent circuits to power left and right bulbs such that no

HMI shall display bulb outage information according to the signal LBFailure received via CAN (CAN message: LightStatus\_01, CAN signal: LBFailure (2 bit, 01 in case left

Note: For this measure the FTT is not relevant since it is a measure against latent failures. A relevant time here can be calculated (diagnosis interval). The measure against a double bulb failure (where FTT is relevant) is the activation of the daytime running light. As a measure against latent faults the ASIL is reduced according to ISO

17 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

Boolean, '1' if clamp 15 is set to on, '0' if clamp 15 is set to off). (ASIL B)

experience. Another value could be used instead, as well.

fails, 10 in case right LB fails, 11 in case both LB fail)). (ASIL B)

<span id="page-17-0"></span>**3.4.2.10 SysSafReq10**

<span id="page-17-1"></span>**3.4.2.11 SysSafReq11**

<span id="page-17-2"></span>**3.4.2.12 SysSafReq12**

<span id="page-17-3"></span>**3.4.2.13 SysSafReq13**

FLM ECU shall

clamp 15 is set to off). (ASIL B)

ISO26262 part 6) should be considered.

ISO 26262-6) should be considered.

reaction) + 100ms buffer = 500ms.

system element (see [Figure](#page-18-1) [3.2\)](#page-18-1).

CL15\_01 is detected continuously for 200ms.

case right LB fails, 11 in case both LB fail). (ASIL A)

The data transmission via CAN between sender and receiver must be ensured for CAN message: CL15\_01 CAN signal: CL15ON Boolean, ('1' if clamp 15 is set to on, '0' if

Note: For this measure all relevant failure modes known for data exchange (see

The data transmission via CAN between sender and receiver must be ensured for CAN message: LightStatus\_01, CAN signal: LBFailure (2 bit, 01 in case left LB fails, 10 in

Comment: For this measure all relevant failure modes known for data exchange (see

FLM ECU shall activate low beam lights if a communication fault regarding message

Note: The FTT budget is allocated the following way: 200ms failure detection time + conservative 200ms time interval until halogen bulb reaches full intensity (failure

• activate both daytime running lights (DRL) if a communication fault regarding

In the next step all system safety requirements need to be allocated to an architectural

18 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

message LightStatus\_01 is detected continuously for 200ms and

• provide a text message to the driver like 'Light system defect'.

<span id="page-17-4"></span>**3.4.3 Allocation of (Functional) System Safety Requirements**

<span id="page-18-1"></span>**Figure 3.2: Allocation of Functional Blocks to Preliminary Architecture**

The overall mapping of System Safety Requirements to Functional Safety Requirements (vehicle level) as well as the allocation to system elements is summarized in

5

19 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Functional Safety Req. IDs**

**ASIL Item**

FunSafReq01-01 ASIL B BC-ECU

FunSafReq01-01 ASIL B Light Switch

FunSafReq01-02 ASIL B Light Switch

<span id="page-18-0"></span>**3.4.4 Summary of Technical System Safety Requirements (Vehicle Level)**

<span id="page-18-2"></span>**ID System Safety Requirement Supports**

The Body Control Unit shall signal clamp 15 status via CAN bus message CL15\_01 (CAN-message: CL15\_01, CAN-Signal: CL15ON (Boolean, '1' if clamp 15 is set to

Note: CAN message details are defined in CAN DB (frequency, inhibit time, signal type) as part of the

The light switch shall signal the state of the switch via digital HW line HW\_LB\_OFF (0=0V if lights on are requested, 1=5V if lights off are requested).

Failures within the light switch shall lead to the digital HW

on, '0' if clamp 15 is set to off)).

line HW\_LB\_OFF set to 0.

nominal function.

[Table](#page-18-2) [3.1.](#page-18-2)

SysSaf Req01

SysSaf Req02

SysSaf Req03

**ASIL Item**

FunSafReq01-02 ASIL B FLM ECU

FunSafReq01-02 ASIL B FLM ECU

FunSafReq01-03 ASIL A FLM ECU

FunSafReq01-03 ASIL B FLM ECU

FunSafReq01-02 ASIL B FLM ECU

FunSafReq01-02 ASIL B FLM ECU

FunSafReq01-02 ASIL B FLM ECU

BC-ECU

FunSafReq01-03 ASIL A HMI

4

**Functional Safety Req. IDs**

**ID System Safety Requirement Supports**

FLM ECU shall ensure that the limits (voltage, PWM ) to power the LB bulbs are kept, while FLM ECU detects that condition for powering the bulbs is fulfilled (as defined as

While CL15ON==1 FLM ECU shall switch the light off only if HW\_LB\_OFF ==1 condition is true continuously for 20ms (CAN-message: CL15\_01 CAN-Signal: CL15ON Boolean, '1' if clamp 15 is set to on '0' if clamp

Note: The timing condition to wait for a stable condition for some milliseconds is included to de-bounce the signal value. The particular value of 20ms is taken as experts' experience. Another value could be used instead, as

FLM ECU shall detect circuit failures (bulbs, fuses, wiring-oc/sc) and signal them via CAN (CAN-message: LightStatus\_01, CAN-Signal: LBFailure (2 bit, 01 in case left LB fails, 10 in case right LB fails, 11 in case both LB

FLM ECU shall activate both daytime running lights (DRL) if a failure of both LB bulbs is detected

Note: The FTT budget is allocated the following way: 200ms failure detection time + conservative 200ms time interval until halogen bulb reaches full intensity (failure

FLM ECU shall use independent circuits to power left and right bulbs such that no single fault can cause a total

HMI shall display bulb outage information according to the signal LBFailure received via CAN (CAN-message: LightStatus\_01, CAN-Signal: LBFailure (2 bit, 01 in case left LB fails, 10 in case right LB fails, 11 in case both LB

Note: For this measure the FTT is not relevant since it is a measure against latent failures. A relevant time here can be calculated (diagnosis interval). The measure against a double bulb failure (where FTT is relevant) is the activation of the daytime running light. As a measure against latent faults the ASIL is reduced according to ISO

The data transmission of CL15\_01.CL15ON between

Comment: For this measure all relevant failure modes known for data exchange (see ISO 26262-6) should be

Note: The FTT budget is allocated the following way: 200ms failure detection time + conservative 200ms time interval until halogen bulb reaches full intensity (failure

5

20 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

part of nominal function).

continuously for 200ms.

loss of low beam.

26262-4:2018(E) 6.4.2.5.

considered.

sender and receiver must be ensured.

detected continuously for 200ms.

reaction) + 100ms buffer = 500ms.

FLM ECU shall activate low beam lights if a communication fault regarding message CL15\_01 is

fail)).

reaction) + 100ms buffer = 500ms.

15 is set to off).

well.

fail.

SysSaf Req04

SysSaf Req05

SysSaf Req06

SysSaf Req07

SysSaf Req08

SysSaf Req09

SysSaf Req10

SysSaf Req12

**ASIL Item**

FLM ECU

FLM ECU

4

**Table 3.1: Summary of Technical System Safety Requirements**

21 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Functional Safety Req. IDs**

FunSafReq01-03 ASIL A HMI

FunSafReq01-03 ASIL A HMI

**ID System Safety Requirement Supports**

The data transmission of LightStatus\_01.LBFailure between sender and receiver must be ensured. Comment: For this measure all relevant failure modes known for data exchange (see ISO 26262-6) should be

• activate both daytime running lights (DRL) if a communication fault regarding message Light Status\_01 is detected continuously for 200ms and • provide a text message to the driver like 'Light system

SysSaf Req11

SysSaf Req13

considered.

defect'.

FLM ECU shall

<span id="page-21-0"></span>**4 Technical Safety Concept on FLM-ECU Level**

The safety concept on FLM-ECU level bases on the following assumptions:

1. According to AUTOSAR methodology, BSW is running cyclically.

<span id="page-21-1"></span>**4.1 Assumptions and Limitations on ECU Level**

of the I/O hardware abstraction (HWA).

3. Incoming CAN messages generate an interrupt.

mode management or state management).

perform any scaling (transformation of data).

6. The necessary BSW modules are triggered as required.

focus here on COM management).

but on a separately dedicated SPI.

<span id="page-21-2"></span>**4.2 Safety Goals to be Fulfilled**

The relevant safety goals are defined in [section](#page-12-1) [3.1.](#page-12-1)

<span id="page-21-3"></span>**4.3 Relevant System Safety Requirements**

The relevant system safety requirements are listed in [subsection](#page-18-0) [3.4.4.](#page-18-0)

22 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

versa.

created by a supplier.

The following chapter outlines the safety analysis on ECU level and its result typically

2. HW signals are read cyclically and are available as client/server signals in RAM

4. The ECU is waking up, running and going to sleep correctly (no focus here on

5. The necessary communication network is available, up and running correctly, (no

7. RTE is used as medium for transmission of data and messages and does not

8. Daytime running lights are technically in the same way connected like head lights

Note: In this case a cross-wiring could help for diagnostics of broken wiring harness, if left headlight cable controls right side daytime running light and vice

<span id="page-22-0"></span>**4.4 Overview of Concept on ECU Level**

This block diagram shows the elements on ECU level involved in fulfilling the safety goal including the ASIL allocation to input, processing, output, and warning elements.

<span id="page-22-1"></span>**Figure 4.1: Block Diagram on ECU Level**

The functionality "Headlight" (ASIL B) is decomposed into two separate headlights (2x

The assumption in the current example is: "a loss of set\_pwm does not directly lead to "Total loss of low beam (H1)" Therefore the common SPI "bus" for controlling the

"Set\_pwm" is used to create a rectangular pulse wave whose pulse width is modulated

1. Startup self-diagnosis detects faults of the SPI connection with sufficient coverage with feedback to the driver (during stand still, before any hazardous driving

2. The "read back" path read\_current\_R and read\_current\_L provides feedback

3. If the "read back" path shows a difference to the activation path request, an appropriate, safe reaction (in this case Day Time Running Lights set to ON if LS ON was detected), has to be implemented, independent of the set\_pwm command.

23 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

to control headlights via smart high side driver (see [Figure](#page-22-1) [4.1](#page-22-1) rightmost side)

whether a light request was transferred successfully or not.

ASIL A(B)) to provide redundancy as shown in [Figure](#page-22-1) [4.1.](#page-22-1)

headlights is QM rated.

situation).

Rationale:

4. So, the "activation path SPI" can be implemented as QM path.

rived. This step is not provided in detail within this document.

**tional Block**

to the highest ASIL rating of assigned requirements.

**ECU Safety Requirement Func-**

**The CAN message CAN BUS CAN\_CL15 shall be received correctly.**

(physical) CAN BUS CAN\_ CL15 shall be ensured.

CAN BUS CAN\_CL15 to the logical CL15\_01 message shall be ensured.

CL15\_01 message through the AUTOSAR BSW/RTE shall be ensured. The signal CL15\_01.CL15ON is to be extracted and provided to the Application-SWCs properly.

potential communication faults affecting the signal CL15ON that could lead to a violation of the safety goal.

**The ECU shall determine the status of the light switch input HW\_LB\_OFF**

HW\_LB\_OFF input shall be

ECU01 The correct reading of the

ECU02 The correct transformation of

ECU03 The correct routing of the

ECU04 The ECU shall detect any

**correctly.**

ensured.

ECU06 The correct reading of the

affect only one of both head lights

<span id="page-23-0"></span>**4.5 Requirements on ECU Level**

<span id="page-23-1"></span>**ECU Safety Requirement ID**

5. Furthermore, the LB activation path controls the activation, and the feedback path (ASIL B) informs before any dangerous (darkness) situation about the success. A single corrupted set\_pwm message (each LB gets a separate request) would

The following list summarizes safety requirements on ECU level. Based on these software requirements additional requirements on basic software modules have to be de-

The granularity of the derived SW requirements will stay very limited to keep the example understandable. Safety related software components shall be developed according

> **Domain**

Reading HW +

Diagnostics

SW driver

HW SW

Reading HW QM(B) Reading

Reading SW QM(B) Reading

Reading SW QM(B) Reading

5

24 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**ASIL ECU**

**Functionality**

Reading ECU B SysSaf

QM(B) Reading

B(B) Controlling Lights

Reading ECU B SysSaf

Light Request

Ign.-Key State

Ign.-Key State

Ign.-Key State

**Related AUTOSAR Component**

CAN-Transceiver/- Controller

CAN-Transceiver/- Controller

RTE, Application-SWC, Com Stack (Can Driver, Cani F, Com, Pdu R) RTE

I/O Stack (Dio & Port)

COM Stack (Can Driver, CaniF, Com, PduR) RTE

**System Safety Requirement**

Req05

SysSaf Req05

SysSaf Req05

SysSaf Req05

SysSaf Req05

Req05

SysSaf Req05

> **System Safety Requirement**

SysSaf Req05

SysSaf Req05

SysSaf Req05

SysSaf Req05

SysSaf Req06

Req04

SysSaf Req05

SysSaf Req04 SysSaf Req04

SysSaf Req05

SysSaf Req05, SysSaf Req12

**Related AUTOSAR Component**

I/O Stack (Dio & Port)

I/O Stack (I/ O HW abstraction)

I/O Stack (I/ O HW abstraction), RTE

Application-SWC, RTE, Sensor-SWC, I/O Stack (I/O HW abstraction)

Application-SWC

Application-SWC

Application-SWC

B SysSaf

4

**Domain**

SW

- SW QM(B) Reading

Reading SW QM(B) Reading

**ASIL ECU**

QM(B) I/O

SW B(B) Controlling

SW B Reading

SW B Controlling

SW B Controlling

**Functionality**

Light Request

Filtering (Not part of example, see assumptions)

Light Request

Lights

Light Request

Lights

Lights

**tional Block**

Reading HW

Diagnostics

Processing

Processing

Processing

Processing

5

25 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**ECU Safety Requirement Func-**

ECU07 The correct configuration of

ECU08 The correct transformation of

be ensured.

ECU09 The correct routing of LB\_

ECU10 The ECU shall detect

**specified.**

ECU12 The Application-SWC shall

ECU13 The Application-SWC shall

as specified.

ECU14 The Application-SWC shall

or

the HW\_LB\_OFF input port and pin shall be ensured.

the HW\_LB\_OFF input to the logical LB\_OFF signal shall

OFF through the AUTOSAR BSW/RTE shall be ensured.

potential faults affecting LB\_ OFF that could lead to a violation of the safety goal.

**The Application SWCs shall evaluate the light request and initiate the powering of the bulbs as**

determine the LB\_OFF and CL15ON status as specified.

evaluate the light request conditions based on LB\_OFF and CL15ON and their timing

• set or reset the light on command (Lights\_ON) based on the LB\_OFF and CL15ON evaluation results

if any fault is detected • set the light on command, if a communication fault of CL15\_01 message is detected continuously for more than 200ms or • set the light on command, if a fault on LB\_OFF is detected continuously for more than 200ms.

**ECU Safety Requirement ID**

> **System Safety Requirement**

SysSaf Req07, SysSaf Req12

SysSaf Req06

Req04

SysSaf Req04

SysSaf Req04

Req04

Req08

SysSaf Req06

SysSaf Req06

**Related AUTOSAR Component**

Application-SWC

Application-SWC

Actuator-SWC

Actuator-SWC, RTE, I/O HW abstraction, SPI driver

- SysSaf

- SysSaf

Application-SWC

Application-SWC, RTE, Com Stack

B SysSaf

4

**Domain** **ASIL ECU**

SW B Controlling

SW A(B)

A(B)

SW QM(B) Activating

SW QM(B) Activating

HW QM(B) Activating

HW A(B)

SW A(B)

5

26 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

A(B)

B

A(B)

SW A Providing

**Functionality**

Lights

Monitoring Lights

Lights

Lights

Lights

Activating Lights

Monitoring Lights

Driver Feedback

**tional Block**

Processing

Monitoring

Controlling

Controlling

Controlling

Controlling

Controlling

Monitoring

Monitoring

Controlling Driver Feedback

**ECU Safety Requirement Func-**

activate both daytime running lights (DRL\_ON) if a failure of both LB bulbs is detected continuously for 200ms (read\_current\_L, read\_

the Actuator-SWC shall read back current and provide the status of the bulbs (read\_ current\_L, read\_current\_R).

**The correct powering of the bulbs according to the specification shall be**

bulbs according to the light request and the specification are to be signaled via set\_

set\_pwm request to the µC SPI output shall be ensured.

set\_pwm request to the high side drivers and the correct transformation of the set\_ pwm request to the physical outputs PWM\_headlight left, PWM\_headlight right shall be

independent HW paths for powering the bulbs, one for the left bulb (PWM\_headlight left), and one for the right bulb (PWM\_headlight right).

**The ECU shall supervise the status of the bulbs and inform the driver in case of**

the Application-SWC shall evaluate the status of the bulbs (read\_current\_L, read\_

signaled via CAN BUS

ECU15 The Application-SWC shall

current\_R)

**ensured.**

ECU16 The correct powering of the

pwm command.

ECU18 The correct routing of the µC

ensured.

ECU19 The ECU shall provide 2

**a failure.**

current\_R).

ECU21 Detected faults shall be

LBFailure.

ECU20 When the bulbs are powered,

ECU17 The correct routing of the

ECU30 When the bulbs are powered,

**ECU Safety Requirement ID**

- SysSaf

**System Safety Requirement**

Req08

SysSaf Req06

SysSaf Req06

Req06

SysSaf Req10

SysSaf Req11

SysSaf Req04

SysSaf Req06

**Related AUTOSAR Component**

I/O HW abstraction, SPI driver

I/O Stack (I/ O HW abstraction), driver, RTE

Application-SWC

Application-SWC

Application-SWC

Application-SWC

Application-SWC

ADC driver SysSaf

4

**Domain**

HW SW

HW SW

HW A(B)

A(B)

SW QM(B) Monitoring

A(B) A(B)

Reading SW B Reading

SW A(B)

**Table 4.1: Requirements on ECU Level**

The following chapter is structured according to the functional blocks (see [Figure](#page-18-1) [3.2\)](#page-18-1), e.g. Reading Light Request, Reading Ignition Key State, etc. It describes signal interfacing at the boundary of the ECU, outlining how the input signals are transformed from

27 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

SW B Controlling

SW A Providing

SW QM(B) Activating

A(B)

**ASIL ECU**

**Functionality**

Monitoring Lights

B Monitoring Lights

Lights

Monitoring Lights

Lights

Ign.-Key State

Driver Feedback

Lights

Monitoring Lights

**tional Block**

Monitoring

Diagnostics

Monitoring

Monitoring

Processing

Controlling Driver Feedback

Controlling

Monitoring

**ECU Safety Requirement Func-**

ECU22 The ECU shall provide 2

ECU23 The ECU shall detect faults of the bulb health

(FTT).

ECU24 The correct routing of bulb

be ensured.

ECU25 The ADC shall convert the

ensured.

ensured.

ECU28 The transmission of Light Status\_01.LBFailure between sender and receiver

must be ensured.

ECU29 The correct transformation of

be ensured.

ECU30 When the bulbs are powered,

<span id="page-26-0"></span>**4.6 ECU Functionality**

ECU27 The transmission of

independent channels for measuring the current HW\_ current left, HW\_current right of each of the bulbs.

measurement path (µC HW, ECU HW, vehicle wiring harness) in correspondence of the fault tolerant time

health measurement values read\_current\_L, read\_ current\_R through the AUTOSAR BSW/RTE shall

measured current to read\_ current\_L, read\_current\_R

**SWCs internal above RTE and communication** ECU26 The correct data exchange

> (timing and content) between the SW-components shall be

CL15\_01.CL15ON between sender and receiver must be

the logical PWM-l-signal to the SPI BUS message shall

the Actuator-SWC shall read back current and provide the status of the bulbs (read\_ current\_L, read\_current\_R).

**ECU Safety Requirement ID**

the physical hardware input to the logical software input and from the logical software

Involved SW modules: DIO Driver/Handler, RTE, SwitchEvent (Sensor-SWC).

Involved SW modules: CAN driver and interface, PDU Router, AUTOSAR COM, RTE,

output to the hardware output.

Physical input: HW\_LB\_OFF

Logical input: LB\_OFF

<span id="page-27-0"></span>**4.6.1 Reading Light Switch State**

Physical input: CAN BUS CAN\_CL15

Logical input: CL15\_01 (ASIL B)

Light Request (Application SWC).

<span id="page-27-2"></span>**4.6.3 Activating Lights (physical)**

<span id="page-27-3"></span>**4.6.3.1 Low Beam Lights**

Logical outputs: Set\_pwm

<span id="page-27-4"></span>**4.6.3.2 Daytime Running Lights**

Physical outputs: Daytime running lights

Logical outputs: Not part of the example

Involved SW modules: Not part of the example

dler

(On HW level, it is currently realized as single digital input.)

<span id="page-27-1"></span>**4.6.2 Reading Ignition Key State (via Body Controller)**

Physical outputs: PWM\_headlight left, PWM\_headlight right (QM)

(The high side drivers create the PWM signal according to the SPI request.)

Involved SW modules: HeadLight (Actuator-SWC control path), RTE, SPI-Driver/Han-

28 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

<span id="page-28-0"></span>**4.6.4 Monitoring Lights**

Handler.

or bus interface.

Logical output: LBFailure

FLM (Application-SWC).

Physical input: none

Physical output: none

Physical inputs: HW\_current left, HW\_current right (ASIL A(B)).

Involved SW modules: HeadLight (Actuator-SWC read back path), RTE, ADC-Driver/

Note: This ASIL is allocated to the signal content only and not to the whole CAN bus

Involved SW modules: CAN driver and interface, PDU Router, AUTOSAR COM, RTE,

The logical part of controlling lights is covered by SW only. For details see SW architecture in [Figure](#page-30-0) [5.2.](#page-30-0) Logical input is provided according to the overview in

Involved SW modules: Switch-Event (Sensor-SWC), LightRequest (Application-SWC),

29 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

Logical inputs: Read\_current\_L, read\_current\_R

<span id="page-28-1"></span>**4.6.5 Providing Driver Feedback**

Physical output: CAN bus (ASIL A)

<span id="page-28-2"></span>**4.6.6 Controlling Lights (logical)**

[subsection](#page-27-0) [4.6.1](#page-27-0) - [subsection](#page-28-1) [4.6.5.](#page-28-1)

FLM (Application-SWC), Headlight (Actuator-SW-C) RTE

<span id="page-29-0"></span>**5 SW Architecture and SW Safety Requirements**

and timing behavior, documented within a communication diagram (Figure 9).

ence will be provided.

<span id="page-29-1"></span>**5.1 Software Architecture**

into a standard AUTOSAR architecture (see [\[2\]](#page-72-3)).

Two objectives shall be supported within this chapter: First it shall provide an overview of the abstract software system, including its main software components (SWCs) and the involved AUTOSAR BSW modules in a hierarchical structure [\(Figure](#page-29-2) [5.1,](#page-29-2) [Figure](#page-30-0) [5.2\)](#page-30-0). This will include static aspects such as interfaces and data paths of all main software components as well as dynamic aspects such as process sequences

Second, it will support the identification of the potential failure modes for each defined safety requirement on ECU level and how they can be detected by adequate safety measures. Finally, in case of already existing safety measures in AUTOSAR a refer-

<span id="page-29-2"></span>**Figure 5.1: Block Diagram on SW Architecture Level**

The following picture shows the example of related software components integrated

30 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

<span id="page-30-0"></span>**Figure 5.2: SW Components and Involved AUTOSAR BSW Modules**

FLM shall be integrated in an existing ECU with AUTOSAR SW architecture, using an

31 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

AUTOSAR BSW-Stack.

It shall consist of 4 SW components:

• Sensor SWC (SwitchEvent)

• Application SWC (FLM)

• Actuator SWC (Headlight)

• Application SWC (LightRequest)

<span id="page-31-1"></span>**Figure 5.3: SWC Communication-Diagram via RTE**

The following software components are defined to provide the headlight function

(c) check\_switch(): read HW\_LB\_OFF (*Read HW\_LB\_OFF*)

(d) stores state of HW\_LB\_OFF (*HW\_LB\_OFF\_State*)

*HW\_LB\_OFF; HW\_LB\_OFF\_State*)

*CL15\_01; CAN\_Signal CL15\_01*)

(b) event triggered, on request of LightRequest (*Check Status HW\_LB\_OFF;*

(b) LightRequest: checks status of HW\_LB\_OFF (check\_switch) (*Check Status*

(c) reads relevant CAN signals of message CL15\_01 (*Read CAN\_Signal*

(d) sends on demand a light request according to the nominal function table to

32 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

<span id="page-31-0"></span>**5.1.1 Software Components**

(a) Sensor SWC:

(a) Application SWC

"FLM" (*LR Data*)

*HW\_LB\_OFF\_State*)

1. SwitchEvent

2. LightRequest

3. FLM (Front Light Manager)

(a) Application SWC

4. Headlight

(a) Actuator SWC

*ues*)

cation service.

(c) controls the front lights

<span id="page-32-0"></span>**5.1.2 RTE Runtime Environment**

<span id="page-32-1"></span>**5.1.3 AUTOSAR BSW View**

and to related software components.

*Availability of the bulbs*)

*Failure Message to HMI*)

"Light Request" data (*Get Light Request*)

"Headlight"(*LB Activation/Deactivation Request*)

bulbs on request (*Status & Availability of the bulbs*)

(b) monitors the status and availability of the bulbs (read-back path) (*Status &*

(c) cyclic request for getting light request information from "LightRequest", read

(d) sends a signal to HMI (Head Unit) in case of failure of bulbs (*[LB Fault]*

(e) when the conditions are fulfilled, low beam bulb activation request is sent to

(f) sends daytime running light activation request to "Headlight" in case both low beam bulbs are defect (*[LB Fault] Daytime Running Light Activation*)

(b) is able to provide the current light status(from 4.d.) and the availability of the

(d) checks the read-back path cyclically (physical details of the lamps are available) only if FLM already requested headlight activation (*[LB Activation Request] Request Control Values; ([LB Activation Request] Read Control Val-*

(e) ensures limitation of bulb control (voltage, PWM) (*Set Bulb Values*)

The RTE is the realization of the interface of the AUTOSAR Virtual Function Bus (VFB). The RTE provides the infrastructure services that enable communication between AU-TOSAR software-components as well as acting as the means by which AUTOSAR software-components access basic software modules including the OS and communi-

The following picture and description is focused on communication and signal flow from

33 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

(g) is responsible for entries in DEM (*[LB Fault] Send new DEM Entry*)

<span id="page-33-1"></span>**Figure 5.4: Communication Channels via AUTOSAR BSW Modules**

The following basic software modules were identified as relevant with respect to the

34 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

<span id="page-33-0"></span>**5.1.3.1 Basic Software Components**

architecture and function of the example:

• COM Manager

• PDU Router

• CAN Driver

• CAN Interface

• AUTOSAR COM

• CAN State Manager

• CAN Transceiver Driver

• DIO and Port Driver /Handler

• SPI Driver /Handler

• ADC-Driver /Handler

• ECU State Manager

<span id="page-34-0"></span>**5.1.4 General Overview of BSW Function**

mation please use the AUTOSAR specification.

software components or runnable entities.

communication modes of CAN Network.

provided as a rough overview within the following subchapters.

The main functionality of AUTOSAR BSW modules which is used in this example is

Comment: BSW function is not described in detail and not complete. For further infor-

The ComM module controls basic software modules relating to communication and not

The ComM module collects the bus communication access requests from communica-

• The ComM module uses the API of the CAN State Manager module to request

AUTOSAR COM is located between RTE and PDU-Router. It provides different features that affect the communication (e.g. packing/unpacking PDUs, data interface for

• Monitors the received signals (signals timeout) filter mechanisms for incoming

The CAN State Manager module uses the API of the CAN Interface module to control the operating modes of the CAN Controllers and CAN Transceivers assigned to the

The CAN State Manager module notifies the current communication mode of its CAN

35 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

Networks to the Communication Manager (ComM) module.

tion requestors and coordinates the bus communication access requests.

• The ComM module receives any communication request from SW-C

• BSW Manager

• AUTOSAR OS

<span id="page-34-1"></span>**5.1.4.1 COM Manager**

<span id="page-34-2"></span>**5.1.4.2 AUTOSAR COM**

<span id="page-34-3"></span>**5.1.4.3 CAN State Manager**

RTE etc.)

signals.

CAN Networks.

The PDU Router module provides services for routing of I-PDUs using the following module types: Communication interface modules (e.g. Com, LinIf, CanIf, CanNm, FrIf

• Provides routing of PDUs between different abstract communication controllers and upper layers; Scale of the PDU Router is ECU specific (down to no size if e.g. only one communication controller exists); Provides transport protocol routing on-

The CAN Interface module is located between CAN Driver and upper communication service layer. It represents the interface to the services of the CAN Driver and the

The CAN Driver performs the hardware access and offers a hardware independent API to the upper layers. The only upper layer with access to CAN Driver is the CAN

• It abstracts from the ECU layout by using APIs of MCAL layer to access the CAN

The SPI Handler/Driver provides services for reading from and writing to devices con-

36 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

• It provides access to SPI communication to several users (e.g. EEPROM, Watch-

• Calls the functions of the CAN Interface module for notifying events.

• Controls the behavior and state of the CAN Controllers.

The CAN Transceiver driver abstracts the CAN Transceiver hardware.

• It offers a hardware independent interface to the higher layers.

upper communication modules of the AUTOSAR COM stack.

<span id="page-35-0"></span>**5.1.4.4 PDU Router**

and FrNm).

the-fly.

<span id="page-35-1"></span>**5.1.4.5 CAN Interface**

<span id="page-35-2"></span>**5.1.4.6 CAN Driver**

• Initiates transmissions.

<span id="page-35-3"></span>**5.1.4.7 CAN Transceiver Driver**

Transceiver hardware.

<span id="page-35-4"></span>**5.1.4.8 SPI Driver / SPI Handler**

nected via SPI busses.

dog, I/O ASICs).

Interface.

• It also provides the required mechanism to configure the on chip SPI peripheral.

The DIO Driver provides services for reading and writing to/from (DIO Channels (Pins),

The DIO Driver works on pins and ports which are configured by the PORT driver for

For this reason, there is no configuration and initialization of this port structure in the

The ECU Manager module is a basic software module that manages common aspects

Its responsibility is to arbitrate mode requests from application layer SW-Cs or other BSW modules based on simple rules, and perform actions based on the arbitration

• Organizes mode handling and mode related interaction of SW-Cs and the BSW

37 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

• Configures the ECU for SLEEP and SHUTDOWN when requested.

• Initializes and de-initializes the OS, the SchM and the BswM as well as some

• Provides measurement values (current reading) to the SW.

of ECU states. Specifically, the ECU Manager module:

• Manages all wakeup events on the ECU.

• Monitors changes of the ECU state machine.

• Coordinates multi cores of an ECU.

basic software driver modules.

<span id="page-36-0"></span>**5.1.4.9 DIO and Port Driver / Handler**

DIO Ports, DIO Channel Groups).

this purpose.

DIO Driver.

<span id="page-36-1"></span>**5.1.4.10 ADC Driver**

<span id="page-36-2"></span>**5.1.4.11 ECU State Manager**

<span id="page-36-3"></span>**5.1.4.12 BSW Manager**

modules.

<span id="page-36-4"></span>**5.1.4.13 Autosar OS**

result.

• Manages the scheduling of tasks and events.

<span id="page-37-0"></span>**5.2 Failure Modes**

general scope of AUTOSAR.

<span id="page-37-1"></span>**5.2.1 HW Failure Modes**

<span id="page-37-2"></span>**5.2.2 SW Failure Modes**

detailed here in this AUTOSAR context.

For details see ISO 26262-5:2018(E) ANNEX B and D [\[1\]](#page-72-2).

exchange", "timing & control flow", "data processing" (see [Table](#page-38-1) [5.1\)](#page-38-1).

• Manages the data flow between different tasks.

• Provides features for monitoring and error handling.

• Controls protection features (timing protection/memory protection).

1. random hardware failures that can occur unpredictably during the lifetime of a

2. systematic failures which are related in a deterministic way to a certain cause, that can only be eliminated by a change of the design or of the manufacturing

process, operational procedures, documentation or other relevant factors.

Note: The focus in this chapter will be on systematic software failures because of the

HW failure modes are not part of SW safety analysis. Therefore they are not further

For reference of software failure modes see ISO 26262-6:2018(E) Annex D [\[1\]](#page-72-2). To handle the results and reduce duplicate entries in the analysis results, the failure modes are clustered into 4 categories - "data integrity, initialization & configuration data", "data

38 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

ISO 26262 [\[1\]](#page-72-2) distinguishes between two different causes for failures:

hardware element and that follow a probability distribution, and

> **Timing & Control Flow**

**Data Processing**

**Potential Cause(s) of Failure**

**ization & Configuration Data**

**Data Exchange**

x

x

**Data Integrity**

x x

**Memory Initial-**

<span id="page-38-1"></span>**Generic Failure Modes**

Corruption of memory content

data can be already corrupted

Corruption of transmitted data

early or late, incorrect frequency

<span id="page-38-0"></span>**5.2.2.1 Data Integrity**

code).

**tion and configuration data**.

Aspect "DataIntegrity: simple memory corruption

Aspect "Init&ConfigData" already applied initialization can be corrupted on e.g. the peripheral or the configuration "source"

Memory partitioning fault x Memory access fault x

not data in RAM but "transmitted data" disturbed on the wire or

Execution timing incorrect, executes too slow or too fast or too

while transmission between SW elements (via RTE)

Incorrect addressing of transmitted data x Blocking access to a communication channel x

Delay of transmitted data x Inconsistency of transmitted data x Incorrect transmitted data value (above or below range) x Incorrect sequence of transmitted data x Insertion of transmitted data x Masquerade of transmitted data x Missing transmitted data / Loss of transmitted data x Repetition of transmitted data x

Erroneous data processing (SW logic failure) x

**Table 5.1: Overview of Failure Mode Clustering**

Data Integrity summarizes all failure modes related to corrupted **memory** or **initializa-**

**Data Integrity - Memory** covers all failure modes considering corruption of software data at one particular memory address (register, global or static variables, and program

**Data Integrity - Initialization & Configuration Data** also covers specific configuration

39 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

data that is not applied at all or misapplied to e.g. a peripheral.

Incomplete execution due to unexpected termination x

No execution x Non-terminating calculation x

<span id="page-39-0"></span>**5.2.2.2 Data Exchange**

SW-C to SW-C messages via RTE.

<span id="page-39-1"></span>**5.2.2.3 Timing & Control Flow**

<span id="page-39-2"></span>**5.2.2.4 Data Processing**

quirements within this document.

AUTOSAR specification (see [chapter](#page-69-0) [6\)](#page-69-0).

not relevant in regard to the analyzed requirement.

wrong implementation of any algorithms, filters etc.

<span id="page-39-3"></span>**5.3 Software Aspects and Potential Failure Modes**

quence order.

Data Exchange covers all failure modes considering data transmission between sender

Note: The initial physical (CAN/FlexRay) Bus based meaning is extended onto the VFB of AUTOSAR. Therefore, it covers in this view also intra-ECU communication, meaning

Timing and Control Flow cover all failure modes considering execution timing and se-

Data Processing covers all failure modes considering logical software failures like e.g.

Currently no pure software safety requirements are derived from ECU-level safety re-

The following failure mode assignment is based on the clustering described in [subsection](#page-37-2) [5.2.2.](#page-37-2) For all listed ECU level requirements potential failure modes are identified and some related, often implemented safety measures are shown. This overview shall illustrate the relation of failure modes and safety measures as well as usage of safety measures in a safety concept. Furthermore a mapping to specified AUTOSAR safety measures is included. For details how to use these AUTOSAR mechanisms see [\[3\]](#page-72-4). Those points with no mapping to existing AUTOSAR mechanisms or with identified limitations could be used to identify topics for further possible improvement of

Note: If the following tables include a n/a entry this means that the selected aspect is

Note: The following analysis result is structured according to the related input signal. Therefore, the IDs of linked ECU level requirements are not following a strict order.

40 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

Here only software safety mechanisms for certain failure modes are described.

and receiver (Intra-ECU: SWC, BSW, CDD (Inter-ECU: SWC))

**Safety Measures AUTOSAR**

1. ECC(random HW faults, no protection against SW failures) 2. CRC (detect modification of the source data or even of the applied configuration in the Peripheral)

3. Duplication of the source configuration data(compare it before it will be applied)

4. HW-supported protection mechanisms (MPU, MMU, register protection): protection

internal watchdog • direct reset • "top level interrupt" which cannot be blocked by "locked interrupts" (machine dependent) external watchdog direct reset

against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

**Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

WdgM

<span id="page-40-0"></span>**5.3.1 Analysis of ECU02 - The correct transformation of CAN BUS CAN\_CL15**

**Rational/ Failure Mode Example**

initialization or unwanted re-configuration of HW will lead to unpredictable CAN HW behavior

o n/a n/a n/a

unexpected long/ often locked interrupts or wrong interrupt prioritization can lead to "ignored" CAN "data available"

triggers Polling mode: The poll frequency/ timing can be affected by wrong OS scheduling/task prioritization configuration, unexpected preemption etc.

5

41 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

x Interrupt mode:

**to the logical CL15\_01 message shall be ensured.**

**Data Processing**

o n/a n/a n/a

<span id="page-40-1"></span>**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

x Wrong/missing

**Initialization & Configuration Data**

**Data Integrity**

**Mechanisms**

**Mechanisms**

E2E MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary)

**Safety Measures AUTOSAR**

**Safety Measures AUTOSAR**

1. ECC(random HW faults, no SW feature) 2. MPU, MMU (protect against unwanted writing)

3. E2E protection(detect modification of data) Note: routing here up to the SW-C would mean to apply E2E protection wrapper not COM callouts (if BSW has lower ASIL than required for the protected data)

4

**Table 5.2: Analysis of ECU02**

<span id="page-41-0"></span>**5.3.2 Analysis of ECU03 - The correct routing of the CL15\_01 message through**

**to be extracted and provided to the application-SWCs properly.**

**the AUTOSAR BSW/RTE shall be ensured. The signal CL15\_01.CL15ON is**

**Rational/ Failure Mode Example**

RTE modules interfere with each other and filter/ translate/modify common data. This implies storing the data (registers, stack etc.) which makes them (illegally) accessible also from outside the COM

stack.

5

42 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Rational/ Failure Mode Example**

o n/a n/a n/a

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

**Initialization & Configuration Data**

<span id="page-41-1"></span>**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

x Several COM stack &

**Data Processing**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Data Integrity**

**Mechanisms**

WdgM CRC lib

CRC via COM stack (only if BSW is developed for same ASIL), E2E protection via E2E lib, Data repetition via COM stack (only if BSW is developed for same ASIL)

WdgM OS-Timing protection (Weakness1: a "trusted" BSW can overrun/ disable such mechanisms by accident Weakness2: OS-timing protection potentially not fully sufficient from ISO 26262 [\[1\]](#page-72-2) perspective)

**Safety Measures AUTOSAR**

1. WdgM (maybe to check whether initialization took place only once) 2. CRC inside configuration source data to check their integrity (not enforced by AUTOSAR, feedback mechanism

missing) 3. ECC(random HW faults, no protection against SW failures)

1. Checksum for the Message/Signal (as part of the data but not the CAN CRC), 2. Message repetition,

3. Message counter, 4. E2E protection

1. WdgM (Wdg Trigger interfaces weak, every code part in BSW can re-trigger unintended 2. OS-Timing protection

(ComStack integrated "data deadline monitoring" with limitation)

3. Proprietary OS "safety" extensions that grant freedom from interference also

on BSW.

Faults can be detected by E2E protection

4

**Rational/ Failure Mode Example**

initialization or unwanted re-configuration of CanDrv, CanIf, PduR,

message could take

scheduling of Can Drv, PduR, Com, RTE

x Extraction of the

fail

here

**Table 5.3: Analysis of ECU03**

43 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

signal from the bit stream in BSW can

RTE data conversion/ filtering is not used

COM

place.

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

x Wrong/missing

**Data Processing**

x Corruption of the

x Wrong/missing

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

Message/Signal (as part of the data but not the CAN CRC), 2. Message repetition,

3. Message counter, 4. E2E protection

**Safety Measures AUTOSAR**

**Mechanisms**

**Mechanisms**

CRC via COM stack (only if BSW is developed for same ASIL), E2E protection via E2E lib, Data repetition via COM stack (only if BSW is developed for same ASIL)

<span id="page-43-0"></span>**5.3.3 Analysis of ECU27 - The transmission of CL15\_01.CL15ON between**

**Rational/ Failure Mode Example**

**sender and receiver must be ensured (ASIL B).**

**Data Processing**

o n/a n/a n/a

o n/a n/a n/a x 1. Checksum for the

**Table 5.4: Analysis of ECU27**

<span id="page-43-1"></span>**5.3.4 Analysis of ECU04 - The ECU shall detect any potential communication**

**faults affecting the signal CL15ON that could lead to a violation of the**

**Rational/ Failure Mode Example**

o n/a n/a n/a

o n/a n/a n/a

**Timing & Control Flow**

<span id="page-43-2"></span>**Potential Cause(s) of Failure**

**Data Exchange**

**Initialization & Configuration Data**

**safety goal.**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

o n/a n/a n/a

o n/a n/a n/a

5

44 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

o n/a n/a n/a

<span id="page-43-3"></span>**Potential Cause(s) of Failure**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Data Integrity**

**Mechanisms**

WdgM OS-Timing protection (Weakness1: a "trusted" BSW can overrun/ disable such mechanisms by accident Weakness2: OS-timing protection potentially not fully sufficient from ISO 26262 [\[1\]](#page-72-2) perspective)

**Safety Measures AUTOSAR**

WdgM (WdgTrigger interfaces weak, everybody in BSW can re-trigger unintended)

OS-Timing protection Weakness: "trusted" SW can overrun/ disable such mechanisms by accident. Proprietary OS "safety" extensions that grant freedom from interference also on

Review, tests n/a

BSW.

4

**Rational/ Failure Mode Example**

be "not executed" or executed with the wrong timing

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

x The diagnostics can

x For example the

faults)

**Table 5.5: Analysis of ECU04**

45 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

diagnostic function implementation could fail(not catch the

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

SW-C level to discover "latent disturbance" (e.g. stack issues) Reading the signal through ADC and DIO and compare the

results

register.

in Interrupt Mode (if supported by the µC) so the user will be notified on each change.

Background "poll state changes just to check whether interrupts are "lost" Pin reading can be used in polling mode=> Supervision of the timing/read frequency needs to be done by WdgM or

OS SC3

features(supervise the "reader SW-C" synch between update rate and reading frequency)

"Write protection" against unwanted "PinSet" or "pin Reconfigre"(direction in<->out, Pull-up/ down...) is not provided by AUTOSAR "detection" can be done proprietary e.g. by CRC of the config

**Mechanisms**

No special AUTOSAR mechanism needed only "basics of MCAL"

No special AUTOSAR mechanism needed only "basics of MCAL"

<span id="page-45-0"></span>**5.3.5 Analysis of ECU06 - The correct reading of the HW\_LB\_OFF input shall**

o n/a n/a n/a

5

46 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

o n/a n/a n/a x Pin can be configured

**Rational/ Failure Mode Example**

**be ensured.**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

x Multiple reading on

<span id="page-45-1"></span>**Potential Cause(s) of Failure**

**Initialization & Configuration Data**

**Data Integrity**

**Mechanisms**

n/a

**Safety Measures AUTOSAR**

implementations in DIO, and the upper layers (correct hand shake) can ensure that the data processing of each module and the RAM content itself is consistent ReadChannel( ) + ReadGroup( ) and compare the appropriate Pin status to ensure correct reading in DIO

4

**Table 5.6: Analysis of ECU06**

47 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Rational/ Failure Mode Example**

x Proprietary

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

1. ECC(random HW faults, no protection against SW failures) 2. CRC (detect modification of the source data or even of the applied configuration in the peripheral)

3. Duplication of the source configuration data(compare it before it will be applied)

4. HW-supported protection mechanisms (MPU, MMU, register protection): protection

against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

**Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

<span id="page-47-0"></span>**5.3.6 Analysis of ECU07 - The correct configuration of the HW\_LB\_OFF input**

**Rational/ Failure Mode Example**

initialization or unwanted re-configuration of HW will lead to unpredictable HW PIN/PORT behavior

o n/a n/a n/a

**Table 5.7: Analysis of ECU07**

48 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

o n/a n/a n/a

o n/a n/a n/a

**port and pin shall be ensured.**

**Timing & Control Flow**

x Wrong/missing

**Data Processing**

o n/a n/a n/a

**Data Exchange**

<span id="page-47-1"></span>**Potential Cause(s) of Failure**

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

1. ECC(random HW faults, no protection against SW failures) 2. CRC (detect modification of the source data or even of the applied configuration in the peripheral)

3. Duplication of the source configuration data(compare it before it will be applied)

4. HW-supported protection mechanisms (MPU, MMU, register protection): protection

against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

**Mechanisms**

E2E MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary)

<span id="page-48-0"></span>**5.3.7 Analysis of ECU08 - The correct transformation of the HW\_LB\_OFF input**

**Rational/ Failure Mode Example**

**to the logical LB\_OFF signal shall be ensured.**

**Data Processing**

x The pre-condition for

o n/a n/a n/a

a correct

the HW

transformation (well working HW) is a correct initialization and configuration of

o n/a n/a n/a

**Table 5.8: Analysis of ECU08**

49 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

o n/a n/a n/a

o n/a n/a n/a

**Timing & Control Flow**

<span id="page-48-1"></span>**Potential Cause(s) of Failure**

**Data Exchange**

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

**Safety Measures AUTOSAR**

**Mechanisms**

ECC(random HW

MPU(protect against unwanted writing

faults)

**Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary)

<span id="page-49-0"></span>**5.3.8 Analysis of ECU09 - The correct routing of LB\_OFF through the AUTOSAR**

**Rational/ Failure Mode Example**

RTE modules interfere with each other and filter/ translate/modify common data. This implies storing the data (registers, stack etc.)which makes

(illegally)accessible also from outside the

o n/a n/a n/a

o n/a n/a n/a

o n/a n/a n/a

them

I/O stack.

o n/a n/a n/a

**Table 5.9: Analysis of ECU09**

<span id="page-49-1"></span>**5.3.9 Analysis of ECU10 - The ECU shall detect potential faults affecting LB\_**

**Rational/ Failure Mode Example**

**OFF that could lead to a violation of the safety goal.**

**Data Processing**

o n/a n/a n/a

o n/a n/a n/a

5

50 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

o n/a n/a n/a

**BSW/RTE shall be ensured.**

**Timing & Control Flow**

x Several I/O stack &

**Data Processing**

**Data Exchange**

<span id="page-49-2"></span>**Potential Cause(s) of Failure**

**Initialization & Configuration Data**

<span id="page-49-3"></span>**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Data Integrity**

**Mechanisms**

WdgM OS-Timing protection (Weakness1: a "trusted" BSW can overrun/ disable such mechanisms by accident Weakness2: OS-timing protection potentially not fully sufficient from ISO 26262 [\[1\]](#page-72-2) perspective)

**Safety Measures AUTOSAR**

1. WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended) 2. OS-Timing protection with limitation

3. Proprietary OS "safety" extensions that grant freedom from interference also

Review, tests n/a

on BSW.

4

**Rational/ Failure Mode Example**

be "not executed" or executed with the wrong timing

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

x The diagnostics can

x For example the

faults)

**Table 5.10: Analysis of ECU10**

51 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

diagnostic function implementation could fail (not catch the

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

Details see ECU26 Details see

Watchdog, HW-timer based mechanisms.

ECU26

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended), OS\_Timing protection Weakness: a "trusted" BSW can overrun/ disable such mechanisms by accident

1. ECC(random HW

2. CRC checks, data duplication, Plausibility checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

faults),

**Mechanisms**

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

<span id="page-51-0"></span>**5.3.10 Analysis of ECU12 - The Application-SWC shall determine the LB\_OFF**

**Rational/ Failure Mode Example**

is ensured by the previous requirements and mechanisms, Data Integrity of SW-C private data can still be affected

o n/a n/a n/a

exchange is ensured by previous requirements and mechanisms (CL15ON comes in vertical from BSW), horizontal (RTE) can be affected details see ECU26

mechanisms that rely on proper interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do

x Correct vertical data

x Timing protection

that)

5

52 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**and CL15ON status as specified.**

**Timing & Control Flow**

x Data Integrity in BSW

**Data Processing**

<span id="page-51-1"></span>**Potential Cause(s) of Failure**

**Data Exchange**

**Initialization & Configuration Data**

**Data Integrity**

**Mechanisms**

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended)

**Mechanisms**

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

**Safety Measures AUTOSAR**

**Safety Measures AUTOSAR**

1. ECC(random HW

2. CRC checks, data duplication, plausibility checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

faults),

2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

4

**Table 5.11: Analysis of ECU12**

<span id="page-52-0"></span>**5.3.11 Analysis of ECU13 - The Application-SWC shall evaluate the light request**

**conditions based on LB\_OFF and CL15ON and their timing as specified.**

**Rational/ Failure Mode Example**

is ensured by the previous requirements and mechanisms, Data Integrity of SW-C private data can still be affected

o n/a n/a n/a 5

53 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Rational/ Failure Mode Example**

x 1. Review, tests,

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

**Initialization & Configuration Data**

<span id="page-52-1"></span>**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

x Data Integrity in BSW

**Data Processing**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Data Integrity**

**Mechanisms**

ECU26

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigge unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/ disable such mechanisms by accident

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended)

**Safety Measures AUTOSAR**

details see ECU26 details see

Watchdog, HW-timer based mechanisms.

2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. Counter/Key based

controlFlow monitoring

4

**Rational/ Failure Mode Example**

exchange (RTE) can be affected details see ECU26

mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do

x 1. Review, tests,

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

x Horizontal data

x Timing protection

that)

**Table 5.12: Analysis of ECU13**

54 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

Details see ECU26 Details see

Watchdog, HW-timer based mechanisms.

ECU26

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/ disable such mechanisms by accident

1. ECC(random HW

2. CRC checks, data duplication, plausibility checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

faults),

**Mechanisms**

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

<span id="page-54-0"></span>**5.3.12 Analysis of ECU14 - The Application-SWC shall set or reset the light on**

**continuously for more than 200ms.**

**Timing & Control Flow**

x Data integrity in BSW

**Data Processing**

<span id="page-54-1"></span>**Potential Cause(s) of Failure**

**Data Exchange**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**command (Lights\_ON) based on the LB\_OFF and CL15ON evaluation results or if any fault is detected - set the light on command, if a communication fault of CL15\_01 message is detected continuously for more than 200ms or set the light on command, if a fault on LB\_OFF is detected**

> **Rational/ Failure Mode Example**

is ensured by the previous requirements and mechanisms, data integrity of SW-C private data can still be affected

o n/a n/a n/a

that)

5

55 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

exchange (RTE) can be affected details see ECU26

mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do

x Horizontal data

x Timing protection

**Mechanisms**

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended)

**Mechanisms**

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection

**Safety Measures AUTOSAR**

**Safety Measures AUTOSAR**

1. ECC(random HW

2. CRC checks, data duplication, plausibility checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

faults),

2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

4

**Table 5.13: Analysis of ECU14**

<span id="page-55-0"></span>**5.3.13 Analysis of ECU15 - The Application-SWC shall activate both daytime**

**uously for 200ms (read\_current\_L, read\_current\_R).**

**Data Processing**

**running lights (DRL\_ON) if a failure of both LB bulbs is detected contin-**

**Rational/ Failure Mode Example**

is ensured by the previous requirements and mechanisms, data integrity of SW-C private data can still be affected

o n/a n/a n/a 5

56 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Rational/ Failure Mode Example**

x 1. Review, tests,

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

**Initialization & Configuration Data**

<span id="page-55-1"></span>**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

x Data integrity in BSW

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Data Integrity**

**Mechanisms**

ECU26

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection - Weakness: a "trusted" BSW can overrun/ disable such mechanisms by accident

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended)

**Safety Measures AUTOSAR**

Details see ECU26 Details see

Watchdog, HW-timer based mechanisms.

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

4

**Rational/ Failure Mode Example**

exchange (RTE) can be affected details see ECU26

mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do

The SW-C can rely on a frequent and guarantied "Runnable call/execution" => counts the timing then derived from it

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

x Horizontal data

x Timing protection

that),

x The SW-C internal realization can contain systematic

faults

**Table 5.14: Analysis of ECU15**

57 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

Configuration parameter

at least a "netime" execution of the cmd

API

o n/a n/a n/a

**Mechanisms**

CRC-Lib

WdgM

<span id="page-57-0"></span>**5.3.14 Analysis of ECU16 - The correct powering of the bulbs according to the**

**mand.**

<span id="page-57-1"></span>**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

o n/a n/a n/a x CRC check of the

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Lightsreqest and the specification are to be signaled via set\_pwm com-**

**Rational/ Failure Mode Example**

o n/a n/a n/a x Watchdog to ensure

**Table 5.15: Analysis of ECU16**

58 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Safety Measures AUTOSAR**

1. ECC(random HW faults, no protection against SW failures) 2. CRC (detect modification of the source data or even of the applied configuration in the Peripheral)

3. Duplication of the source configuration data(compare it before it will be applied)

4. HW-supported protection mechanisms (MPU, MMU, register protection): protection

Internal watchdog • direct reset • "top level interrupt" which cannot be blocked by "locked interrupts" (machine dependent) External watchdog direct reset

against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

**Mechanisms**

E2E MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

WdgM

<span id="page-58-0"></span>**5.3.15 Analysis of ECU 29 - The correct transformation of the logical PWM-l-**

**Rational/ Failure Mode Example**

initialization or unwanted re-configuration of HW will lead to unpredictable SPI HW behavior

o n/a n/a n/a

unexpected long/ often locked interrupts or wrong interrupt prioritization can lead to "ignored" SPI "data available"

triggers Polling mode: The poll frequency/ timing can be affected by wrong OS scheduling/task prioritization configuration, unexpected preemption etc.

5

59 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

x Interrupt mode:

**Signal to the SPI BUS message shall be ensured.**

**Data Processing**

o n/a n/a n/a

<span id="page-58-1"></span>**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

x Wrong/missing

**Initialization & Configuration Data**

**Data Integrity**

**Mechanisms**

**Mechanisms**

n/a

WdgM CRC lib

**Safety Measures AUTOSAR**

**Safety Measures AUTOSAR**

Read the SPI output back in "LoopBack

Mirror The SPI Output Define a protocol that requires an answer from the receiver (received "Bit" and "answer the cmd")

1. WdgM (maybe to check whether initialization took place only once) 2. CRC inside configuration source data to check their integrity(not enforced by AUTOSAR, feedback mechanism

3. ECC(random HW faults, no protection against SW failures)

missing)

mode"

4

**Table 5.16: Analysis of ECU29**

<span id="page-59-0"></span>**5.3.16 Analysis of ECU17 - The correct routing of the set\_pwm request to the**

**Rational/ Failure Mode Example**

modules interfere with each other and filter/translate/modify common data. This implies storing the data (registers, stack etc.)which makes

(illegally)accessible also from outside the direct data flow

re-configuration of Spi

o n/a n/a n/a

5

60 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

initialization or unwanted

them

Drv

**Rational/ Failure Mode Example**

o n/a n/a n/a

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**uC SPI output shall be ensured.**

**Timing & Control Flow**

x The CDD and SpiDrv

x Wrong/missing

**Data Processing**

**Data Processing**

**Initialization & Configuration Data**

<span id="page-59-1"></span>**Potential Cause(s) of Failure**

**Data Exchange**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Data Integrity**

**Mechanisms**

doesn't specify WdgM usage inside BSW, each watch point would have to be added project specifically; this is the opposite of a re-usable generic BSW. Therefore an "activity/ update" counter mechanism potentially has to be part of the transmitted content

n/a

**Safety Measures AUTOSAR**

Watchdog AUTOSAR

HW protection of the µC no specific AUTOSAR feature available because MPU usage in BSW not specified

4

**Rational/ Failure Mode Example**

scheduling of SpiDrv

x A Pin usually used as CS Pin can by modified by accident as part of an illegal DIO "request" or even more worse by direct access to the Port/Pin

**Table 5.17: Analysis of ECU17**

61 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

x Wrong/missing

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

1. ECC(random HW

2. CRC checks, data duplication, plausibility checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different

Details see 5.2.26 Analysis of ECU26

Watchdog, HW-timer based mechanisms.

faults),

**Mechanisms**

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

Details see 5.2.26 Analysis of ECU26

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/ disable such mechanisms by accident

<span id="page-61-0"></span>**5.3.17 Analysis of ECU20 - When the bulbs are powered, the Application-SWC**

**Rational/ Failure Mode Example**

is ensured by the previous requirements and mechanisms, data integrity of SW-C private data can still be affected

o n/a n/a n/a

that),

5

62 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

exchange (RTE) can be affected details see ECU26

mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do

The SW-C can rely on a frequent and guarantied "Runnable call/execution" => counts the timing then derived from it

x Horizontal data

x Timing protection

**shall evaluate the status of the bulbs.**

**Data Processing**

**Timing & Control Flow**

x Data Integrity in BSW

<span id="page-61-1"></span>**Potential Cause(s) of Failure**

**Data Exchange**

**Initialization & Configuration Data**

**Data Integrity**

**Mechanisms**

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended)

**Mechanisms**

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

**Safety Measures AUTOSAR**

**Safety Measures AUTOSAR**

1. ECC(random HW

2. CRC checks, data duplication, plausibility checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

faults),

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

4

x The SW-C internal realization can contain systematic

faults

**Table 5.18: Analysis of ECU20**

<span id="page-62-0"></span>**5.3.18 Analysis of ECU30 - When the bulbs are powered, the Actuator-SWC**

**shall read and provide the status of the bulbs (read\_current\_L, read\_**

**Rational/ Failure Mode Example**

is ensured by the previous requirements and mechanisms, data integrity of SW-C private data can still be affected

o n/a n/a n/a 5

63 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Rational/ Failure Mode Example**

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

**Initialization & Configuration Data**

**current\_R).**

**Data Exchange** **Timing & Control Flow**

x Data integrity in BSW

**Data Processing**

<span id="page-62-1"></span>**Potential Cause(s) of Failure**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Data Integrity**

**Mechanisms**

ECU26

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/ disable such mechanisms by accident

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended)

**Safety Measures AUTOSAR**

Details ECU26 Details see

Watchdog, HW-timer based mechanisms.

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

4

**Rational/ Failure Mode Example**

exchange (RTE) can be affected. Details see ECU26

mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do

The SW-C can rely on a frequent and guarantied "Runnable call/execution" => counts the timing then derived from it

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

x Horizontal data

x Timing protection

that),

x The SW-C internal realization can contain systematic

faults

**Table 5.19: Analysis of ECU20a**

64 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

1. ECC(random HW faults, no protection against SW failures) 2. CRC (detect modification of the source data or even of the applied configuration in the peripheral)

3. Duplication of the source configuration data(compare it before it will be applied)

4. HW-supported protection mechanisms (MPU, MMU, register protection): protection

1. Checksum for the message/signal (as part of the data but not the CAN CRC), 2. Message repetition,

3. Message counter, 4. E2E protection

against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

**Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

CRC via COM stack (only if BSW is developed for same ASIL), E2E protection via E2E lib, Data repetition via COM stack (only if BSW is developed for same ASIL)

<span id="page-64-0"></span>**5.3.19 Analysis of ECU21 - Detected faults shall be signaled via CAN BUS LB-**

**Rational/ Failure Mode Example**

initialization or unwanted re-configuration of HW will lead to unpredictable CAN HW behavior

message could take

o n/a n/a n/a

o n/a n/a n/a

place.

**Table 5.20: Analysis of ECU21**

65 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Failure.**

<span id="page-64-1"></span>**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

x Wrong/missing

**Data Processing**

x Corruption of the

o n/a n/a n/a

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

details see ECU26 details see

Watchdog, HW-timer based mechanisms.

ECU26

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended) OS\_Timing protection-Weakness: a "trusted" BSW can overrun/ disable such mechanisms by accident

1. ECC(random HW

2. CRC checks, data duplication, plausibility checks, 3. MPU(protect SW-C against unwanted writing by other SW-C, protection against write access by "trusted" BSW NOT SPECIFIED by AUTOSAR), 4. divers SW-C designs (2xSW-C with own internal data but different implementation)

faults),

**Mechanisms**

CRC-Lib (automatic generated and triggered checks are not supported by AUTOSAR), Memory protection,

<span id="page-65-0"></span>**5.3.20 Analysis of ECU23 - The Actuator-SWC shall initiate a diagnosis of each**

<span id="page-65-1"></span>**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

x Data integrity in BSW

**Data Processing**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**element of the bulb health measurement path and evaluate the results.**

**Rational/ Failure Mode Example**

is ensured by the previous requirements and mechanisms, data integrity of SW-C private data can still be affected

o n/a n/a n/a

that),

5

66 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

exchange (RTE) can be affected details see ECU26

mechanisms that rely on proper Interrupt handling are weak against "accidental" disabled interrupts (Trusted SW can do

The SW-C can rely on a frequent and guarantied "Runnable call/execution" => counts the timing then derived from it

x Horizontal data

x Timing protection

**Mechanisms**

WdgM (Wdg Trigger interfaces weak, everybody in BSW can re-trigger unintended)

**Mechanisms**

MPU(protect against unwanted writing, NOT SPECIFIED by AUTOSAR on BSW)

**Safety Measures AUTOSAR**

**Safety Measures AUTOSAR**

ECC(random HW

MPU(protect against unwanted writing), Data duplication in/on MCAL routing through two different channels (BSW and CDD) and result comparison on receiver side, data injection into ADC => eadout=>routing=> comparison against expected value

faults)

1. Review, tests, 2. divers SW-C designs (2xSW-C with own internal data but different implementation), 3. counter/key based control flow monitoring

4

x The SW-C internal realization can contain systematic

faults

**Table 5.21: Analysis of ECU23**

<span id="page-66-0"></span>**5.3.21 Analysis of ECU24 - The correct routing of bulb health measurement**

**values read\_current\_L, read\_current\_R through the AUTOSAR BSW/RTE**

**Rational/ Failure Mode Example**

modules & RTE interfere with each other and filter/ translate/modify common data. This implies storing the data (registers, stack etc.) which makes them (illegally) accessible also from outside the I/O stack.

o n/a n/a n/a

**Table 5.22: Analysis of ECU24**

67 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

o n/a n/a n/a

o n/a n/a n/a

o n/a n/a n/a

**Rational/ Failure Mode Example**

**Potential Cause(s) of Failure**

**Data Exchange**

**shall be ensured.**

**Data Exchange** **Timing & Control Flow**

x Several I/O stack

**Data Processing**

<span id="page-66-1"></span>**Potential Cause(s) of Failure**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Timing & Control Flow**

**Data Processing**

**Initialization & Configuration Data**

**Data Integrity**

**Safety Measures AUTOSAR**

1. ECC(random HW faults, no protection against SW failures) 2. CRC (detect modification of the source data or even of the applied configuration in the peripheral)

3. Duplication of the source configuration data(compare it before it will be applied)

4. HW-supported protection mechanisms (MPU, MMU, register protection...): protection against re-initialization 5. WdgM (maybe to check whether initialization took place only once)

Timing supervision WdgM

(currently not specified for BSW modules)

**Mechanisms**

MPU NOT inside BSW(BSW partitioning not specified, especially OS and MCAL require full rights, partitioned BSW implementations are proprietary) CRC-Lib

<span id="page-67-0"></span>**5.3.22 Analysis of ECU25 - The ADC-HW shall convert the measured current to**

**Rational/ Failure Mode Example**

initialization or unwanted re-configuration of HW will lead to unpredictable ADC HW behavior

o n/a n/a n/a

peripheral is actively triggered by SW

5

68 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

x Only relevant if the

**read\_current\_L, read\_current\_R**

**Timing & Control Flow**

x Wrong/missing

**Data Processing**

o n/a n/a n/a

<span id="page-67-1"></span>**Potential Cause(s) of Failure**

**Data Exchange**

**Initialization & Configuration Data**

**Data Integrity**

**Mechanisms**

HWTest Manager (currently not released yet) could control the activity, MCAL "HWself Test" Interfaces (currently not specified) could support the activity

Implementation currently only via Complex DeviceDriver and ECU HW\_ abstraction SW-C, controlled through Actuator-SW-C via AUTOSAR interfaces

**Mechanisms**

E2E protection via E2E lib

**Safety Measures AUTOSAR**

**Safety Measures AUTOSAR**

MessageCounter,

safe path through

MPU,

RTE

o n/a n/a n/a

o n/a n/a n/a

Use two independent ADCs and compare the results, do ADC self-diagnosis by sampling known data and compare against expected results trigger built in ADC HW self-diagnosis

4

x If e.g. an ADC is not

**Table 5.23: Analysis of ECU25**

<span id="page-68-0"></span>**5.3.23 Analysis of ECU26 - The correct data exchange (timing and content) be-**

**Rational/ Failure Mode Example**

**tween the SW-components shall be ensured.**

**Data Processing**

o n/a n/a n/a

o n/a n/a n/a x E2E protection,

**Table 5.24: Analysis of ECU26**

69 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

**Timing & Control Flow**

working well it will not report a valid bulb health state.

**Rational/ Failure Mode Example**

**Potential Cause(s) of Failure**

**Data Exchange** **Timing & Control Flow**

**Data Processing**

**Initialization & Configuration Data**

<span id="page-68-1"></span>**Potential Cause(s) of Failure**

**Data Exchange**

**Initialization & Configuration Data**

**Data Integrity**

**Memory**

**Data Integrity**

<span id="page-69-0"></span>**6 Conclusion**

cording to ISO 26262-6 [\[1\]](#page-72-2).

**MCAL**

SWCs as well as AUTOSAR RTE and BSWs.

TOSAR releases can support the requirements for FFI.

They are highlighted within the next subsection.

self-diagnosis (SW or HW driven)

**MPU usage in BSW**

guarantee FFI.

BSW).

MPU already on BSW level.

An unrestricted BSW must either

improvement within the current AUTOSAR release were identified.

The compliance with ISO 26262 [\[1\]](#page-72-2) requirements within an AUTOSAR context requires the fulfillment of freedom from interference (FFI) in case of mixed ASILs for application

Therefore, safety measures have to be identified to provide appropriate countermeasures for all FFI objects (timing and execution; memory; exchange of information) ac-

Within the example one of the aspects was to show by what means the existing AU-

In chapter "SW aspects and potential failure modes" of this document, an exemplary analysis of required safety measures and already existing safety measures by AU-TOSAR was shown. However, based on this example, several points for potential

<span id="page-69-1"></span>**6.1 Potential Safety Improvement for Future AUTOSAR Releases**

The following aspects are worth to be considered in following AUTOSAR Releases.

The API should be extended in a generic way to support µC/peripheral specific HW

The specification shall be extended by a check of the applied configuration (already assigned to the HW peripheral) against reference configuration data (e.g. from NVM).

Diagnostics for HW configuration, e.g. read back of configuration registers, are currently not supported by the MCAL, but are needed for technical safety measures.

The current BSW specification does not define detailed measures how to utilize an

Potential risk: A fault in BSW can trigger unwanted Wdg activities and therefore the WdgM would be no longer independent. It is then not usable anymore as measure to

• Be developed accordingly to the highest required ASIL of the Appl. SW or

• Be implemented in a way that guarantees FFI. (e. g. allows usage of an MPU in

70 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

The BSW Distribution in Safety Systems (see [\[4\]](#page-72-5) chapter 3 "BSW Distribution in Safety

A consequently applicable concept for partitioning in all levels of granularity is required,

Currently, no AUTOSAR requirements exist which demand to use timing supervision or control flow monitoring points in BSW components. The usage of WdgM in BSW modules is not specified by the AUTOSAR specification. It is not forbidden but also not mandatory, so "out of the box" generic BSW stacks cannot be configured to use such a feature. Applying the WdgM for that purpose means a modification of BSW in each single application. Re-usable SW should provide this out of the box and configurable

Call by reference APIs (COMStack) require access to the source/target data location

Principle API design weakness requires project specific consideration, and therefore

In principle it is required to support the proposed mechanisms mentioned in ISO 26262- 6:2018(E) Annex D "Freedom from interference between software elements" [\[1\]](#page-72-2) con-

71 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

even though e.g. sender/receiver are ASIL-X and COM is QM.

sidering mixed criticality parts in AUTOSAR SW-Cs, RTE and BSW.

Systems) provides a kind of work-around but no generic "built-in" solution.

(horizontal, vertical or both).

**Timing supervision of BSW**

to specific conditions

**API definition rules**

potentially proprietary extensions.

Short circuit

<span id="page-71-0"></span>**7 Abbreviation/Glossary**

Abbreviation Translation (German) Explanation/Comment ADC Analog-Digital Converter

BCU Body Control Unit

ASIL Automotive Safety Integrity Level

BSW Basic Software Components CAN Controller Area Network DRL German "Tagfahrlicht" Daytime Running Light DIO Digital Input/Output ECU Electronic Control Unit FLM Front Light Management FS Functional Safety

FSC Functional Safety Concept FTT German "Fehlertoleranzzeit" Fault Tolerance Time

LB German "Abblendlicht" The Function Low Beam

HW Hardware

LS Light Switch oc/sc Open circuit/

OS Operating System QM Quality Management RTE Runtime Environment SPI Serial Peripheral Interface SWC Software Component VFB Virtual Function Bus

Head Light German "Scheinwerfer" The physical part of head lights High Beam German "Aufblendlicht/Fernlicht" The Function High Beam HWA Hardware Abstraction

OEM Original Equipment Manufacturer

72 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

<span id="page-72-0"></span>**8 References**

<https://www.iso.org>

<span id="page-72-3"></span>[2] Layered Software Architecture

<span id="page-72-5"></span>[4] Guide to BSW Distribution

<span id="page-72-1"></span>**8.1 Input documents & related standards and norms**

<span id="page-72-2"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

73 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-72-4"></span>[3] Overview of Functional Safety Measures in AUTOSAR AUTOSAR\_CP\_EXP\_FunctionalSafetyMeasures

AUTOSAR\_CP\_EXP\_BSWDistributionGuide

<span id="page-73-0"></span>**9 Figures and Tables**

[2.1 Front Light Management and System Overview](#page-7-1) . . . . . . . . . . . . . . . 8 [2.2 Preliminary Architecture Front Light Management](#page-9-1) . . . . . . . . . . . . . . 10

[2.1 Operating Elements and Functional Behavior](#page-8-1) . . . . . . . . . . . . . . . . 9 [2.2 Interfaces of FLM ECU](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.1 Summary of Technical System Safety Requirements](#page-18-2) . . . . . . . . . . . . 21 [4.1 Requirements on ECU Level](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.1 Overview of Failure Mode Clustering](#page-38-1) . . . . . . . . . . . . . . . . . . . . . 39 [5.2 Analysis of ECU02](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [5.3 Analysis of ECU03](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [5.4 Analysis of ECU27](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [5.5 Analysis of ECU04](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [5.6 Analysis of ECU06](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [5.7 Analysis of ECU07](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [5.8 Analysis of ECU08](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [5.9 Analysis of ECU09](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [5.10 Analysis of ECU10](#page-49-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [5.11 Analysis of ECU12](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [5.12 Analysis of ECU13](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [5.13 Analysis of ECU14](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [5.14 Analysis of ECU15](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [5.15 Analysis of ECU16](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [5.16 Analysis of ECU29](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [5.17 Analysis of ECU17](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [5.18 Analysis of ECU20](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [5.19 Analysis of ECU20a](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [5.20 Analysis of ECU21](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [5.21 Analysis of ECU23](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [5.22 Analysis of ECU24](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67

74 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase

[cused view\)](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [3.1 Functional Safety Architecture](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . 14 [3.2 Allocation of Functional Blocks to Preliminary Architecture](#page-18-1) . . . . . . . . . 19 [4.1 Block Diagram on ECU Level](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.1 Block Diagram on SW Architecture Level](#page-29-2) . . . . . . . . . . . . . . . . . . . 30 [5.2 SW Components and Involved AUTOSAR BSW Modules](#page-30-0) . . . . . . . . . 31 [5.3 SWC Communication-Diagram via RTE](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [5.4 Communication Channels via AUTOSAR BSW Modules](#page-33-1) . . . . . . . . . . 34

[2.3 Preliminary Architecture Front Light Management \(communication fo-](#page-10-2)

**List of Figures**

**List of Tables**

[5.23 Analysis of ECU25](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [5.24 Analysis of ECU26](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69

75 of 75 Document ID 641: AUTOSAR\_CP\_EXP\_SafetyUseCase