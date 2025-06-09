Explanation of Application

Engine Domain

**Document Change History**

Interfaces of the Powertrain

• No content changes

• No content changes

• No content changes

• No content changes

• Update Table of Contents

Interfaces

signals"

5

1 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

• Version update, No content changes

• Update of figures to reflect the latest definitions of Transmission - Engine

• Extension of chapter 3.1 by section "Consideration of the inertia in torque

5

• Remove obsolete Reference to Table of Application Interfaces and change to [\[1\]](#page-7-0)

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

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

**Document Identification No** 269

4

engine-transmission interfaces" modified

• Changed Document Status from Final to

• Chapter 3.5: Note to obsolete interfaces

• Figure 2: Torque Reserve concept with Fast and Slow torque requests: update

• Chapter 7: Correction of Correction of

• Chapter 5.2: Update of figure "Example of signal flow of gear signals during a

**–** Figure 1: Modification of "Torque at engine clutch" to "Torque at crankshaft

**–** More detailed description of section

• Chapter 6.3.6: Extension of the table by "Special rules for WP-TRSM specific

• Figure 4: Correction of the wrong Short Name PtEngTqCrksftMinFast =>

• Chapter 5.3.4 added: Timing- and Accuracy requirements to the signal "Engine Speed Including Start Stop",

necessary for transmission.

reduced by ancillary losses"

"Ancillary torque losses".

PtEngTqCluMinFast.

picture - but no content change

wrong Short Name of PtEngTqCrksftMinFast -> PtEngTqCluMinFast

single upshift or downshift".

• Chapter 6.3.6: "Special rules for

published

deleted

• Chapter 3.2:

signals".

5

2 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

• Update of figures

• Chapter 7 deleted

4

2018-10-31 4.4.0

AUTOSAR Release Management

• Chapters "Terminology - Torque within the Powertrain Domain" and "Overview

of AUTOSAR torque application interfaces" updated by new torque signals requested by WP-I-TRSM.

• Update Chapter "Appendix: Mapping Ports to Display Names - Powertrain Domain" according Sensor/Actuator Pattern Definitions. Keep elements from earlier AUTOSAR Releases inside.

Requirements to Torque Signals" and related figure removed and moved into description of related Interfaces in

• Integrate new interfaces / update existing interfaces for network representation of

• Chapter "Timing and Accuracy

• Chapter "Sensor/Actuator Design Pattern" moved to new document "AIDesignPatternsCatalogue"

engine & transmission interfaces

"Sensor/Actuator Design Pattern"

• New: chapter describing Sensor

• Splitting of document: Topic of

changes in AISpecification

new document [\[2\]](#page-7-1)

• Update w.r.t. to obsolete names etc. according to changes in AISpecification

Actuator Design Pattern

etc.

5

3 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

• Update of Chapter "Appendix: Mapping Ports to Display Names - Powertrain Domain" according to changes in

application interfaces model or patterns

Measurement and Calibration moved to

• Update w.r.t. to names etc. according to

• Updated/Rework of Chapter

AI-Tool

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Display names made consistent to

• Rule MCM390 added: Suffix should not

• Added: overview figures of different

• New: chapter about modeling aspects and automatic generation of display

• New: Mapping Ports to Display Names

AISpecification

exceed 3 char

names

torque interfaces

• Legal disclaimer revised

• Legal disclaimer revised

4

Administration • Initial release

4 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Purpose of this Document](#page-6-0) 7

[2 Related Documentation](#page-7-2) 8

[3 Description of Terms and Concepts](#page-8-0) 9

[4 Architecture Overview](#page-17-0) 18

[5 Description of Exemplary Software Components](#page-19-0) 20

[5.1 Powertrain Coordinator - PTC \(PtCoorr\)](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [5.2 Transmission System \(Trsm\)](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.3 Combustion Engine \(CmbEng\)](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [5.3.1 Engine Speed and Position \(EngSpdAndPosn\)](#page-21-1) . . . . . . . . . 22 [5.3.2 Engine Torque Mode Management \(EngTqModMngt\)](#page-21-2) . . . . . 22 [5.3.3 Combustion Engine: Miscellaneous \(CmbEngMisc\)](#page-21-3) . . . . . . 22

[5.3.4 Combustion Engine: Timing- and Accuracy requirements on](#page-22-0)

[5.4 Vehicle Motion relevant for Powertrain \(VehMtnForPt\)](#page-24-0) . . . . . . . . . . . 25 [5.4.1 Driver Request \(DrvReq\)](#page-24-1) . . . . . . . . . . . . . . . . . . . . . 25 [5.4.2 Accelerator Pedal Position \(AccrPedlPosn\)](#page-25-0) . . . . . . . . . . . 26 [5.4.3 Safety Vehicle Speed Limitation \(VehSpdLimnForSfty\)](#page-25-1) . . . . . 26 [5.4.4 Vehicle Motion \(Powertrain\): Miscellaneous \(VehMtnForPtMisc\)](#page-25-2) 26 [5.5 Powertrain: Miscellaneous \(PtMisc\)](#page-25-3) . . . . . . . . . . . . . . . . . . . . . 26

[6 Additional Information](#page-26-0) 27

[6.1 Differences between SW-Cs and ECUs](#page-26-1) . . . . . . . . . . . . . . . . . . . 27 [6.2 Functional safety](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.3 Powertrain Application Interfaces - Decisions / Assumptions](#page-26-3) . . . . . . . 27 [6.3.1 Scope](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [6.3.2 PTC Composition \(PtCoorr\)](#page-26-5) . . . . . . . . . . . . . . . . . . . . 27 [6.3.3 Definition of overboost](#page-26-6) . . . . . . . . . . . . . . . . . . . . . . . 27 [6.3.4 Coordination at the vehicle level](#page-27-0) . . . . . . . . . . . . . . . . . 28 [6.3.5 PTC Arbitration between Driver and Chassis torque requests](#page-27-1) . 28

[6.3.6 Assumptions on modeling style and naming aspects specific](#page-28-0)

6 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

[for powertrain domain](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29

[the signal "Powertrain: Engine Speed Including Start Stop",](#page-22-0)

[necessary for transmission.](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23

[3.1 Abbreviations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2 Terminology - Torque within the Powertrain Domain](#page-8-2) . . . . . . . . . . . . 9 [3.3 Terminology - Fast and Slow Torque Requests](#page-10-0) . . . . . . . . . . . . . . . 11 [3.4 Typical combinations of signals for transmission shift intervention](#page-11-0) . . . . 12 [3.5 Overview of AUTOSAR torque application interfaces](#page-13-0) . . . . . . . . . . . 14

**Contents**

<span id="page-6-0"></span>**1 Purpose of this Document**

interfaces relevant to the Powertrain Domain.

[\[1\]](#page-7-0) or [\[3\]](#page-7-3), resp., should be regarded as definitive.

This document explains design decisions that lead to the standardized applications

The sensor actuator pattern described in this document is not specific to the powertrain

**NOTE:** If any information in diagrams or text (or conclusions drawn from them) conflict with the information in [\[1\]](#page-7-0) or [\[3\]](#page-7-3) and this is not explicitly mentioned the information in

7 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

domain but can be applied to other domains too, e.g. the chassis domain.

<span id="page-7-2"></span>**2 Related Documentation**

<span id="page-7-3"></span>[3] Application Interface Examples

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_EXP\_AIChassis

<span id="page-7-6"></span>[6] SW-C and System Modeling Guide

<span id="page-7-8"></span>[8] Standardization Template

<span id="page-7-9"></span>[9] Software Component Template

<span id="page-7-7"></span>[7] Application Design Patterns Catalogue

AUTOSAR\_CP\_TR\_SWCModelingGuide

AUTOSAR\_CP\_TR\_AIDesignPatternsCatalogue

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

<span id="page-7-4"></span>[4] Glossary

<span id="page-7-0"></span>[1] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

<span id="page-7-1"></span>[2] Modeling and Naming Aspects for Documentation, Measurement, and Calibration

8 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

AUTOSAR\_CP\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-7-5"></span>[5] Explanation of Application Interfaces of the Chassis Domain

AUTOSAR\_CP\_MOD\_AISpecificationExamples

<span id="page-8-0"></span>**3 Description of Terms and Concepts**

For abbreviations used in this document please refer to the keyword list in [\[3\]](#page-7-3) (as

Additionally, please also refer to [\[4\]](#page-7-4) for explanation of commonly used terms and ab-

Drive-off element (Double-)Clutch or Converter

**Transmission**

Transmission output torque

Reduction gearbox

Differential and Transfer case

Reduction gearbox output torque

**Wheel**

Brake torque

Driving force

Road

Brake

Torque at wheel

Gearbox core

Gearbox core torque losses

Transmission torque losses

**Figure 3.1: Torque Reserve concept with Fast and Slow torque requests**

9 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

Transmission input torque

Powertrain Torque Terminology CE EM TRSM

<span id="page-8-2"></span>**3.2 Terminology - Torque within the Powertrain Domain**

**Electric machine**

Electric machine torque

Engine clutch

Torque at clutch

> Transmission oil pump torque losses

<span id="page-8-1"></span>**3.1 Abbreviations**

breviations within AUTOSAR.

.arxml).

Indicated Torque

**Combustion engine**

> Torque at crankshaft

Ancillaries

Combustion engine internal torque losses

Ancillary torque losses

Torque at crankshaft reduced by ancillary losses

**Transfer case**

Reduction gearbox output torque

Torque at wheel FL Torque at wheel RL

**Figure 3.2**

Positive value means that torque is transmitted from the engine to the drivetrain / from the powertrain to the wheels. Negative value means that torque is transmitted from the drivetrain to the engine / from the wheels to the powertrain. Zero means that no torque

Ancillary torque losses are losses with influence on "torque at crankshaft reduced by ancillary losses" and "Torque at clutch" caused by e.g. alternator, airconditioning,

Torque influence of inertia is not considered, viz. Torque effect caused by the inertia is

• for an increasing engine speed, the indicated torque is not permitted to be increased by the torque which is necessary for the positive speed gradi-

• for a decreasing engine speed, the indicated torque is not permitted to be decreased by the torque which is necessary for the negative speed gradient.

10 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

is transmitted between engine and drivetrain / between wheels and powertrain.

"Engine", "Transmission", "Gearbox", "Transfer Case" are simplified in this second figure and do not reflect standardized compositions. Details see upper figure.

**Transmission**

Torque at wheel FR Torque at wheel RR

Powertrain Torque Terminology CE EM TRSM Wheels

Torque at clutch **Engine Gearbox**

Brake Torque at wheel FR

**Wheel** Front Right

**Differential** Front

Powertrain Torque at wheel FR

Powertrain Torque at wheel FL

**Sign definition for torque at clutch / torque at wheels:**

**Consideration of the inertia in torque signals:**

not permitted to be considered additionally on engine side, viz.

Brake Torque at wheel FL

> **Wheel** Front Left

**Ancillary torque losses:**

ent,respectively

power steering.

Powertrain Engine Domain AUTOSAR CP R24-11

> Powertrain Torque at wheel RL

**Differential** Rear

Powertrain Torque at wheel RR

**Wheel** Rear Right

Brake Torque at wheel RR

Brake Torque at wheel RL

> **Wheel** Rear Left

For Hybrid Systems an additional clutch can be present between combustion engine

Many torque request interfaces have the additional descriptors "Fast" or "Slow".

These descriptors are relevant to gasoline spark ignition engines, whose torque output can be modified by means of throttle angle (and hence air mass) and ignition timing. In general, the torque output responds slowly to changes in throttle angle due to fluid dynamics in the manifold and cylinder head. The reaction to ignition timing changes is

"Fast" refers to the "immediate" / "instant" torque request, typically achieved by ignition

"Slow" refers to the longer term or "torque reserve" request, usually the input to throttle

Note that a gasoline engine running at optimum ignition timing cannot **increase** torque quickly as the throttle is the only means for the increase. However, pre-emptively opening the throttle and running with retarded ignition to maintain the the original (lower) torque allows the torque to be increased quickly by ignition a short time in the future. This operation is usually achieved by setting the "Slow" torque request to be greater than the "Fast" torque request to provide this "torque reserve", allowing the torque to

11 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

<span id="page-10-0"></span>**3.3 Terminology - Fast and Slow Torque Requests**

almost instantaneous, especially at higher engine speeds.

be rapidly increased by increasing the "Fast" request.

**Engine Clutch:**

timing.

control.

and electric machine.

Torque request

Air Mass

Ignition

Torque Realized

faces.

request:

*tion*

or

**vention**

Torque Reserve concept with Fast and Slow torque requests

Torque "Reserve" Requested

Torque "Reserve" Available

**Figure 3.3: Torque Reserve concept with Fast and Slow torque requests**

For conventional diesel engines only the fast torque interfaces are relevant. However, future diesel engines could have the possibility to use both fast and slow torque inter-

<span id="page-11-0"></span>**3.4 Typical combinations of signals for transmission shift inter-**

Basically, there are two different possibilities to transmit a transmission torque at clutch

A) Torque request via **one** torque signal, which can transmit increasing and reducing torque requests *Transmission: Request for Torque at Clutch for Shift Intervention* in combination with a Request for implementation type, which defines if the request on the torque signal is an increasing or a reducing one, an absolute or a relative one *Transmission: Implementation Type of Request for Torque at Clutch for Shift Interven-*

12 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

B) Request via two torque signals and one signal for implementation type:

Base Ignition

Actual Ignition

Requested Air Charge

Slow Torque request

Fast Torque request

Delivered Air Charge

• One torque signal defines the "maximum torque", which reflects the upper limit of the allowed torque. This is used to request a reducing torque intervention, *Transmission: Request for Maximum Torque at Clutch for Shift Intervention on*

• The other torque signal defines the "minimum torque", which reflects the lower limit of the requested torque. This is used to request an increasing torque intervention, *Transmission: Request for Minimum Torque at Clutch for Shift Interven-*

• The signal for implementation type defines, if the request is an absolute one (request to decrease/increase torque TO ....Nm) or a relative one (request to decrease/increase torque BY ....Nm), *Transmission: Implementation Type of Request for Maximum and Minimum Torque at Clutch for Shift Intervention on Fast*

Both possibilities may be accompanied project specific by extended or more detailed

by ignition angle and/or air and/or cylinder cut off.

Request for shift intervention concerning possibility A:

Request for shift intervention concerning possibility B:

fast increasing torque intervention on gasoline engines.

• Intervention mode, which requests that the intervention has to be implemented

• A torque reserve (which has no influence to "torque at clutch") and its request for implementation type. These two signals prepare the possibility for an upcoming

**Figure 3.4**

13 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

*Fast Path*,

*tion on Fast Path*,

*and Slow Path*.

requirements as, for example,

**Figure 3.5**

**Figure 3.6**

<span id="page-13-0"></span>**3.5 Overview of AUTOSAR torque application interfaces**

Horizontal lines represent the **target level** of the requirement.

Arrows represent the **direction** of the requirement (increase/ decrease of torque).

14 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

Legend:

<shortName of Port> <longName of Port>

Request for a torque reserve as add on for possibilities A and B:

**EngTqCrksftMaxProtn**

**PtTqCrksftReqSlow**

**PtTqCrksftReqFast**

**TrsmTqCluMaxProtnReq**

Transmission: Request for Maximum Torque at Clutch for

Transmission: Maximum Torque at Clutch Requested by Transmission for Gearbox Protection

> **EscTqCluPtMaxFast / EngTqDecAtCluReqByEscFast** Maximum Powertrain Clutch Torque Requested by Electronic Stability Control (ESC) Fast Path *(also EscTqWhlPtMaxFast exists)*

> > **PtEmTqResvReq** Powertrain: Torque Reserve Electric Machine Requested by Powertrain

Electronic Stability Control (ESC) *(also EscTqWhlPtMinFast/Slow exist)*

**TrsmTqCluResvReq** Transmission: Request for Torque Reserve at Clutch

**EscTqCluPtMaxSlow / EngTqDecAtCluReqByEscSlow** Maximum Powertrain Clutch Torque Requested by Electronic Stability Control (ESC) Slow Path *(also EscTqWhlPtMaxSlow exists)*

*and speed*

*Setpoint*

*Minimum air mass at current speed*

*Setpoint*

*Maximum air mass at current speed*

*Maximum spark retard*

*Maximum spark retard*

**Figure 3.7: Overview of crankshaft torque interfaces**

Overview of torque at clutch interfaces

**PtDrvrReqTqClu**

*Possible range for driver request*

Powertrain: Driver Request of Torque at Clutch

**TrsmTqCluReqForShiftIntv**

Standstill

Intervention

*the request*)

**Figure 3.8: Overview of torque at clutch interfaces**

15 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

Idle Speed Controller

**TrsmTqCluStandStillPred/TrsmTqCluGbxCnsNIdleCtrlr** Transmission: Predicted Transmission Torque at Clutch in

**TrsmTqCluMaxFastReqForShiftIntv**

Shift Intervention on Fast Path

Transmission: Request for Maximum Torque at Clutch for

Shift Intervention on Slow Path

**TrsmTqCluMaxSlowReqForShiftIntv**

Transmission: Request for Torque at Clutch for Shift

(*TrsmNrTypOfTqCluReqForShiftIntv defines the direction of* 

Transmission: Gearbox Torque Consumption at Clutch for

**TrsmTqCluMinSlowReqForShiftIntv**

Intervention on Slow Path

Transmission: Request for Minimum Torque at Clutch for Shift

**TrsmTqCluMinFastReqForShiftIntv**

**TrsmTqCluMinProtnReq**

Intervention on Fast Path

Transmission: Request for Minimum Torque at Clutch for Shift

Transmission: Minimum Torque at Clutch Requested by Transmission for Gearbox Protection

**EscTqCluPtMin / EngTqIncAtCluReqByEsc** Minimum Powertrain Clutch Torque Requested by

Overview of crankshaft torque interfaces

0

**EngTqCrksftMin**

**PtTqJClu**

**PtEmTq**

0

Torque at clutch

Powertrain: Torque of Inertia at Clutch

Powertrain: Electric Machine Torque

**PtTqCluMaxDrv**

**PtTqCluMaxCluNCurLongTerm**

**PtTqCluMaxCluNCurShoTerm**

**PtTqCluMinFast**

Powertrain: Torque at Clutch / Engine Torque Actual at Clutch

Powertrain: Maximum Available Torque at Clutch for Driver

Powertrain: Electric Machine Maximum Torque at Current Clutch Speed

Powertrain: Minimum Torque at Clutch Fast Path

**PtTqCluMinDrv**

Lower limit of data type

**PtEmTqMinCluNCur**

Engine: Minimum Engine Torque at Crankshaft Considering Engine Internal Torque Losses

**EngTqJCrksft**

Powertrain: Maximum Torque at Clutch at Current Clutch Speed Long Term Attainable

Powertrain: Maximum Torque at Clutch at Current Clutch Speed Short Term Attainable

*Setpoint*

Crankshaft **PtEmTqJRotorShaft** Powertrain: Electric Machine Torque of Inertia at Rotor Shaft

Powertrain: Minimum Available Torque at Clutch for Driver

Powertrain: Electric Machine Minimum Torque at Current Clutch Speed

Engine: Engine Torque of Inertia at

*Moment of inertia of engine external components (no signal)*

Minimum Engine Torque at Crankshaft for Powertrain Realized by Slow and Fast Path

Minimum Engine Torque at Crankshaft for Powertrain Realized by Slow Path

Engine: Minimum Torque at Crankshaft Reduced by Ancillary Losses

**EngTqCrksftMaxOptmCdn / EngTqCrksftMaxEngNCur** *(max. air mass)* Maximum Engine Torque at Crankshaft at Optimum Conditions Engine: Maximum Torque at Crankshaft at Current Engine Speed

Engine: Torque at Crankshaft *Current air mass*

*Current parameters (spark retard, lambda etc.)*

Crankshaft torque

**EngTqCrksftMaxFast**

**EngTqCrksftMax** *(actual air mass)* Maximum Engine Torque at Crankshaft

Upper limit of data type

**EngTqCrksftRedByAncllryLoss**

**EngTqCrksftMinFast**

**EngTqCrksftMinBasc**

**EngTqCrksftMinWoCutOff**

**EngTqCrksftRedByAncllryLossMin**

Lower limit of data type

Upper limit of data type

**PtTqClu / EngTqActAtClu** 

**PtEmTqMaxCluNCur**

**EngTqCrksft**

Maximum Engine Torque at Crankshaft Fast Path

Engine: Minimum Torque at Crankshaft Fast Path

Engine: Torque at Crankshaft Reduced by Ancillary Losses

Powertrain Engine Domain AUTOSAR CP R24-11

Maximum Allowed Torque at Crankshaft for Engine Protection

Crankshaft Torque Request to Be Realized by the Slow Path of Powertrain

Crankshaft Torque Request to Be Realized by the Fast Path of Powertrain

0

0

**AltTq**

**AltTqReq**

**PtTqMaxAlt**

Engine Crank Shaft.

Lower limit of data type

Upper limit of data type

Lower limit of data type

Alternator Mechanical Torque (Load)

Requested Mechanical Torque for Alternator (Generator) at Engine Crank Shaft

Powertrain: Maximum Allowed Mechanical Load for Alternator (Generator) at

Torque at clutch

Upper limit of data type

**PtDrvrReqTqClu**

**PtTqClu**

Powertrain: Driver Request of Torque at Clutch

Powertrain: Torque at Clutch

Example for torque at clutch interfaces

*Setpoint*

Torque at wheel Overview of torque loss interfaces

**SteerTq / SteerLoadHyd**

Steering Load Hydraulic **SteerTqReq / SteerLoadHydReq**

Engine Crank Shaft

Steering Load Hydraulic Request **PtTqMaxSteer**

Actual Hydraulic Power Steering Load at Engine Crank Shaft/

**AcTq**

**AcTqReq**

**PtTqMaxAc**

Mechanical Torque for A/C Compressor

**Figure 3.10: Overview of torque loss interfaces**

16 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

Requested Mechanical Torque for A/C Compressor

Powertrain: Maximum Allowed Torque for A/C Compressor

**TrsmTqOilPmp** 

**TrsmTqOilPmpReq**

Transmission: Transmission Oil Pump Load

Powertrain: Maximum Allowed Transmission Oil Pump Load

**TrsmTqLoss**

Transmission: Transmission Torque Losses

Requested Transmission Oil Pump Load **PtTqMaxTrsmOilPmp**

Requested Hydraulic Power Steering Load at Engine Crank Shaft/

Powertrain: Maximum Allowed Mechanical Load for Steering at

**TrsmTqCluMaxFastReqforShiftIntv**

Intervention on Slow Path

Intervention on Fast Path

**Figure 3.9: Example for torque at clutch interfaces**

*e.g. delay*

Transmission: Request for Maximum Torque at Clutch for Shift

Transmission: Request for Maximum Torque at Clutch for Shift

**PtTqCluTarGear / PtDrvrReqTqCluPredEngN** Powertrain: Predicted Torque at Clutch at Target Gear Powertrain: Virtual Driver Request of Torque at Clutch at Target Speed

Powertrain: Torque at Clutch without Transmission Intervention

Powertrain: Requested Torque at Clutch without Transmission Intervention

**TrsmTqCluMaxSlowReqForShiftIntv**

**PtTqCluWoTrsmIntv**

**PtTqCluReqWoTrsmIntv**

Powertrain Engine Domain AUTOSAR CP R24-11

> *Slow and fast torque reduction are requested by transmission*

**EscTqWhlPtMaxFast / PtTqDecAtWhlsReqByEscFast** Maximum Powertrain Wheel Torque Requested by Electronic Stability Control (ESC) Fast Path *(also EscTqCluPtMaxFast exists)/* Powertrain Torque Decrease at Wheels Request by Stability Control Fast

**PtTqWhlReqDrvVlc / PtTqTotReqdAtWhlsForVlc**

**VehTqWhlMaxSftyLimn**

Longitudinal Control (VLC)/

**PtTqWhlReq / PtTqTotReqdAtWhls**

Powertrain Torque Total Requested at Wheels

**EscTqWhlPtMinSlow / PtTqIncAtWhlsReqByEscSlow** Minimum Powertrain Wheel Torque Requested by Electronic Stability Control (ESC) Slow Path *(also EscTqCluPtMin exists) /*  Powertrain Torque Increase at Wheels Request by Stability Control Slow **EscTqWhlPtMinFast / PtTqIncAtWhlsReqByEscFast** Minimum Powertrain Wheel Torque Requested by Electronic Stability

Control (ESC) Fast Path *(also EscTqCluPtMin exists)/* Powertrain Torque Increase at Wheels Request by Stability Control Fast

**EscTqWhlPtMaxSlow / PtTqDecAtWhlsReqByEscSlow** Maximum Powertrain Wheel Torque Requested by Electronic Stability Control (ESC) Slow Path *(also EscTqCluPtMaxSlow exists)/*  Powertrain Torque Decrease at Wheels Request by Stability Control Slow

Safety Torque Limit Calculated from the Vehicle's Maximum Speed

Powertrain: Total Requested Propulsion Wheel Torque by the Driver or Vehicle

Powertrain: Total Requested Propulsion Wheel Torque (Driver, VLC, ESP)/

Powertrain Torque Total Requested at Wheels for Vehicle Longitudinal Control (VLC)

Torque at wheel Overview of torque at wheel interfaces

Driver Request of Wheel Torque (Slow Torque Path)

**VlcTqWhlPtMax / PtTqTotMaxAtWhlsReqdByVlc** Maximum Torque at Wheel by Vehicle Longitudinal Control (VLC) Maximum Torque at Wheel by Vehicle Longitudinal Control (VLC

Driver Request of Wheel Torque (Fast Torque Path)

**Figure 3.11: Overview of torque at wheel interfaces**

17 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

**DrvReqTqWhlFast**

**VlcTqWhlPtMin / PtTqTotMinAtWhlsReqdByVlc** Minimum Torque at Wheel by Vehicle Longitudinal Control (VLC) Minimum Torque at Wheel by Vehicle Longitudinal Control (VLC)

*Possible range for driver request*

Total Wheel Torque Provided by Powertrain **DrvReqTqWhlSlow**

Minimum Possible Total Torque at Wheels Delivered by Powertrain for Driver (with or without fuel cut-off)

*Setpoint*

Minimum Possible Total Powertrain Torque at Wheels Without Complete Fuel Cut Off/

Minimum Available Total Powertrain Torque at Wheels (with fuel cut-off)

Maximum Possible Total Torque at Wheels at Optimum Conditions Delivered by Powertrain for Driver

Upper limit of data type

**PtTqWhlMax / PtTqTotAvlMaxAtWhls** Powertrain: Maximum Possible Total Torque at Wheels Powertrain Torque Total Available Maximum at Wheels

*(maximum air mass at current speed)*

**PtTqWhlMinWoCutOff / PtTqTotAvlMinAtWhls**

Powertrain Total Torque Available Minimum at Wheels

Torque Delivered by the Powertrain to the Individual Wheels

**PtTqWhlMaxDrv** 

Lower limit of data type

0

**PtTqWhl**

**PtTqWhlInd**

**PtTqWhlMinDrv**

**PtTqWhlMin** 

combustion engine in figure "Engine Domain Architecture"

Domain Model PowerTrain Coordinator Major tasks: Prioritisation, Optimisation, Distribution, Coordination of Torques, Modes, Speeds, Ratio.

Typical Output: Torque requests (crankshaft, clutch,…) Gear Request

<span id="page-17-0"></span>**4 Architecture Overview**

Acceleration Pedal

Driver Request

Drive Train State; other "activity" info; etc. Maximum Available Total Powertrain Torque At Wheels; Minimum Available Total Powertrain Torque At Wheels;

wheel torque requests

Safety Vehicle …Speed Limitation

CHASSIS POWERTRAIN

Protection functions

and components.

**V**ehicle **L**ongitudinal **C**ontrol

Further Domain Models *in AUTOSAR… …Exp\_AIChassis*

> **E**lectronic **S**tability **C**ontrol

Brake System

The following figures give an overview of the domain or functional architecture. They not necessarily give a complete picture but show the most relevant interconnections

Functional Architecture Diagram

Actual Total Powertrain Torque At Wheels; etc. Details specific for

Powertrain Torque Distribution to Wheels

Domain Model Torque consumers Air conditioning compressor, Compressor/Booster/Alternator, Auxiliary Drives (working machines)

**Figure 4.1: Functional Architecture Diagram**

18 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

Min / Max Total Powertrain torque at wheels

… requested by VLC

… requested by AWD

… requested by ESC

Powertrain Engine Domain AUTOSAR CP R24-11

> *Agreed place-holder domain model component*

> > Domain Model Combustion Engine Details in figure "Engine Domain Architecture"

Domain Model Electric Machine

Domain Model Transmission Gearbox, Differential Lock, Torque Vectoring Trsm. Transfer Case

*Agreed domain model component*

Air system

Fuel system

Ignition system

Thermal management

Engine Torque Requests

Engine Speed set-point

Engine Mode Request(s)

PowerTrain Coordinator *(extract)*

PT Operation Mode

PT Speed Coordinator

PT Torque Coordinator

Engine torque & mode management

Combustion Engine

Engine Domain Architecture Diagram

*water pump*

*Air conditioning compressor*

**Figure 4.2: Engine Domain Architecture Diagram**

19 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

Powertrain Engine Domain AUTOSAR CP R24-11

> Engine Temperature

Engine Lubrication

Exhaust system

Glow system

Engine position and speed

Combustion

<span id="page-19-0"></span>**5 Description of Exemplary Software Components**

nents of this example domain architecture are described in the following.

<span id="page-19-1"></span>**5.1 Powertrain Coordinator - PTC (PtCoorr)**

management (conventional & hybrid Powertrains).

<span id="page-19-2"></span>**5.2 Transmission System (Trsm)**

driveshafts, etc.), including calculation of torque limitation.

functionality calculates torque requests to optimise the transition.

gearbox countershaft (low/higher range) actuators is not included.

including:

auxiliary drivers/actuators.

and clutch status.

For being able to use and understand the standardized application interfaces a typical domain architecture was used as basis for demonstrating the signal flow. The compo-

This composition includes all functions that coordinate the operation of the Powertrain,

*Powertrain operation mode* - management of states of all actuators (e.g. combustion engine, clutch(es), transmission, electric motors, etc.), including engine start / stop

*Powertrain torque coordination* - Torque coordination at Powertrain (PT) level, torque prioritisation, torque distribution for realization at at PT level, torque reserve request for the PTC, pre-coordination of driveability functions for hybrids, Powertrain driveability filters, determination of total Powertrain losses for torque calculation, wheel torque calculation (min, max, consolidated), torque at clutch calculation (min, max, consolidated), transformation of torque set point from wheel torque to torque at clutch, transformation of torque set point from torque at clutch to torque at crankshaft, control/coordination of

*Powertrain speed coordination* - Maximum speed limitation coordination (for protection of all PT components from damage from over speed) and coordination of idle

*Powertrain ratio coordination* - all transmission ratio set point logic. Note that real-

*Transmission system coordination* - Determines the torque and speed ratio over transmission, converter and differential, including the calculation of torque losses in the transmission system. Coordinates mechanical protection of the Drivetrain (gearbox,

For manual transmission, this function includes the determination of the current gear

*Transmission* - Management of particular states in the transmission, including shift transition, driving off situation, creeping mode etc.. In case of shift transition, this

Control of transmission actuators to adjust the gear to the target gear (or to adjust the gear ratio to the target gear ratio in case of CVT). Gear ratio means the theoretical / physical ratio belonging to each gear and not any actual measured value. Control of

20 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

speed / engine speed set point requests from all sources, e.g. transmission.

This composition includes all functions of the transmission system, including:

ization of ratio set point is carried out by transmission system, not PTC.

Calculates the torque gain of a hydrodynamic converter and the torque required to the

All functionality related to the protection of the transmission, including calculation of torque limitation, measurement or calculation of gearbox oil temperature, etc., and

Gear signals during a single upshift or downshift Example

Time till target gear is engaged

**Figure 5.1: Gear signals during a single upshift or downshift Example**

*Drivetrain Torque Distribution* (DtTqDibtn) Differential Lock - All functionality related to the differential(s), which manage the torque distribution between left and right wheels, for example locking of the differential. Does not include the calculation of the

*Drivetrain Torque Distribution* (DtTqDibtn) Transfer Case - All functionality related to the transfer case, which manages the torque distribution between front and rear

*Drivetrain Torque Distribution* (DtTqDibtn) Torque vectoring axle transmission - All functionality related to active distribution of powertrain torque to all four wheels individ-

For additional information on Drivetrain Torque Distribution (DtTqDibtn) please also

21 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

wheels. Does not include the calculation of the distribution set point.

ually. Does not include the calculation of the distribution set point.

converter input side in idle, etc. and controls clutch or converter actuators.

calculation of requests to other systems.

0 1

> 0 1

e.g. gear 2

e.g. gear 3

TrsmGearSt

Upshift:

Downshift:

TrsmGearSt

TrsmFlgShiftProgs Transmission: Gear Shift in Progress

distribution set point.

refer to [\[5\]](#page-7-5).

TrsmFlgShiftProgs Transmission: Gear Shift in Progress

Transmission: Transmission Gear State

Transmission: Transmission Gear State

Powertrain Engine Domain AUTOSAR CP R24-11

t

t

VehVLgt

gear 2

Vehicle Speed (Longitudinal)

PtEngNInclgStrtStop Powertrain: Engine Speed Including Start Stop

gear 3

PtEngNInclgStrtStop Powertrain: Engine Speed Including Start Stop VehVLgt

Vehicle Speed (Longitudinal)

<span id="page-21-0"></span>**5.3 Combustion Engine (CmbEng)**

Crankshaft and camshaft signal acquisition.

Related diagnosis and plausibility checks.

Calculation of the engine position.

<span id="page-21-1"></span>**5.3.1 Engine Speed and Position (EngSpdAndPosn)**

ing the synchronisation on between crankshaft and camshaft.

<span id="page-21-2"></span>**5.3.2 Engine Torque Mode Management (EngTqModMngt)**

<span id="page-21-3"></span>**5.3.3 Combustion Engine: Miscellaneous (CmbEngMisc)**

appropriate) provider or receiver components / compositions.

to date.

or lift.

This composition includes all functions directly related to the operation and control of the vehicle's combustion engine. The following sections, [5.3.1](#page-21-1) to [5.3.3](#page-21-3) inclusive, define the components as a result of Combustion Engine functionality decomposition agreed

Functions that provide all parameters linked to engine shaft position and speed, includ-

Calculation of the relative camshaft position for systems with variable valve timing and/

Includes calculation of engine torque set point, realization of that set point (coordination of air / fuel / ignition, etc.), determination of consolidated engine torque, control of engine speed (idle / off-idle / limitation), and management of engine modes (including overall mode, modes for realization of engine start & stop, and combustion modes).

Combustion Engine Misc gathers together miscellaneous engine interfaces. In general, these are common data required for correct operation of the engine (engine temperature, ambient air pressure and battery voltage) or required for fail-safe actions (crash status). The way in which these interfaces are used is not standardized. In future AUTOSAR releases, it is likely that these interfaces may be moved to different (more

22 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

at engine speed < 800 rpm: permissible offset +/- 6 rpm,

800 rpm

at max. engine speed: permissible offset +/- 6 rpm,

PtEngNInclgStrtStop

**1**

**2**

at 800 rpm: permissible offset +/- 6 rpm,

permissible spread +/- 2 rpm

permissible spread +/- 10 rpm

Accuracy signal "Powertrain: Engine Speed Including Start Stop", PtEngNInclgStrtStop

signal "Powertrain: Engine Speed Including Start Stop",

"real/physical" engine speed (average over a crankshaft angle 720° divided by number of cylinders)

permissible spread +/- 3 rpm

**Time**

<span id="page-22-0"></span>**5.3.4 Combustion Engine: Timing- and Accuracy requirements on the signal**

Timing- and Accuracy requirements to signal "Powertrain: Engine Speed Including Start Stop", PtEngNInclgStrtStop

(these requirements apply accordingly to signal "Powertrain: Clutch Speed", PtCluN)

**All the accuracy and response time requirements mentioned in this graphics are "goals".** 

**1**

**Project specific requirements have to be defined in close cooperation of transmission and engine engineering.**

Speed Including Start Stop" during engine start and shut down:

operating range

**2**

Delay of signal "Powertrain: Engine Speed Including Start Stop", PtEngNInclgStrtStop < 40 ms throughout the entire

**Figure 5.2: Engine Speed Including Start Stop Accuracy Requirements**

Additional requirements for timing and accuracy on the signal "Powertrain: Engine

23 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

permissible offset +/- 6 rpm, permissible spread +/- 10 rpm

**mission.**

**Engine Speed** 

**max.**

**0**

**Idle Speed**

permissible offset +/- 6 rpm, permissible spread +/- 2 rpm

**"Powertrain: Engine Speed Including Start Stop", necessary for trans-**

**1**

**2**

**3**

**4**

**b**

Delay < 40 ms

Delay < 40 ms

**a**

**1**

**3**

**4**

Engine Speed Including Start Stop Composition

(these requirements apply accordingly to signal "Powertrain: Clutch Speed", PtCluN)

**are calibration labels on engine side. Calibration value to be defined in close cooperation of transmission and engine engineering.**

**Figure 5.3: Engine Speed Including Start Stop Composition**

Calculation of "Powertrain: Engine Speed Including Start Stop" on the engine side:

For a high engine speed, greater than the upper hysteresis limit "a", signal "Powertrain: Engine Speed Including Start Stop" is "Engine speed based on last segment calculated

For a low engine speed, less than the lower hysteresis limit "b", the signal "Powertrain: Engine Speed Including Start Stop" is "Engine speed based on last tooth calculated

The transition between a high engine speed and a low engine speed is defined by a

If the engine speed increases to a value greater than above "a", then the number of teeth used for the speed calculation is incremented up to segment length using a

If the engine speed decreases to a value less than "b", then the number of teeth used

24 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

"Engine speed based on last segment calculated every 10 ms"

hysteresis with an upper threshold "a" and a lower threshold "b".

The incrementation is done depending on the time after crossing "a".

"Engine speed based on last tooth calculated every 10 ms".

**a b c**

When rises above calculation of is fading from to **3**

**3 4**

**2 a**

**2**

**< 40 ms**

**0**

Legend:

and

Combination of

every 10 ms".

every 10 ms".

defined step width.

**Engine Speed**

**Idle Speed** Powertrain Engine Domain AUTOSAR CP R24-11

Engine speed, physical behaviour

Engine speed based on last tooth calculated every 10 ms Engine speed based on last segment calculated every 10 ms

**3**

**4 3**

**2 b**

When falls below calculation of is fading from to

"Powertrain: Engine Speed Including Start Stop", PtEngNInclgStrtStop

**Time**

**c**

for the speed calculation is decremented down to one using a defined step width.

The input for the hysteresis is "Engine speed based on last tooth calculated every 10

At a negative engine speed "Powertrain: Engine Speed Including Start Stop" is calcu-

Additional requirements on "Powertrain: Engine Speed Including Start Stop" in the range of 0 rpm up to an idle speed are necessary to ensure comfortable engine starts:

The first speed information must be available at the latest after 40 ms after the first crankshaft motion. This is necessary to be able to detect when the engine starts to

**–** "Powertrain: Engine Speed Including Start Stop" must deliver physically cor-

**–** there is a permissible max. delay time "c" between engine standstill andwhen the signal "Powertrain: Engine Speed Including Start Stop" is equal to

• The engineis not permitted to switch off bus communication before "Powertrain:

This composition includes Powertrain functions related to vehicle motion. The following sections, [5.4.1](#page-24-1) to [5.4.3](#page-25-1) inclusive, define the components that have so far been agreed

Driver-specific conversion of accelerator pedal position to requested torque: determines the driver request related to the motion of the vehicle. For longitudinal motion,

25 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

<span id="page-24-0"></span>**5.4 Vehicle Motion relevant for Powertrain (VehMtnForPt)**

this functionality interprets the driver request as a torque request.

The incrementation is done depending on the time after crossing "b".

ms".

rotate.

lated based on one tooth.

Requirements on engine start:

Requirements on engine stop:

0rpm.

as part of this composition.

<span id="page-24-1"></span>**5.4.1 Driver Request (DrvReq)**

• When switching off the engine,

rect values down to 0 rpm.

Engine Speed Including Start Stop" = 0 rpm.

<span id="page-25-0"></span>**5.4.2 Accelerator Pedal Position (AccrPedlPosn)**

<span id="page-25-1"></span>**5.4.3 Safety Vehicle Speed Limitation (VehSpdLimnForSfty)**

excluded that they are moved to components that already exist.

not yet decided which component or the component is missing.

<span id="page-25-3"></span>**5.5 Powertrain: Miscellaneous (PtMisc)**

component or the component is missing.

in this component.

that already exist.

tionality.

The component calculates a percentage from the acquired position of the sensor and contains plausibility checks to ensure the information. Kick-down detection is included

Hard limitation of vehicle speed by engine torque reduction, without any comfort func-

VehMtnForPtMisc gathers together miscellaneous interfaces in the context of vehicle motion powertrain. The way in which these interfaces are used is not standardised. In future AUTOSAR releases, it is likely that these interfaces may be moved to different (more appropriate) provider or receiver components / compositions. It is even not

VehMtnForPtMisc e.g. is used to close open interfaces in the case that it is committed that some component within vehicle motion powertrain will request or provide it but it is

PtMisc gathers together miscellaneous powertrain interfaces. The way in which these interfaces are used is not standardised. In future AUTOSAR releases, it is likely that these interfaces may be moved to different (more appropriate) provider or receiver components / compositions. It is even not excluded that they are moved to components

PtMisc e.g. is used to close open interfaces in the case that it is committed that some component within powertrain will request or provide it but it is not yet decided which

26 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

<span id="page-25-2"></span>**5.4.4 Vehicle Motion (Powertrain): Miscellaneous (VehMtnForPtMisc)**

<span id="page-26-0"></span>**6 Additional Information**

tionalities.

level, and

tional level.

<span id="page-26-4"></span>**6.3.1 Scope**

sub-components.

SW-C plus other SW-Cs.

<span id="page-26-2"></span>**6.2 Functional safety**

<span id="page-26-1"></span>**6.1 Differences between SW-Cs and ECUs**

Many Powertrain signals are safety-relevant, therefore

fulfill the safety requirements on each specific project.

In this document only passenger cars are considered.

<span id="page-26-5"></span>**6.3.2 PTC Composition (PtCoorr)**

<span id="page-26-6"></span>**6.3.3 Definition of overboost**

The SW components defined in chapter [4](#page-17-0) are not to be confused with an ECU's func-

For example, a combustion engine control ECU may contain the Combustion Engine

The AUTOSAR RTE will provide reliable communication for these signals at the low

Diagnostics and safety concepts for these signals must be applied at the higher, func-

AUTOSAR does not provide a Safety Concept for Powertrain systems. This must be done at the project level. This means that the specified interfaces must be checked to

<span id="page-26-3"></span>**6.3 Powertrain Application Interfaces - Decisions / Assumptions**

The PTC is not an atomic AUTOSAR SW-Component. In fact, its functionalities should be separated, into several sub-components. These sub-components will communicate with each other and with AUTOSAR SW-Components outside the PTC. The interfaces between the sub-components are not in the current scope, which is restricted to the definition of main interfaces between the non-PTC components and the PTC

Overboost is a state in which the maximum torque which the combustion engine can deliver is increased for a limited period of time. Depending on the engine type, this

27 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

could be realised, for example, as an increase in boost pressure on a turbocharged

Coordination of vehicle energy (mechanical / electrical / thermal), vehicle operation modes, vehicle personalisation, etc., should be done at the vehicle level. This is not in

The composition VehMtnForPtMisc was added as an interim solution for some vehicle

The two figures below show how the VLC and Stability Control torques requests could be arbitrated with the Driver Request. This is just an example to illustrate the concept behind the powertrain torque request interfaces, it is not intended to standardise the

VLC and ESP Arbitration in PTC

Min Max

**Fast Path**

Min Max

Slow

...

PtTqWhl Total wheel torque provided by powertrain

Fast Setpoint

**Powertrain coordinator**

**Slow Path**

PtTqWhlReq Powertrain: Total requested propulsion wheel torque

1st Level 2nd Level

**Figure 6.1: VLC and ESP Arbitration in PTC**

28 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

<span id="page-27-1"></span>**6.3.5 PTC Arbitration between Driver and Chassis torque requests**

**EscTqWhlPtMinSlow Minimum powertrain wheel torque requested by ESC slow path (MSR)**

**EscTqWhlPtMaxSlow Maximum powertrain wheel torque requested by ESC slow path (ASR)**

**EngTqCrksftMinWoCutOff**

**VlcTqWhlPtMax**

**Maximum torque at wheel by VLC**

**(MSR) EscTqWhlPtMaxFast Maximum powertrain wheel torque requested by ESC fast path (ASR)**

**Minimum powertrain wheel torque**

**requested by ESC fast path**

Max

setpoint **VlcTqWhlPtMin Minimum torque at wheel by VLC**

=

by the driver or VLC PtFlgDrvOvrdVlc Driver Request Overrides VLC (=1 if both values are equal)

Min

engine.

<span id="page-27-0"></span>**6.3.4 Coordination at the vehicle level**

the scope of the Powertrain Application Interfaces.

level issues relevant to the powertrain domain.

arbitration behavior in the PTC.

DrvReqTqWhlFast Driver request of wheel torque (fast torque path)

Slow

...

PtTqWhl Total wheel torque provided by powertrain

Fast Setpoint

**Powertrain coordinator**

Min Max

**Fast Path**

Min Max

**Slow Path**

PtTqWhlReqDrvVlc Powertrain: Total requested propulsion

1st Level 2nd Level

Max

DrvReqTqWhlFast Driver request of wheel torque (fast torque path)

> **EscTqCluPtMaxFast Maximum powertrain clutch torque requested by ESC fast path (ASR)**

**train domain**

**EscTqCluPtMin Minimum powertrain clutch torque requested by ESC (MSR)**

**EscTqCluPtMaxSlow Maximum powertrain clutch torque requested by ESC slow path (ASR)**

**Maximum torque at wheel by VLC**

**VlcTqWhlPtMax**

setpoint **VlcTqWhlPtMin Minimum torque at wheel by VLC**

=

Min

Conversion to wheel TQ

Conversion to wheel TQ

Conversion to wheel TQ

**Figure 6.2: VLC and ESP Arbitration in PTC based on TQ at clutch**

<span id="page-28-0"></span>**6.3.6 Assumptions on modeling style and naming aspects specific for power-**

There are architectural design patterns like the sensor actuator design pattern de-

In this section only additional patterns and modeling styles followed are explained to get an overall understanding of the signals standardized for the powertrain domain.

Please note: Here standardized ports or port interfaces mean standardized port proto-

29 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

AUTOSAR provides a guideline for modeling and naming of model elements ([\[6\]](#page-7-6)).

scribed in [\[7\]](#page-7-7) that also include modeling and naming aspects.

type blueprints or port interface blueprints [\[8\]](#page-7-8).

wheel torque by the driver or VLC PtFlgDrvOvrdVlc Driver Request Overrides VLC (=1 if both values are equal)

VLC and ESP Arbitration in PTC based on TQ at clutch

In earlier versions the standard did not contain information about calibration and

measurement by default (see generated .arxml [\[1\]](#page-7-0)). So our implicit assumption that all signals are measurable is fulfilled.

are assumed to be optional. The ports are derived from the port prototype blueprints with the same name. It is optional per default that port prototype blueprints are allowed to be used but not necessarily used

In previous releases without blueprints this assumption was very important because there was no variant handling done. So within the powertrain domain it was assumed that all ports are optional. Since only ports but no components are standardized this was even more important: it means that a supplier or OEM may create a single SW-C (Software Component) and use only the standardized ports that are relevant for this SW-C in his sw architecture.

Ports are attached to SW-C. Since SW-C are not standardized only port interfaces were really subject of usage in projects up

With Release 4.0 the standardization of ports is supported by using so-called *Port PrototypeBlueprints* in the meta model.

However, in practice older versions of the AUTOSAR meta model are still in use and the existing tools do not yet fully support

To be backward compatible and to enable the easy introduction of the standardized application interfaces within the powertrain domain not all features of the meta model 5

Since R4.0.3 all data types allow

measurement.

in every project.

to Release 3.1.

5

30 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

*PortPrototypeBlueprints*.

**Kind of Modeling in general** applied within powertrain domain, especially if the system

All ports are assumed to be optional. Within our example components all ports

modeling guideline [\[6\]](#page-7-6) gives some freedom.

All *SenderReceiverInterfaces* standardized

are assumed to be measurable.

Port interfaces are not designed to be reused: there is a 1:1 relationship between port and port interface. The port interface has the same name as the port + an

Modeling Guideline [\[6\]](#page-7-6).

Exception:

additional index as required by the System

If powertrain is not the provider then the rules of other domains are respected.

**Kind of modeling or assumptions Rationale**

4

interfaces with different port interface short names) therefore were yet fully exploited.

Connecting of compatible interfaces with different port interface short names is not

Disadvantage of solution 2) would have been that many ports would have been assumed to be compatible by tools because

identical data prototype names (with compatible interfaces) allow an automatic

Within specification tools like e.g.

ASCET-SD or MATLAB/Simulink it might be possible to only show the data prototype name and to not display the port interface or

Within the powertrain domain it was an important design goal to use as few data

The reuse of computation methods is not supported, but only re-use of data types. But reuse of computation methods should

be considered for the next release.

(like e.g. connectiong of compatible

There were only two alternatives:

• using name "Val" for Value

4 **Kind of Modeling in general** applied within powertrain domain, especially if the system

supported.

connection.

port name.

5

31 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

types as possible.

• using full name

modeling guideline [\[6\]](#page-7-6) gives some freedom.

If a port interface contains exactly one data prototype its name is identical to the port interface excluding the trailing index.

The reuse of data types was explicit goal

Computation methods were not subject to

within the powertrain domain.

reuse yet.

**Kind of modeling or assumptions Rationale**

This kind of modeling allows the biggest flexibility in implementing the standard.

On assembly level e.g. it is not allowed that the r-port has more data prototypes than the p-ports ([\[9\]](#page-7-9), figure 6.3). Therefore in such cases, when several data prototypes are part of one r-port the data prototypes themselves cannot be assumed to be optional, only the complete r-port.

In older versions of the AUTOSAR standard is was not allowed that a sub-component provides only part of the port, i.e. if several data prototypes were part of a port interface it was implicitly standardized that there is one SW-C providing it. When splitting the information on several port interfaces each data prototype might be provided by a

The rationale is similar to the one stated for the assumption to only define one *Data*

Since within the powertrain domain *Port Interfaces* with multiple *DataPrototypes* are seldomly used, there is no necessity to use records and it is assumed that timing related aspects of the data prototypes are to be handled separately, that there are other more flexible possibilities to do so.

In Powertrain ECUs there are thousands of calibration relevant data. So it is important to apply the System Modeling Guideline [\[6\]](#page-7-6) in a way that automatic generation of display

different SW-C.

names is possible.

See [\[2\]](#page-7-1) for details.

5

32 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

*Prototype* per *PortInterface*.

4 **Kind of Modeling in general** applied within powertrain domain, especially if the system

modeling guideline [\[6\]](#page-7-6) gives some freedom.

In most cases only one data prototype was

In most cases no records were used to

The names were chosen such that

possible.

automatic generation of display names is

**Specific Naming Assumptions for Powertrain Domain Assumption Rationale**

define port interfaces.

defined per port interface.

**Kind of modeling or assumptions Rationale**

Reason for doing so is to have short names whenever possible (see [TR\_MCM\_70020]

Reason for doing so is to have short names whenever possible (see [TR\_MCM\_70020]

*PtTqWhlMinWoCutOff* affects Slow and

*EscTqWhlPtMaxSlow* or *EscTqWhlPtMax*

For more details on fast and slow paths see

In most cases it is very difficult to explain the difference between State and Status. So for sake of simplicity and consistency within the

Within Powertrain the sum of torque wheels is more often used. So information ("Ind") is added in the case that individual wheel

*PtTqWhl* for "Total Wheel Torque Provided

*PtTqWhlInd* for "Torque Delivered by the Powertrain to the Individual Wheels"

powertrain domain only "St" is used.

*PtTqClu* for "Torque at Clutch "

*Fast* is for a specific path

4

in [\[2\]](#page-7-1))

in [\[2\]](#page-7-1))

Example:

Fast path

chapter [3.3](#page-10-0)

torques are meant.

Example:

5

33 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

by Powertrain"

Example:

In general the keyword abbreviation

abbreviation "Act" for "Actual" was

suppressed.

"Consold" for "Consolidated" as well as the

In case a port is only for Fast Path or Slow Path "Fast" and "Slow" is added. In the other cases "SlowFast" is suppressed.

"State" is used as abbreviation "St" for

TqWhl means sum of Torque Wheels whereas TqWhlInd means the torque of an

"State" and "Status".

individual wheel.

In most cases the preposition does not really add information and makes short

names unnecessarily long (see [TR\_MCM\_70020] in [\[2\]](#page-7-1)).

*PtTqWhlMinWoCutOff* for Minimum

using the preposition 'Wo' (without)

*PtTqWhlReqDrvVlc* for Powertrain: Total Requested Propulsion Wheel Torque by the Driver or Vehicle Longitudinal Control (VLC)

recommended by the system modeling

provider and the colon are omitted.

a) "Engine: Torque at Crankshaft" is the torque at the current crankshaft speed, not

b) "Engine: Torque at Crankshaft" is the torque at the crankshaft level, not at wheel

at idle speed, max. speed, ... .

• If the reference object and the reference level for the speed are not explicitly stated, then the reference object and the reference level for the speed are the

• Each Long Name starts with the provider

Only if the provider cannot be defined, the

Without Complete Fuel Cut Off

*PtTqAtWhlReqByDrvForVlc* as

Possible Total Powertrain Torque at Wheels

4

Examples:

instead of

guideline [\[6\]](#page-7-6).

and colon ":".

object itself.

Example:

level.

34 of 34 Document ID 269: AUTOSAR\_CP\_EXP\_AIPowertrain

Prepositions are only used in the short name if it really helps understanding.

Special rules for engine-transmission

interfaces