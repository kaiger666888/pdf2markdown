Update of figures concerning Skype meeting of Mr. Graf, Mr. Dr. Geiger,

 Chapter 7 deleted as agreed in WebEx 13.9.2017/ RfC 76437 Chapter 3.5: Note to obsolete interfaces deleted as agreed with Mr.

Figure 2: Torque Reserve concept

update picture – but no content

Chapter 7: Correction of Correction

- Update of figure "Example of signal flow of gear signals during a sin-

of wrong Short Name of PtEngTqCrksftMinFast ->

gle upshift or downshift".

PtEngTqCluMinFast

with Fast and Slow torque requests:

W. Bieg, 14.9.2017.

Graf, 14.9.2017.

change

Chapter 5.2:

terfaces of the Powertrain Do-

**Document Title** Explanation of Application In-

**Document Change History**

main

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

**Document Identification No** 269

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

1 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

**Document Change History**

Chapter 3.2:

**Date Release Changed by Change Description**

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Release Management

Release Management

Release Management

2 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

AUTOSAR CP Release 4.4.0

- Figure 1: Modification of "Torque at engine clutch" to "Torque at crankshaft reduced by ancillary losses" - More detailed description of sec-

tion "Ancillary torque losses".

Figure 4: Correction of the wrong

Chapter 5.3.4 added: Timing- and

"Engine Speed Including Start Stop", necessary for transmission.

Chapters "Terminology – Torque

=> PtEngTq**Clu**MinFast.

Short Name PtEngTq**Crksft**MinFast

Accuracy requirements to the signal

within the Powertrain Domain" and "Overview of AUTOSAR torque application interfaces" updated by new torque signals requested by WP-I-

 Update Chapter "Appendix: Mapping Ports to Display Names - Powertrain Domain" according Sensor/Actuator Pattern Definitions. Keep elements from earlier AUTOSAR Releases in-

 Chapter "Timing and Accuracy Requirements to Torque Signals" and related figure removed and moved into description of related Interfaces

 Chapter "Sensor/Actuator Design Pattern" moved to new document "AIDesignPatternsCatalogue" Integrate new interfaces / update existing interfaces for network representation of engine & transmission

specific signals".

TRSM.

side.

in AI-Tool

interfaces

 Chapter 6.3.6: Extension of the table by "Special rules for WP-TRSM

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

3 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

4 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

1 Purpose of this Document [...................................................................................](#page-5-0) 6

2 References [..........................................................................................................](#page-6-0) 7

3 Description of Terms and Concepts [....................................................................](#page-7-0) 8

4 Architecture Overview [.......................................................................................](#page-18-0) 19

5 [Description of Exemplary Software Components](#page-20-0) .............................................. 21

6 [Additional Information........................................................................................](#page-27-0) 28

6.3.6 [Assumptions on modeling style and naming aspects specific for](#page-29-0) 

[powertrain domain.............................................................................................](#page-29-0) 30

6.1 [Differences between SW-Cs and ECUs](#page-27-1) ................................................. 28 6.2 [Functional safety.....................................................................................](#page-27-2) 28 6.3 [Powertrain Application Interfaces -](#page-27-3) Decisions / Assumptions ................. 28 6.3.1 [Scope..................................................................................................](#page-27-4) 28 6.3.2 PTC Composition (PtCoorr) [................................................................](#page-27-5) 28 6.3.3 Definition of overboost [........................................................................](#page-27-6) 28 6.3.4 Coordination at the vehicle level [.........................................................](#page-28-0) 29 6.3.5 [PTC Arbitration between Driver and Chassis torque requests](#page-28-1) ............ 29

5.1 Powertrain Coordinator – [PTC \(PtCoorr\)................................................](#page-20-1) 21 5.2 [Transmission System \(Trsm\)..................................................................](#page-20-2) 21 5.3 Combustion Engine (CmbEng) [...............................................................](#page-21-0) 22 5.3.1 [Engine Speed and Position \(EngSpdAndPosn\)](#page-21-1) .................................. 22 5.3.2 [Engine Torque Mode Management \(EngTqModMngt\)........................](#page-22-0) 23 5.3.3 [Combustion Engine: Miscellaneous \(CmbEngMisc\)............................](#page-22-1) 23 5.3.4 Combustion Engine: Timing- [and Accuracy requirements to the signal](#page-23-0)  ["Engine Speed Including Start Stop", necessary for transmission.....................](#page-23-0) 24 5.4 [Vehicle Motion relevant for Powertrain \(VehMtnForPt\)...........................](#page-25-0) 26 5.4.1 [Driver Request \(DrvReq\).....................................................................](#page-25-1) 26 5.4.2 [Accelerator Pedal Position \(AccrPedlPosn\)](#page-26-0) ........................................ 27 5.4.3 [Safety Vehicle Speed Limitation \(VehSpdLimnForSfty\)](#page-26-1) ...................... 27 5.4.4 [Vehicle Motion \(Powertrain\): Miscellaneous \(VehMtnForPtMisc\)........](#page-26-2) 27 5.5 [Powertrain: Miscellaneous \(PtMisc\)........................................................](#page-26-3) 27

3.1 [Abbreviations............................................................................................](#page-7-1) 8 3.2 Terminology – [Torque within the Powertrain Domain](#page-7-2) ............................... 8 3.3 Terminology – [Fast and Slow Torque Requests.......................................](#page-8-0) 9 3.4 [Typical combinations of signals for transmission shift intervention](#page-10-0) ......... 11 3.5 [Overview of AUTOSAR torque application interfaces.............................](#page-12-0) 13

**Table of Contents**

5 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-5-0"></span>**1 Purpose of this Document**

interfaces relevant to the Powertrain Domain.

This document explains design decisions that lead to the standardized applications

The sensor actuator pattern described in this document is not specific to the powertrain domain but can be applied to other domains too, e.g. the chassis domain.

*NOTE: If any information in diagrams or text (or conclusions drawn from them) conflict with the information in [\[2\]](#page-6-1) or [\[3\]](#page-6-2) or [\[3b\]](#page-6-3) and this is not explicitly mentioned the in-*

*formation in [\[2\]](#page-6-1) or [\[3\]](#page-6-2) or [\[3b\],](#page-6-3) resp., should be regarded as definitive.* 

6 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-6-0"></span>**2 References**

<span id="page-6-6"></span>[1] SW-C and System Modeling Guide AUTOSAR\_TR\_SW-CModelingGuide

<span id="page-6-2"></span>[3] XML Specification of Application Interfaces

AUTOSAR\_MOD\_AISpecificationExamples

Naming Aspects including Automatic Generation

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_StandardizationTemplate

[11] AUTOSAR TR AIDesignPatternCatalogue AUTOSAR\_TR\_AIDesignPatternCatalogue

AUTOSAR\_EXP\_AIChassisExplanation

<span id="page-6-5"></span>[4] Explanation of Application Interfaces of the Chassis Domain

AUTOSAR\_TR\_AIMeasurementCalibrationDiagnostics

<span id="page-6-9"></span>[5] Unique Names for Documentation, Measurement and Calibration: Modeling and

<span id="page-6-1"></span>[2] Table of Application Interfaces AUTOSAR\_MOD\_AITable

AUTOSAR\_MOD\_AISpecification

<span id="page-6-3"></span>[3b] Application Interfaces Examples

<span id="page-6-8"></span>[6] Software Component Template

<span id="page-6-7"></span>[7] Standardization Template

[8] ANTLR parser generator V3

[http://www.antlr.org](http://www.antlr.org/)

[9] Virtual Function Bus AUTOSAR\_EXP\_VFB

AUTOSAR\_TR\_Glossary

<span id="page-6-4"></span>[10] Glossary

7 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-7-0"></span>**3 Description of Terms and Concepts**

For abbreviations used in this document please refer to the keyword list in [\[2\]](#page-6-1) (as

Additionally please also refer to [\[10\]](#page-6-4) for explanation of commonly used terms and

**3.2 Terminology – Torque within the Powertrain Domain**

<span id="page-7-1"></span>**3.1 Abbreviations**

.xls) and in [\[3\]](#page-6-2) (as .arxml).

<span id="page-7-2"></span>abbreviations within AUTOSAR.

8 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

**Sign definition for torque at clutch / torque at wheels:**

from the powertrain to the wheels.

from the wheels to the powertrain.

wheels and powertrain.

power steering.

**Engine Clutch:**

tion timing.

tle control.

<span id="page-8-0"></span>and electric machine.

**Ancillary torque losses:**

Positive value means that torque is transmitted from the engine to the drivetrain /

Negative value means that torque is transmitted from the drivetrain to the engine /

Zero means that no torque is transmitted between engine and drivetrain / between

Ancillary torque losses are losses with influence on "torque at crankshaft reduced by ancillary losses" and "Torque at clutch" caused by e.g. alternator, airconditioning,

For Hybrid Systems an additional clutch can be present between combustion engine

Many torque request interfaces have the additional descriptors "Fast" or "Slow". These descriptors are relevant to gasoline spark ignition engines, whose torque output can be modified by means of throttle angle (and hence air mass) and ignition timing. In general, the torque output responds slowly to changes in throttle angle due to fluid dynamics in the manifold and cylinder head. The reaction to ignition timing

"Fast" refers to the "immediate" / "instant" torque request, typically achieved by igni-

"Slow" refers to the longer term or "torque reserve" request, usually the input to throt-

Note that a gasoline engine running at optimum ignition timing cannot **increase**  torque quickly as the throttle is the only means for the increase. However, preemptively opening the throttle and running with retarded ignition to maintain the the original (lower) torque allows the torque to be increased quickly by ignition a short time in the future. This operation is usually achieved by setting the "Slow" torque request to be greater than the "Fast" torque request to provide this "torque reserve",

allowing the torque to be rapidly increased by increasing the "Fast" request.

**3.3 Terminology – Fast and Slow Torque Requests**

changes is almost instantaneous, especially at higher engine speeds.

9 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

10 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

For conventional diesel engines only the fast torque interfaces are relevant. However, future diesel engines could have the possibility to use both fast and slow torque inter-

**Torque Reserve concept with Fast and Slow torque requests**

faces.

Powertrain Domain

<span id="page-10-0"></span>**3.4 Typical combinations of signals for transmission shift interven-**

A) Torque request via one torque signal, which can transmit increasing and reducing torque requests *Transmission: Torque at Clutch Requested by Transmission for Shift* 

in combination with a Request for realization type, which defines if the request on the

*Transmission: Realization Type of Torque at Clutch Requested by Transmission for* 

- One torque signal defines the "maximum torque", which reflects the upper limit of the allowed torque. This is used to request a reducing torque intervention, *Transmission: Maximum Torque at Clutch Requested by Trans-*

- The other torque signal defines the "minimum torque", which reflects the lower limit of the requested torque. This is used to request an increasing torque intervention, *Transmission: Minimum Torque at Clutch Requested* 

- The signal for realization type defines, if the request is an absolute one

Both possibilities may be accompanied project specific by extended or more detailed

- Intervention mode, which requests that the intervention has to be realized

- A torque reserve (which has no influence to "torque at clutch") and its request for realization type. These two signals prepare the possibility for an

upcoming fast increasing torque intervention on gasoline engines.

(request to decrease/increase torque TO ….Nm) or a relative one (request to decrease/increase torque BY ….Nm), *Transmission: Realization Type of Max and Min Torque at Clutch Requested by Transmission for Shift Inter-*

torque signal is an increasing or a reducing one, an absolute or a relative one

B) Request via two torque signals and one signal for realization type:

*by Transmission for Shift Intervention on Fast Path,*

by ignition angle and/or air and/or cylinder cut off.

*mission for Shift Intervention on Fast Path,*

*vention on Fast and Slow Path.*

Basically there are two different possibilities to transmit a transmission torque at

**tion**

clutch request:

or

*Intervention on Fast Path*

*Shift Intervention on Fast Path*

requirements as, for example,

11 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

Request for shift intervention concerning possibility A:

*relative*

Request for shift intervention concerning possibility B:

*Request for a fast reducing intervention*

*Request for an increasing or reducing intervention*

*absolute minimum / absolute maximum / absolute exact /* 

*Request for intervention mode: ignition angle and cylinder cut-off / ignition angle / ignition angle and air / air / cylinder* 

*Request for realization type:*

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

Transmission: Torque at Clutch Requested by Transmission for Shift Intervention on Fast Path

Transmission: Realization Type of Torque at Clutch Requested by Transmission for Shift Intervention on Fast Path

Powertrain: Intervention Mode Permitted for Torque at Clutch Requested for Shift Intervention on Fast Path

Transmission: **Minimum**  Torque at Clutch Requested by Transmission for Shift Intervention **on Fast Path**

Powertrain: Intervention Mode Permitted for Maximum Torque at Clutch Requested for Shift Intervention on Fast Path

Transmission: Realization Type of Max and Min Torque at Clutch Requested by Transmission for Shift Intervention on Fast and Slow Path

Transmission: **Maximum** Torque at Clutch Requested by Transmission for Shift Intervention **on Slow Path:**

Transmission: **Minimum**  Torque at Clutch Requested by Transmission for Shift Intervention **on Slow Path** 

Transmission: Torque Reserve at Clutch Requested by Transmission Transmission: Realization Type of Torque Reserve at Clutch Requested by Transmission

12 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

*Request for realization type of the torque reserve:*

Request for a torque reserve as add on for possibilities A and B:

*Predicted non-binding information about an upcoming fast increasing engine intervention. Initiates a* 

*absolute / relative*

*torque reserve.*

Powertrain Domain

*Signals initiate a real torque modification* 

*Signals initiate a real torque modification* 

*Signals must not initiate a real torque modification! Consideration has to be* 

*neutral for torque at clutch!*

<span id="page-12-0"></span>**3.5 Overview of AUTOSAR torque application interfaces**

Horizontal lines represent the target level of the requirement.

Arrows represent the direction of the requirement (increase/ decrease of torque).

Legend:

<shortName of Port> <longName of Port>

13 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

14 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

**Overview of crankshaft torque interfaces**

15 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

**Overview of torque at clutch interfaces**

16 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

**Example for torque at clutch interfaces**

17 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

**Overview of torque loss interfaces**

AUTOSAR CP Release 4.4.0

**Figure** 

18 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

**Overview of torque at wheel interfaces**

The following figures give an overview of the domain or functional architecture. They not necessarily give a complete picture but show the most relevant interconnections

<span id="page-18-0"></span>**4 Architecture Overview**

**Figure 1: Overview of Functional Architecture**

**Figure 2: Detail – Combustion Engine Domain Architecture**

and components.

19 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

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

**Figure 3: Detail –Transmission System Domain Architecture**

Chassis Powertrain

requested gearbox output torque

**P**ower **T**rain **C**oordinator (prioritisation, optimiser, distribution)

PT Ratio

Coordinator Target Gear;

Actual Gear Requested Gear

Powertrain Torque Distribution To Wheels Requested By PTC Actual Powertrain Torque At Wheels

20 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

AUTOSAR CP Release 4.4.0

Drivetrain Torque Distribution

> Torque Vectoring Axle Transm.

Gear State, Transmission Torque

Differential Lock

> Transfer Case

<span id="page-20-0"></span>**5 Description of Exemplary Software Components**

<span id="page-20-1"></span>**5.1 Powertrain Coordinator – PTC (PtCoorr)**

stop management (conventional & hybrid Powertrains).

control/coordination of auxiliary drivers/actuators.

**5.2 Transmission System (Trsm)**

calculation of requests to other systems.

train, including:

and clutch status.

For being able to use and understand the standardized application interfaces a typical domain architecture was used as basis for demonstrating the signal flow. The components of this example domain architecture are described in the following.

This composition includes all functions that coordinate the operation of the Power-

*Powertrain operation mode* – management of states of all actuators (e.g. combustion engine, clutch(es), transmission, electric motors, etc.), including engine start /

*Powertrain torque coordination* – Torque coordination at Powertrain (PT) level, torque prioritisation, torque distribution for realization at at PT level, torque reserve request for the PTC, pre-coordination of driveability functions for hybrids, Powertrain driveability filters, determination of total Powertrain losses for torque calculation, wheel torque calculation (min, max, consolidated), torque at clutch calculation (min, max, consolidated), transformation of torque set point from wheel torque to torque at clutch, transformation of torque set point from torque at clutch to torque at crankshaft,

*Powertrain speed coordination* – Maximum speed limitation coordination (for protection of all PT components from damage from over speed) and coordination of idle

*Powertrain ratio coordination* – all transmission ratio set point logic. Note that real-

*Transmission system coordination* **–** Determines the torque and speed ratio over transmission, converter and differential, including the calculation of torque losses in the transmission system. Coordinates mechanical protection of the Drivetrain (gear-

For manual transmission, this function includes the determination of the current gear

*Transmission* **–** Management of particular states in the transmission, including shift transition, driving off situation, creeping mode etc.. In case of shift transition, this

Control of transmission actuators to adjust the gear to the target gear (or to adjust the gear ratio to the target gear ratio in case of CVT). Gear ratio means the theoretical / physical ratio belonging to each gear and not any actual measured value. Control of

Calculates the torque gain of a hydrodynamic converter and the torque required to the converter input side in idle, etc. and controls clutch or converter actuators.

All functionality related to the protection of the transmission, including calculation of torque limitation, measurement or calculation of gearbox oil temperature, etc., and

speed / engine speed set point requests from all sources, e.g. transmission.

This composition includes all functions of the transmission system, including:

<span id="page-20-2"></span>ization of ratio set point is carried out by transmission system, not PTC.

box, driveshafts, etc.), including calculation of torque limitation.

functionality calculates torque requests to optimise the transition.

gearbox countershaft (low/higher range) actuators is not included.

21 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

*Example of signal flow of gear signals during a single upshift or downshift*

0 1

> 0 1

e.g. gear 2

e.g. gear 3

**5.3 Combustion Engine (CmbEng)**

**5.3.1 Engine Speed and Position (EngSpdAndPosn)**

cluding the synchronisation on between crankshaft and camshaft.

Time till target gear is engaged

Figure 4: Example of signal flow of gear signals during a single upshift or downshift

*Drivetrain Torque Distribution (DtTqDibtn) Differential Lock* – All functionality related to the differential(s), which manage the torque distribution between left and right wheels, for example locking of the differential. Does not include the calculation

*Drivetrain Torque Distribution (DtTqDibtn) Transfer Case* **–** All functionality related to the transfer case, which manages the torque distribution between front and rear

*Drivetrain Torque Distribution (DtTqDibtn) Torque vectoring axle transmission* – All functionality related to active distribution of powertrain torque to all four wheels

For additional information on Drivetrain Torque Distribution (DtTqDibtn) please also

This composition includes all functions directly related to the operation and control of the vehicle's combustion engine. The following sections, [5.3.1](#page-21-1) to [5.3.3](#page-22-1) inclusive, define the components as a result of Combustion Engine functionality decomposition

wheels. Does not include the calculation of the distribution set point.

individually. Does not include the calculation of the distribution set point.

TrsmGearSt Transmission: Gear State

Upshift:

Downshift:

TrsmGearSt Transmission: Gear State

TrsmFlgShiftProgs Transmission: Gear Shift in Progress

of the distribution set point.

<span id="page-21-0"></span>refer to [\[4\].](#page-6-5)

<span id="page-21-1"></span>agreed to date.

TrsmFlgShiftProgs Transmission: Gear Shift in Progress

22 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Functions that provide all parameters linked to engine shaft position and speed, in-

Powertrain Domain

PtEngNInclgStrtStop Powertrain: Engine Speed Including Start Stop VehVLgt

Vehicle Speed (Longitudinal)

AUTOSAR CP Release 4.4.0

gear 3

t

t

VehVLgt

gear 2

Vehicle Speed (Longitudinal)

PtEngNInclgStrtStop Powertrain: Engine Speed Including Start Stop

Crankshaft and camshaft signal acquisition.

<span id="page-22-0"></span>Related diagnosis and plausibility checks.

**5.3.2 Engine Torque Mode Management (EngTqModMngt)**

<span id="page-22-1"></span>**5.3.3 Combustion Engine: Miscellaneous (CmbEngMisc)**

(more appropriate) provider or receiver components / compositions.

Calculation of the relative camshaft position for systems with variable valve timing

Includes calculation of engine torque set point, realization of that set point (coordination of air / fuel / ignition, etc.), determination of consolidated engine torque, control of engine speed (idle / off-idle / limitation), and management of engine modes (including overall mode, modes for realization of engine start & stop, and combustion modes).

Combustion Engine Misc gathers together miscellaneous engine interfaces. In general these are common data required for correct operation of the engine (engine temperature, ambient air pressure and battery voltage) or required for fail-safe actions (crash status). The way in which these interfaces are used is not standardised In future AUTOSAR releases, it is likely that these interfaces may be moved to different

Calculation of the engine position.

and/or lift.

23 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

ZF confidential

at engine speed < 800 rpm: permissible offset +/- 6 rpm,

**Time**

at max. engine speed: permissible offset +/- 6 rpm,

signal "Engine Speed Including Start Stop",

"real" engine speed (average over a crankshaft angle 720° divided by number of cylinders)

EngNInclgStrtStop

**1 2**

> Accuracy signal "Engine Speed Including Start Stop", EngNInclgStrtStop

at 800 rpm: permissible offset +/- 6 rpm,

800 rpm

permissible spread +/- 2 rpm

permissible spread +/- 10 rpm

permissible spread +/- 3 rpm

<span id="page-23-0"></span>**5.3.4 Combustion Engine: Timing- and Accuracy requirements to the signal "Engine Speed Including Start Stop", necessary for transmission.**

**Timing- and Accuracy requirements to signal "Engine Speed Including Start Stop", EngNInclgStrtStop** (these requirements apply accordingly to signal "Powertrain: Clutch Speed", PtCluN)

> permissible offset +/- 6 rpm, permissible spread +/- 10 rpm

**All the accuracy and response time requirements mentioned in this graphics are "goals".** 

**1**

**0**

**Idle Speed**

permissible offset +/- 6 rpm, permissible spread +/- 2 rpm

**Engine Speed** 

**max.**

**Project specific requirements have to be defined in close cooperation of transmission and engine engineering.**

the entire operating range

**2**

Delay of signal "Engine Speed Including Start Stop", EngNInclgStrtStop < 40 ms throughout

24 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

Delay < 40 ms

25 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

The transition between high engine speed and low engine speed is defined by a hys-

For high engine speed, above the upper hysteresis limit "a", "Engine Speed Including

For low engine speed, below the lower hysteresis limit "b", "Engine Speed Including

Start Stop" is "Engine speed based on last segment calculated every 10 ms".

Start Stop" is "Engine speed based on last tooth calculated every 10 ms".

Additional requirements for timing and accuracy to the "Engine Speed Including Start

**Composition of "Engine Speed Including Start Stop", EngNInclgStrtStp, with transitions** (these requirements apply accordingly to signal "Powertrain: Clutch Speed", PtCluN)

> **are calibration labels on engine side. Calibration value to be defined in close cooperation of transmission and engine engineering.**

**a b c**

to

When rises above calculation of is fading from **3**

**3 4**

**2 a**

**2**

Stop" during engine start and shut down:

Delay < 40 ms

**a**

**1**

**3**

Calculation of "Engine Speed Including Start Stop" on engine side:

"Engine speed based on last segment calculated every 10 ms"

"Engine speed based on last tooth calculated every 10 ms".

**4**

**< 40 ms**

Legend:

and

Combination of

**0**

**Engine Speed**

**Idle Speed** Powertrain Domain

Engine speed, physical behaviour

Engine speed based on last tooth calculated every 10 ms

calculated every 10 ms

**3**

**4 3**

**2 b**

EngNInclgStrtStop

When falls below calculation of is fading from

to

**1**

**2**

**3**

**4**

**b**

"Engine Speed Including Start Stop",

Engine speed based on last segment

**Time**

**c**

teresis with upper threshold "a" and lower threshold "b".

incremented up to segment length by a defined step width. Incrementation is done depending on time after crossing "a".

Incrementation is done depending on time after crossing "b".

decremented down to one by a defined step width.

up to idle speed to ensure comfortable engine starts:

"Engine Speed Including Start Stop" equal 0 rpm.

ms".

tate.

one tooth.

Requirements to engine start:

Requirements to engine stop: - When switching off the engine,

<span id="page-25-1"></span>agreed as part of this composition.

**5.4.1 Driver Request (DrvReq)**

down to 0 rpm.

Start Stop" = 0 rpm.

If the engine speed rises above "a" the number of teeth used for speed calculation is

If the engine speed falls below "b" the number of teeth used for speed calculation is

The input of the hysteresis is "Engine speed based on last tooth calculated every 10

At negative engine speed "Engine Speed Including Start Stop" is calculated based on

Additional requirements to "Engine Speed Including Start Stop" in the range of 0 rpm

The first speed information has to be available latest after 40 ms after the first crankshaft motion. This is necessary to be able to recognize when the engine starts to ro-

- "Engine Speed Including Start Stop" has to deliver physically correct values

- there is a permissible max. delay time "c" between engine standstill and

- The engine must not switch off bus communication before "Engine Speed Including

This composition includes Powertrain functions related to vehicle motion. The following sections, [5.4.1](#page-25-1) to [5.4.3](#page-26-1) inclusive, define the components that have so far been

Driver-specific conversion of accelerator pedal position to requested torque: determines the driver request related to the motion of the vehicle. For longitudinal motion,

<span id="page-25-0"></span>**5.4 Vehicle Motion relevant for Powertrain (VehMtnForPt)**

this functionality interprets the driver request as a torque request.

26 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-26-0"></span>**5.4.2 Accelerator Pedal Position (AccrPedlPosn)**

**5.4.3 Safety Vehicle Speed Limitation (VehSpdLimnForSfty)**

excluded that they are moved to components that already exist.

**5.5 Powertrain: Miscellaneous (PtMisc)**

component or the component is missing.

<span id="page-26-3"></span>but it is not yet decided which component or the component is missing.

<span id="page-26-1"></span>included in this component.

nents that already exist.

<span id="page-26-2"></span>tionality.

The component calculates a percentage from the acquired position of the sensor, and contains plausibility checks to ensure the information. Kick-down detection is

Hard limitation of vehicle speed by engine torque reduction, without any comfort func-

VehMtnForPtMisc gathers together miscellaneous interfaces in the context of vehicle motion powertrain. The way in which these interfaces are used is not standardised. In future AUTOSAR releases, it is likely that these interfaces may be moved to different (more appropriate) provider or receiver components / compositions. It is even not

VehMtnForPtMisc e.g. is used to close open interfaces in the case that it is committed that some component within vehicle motion powertrain will request or provide it

PtMisc gathers together miscellaneous powertrain interfaces. The way in which these interfaces are used is not standardised. In future AUTOSAR releases, it is likely that these interfaces may be moved to different (more appropriate) provider or receiver components / compositions. It is even not excluded that they are moved to compo-

PtMisc e.g. is used to close open interfaces in the case that it is committed that some component within powertrain will request or provide it but it is not yet decided which

**5.4.4 Vehicle Motion (Powertrain): Miscellaneous (VehMtnForPtMisc)**

27 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain

<span id="page-27-0"></span>**6 Additional Information**

tionalities.

<span id="page-27-4"></span>**6.3.1 Scope**

engine.

<span id="page-27-2"></span>SW-C plus other SW-Cs.

**6.2 Functional safety**

low level, and

functional level.

<span id="page-27-1"></span>**6.1 Differences between SW-Cs and ECUs**

Many Powertrain signals are safety-relevant, therefore

<span id="page-27-3"></span>fulfill the safety requirements on each specific project.

<span id="page-27-5"></span>In this document only passenger cars are considered.

**6.3.2 PTC Composition (PtCoorr)**

<span id="page-27-6"></span>the PTC sub-components.

**6.3.3 Definition of overboost**

The SW components defined in chapter [4](#page-18-0) are not to be confused with an ECU's func-

For example, a combustion engine control ECU may contain the Combustion Engine

The AUTOSAR RTE will provide reliable communication for these signals at the

Diagnostics and safety concepts for these signals must be applied at the higher,

AUTOSAR does not provide a Safety Concept for Powertrain systems. This must be done at the project level. This means that the specified interfaces must be checked to

**6.3 Powertrain Application Interfaces - Decisions / Assumptions**

The PTC is not an atomic AUTOSAR SW-Component. In fact its functionalities should be separated, into several sub-components. These sub-components will

communicate with each other and with AUTOSAR SW-Components outside the PTC. The interfaces between the sub-components are not in the current scope, which is restricted to the definition of main interfaces between the non-PTC components and

28 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Overboost is a state in which the maximum torque which the combustion engine can deliver is increased for a limited period of time. Depending on the engine type, this could be realised, for example, as an increase in boost pressure on a turbocharged

Powertrain Domain

<span id="page-28-0"></span>**6.3.4 Coordination at the vehicle level**

DrvReqTqWhlFast Driver request of wheel torque (fast torque path)

in the scope of the Powertrain Application Interfaces.

<span id="page-28-1"></span>vehicle level issues relevant to the powertrain domain.

tended to standardise the arbitration behavior in the PTC.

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

Coordination of vehicle energy (mechanical / electrical / thermal), vehicle operation modes, vehicle personalisation, etc., should be done at the vehicle level. This is not

The composition VehMtnForPtMisc was added to [\[2\]](#page-6-1) as an interim solution for some

The two figures below show how the VLC and Stability Control torques requests could be arbitrated with the Driver Request. This is just an example to illustrate the concept behind the powertrain torque request interfaces defined in [\[2\],](#page-6-1) it is not in-

by the driver or VLC PtFlgDrvOvrdVlc Driver Request Overrides VLC (=1 if both values are equal)

Min

**6.3.5 PTC Arbitration between Driver and Chassis torque requests**

29 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

**Figure 5: Example of possible PTC arbitration between Driver and Chassis torque requests** 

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

Fast Setpoint

**Powertrain coordinator**

Min Max

**Fast Path**

Min Max

**Slow Path**

PtTqWhlReqDrvVlc Powertrain: Total requested propulsion

1st Level 2nd Level

30 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Max

DrvReqTqWhlFast Driver request of wheel torque (fast torque path)

> **EscTqCluPtMaxFast Maximum powertrain clutch torque requested by ESC fast path (ASR)**

<span id="page-29-0"></span>**(request based on clutch torque)**

**train domain**

**Kind of modeling or as-**

All *SenderReceiverInterface*s standardized are assumed to

**sumptions**

be measurable.

**EscTqCluPtMin Minimum powertrain clutch torque requested by ESC (MSR)**

v2.02

**EscTqCluPtMaxSlow Maximum powertrain clutch torque requested by ESC slow path (ASR)**

**Maximum torque at wheel by VLC**

**VlcTqWhlPtMax**

setpoint **VlcTqWhlPtMin Minimum torque at wheel by VLC**

=

Min

Conversion to wheel TQ

Conversion to wheel TQ

Conversion to wheel TQ

**Figure 6: Example of possible PTC arbitration between Driver and Chassis torque requests** 

**6.3.6 Assumptions on modeling style and naming aspects specific for power-**

AUTOSAR provides a guideline for modeling and naming of model elements [\(\[1\]\)](#page-6-6).

There are architectural design patterns like the sensor actuator design pattern de-

In this section only additional patterns and modeling styles followed are explained to get an overall understanding of the signals standardized for the powertrain domain.

Please note: Here standardized ports or port interfaces mean standardized port pro-

**Kind of Modeling in general** applied within powertrain domain, especially if the sys-

In earlier versions of the standard [\[2\]](#page-6-1) the standard did not contain information about calibration and

Since R4.0.3 all data types allow measurement by default (see generated .arxml [\[3\]\)](#page-6-2). So our implicit assumption that all signals are measurable is ful-

**Rationale**

filled.

measurement.

scribed in [11] that also include modeling and naming aspects.

totype blueprints or port interface blueprints [\[7\].](#page-6-7)

tem modeling guideline [\[1\]](#page-6-6) gives some freedom**.** 

wheel torque by the driver or VLC PtFlgDrvOvrdVlc Driver Request Overrides VLC (=1 if both values are equal)

Powertrain Domain

AUTOSAR CP Release 4.4.0

...

PtTqWhl Total wheel torque provided by powertrain

Within our example components all ports are assumed to be optional. The ports are derived from the port prototype blueprints with the same name. It is optional per default that port prototype blueprints are allowed to be used but not necessarily used in every

In previous releases without blueprints this assumption was very important because there was no variant handling done in [\[2\].](#page-6-1) So within the powertrain domain it was assumed that all ports are optional. Since only ports but no components are standardized this was even more important: it means that a supplier or OEM may create a single SW-C (Software Component) and use only the standardized ports that are relevant for this SW-C in his sw archi-

Ports are attached to SW-C. Since SW-C are not standardized only port interfaces were really subject

With Release 4.0 the standardization of ports is supported by using so-called *PortPrototypeBlueprints* in

AUTOSAR meta model are still in use and the existing tools do not yet fully support *PortPrototypeBlue-*

To be backward compatible and to enable the easy introduction of the standardized application interfaces within the powertrain domain not all features of the meta model (like e.g. connectiong of compatible interfaces with different port interface short names)

A second reason was that [\[2\]](#page-6-1) does not support connecting of compatible interfaces with different port

Disadvantage of solution 2) would have been that many ports would have been assumed to be compatible by tools because identical data prototype names (with compatible interfaces) allow an auto-

Within specification tools like e.g. ASCET-SD or MATLAB/Simulink it might be possible to only show

of usage in projects up to Release 3.1.

However, in practice older versions of the

therefore were yet fully exploited.

There were only two alternatives:

- using name "Val" for Value

**Kind of Modeling in general** applied within powertrain domain, especially if the sys-

**Rationale**

project.

tecture.

*prints*.

the meta model.

tem modeling guideline [\[1\]](#page-6-6) gives some freedom**.** 

**Kind of modeling or as-**

All ports are assumed to be

Port interfaces are not designed to be reused: there is a 1:1 relationship between port and port interface. The port interface has the same name as the port + an additional index as required by the System Modeling Guideline

If powertrain is not the provider then the rules of other do-

If a port interface contains exactly one data prototype its name is identical to the port interface excluding the trailing

mains are respected.

**sumptions**

optional.

[\[1\].](#page-6-6)

Exception:

index.

31 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

matic connection.

interface short names.

- using full name

Powertrain Domain

the data prototype name and to not display the port

Within the powertrain domain it was an important design goal to use as few data types as possible.

The [\[2\]](#page-6-1) does not support the reuse of computation methods, only of data types. But reuse of computation methods should be considered for the next re-

This kind of modeling allows the biggest flexibility in

On assembly level e.g. it is not allowed that the rport has more data prototypes than the p-ports [\(\[6\],](#page-6-8) figure 6.3). Therefore in such cases, when several data prototypes are part of one r-port the data prototypes themselves cannot be assumed to be optional,

In older versions of the AUTOSAR standard is was not allowed that a sub-component provides only part of the port, i.e. if several data prototypes were part of a port interface it was implicitly standardized that there is one SW-C providing it. When splitting the information on several port interfaces each data pro-

totype might be provided by a different SW-C.

other more flexible possibilities to do so.

The rationale is similar to the one stated for the assumption to only define one *DataPrototype* per *Port-*

Since within the powertrain domain *PortInterface*s with multiple *DataPrototype*s are seldomly used, there is no necessity to use records and it is assumed that timing related aspects of the data prototypes are to be handled separately, that there are

In Powertrain ECUs there are thousands of calibration relevant data. So it is important to apply the System Modeling Guideline [\[1\]](#page-6-6) in a way that automatic generation of display names is possible.

Reason for doing so is to have short names when-

ever possible (see [TR\_MCM\_70020] in [\[5\]\)](#page-6-9)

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

In general the keyword abbreviation "Consold" for "Consolidated" as well as the abbrevia-

tem modeling guideline [\[1\]](#page-6-6) gives some freedom**.** 

**Kind of modeling or as-**

The reuse of data types was explicit goal within the power-

Computation methods were not subject to reuse yet.

In most cases only one data prototype was defined per

In most cases no records were used to define port inter-

faces.

**sumptions**

train domain.

port interface.

32 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Example:

See [\[5\]](#page-6-9) for details.

Powertrain Domain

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

- Each Long Name starts with the provider and co-

Only if the provider can not be defined, the provider

- If not especially mentioned, then the reference object and the reference level for the speed is the

ever possible (see [TR\_MCM\_70020] in [\[5\]\)](#page-6-9)

*PtTqClu* for "Torque at Clutch "

Example:

ter [3.3](#page-8-0)

Example:

Powertrain"

Examples:

Fuel Cut Off

instead of

lon ":".

a specific path

domain only "St" is used.

train to the Individual Wheels"

long (see [TR\_MCM\_70020] in [\[5\]\)](#page-6-9).

using the preposition 'Wo' (without)

cle Longitudinal Control (VLC)

the system modeling guideline [\[1\].](#page-6-6)

**Specific Naming Assumptions for Powertrain Domain**

**Assumption Rationale**

tion "Act" for "Actual" was sup-

In case a port is only for Fast Path or Slow Path "Fast" and "Slow" is added. In the other cases "SlowFast" is suppres-

"State" is used as abbreviation "St" for "State" and "Status".

TqWhl means sum of Torque Wheels whereas TqWhlInd means the torque of an indi-

Prepositions are only used in the short name if it really helps

Special rules for enginetransmission interfaces

vidual wheel.

understanding.

pressed.

sed.

33 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

object itsself.

and the colon is omitted.

Powertrain Domain

a) "Engine: Torque at Crankshaft" is the torque at the current crankshaft speed, not at idle speed,

b) "Engine: Torque at Crankshaft" is the torque at

the crankshaft level not at wheel level.

**Specific Naming Assumptions for Powertrain Domain**

Example:

max. speed, … .

**Assumption Rationale**

34 of 34 Document ID 269: AUTOSAR\_EXP\_AIPowertrain - AUTOSAR confidential -

Powertrain Domain