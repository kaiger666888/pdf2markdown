Chapters "Terminology – Torque

TRSM.

side.

in AI-Tool

interfaces

within the Powertrain Domain" and "Overview of AUTOSAR torque application interfaces" updated by new torque signals requested by WP-I-

 Update Chapter "Appendix: Mapping Ports to Display Names - Powertrain Domain" according Sensor/Actuator Pattern Definitions. Keep elements from earlier AUTOSAR Releases in-

 Chapter "Timing and Accuracy Requirements to Torque Signals" and related figure removed and moved into description of related Interfaces

 Chapter "Sensor/Actuator Design Pattern" moved to new document "AIDesignPatternsCatalogue" Integrate new interfaces / update existing interfaces for network representation of engine & transmission

terfaces of the Powertrain Do-

**Document Title** Explanation of Application In-

**Document Change History**

main

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

lease Management

Release Management

Release Management

**Document Identification No** 269 **Document Classification** Auxiliary

**Document Status** Final

**Part of Standard Release** 4.3.0

2016-11-30 4.3.0 AUTOSAR Re-

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

1 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

 Updated/Rework of Chapter "Sensor/Actuator Design Pattern" Update of Chapter "Appendix: Mapping Ports to Display Names - Powertrain Domain" according to changes in application interfaces

New: chapter describing Sensor Ac-

 Update w.r.t. to obsolete names etc. according to changes in AISpecifica-

TR\_AIMeasurementCalibrationDiag

 Update w.r.t. to names etc. according to changes in AISpecification

Display names made consistent to

Rule MCM390 added: Suffix should

Added: overview figures of different

pects and automatic generation of

New: chapter about modeling as-

New: Mapping Ports to Display

Legal disclaimer revised

Legal disclaimer revised

 Splitting of document: Topic of Measurement and Calibration

moved to new document

model or patterns

tion etc.

nostics\_537

AISpecification

not exceed 3 char

torque interfaces

display names

Names

Initial Release

tuator Design Pattern

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

This specification and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed

The material contained in this specification is protected by copyright and other types of Intellectual Property Rights. The commercial exploitation of the material contained

This specification may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the specification may be utilized or reproduced, in any form or by any means, without

The AUTOSAR specifications have been developed for automotive applications only.

They have neither been developed, nor tested for non-automotive applications.

AUTOSAR specifications may contain exemplary items (exemplary reference models, "use cases", and/or references to exemplary technical solutions, devices, pro-

Any such exemplary items are contained in the specifications for illustration purposes

only, and they themselves are not part of the AUTOSAR Standard. Neither their presence in such specifications, nor any later documentation of AUTOSAR conformance of products actually implementing such exemplary items, imply that intellectual property rights covering such exemplary items are licensed under the same rules

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

in this specification requires a license to such Intellectual Property Rights.

to it shall not be liable for any use of the specification.

permission in writing from the publisher.

as applicable to the AUTOSAR Standard.

**Disclaimer**

**Advice for users**

cesses or software).

3 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

1 Purpose of this Document [...................................................................................](#page-4-0) 5

2 References [..........................................................................................................](#page-5-0) 6

3 Description of Terms and Concepts [....................................................................](#page-6-0) 7

4 Architecture Overview [.......................................................................................](#page-16-0) 17

5 [Description of Exemplary Software Components](#page-18-0) .............................................. 19

6 [Additional Information........................................................................................](#page-22-0) 23

6.3.6 [Assumptions on modeling style and naming aspects specific for](#page-24-0) 

7 [Appendix: Mapping Ports to Display Names -](#page-28-0) Powertrain Domain.................... 29

[powertrain domain.............................................................................................](#page-24-0) 25

6.1 [Differences between SW-Cs and ECUs](#page-22-1) ................................................. 23 6.2 [Functional safety.....................................................................................](#page-22-2) 23 6.3 [Powertrain Application Interfaces -](#page-22-3) Decisions / Assumptions ................. 23 6.3.1 [Scope..................................................................................................](#page-22-4) 23 6.3.2 PTC Composition (PtCoorr) [................................................................](#page-22-5) 23 6.3.3 Definition of overboost [........................................................................](#page-22-6) 23 6.3.4 Coordination at the vehicle level [.........................................................](#page-23-0) 24 6.3.5 [PTC Arbitration between Driver and Chassis torque requests](#page-23-1) ............ 24

5.1 Powertrain Coordinator – [PTC \(PtCoorr\)................................................](#page-18-1) 19 5.2 [Transmission System \(Trsm\)..................................................................](#page-18-2) 19 5.3 Combustion Engine (CmbEng) [...............................................................](#page-19-0) 20 5.3.1 [Engine Speed and Position \(EngSpdAndPosn\)](#page-19-1) .................................. 20 5.3.2 [Engine Torque Mode Management \(EngTqModMngt\)........................](#page-20-0) 21 5.3.3 [Combustion Engine: Miscellaneous \(CmbEngMisc\)............................](#page-20-1) 21 5.4 [Vehicle Motion relevant for Powertrain \(VehMtnForPt\)...........................](#page-20-2) 21 5.4.1 [Driver Request \(DrvReq\).....................................................................](#page-20-3) 21 5.4.2 [Accelerator Pedal Position \(AccrPedlPosn\)](#page-20-4) ........................................ 21 5.4.3 [Safety Vehicle Speed Limitation \(VehSpdLimnForSfty\)](#page-20-5) ...................... 21 5.4.4 [Vehicle Motion \(Powertrain\): Miscellaneous \(VehMtnForPtMisc\)........](#page-21-0) 22 5.5 [Powertrain: Miscellaneous \(PtMisc\)........................................................](#page-21-1) 22

3.1 [Abbreviations............................................................................................](#page-6-1) 7 3.2 Terminology – [Torque within the Powertrain Domain](#page-6-2) ............................... 7 3.3 Terminology – [Fast and Slow Torque Requests.......................................](#page-7-0) 8 3.4 [Typical combinations of signals for transmission shift intervention](#page-9-0) ......... 10 3.5 [Overview of AUTOSAR torque application interfaces.............................](#page-11-0) 12

**Table of Contents**

4 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-4-0"></span>**1 Purpose of this Document**

interfaces relevant to the Powertrain Domain.

This document explains design decisions that lead to the standardized applications

The sensor actuator pattern described in this document is not specific to the powertrain domain but can be applied to other domains too, e.g. the chassis domain.

*NOTE: If any information in diagrams or text (or conclusions drawn from them) conflict with the information in [\[2\]](#page-5-1) or [\[3\]](#page-5-2) or [\[3b\]](#page-5-3) and this is not explicitly mentioned the in-*

*formation in [\[2\]](#page-5-1) or [\[3\]](#page-5-2) or [\[3b\],](#page-5-3) resp., should be regarded as definitive.* 

5 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-5-0"></span>**2 References**

<span id="page-5-6"></span>[1] SW-C and System Modeling Guide AUTOSAR\_TR\_SW-CModelingGuide

<span id="page-5-2"></span>[3] XML Specification of Application Interfaces

AUTOSAR\_MOD\_AISpecificationExamples

Naming Aspects including Automatic Generation

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_StandardizationTemplate

[11] AUTOSAR TR AIDesignPatternCatalogue AUTOSAR\_TR\_AIDesignPatternCatalogue

AUTOSAR\_EXP\_AIChassisExplanation

<span id="page-5-5"></span>[4] Explanation of Application Interfaces of the Chassis Domain

AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-5-9"></span>[5] Unique Names for Documentation, Measurement and Calibration: Modeling and

<span id="page-5-1"></span>[2] Table of Application Interfaces AUTOSAR\_MOD\_AITable

AUTOSAR\_MOD\_AISpecification

<span id="page-5-3"></span>[3b] Application Interfaces Examples

<span id="page-5-8"></span>[6] Software Component Template

<span id="page-5-7"></span>[7] Standardization Template

[8] ANTLR parser generator V3

[http://www.antlr.org](http://www.antlr.org/)

[9] Virtual Function Bus AUTOSAR\_EXP\_VFB

AUTOSAR\_TR\_Glossary

<span id="page-5-4"></span>[10] Glossary

6 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-6-0"></span>**3 Description of Terms and Concepts**

For abbreviations used in this document please refer to the keyword list in [\[2\]](#page-5-1) (as

Additionally please also refer to [\[10\]](#page-5-4) for explanation of commonly used terms and

**3.2 Terminology – Torque within the Powertrain Domain**

<span id="page-6-1"></span>**3.1 Abbreviations**

.xls) and in [\[3\]](#page-5-2) (as .arxml).

<span id="page-6-2"></span>abbreviations within AUTOSAR.

7 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

----------------------------------------------------------------------------------------------------------

Powertrain Domain

**Sign definition for torque at clutch / torque at wheels:**

**3.3 Terminology – Fast and Slow Torque Requests**

changes is almost instantaneous, especially at higher engine speeds.

from the powertrain to the wheels.

from the wheels to the powertrain.

nator, airconditioning, power steering etc..

wheels and powertrain.

**Engine Clutch:**

tion timing.

tle control.

<span id="page-7-0"></span>and electric machine.

**Ancillary torque losses:**

Positive value means that torque is transmitted from the engine to the drivetrain /

Negative value means that torque is transmitted from the drivetrain to the engine /

Zero means that no torque is transmitted between engine and drivetrain / between

Ancillary torque losses are losses with influence on torque at clutch caused by alter-

For Hybrid Systems an additional clutch can be present between combustion engine

Many torque request interfaces have the additional descriptors "Fast" or "Slow". These descriptors are relevant to gasoline spark ignition engines, whose torque output can be modified by means of throttle angle (and hence air mass) and ignition timing. In general, the torque output responds slowly to changes in throttle angle due to fluid dynamics in the manifold and cylinder head. The reaction to ignition timing

"Fast" refers to the "immediate" / "instant" torque request, typically achieved by igni-

"Slow" refers to the longer term or "torque reserve" request, usually the input to throt-

Note that a gasoline engine running at optimum ignition timing cannot **increase**  torque quickly as the throttle is the only means for the increase. However, preemptively opening the throttle and running with retarded ignition to maintain the the original (lower) torque allows the torque to be increased quickly by ignition a short time in the future. This operation is usually achieved by setting the "Slow" torque request to be greater than the "Fast" torque request to provide this "torque reserve",

allowing the torque to be rapidly increased by increasing the "Fast" request.

8 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

Slow Torque request

Torque "Reserve" Requested

Fast Torque request

Delivered Air Charge

> Torque Reserve Available Actual Ignition

**Figure 1: The Torque Reserve concept, with "Fast" and "Slow" torque requests**

For conventional diesel engines only the fast torque interfaces are relevant. However, future diesel engines could have the possibility to use both fast and slow torque inter-

Requested Air Charge

Base Ignition

Torque Realised

faces.

Ignition

Torque request

Air Mass

9 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-9-0"></span>**3.4 Typical combinations of signals for transmission shift interven-**

A) Torque request via one torque signal, which can transmit increasing and reducing torque requests *Transmission: Torque at Clutch Requested by Transmission for Shift* 

in combination with a Request for realization type, which defines if the request on the

- One torque signal defines the "maximum torque", which reflects the upper limit of the allowed torque. This is used to request a reducing torque intervention, *Transmission: Maximum Torque at Clutch Requested by Trans-*

- The other torque signal defines the "minimum torque", which reflects the lower limit of the requested torque. This is used to request an increasing torque intervention, *Transmission: Minimum Torque at Clutch Requested* 

- The signal for realization type defines, if the request is an absolute one

Both possibilities may be accompanied project specific by extended or more detailed

- Intervention mode, which requests that the intervention has to be realized

- A torque reserve (which has no influence to "torque at clutch") and its request for realization type. These two signals prepare the possibility for an

upcoming fast increasing torque intervention on gasoline engines.

(request to decrease/increase torque TO ….Nm) or a relative one (request to decrease/increase torque BY ….Nm), *Transmission: Request for Realization Type of Max and Min Torque at Clutch Requested by Transmission* 

torque signal is an increasing or a reducing one, an absolute or a relative one *Transmission: Request for Realisation Type of Torque at Clutch Requested by* 

B) Request via two torque signals and one signal for realization type:

*by Transmission for Shift Intervention on Fast Path,*

*mission for Shift Intervention on Fast Path,*

*for Shift Intervention on Fast and Slow Path.*

by ignition angle and/or air and/or cylinder cut off.

Basically there are two different possibilities to transmit a transmission torque at

**tion**

clutch request:

or

*Intervention on Fast Path*

requirements as, for example,

*Transmission for Shift Intervention on Fast Path*

10 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

Request for shift intervention concerning possibility A:

*relative*

Request for shift intervention concerning possibility B:

*Request for a fast reducing intervention*

*Request for an increasing or reducing intervention*

*absolute minimum / absolute maximum / absolute exact /* 

*Request for intervention mode: ignition angle and cylinder cut-off / ignition angle / ignition angle and air / air / cylinder* 

*Request for realisation type:*

*Reduce / increase torque to ….Nm.*

*Reduce / increase torque by ….Nm.*

*cut-off / cylinder cut-off and air* 

*Definition of "absolute":*

*Definition of "relative":*

*Request for a fast increasing intervention*

*Detailed signal content see XXXX*

*Reduce / increase torque to ….Nm.*

*Reduce / increase torque by ….Nm.*

*Request for realization type: absolute / relative Definition of "absolute":*

*Definition of "relative":*

*Request for a slow reducing intervention*

*Request for a slow increasing intervention*

*Detailed signal content see XXXX*

*Detailed signal content see XXXX*

*angle / cylinder cut-off.*

*Request for intervention mode of the "Request for a fast reducing intervention": ignition angle and cylinder cut-off / ignition* 

Transmission: **Maximum** Torque at Clutch Requested by Transmission for Shift Intervention **on Fast Path**

Intervention Mode Permitted for Torque at Clutch Requested for Shift Intervention on Fast Path

Transmission: Torque at Clutch Requested by Transmission for Shift Intervention on Fast Path Transmission: Request for Realisation Type of Torque at Clutch Requested by Transmission for Shift Intervention on Fast Path

Transmission: **Minimum**  Torque at Clutch Requested by Transmission for Shift Intervention **on Fast Path**

Intervention Mode Permitted for Maximum Torque at Clutch Requested for Shift Intervention on Fast Path

Transmission: Request for Realization Type of Max and Min Torque at Clutch Requested by Transmission for Shift Intervention on Fast and Slow Path

Transmission: **Maximum** Torque at Clutch Requested by Transmission for Shift Intervention **on Slow Path:**

Transmission: **Minimum**  Torque at Clutch Requested by Transmission for Shift Intervention **on Slow Path** 

Transmission: Torque Reserve at Clutch Requested by Transmission Transmission: Realization Type of Torque Reserve at Clutch Requested by Transmission

11 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

*Request for realisation type of the torque reserve:*

Request for a torque reserve as add on for possibilities A and B:

*Predicted non-binding information about an upcoming fast increasing engine intervention. Initiates a* 

*absolute / relative*

*torque reserve.*

Powertrain Domain

*Signals initiate a real torque modification* 

*Signals initiate a real torque modification* 

*Signals must not initiate a real torque modification! Consideration has to be* 

*neutral for torque at clutch!*

<span id="page-11-0"></span>**3.5 Overview of AUTOSAR torque application interfaces**

Note: Obsolete Interfaces from before AUTOSAR 4.1.1 are still included.

Maximum spark retard

and speed

Setpoint

Maximum spark retard

Setpoint

Maximum air mass at current speed

**Overview of AUTOSAR crankshaft torque interfaces**

Minimum air mass at current speed

> Additional interfaces: **PtTqResvEng**

**EngTqResvPt**

**EngTqCrksftMaxProtn**

**PtTqCrksftReqSlow**

**PtTqCrksftReqFast**

Torque intervention

Maximum Allowed Torque at Crankshaft for Engine Protection

Crankshaft Torque Request to be realized by the Slow Path of Powertrain

Crankshaft Torque Request to be realized by the Fast Path of Powertrain

Torque Reserve Request from Powertrain to Engine

Torque Reserve Request from Engine to Powertrain

<ShortName of Powertrain Port>/ <ShortName of Chassis Port>]

Engine Torque at Crankshaft Current air mass

Current parameters (spark retard, lambda etc.)

Legend within [Figure 2:](#page-11-1)

Upper limit of data type

**EngTqCrksftMaxFast**

**EngTqCrksftMax**

**EngTqCrksftMinFast**

**EngTqCrksftMinBasc**

**EngTqCrksftMinWoCutOff**

**EngTqCrksft**

Maximum Engine Torque at Crankshaft Fast Path

Maximum Engine Torque at Crankshaft

**EngTqCrksftMaxOptmCdn / EngTqCrksftMaxSpdCur** Maximum Engine Torque at Crankshaft at Optimum Conditions Engine: Maximum Torque at Crankshaft at Current Speed

Minimum Engine Torque at Crankshaft Fast Path

<LongName of Port>

0

Indicated torque

**EngTqCrksftMin**

Lower limit of data type

Minimum Engine Torque at Crankshaft considering all engine losses

Minimum Engine Torque at Crankshaft for Powertrain realized by Slow Path

Minimum Engine Torque at Crankshaft for Powertrain realized by Slow and Fast Path

<span id="page-11-1"></span>**Figure 2: Overview of AUTOSAR crankshaft torque interfaces**

Crankshaft torque

12 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

**TrsmTqCluMaxProtn**

**TrsmTqCluMaxFast**

**TrsmTqCluStandStillPred/TrsmTqCluStandStill** Transmission: (Predicted) Transmission Torque

**TrsmTqCluMinSlow** 

**TrsmTqCluMinFast** 

**TrsmTqCluMaxSlow** 

**DrvReqTqCluSlow / TqSlowAtCluReqdByDrvr** Driver Request of Clutch Torque (Slow Path) **DrvReqTqCluFast / TqFastAtCluReqdByDrvr** Driver Request of Torque at Clutch Fast Path

**TrsmTqCluFast**

at Clutch in Standstill

Transmission: Torque at Clutch Requested by Transmission for Shift Intervention on Fast Path

Possible range for driver request

**Overview of AUTOSAR torque at clutch interfaces (1)**

Transmission: Maximum Torque at Clutch Requested by Transmission for Gearbox Protection

Transmission: Maximum Torque at Clutch Requested by Transmission for Shift Intervention on Fast Path

Transmission: Minimum Torque at Clutch Requested by Transmission for Shift Intervention on Slow Path

Minimum Powertrain Clutch Torque Requested by Electronic Stability Control (ESC)

Transmission: Minimum Torque at Clutch Requested by Transmission for Shift Intervention on Fast Path

Transmission for Gearbox Protection

Transmission: Minimum Torque at Clutch Requested by

**TrsmTqCluMinProtnReq**

Transmission: Maximum Torque at Clutch Requested by Transmission for Shift Intervention on Slow Path

13 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

0

**PtTqCluDyn** Powertrain: Dynamic Torque at Clutch

**PtTqCluMinDrv**

at Clutch Fast Path

**PtEngTqCrksftMinFast** Powertrain: Minimum Engine Torque

Powertrain: Minimum Available Torque at Clutch for Driver

Powertrain: Maximum Available Torque at Clutch for Driver

Powertrain: Maximum Torque at Clutch at Current Clutch Speed

Setpoint

**EngTqDynJ**

**EmTqDynJ** Electric Machine Dynamic Moment of Inertia

**Figure 3: Overview of AUTOSAR torque at clutch interfaces (1)**

Engine Dynamic Moment of Inertia

Moment of inertia of engine external components (no signal)

Upper limit of data type

**PtTqCluMaxSpdCluCur**

**PtTqCluMaxDrv**

**PtTqClu / EngTqActAtClu**  Powertrain: Torque at Clutch **PtTqCluDynJ** Powertrain: Dynamic Moment of Inertia at Clutch

Lower limit of data type

Minimum Engine Torque at Clutch

**EngTqCluMin**

Powertrain Domain

**TrsmTqCluResvReq** Transmission: Torque Reserve at Clutch Requested by Transmission

**EscTqCluPtMaxFast / EngTqDecAtCluReqByEscFast** Maximum Powertrain Clutch Torque Requested by Electronic Stability Control (ESC) Fast Path (also EscTqWhlPtMaxFast exists)

**EscTqCluPtMin / EngTqIncAtCluReqdByEsc**

(also EscTorqueWheelPowertrainMinimumFast/Slow exist)

**EscTqCluPtMaxSlow / EngTqDecAtCluReqByEscSlow** Maximum Powertrain Clutch Torque Requested by Electronic Stability Control (ESC) Slow Path (also EscTqWhlPtMaxSlow exists)

**Overview of AUTOSAR torque at clutch interfaces (2)**

Setpoint

**TrsmTqCluMinSlow**

Example:

**TrsmTqCluMinFast**

**TrsmTqCluMaxFast**

**TrsmTqCluMaxSlow**

e.g. delay

Intervention on Fast Path

Intervention on Slow Path

**PtTqCluWoTrsmIntv**

Slow and fast torque request from the driver are identical Slow and fast torque reduction is requested by transmission

**PtTqCluReqWoTrsmIntv**

Clutch at Target Speed

14 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

0

Torque at clutch

Upper limit of data type

**DrvReqTqCluSlow / TqSlowAtCluReqdByDrvr** Driver Request of Clutch Torque (Slow Path) **DrvReqTqCluFast / TqFastAtCluReqdByDrvr** Driver Request of Torque at Clutch Fast Path

**PtTqClu / EngTqActAtClu** Powertrain: Torque at Clutch

Lower limit of data type

**Figure 4: Overview of AUTOSAR torque at clutch interfaces (2)**

Powertrain Domain

AUTOSAR CP Release 4.3.0

Transmission: Maximum Torque at Clutch Requested by Transmission for Shift

Transmission: Minimum Torque at Clutch Requested by Transmission for Shift Intervention on Slow Path

Transmission: Minimum Torque at Clutch Requested by Transmission for Shift Intervention on Fast Path

Transmission: Maximum Torque at Clutch Requested by Transmission for Shift

**PtTqCluTarGear / PtDrvReqTqCluVirtEngSpd** Powertrain: Predicted Torque at Clutch at Target Gear Powertrain: Virtual Driver Request of Torque at

Powertrain: Torque at Clutch without Transmission Intervention

Powertrain: Requested Torque at Clutch without Transmission Intervention

**Overview of AUTOSAR torque loss interfaces**

**HvacTq**

**HvacTqReq**

**PtTqMaxHvac**

Mechanical Torque for A/C Compressor

Requested Mechanical Torque for A/C Compressor

**TrsmTqOilPmp**  Transmission Oil Pump Load **TrsmTqOilPmpReq**

**PtTqMaxTrsmOilPmp**

Powertrain: Maximum Allowed Torque for A/C Compressor

Requested Transmission Oil Pump Load

Powertrain: Maximum Allowed Transmission Oil Pump Load

**TrsmTqLoss** Transmission: Transmission Torque Losses

Torque

Upper limit of data type

Lower limit of data type

Alternator Mechanical Torque (Load)

Requested Mechanical Torque for Alternator (Generator) at Engine Crank Shaft

Powertrain: Maximum Allowed Mechanical Load for Alternator (Generator) at

**SteerTq / SteerLoadHyd**

**PtTqMaxSteer /**

Engine Crank Shaft

**SteerTqReq / SteerLoadHydReq**

**Figure 5: Overview of AUTOSAR torque loss interfaces**

Hydraulic Power Steering Load at Engine Crank Shaft

Requested Hydraulic Power Steering Load at Engine Crank Shaft

Powertrain: Maximum Allowed Mechanical Load for Steering at

**AltTq**

**AltTqReq**

**PtTqMaxAlt**

Engine Crank Shaft.

15 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

**EscTqWhlPtMaxFast / PtTqDecAtWhlsReqdByEscFast** Maximum Powertrain Wheel Torque Requested by Electronic Stability

**EscTqWhlPtMinSlow / PtTqIncAtWhlsReqdByEscSlow** Minimum Powertrain Wheel Torque Requested by Electronic Stability

Control (ESC) Slow Path (also EscTqCluPtMin exists) **EscTqWhlPtMinFast / PtTqIncAtWhlsReqdByEscFast** Minimum Powertrain Wheel Torque Requested by Electronic Stability

Control (ESC) Fast Path (also EscTqCluPtMin exists)

**EscTqWhlPtMaxSlow / PtTqDecAtWhlsReqdByEscSlow** Maximum Powertrain Wheel Torque Requested by Electronic Stability Control (ESC) Slow Path (also EscTqCluPtMaxSlow exists)

Safety Torque Limit calculated from the Vehicle's Maximum Speed

Powertrain: Total Requested Propulsion Wheel Torque by the Driver or Vehicle

Powertrain: Total Requested Propulsion Wheel Torque (Driver, VLC, ESP)

**VehTqWhlMaxSftyLimn**

Longitudinal Control (VLC) **PtTqWhlReq / PtTqTotReqdAtWhls**

Control (ESC) Fast Path (also EscTqCluPtMaxFast exists)

**PtTqWhlReqDrvVlc / PtTqTotReqdAtWhlsForVlc**

16 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

0

Torque at wheel

Upper limit of data type

**PtTqWhlMaxDrv** 

**PtTqWhlMax / PtTqTotAvlMaxAtWhls** Powertrain: Maximum Possible Total Torque at Wheels

for Driver (maximum air mass at current speed)

**PtTqWhlMinWoCutOff / PtTqTotAvlMinAtWhls**

Torque Delivered by the Powertrain to the Individual Wheels

**PtTqWhl / PtTqTotActAtWhls** Total wheel torque provided by powertrain

**PtTqWhlInd / PtTqActAtWhls**

**DrvReqTqWhlSlow**

Maximum Possible Total Torque at Wheels at Optimum Conditions Delivered by Powertrain

**VlcTqWhlPtMax / PtTqTotMaxAtWhlsReqdByVlc** Maximum Torque at Wheel by Vehicle Longitudinal Control (VLC)

Minimum Possible Total Powertrain Torque at Wheels Without Complete Fuel Cut Off

Minimum Available Total Powertrain Torque at Wheels (with fuel cut-off)

**VlcTqWhlPtMin / PtTqTotMinAtWhlsReqdByVlc** Minimum Torque at Wheel by Vehicle Longitudinal Control (VLC)

**Figure 6: Overview of AUTOSAR torque at wheel interfaces**

Setpoint

**DrvReqTqWhlFast**

Minimum Possible Total Torque at Wheels Delivered by Powertrain for Driver (with or without fuel cut-off)

Driver Request of Wheel Torque (Slow Torque Path)

**Overview of AUTOSAR torque at wheel interfaces**

Possible range for driver request

Driver Request of Wheel Torque (Fast Torque Path)

Lower limit of data type

**PtTqWhlMinDrv**

**PtTqWhlMin**

Powertrain Domain

The following figures give an overview of the domain or functional architecture. They not necessarily give a complete picture but show the most relevant interconnections

<span id="page-16-0"></span>**4 Architecture Overview**

**Figure 7: Overview of Functional Architecture**

**Figure 8: Detail – Combustion Engine Domain Architecture**

and components.

17 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

Transmission System

Transmission

Transm. System Coord.

*Transmission System Architecture*

(slow/fast)

**V**ehicle **L**ongitudinal **C**ontrol

Brake System

ESC

Chassis

v1.04

requested powertrain torque at wheel

Min. / Max. Total Powertrain torque at wheels requested by VLC

Max./ Min. Total Powertrain torque at wheels requested by Stability Control

Powertrain Torque Distribution to Wheels requested by AWD Actual Powertrain Torque At Wheels From Transm. System

**Figure 9: Detail –Transmission System Domain Architecture**

Chassis Powertrain

requested gearbox output torque

**P**ower **T**rain **C**oordinator (prioritisation, optimiser, distribution)

PT Ratio

Coordinator Target Gear;

Actual Gear Requested Gear

Powertrain Torque Distribution To Wheels Requested By PTC Actual Powertrain Torque At Wheels

18 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

AUTOSAR CP Release 4.3.0

Drivetrain Torque Distribution

> Torque Vectoring Axle Transm.

Gear State, Transmission Torque

Differential Lock

> Transfer Case

<span id="page-18-0"></span>**5 Description of Exemplary Software Components**

<span id="page-18-1"></span>**5.1 Powertrain Coordinator – PTC (PtCoorr)**

stop management (conventional & hybrid Powertrains).

control/coordination of auxiliary drivers/actuators.

**5.2 Transmission System (Trsm)**

calculation of requests to other systems.

train, including:

and clutch status.

For being able to use and understand the standardized application interfaces a typical domain architecture was used as basis for demonstrating the signal flow. The components of this example domain architecture are described in the following.

This composition includes all functions that coordinate the operation of the Power-

*Powertrain operation mode* – management of states of all actuators (e.g. combustion engine, clutch(es), transmission, electric motors, etc.), including engine start /

*Powertrain torque coordination* – Torque coordination at Powertrain (PT) level, torque prioritisation, torque distribution for realisation at at PT level, torque reserve request for the PTC, pre-coordination of driveability functions for hybrids, Powertrain driveability filters, determination of total Powertrain losses for torque calculation, wheel torque calculation (min, max, consolidated), torque at clutch calculation (min, max, consolidated), transformation of torque set point from wheel torque to torque at clutch, transformation of torque set point from torque at clutch to torque at crankshaft,

*Powertrain speed coordination* – Maximum speed limitation coordination (for protection of all PT components from damage from over speed) and coordination of idle

*Powertrain ratio coordination* – all transmission ratio set point logic. Note that real-

*Transmission system coordination* **–** Determines the torque and speed ratio over transmission, converter and differential, including the calculation of torque losses in the transmission system. Coordinates mechanical protection of the Drivetrain (gear-

For manual transmission, this function includes the determination of the current gear

*Transmission* **–** Management of particular states in the transmission, including shift transition, driving off situation, creeping mode etc.. In case of shift transition, this

Control of transmission actuators to adjust the gear to the target gear (or to adjust the gear ratio to the target gear ratio in case of CVT). Gear ratio means the theoretical / physical ratio belonging to each gear and not any actual measured value. Control of

Calculates the torque gain of a hydrodynamic converter and the torque required to the converter input side in idle, etc. and controls clutch or converter actuators. All functionality related to the protection of the transmission, including calculation of torque limitation, measurement or calculation of gearbox oil temperature, etc., and

speed / engine speed set point requests from all sources, e.g. transmission.

This composition includes all functions of the transmission system, including:

<span id="page-18-2"></span>isation of ratio set point is carried out by transmission system, not PTC.

box, driveshafts, etc.), including calculation of torque limitation.

functionality calculates torque requests to optimise the transition.

gearbox countershaft (low/higher range) actuators is not included.

19 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

*Example of signal flow of gear signals during an single upshift or downshift*

Gear is engaged Delay time till Requested

Time till Target

Figure 10: Example of signal flow of gear signals during a single upshift or downshift

*Drivetrain Torque Distribution (DtTqDibtn) Transfer Case* **–** All functionality related to the transfer case, which manages the torque distribution between front and rear

*Drivetrain Torque Distribution (DtTqDibtn) Torque vectoring axle transmission* – All functionality related to active distribution of powertrain torque to all four wheels

For additional information on Drivetrain Torque Distribution (DtTqDibtn) please also

This composition includes all functions directly related to the operation and control of the vehicle's combustion engine. The following sections, [5.3.1](#page-19-1) to [5.3.3](#page-20-1) inclusive, define the components as a result of Combustion Engine functionality decomposition

wheels. Does not include the calculation of the distribution set point.

individually. Does not include the calculation of the distribution set point.

*Drivetrain Torque Distribution (DtTqDibtn) Differential Lock* – All functionality related to the differential(s), which manage the torque distribution between left and right wheels, for example locking of the differential. Does not include the calculation

TrsmNrGearReq

Upshift:

Downshift:

<span id="page-19-0"></span>refer to [\[4\].](#page-5-5)

<span id="page-19-1"></span>agreed to date.

TrsmNrGearTar Transmission: Target Gear TrsmNrGearAct Transmission: Actual Gear

TrsmNrGearReq

TrsmNrGearTar Transmission: Target Gear TrsmNrGearAct Transmission: Actual Gear

of the distribution set point.

**5.3 Combustion Engine (CmbEng)**

**5.3.1 Engine Speed and Position (EngSpdAndPosn)**

cluding the synchronisation on between crankshaft and camshaft.

Transmission: Requested Gear

Gear is confirmed by transmission

Transmission: Requested Gear

20 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Functions that provide all parameters linked to engine shaft position and speed, in-

Powertrain Domain

AUTOSAR CP Release 4.3.0

t

EngN Engine Speed VehVLgt Vehicle Speed (Longitudinal)

t

EngN Engine Speed VehVLgt Vehicle Speed (Longitudinal)

Crankshaft and camshaft signal acquisition.

<span id="page-20-0"></span>Related diagnosis and plausibility checks.

**5.3.2 Engine Torque Mode Management (EngTqModMngt)**

<span id="page-20-1"></span>**5.3.3 Combustion Engine: Miscellaneous (CmbEngMisc)**

<span id="page-20-2"></span>(more appropriate) provider or receiver components / compositions.

<span id="page-20-4"></span>this functionality interprets the driver request as a torque request.

**5.4.3 Safety Vehicle Speed Limitation (VehSpdLimnForSfty)**

**5.4.2 Accelerator Pedal Position (AccrPedlPosn)**

**5.4 Vehicle Motion relevant for Powertrain (VehMtnForPt)**

Calculation of the relative camshaft position for systems with variable valve timing

Includes calculation of engine torque set point, realisation of that set point (coordination of air / fuel / ignition, etc.), determination of consolidated engine torque, control of engine speed (idle / off-idle / limitation), and management of engine modes (including overall mode, modes for realisation of engine start & stop, and combustion modes).

Combustion Engine Misc gathers together miscellaneous engine interfaces. In general these are common data required for correct operation of the engine (engine temperature, ambient air pressure and battery voltage) or required for fail-safe actions (crash status). The way in which these interfaces are used is not standardised In future AUTOSAR releases, it is likely that these interfaces may be moved to different

This composition includes Powertrain functions related to vehicle motion. The following sections, [5.4.1](#page-20-3) to [5.4.3](#page-20-5) inclusive, define the components that have so far been

Driver-specific conversion of accelerator pedal position to requested torque: determines the driver request related to the motion of the vehicle. For longitudinal motion,

The component calculates a percentage from the acquired position of the sensor, and contains plausibility checks to ensure the information. Kick-down detection is

Calculation of the engine position.

<span id="page-20-3"></span>agreed as part of this composition.

**5.4.1 Driver Request (DrvReq)**

<span id="page-20-5"></span>included in this component.

tionality.

and/or lift.

21 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Hard limitation of vehicle speed by engine torque reduction, without any comfort func-

Powertrain Domain

<span id="page-21-0"></span>**5.4.4 Vehicle Motion (Powertrain): Miscellaneous (VehMtnForPtMisc)**

excluded that they are moved to components that already exist.

**5.5 Powertrain: Miscellaneous (PtMisc)**

component or the component is missing.

nents that already exist.

<span id="page-21-1"></span>but it is not yet decided which component or the component is missing.

VehMtnForPtMisc gathers together miscellaneous interfaces in the context of vehicle motion powertrain. The way in which these interfaces are used is not standardised. In future AUTOSAR releases, it is likely that these interfaces may be moved to different (more appropriate) provider or receiver components / compositions. It is even not

VehMtnForPtMisc e.g. is used to close open interfaces in the case that it is committed that some component within vehicle motion powertrain will request or provide it

PtMisc gathers together miscellaneous powertrain interfaces. The way in which these interfaces are used is not standardised. In future AUTOSAR releases, it is likely that these interfaces may be moved to different (more appropriate) provider or receiver components / compositions. It is even not excluded that they are moved to compo-

PtMisc e.g. is used to close open interfaces in the case that it is committed that some component within powertrain will request or provide it but it is not yet decided which

22 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-22-0"></span>**6 Additional Information**

tionalities.

<span id="page-22-4"></span>**6.3.1 Scope**

engine.

<span id="page-22-2"></span>SW-C plus other SW-Cs.

**6.2 Functional safety**

low level, and

functional level.

<span id="page-22-1"></span>**6.1 Differences between SW-Cs and ECUs**

Many Powertrain signals are safety-relevant, therefore

<span id="page-22-3"></span>fulfill the safety requirements on each specific project.

<span id="page-22-5"></span>In this document only passenger cars are considered.

**6.3.2 PTC Composition (PtCoorr)**

<span id="page-22-6"></span>the PTC sub-components.

**6.3.3 Definition of overboost**

The SW components defined in chapter [4](#page-16-0) are not to be confused with an ECU's func-

For example, a combustion engine control ECU may contain the Combustion Engine

The AUTOSAR RTE will provide reliable communication for these signals at the

Diagnostics and safety concepts for these signals must be applied at the higher,

AUTOSAR does not provide a Safety Concept for Powertrain systems. This must be done at the project level. This means that the specified interfaces must be checked to

**6.3 Powertrain Application Interfaces - Decisions / Assumptions**

The PTC is not an atomic AUTOSAR SW-Component. In fact its functionalities should be separated, into several sub-components. These sub-components will

communicate with each other and with AUTOSAR SW-Components outside the PTC. The interfaces between the sub-components are not in the current scope, which is restricted to the definition of main interfaces between the non-PTC components and

23 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Overboost is a state in which the maximum torque which the combustion engine can deliver is increased for a limited period of time. Depending on the engine type, this could be realised, for example, as an increase in boost pressure on a turbocharged

Powertrain Domain

<span id="page-23-0"></span>**6.3.4 Coordination at the vehicle level**

DrvReqTqWhlFast Driver request of wheel torque (fast torque path)

in the scope of the Powertrain Application Interfaces.

<span id="page-23-1"></span>vehicle level issues relevant to the powertrain domain.

Coordination of vehicle energy (mechanical / electrical / thermal), vehicle operation modes, vehicle personalisation, etc., should be done at the vehicle level. This is not

The composition VehMtnForPtMisc was added to [\[2\]](#page-5-1) as an interim solution for some

[Figure 11](#page-23-2) and [12,](#page-24-1) [unterhalb,](#page-23-2) shows how the VLC and Stability Control torques requests could be arbitrated with the Driver Request. This is just an example to illustrate the concept behind the powertrain torque request interfaces defined in [\[2\],](#page-5-1) it is

by the driver or VLC PtFlgDrvOvrdVlc Driver Request Overrides VLC (=1 if both values are equal)

Min

**6.3.5 PTC Arbitration between Driver and Chassis torque requests**

not intended to standardise the arbitration behavior in the PTC.

**EscTqWhlPtMinSlow Minimum powertrain wheel torque requested by ESC slow path (MSR)**

**EscTqWhlPtMaxSlow Maximum powertrain wheel torque requested by ESC slow path (ASR)**

**EngTqCrksftMinWoCutOff**

**VlcTqWhlPtMax**

**Maximum torque at wheel by VLC**

**(MSR) EscTqWhlPtMaxFast Maximum powertrain wheel torque requested by ESC fast path (ASR)**

**Minimum powertrain wheel torque**

**(request based on wheel torque)**

v2.02 **requested by ESC fast path**

Max

setpoint **VlcTqWhlPtMin Minimum torque at wheel by VLC**

=

24 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

<span id="page-23-2"></span>**Figure 11: Example of possible PTC arbitration between Driver and Chassis torque requests** 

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

Powertrain Domain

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

25 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Max

DrvReqTqWhlFast Driver request of wheel torque (fast torque path)

> **EscTqCluPtMaxFast Maximum powertrain clutch torque requested by ESC fast path (ASR)**

<span id="page-24-0"></span>**(request based on clutch torque)**

**train domain**

**Kind of modeling or as-**

All *SenderReceiverInterface*s standardized are assumed to

**sumptions**

be measurable.

**EscTqCluPtMin Minimum powertrain clutch torque requested by ESC (MSR)**

<span id="page-24-1"></span>v2.02

**EscTqCluPtMaxSlow Maximum powertrain clutch torque requested by ESC slow path (ASR)**

**Maximum torque at wheel by VLC**

**VlcTqWhlPtMax**

setpoint **VlcTqWhlPtMin Minimum torque at wheel by VLC**

=

Min

Conversion to wheel TQ

Conversion to wheel TQ

Conversion to wheel TQ

**Figure 12: Example of possible PTC arbitration between Driver and Chassis torque requests** 

**6.3.6 Assumptions on modeling style and naming aspects specific for power-**

AUTOSAR provides a guideline for modeling and naming of model elements [\(\[1\]\)](#page-5-6).

There are architectural design patterns like the sensor actuator design pattern de-

In this section only additional patterns and modeling styles followed are explained to get an overall understanding of the signals standardized for the powertrain domain.

Please note: Here standardized ports or port interfaces mean standardized port pro-

**Kind of Modeling in general** applied within powertrain domain, especially if the sys-

In earlier versions of the standard [\[2\]](#page-5-1) the standard did not contain information about calibration and

Since R4.0.3 all data types allow measurement by default (see generated .arxml [\[3\]\)](#page-5-2). So our implicit assumption that all signals are measurable is ful-

**Rationale**

measurement.

scribed in [11] that also include modeling and naming aspects.

totype blueprints or port interface blueprints [\[7\].](#page-5-7)

tem modeling guideline [\[1\]](#page-5-6) gives some freedom**.** 

wheel torque by the driver or VLC PtFlgDrvOvrdVlc Driver Request Overrides VLC (=1 if both values are equal)

Powertrain Domain

Within our example components all ports are assumed to be optional. The ports are derived from the port prototype blueprints with the same name. It is optional per default that port prototype blueprints are allowed to be used but not necessarily used in every

In previous releases without blueprints this assumption was very important because there was no variant handling done in [\[2\].](#page-5-1) So within the powertrain domain it was assumed that all ports are optional. Since only ports but no components are standardized this was even more important: it means that a supplier or OEM may create a single SW-C (Software Component) and use only the standardized ports that are relevant for this SW-C in his sw archi-

Ports are attached to SW-C. Since SW-C are not standardized only port interfaces were really subject

With Release 4.0 the standardization of ports is supported by using so-called *PortPrototypeBlueprints* in

AUTOSAR meta model are still in use and the existing tools do not yet fully support *PortPrototypeBlue-*

To be backward compatible and to enable the easy introduction of the standardized application interfaces within the powertrain domain not all features of the meta model (like e.g. connectiong of compatible interfaces with different port interface short names)

A second reason was that [\[2\]](#page-5-1) does not support connecting of compatible interfaces with different port

Disadvantage of solution 2) would have been that many ports would have been assumed to be compatible by tools because identical data prototype names (with compatible interfaces) allow an auto-

Within specification tools like e.g. ASCET-SD or

of usage in projects up to Release 3.1.

However, in practice older versions of the

therefore were yet fully exploited.

There were only two alternatives:

- using name "Val" for Value

**Kind of Modeling in general** applied within powertrain domain, especially if the sys-

**Rationale**

filled.

project.

tecture.

*prints*.

the meta model.

tem modeling guideline [\[1\]](#page-5-6) gives some freedom**.** 

**Kind of modeling or as-**

All ports are assumed to be

Port interfaces are not designed to be reused: there is a 1:1 relationship between port and port interface. The port interface has the same name as the port + an additional index as required by the System Modeling Guideline

If powertrain is not the provider then the rules of other do-

If a port interface contains exactly one data prototype its name is identical to the port interface excluding the trailing

mains are respected.

**sumptions**

optional.

[\[1\].](#page-5-6)

Exception:

index.

26 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

matic connection.

interface short names.

- using full name

Powertrain Domain

MATLAB/Simulink it might be possible to only show the data prototype name and to not display the port

Within the powertrain domain it was an important design goal to use as few data types as possible.

The [\[2\]](#page-5-1) does not support the reuse of computation methods, only of data types. But reuse of computation methods should be considered for the next re-

This kind of modeling allows the biggest flexibility in

On assembly level e.g. it is not allowed that the rport has more data prototypes than the p-ports [\(\[6\],](#page-5-8) figure 6.3). Therefore in such cases, when several data prototypes are part of one r-port the data prototypes themselves cannot be assumed to be optional,

In older versions of the AUTOSAR standard is was not allowed that a sub-component provides only part of the port, i.e. if several data prototypes were part of a port interface it was implicitly standardized that there is one SW-C providing it. When splitting the information on several port interfaces each data pro-

totype might be provided by a different SW-C.

other more flexible possibilities to do so.

The rationale is similar to the one stated for the assumption to only define one *DataPrototype* per *Port-*

Since within the powertrain domain *PortInterface*s with multiple *DataPrototype*s are seldomly used, there is no necessity to use records and it is assumed that timing related aspects of the data prototypes are to be handled separately, that there are

In Powertrain ECUs there are thousands of calibration relevant data. So it is important to apply the System Modeling Guideline [\[1\]](#page-5-6) in a way that automatic generation of display names is possible.

**Kind of Modeling in general** applied within powertrain domain, especially if the sys-

interface or port name.

implementing the standard.

only the complete r-port.

**Rationale**

lease.

*Interface*.

**Specific Naming Assumptions for Powertrain Domain**

**Assumption Rationale**

The names were chosen such that automatic generation of display names is possible.

tem modeling guideline [\[1\]](#page-5-6) gives some freedom**.** 

**Kind of modeling or as-**

The reuse of data types was explicit goal within the power-

Computation methods were not subject to reuse yet.

In most cases only one data prototype was defined per

In most cases no records were used to define port inter-

faces.

**sumptions**

train domain.

port interface.

27 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

See [\[5\]](#page-5-9) for details. In general the keyword abbre- Reason for doing so is to have short names when-

Powertrain Domain

ever possible (see [TR\_MCM\_70020] in [\[5\]\)](#page-5-9)

ever possible (see [TR\_MCM\_70020] in [\[5\]\)](#page-5-9)

Reason for doing so is to have short names when-

*PtTqWhlMinWoCutOff* affects Slow and Fast path *EscTqWhlPtMaxSlow* or *EscTqWhlPtMaxFast* is for

For more details on fast and slow paths see chap-

In most cases it is very difficult to explain the difference between State and Status. So for sake of simplicity and consistency within the powertrain

Within Powertrain the sum of torque wheels is more often used. So information ("Ind") is added in the case that individual wheel torques are meant.

*PtTqWhl* for "Total Wheel Torque Provided by

*PtTqWhlInd* for "Torque Delivered by the Power-

In most cases the preposition does not really add information and makes short names unnecessarily

*PtTqWhlMinWoCutOff* for Minimum Possible Total Powertrain Torque at Wheels Without Complete

*PtTqWhlReqDrvVlc* for Powertrain: Total Requested Propulsion Wheel Torque by the Driver or Vehi-

*PtTqAtWhlReqByDrvForVlc* as recommended by

*PtTqClu* for "Torque at Clutch "

**Specific Naming Assumptions for Powertrain Domain**

Example:

Example:

ter [3.3](#page-7-0)

Example:

Powertrain"

Examples:

Fuel Cut Off

instead of

a specific path

domain only "St" is used.

train to the Individual Wheels"

long (see [TR\_MCM\_70020] in [\[5\]\)](#page-5-9).

using the preposition 'Wo' (without)

cle Longitudinal Control (VLC)

the system modeling guideline [\[1\].](#page-5-6)

**Assumption Rationale**

viation "Consold" for "Consolidated" as well as the abbreviation "Act" for "Actual" was sup-

In case a port is only for Fast Path or Slow Path "Fast" and "Slow" is added. In the other cases "SlowFast" is suppres-

"State" is used as abbreviation "St" for "State" and "Status".

TqWhl means sum of Torque Wheels whereas TqWhlInd means the torque of an indi-

Prepositions are only used in the short name if it really helps

vidual wheel.

understanding.

pressed.

sed.

28 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-28-0"></span>**7 Appendix: Mapping Ports to Display Names - Power-**

The rules of [\[5\]](#page-5-9) for generating display names are followed.

relevant for the generation of display names.

DisplayName w/o Name

With Name Space add AR\_ before name, e.g.

AR\_Abs\_flgActv

AccrPedl\_rat AccrPedl\_measd

AccrPedl

AccrPedl\_ratFild

AccrPedl\_ratGrdt AccrPedl\_grdt

In the following display names for the standardized port prototype blueprints are defined. It is recommended to use the display name without name space identifier "AR\_" in case no naming conflicts are expected within the system or for the ECU. In all other cases it is recommended to use the display name with name space identifi-

There are only the following exceptions in which a name was choosen manually: EscVWhlInd: Instead of numbers for the index element a meaningful name part was

AR\_ (see [TR\_MCM\_70040] in [\[5\]\)](#page-5-9). Virtual name spaces are described in [\[5\].](#page-5-9) Port prototype blueprint names are unique within top-level package "AUTOSAR". The sub packages of the top-level package AUTOSAR partly define virtual name spaces (e.g. for data types and port interfaces) but none of these name spaces are

The virtual name space for ports is the top-level package AUTOSAR abbreviated with

Note: Long Names might differ in [\[2\]](#page-5-1) (in content but not in meaning) since not all long names were yet made consistent with new sensor/actuator pattern. Consolidation with Chassis application interfaces might also lead to additional long name changes.

Remark: List below contains also obsolete elements from earlier AUTOSAR releases.

Shortname of Port / additional

Abs\_flgActv AbsFlgActv Antilock Braking System

information if needed

AccrPedlRat AccrPedlMeasd

AccrPedl

AccrPedlRatFild

AccrPedlRatGrdt AccrPedlGrdt

**train Domain** 

er.

added.

Space.

29 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Alt\_tq AltTq Alternator Mechanical

Alt\_tqReq AltTqReq Requested Mechanical

Powertrain Domain

AUTOSAR CP Release 4.3.0

Longname of Displayname (= PortPrototypeBlueprint name extended in case of multiple data prototypes or

(ABS) Control Active

Accelerator Pedal Ratio Position of the accelera-

Filtered Accelerator Pe-

Accelerator Pedal Ratio

Torque for Alternator

shaped / time filtered value based on acceler-

ator pedal ratio

Torque (Load)

arrays)

tor pedal

dal Ratio

Gradient

Crank Shaft

Coordinator

Coordinator

quest by Driver

Accelerator Pedal Ratio

quest of Clutch Torque

Torque (Slow Torque

Torque (Fast Torque

Torque (Slow Torque

Requested Drivetrain Torque Distribution - Front Left Wheel

Requested Drivetrain Torque Distribution - Front Right Wheel

Requested Drivetrain Torque Distribution - Rear Left Wheel

Requested Drivetrain Torque Distribution - Rear Right Wheel

bution: Requested Differential Torque at Front

bution: Requested Differential Torque at Rear

Axle Actuator

Axle Actuator

by Driver

Fast Path

Path)

Path)

Path)

ted

AxleFrntCoorr\_st AxleFrntCoorrSt Status of the Front Axle

AxleReCoorr\_st AxleReCoorrSt Status of the Rear Axle

BrkPedl\_flgPsd BrkPedlFlgPsd Brake Pedal Pressed BrkPedl\_rat BrkPedlRat Brake Pedal Position CluPedl\_rat CluPedlRat Clutch Pedal Ratio

Drv\_flgGearShiftUpReq DrvFlgGearShiftUpReq Gear Shift Up Request

Drv\_flgKdDetd DrvFlgKdDetd Driver: Kickdown Detec-

DrvReq\_ratVirtAccrPedl DrvReqRatVirtAccrPedl Driver Request: Virtual

DrvReq\_tqCluFast DrvReqTqCluFast Powertrain: Driver Re-

DrvReq\_tqCluSlow DrvReqTqCluSlow Driver Request of Clutch

DrvReq\_tqWhlFast DrvReqTqWhlFast Driver Request of Wheel

DrvReq\_tqWhlSlow DrvReqTqWhlSlow Driver Request of Wheel

DtdRatTqDistbnReq / Front

DtdRatTqDistbnReq / Front

DtdRatTqDistbnReq / Rear

DtdRatTqDistbnReq / Rear

Dtd\_tqDftlAxleFrntReq DtdTqDftlAxleFrntReq Drivetrain Torque Distri-

Dtd\_tqDftlAxleReReq DtdTqDftlAxleReReq Drivetrain Torque Distri-

Left Wheel

Right Wheel

Left Wheel

Right Wheel

DrvFlgGearShiftDwnReq Gear Shift Down Re-

Batt\_u BattU Battery Voltage

Drv\_flgGearShiftDwnRe

Dtd\_ratTqDistbnReqWh

Dtd\_ratTqDistbnReqWh

Dtd\_ratTqDistbnReqWh

Dtd\_ratTqDistbnReqWh

lFrntLe

lFrntRi

lReLe

lReRi

q

30 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

AUTOSAR CP Release 4.3.0

(Generator) at Engine

nagement

gine Speed

ne Speed

Pressure

Crankshaft

Fast Path

losses

Path

EngTqCrksftMinWoCutOff Minimum Engine Torque

EngTqCrksftMaxOptmCdn Maximum Engine

Torque at Crankshaft

Torque at Crankshaft

Torque at Crankshaft at Optimum Conditions

Torque at Crankshaft for

Engine Protection

Torque at Crankshaft considering all engine

at Crankshaft for Powertrain realized by Slow

at Crankshaft Fast Path

at Crankshaft for Powertrain realized by Slow

and Fast Path

ment of Inertia

Powertrain

Torque Reserve Request from Engine to

Gear

Dtd\_tqDftlTrfReq DtdTqDftlTrfReq Drivetrain Torque Distri-

EgyMngt\_st EgyMngtSt State of Energy Ma-

Eng\_nGearTar EngNGearTar Engine Speed at Target

Eng\_nGrdt EngNGrdt Engine Speed Gradient Eng\_nMax EngNMax Maximum Allowed En-

Eng\_nMin EngNMin Minimum Allowed Engi-

Eng\_pAmbAir EngPAmbAir Engine Ambient Air

Eng\_t EngT Engine Temperature Eng\_tqCrksft EngTqCrksft Engine Torque at

Eng\_tqCrksftMax EngTqCrksftMax Maximum Engine

Eng\_tqCrksftMaxFast EngTqCrksftMaxFast Maximum Engine

Eng\_tqCrksftMaxProtn EngTqCrksftMaxProtn Maximum Allowed

Eng\_tqCrksftMin EngTqCrksftMin Minimum Engine

Eng\_tqCrksftMinBasc EngTqCrksftMinBasc Minimum Engine Torque

Eng\_tqCrksftMinFast EngTqCrksftMinFast Minimum Engine Torque

Eng\_tqDynJ EngTqDynJ Engine Dynamic Mo-

EngTqResvPt EngTqResvReqPt

Eng\_tqCrksftMaxOptm

Eng\_tqCrksftMinWoCut

Eng\_tqResvPt Eng\_tqResvReqPt

Cdn

Off

Eng\_n EngN Engine Speed

31 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Esc\_flgNoFuCutOff EscFlgNoFuCutOff Request "No Fuel Cut

Powertrain Domain

AUTOSAR CP Release 4.3.0

bution: Requested Differential Torque at Transfer Case

Reasons

Path

Path

Path

Esc\_st EscSt Electronic Stability Con-

Esc\_stShiftPrevnStaby EscStShiftPrevnStaby Electronic Stability Con-

Esc\_tqCluPtMaxFast EscTqCluPtMaxFast Maximum Powertrain

Esc\_tqCluPtMaxSlow EscTqCluPtMaxSlow Maximum Powertrain

Esc\_tqCluPtMin EscTqCluPtMin Minimum Powertrain

Esc\_tqWhlPtMaxFast EscTqWhlPtMaxFast Maximum Powertrain

Esc\_tqWhlPtMaxSlow EscTqWhlPtMaxSlow Maximum Powertrain

Esc\_tqWhlPtMinFast EscTqWhlPtMinFast Minimum Powertrain

Esc\_tqWhlPtMinSlow EscTqWhlPtMinSlow Minimum Powertrain

Esc\_vMax EscVMax Maximum Vehicle

Esc\_vVhlIndFrntLe EscVWhlInd / Index 0 Electronic Stability Con-

Esc\_vVhlIndFrntRi EscVWhlInd / Index 1 Electronic Stability Con-

32 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

AUTOSAR CP Release 4.3.0

ity Control (ESC)

trol (ESC) Status

Off" by Electronic Stabil-

trol (ESC): State of Shift Prevention for Stability

Clutch Torque Requested by Electronic Stability Control (ESC) Fast Path

Clutch Torque Requested by Electronic Stability Control (ESC) Slow

Clutch Torque Requested by Electronic Stability

Wheel Torque Requested by Electronic Stability Control (ESC) Fast Path

Wheel Torque Requested by Electronic Stability Control (ESC) Slow

Wheel Torque Requested by Electronic Stability Control (ESC) Fast Path

Wheel Torque Requested by Electronic Stability Control (ESC) Slow

Speed due to Electronic Stability Control (ESC)

trol (ESC): Vector of Individual Speed of Wheels - Front Left

trol (ESC): Vector of Individual Speed of Wheels - Front Right

Control (ESC)

Esc\_vVhlIndReLe EscVWhlInd / Index 2 Electronic Stability Con-

Esc\_vVhlIndReRi EscVWhlInd / Index 3 Electronic Stability Con-

Ac\_tq AcTq Mechanical Torque for

Ac\_tqReq AcTqReq Requested Mechanical

Outd\_t OutdT Outdoor Temperature

Pt\_flgDrvOvrdVlc PtFlgDrvOvrdVlc Powertrain: Driver Re-

Pt\_flgEngRun PtFlgEngRun Powertrain: Engine is

Pt\_flgEngStop PtFlgEngStop Powertrain: Engine is

Pt\_flgEngStopReq PtFlgEngStopReq Powertrain: Engine Stop

Pt\_flgEngStopReqAllwd PtFlgEngStopReqAllwd Powertrain: Request to

Pt\_flgEngStrtReq PtFlgEngStrtReq Powertrain: Engine Start

Pt\_flgEngStrtReqAllwd PtFlgEngStrtReqAllwd Powertrain: Request to

Pt\_flgNoTqWhlReq PtFlgNoTqWhlReq Powertrain: No Torque

Pt\_flgTqDecPsbl PtFlgTqDecPsbl Powertrain: Torque De-

Pt\_flgTqIncPsbl PtFlgTqIncPsbl Powertrain: Torque In-

Pt\_nClu PtNClu Powertrain: Speed at

Pt\_nEngSp PtNEngSp Powertrain: Engine

PtFlgAcDeactvt PtFlgAcDeactvtReq

PtFlgAltDeactvt PtFlgAltDeactvtReq

Pt\_flgAltDeactvt Pt\_flgAltDeactvtReq

Pt\_flgAcDeactvt Pt\_flgAcDeactvtReq

Pt\_ratTqDistbnReqFrnt

Le

33 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

AUTOSAR CP Release 4.3.0

trol (ESC): Vector of Individual Speed of Wheels - Rear Left

trol (ESC): Vector of Individual Speed of Wheels - Rear Right

A/C Compressor

pressor

(Generator)

(VLC)

Running

Stopped

Request

Request

tioner (A/C)

Torque

Clutch

PtRatTqDistbnReq Powertrain: Requested

Torque for A/C Com-

Powertrain: Request to Deactivate Alternator

quest Overrides Vehicle Longitudinal Control

Stop Engine is Allowed

Start Engine is Allowed

Powertrain: Request to Deactivate Air Condi-

Request for Wheel

crease Possible

crease Possible

Speed Setpoint

Percental Distribution of Torque to Wheels -

Clutch

tion

train

train

get Gear

Torque at Clutch

Available Torque at Clutch for Driver

Available Torque at Clutch for Driver

Clutch Request Without Transmission Interven-

Torque at Clutch at Tar-

Clutch Without Transmission Intervention

quest to be realized by the Fast Path of Power-

quest to be realized by the Slow Path of Power-

Allowed Mechanical Load for Alternator (Generator) at Engine

Allowed Torque for A/C

Crank Shaft.

Compressor

PtRatTqDistbnReq Powertrain: Requested

PtRatTqDistbnReq Powertrain: Requested

PtTqCluReqWoTrsmIntv Powertrain: Torque at

Pt\_ratTqDistbnReqReRi PtRatTqDistbnReq Powertrain: Requested

Pt\_tqClu PtTqClu Powertrain: Torque at

Pt\_tqCluDyn PtTqCluDyn Powertrain: Dynamic

Pt\_tqCluMaxDrv PtTqCluMaxDrv Powertrain: Maximum

Pt\_tqCluMinDrv PtTqCluMinDrv Powertrain: Minimum

Pt\_tqCluTarGear PtTqCluTarGear Powertrain: Predicted

Pt\_tqCluWoTrsmIntv PtTqCluWoTrsmIntv Powertrain: Torque at

Pt\_tqCrksftReqFast PtTqCrksftReqFast Crankshaft Torque Re-

Pt\_tqCrksftReqSlow PtTqCrksftReqSlow Crankshaft Torque Re-

Pt\_tqMaxAlt PtTqMaxAlt Powertrain: Maximum

Pt\_tqMaxAc PtTqMaxAc Powertrain: Maximum

Pt\_tqMaxSteer PtTqMaxSteer Powertrain: Maximum

Pt\_ratTqDistbnReqFrnt

Pt\_ratTqDistbnReqReL

Pt\_tqCluReqWoTrsmInt

Ri

e

v

34 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

AUTOSAR CP Release 4.3.0

Percental Distribution of Torque to Wheels - Front Right Wheel

Percental Distribution of Torque to Wheels - Rear Left Wheel

Percental Distribution of Torque to Wheels - Rear Right Wheel

Front Left Wheel

Load

Engine

Left Wheel

Right Wheel

Left Wheel

Right Wheel

Wheels

for Driver

Wheels

Driver

35 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Pt\_tqMaxTrsmOilPmp PtTqMaxTrsmOilPmp Maximum Allowed

Pt\_tqWhl PtTqWhl Total Wheel Torque

Pt\_tqWhlIndFrntLe PtTqWhlInd Torque Delivered by the

Pt\_tqWhlIndFrntRi PtTqWhlInd Torque Delivered by the

Pt\_tqWhlIndReLe PtTqWhlInd Torque Delivered by the

Pt\_tqWhlIndReRi PtTqWhlInd Torque Delivered by the

Pt\_tqWhlMax PtTqWhlMax Powertrain: Maximum

Pt\_tqWhlMaxDrv PtTqWhlMaxDrv Maximum Possible Total

Pt\_tqWhlMin PtTqWhlMin Minimum Available Total

Pt\_tqWhlMinDrv PtTqWhlMinDrv Minimum Possible Total

Pt\_tqWhlMinWoCutOff PtTqWhlMinWoCutOff Minimum Possible Total

Pt\_tqWhlReq PtTqWhlReq Powertrain: Total Re-

Pt\_tqWhlReqDrvVlc PtTqWhlReqDrvVlc Powertrain: Total Re-

PtTqResvEng PtTqResvReqEng

Pt\_tqResvEng Pt\_tqResvReqEng Powertrain Domain

AUTOSAR CP Release 4.3.0

Allowed Mechanical Load for Steering at En-

Transmission Oil Pump

Provided by Powertrain

Powertrain to the Individual Wheels - Front

Powertrain to the Individual Wheels - Front

Powertrain to the Individual Wheels - Rear

Powertrain to the Individual Wheels - Rear

Possible Total Torque at

Torque at Wheels at Optimum Conditions Delivered by Powertrain

Powertrain Torque at

Torque at Wheels Delivered by Powertrain for

Powertrain Torque at Wheels Without Complete Fuel Cut Off

quested Propulsion

Wheel Torque

Torque Reserve Request from Powertrain to

gine Crank Shaft

36 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Trsm\_ratGearReq TrsmRatGearReq Transmission: Reques-

Ssm\_flgGearParkReq SsmFlgGearParkReq Standstill Manager: Re-

Steer\_tq SteerTq Hydraulic Power Steer-

Steer\_tqReq SteerTqReq Requested Hydraulic

TrfCaseCoorr\_st TrfCaseCoorrSt Status of the Transfer

TrsmClu\_stAct TrsmCluStAct Transmission: Actual

TrsmClu\_stTar TrsmCluStTar Transmission: Target

Trsm\_flgCtrsftActv TrsmFlgCtrsftActv Transmission: Coun-

Trsm\_flgParkLockEngd TrsmFlgParkLockEngd Transmission: Park

TrsmFlgSptMod TrsmFlgSptModReq

TrsmFlgWntrMod TrsmFlgWntrModReq

Trsm\_flgSptMod Trsm\_flgSptModReq

Trsm\_flgWntrMod Trsm\_flgWntrModReq

Trsm\_flgDtOpen TrsmFlgDtOpen Transmission: Drivetrain

Trsm\_flgShiftProgs TrsmFlgShiftProgs Transmission: Flag indi-

Trsm\_nInp TrsmNInp Transmission: Speed at

Trsm\_nrGearAct TrsmNrGearAct Transmission: Actual

Trsm\_nrGearReq TrsmNrGearReq Transmission: Reques-

Trsm\_nrGearTar TrsmNrGearTar Transmission: Target

Trsm\_ratGearAct TrsmRatGearAct Transmission: The Ac-

Trsm\_nrTyp TrsmNrTyp Transmission Type Trsm\_ratGear TrsmRatGear Transmission: Get the

Powertrain Domain

AUTOSAR CP Release 4.3.0

quested Propulsion Wheel Torque by the Driver or Vehicle Longitudinal Control (VLC)

quest to Engage the

ing Load at Engine

Case Coordinator

State of the Clutch

Clutch State

tershaft Active

Lock Engaged

is In Progress

cates that a Gear Shift

Transmission: Sport Mode Request by Driver

Transmission: Winter Mode Request by Driver

Gear Ratio of the Gear

tual Gear Ratio being Currently Engaged in

of Interest (C/S)

the Gear Box

ted Gear Ratio

Opened

Input

Gear

Gear

ted Gear

Power Steering Load at Engine Crank Shaft

Parking Lock

Crank Shaft

Reached

ferential

perature

Path

tion

Path

Path

Path

Front Axle

Trsm\_ratGearTar TrsmRatGearTar Transmission: The Gear

Trsm\_ratTqPtAct TrsmRatTqPtAct Transmission: Actual

Trsm\_stAxelFrntActr TrsmStAxleFrntActr Transmission: Status of

Trsm\_stAxelReActr TrsmStAxleReActr Transmission: Status of

Trms\_stTrfCaseDftl TrsmStTrfCaseDftl Transmission: Status of

Trsm\_tOil TrsmTOil Transmission: Oil Tem-

Trsm\_tqCluMaxFast TrsmTqCluMaxFast Transmission: Maximum

Trsm\_tqCluMaxProtn TrsmTqCluMaxProtn Transmission: Maximum

Trsm\_tqCluMaxSlow TrsmTqCluMaxSlow Transmission: Maximum

Trsm\_tqCluMinFast TrsmTqCluMinFast Transmission: Minimum

Trsm\_tqCluMinSlow TrsmTqCluMinSlow Transmission: Minimum

Trsm\_stGearLvr TrsmStGearLvr Transmission: Actual

37 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Trsm\_tqDftlAxleFrntAct TrsmTqDftlAxleFrntAct Transmission: Actual

Powertrain Domain

AUTOSAR CP Release 4.3.0

Ratio which will be Engaged in the Gear Box when Target Gear is

Powertrain Torque Ratio

the Front Axle Actuator

the Rear Axle Actuator

Gear Lever Position

the Transfer Case Dif-

Torque at Clutch Requested by Transmission for Shift Energy Management on Fast

Torque at Clutch Requested by Transmission for Gearbox Protec-

Torque at Clutch Requested by Transmission for Shift Energy Management on Slow

Torque at Clutch Requested by Transmission for Shift Energy Management on Fast

Torque at Clutch Requested by Transmission for Shift Energy Management on Slow

Differential Torque at

Front Axle

Rear Axle

Rear Axle

Torque

Torque

Load

Wheel

Wheel

dinal)

Right Wheel

Right Wheel

TrsmTqWhlIndDistbn Individual Torque at

TrsmTqWhlIndDistbn Individual Torque at

TrsmTqWhlIndDistbn Individual Torque at

TrsmTqWhlIndDistbn Individual Torque at

TrsmTqDftlAxleFrntMax Transmission: Maximum

Trsm\_tqDftlAxleReAct TrsmTqDftlAxleReAct Transmission: Actual

Trsm\_tqDftlTrfAct TrsmTqDftlTrfAct Transmission: Actual

Trsm\_tqDftlAxleReMax TrsmTqDftlAxleReMax Transmission: Maximum

Trsm\_tqDftlTrfMax TrsmTqDftlTrfMax Transmission: Maximum

Trsm\_tqOilPmp TrsmTqOilPmp Transmission Oil Pump

Trsm\_tqOilPmpReq TrsmTqOilPmpReq Requested Transmis-

Trsm\_tqDftlAxleFrntMa

Trsm\_tqWhlIndDistbnFr

Trsm\_tqWhlIndDistbnFr

Trsm\_tqWhlIndDistbnR

Trsm\_tqWhlIndDistbnR

ntLe

ntRi

eLe

eRi

x

38 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Veh\_stOper VehStOper Vehicle Operating State Veh\_tqWhlMaxSftyLimn VehTqWhlMaxSftyLimn Safety Torque Limit cal-

Veh\_vLgt VehVLgt Vehicle Speed (Longitu-

Vlc\_stShiftPrevnCmft VlcStShiftPrevnCmft Vehicle Longitudinal

Vlc\_tqWhlPtMax VlcTqWhlPtMax Maximum Torque at

Powertrain Domain

AUTOSAR CP Release 4.3.0

Differential Torque at

Differential Torque at

Differential Torque at

Differential Transfer

Differential Transfer

sion Oil Pump Load

Wheel Distribution as realized by Transmission System - Front Left

Wheel Distribution as realized by Transmission System - Front

Wheel Distribution as realized by Transmission System - Rear Left

Wheel Distribution as realized by Transmission System - Rear

culated from the Vehicle's Maximum Speed

Control (VLC): State of Shift Prevention for Comfort Reasons

at Clutch

Clutch

EngTqCrksftMaxSpdCur Engine: Maximum

Vlc\_tqWhlPtMin VlcTqWhlPtM

Eng\_tqCrksftMaxSpdCu

r

in

Eng\_tqCluMin EngTqCluMin Minimum Engine Torque

Pt\_tqCluDynJ PtTqCluDynJ Powertrain: Dynamic

Pt\_tqCluMaxSpdCluCur PtTqCluMaxSpdCluCur Powertrain: Maximum

PtEng\_tgCrksftMinFast PtEngTqCrksftMinFast Powertrain: Minimum

Em\_tqDynJ EmTqDynJ Electric Machine Dy-

Trsm\_tqCluStsFast TrsmTqCluStsFast Transmission: Status of

Pt\_drvTqCluVirtEngSpd PtDrvReqTqCluVirtEngSpd Powertrain: Virtual Driv-

Trsm\_tqCluFast TrsmTqCluFast Transmission: Torque at

39 of 39 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

AUTOSAR CP Release 4.3.0

Minimum Torque at Wheel by Vehicle Longitudinal Control (VLC)

Moment of Inertia at

Current Speed

Fast Path

Path

Fast Path

rent Clutch Speed

Torque at Crankshaft at

Torque at Clutch at Cur-

Engine Torque at Clutch

namic Moment of Inertia

er Request of Torque at Clutch at Target Speed

Clutch Requested by Transmission for Shift Energy Management on

Torque at Clutch Requested by Transmission for Shift Energy Management on Fast

Wheel by Vehicle Longitudinal Control (VLC)