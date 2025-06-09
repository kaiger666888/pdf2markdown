faces of the Body and Comfort

Editorial changes

nal to published

Editorial changes

Editorial changes

composition Editorial changes

Editorial changes

nent Decomposition

Control" functionality

Control" functionality

Changed Document Status from Fi-

Extension of number of ports of Body

Update of "Antitheft Warning Sys-

tem" functionality Software Compo-

 Detailed "Operation Mode Manager" signal levels inside" Terminal Clamp

Updated description for "Convertible

**Document Title** Explanation of Application Inter-

**Document Change History**

Domain

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

**Document Identification No** 268

1 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

the Body and Comfort Domain

: all functions impacted

better readability

tionality

Pad

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

the Body and Comfort Domain

 Inconsistencies fixed between Application Interfaces Master Table and Body Domain Explanatory Document

 Update of all functionality Software Components Decompositions for

Removed ParkDistance Control func-

 Update of all chapters according to the introduction of the concept "port blue print" : all functions impacted Inconsistencies fixed between Application Interfaces Master Table and explanatory document for the body

domain: all functions impacted

Functions added : ExteriorLights,

ATWS, Horn, ParkDistanceControl, DefrostControl, TerminalClamp Control, Immobilizer, SeatAdjustment, SeatClimatization, PassiveEntry, Mirror and RemoteKeylessEntry, ConvertibleControl, BodySensors, Key-

 Functions maintenance on : Interior Light, WiperWasher, Central Locking

Legal disclaimer revised

Legal disclaimer revised

Initial Release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

3 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

the Body and Comfort Domain

<span id="page-5-0"></span>**1 Purpose of this Document**

This document explains all design decisions that lead to the AI contents.

the AI, the information in the AI has to be considered as prior.

In case of inconsistencies between pictures and explanations in this document and

6 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

the Body and Comfort Domain

<span id="page-6-0"></span>**2 Description of Terms and Concepts of the Body- and** 

This design standard is the AUTOSAR-architecture (RTE-view) for Software Compositions described in chapter 4. It provides a decomposition into SW-Cs and a list of

This decomposition is limited in granularity to sensor components, adapter compo-

The intent is for the decomposition to get not to atomic SW-Cs but to "purchasable" SW-Cs (as long as these are not sensor/actuator SW-Cs they are realized as AUTOSAR compositions for formal reasons). These SW-Cs will be obtained as a unit so that all the internal (and hence not AUTOSAR standardized) interfaces are controlled by a single vendor, even if there are SW-Cs within the bought unit that reside on different ECUs. All interfaces between SW-Cs from different vendors should be

In addition, all ports are described, showing their AUTOSAR data qualities. Invalidation (where needed) is defined as in-band invalidation. Init values are specified where appropriate e.g. "off", "idle", "undefined", "unknown" … Where standardization is in-

SW-C with a dashed line (in opposite to one with a simple line) means that this standardization does not describe it in a more precise level. During the implementa-

standardized interfaces related to each functionality (like Interior Lights).

nents, the core functionality and actuator components.

appropriate, recommendations may be provided.

tion, this SW-C might be further decomposed

List of abbreviation used in this document:

ATWS Anti-Theft Warning System BBS Battery Backed Sensor CAN Controller Area Network

CHLH Coming Home/Leaving Home

**Comfort Domain**

<span id="page-6-1"></span>**2.1 Design Rationale**

standardized.

<span id="page-6-2"></span>**2.2 Abbreviations**

Abbreviations Meanning

ID Identity IMMO Immobilizer

CL Central Locking

INCL Inclination sensor

ECM Engine Control Module GBS Glass Brake Sensor

HMI Human Machine Interface

7 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

the Body and Comfort Domain

ISC Interior Scanner LED Light-Emitting Diode LHFD Left Hand Front Door LHRD Left Hand Rear Door

PASE Passive Entry

RF Radio Frequency

DC Defrost Control SC Seat Climatization SA Seat Adjustment SW-C Software Component

RHFD Right Hand Front Door RHRD Right Hand Rear Door RKE Remote Keyless Entry

OEM Original Equipment Manufacturer

PATS PATS: Passive Alarm Theft Sensor

HVAC Heating, Ventilation and Air Conditioning

8 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

the Body and Comfort Domain

This section gives an overview of the top level de-composition of the Body and Com-

Exterior Lights

Interior Lights

Wiper & washer

Defrost Control

Mirror Adjustment

BodySensor

Mirror Tinting

**Decomposition overview Fig 1**

The function components from Body and Comfort domain are identified according to the controlled group of actuators (motors, bulbs and other special devices) and type of operations (car access, lighting, comfort, acoustic signalling and other indirect operations like Terminal clamp control or battery monitoring (future function)). These function components can be grouped also in different ways considering other crite-

The defined subsystems do not always mean a strong link between the included function components. The subsystems are also linked between them by a set of interfaces. For example the Access subsystem is strongly linked with a part of the Visibil-

There is a considerable complexity of interconnections inside body domain but also a

set of interfaces are provided and required from other domains.

<span id="page-8-0"></span>**3 Decomposition Overview**

Anti Theft Warning System

Access

subsystem Visibility subsystem

Central Locking

Passive Enrtry

Immobilizer

Keypad

RemoteKeylessEntry

fort Domain.

rias.

ity subsystem.

9 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

the Body and Comfort Domain

Seat Adjustment

Comfort subsystem

Seat Climatization

Sunroof / Convertible control

Horn control

Acoustic warnings

Terminal clamp control

<span id="page-9-0"></span>**4 Description of Software Compositions and Components**

The following Software Compositions and Components were identified in the body-

The WiperWasher software component group controls the wiper and washer functionality of a car. WiperWasher receives driver wishes, senses the environment and

ExteriorLight provides information about the outside brightness for the Rain

TerminalClampControl and BatteryMonitor (future function)provide

Rain Sensing, consists of the Rain Sensor and an adaptor component that calculates the wiping requests, considering output from ExteriorLight and other envi-

WasherFluidTank senses the Level of the Washer Fluid container(s), it is instanti-

EnableDisableWiperWasher is an adaptation component that manages the ena-

HMI contains all sensor (and switch) components that detect the drivers demands

Washer is an actuator component. It provides all the functionality needed for washing. It is reused to represent the front and rear washers, as well as the headlamp

FrontWasher is an actuator component. It contains all funtionality for the washing of

RearWasher is an actuator component. It contains all funtionality for the washing of

WasherHeadLamp is an actuator component. It contains all funtionality for the wash-

Wiper is an actuator component. It provides all the functionality needed for the wip-

FrontWiper is an actuator component. It provides all the functionality needed for

RearWiper is an actuator component. It provides all the functionality needed for the

ing of the window. It is instantiated to represent the front and rear washers.

Components related to WiperWasher are described in the following sections.

controls the behaviour of the wipers and washers of a car.

ated two times to represent the front and rear washer tank.

WiperWasherManager provides the core functionality.

bling of wiper washer functionality according to vehicle specific needs.

information about the current state of the vehicle.

ronmental and vehicle-related information.

<span id="page-9-1"></span>and comfort domain.

**4.1 Wiper/Washer**

Sensing component.

related to WiperWasher.

washer.

the windshield.

the rear windshield.

ing of the Head Lamp.

the wiping of the windshield.

wiping of the rear windshield.

10 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

the Body and Comfort Domain

NozzleHeater is an actuator component. It contains all functionality to heat the headlamp nozzle, including tubes. This component type is instantiated several times to represent the necessary heater for front and rear washer and for the head lamp

Here below is provided the Wiper Washer SWCs decomposition.

washer.

Data flows are indicated by arrows.

11 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

the Body and Comfort Domain

RainSenErr1 WipgAutReq1

WshrSts1

WiprSts1 WiprStsFrnt

RainSenReq1

WshngCmd1

WshrSts1

WshrFldSts1

NozHeatrSts1

NozHeatrCmd1

WshngCmd1

WshrSts1

WinWipgCmd1 WiprPosnCmd1

WiprSts1

WshrSts1

WshngCmd1

ActvnOfWshngCmd OfWshrHdlamp WshrStsOfWshrHdlamp

NozHeatrActvnOf[NozHeatr]

NozHeatrStsOf[NozHeatr]

WshrFldStsOf[WshrFldTank]

RainSenReq RainSenErr WipgAutFrntReq WshrStsFrnt WiprStsFrnt

ActvnOfWshng CmdOfWshrFrnt WshrStsOfWshrFrnt

ActvnOfWshngCmd OfWshrRe WshrStsOfWshrRe

WipgCmdFor[Wipr] WiprPosngFor[Wipr] WiprStsOf[Wipr]

TrsmNrGearAct

WipgDiFrnt

12 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

AmbAirT1 VehSpdLgt1

DispRainSnsr1

OutdBriSts1

BattU OperMod

DateTi PrkgLiIndcn CmbEngSts

WiprWshrDiReq1

WshngDiFrnt WshngDiFrnt

WiprWshrDiReq1

WiprWshrDiReq1 WiprWshrDiReq1

WshngDiRe WshngDiRe WipgDiRe WipgDiRe

> ActvtWipgAutFromHmi WshngFrntFromHmi WipgFrntFromHmi HdlampWshngFromHmi WipgSpdIntlFromHmi WshngReFromHmi WipgReFromHmi WiprPosnReqFromHmi

**WiprWshrEnaDi**

WipgDiFrnt

TrsmNrGearAct

DoorStsOf [DoorLockFrnt]

DateTiStamp1 PrkgLiIndcn1 CmbEngSts1

CtryCod CtryCod1 CtryCod

WshngReq1

WipgReq1 WshngReq1 ActvtWipgAutReq1

WipgSpdIntlReq1

WiprPosnCmd1

BattU1 OperModSts1

WiprSts1

WipgReq1

TrsmNrGearAct1

DoorSts1 DoorSts1

LidReSts LidReSts RoofPosn RoofPosn

PosnSts1

WshngReFromHmi WshngReq1

CmdOfWshrFrnt WshngCmd1

DateTi PrkgLiIndcn CmbEngSts ActvtWipgAutFrom Hmi WshngFrntFrom Hmi WipgFrntFromHmi HdlampWshng FromHmi WipgSpdIntlFrom Hmi

**InterDomains**

DoorStsOf [DoorLockFrnt]

TrsmNrGearAct

WipgReFromHmi WiprPosnReqFrom Hmi

> BattU OperMod

VehSpdLgt

DispRainSnsrActv

OutdBri OutdT

WiprStsFrnt

ActvnOfWshng

RoofCnvtbSts1

RoofCnvtbInfo RoofCnvtbInfo

CluPedlRat1

DoorSts1

CluPedlRat CluPedlRat

BackliteWinSt BackliteWinSt

EngHoodSts1

EngHoodSts EngHoodSts

- AUTOSAR CONFIDENTIAL-

**WiperWasher fig1**

VehSpdLgt OutdT

**WiprWsh Mr gr**

AUTOSAR CP Release 4.3.1

**NozHeatr**

**WshrHdlamp**

**WshrRe**

**Wipr**

**WshrFrnt**

**WshrFldTank**

RainSenReq

WshrSts

WshrFldStsOf[WshrFldTank]

ActvnOfWshngCmd

NozHeatrStsOf[NozHeatr]

NozHeatrActvnOf[NozHeatr]

ActvnOfWshngCmd

WshrSts

ActvnOfWshngCmd

WipgCmdFor[Wipr] WiprPosngFor[Wipr] WiprStsOf[Wipr]

WshrSts

RainSenErr WipgAutFrntReq

WshrStsFrnt

VehSpdLgt

DispRainSnsrActv

OutdBri

OutdT

**RainSen**

AUTOSAR CP Release 4.3.1

**RainSnsr**

Interfaces of the Body and Comfort Domain

**4.1.1 Rain sensing**

WiprSts1 WiprStsFrnt

RainSenReq

RainSenErr WipgAutFrntReq

WshrStsFrnt

VehSpdLgt

gy, the type of the data-element is currently not binding.

<span id="page-12-1"></span>perature, brightness, speed, wiper/washer information.

**4.2 Mirror Adjustment & Tinting**

based on the outside brightness intensity.

**4.2.1 Mirror Adjustment**

OutdBri OutdT

RainSenErr1 WipgAutReq1

WshrSts1

OutdBriSts1

for automatic front wiping.

<span id="page-12-2"></span>domain information.

AmbAirT1 VehSpdLgt1

RainSenReq1

<span id="page-12-0"></span>This section explains the SW-component rain sensing. The following figure gives in-

**WiperWasher fig2**

Rain sensing can be split up to the basic RainSensor, which delivers some basic information about the detected rain that can be used to calculate / evaluate the need

tus(RainAmntSts). As this information is strongly dependent on the used technolo-

AutoWipingEvaluator calculates/ evaluates the request for automatic front wiping. It takes several additional environmental information into account, including tem-

The mirror adjustment and tinting controls the manual and automatic adjustment of the exterior or interior mirrors of the car, respectively, the tinting level of the mirrors

The functionality has two independent decompositions, one for adjustment and one for tinting. The link between them is the mirror positions and it's movement status. The functionality needs information from other body domain SW-Cs and also inter-

In the above figure this information is exchanged via the port RainAmountSta-

DispRainSnsr1 DispRainSnsrActv

RainAmntSts RainAmntSts1 RainAmntSts

sight into the decomposition of the SW-composition rain sensing.

**EvlrWipgAut**

13 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

Components related to MirrorAdjustment are bundled in several Blocks.

AUTOSAR CP Release 4.3.1

MirrorAdjust Manager

MirrActnSt

MirrMovmtManFromHmi

TrsmNrGearAct

MirrMoveAut

OperMod

BattU

EgyMngt

VehSpdLgt

LockgCen

Interfaces of the Body and Comfort Domain

MirrActnSts1

MirrMoveAutReq1

MirrPosnStoreReq1

MirrPosnStore MirrPosnStore

HMI

Profile

Remote

Keyless

nI et

rdomain

Central

Locking

Manager

Key

Access

MirrMovmtManFromHmi MirrAdjAutToRestore Prof[x]FromHmi

> MirrAdjAutToStore Prof[x]FromHmi

> > DrvrProf

PanAdjmtManReq1

MirrMovmtManFromHmi

AutoAdjust UserRequest Manager

MirrAdjAutToRestoreProf[x]FromHmi MirrAdjAutToStoreProf[x]FromHmi

MirrActnSt

*Possibility of several profils [x]: 0;1;2;3*

MirrMoveAut

DrvrProf

KeyAcsRem

AcsKeyls

**Mirror Adjustment & Tinting fig1**

MirrPanAdjAutReq 1

MirrPanAdjAutReq 1

ProfPenSts1

LockgCenReq1

LockgCenReq1

TrsmNrGearAct1

OperModSts1

LockgCenSts1

EgyMngt EgyMngtSts1

BattU BattU1

VehSpdLgt VehSpdLgt1

KeyAcsRem

AcsKeyls

OperMod

LockgCen

TrsmNrGearAct

MirrMoveSts1 MirrMoveSts

AUTOSAR CP Release 4.3.1

**ForAdjustment**

OutdT

MirrPosn

Interfaces of the Body and Comfort Domain

**Adapter MirrorActuator**

MirrPosnSts1

MirrFltSts1 MirrFlt MirrFlt

MirrMoveCmd1 MirrActvn MirrActvn

15 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

**MirrorActuator**

**MirrorMemory Adapter**

Inside MirrorAdjustManager the core functionality is implemented.

detects the user's demands to store and recall mirror positions.

remote key to generate the current driver profile identification.

the Auto adjust user request adapter to perform a store or recall.

main Interfaces inter-domain status information is exchanged.

ger the Auto adjust user request adapter to perform a store or recall.

AmbAirT1

HMI contains the Mirror Manual Adjustment, detecting the user's demands for manual adjustment and the Mirror Auto Adjustment, the panel with the memory buttons. It

The Profile manager uses information from the key transponder, keyless access and

The Remote key indicates a user request from the remote key and this may trigger

The Keyless access indicates a user request from keyless access and this may trig-

Inter domain encapsulates SW-Cs that exchange cross-domain information such as selected gear position, operational mode or energy management. Through Inter Do-

MirrMoveSts MirrPosn

MirrMoveReq1 MirrMove MirrMove

MirrPosnStoreToMemReq1 MirrMemPosnStore MirrMemPosnStore

MemOfMirrPosn1 MirrPosnRestore MirrPosnRestore

**MirrorAdjust Manager**

OutdT

**Mirror Adjustment & Tinting fig2**

MirrPosn

**MirrorTinting** MirrMoveSts

**HVAC**

AUTOSAR CP Release 4.3.1

MirrorActuator ForTinting

ActvnTintg ActvnTintg

MirrTintgCmd1

TintgSts TintgSts

MirrTintgSts1

Interfaces of the Body and Comfort Domain

Central locking status is received from the Central Locking component.

mirror axis with the desired position.

**4.2.2 Mirror Tinting**

OutdBriSts1

storage of mirror positions.

<span id="page-15-0"></span>position of the axis.

OutdBri

OperMod

EgyMngt

BattU

TintgAutReq

TintgAutSts

Environment sensing

Mirror

adjustment

Inter

Domain

HMI

from above and requests mirror movements and storing of memory positions.

The Auto adjust user request adapter combines and prioritizes all the information

Mirror actuator adapter knows about the electrical and mechanical constraints of each single axis of the mirror. It converts requests from the Mirror adjust manager to commands to each single axis (actuators). It compares the current position of the

Mirror memory adapter is responsible for the actual memory position storage and recall. This may be local or global storage depending on the personalization control strategy. External temperature information is used to compensate storage and re-

Mirror Actuator For Adjustment is the software representation of a mechanical actuator. It is able to move one axis of the mirror to a certain direction. It also detects the

TintgVal

OperMod

TintingManager

EgyMngt

BattU

TintgAutReq

TintgAutSts

Components related to Mirror tinting are bundled in several Blocks.

TintingValue Manager

TintgVal

MirrPosnSts1 MirrPosn MirrPosn

OutdBri

TintgValReq1

MirrMoveSts MirrMoveSts1 MirrMoveSts

OperModSts1

EgyMngtSts1

BattU1

TintgAutReq1

TintgAutSts1

Inside Tinting Manager the core functionality is implemented.

16 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

**Mirror Adjustment & Tinting fig3**

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

Based on the information of the Environment Sensing Component, the Tinting Value Manager Component calculates the desired tinting value using the outside brightness

The Inter domain, HMI and Mirror Adjustment Component provide information about

The Mirror Tinting Actuator executes the demands of the Tinting Manager and deliv-

The InteriorLight software component group controls the interior light functionality of a car. InteriorLight receives driver wishes, senses the environment and

information.

the necessity of automatic tinting.

**4.3 Interior Light** 

<span id="page-16-0"></span>ers TintingStatus information back to the Manager.

controls the behavior of the interior light sources of a car.

Components related to InteriorLight are bundled in several Blocks.

LiFltSts1

HINTS

Monitor

Actuator-SWC

IntrLiBriActvnOf BriCmd1 [IntrLiActr]

LiFltOf[IntrLiActr]

18 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

CarFindrReq1

CarFindr CarFindr

AlrmVisCmd1 AlrmVis AlrmVis

KeyAcsRem KeyAcsRem

LockgCenReq1 AcsKeyls

VehSpdLgt VehSpdLgt

EgyMngtSts1

VehSpdLgt1

BattU1

OperModSts1

LockgCenReq1

LockgCenSts1

CrashSts1

ExtrLiDisp1

DoorSts1

HzrdWarn ExtrLiDisp1

NightPanActv NightPanReq1

LockgCenReq1

OutdBriSts1

BriReq1

IntrLiReq1

PrkgLiIndcn1

LiDimGlbCmd1

HomeCmngAndHomeLvngReq1

DshbBri DshbBri

ProfPenSts1 DrvrProf DrvrProf

OutdBri OutdBri

BeamLoIndcn BeamLoIndcn PrkgLiIndcn PrkgLiIndcn HomeCmngAndHomeLvngReq HomeCmngAndHomeLvngReq

LiDimGlb LiDimGlb

**HMI**

**Exterior Light**

**Locking Central**

> **Inter- Domain Interfaces**

**RemoteKey**

**AntiTheftSystem**

**PASsiveEntry**

DoorStsOf[DoorLockFrnt]

DoorStsOf[DoorLockRe]

KeyMeclOf[DoorLockFrnt]

KeyMeclOf[DoorLockRe] KeyMeclOfLidRe]

IntrLiReqFromHmiTo[IntrLiActr]

**ClampControl**

Crash

BattU

EgyMngt

OperMod

LockgCen

BackliteWinSts LidReSts

AcsKeyls

- AUTOSAR CONFIDENTIAL-

**Interior Light fig.1**

Crash

EgyMngt

OperMod

LockgCen

BackliteWinSts LidReSts

> **Interior Light Manager**

IntrLiReqFromHmiTo[IntrLiActr]

NightPanActv

DoorStsOf[DoorLockFrnt]

DoorStsOf[DoorLockRe]

KeyMeclOf[DoorLockFrnt]

KeyMeclOf[DoorLockRe] KeyMeclOfLidRe]

> *not further broken down*

AUTOSAR CP Release 4.3.1

IntrLiBriActvn

HzrdWarn

LiFlt

BattU

[IntrLiActr] with ports as follows

IntrLiBriActvnOf[IntrLiActr]

- IntrLiBriActvn individually connected to

*non-atomic SW-C*

**[IntrLiActr]**

DiagcBri1

DiagcReq

*for diagnosis purpose only*

(1) [IntrLiActr] is out of List of Interior Light Sources (2) There are multiple instances of Actuator-SWC

- LiFlt individually connected to LiFltOf[IntrLiActr] - BattU all connected to same port BattU of Battery

- port HzrdWarn is only available for the according

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

**Interior Light Actuator [int\_light]**

IntrLiBriActvn

IntrLiBriActvn

LiFlt

BattU HzrdWarn

DiagcBri1

DiagcReq

*for diagnosis purpose only*

**Interior Light fig.2**

Fig. 1 and Fig. 2 shows the decomposition of Interior Light architecture. Arrows indi-

Inside InteriorLightManager the core functionality is implemented. Comments 'not further broken down' and "Non atomic SW-C" mean that this standardization does not describe it in a more precise level. During the implementation, this SW-C might be

<span id="page-18-0"></span>Remark: This decomposition is used for explanation of standardized interfaces

DiagcReqOf[IntrLiActr] DiagcReqOfSwtIllmnForHzrdWarn

LiFlt

BattU

DiagcBri1

DiagcReq

*actuator SW-C*

**[IntrLiActr]**

**SwtIllmnForHzrdWarn**

*actuator SW-C*

19 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

HMI contains all sensor components that detect the drivers demands related to inte-

rior light. Please note that "HMI" is used only for non-normative description.

LiFltSts1

BattU1

BriCmd1 LiFltSts1

BattU1

ExtrLiDisp1 HzrdWarn

BriCmd1

IntrLiBriActvnOf[IntrLiActr]

IntrLiBriActvnOfSwtIllmnForHzrdWarn

Exterior Light

see

cate data flows.

<span id="page-18-1"></span>further decomposed

LiFltOfSwtIllmnForHzrdWarn

LiFltOf[IntrLiActr]

BattU

**4.3.1 InteriorLightManager**

**4.3.2 Body Sensors for Interior Light (HMI)**

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

For further decomposition see InteriorLight Fig3, whereas usually several SW-C InteriorLightSensor[IntrLiActr] exist. For Doorlocks please refer to CentralLocking Fig 2.

- filtering (debouncing) e.g. calculation of stable output values e.g. by debouncing

- failure detection (but no error-handling/ error-compensation) e.g. valid/not valid

IntrLiReqFromHmi IntrLiReqFromHmiTo[IntrLiActr]

DshbBri DshbBri

NightPanActv NightPanActv

DrvrProf DrvrProf

The purpose of the Sensor SW-C (HMI) is to ensure (as far as needed):

- plausibility check as basis for failure detection (implausible)

**Interior Light Sensor [IntrLiActr]**

**Set Dash Board**

**NightPanel**

*sensor SW-C*

*sensor SW-C*

*sensor SW-C*

**Profile**

Fig 3 shows the further Decomposition of HMI.

**Manager**

- conditioning e.g. calculation of average value

**HMI**

20 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

**InteriorLight Fig.3**

Note: The HMI SW-C listed in Fig 3 are just a proposition to help the understanding.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

**4.3.3 CentralLocking (including Doorlocks) / Remote Key / PASE**

<span id="page-20-0"></span>Out of Doorlocks the information is generated whether the corresponding door is open or closed as well as information on mechanical door lock(s). For further details

Driver requests to lock or unlock the car might also be provided by Remote Key. Interior light uses only exterior requests (i.e. issued outside of the car) and not internal

Also there is information received from PASE in order to be able to switch on (off) in-

Note, that interior light may also use the actual door locking status for certain use cases (auto-relocking event starts interior light activity). Reflecting the lock state to

Other blocks like ExteriorLight provide some information as well as Environment Sensing (e.g. Light Sensor) which provides information about the outside brightness.

For further details on the above mentioned functionalities see also separate chapter

One interfaces is provided also by this body and comfort functionalitiy. For further

It is supposed only a single source coordinates profile Ids from certain personalization sources (remote key, keyless etc.). The ProfileManager is NOT in scope of

terior lights when a person with PaseIdCard is near the car (leaves the car).

<span id="page-20-1"></span>the driver is not an intended feature of this standardized interior light.

see also separate chapter Central Locking.

**4.3.4 Exterior Light** 

**4.3.5 Anti-Theft-System** 

**4.3.6 ProfileManager**

<span id="page-20-3"></span>details on Anti-Theft-System see according chapter.

**4.3.7 TerminalClampControl**

**4.3.8 Inter-Domain Interfaces**

<span id="page-20-5"></span>The status of ignition key is provided by TerminalClampControl.

<span id="page-20-2"></span>Exterior Light.

<span id="page-20-4"></span>this document.

changed.

requests (such as emergency locking requests).

21 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

Through Inter-Domain-Interfaces inter-domain status information is ex-

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

**4.3.9 Battery Monitor (Future function)**

next chapter for a list of possible effective names.

**4.3.10 Actuators**

separate Actuator-Adapter SW-C.

all light sources within the group are 1) not part of any other light group

(rear\_left), CbnLiReCen (rear\_center)

TrCmptmtLiUpLe (upper\_left)

2) not directly used by another light actuator

<span id="page-21-1"></span>age.

ic" level.

<span id="page-21-0"></span>Battery Monitor (futur function) provides information about Battery Volt-

[IntrLiActr] (including HazardWarningSwitchIllumination)**:** All interior light actuators are described by the LightSource[IntrLiActr]components where [IntrLiActr] is a placeholder for individual light sources (e.g. CbnLiFrntCen as Cabinlight "Front-Middle") or a group of light sources (e.g. LiForReadingGroup). See

It might be decomposed into a light actuator type independent and a light actuator type dependent component, where light actuator types include conventional bulbs, LEDs or other decompositions, which allow the switching of lights on a more "gener-

The actuator also covers low level functionalities (e.g. measures to prevent flickering due to voltage variations) as well as over-/under voltage compensation. Also hardware dependencies are considered (e.g. is PWM possible for corresponding actuator). Status feedback is generated (only operational/defective; no detailed diagnosis). Actuator SW-Cs do not consider system restrictions (e.g. restrictions due to mechanical reasons regarding activation of several actuators). This should be task of a

Restrictions to Interior Light Actuator: Actuator for IntrLiGroup0..15 is allowed only if

<span id="page-21-2"></span>HINT: Please note that HazardWarningSwitchIllumination is also an InteriorLightActuator. There is just one additional port HzrdWarn fed by Exterior Light.

The list below defines individual light sources (like CbnLiFrntRi) as well as functional

Same applies for groups like CbnLiGroup, TrCmptmtGroup, FootwellGroup etc.

**4.3.11 List of interior light sources – groups of light sources**

groups (e.g. CbnLiGroup) as well as virtual groups (see IntrLiGroup0..15):

CabinLights: CbnLiFrntRi (front\_right), CbnLiFrntLe (front\_left), CbnLiFrntCen (front\_center e.g. in the middle), CbnLiMidRi (middle\_right), CbnLiMidLe (middle\_left), CbnLiMidCen (middle\_center), CbnLiReRi (rear\_right), CbnLiReLe

TrunkCompartmentLights: TrCmptmtLiCen (light\_middle), TrCmptmtLiLoRi (low-

er\_right), TrCmptmtLiLoLe (lower\_left), TrCmptmtLiUpRi (upper\_right),

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

FootwellLights: FootwellLiFrntLe (front\_left), FootwellLiFrntCen (front\_middle), FootwellLiFrntRi (front\_right), FootwellLiMidLe (middle\_left), FootwellLiMidCen (middle\_middle), FootwellLiMidRi (middle\_right), FootwellLiReLe (rear\_left), FootwellLi-

AshtrayLights: AshtrayLiFrntLe (front\_left), AshtrayLiFrntCen (front\_middle), Ashtray-

ReadingLights: ReadingLiFrntLe (front\_left), ReadingLiFrntCen (front\_middle), ReadingLiFrntRi (front\_right), ReadingLiReLe (rear\_left), ReadingLiReCen (rear\_middle), ReadingLiReRi (rear\_right), ReadingLiThirdRowLe (ThirdRow\_left), ReadingLThir-

Note: Front means first row, Rear means second row and at the end is the third row.

CurbLights: CurbLiFrntLe (front\_left), CurbLiFrntRi (front\_right), CurbLiMidLe (middle\_left), CurbLiMidRi (middle\_right), CurbLiReLe (rear\_left), CurbLiReRi (rear\_right)

VanityLights: VanityLiFrntLe (front\_left), VanityLiFrntRi (front\_right), VanityLiMidLe (middle\_left), VanityLiMidRi (middle\_right), VanityLiReLe (rear\_left), VanityLiReRi

CigaretteLighterIlluminationLights: LiForCigaretteLighterIllmnFrntLe (front\_left), Li-ForCigaretteLighterIllmnFrntCen (front\_middle), LiForCigaretteLighterIllmnFrntRi (front\_right), LiForCigaretteLighterIllmnMidLe (middle\_left), LiForCigaretteLighter-IllmnMidCen (middle\_middle), LiForCigaretteLighterIllmnMidRi (middle\_right), Li-

(rear\_middle), LiForCigaretteLighterIllmnReRi (rear\_right), LiForCigaretteLighter-

DoorOpenerIlluminationLights: LiForDoorOpenerIllmnFrntLe (front\_left), LiForDoorO-

SafetyBeltLockIlluminationLights: LiForSftyBltLockIllmnFrntLe (front\_left), LiForSfty-BltLockIllmnFrntCen (front\_middle), LiForSftyBltLockIllmnFrntRi (front\_right), Li-ForSftyBltLockIllmnMidLe (middle\_left), LiForSftyBltLockIllmnMidCen (mid-

dle\_middle), LiForSftyBltLockIllmnMidRi (middle\_right), LiForSftyBltLockIllmnReLe (rear\_left), LiForSftyBltLockIllmnReCen (rear\_middle), LiForSftyBltLockIllmnReRi

penerIllmnFrntRi (front\_right), LiForDoorOpenerIllmnMidLe (middle\_left), LiFor-DoorOpenerIllmnMidRi (middle\_right), LiForDoorOpenerIllmnReLe (rear\_left), LiFor-

ForCigaretteLighterIllmnReLe (rear\_left), LiForCigaretteLighterIllmnReCen

DoorSillIlluminationLights: LiForDoorSillIllmnFrntLe (front\_left), LiForDoor-SillIllmnFrntRi (front\_right), LiForDoorSillIllmnMidLe (middle\_left), LiForDoor-SillIllmnMidRi (middle\_right), LiForDoorSillIllmnReLe (rear\_left), LiForDoor-

IllmnTrLe (trunk\_left), LiForCigaretteLighterIllmnTrRi (trunk\_right)

LiFrntRi (front\_right), AshtrayLiMidLe (middle\_left), AshtrayLiMidCen (middle\_middle), AshtrayLiMidRi (middle\_right), AshtrayLiReLe (rear\_left), Ashtray-

dRowCen (ThirdRow\_middle), ReadingLiThirdRowRi (ThirdRow\_right)

ReCen (rear\_middle), FootwellLiReRi (rear\_right)

LiReCen (rear\_middle), AshtrayLiReRi (rear\_right)

(rear\_right)

SillIllmnReRi (rear\_right)

(rear\_right)

DoorOpenerIllmnReRi (rear\_right)

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

Others: GlvCmptmtLi (GloveCompartmentLight), EngCmptmtLi (EngineCompartmentLight), IgnSwtIllmn (IgnitionSwitchIllumination), SwtIllmnForHzrdWarn (Hazard-

Functional groups defined are: CbnLiGroup, TrCmptmtGroup, FootwellGroup, AshtrayLiGroup, LiForReadingGroup, CurbLiGroup, VanityLiGroup, LiForCigarette-LighterIllmnGroup, LiForDoorSillIllmnGroup, LiForDoorOpenerIllmnGroup, LiForSfty-

These groups of interior light interfaces are defined (virtual interior light interfaces):

Each group 0..15 can consist out of any number of above mentioned interior light

As a further example for the application of an "IntrLiGroup" there is the "Battery-Saver Feature" for deactivation of inadvertent loads of interior light (example glove box: lamp(s) might be hardwired activated by a switch. If left open unintentionally a separate actuator could be provided for deactivation of all these hardwired lamps after a

The groups of light sources mentioned above (e.g. IntrLiGroup0..15) may be configured by means of "Configuration-Bitfields" (at implementation level) whereas each position corresponds to a certain interior light source. This means that this information might be stored in NVRAM and accessible through calibration and/or diagnostic tools. Also possible is providing this information as static input to Interior Light

The intension of this chapter is to clarify what's considered in this standardization document. Also known deficiencies and/or possible future enhancements can be

There is only inband invalidation used (see according definitions in AI). Please note that safe communication frame (e.g. measures related to safe transmission of data)

HINT: "inband invalidation" means that there is a special value "invalid" used additional to the "regular" enum-values (where invalidation is necessary). This is in order to minimize the bitsize of the according interfaces. Contrary to that "outband invalidation" would be useless for the according interfaces because a data element is sup-

**4.3.12 Scope definition / possible future enhancements**

are considered as implementation related and not scope of this document.

posed to be either invalid or to have a "valid" value.

WarningSwitchIllumination), ExtrLiSwtIllmn (ExteriorLightSwitchIllumination)

BltLockIllmnGroup

<span id="page-23-0"></span>Manager.

listed here.

IntrLiGroup0, IntrLiGroup1, … IntrLiGroup15

certain timeout after ignition off).

**4.3.12.1 Signal qualifiers:**

sources. This is configurable per implementation.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

Scope of this document is VFB level. Thus no timing requirements neither on vehicle

Scope of this document is VFB level. Variant handling is regarded as project specific

The SeatAdjustment software component group controls the seat adjustment functionality of a car. SeatAdjustment receives driver wishes, senses the environ-

The following table lists the allowed seat names that are defined for use in AUTOSAR systems. The table also shows the name text that should be used for

The following table lists the allowed axis names that are defined for use in AUTOSAR systems. The table also shows the name text that should be used for constructing

port and interface references in place of the place holder "[SeatAxis]".

*Diagram ID Axis Name Reference Text* Seat Height AxisActrHei Seat Front Height AxisActrHeiFrnt Seat Rear Height AxisActrHeiRe Seat Slide AxisActrSld Seat Back Inclination AxisActrIncl Headrest Height AxisActrHdrestHei Lumbar Extend AxisActrLumExtn Lumbar Height AxisActrLumHei Seat Cushion Extend AxisActrCushExtn Seat Back Top Inclination AxisActrTopIncl Headrest Fold AxisActrHdrestFold Headrest Tilt AxisActrHdrestTilt

<span id="page-24-1"></span>ment and controls the behavior of the SeatAdjustment actuators in a car.

constructing port and interface references in place of the place holder "[Seat]".

function level nor system / implementation level are under consideration.

**4.3.12.2 Timing:**

**4.3.12.3 Variant handling:**

<span id="page-24-0"></span>(e.g. implementation specific).

**4.4.1 Seat Configurations**

*Seat Name Reference Text*

Front Central Seat SeatRowFirstMid Left Middle Seat SeatRowSecLe Centre Middle Seat SeatRowSecMid Right Middle Seat SeatRowSecRi Left Rear Seat SeatRowThrdLe Centre Rear Seat SeatRowThrdMid Right Rear Seat SeatRowThrdRi

Driver Seat DrvrSeat Front Passenger Seat PassSeat

**4.4 Seat Adjustment**

**13 14**

**15**

AUTOSAR CP Release 4.3.1

**16**

Interfaces of the Body and Comfort Domain

 Seat Back Right Bolster AxisActrBackBlstrRi Seat Back Left Bolster AxisActrBackBlstrLe Seat Cushion Right Bolster AxisActrCushBlstrRi Seat Cushion Left Bolster AxisActrCushBlstrLe

**4**

**4.4.2 Seat Adjustment Decomposition**

<span id="page-25-0"></span>The Seat Adjustment sub-system is shown in Fig 2.

0% position (small person)

**9**

**SeatAdjustment Fig1**

Software Components related to SeatAdjustment are described in the following

**3 1 2**

**11**

**7**

**12**

**8**

**5**

text.

**10**

**6**

The axis are shown on the diagram below to show the sense of the position data.

100% position (large person)

**[Seat][SeatAxis] SeatAxisActrAdpr**

SeatAxisActtn

SeatAxisPosn

*actuator SW-C*

Seat

SeatMove1 SeatAxisMoveOf SeatAxisMove

SeatStorePosnSts1

27 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

VehSpdLgt1 VehSpdLgt VehSpdLgt

ALgt2 VlcA VlcA

SeatFixaStsOf[Seat] SeatFixaSts1 SeatFixa

TrsmPosnFrom PaseMgr

LockgCen

DoorStsOf [DoorLockFrnt] DoorStsOf [DoorLockRe]

PanAdjMan

SeatMoveSts

MassgAdjSts1 MassgStsOf[Seat] MassgSts MassgAdjReq1 MassgAdjOf[Seat] MassgAdj

> **[Seat] MgrOfSeatAdj AutReqByUsr**

**SnsrBody (HMI)**

> **Inter- Domain Interfaces**

**CentralLocking**

DoorStsOf[DoorLockFrnt] DoorSts1

DoorStsOf[DoorLockRe] DoorSts1

TrsmPosnFrom PaseMgr

LockgCen LockgCenSts1

TrsmPosn1

PanAdjManOf[Seat]

**RemoteKeylessEntry**

**PASsiveEntry**

OperModSts1

BattU BattU1

OperMod EgyMngt

EgyMngtSts1

LockgCenReq1 KeyAcsRem KeyAcsRem

TrsmNrGearAct TrsmNrGearAct1 TrsmNrGearAct

DrvrProf ProfPenSts1 DrvrProf

EntryReq1 AcsOfSeatReBy[Seat] AcsOfSeatRe SeatAdjAut1 PanAdjAutOf[Seat] PanAdjAut

SeatAdjMan1

- AUTOSAR CONFIDENTIAL-

SeatAdjustment Fig.2

OperMod EgyMngt

**[Seat] SeatAdjMgr**

SeatAxisPosnOf [SeatAxis]

[SeatAxis]

SeatAxisMemPosnOf

[SeatAxis]

StorePosnCmd1 SeatAxisStorePosnOf [SeatAxis] ]

PanAdjMan

SeatMoveAut Req1 SeatMoveAut SeatMoveAut

SeatStorePosn SeatPosnStore Req1 SeatPosnStore

SeatMoveSts1 SeatMoveSts

AUTOSAR CP Release 4.3.1

**[Seat][SeatAxis] SeatAxisActr**

SeatAxisActtn

SeatAxisPosn

BattU

*actuator SW-C*

SeatAxis

SeatAxisPosnSts1

SeatMove1

**[Seat][SeatAxis] SeatAxisMemAdpr**

SeatAxisMemPosn

PosnStore

*actuator SW-C*

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

Fig 2 shows the SW-Cs mentioned above and the software components contained. Arrows indicate data flows.

The usage of placeholder in brackets […] for some port names, means that for these

SW-C MmedTelmHmi (HMI) has one port per seat: PanAdjManOfDrvrSeat, PanA-

e.g. MmedTelmHmi/PanAdjManOfDrvrSeat -> DrvrSeat/SeatAdjMgr/PanAdjMan, MmedTelmHmi/PanAdjManOfPassSeat -> PassSeat/SeatAdjMgr/PanAdjMan, ...

ATTENTION: There is an one-to-one connection between SW-C's [Seat]SeatAdjMgr

e.g. DrvrSeat/SeatAdjMgr/SeatMoveSts -> DrvrSeat/MgrOfDrvSeatAdjAutReqByUsr

Taking into consideration DrvSeat SW-C, consider for example the following possible

PassSeat/SeatAdjMgr/SeatMoveSts -> PassSeat/MgrOfDrvSeatAdjAutReqByUsr/

(3) individual signals per seat & axis - e.g. see interface SeatAxisPosnSts1:

- DrvSeat/AxisActrHei/SeatAxisActrAdpr (example of ActuatorAdapter) - DrvSeat/AxisActrSld/SeatAxisActrAdpr (example of ActuatorAdapter) - DrvSeat/AxisActrIncl/SeatAxisActrAdpr (example of ActuatorAdapter)

PassSeat/AxisActrHei/SeatAxisActrAdpr (example of ActuatorAdapter)

- [DoorLockFrnt] can be instantiated to Driver door and Passenger door;

- [DoorLockRe] can be instantiated to Rear Left and Right doors.

(1) individual signals per seat - e.g. see interface SeatAdjMan1:

(2) individual signals per seat - e.g. see interface SeatMoveSts1:

each SW-C [Seat]MgrOfSeatAdjAutReqByUsr has one port SeatMoveSts

each SW-C [Seat]SeatAdjMgr has one port PanAdjMan

each SW-C [Seat]SeatAdjMgr has one port SeatMoveSts

and [Seat]MgrOfSeatAdjAutReqByUsr of EACH SEAT

- DrvSeat/AxisActrHei/SeatAxisActr (example of Actuator) - DrvSeat/AxisActrSld/SeatAxisActr (example of Actuator) - DrvSeat/AxisActrIncl/SeatAxisActr (example of Actuator)

PassSeat/AxisActrHei/SeatAxisActr (example of Actuator)

ports there can be multiple instantiation; in particular:

Please note:

djManOfPassSeat, ...

/SeatMoveSts,

SeatMoveSts, ...

nested SWCs:

called SeatAxisPosn

related to PassSeat SW-C:

- … and

- …

and

28 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

each one of these SWC instances (both Actuator and ActuatorAdapter) has one port

The same situation applies for other SWCs related to different seats like for example,

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

On the other side the SW-C DrvSeat/SeatAdjMgr has one port per axis:

Of course the same situation applies also for other SWCs related to different seats

HMI contains all sensor components that detect the drivers demands related to seat

MassgAdjReq1 enables the user to choose one or more massage programs from a massage control panel (e.g. a switchpack or touch screen menu) and inform the [Seat]/SeatAdjustManager. There may be specific "massage actuators" in addi-

MassgAdjSts1 provides status of the active massage functions back to the HMI to

SeatAdjMan1 enables the user to activate the seat actuator using a manual movement control panel (e.g. a switchpack or touch screen menu) and inform the [Seat]/SeatAdjustManager. This information additionally goes to the [Seat]/ManagerOfSeatAdjustAutoRequestByUser so that manual operations

SeatAdjAut1 indicates the user's demands to store and recall seat positions.

EntryReq1 detects the users demand for access to the rear seats. This may result in a front seat moving forward. This feature may also be known as auto glide. Similar-

The Central Locking component provides information about operation of vehicle accesses (doors and locks) that might indicate a need to prepare seats for occupation. The ProfileManager uses information from the key transponder, keyless access and remote key to generate the current driver profile identification ProfPenSts1.

adjustement. Please note that "HMI" is used only for non-normative description.

Collecting these indications, the correspondence between ports is, for example:

- *SeatAxisPosnOfAxisActrHei*, - *SeatAxisPosnOfAxisActrSld*, - *SeatAxisPosnOfAxisActrIncl*,

like for example PassSeat/SeatAdjMgr.

DrvSeat/AxisActrHei/SeatAxisActr/*SeatAxisPosn* ->

**4.4.2.1 Body Sensors for Seat Adjustement (HMI)**

DrvSeat/SeatAdjMgr/*SeatAxisPosnOfAxisActrHei*

inform the user of the current mode of operation.

ly, easy front entry requests are possible.

**4.4.2.2 Doors, KeylessAccess and RemoteKey**

can be used to over-ride memory adjustment operations.

DrvSeat/AxisActrAdprHei/SeatAxisActrAdpr/*SeatAxisPosn* ->

tion to the defined seat axis. These actuators are not named here.

- ...

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

If the trigger\_source (that is an input from the user to do somenthing) inside the interface LockgCenSts1 indicates a user request from the remote key or keyless entry, this may trigger the [Seat]/ManagerOfSeatAdjustAutoRequestByUser to per-

The CentralLocking indicates a user request from central locking system and this may trigger the [Seat]/ManagerOfSeatAdjustAutoRequestByUser to perform

The DoorSts1 indicates whether the door associated with the seat has been opened or closed and this can be used to trigger seat movements or to prevent movement (Note: for R4.0.3 DoorStsOfDrvrDoorLock, DoorStsOfPassDoorLock, DoorStsOfDoorLockReLe and DoorStsOfDoorLockReRi are received for each seat

Inter-DomainInterfaces encapsulates interfaces to SW-Cs that exchange cross-domain information such as vehicle speed, vehicle longitudinal and lateral accelerations, operational modes or energy management status. Inter-domain status

There is a [Seat]/ManagerOfSeatAdjustAutoRequestByUser associated with

The [Seat]/ManagerOfSeatAdjustAutoRequestByUser combines and prioritizes all the information from above and requests seat movements and storing of

There is a [Seat]/[SeatAxis]/SeatAxisActuatorAdapter associated with each axis in every seat that requires seat adjustment control. [Seat]/[SeatAxis]/SeatAxisActuatorAdapter knows about the electrical and mechanical constraints of a single axis of the seat. It converts requests from the [Seat]SeatAdjustManager into commands to a single axis (actuator). It com-

pares the current position of the seat axis with the desired position.

in every seat that requires seat adjustment control.

also detects the position and speed of the axis.

also if in a real SWC implementation only the related DoorSts is really used).

information is exchanged through Inter-Domain-Interfaces.

**4.4.2.4 AutoAdjustUserRequestManager**

each seat that requires seat adjustment.

**4.4.2.5 SeatAxisActuatorAdapter**

**4.4.2.6 SeatAxisActuator**

memory positions.

form a store or recall.

**4.4.2.3 Inter-DomainInterfaces**

a store or recall.

30 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

There is a [Seat]/[SeatAxis]/SeatAxisActuator associated with each axis

[Seat]/[SeatAxis]/SeatAxisActuator is the software representation of a mechanical actuator. It is able to move one axis of the seat in a certain direction. It

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

There is a [Seat]/[SeatAxis]/SeatAxisMemoryAdapter associated with

[Seat]/[SeatAxis]/SeatAxisMemoryAdapter is responsible for the actual memory position storage and recall. This may be local or global storage depending

Finally, the [Seat]/SeatAdjustManager is the core of the seat adjustment implementation. There is a [Seat]/SeatAdjustManager associated with each seat that requires seat adjustment. This component coordinates all the various requests and triggers into a specific control strategy for a seat. It also ensures that seat adjustment is carried out safely and in accordance with feature functional priorities and

Known use cases for personalization of the seat adjustment functionality are, for ex-

This design standard is the AUTOSAR-architecture for seat adjustment. It provides a decomposition into SW-Cs and a list of standardized interfaces related to seat ad-

The decomposition is limited in granularity to sensor components, adapter components, the core functionality and actuator components. It is not intended to focus only on event driven implementations and the standardization should be also open for "cyclic implementations" sending out information periodically (therefore some inter-

Additionally, all ports are described together with AUTOSAR agreed data qualities. Invalidation (where needed) is defined as in-band invalidation. Init values are specified where appropriate e.g. "off", "idle", "undefined", "unknown" … Where standardi-

The decomposition in this state is good enough to gather a common understanding of interfaces for standardization. A finer granularity would not provide greater ease of

<span id="page-30-1"></span>Enable/disable certain seat adjustment functionality (e.g. easy entry).

each axis in every seat that requires seat adjustment control.

**4.4.2.7 SeatAxisMemoryAdapter**

on the personalization control strategy.

**4.4.3 Personalization Issues**

**4.4.4 Design Rationale**

faces contain an "idle" value by intent).

It is expected that seat adjustment can be personalized.

Store the preferred seat position of the driver;

zation is in-appropriate, recommendations may be provided.

standardization, as noted during exterior light standardization.

**4.4.2.8 SeatAdjustManager**

<span id="page-30-0"></span>behaviors.

ample:

justment.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

By intent the decomposition does not get to atomic SW-Cs but to "purchasable" SW-Cs (although sensor/actuator SW-Cs are realized as AUTOSAR compositions for formal reasons). These SW-Cs will be obtained as a unit so that all the internal (and hence not AUTOSAR standardized) interfaces are controlled by a single vendor, even if there are SW-Cs within the bought unit that reside on different ECUs. All inter-

The CentralLocking software component group controls the central locking functionality of a car. CentralLocking receives driver wishes, senses the environment

Components related to CentralLocking are bundled in several blocks:

<span id="page-31-0"></span>faces between SW-Cs from different vendors should be standardized.

<span id="page-31-1"></span>and controls the behavior of the central locking sources of a car.

**4.5.1 Central Locking Decomposition main view**

**4.5 Central Locking**

LockgCenReq1 KeyMeclOf[DoorLockRe]

LockCmd1 LockSts1

LockCmd1 LockSts1

ChdProtnCmd1 ChdProtnSts1

LockgCenReq1

LockgCenReq1

DoorSts1

DoorKeyPadReLe

KeyMecl LockgCmd LockSt DoorChdCmd DoorChdSt PullAid

DoorSts

[DoorKeyPadReLeOfLidRe

**Ex. only ReLe ports are represented**

33 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

LockgCenReq1

TogReq1

LtchRelsReq1 HtlModReq1 LockUnlckReq1

LtchRelsReq1 LtchRelsReq1 LtchRelsReq1

LockgCenReq1

OperModSts1

VehSpdLgt1

*SW-C*

ProfPenSts1 DrvrProf

EgyMngt EgyMngtSts1 BattU BattU1

CrashSts1

LidReFromHmiInt LidReFromHmiExt

TankFlapHmi BackliteWinHmi

HtlMod EmgyLockg

GlvBoxHmi

AcsKeyls

LidAcsRemRe

Crash

OperMod VehSpdLgt

KeyAcsRem KeyAcsRem

LidAcsRemRe LockgCenReq1

**Keyless Remote**

 **Manager**

> **Inter- Domain- Interfaces**

**Keyless Profile**

**Entry**

**Access**

**HMI**

- AUTOSAR CONFIDENTIAL-

CentralLocking Fig 1

LockgFb

OpenClsCmft

GlvBoxLockgCmd GlvBoxLockSt

LockgCmdOf[DoorLockRe] LockStOf[DoorLockRe]

DoorStsOf[DoorLockRe]

N.B. Ports and interfaces with multiple instantiation have here only one instantiation represented as an example

DoorChdCmdOf[DoorLockRe] DoorChdStOf[DoorLockRe]

> TankFlapLockgCmd TankFlapLockgSt

DoorKeyPadReLeOfLidRe

DoorKeyPadReLe

PullAidCmd1 PullAidOf[DoorLockRe]

LockgCenSts1 LockgCen

OpendClsdSts1 GlvBoxSt LockCmd1 LockSts1

DoorSts1 TankFlapSts

HtlModSts1 LockgFbReq1

LockgCenReq1

N.B. Diagnostic Signals not present here

**LockgCenMst**

*not further broken down*

*non-atomic* HtlModSts

LidReFromHmiInt LidReFromHmiExt

TankFlapHmi BackliteWinHmi

HtlMod EmgyLockg

GlvBoxHmi

AcsKeyls

DrvrProf

OperMod VehSpdLgt

Crash

EgyMngt BattU

AUTOSAR CP Release 4.3.1

**Intra- Domain- Interfaces**

**DoorLock (including one Rearlid**

**& Backlitewindow)**

**See further decomposition**

*actuator SW-C*

TankFlapLockgCmd TankFlapLockgSt TankFlapSts

GlvBoxSt GlvBoxLockgCmd GlvBoxLockSt

LockgFb LockgCen

OpenClsCmft

HtlModSts

*actuator SW-C*

**into different SWCs**

**Example for DoorLockReLe SWC**

See dedicated

possible ports figure with all detailed

**TankFlap**

**KeyPadMgr**

**GlvBox**

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

The figure above gives only the main view of the decomposition. For better readability it has been chosen to provide in separate paragraphs the further decomposition of

So, for a complete decomposition overview of this functionality, please refer also to the further decomposition of **DoorLock** SWCs and **KeyPadMgr** SWC ports details

The usage of placeholder in brackets […] for some port names, means that for these

Note: Rear Lid and BackLite Window have dedicated SWCs with single instantiation.

For the detailed usage of these placeholders, please refer to the further decomposi-

Inside CentralLockingMaster the core functionality is implemented (not further broken

HMI contains all other sensor components that detect the drivers demands related to central locking. Please note that "HMI" is used only as non-normative description.

Driver requests to access the car might be provided by RemoteKey or Keyless Ac-

Out of the doorlocks the information of the doorlock status is generated as well as

Lock-commands as well as commands for pull aids and setting the child-protection-

mechanism are also sent to the doors. Same applies for RearLid and Back-

cess System (including profile information for personalization).

**DoorLock** SWCs and **KeyPadMgr** SWC detail of all the possible ports .

Please note that diagnostic interfaces are not part of the graphics.

- [DoorLockRe] can be instantiated to Rear Left and Right doors.

<span id="page-33-0"></span>tion of DoorLock SWC provided in the following paragraphs.

**4.5.2 Explanation of SW-Cs**

**4.5.2.1 CentralLockingMaster**

**4.5.2.3 RemoteKey / Keyless Access**

information on mechanical keys.

down).

**4.5.2.2 HMI**

**4.5.2.4 DoorLock**

- [DoorLockFrnt] can be instantiated to Driver door and Passenger door;

ports there can be multiple instantiation; in particular:

*Notes related to CL decomposition:*

provided in the following paragraphs.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

liteWindow. See also "mechanical decomposition door" and "mechanical events vs.

KeyMeclOfDrvrDoorLock

DoorStsOfDrvrDoorLock

LockgCmdOfDrvrDoorLock LockStOfDrvrDoorLock

KeyMeclOfPassDoorLock

DoorStsOfPassDoorLock

LockgCmdOfPassDoorLock LockStOfPassDoorLock

PullAidOfPassDoorLock

KeyMeclOfDoorLockReLe

DoorStsOfDoorLockReLe

LockgCmdOfDoorLockReLe LockStOfDoorLockReLe

PullAidOfDoorLockReLe

KeyMeclOfDoorLockReRi

DoorStsOfDoorLockReRi

LockgCmdOfDoorLockReRi LockStOfDoorLockReRi

PullAidOfDoorLockReRi

PullAidOfDrvrDoorLock

DoorChdCmdOfDoorLockReLe DoorChdStOfDoorLockReLe

DoorChdCmdOfDoorLockReRi DoorChdStOfDoorLockReRi

standardized interfaces" (see below).

DoorSts

KeyMecl

LockgCmd LockSt

PullAid

DoorSts

KeyMecl

LockgCmd LockSt

DoorSts

KeyMecl

LockgCmd LockSt

PullAid

DoorSts

KeyMecl

LockgCmd LockSt

PullAid

DoorSts

KeyMecl

LockgCmd LockSt

PullAid

DoorSts

LockgCmd LockSt

as well as the request to separately activate rear lid.

front doors, rear doors and rear lid (see figure below).

DoorChdCmd DoorChdSt

DoorChdCmd DoorChdSt

PullAid

**Drvr**

**Pass**

**Doorlock**

**DoorLockReLe**

**DoorLockReRi**

**OfLidRe**

**DoorLock**

**OfBacklite**

**Win**

**DoorLock**

**4.5.2.5 KeyPad Manager**

**DoorLock**

**DoorLock**

35 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

LidReSts

BackliteWinSts

PullAid BackliteWinPullAid

The above figure shows the further decomposition of DoorLock SWC.

BackliteWinLockSt BackliteWinLockgCmd

**CentralLocking Fig 2**

Out of the keypad the request to activate the CL-functionality for doors is generated

KeyPad is a single SWC (that could be non-atomic) that provides dedicated ports for

LockStOfLidRe LockgCmdOfLidRe PullAidOfLidRe

KeyMeclOfLidRe

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

36 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

**KeyPadMgr**

**4.5.2.6 GloveBox / Tankflap**

**4.5.2.7 Intra-Domain-Interfaces**

**4.5.2.8 Inter-Domain-Interfaces**

*not further broken down*

Examples:

ExteriorLight).

DrvrDoorKeyPad

PassDoorKeyPad

DoorKeyPadReLe

DoorKeyPadReRi

KeyPadOfLidRe DoorKeyPadOfLidRe

receive locking commands. There is no use case for engine-hood.

DrvrDoorKeyPadOfLidRe

PassDoorKeyPadOfLidRe

DoorKeyPadReLeOfLidRe

DoorKeyPadReRiOfLidRe

**CentralLocking Fig 3**

Other blocks like Glovebox and TankFlap provide status information and (partially)

Through Intra-Domain-Interfaces intra-domain information is provided to other body and comfort systems (please note that scope of this section is only central locking).

- Comfort open/close functionality is requested from windows as well as sunroof. - Visual feedback is requested from Blink Master (see separate documentation for

Through Inter-Domain-Interfaces inter-domain status information is exchanged.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

It is supposed only a single source coordinates profile Ids from certain personalization sources (remote key, keyless etc.). The ProfileManager is NOT in scope of this

**4.5.3 Further Issues concerning Central Locking**

It is supposed that the Central Locking Master is able to be personalizabled.

 "Speedlock": lock all doors at (or above) a certain vehicle speed. Selective door opening: open only driver door or open all doors.

Known use cases for personalization of central locking functionality are for example:

Enable/disable certain central locking functionality (e.g. visual feedback).

**4.5.2.9 ProfileManager**

**4.5.3.1 Personalization**

**4.5.3.2 Mechanical decomposition door**

<span id="page-36-0"></span>section.

37 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

**CentralLocking Fig 4**

The figure above is intended for clarification of further mechanical relations.

AUTOSAR CP Release 4.3.1

central locking master

Interfaces of the Body and Comfort Domain

**ChildProtection\_Status** 

**CentralLocking\_Request**

**Lock\_Command** 

**PullAid\_Command**

**ChildProtection\_Command**

**CentralLocking\_Request**

**Door\_Status**

**Lock\_Status** 

**4.5.3.3 Mechanical actions vs. SWCs interfaces (door only)**

**child\_protection\_sensor**

**key\_position\_sensor**

**latch\_sensor**

**sec\_latch\_sensor**

**door\_handle\_outside\_sensor aprox\_sensor**

> **latch\_motor sec\_latch\_motor**

**rotary\_door\_latch\_sensor** 

Door

SWCs interfaces.

sors/Actuators.

<span id="page-37-0"></span>comprehension of the information.

**4.6 Exterior Light**

**4.5.4 Known Defects**

<span id="page-37-1"></span>theless, diagnostic interfaces/ports are defined (see AI).

controls the behavior of the exterior light sources of a car.

intelligent motor control

intelligent

intelligent

**CentralLocking Fig 5**

The figure shows the relation between mechanical actions at the door and related

The purpose is just to give an idea of relationship between a mechanical action made by the user (on one door) and its "codification" into corresponding signals towards/from the CL Manager passing through the "translation" made by Sen-

Note: This figure does not have punctual correspondence with the detailed decomposition of the functionality already explained in previous paragraphs, so also the Naming Convention is not applied: the names used have only the goal of giving easy

**Diagnostics**: Diagnostics Ports are not part of this explanatory description. Never-

The ExteriorLight software component group controls the exterior light functionality of a car. ExteriorLight receives driver wishes, senses the environment and

motor control **pull\_aid\_motor**

motor control **child\_protection\_motor**

Sensor reading

keyless access

Sensor reading

Sensor reading

Sensor reading

38 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

Despite its early introduction to automobiles already more than 100 years ago the exterior light remains a considerably complex functionality with many variations between different manufacturers. Therefore, the driving force behind the chosen de-

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

composition of the exterior light functionality was to find components which can easily be adapted to different light strategies and their implementation and mapped to dif-

All described components come with a superset of provided and requested ports.

This should ensure that any variant is supplied with all necessary data.

Components related to ExteriorLight are bundled in several Blocks.

ferent vehicle network topologies.

PrkgLiRiOut LiPlateNrOut LiExtCmd1 LiExtCmd1

LiExtCmd1

BeamLoOut

BeamHiOut LiExtCmd1

FogFrntOut LiExtCmd1

FogReOut LiExtCmd1

SideMkrOut LiExtCmd1

PrkgLiLeOut LiExtCmd1

FlashBeamOut LiExtCmd1

LiRvsgOut LiExtCmd1

PuddleLiLeOut LiExtCmd1 PuddleLiRiOut LiExtCmd1 CornrMkrLeOut LiExtCmd1 CornrMkrRiOut LiExtCmd1

LiDaytiRunngOut LiExtCmd1

PrkgLiIndcn PrkgLiIndcn1

LiOnWarn LiOnWarnReq1

LiDimGlb LiDimGlbCmd1

BeamLoIndcn ExtrLiDisp1

FogIndcnRe ExtrLiDisp1 FogIndcnFrnt ExtrLiDisp1

LiDaytiRunngIndcn ExtrLiDisp1 FlashBeamIndcn ExtrLiDisp1 BeamHiIndcn ExtrLiDisp1

HomeCmngAndHomeLvngOut LiExtCmd1

**Exterior Light Manager (ExtLiMgr)** 

SwtLiPosn

LiAutReq

LiExtReq1

PrkgLiSwt

SwtBeamLo

SwtBeamHi

SwtFogLiFrnt

TrsmNrGearAct

OperMod

HomeCmngAnd HomeLvngReq

OutdBri

SwtFlashBeam

*not further broken down*

HomeCmngAndHomeLvngReq1

40 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

OperMod

LiExtReq1 SwtLiAut SwtLiAut

LiExtReq1 SwtFogLiRe SwtFogLiRe

LiExtReq1 SwtLiDaytiRunng SwtLiDaytiRunng

OutdBri

OperMod SwtIndcr

AgBas

SwtLiAut

Oper Mod

**LightSensor**

**Intra-domain**CarFindr

LockgFb

OutdBri

DoorStsOf[DoorLockFrnt]

DoorStsOf[DoorLockRe]

BackliteWinSts LidReSts

**PowerTrain**

**Chassis**

**SnsrBody** SwtLiPosn LiExtReq1

SwtFlashBeam LiExtReq1

SwtBeamLo LiExtReq1

SwtBeamHi LiExtReq1

SwtFogLiFrnt LiExtReq1

OperMod

TrsmNrGearAct

SwtHomeCmngAndHomeLvng LiExtReq1

WiprStsFrnt

ActvnOfWshng CmdOfWshrFrnt

PrkgLiSwt PrkgLiIndcn1

SwtIndcr IndcrTurnReq1

DoorSts1

DoorSts1

DoorSts1 DoorSts1

OperModSts1

TrsmNrGearAct1

LockgFbReq1 LockgFb

VehSpdLgt VehSpdLgt1 VehSpdLgt SteerWhlAgBas SteerWhlAg1 SteerWhl

CarFindrReq1 CarFindr

OutdBriSts1 OutdBri

**(HMI)**

**Control Clamp**

**Washer Wiper**

**Locking Central**

- AUTOSAR CONFIDENTIAL-

**ExteriorLight Fig 1**

HomeCmngAnd HomeLvngReq

CornrMkrReq CornrMkrReq CornrMkrReq1

EgyMngt EgyMngtSts1

**CHLH Adapter (AdprHome CmngAnd HomeLvng)**

*not further broken down*

**Cornering Adapter (AdprCornrg)**

*not further broken down*

LiAutReq

*not further broken down*

SwtHomeCmngAndHomeLvng

DoorStsOf[DoorLockFrnt] DoorStsOf[DoorLockRe]

BackliteWinSts LidReSts

**Autolight Adapter (LiAdprAut)**

WiprSts1 WiprFrnt

WshngCmd1 WshrFrnt

AUTOSAR CP Release 4.3.1

*non-atomic SW-C*

**HMI**

**Interior Light**

**Wiper**

PrkgLiIndcn

LiDimGlb

PrkgLiIndcn

HomeCmngAnd HomeLvngReq

PrkgLiIndcn

OutdBri

LiOnWarn

FogIndcnRe FogIndcnFrnt LiDaytiRunngIndcn FlashBeamIndcn BeamHiIndcn

BeamLoIndcn

to Adapter SW-C's

IndcrTurnCmd1

TrlrIndcrDisp1

IndcrPat IndcrPatCmd1

IndcrOut

TrlrIndcrDisp

**Flash Manager**

Crash

OperMod

LockStOf[DoorLockFrnt] LockStOf[DoorLockRe]

LockStOfLidRe

EgyMngt

EmgyBrk

*not further broken down*

LiFltOf[ExtrLiActrFrntLe]

LiFltOf[ExtrLiActrFrntRi] LiFltOf[ExtrLiActrReLe] LiFltOf[ExtrLiActrReRi] LiFltOf[ExtrLiActrTrlr]

41 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

 **(FlashMgr)** IndcrTurnReq1 SwtIndcr SwtIndcr SwtForHzrdWarn LiExtReq1 SwtForHzrdWarn

OperMod

LockgFb LockgFb

AlrmVis AlrmVis

AlrmSts1 AlrmSt AlrmSt

VehSpdLgt

*not further broken down*

BackliteWinLockSt LockSts1

BrkInten

EmgyBrk

BrkLi LiExtCmd1

LiExtReq1

BrkLiInten1

**BrakeLight Manager (BrkLiMgr)**

BrkLiOnReqFromChassis

BrkPedlPsd

BrkLiIntenReq

**HMI**

**Locking Central**

**Chassis**

**EnergyManagem.**

**ATWS**

**ClampControl**

LockStOf[DoorLockFrnt]

LockStOf[DoorLockRe]

LockStOfLidRe BackliteWinLockSt

**Safety**

BrkLiOnReqFromChassis

BrkLiIntenReq

VehSpdLgt

VlcA

BrkPedlPsd

Crash

OperMod

BrkLiOnReq1 BrkPedlPsd1

AbsCtrlIntvg1

AbsCtrlIntvg AbsCtrlIntvg

ALgt2 VlcA

BrkLiInten1

VehSpdLgt1

CrashSts1

OperModSts1

LockgFbReq1

LockSts1

LockSts1

LockSts1

AlrmVisCmd1

EgyMngtSts1 EgyMngt

- AUTOSAR CONFIDENTIAL-

**ExteriorLight Fig 2**

AUTOSAR CP Release 4.3.1

TelltaleActivation TelltalePattern

TrailerIndicator Display

Warning

From

Indicator

SWActuator

-C's

HzrdWarn ExtrLiDisp1 FlashHazard

IndcrDisp IndcrDisp1 IndcrDisp

*non-atomic SW-C*

**HMI**

SWto Adapter

-C's

EgyMngtSts1

LiFltSts1

BattU1

BattU

**Energy Managem.**

TrlrSts1

TrlrSts1

ExtrLiBriCmd1

42 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

to all

SWAdapter

 -C's

**Light Manager**

PrkgLiRiOut LiPlateNrOut

PrkgLiLeOut

SideMkrOut

FlashBeamOut

BeamLoOut BeamHiOut

FogFrntOut FogReOut

LiRvsgOut

PuddleLiLeOut PuddleLiRiOut CornrMkrLeOut CornrMkrRiOut

HomeCmngAnd HomeLvngOut

> BrkLi BrkInten

IndcrPat IndcrOut

LiDaytiRunngOut

**BrakeLight Manager**

**Flash Manager**

- AUTOSAR CONFIDENTIAL-

**ExteriorLight Fig 3**

**ExteriorLight AdapterFront (ex. ExtrLiAdprFrntLe)**

IndcrOut/ IndcrPat

IndcrOut/ IndcrPat

LiDaytiRunng

PuddleLi

BrkLi BrkInten

LiHomeCmng AndHomeLvng

PrkgLiRi

PrkgLiLe

LiPlateNr SideMkr FogRe LiRvsg

IndcrOut/ IndcrPat

LiDaytiRunng

LiHomeCmng AndHomeLvng

BrkLi BrkInten

BeamLo BeamHi

FlashBeam

LiDaytiRunng

FogFrnt

CornrMkr PuddleLi LiHomeCmng AndHomeLvng

PrkgLi

LiPlateNr SideMkr FogRe LiRvsg

SideMkr

PrkgLi

**ExteriorLight AdapterRear (ex. ExtrLiAdprReLe)**

**ExteriorLightAdapterTrailer (ExtrLiAdprTrlr)**

*not further broken down*

ExtrLiBriActvnOf[ [ExtrLiActrFrntLe]

LiFltOf [ExtrLiActrFrntLe]

EgyMngt

*not further broken down*

ExtrLiBriActvnOf [ExtrLiActrTrlr] LiFltOf [ExtrLiActrTrlr]

ExtrLiBriActvnOf [ExtrLiActrReLe]

LiFltOf [ExtrLiActrReLe]

TrlrSts

EgyMngt

*not further broken down*

TrlrSts

TrlrSwt

EgyMngt

AUTOSAR CP Release 4.3.1

**Exterior Light Actuator**

To be split up to FrntLe, FrntRi, ReLe, ReRi, Trl

ExtrLiBriActvn

LiFlt

Note: ExteriorLightAdapters **Front & Rear**– have each always 2 instances **Left & Right** (N.B. only Left instances are represented here: consider anyway **FrntLe, FrntRi, ReLe, ReRi**)

BattU

*actuator SW-C*

LiFltOf[ExtrLiActrFrntLe] LiFltOf[ExtrLiActrFrntRi] LiFltOf[ExtrLiActrReLe] LiFltOf[ExtrLiActrReRi] LiFltOf[ExtrLiActrTrlr]

TrlrSts

TrlrSwt

**Chassis**

**HMI**

BattU1

43 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

**Chassis**

**HMI**

**Sensor**

**Inclination**

**Control Clamp** VehSpdLgt VehSpdLgt1

SteerWhlAg1 SteerWhlAgBas

OperMod OperModSts1

RoadCdn RoadCdnSts1

HdlampLvlgMan LvlgReq1 HdlampLvlgMan

CarIncln InclnSts1 CarIncln SuspHei CarHeiSts1 SuspHei

Figures 1 to 4 shows the decomposition of exterior light architecture. Arrows indicate data flows.

Remark: This decomposition is used for explanation of standardized interfaces

SnsrInclnOut SnsrInclnSts1 SnsrInclnOut

- AUTOSAR CONFIDENTIAL-

*not further broken down*

**ExteriorLight Fig 4** 

HdlampLvlgRef

LvlgCmd1

OperMod

VehSpdLgt SteerWhlAgBas RoadCdn

**Headlamp-Leveling Manager (HdlampLvlg)**

AUTOSAR CP Release 4.3.1

**Headlamp-Leveling Actuator Left**

**Headlamp-Leveling Actuator Right**

HdlampLvlgRef

HdlampLvlgRef

BattU

BattU

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

<span id="page-43-0"></span>**4.6.1 Overview on Exterior Light**

Inside ExteriorLightManager, BrakeLightManager, FlashManager the relevant core functionality is implemented (not further broken down). These Manager components are considered to be configurable. This means, that in principle a standardized implementation should be feasible and its adaptation to OEM specific scenar-

ExteriorLightAdapter components act as a "translator" between OEM specific interfaces which are likely to change. A common variation point between OEMs is the handling of light substitution in case of errors of the different light sources. This task is designated to the ExteriorLightAdapter components. It should be possible to construct this component in such a manner, that enables an exchange of its failure and replacement strategy by a simple exchange of some configuration tables. Please also note that ExteriorLightAdapter components front and rear are considered to be a component of which multiple instances can co-exist in a vehicle. This is required as it should be possible to run them in a physical front module and another

ExteriorLightActuator finally addresses all light source components. Please note that ExtrLiActrFrntLe, ExtrLiActrFrntRi, ExtrLiActrReLe, ExtrLiActrReRi, ExtrLiActrTrlr are basically identical instances of a generic SWC ExtrLiActr. These 5 different SWC's

HMI contains software components responsible for collecting the user requests for various light modes such as fog light or high beam. Raw switch inputs are debounced and further abstraction from the switch hardware are provided. Also plausibility and availablitiy check of input signals are made. Please note that "HMI" is used only for

had been created in order to work around limitations of the AI table

**4.6.1.1 ExteriorLightManager**

**4.6.1.2 ExteriorLightAdapter**

**4.6.1.3 ExteriorLightActuator**

non-normative description.

**4.6.1.5 Other Functionalities**

above shown see according documentation.

ios should be possible by configuration.

one in a rear module or any other configuration

**4.6.1.4 Body Sensors for Exterior Light (HMI)**

44 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

Other blocks like Chassis, Powertrain, TerminalClampControl exchange certain information with Exterior Light. For further details on these functionalities

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

**4.6.2 ExteriorLightManager**

maximum 2 active light sources (see remarks below) .

tionalities is selected and published via its outputs.

and low beam are active, fog light must be switched off.

reduced power. Tail lamps and/or turn signals may also be lit.

interfaces defined in this document.

dition set by AutolightAdapter.

to ignition is off).

**4.6.2.1 Remarks**

tionality.

<span id="page-44-0"></span>The mode masters for light, brake and flash functionality are defined as separate components. Also the ExteriorLightManager component encapsulates the prioritization strategy in case of simultaneous user and/or system requests and might be OEM specific due to company specific prioritization strategy but shall adhere to the

Its decision is based on engine and clamp status, vehicle speed and a number of (possibly competing) requests for exterior light modes or a subset of these inputs. Safety relevant aspects of exterior light are considered exclusively by the ExteriorLightManager; for example: loaddump during cranking or US legal restriction to

Apart from fog light and flash beam the main light functionality handled by the ExteriorLightManager includes low beam, high beam, day time running light, parking light, coming home, leaving home and carfinder. Also the decision on automatic light is taken by the ExteriorLightManager based upon user request and the precon-

The ExteriorLightManager checks the admissibility of the requested light modes e.g. it only sets the "commands" for low beam if OperationMode indicates the ignition is on. It possibly modifies the requested light functionality which would mean in the latter example that a requested low beam results park lights to be activated (due

The light functionality(ies) with the highest priority of all requested admissible func-

The decision on flash beam is included in the ExteriorLightManager as there are interconnections with other light modes. In US the front beams are limited to 2 at a time by legal restriction. There is a use-case that when foglight and high beam are activated, low beam must be switched off. In other requirements, when high beam

In order to obtain a ExteriorLightManager component free from competitive functionalities, the computation of the coming home/leaving home (CHLH) and the automatic light preconditions is transferred to other components. However, the final decision e.g. on CHLH modes is part of the ExteriorLightManager in order to avoid lights-off-glitches in the transition from e.g. Lowbeam to ComingHome func-

45 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

Day time running lights are turned on automatically when the ignition is started and are overridden when regular headlights are activated. Day time running lights typically are high-beam headlamps at reduced intensity or low-beam headlamps at full or

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

In case there is a legal requirement to switch on lights when it is raining the current

LiDimGlbCmd1 is the command of ExteriorLightManager to give a global exterior and interior light dimming information based on the outside brightness level. It

ExteriorLightManager delivers functional state to be displayed by e.g. the MMI. Even with a temporarily switched off functionality, the display should still show the functionality. USE-CASE: a temporarily switched off fog light during flash beam (US) must still be displayed on the MMI. The same applies for light functionality that must

A separate BrakeLightManager is established due to the fact that the brake light functionality has hardly no or only few functional interaction with the other light and

Decision on Emergency Brake Situation is considered to be part of Exterior Lighting (other domains like Chassis will provide input information). In case of braking-forcedependent brake light the component calculates the percentage information of the

car velocity or change of car velocity (to determine a sudden change in car

adaptive cruise control braking requests (e.g. in automated stop-and-go

actual (de-)acceleration (HINT: brake pedal angle or change of brake pe-

dal angle is supposed not to be required as input information).

With this information it should be possible to evaluate the brake forces in a brake event and therefore to request certain light effects to be visualized with the aid of the

In case of conventional brake light the binary input from the brake light switch is used one-to-one to zero or full intensity without any further conversion. Please note that BrakeLightsOnRequest is provided by chassis system and indicates system gen-

The physical brake lights may be adaptive, that is they can be activated with different brightness levels or different number (segments) of light sources that are illuminated while braking. That way, different levels of braking emergencies and therefore brake

is used e. g. to dim the exterior light depending on outside brightness.

wiping request has to be taken into account.

**4.6.3 BrakeLight Manager**

Hazard Warning on Emergency Brake

brake light intensity. Information required might be:

speed due to the braking),

<span id="page-45-0"></span>be switched off during cranking.

traffic),

corresponding light sources.

erated braking (e.g. anti-blocking system).

intensities can be indicated to following traffic.

flash modes like:

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

<span id="page-46-0"></span>The flashing functionality is implemented in FlashManager which encapsulates the prioritization strategy in case of simultaneous user and/or system requests. Due to different prioritization strategies it might be necessary that each OEM establishes his own component, however it shall adhere to the interfaces defined in this document.

- generate normal and special blink dynamics for normal operation and driver

The incoming requests are evaluated based on the currently executed blink mode. If necessary, the currently executed mode will be changed to the appropriate mode. The current blink dynamics information will be updated as well depending on the blink

Flash Manager has to set the contents of the IndcrTurnCmd1. Different timing and sequencing of on/off phases of the blinkers must be possible (see below: Tim-

The FlashManager software component has to perform the following: - generate the current blink mode from the various requests

o blink mode dynamics description.

Therefore IndcrTurnCmd1 contains a record with five fields:

- IndcrTrig: the trigger for the blink functionality (stop, left, right, both)

- IndcrNrPat provides the pattern handle which has to be used during

- IndcrCycNotStop: indicator\_cycle is number of remaining cycles to be

FlashManager may also set the contents of the IndcrPatCmd1 (e.g. as long as there are "static" indicator patterns used there is no need for usage of this signal).

It is supposed that no complex bit pattern is to be performed by ExteriorLightAc-

executed without re- triggering

- IndcrCycForStop: hardstop/softstop on ON or OFF phase of current cycle

**4.6.4 Flash Manager**

feedback from

configuration.

ing/Synchronization).

o blink mode, o clamp status,

- IndcrTelltl: (not) activate telltale

the current blink sequence

IndcrPatCmd1 is a record of

- IndcrNrPat

- TiOn - TiOff

tuator.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

<span id="page-47-0"></span>**4.6.5 Use case descriptions**

The blink mode transition table excerpts below (Figure 5: sample transition table) shows the behavior of one sample implementation of a FlashManager software

> CrashWarning CrashWarning IndicatorLeft IndicatorLeft IndicatorRight IndicatorRight

PanicAlarm PanicAlarm

LockingFeedback LockingFeedback ArmingFeedback LockingFeedback KeyLearn LockingFeedback

current blink mode Request new blink mode LockingFeedback HazardWarning HazardWarning

ExteriorLight Fig 5

None None

Alarm Alarm

**other modes**

RequestHazardWarning

NOT RequestHazardWarning

NOT RequestIndicator

RequestIndicator

ExteriorLight Fig 6 shows an example of blink mode transition diagram

*NOT request\_hazard\_warning* NOT RequestIndicator

known hazard\_warning (right) and indication (left) modes.

HazardWarning

**HazardWarning**

**ExteriorLight Fig 6**

**HazardWarning with previous indication**

NOT RequestIndicator RequestHazardWarning

NOT RequestHazardWarning

**4.6.5.1 Blink mode transitions**

Fig 5 shows a sample transition table

RequestIndicator

Indication(left,right)

**indication** 

**Indication with previous Hazard Warning**

component.

48 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

Above diagram shows one example of the blink mode transitions, reduced to the

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

Transitions take place from "other mode" to the "simple" modes (hazard warning and

Transitions from the simple modes take place when there are no particular requests for that mode or when the other request becomes active. Provided the currently executed state is Indication(left,right), then if the RequestIndicator is re-

When hazard\_warning is requested, while IndicationBlinking is active, HazardWarning will be executed until RequestHazardWarning is removed. Then, IndicationBlinking will be executed again, if RequestIndicator is still active.

For different blink requests or other circumstances, different timing and sequencing of

It must be possible to trigger a blink sequence of one or more cycles of a certain pat-

It must be possible to start and re-trigger a continuous blink sequence by the Flash

- start continuous hazard blinking, it must not be stopped by e.g energy man-

- Start continuous alarm blinking, it may be stopped by certain circumstances,

indication blinking), depending on the requests.

**4.6.5.2 Timing/Synchronization**

tern.

Manager directly.

moved, a transition to "other modes" will be executed.

**4.6.5.2.1 Timing information of a blink sequence:**

- lower duty-cycle for hazard-warning at ignition off - higher frequency when an indicator light is broken - more than one on-off-cycle with different duty-cycles

- trigger a sequence of 3 on/off cycles for alarm blinking

**4.6.5.2.4 Trigger on/off cycles by the Flash Manager directly:**

- submit the on/off commands continuously.

It must be possible to trigger on/off cycles by the FlashManager directly.

on/off phases of the blinkers must be possible.

**4.6.5.2.2 Trigger a limited number of sequences:**

**4.6.5.2.3 Trigger a continuous blink sequence:**

agement or mode management .

- trigger only one on/off cycle

e.g energy management

- submit on and off triggers

*4.6.5.2.4.1 Example Timing Use Case*

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

A change from one blink mode (including off) to another blink mode could always start with the on-phase of the output. The requested indicator pattern must be up to

A change from right to left indicator blinking and vice versa could always trigger a

Right, pattern#1

Fig 7 shows an immediate mode change from indicator\_left to indicator\_right

FlashManager may also set Arming Feedback. (e.g. a LED that shows the activation

EgyMngtSts1 may be used for a change of the duty cycle/level in order to save

TrlrSts1 might be used for the modification of blinking frequency for driver feedback in case of a failure of a trailer indicator. Usage of TrlrSts1 as indication for presence of trailer should be carefully considered as there are different possibilities to

switch and providing the status to any SW-C who is interested in.

<span id="page-49-0"></span>Remark: the evaluation of the "TrailerStatus" is planned for future extensions.

- in case of a HW switch the presence of trailer can be detected by reading the

- in case of missing switch the flasher(blinker) still detects the existance of trailer by measuring the current through the bulbs (this is safety requirement). In

this case the provided information to other SW-Cs might lead to errors.

new cycle, beginning with the on-phase. (see Figure below).

date, when a new blink mode is sent.

ReqTurnIndicator left right

pattern#1

ExteriorLight Fig 7

actuator left

actuator right

IndcrTurnCmd1 Left,

**4.6.5.3 Miscellaneous**

of the arming system).

generate this signal:

**4.6.6 Autolight Adapter**

energy.

…).

50 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

The Autolight Adapter encapsulates the decision on automatic switch on/off the low beams (including other lamps required due to legal regulations like tail lamps,

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

**4.6.7 Cornering Adapter**

**4.6.8 CHLH Adapter**

vehicle coding or personalization.

gine off are fulfilled).

car)

in a front right ECU.

The CHLH module may use inputs from:

activated for a predefined or personalized time.

<span id="page-50-0"></span>Inside Cornering Adapter the algorithm is located which decides –depending on

The Coming Home Leaving Home (CHLH) functionality provides a special light service to the driver. A use case for general CHLH is to illuminate the way home after the driver has turned off the engine and left the car. Therefore e.g the front lights stay

The CHLH functionality mainly consists of logic to determine the desired CHLH light request from light switches, general vehicle state information (e.g. clamps) and environmental conditions (e.g. brightness). Usually a timer is spawned to turn the lights off after a certain period of time. The time can be set through configuration by either

surrounding light characteristics provided by a light sensor (outside brightness)

 remote requests for leaving home functionalities e.g. carfinder (Use case for remote leaving home functionality might be activation of leaving home via remote key before one leaves the house at nighttime to illuminate the way to his

driver requests for general activation of CHLH functionality e.g. through a

The output of CHLH module is defined as a precondition for the ExteriorLightManag-

A common variation point between OEMs is the handling of light substitution in case of errors of the different light sources. This task is designated to the ExteriorLightAdapter components. It should be possible to construct these components in such a manner, that enables an exchange of its failure and replacement strategy by a simple exchange of some configuration tables. Please also note that ExteriorLightAdapter's are considered to be a component of which multiple instances co-exist in a vehicle. This is required as it should be possible to run e.g. one ExteriorLightAdapterFront in a physical front left ECU and another one

<span id="page-50-2"></span>er. Note, that CHLH might also be activated or deactivated via personalization.

**4.6.9 ExteriorLight AdapterFront/Rear/Trailer**

switch (manual activation of CHLH functionality if further conditions as e.g. en-

door status information including passenger/driver door and rear lid

locking feedback as an additional path for the control of CHLH

clamp information stating the current KL15 condition

<span id="page-50-1"></span>various input information- on the (de-)activation of static cornering lights.

51 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

The task of the ExteriorLightAdapters is to drive the exterior light actuators (represented by the components in ExteriorLightActuator) via output

AUTOSAR CP Release 4.3.1

**BriCmd1 for lowbeam (left)**

tion light

low beam

replace broken posi-

implement daytime running light

Interfaces of the Body and Comfort Domain

**LiFltSts1 of positionlight front\_left**

BriCmd1. The setting of the actuator brightness is mainly based on the light modes. The component receives the light modes as input from the ExteriorLightManager and the blink modes from the FlashManager (via IndcrTurnCmd1). Additionally it re-

In addition to the requests mentioned above, the decision, which lights need to be

For each light that is controlled by ExteriorLightAdapter, the software component calculates a brightness value (in percentage relative to the full brightness of the light source), by taking into account all the relevant input values that affect that par-

ExteriorLight Fig 8

The ExteriorLightAdapter software component may be instantiated once or several times in a car. Depending on the physical network architecture, there might be only a single instance on a central ECU or several instances distributed on several ECU's. An example with several instances is a car with one ECU that controls the back lights with one instance of ExteriorLightAdapter and two ECUs for the two

There are several command interfaces used between ExteriorLightManager and ExteriorLightAdapter. This was done since the main light functionalities shall be activated independently from each other. Thus changes to one light function (e.g. fog light switched on or off) do not affect the state of the other light functionalities (e.g. low beam or high beam). Note, however, that not all combinations might be valid – there might even be country specific limitations on the combination of light

**Command for lowbeam**

Left Off Off ok 0% Left Off Off failure 40%

Off On Off <irrelevant> 92%

Off Off On <irrelevant> 100%

Fig 8 shows an example calculation table for low beam light front left

ceives commands from the BrakeLightManager for the brake lights.

the country coding and related light specific variant coding,

whether lights are broken and have to be replaced by other lights.

active at which brightness in a mode depends on:

ticular light. An example table is shown in the table below.

**Command for daytime running light**

front light systems, with one instance each

whether a trailer is connected,

**Command for parkinglights**

functionalities.

ord structure:

52 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

orLightAdapter that control different lights of the car. Some instances

There are two main advantages of splitting functionality to different interfaces, compared to a solution where all modes are supported by the same interface using a rec-

as explained before, there might be multiple instances of Exteri-

might not need all the mode interfaces as input.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

 a record is sent completely when a single entry changes. It might be more efficient to have independent data on independent interfaces to save communica-

In the following paragraphs, all requested ports are listed. The description why the data is needed is intended as a hint for the reader and may not provide all kinds of

The input EgyMngtSts1 may be used in ExteriorLightAdapter to dim certain lights if energy management requests so. A complete deactivation of a function should already be taken into account only by ExteriorLightManager or FlashManager. Note also that the output from ExteriorLightAdapter is a brightness value in percentage relative to the full brightness of the light. Thus ExteriorLightAdapter does not perform dimming due to over-voltage from power supply. This dimming is light type specific and has to be performed by the respective ExteriorLightActu-

For each light that is controlled by ExteriorLightAdapter, the software component calculates a brightness value (in percentage relative to full brightness of the light). Thus, a value of 0% means that the light is switched off, and 100% means that the light has to be lit with full brightness. Brightness values have been chosen since they are independent of the light source implementation (bulb or neon or LED or LED array or xenon or …). Furthermore, even lamps of the same type may have different voltages used for full brightness and different response curves for different input volt-

For light sources that do not support dimming (such as some gas emitter lamps) or that support a limited set of brightness values (such as LED array that switch on more or less LEDs), a useful translation from the different dimming factors to the lev-

All exterior light actuators are described by the ExtrLiActr[ext\_light]components (see SWC ExtrLiActrFrntLe, ExtrLiActrFrntRi, ExtrLiActrReLe, ExtrLiActrReRi, ExtrLiActrTrlr in AI table) where [ext\_light] is a placeholder for individual light sources e.g. parking light rear left. It might be decomposed into a light actuator type independent and a light actuator type dependent component, where light actuator types include conventional bulbs, LEDs, neon-, halogen- and xenon-lights, or other decompositions which allow the switching of lights

<span id="page-52-0"></span>els that can be set has to be defined and set by the actuator component.

**4.6.10 Exterior Light Actuator**

on a more "generic" level.

than one LiFlt port.

tion bandwidth.

ator components.

ages.

usage of the input in the software component.

53 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

The operational/defective feedback of ExteriorLightActuator is sufficient (e.g. for doubling of blink frequency in case of defective bulb). No use cases are known for

A SW-C that encapsulates more than one light source with a combination of several single actuators is also possible (example: combined brake-taillamp). In this case the combined actuator component has more than one ExtrLiBriActvn port and more

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

different behavior of ExteriorLightManager, Flash Manager, BrakeLight Manager depending on type of failure (open load, short circuit). E.g. to be distinguished only for

The Headlamp-Leveling Manager controls the levelling of the front beams. It's not

The requests and commands for leveling are supposed to be of type percentage (as

The AntiTheftWarningSystem encapsulates the theft protection system of a car and provides the necessary interfaces towards the exterior light. Typically, the arming status of the AntiTheftWarningSystem is given by a visual feedback of the exterior light and, in case of a theft incident, the AntiTheftWarningSystem also requests exterior lighting to guard the car visually (i.e. turning on indicator lamps or flashing them; no other use cases are known besides using turn indicators). Note that AntiTheftWarningSystem only requests an alarm; the visual representation is up to exterior light. Same applies for the visible feedback request of CentralLocking.

TerminalClampControl provides basic information regarding the driver's key position.

The vehicles crash detection system is encapsulated in Safety. Note, that this com-

Out of Chassis the information is provided whether a trailer is connected. Same ap-

<span id="page-53-2"></span>Information on whether reverse gear is selected will be provided by Powertrain.

For diagnostic ports and further ports to AUTOSAR-Services see according remarks

Note: the terms Beam, Bulb, Lamp, Light, Lighting, Illumination and Signal (or Beams, Bulbs, Lamps, Lights, Lighting, Illumination and Signals) are assumed interchangeable unless specifically stated otherwise. E.g. Stop Lamps are the same as

ponent may hide multiple crash sensors and provides only a single signal.

plies for the brake pedal switch (see BrakePedalPressed).

**4.6.13 ports to AUTOSAR-Services**

**4.6.14 Terminology Definitions**

<span id="page-53-3"></span>inside chapter interior light.

Exterior Light Sources

Stop Illumination.

<span id="page-53-0"></span>diagnostic purposes.

**4.6.11 Headlamp-Leveling Manager**

<span id="page-53-1"></span>well as information on car's height inclination.

**4.6.12 External interfaces**

necessary to distinguish leveling value for left and right headlight.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

- - -

- - -

- - -

- - -

Min. 2 White or

2 White Front

Yellow

2 Red Rear -

1 Red Rear - Cen-

symmetrical - as far apart as practicable

treline

Front -

symmetrical - as far apart as practicable

2 or 4 White Front

Note: These terms are presented as a guide to help comprehension of the many different names used for similar exterior lighting functions. The guide must not be used

Note: The lamp colours described below are generic terms. "Yellow" may also be known to some territories as "Orange" or "Amber". Reference should be made to legal requirements documentation in order to determine the actual photometric re-

**ID Name and Description No. of lightsColour Location**

as a reference source for legislated lighting requirements.

quirements for a colour in any given territory.

See *Advanced Front Lighting System.*

See *Advanced Front Lighting System.*

6 **Centre High Mounted Stop Lamp**

Bulbs illuminate when vehicle braking is applied (not handbrake) to warn following ve-

Single *Brake Light* mounted at the back of a vehicle higher than the other two *Brake* 

Also known as *Static Bending Lamps*. Bulbs on front corners of the vehicle that light as the vehicle turns a corner junction in order to illuminate potential obstacles around that corner. There is no movement of reflector or

Combinations of *Sidelights* and *Low Beam* automatically turned on when the vehicle is operated, even if it is daylight. Two common variations exist: Scandinavian and Canadi-

See *Centre High Mounted Stop Lamp.*

Advanced Front Lighting Systems modify headlight output so that the beam pattern is optimized for different driving conditions such as vehicle direction and speed. AFS usually operates on *Low Beam* and *High Beam* lighting elements. They may be implemented using dynamic and static systems incorporating Halogen, High Intensity Discharge (HID)/Xenon and Light Emitting

2 **Advanced Front Lighting System**

Diode (LED) sources

See *Reverse Lighting.*

3 **Backup Lamp(s)**

4 **Beam Steering**

5 **Brake Lights**

hicles.

*Lights.*

8 **Cornering Lamps**

light source.

9 **Daytime Running Lamps**

7 **CHMSL**

1 **AFS**

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

- - -

Min. 4 Yellow Front and

- White -

- - -

- White -

- - -

Min. 2 Yellow Side at

Min. 2 Yellow Side at

front - as far forward as possible

front - as far forward as possible

Rear –

symmetrical – as far apart as possible

**ID Name and Description No. of lightsColour Location**

an. Indicate in-use vehicle. "Daytime Running Lamps " may exist as separate outputs too besides Low beam and High beam. Also on some cars ( Nissan or VW ) the fog lamps may be used for Daytime Running

These lamps are located at the corners of the vehicle. Repeaters may also be used on the side, forward of the front doors. Direction Indicators are used in groups (all left lamps or all right lamps) to indicate turning of the vehicle. Additionally, all lamps may be flashed simultaneously to act as *Hazard Warning Lights*. Direction indicators may also be called *Front*, *Left*, *Right* or *Rear* 

Spot lights added to the front of the vehicle to improve forward visibility of ground objects. Should be adjusted so as not to daz-

Modified *Low Beam* lighting that dynamically steers the beam pattern into turns in the road. This increases effective range of visibility. These systems typically use steering angle and vehicle speed to calculate the

Additional front lighting, usually mounted below the High Beam and Dipped Beam sources. These lights are aimed low to improve visibility during fogging conditions and reduce the amount of back scatter to the

Front and Rear side marker lamps indicate

Front and Rear side reflex reflectors indicate

Lamps 10 **Dipped Beam** See *Low Beam*

11 **Direction Indicators**

*Turn Indicators*.

zle on-coming traffic.

beam steer angle.

15 **Front Fog Lights**

See *Daytime Running Lamps.*

driver compared to Low Beam.

vehicle's presence and length

vehicle's presence and length

17 **Front Side Reflex Reflectors**

16 **Front Side Marker Lamps**

14 **Dynamic Cornering Lamps**

12 **Driving Lights**

13 **DRL**

Min. 2 Yellow Front -

4+ Yellow All

4 White Front

- - -

Min. 2 White Front –

- - -

- - -

- - -

Min. 2 Yellow Front and

Min. 1 White On rear –

AUTOSAR CP Release 4.3.1

- facing sideways

symmetrical - as far apart as practicable

symmetrical (If 4 lamp system, inboard or below *Low Beams*)

rear – symmetrical with right indicators

above or at side of

Interfaces of the Body and Comfort Domain

**ID Name and Description No. of lightsColour Location**

18 **Front Turn Signals**

19 **Hazard Warning Lights**

lights.

20 **Headlamps**

22 **High Beam**

21 **HIDs**

*Main Beam.*

Common term for Left and Right *Direction Indicators* at the front of the vehicle. Indicate direction of turn. Front turn signals are usually also used for front hazard warning

Simultaneous and synchronous operation of left and right direction indicators, front and rear, to identify a vehicle as disabled and

Common term covering *Low Beam* and

Forward road illumination used for long distance visibility. Should be turned off when traffic is on-coming to prevent dazzling. Alternatively used as shutter control in order to create low/high beam in some cars ( ex. VW ). Shutter (kind of relay control) is used to separate the low-high beam activities

A light source technology that produces high output illumination suitable for use as Low Beam and High Beam. Usually needs automatic levelling to prevent dazzling of on-

See *Centre High Mounted Stop Lamp.*

See *Centre High Mounted Stop Lamp.*

cate direction of turn (to the left).

Common term for Left *Direction Indicators* at the front, side and rear of the vehicle. Indi-

Illumination of vehicle external license

plates on rear and front (where fitted).

presenting a hazard to other traffic.

See *High Intensity Discharge Lamps.*

having only one bulb output.

coming drivers.

26 **Left Turn Indicators**

27 **License Plate Lamp(s)**

25 **HMSL**

24 **High Mounted Stop Lamp**

23 **High Intensity Discharge Lamps**

Min. 2 White Front -

- - -

Yellow

1 or 2 Red Rear -

Min. 2 Red Rear -

Min. 2 Red Side at rear

Min. 2 Red Side at rear

Min. 2 Yellow Rear -

Min. 2 White or

AUTOSAR CP Release 4.3.1

plate

symmetrical - as far apart as practicable (If 4 lamp system outboard or above *High Beams*)

Front symmetrical - as far apart as practicable

symmetrical - as far apart as practicable

symmetrical - as far apart as practicable

> - as far back as possible

- as far back as possible facing sideways

symmetrical - as far apart as

Interfaces of the Body and Comfort Domain

**ID Name and Description No. of lightsColour Location**

Forward road illumination used when driving at night. Maybe used in traffic with on-

Indicate vehicle presence and width during driving. May be used when the vehicle is parked to make it visible to other road users. Low power consumption is required to prevent battery discharge. Some systems allow left or right parking lamps to be selected independently to indicate only the traffic-

Additional bright Tail Lamps used in foggy conditions to indicate the vehicle presence

These passive reflectors indicate the vehicle

Front and Rear side marker lamps indicate

Front and Rear side reflex reflectors indicate

Common term for Left and Right *Direction Indicators* at the rear of the vehicle. Indicate direction of turn. Rear turn signals are usu-

presence and width to vehicles behind.

28 **Low Beam**

29 **Main Beam**

See *High Beam*.

side of parked vehicle.

37 **Rear Reflex Reflectors**

38 **Rear Side Marker Lamps**

vehicle's presence and length

vehicle's presence and length

39 **Rear Side Reflex Reflectors**

40 **Rear Turn Signals**

and warn following vehicles.

32 **Rear Fog Lights**

30 **Parking Lamps**

coming vehicles.

1 or 2 White Rear

Min. 2 Yellow Front and

2 Yellow Side of ve-

- - -

- - -

- - -

- - -

Min. 2 Red Rear -

- - -

AUTOSAR CP Release 4.3.1

practicable

rear – symmetrical with left indicators

hicle – symmetrical – facing sideways

symmetrical - as far apart as practicable

Interfaces of the Body and Comfort Domain

**ID Name and Description No. of lightsColour Location**

ally also used for rear *Hazard Warning* 

Lighting to improve visibility of obstacles on the ground behind the vehicle when reversing. Also, alerts vehicles approaching from

Common term for Right *Direction Indicators* at the front, side and rear of the vehicle. In-

Additional *Direction Indicators* located on the side of the vehicle in front of the front doors. These flash as part of the left and right *Turn Signal* groups, and when *Hazard Warning Lights* are operated. They allow vehicles approaching a junction to see the direction indicators of a vehicle from the

Indicate vehicle's presence and width to

dicate direction of turn (to the right).

*Lights*.

rear.

side.

45 **Sidelights**

46 **Spot Lights**

49 **Stop Lamps**

50 **Tail Lamps**

51 **Turn Lights**

See *Parking Lights*.

See *Driving Lamps*.

47 **Static Bending Lamps** See *Cornering Lamps*.

48 **Static Cornering Lamps** See *Cornering Lamps*.

See *Brake Lights*.

vehicles behind.

See *Direction Indicators*.

*John Elvidge, Visteon UK Ltd.*

41 **Reverse Lighting**

42 **Right Turn Indicators**

44 **Side Repeaters**

59 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

*Source: SVN1, filename: Terminology Definitions for Body 0.2.doc, Author:* 

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

**4.6.15 List of light sources**

given in the next section (e.g. BrkLiLe).

IndcrReRi (rear\_right), IndcrTrlrLe, IndcrTrlrRi

Headlight: BeamHiLe, BeamHiRi, BeamLoLe, BeamLoRi

Daytime running lights: LiDaytiRunngFrntLe, LiDaytiRunngFrntRi

LicensePlateIllumination: LiVehPlateNr (Vehicle), LiTrlrPlateNr (Trailer)

PuddleLights: PuddleLiFrntLe, PuddleLiFrntRi, PuddleLiReLe, PuddleLiReRi

ReverseLights: LiLeForRvsg, LiRiForRvsg, TrlrLiLeForRvsg, TrlrLiRiForRvsg

trLiActrTrlr):

PrkgLiTrlrRi

SideMkrReLe, SideMkrReRi

Ri

TrlrLe, BrkLiTrlrRi

on respectively below which the light source is turned off.

<span id="page-59-0"></span>LightSource[ext\_light] encapsulates different light sources of a vehicle and provides access to these light sources via an implementation independent interface. Implementations which use physical light sources incapable of emitting dimmed light (e.g. Xenon) may define a percentage value, above which the light source is turned

Additional actuators, which are required to put the light source in its operational state

LightSource[ext\_light] is – for the sake of documentation reduction – a "template component": it is only documented once and its instances are listed in the next paragraph, resulting in many components, where [ext\_light] is replaced by the name

LightSource[ext\_light] has to be replaced by one the following instances (please note that ExtrLiActrFrntLe, ExtrLiActrFrntRi, ExtrLiActrReLe, ExtrLiActrReRi, ExtrLiActrTrlr are basically identical instances of a generic SWC ExtrLiActr. These 5 different SWC's had been created in order to work around limitations of the AI table. Naturally only the appropriate instances of LightSource[ext\_light] might be used with ExtrLiActrFrntLe, ExtrLiActrFrntRi, ExtrLiActrReLe, ExtrLiActrReRi, Ex-

BrakeLights: BrkLiLe (left), LampForStopOfBrkLiCenHiMntd, BrkLiRi (right), BrkLi-

Indicators: IndcrFrntLe (front\_left), IndcrFrntRi, IndcrSideLe, IndcrSideRi, IndcrReLe,

FogLights: FogLiFrntLe, FogLiFrntRi, FogLiReLe, FogLiReRi, FogLiTrlrLe, FogLiTrlr-

ParkingLights: PrkgLiFrntLe, PrkgLiFrntRi, PrkgLiReLe, PrkgLiReRi, PrkgLiTrlrLe,

(e.g. the fold-up motor of a lamp) are also encapsulated by this component.

60 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

SideMarkers: SideMkrFrntLe, SideMkrFrntRi, SideMkrCeLe, SideMkrCeRi,

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

CornerMarkers: CornrMkrFrntLe, CornrMkrFrntRi, CornrMkrCeLe, CornrMkrCeRi,

BatterySaver: separate "Actuator" switched from ExteriorLightManager (use case:

Curb lights are not considered for exterior light as they are strongly correlated with

 variant coding also lifecycle dependant modes (like for activation / deactivation of certain blinking functionalities depending on the life-cycle mode e.g disable arming feedback during transportation; same applies for special interfaces need-

decomposition of sensor and actuator components (e.g. in light-type-dependent

 Adaptive Frontlighting System (AFS) is not standardized (only static cornering lights as part of exterior light standardization is supposed to be sufficient)

ATWS functionality represents an anti-theft warning system which can warn about an unauthorized car access attempt by means of optical and acoustical signals and, in addition, can prevent car's engine from starting. All these decisions are taken based on status of car's openings and based on readings from certain detection means, like

anti-theft alarm: implements the basic function of ATWS, i. e. warning an unauthor-

panic alarm: provides an alarm warning at driver request (by remote control), inde-

ed for factory usage and other than normal operation vehicle modes).

<span id="page-60-0"></span>interior light functionality. They will be included in interior light refinement.

CornrMkrReLe, CornrMkrReRi

Lowbeam, … hardwired directly from switch)

**4.6.16 Known Deficiencies**

personalization parameters and interfaces

Other open Documentation Issues:

diagnostic coding/interface

and light-type-independent)

<span id="page-60-1"></span>**4.7 Antitheft Warning System**

ized intrusion into the car

car interior scanning sensor or car inclination sensor.

<span id="page-60-2"></span>pendent of the anti-theft alarm system status

**4.7.1 Alarm triggers**

ATWS functionality is split into the following **subsystems**:

61 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

The alarm system can be triggered by a number of inputs as doors (driver door could benefit of a special treatment), hood, trunk, rear window, glass break detection, radio, car inclination, car interior scanner, battery backed sounder, ignition, battery voltage level, fuel lid etc. Any of these sensors will trigger an alarm if armed before. Some

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

sensors, like interior movement detector, inclination modification detector, battery backed sounder and so on, can be involved in a more complex communication with

• change of status from disarmed to armed and vice-versa (arming or disarming

• armed status of ATWS (sensors are monitored to detect intrusions) by flashing

<span id="page-61-1"></span>• indication of alarms occurred in the current armed period of time when the us-

- armed by different Central Locking requests sources, auto-arming (ex.rearming if

- requirement dependent and it is different from sensor to sensor, time and trigger

Sensors can be in different states at arming and disarming depending on different

Anti theft system needs supplier dependent implementations for communication with complex sensors (eg. inclination sensor, interior scanner, battery backed sensor,

<span id="page-61-2"></span>- Anti theft system features implementation is subject of international regulations.

Panic alarm allows the user to activate the acoustical and visual warning devices installed on the vehicle independent of the ATWS state (arm, disarm, alarm). It is also

- different sensors activation during armed state leading to visual and acoustical

- disarming by different Central Unlocking request sources or valid ignition key, etc.

Sensors can be temporary excluded by user intervention in disarmed state.

preconditions leading to independent or grouped treatment of them.

etc.) complex drivers with command and status interfaces.

<span id="page-61-3"></span>possible for the vehicle user to switch off the panic alarm.

**4.7.5 ATWS decomposition**

acknowledge) by flashing the lamps and/or chirping the horn;

er disarms the system by flashing the lamps or chirping the horn

**4.7.2 Alarm system status indications**

<span id="page-61-0"></span>the alarm system.

a LED;

Armed

Disarmed

Prearmed

dependent Alarm

warning.

**4.7.3 Alarm States**

remote unlock but no door opened, etc.)

**4.7.4 Panic Alarm**

to the Alarm manager.

62 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

In the subsequent figure (Fig.2) are highlighted ATWS sensors and their connection

In the following figure (Fig.1) is provided the main ATWS SWCs decomposition.

FbPanicAlrmAcoust PanicAlrmAcoustCmd1

AlrmAcoustCmd1

PanicAlrmVisCmd1

AlrmVisCmd1

LedCmd1

ChimerCmd1

ChimerFb

AlrmVis

LedFbVis

AlrmVis

FbAlrmAcoust

FbPanicAlrmAcoust

**Acoustic Device**

**Internal Lights**

**External Lights**

**LEDActuator**

**Chimer device**

**Interdomain**

**Intra-domain Interfaces**

AlrmSt

AlrmSts1 AlrmSt

**Alarm Manager**

FbAlrmAcoust

AlrmVis

LedFbVis

ChimerFb

PanicAlrmSt

FbPanicAlrmVis

PanicAlrmSts1

OperMod PanicAlrmSt

**PanicAlarm**

*AcsKeyls KeyAcsRem LidAcsRemRe KeyMeclOfDrvrDoorLock KeyMeclOfPassDoorLock KeyMeclOfDoorLockReLe KeyMeclOfDoorLockReRi KeyMeclOfLidRe*

EngStrtRem

*DrvrDoorKeyPad PassDoorKeyPad DoorKeyPadReLe DoorKeyPadReRi DoorKeyPadOfLidRe DrvrDoorKeyPadOfLidRe PassDoorKeyPadOfLidRe DoorKeyPadReLeOfLidRe DoorKeyPadReRiOfLidRe KeyPadOfLidRe*

SnsrStOfSnsrIncln

SnsrStOfScanrIntr SnsrStOfSoundrBattBacked

SnsrCtrlForSoundrBattBacked

SnsrCtrlForScanrIntr SnsrCtrlForSnsrIncln

SnsrCtrlFor [SnsrAdprSimpleAlrm]

*LockStOfDrvrDoorLock LockStOfPassDoorLock LockStOfDoorLockReLe LockStOfDoorLockReRi LockStOfLidRe BackliteWinLockSt*

SnsrAlrmSimpleStsOf [SnsrAdprSimpleAlrm]

VehModSts

63 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

BackedIn

SnsrInclnIn

SnsrIntrScanrIn

SnsrIntrScanrOut SnsrInclnOut

SnsrInclnInhb1 SnsrIntrScanrInhb RoofPosn WinHeatrSts FanSt

> **SensorAdapter ComplexAlarm**

SnsrSoundrBattBackedOut

**SensorAdapter SimpleAlarm with SnsrAdprAntithftPas**

RadioSts EngHoodSts

SnsrGlassBreakOut

SnsrIntrScanrIn SnsrIntrScanrOut

KeyAuthn

OperMod

*TankFlapSts* … *BackliteWinSts*

PasePanic PasePanic

SnsrSoundrBattBackedCmd1 SnsrSoundrBatt

**SnsrScanrIntr**

SnsrInclnIn

**SnsrIncln** SnsrInclnOut

LockgCenReq1

LockSts1

DoorSts1

VehMod1

RadioFrqPanicReq1

PasePanicReq1

PanicTog1

SnsrIntrScanrInhbReq1 SnsrInclnInhbReq1

OperModSts1

EngHoodSts1

SnsrGlassBreakSts1

SnsrGlass BreakOut

**SnsrFor GlassBreak**

SnsrSoundrBatt BackedOut AntithftPasSts1

TrlrSts1

TrlrSts TrlrSts

FanSt1

PosnSts1

EngStrtRemReq1

EngStrtRem VehModSts

RadioFrqPanic

**RF**

PanicActvnMan

**ClampControl** OperMod

**PASE**

**Central Locking**

**Interdomain Interfaces**

**KeyPad**

**HMI**

SnsrInclnInhb1 SnsrIntrScanrInhb

EngHoodSts

RoofPosn **Roof control**

**Clima control** WinHeatrSts1

RadioSts RadioSts1

WinHeatrSts

**SnsrSoundr BattBacked**

SnsrSoundrBatt

BackedIn

**Immobilizer**

**External Lights**

FanSt

KeyAuthn

- AUTOSAR CONFIDENTIAL-

CmdForSnsr1

CmdForSnsr1

**AntitheftWarningSystem Fig.1**

CmdForSnsr1

SnsrAlrmSts1

SnsrAlrmSts1 SnsrAlrmSts1

SnsrAlrmSts1

SnsrSt

SnsrCtrl

SnsrStOfSoundr BattBacked SnsrStOfScanrIntr SnsrStOfSnsrIncln

SnsrCtrlFor SoundrBattBacked SnsrCtrlForScanrIntr SnsrCtrlForSnsrIncln

SnsrAntithftPasSt SnsrAlrmSts1 SnsrAntithftPasSt

CmdForSnsr1

CmdForSnsr1

SnsrCtrl SnsrCtrlOfAntithftPas

AlrmSt AlrmSts1

AlrmSts1 AlrmSt AlrmSt

*AcsKeyls KeyAcsRem .... KeyPadOfLidRe LockStOfDrvrDoorLock ... BackliteWinLockSt*

PanicActvnMan

RadioFrqPanic

AUTOSAR CP Release 4.3.1

AlrmSt

SnsrAntithftPasSt

SnsrStOfSnsrIncln SnsrStOfScanrIntr SnsrStOfSoundrBattBacked

SnsrCtrlForScanrIntr SnsrCtrlForSnsrIncln

SnsrCtrlForSoundrBattBacked CmdForSnsr1

**Interdomain**

FanSt

SnsrCtrlOfAntithftPas CmdForSnsr1

SnsrAlrmSts1

SnsrSt SnsrStOf[SnsrAdprSimpleAlrm]

AlrmSts1 CmdForSnsr1

SnsrAlrmSts1

SnsrAlrmSts1 SnsrAlrmSts1

CmdForSnsr1 CmdForSnsr1

AlrmSts1

**Alarm Manager**

SnsrCtrlFor[SnsrAdprSimpleAlrm]

64 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

**Central Locking**

> TankFlapSts … BackliteWinSts

> > OperMod

SnsrGlassBreakOut

**SensorGlassBreak**

EngHoodSts RadioSts

TrlrSts

KeyAuthn

SnsrInclnInhb1 SnsrIntrScanrInhb

**HMI**

**Clima control**

**Immo**

**HMI**

**Roof control**

**ClampControl**

**ExteriorLights**

**SensorScannerInterior**

**SensorInclination**

**SensorSounderBatteryBacked**

WinHeatrSts

SnsrSoundrBattBackedIn SnsrSoundrBattBackedOut

SnsrIntrScanrIn

SnsrIntrScanrOut

SnsrInclnIn SnsrInclnOut

DoorSts1

**SensorMapping SimpleInput**

> SnsrAlrmSimpleStsOf [SnsrAdprSimpleAlrm]

OperMod OperModSts1

SnsrSoundrBattBackedCmd1 SnsrSoundrBattBackedSts1

SnsrInclnCmd1 SnsrInclnSts1

SnsrInclnInhbReq1 SnsrIntrScanrInhbReq1

RoofPosn RoofPosn

SnsrIntrScanrCmd1 SnsrIntrScanrSts1

TrlrSts

SnsrGlassBreakOut

EngHoodSts RadioSts

LidReSts BackliteWinSts

TankFlapSts DoorStsOfDrvrDoorLock DoorStsOfPassDoorLock DoorStsOfDoorLockReLe DoorStsOfDoorLockReRi

EngHoodSts1

SnsrGlassBreakSts1

TrlrSts1

AntithftPasSts1

PosnSts1 WinHeatrSts1

RadioSts1

- AUTOSAR CONFIDENTIAL-

**AntitheftWarningSystem Fig.2**

**SensorAdapter ComplexAlarm**

FanSt1 FanSt

AlrmSt

BattBacked SnsrStOfScanrIntr SnsrStOfSnsrIncln

SnsrCtrlFor SoundrBattBacked SnsrCtrlForScanrIntr SnsrCtrlForSnsrIncln

SnsrStOfSoundr SnsrAlrmSts1

SnsrCtrl

AlrmSt

SnsrAntithftPasSt

**SensorAdapter AntitheftPassive**

KeyAuthn

SnsrSoundr BattBackedIn SnsrSoundr BattBackedOut

SnsrInclnInhb1 SnsrIntrScanrInhb

WinHeatrSts

SnsrInclnIn

SnsrInclnOut

SnsrIntrScanrIn

SnsrIntrScanrOut

(LHFD, RHFD, LHRD, RHRD, Trunk, Backwindow, TankFlap, Hood, Trailor, Radio, GBS)

AlrmSt SnsrCtrl

**SensorAdapter SimpleAlarm**

SnsrAlrmSimpleSts

SnsrAlrmSimpleSts1

AUTOSAR CP Release 4.3.1

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

The Alarm manager has to communicate with an important number of sensors through Sensor Adapter components. These adapter components can be simple one where the sensor itself is a switch type sensor. The complex adapter component deals with sensors where the sensor itself can be controlled using a certain commu-

The ATWS can be split on multiple ECUs taking into account the timing constraints of

Simple sensor adapters can be instantiated according to the number of sensors of

Horn functionality represents the feature to produce a sound, for warning other cars,

nication line. In this case implementation of a Complex Driver is required. Sensors can be excluded or inhibited by the alarm manager or the user.

<span id="page-64-0"></span>this type using the generic interfaces defined instantiating also the ports.

- Central Door Locking, for information about locking / unlocking status

pedestrians, or for giving information about the car status.

Only one SWC Manager composes the horn decomposition.

The different inputs of the decomposition are the following:

- An indication of a possible defect of the horn, to the HMI

- ATWS, as acoustical signals for preventing theft

- Remote Key, to use the horn for finding the car.

OEMs.

**4.8 Horn**

- HMI, with a switch

- TerminalClampControl

- Status of Horn actuator

- The horn command to the actuator.

- Exterior lights

- InterDomain

The outputs are:

HornDispDfct HornDispDfct

AUTOSAR CP Release 4.3.1

HornActvn HornCmd1

HornSts HornSts

HornSts1

HornActvn

**HornActr**

**HMI**

**Immo**

*actuator SW-C*

Interfaces of the Body and Comfort Domain

DispDfct1

AlrmAcoustCmd1 ImobAlrmReq ImobAlrmReq

**HornCtrlMgr**

HornReqFromHmi

FbPanicAlrmAcoust

LockgFb

OperMod

EgyMngt

**Horn Fig1**

This chapter describes a basic architecture and gives an overview of the Defrost

and controls the behavior of the defrost control surfaces of a car.

**4.9.2 Sensors and actuators overview**

Stimulus to DC Manager arrives from the following sources:

The DefrostControl software component group controls the defrost control functionality of a car. DefrostControl receives driver wishes, senses the environment

<span id="page-65-3"></span>It decomposes Defrost Control functionality into the Defrost Control Manager component, Sensors components (that collect all the possible inputs to stimulate the functionality) and Actuators components (which perform DC Manager processed actions).

FbAlrmAcoust

**4.8.1 Horn decomposition**

IndcrDisp1 IndcrDisp IndcrDisp

CarFindr CarFindrReq1 CarFindr

<span id="page-65-0"></span>**HMI**

**Theft Anti System**

**Exterior Lights**

**Inter- Domain Interfaces**

**Remote Key**

**Terminal Control Clamp**

**Central Door Locking**

EgyMngtSts1

OperModSts1

LockgFbReq1

PanicAlrmAcoustCmd1

EgyMngt

<span id="page-65-2"></span><span id="page-65-1"></span>**4.9 Defrost Control**

Control (DC) functionality.

vices)

sation)

- TerminalClampControl

**4.9.1 Introduction**

OperMod

LockgFb

HornReqFromHmi HornReq1

FbPanicAlrmAcoust

AlrmAcoustCmd1 FbAlrmAcoust

66 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

- HMI (which may consist of switches, touch screens or other input / output de-

- HVAC (because defrosting action might also be initiated by the CabinClimati-

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

- Other Inter-domain interfaces (related to EnergyManagement conditions and

- [Target]DefrostActuators: they perform the real activation of defrosting action

To clarify some sensors and actuators presence, in particular the usage of a dedicated DefrostTelltaleActuator, it is useful to make some additional consideration, high-

Regarding input from **HVAC**, please note that only the relevant interfaces regarding defrost functionality (including visual feedback for cabin climatization ) are considered. Climate control functionality not directly related to defrosting, and particularly

Because defrost functionality may often be implemented closely coupled to cabin climate control, also the **HMI** may be combined. In these cases, the cabin climate con-

If a "Maximum" function is selected, the defrost telltales may be illuminated even if the system actually performs screen clearing only with blowers and without use of

From Actuators side, there are two main types considered here:

- DefrostTelltaleActuator: it performs only a visual indication.

fan control, will be part of the decomposition of cabin climatization .

trol may have some form of override on **defrost telltales**.

plicit independent mirror defrost control.

BatteryVoltage level)

lighted here in the following.

defrost heaters.

ed.

67 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

**DefrostControl Fig 1**

Fan Temp

Another example is for **mirror defrost**. Exterior mirror defrosting may be automatically selected whenever rear screen defrost is selected but the interfaces allow for ex-

guished at the end of a defined period or the function may be continuous once initiat-

In general the **telltale** is always controlled via DC Manager, but initial request causing its activation may arrive from the HMI (that is through a user request of defrosting activation) or from HVAC. In either case, the telltale may report the actual status of the function or it may indicate the "selected" status, keeping the telltale illuminated

Additionally, defrost functions may be timed and the telltale automatically extin-

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

even if defrosting is suspended for power management reasons (e.g. **Start & Stop**

In fact, there are in the recent car configurations, use-cases where the telltale indication on cluster regarding defrost status, is different than the real defroster actuator status. For example, during car stops at traffic lights when car engine might be automatically stopped (and started at acceleration) the telltale indication regarding defrost activation must be kept on even if the defrost actuator is stopped for that period in

For this specific purpose is present among the Inter-domain Interfaces the **EnergyManagement** input, which takes into account also the **AlternatorStatus** to know if

this reason explains the necessity of **Voltage** signal in Defrost functionality.

The same result applies, as described above, for short voltage drops or peaks, where the telltale must stay on if defrost was activated but without defrost actuator on and

Considering both use cases above, has been introduced among the actuators, a **De-**

Other Actuator SW-Cs provide the real activation of defrosting action and are related

For all this Actuators, Voltage input signal is provided, because, in case of short voltage drops or peaks, actuators may be switched off independently from the decision

In this section is provided the hierarchical decomposition of the Defrost Control func-

tionality divided in Defrost Control Manager, sensor and actuator components. Components related to DefrostControl are bundled in several blocks.

functionality action).

order to avoid driver confusion.

the alternator is recharging the battery or not.

**frost Telltale Actuator** instantiable SW-C.

<span id="page-67-0"></span>of DC Manager, for reducing or saving loads.

**4.9.3 Defrost Control Decomposition**

to Front, Rear and Mirror Defroster.

Arrows indicate data flows.

TelltlDefrstCmd1

LvlDefrstCmd1

TelltlDefrstActvn

ActvnOf[ActrDefrst] StsOf[ActrDefrst]

TelltlDefrstSts

69 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

LvlDefrstSts1

EgyMngt

BattU

OutdT

MirrDefrstReqFromHmi

DefrstReqFrntFromHmi

HvacDefrstReqFrnt

TelltlDefrstReqFrnt

HvacDefrstStsFrnt

**DefrstCtrlMgr**

HvacDefrstReqRe

TelltlDefrstReqRe

LvlDefrstSts1

DefrstReqReFromHmi DefrstReq1

**Inter- Domain**

OperModSts1

AmbAirT1

OperMod OperMod

HvacDefrstStsRe HvacDefrstStsRe

OutdT

EgyMngt

BattU

LvlDefrstReq1

DefrstReq1

LvlDefrstReq1

DefrstReq1

DefrstReq1

DefrstReq1

EgyMngtSts1

BattU1

**HVAC**

**HMI**

DefrstReqFrntFromHmi

DefrstReqReFromHmi

MirrDefrstReqFromHmi

HvacDefrstReqFrnt

TelltlDefrstReqFrnt

HvacDefrstStsFrnt

HvacDefrstReqRe

TelltlDefrstReqRe

- AUTOSAR CONFIDENTIAL-

DefrostControl Fig 2

AUTOSAR CP Release 4.3.1

*Non-atomic SWC*

**ActrTelltlDefrst** TelltlDefrstSts

**ActrDefrst**

Actvn Sts

LvlDefrstSts1

BattU

TelltlDefrstActvn

BattU

DefrstSts1

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

<span id="page-69-0"></span>**4.10Terminal Clamp Control**

The terminal clamp control software component group controls the mode change of electric power supply and driving motion power based on direct driver's operation and/or remote operation which is made by driver or driver's equipments. Power management system and powertrain system shall control operation mode

Components related to Terminal Clamp control are bundled in several blocks:

compliant with the request generated by terminal clamp control function.

PwrSplySts1

PtFlgEngRun PtFlgEngRun1 PtFlgEngRun

**OperModMgr**

PtFlgEngRun

PwrSply

OperMod

OperModSts1

OperMod

PwrSply

TerminalClmpMod TerminalClmpModReq1

PwrSply

71 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

TrsmNrGearAct

TerminalPosnSts1

TerminalPosnSt TerminalPosnSt

SwtStrt SwtStrt SwtStrtSts1

LocnOfPaseKeyls LocnOfPaseKeyls

TrsmPosn1

EngStrtRemReq1

EngStrtRem EngStrtRem

TrsmNrGearAct1

CluPedlRat CluPedlRat CluPedlRat1

BrkPedlPsd1 BrkPedlPsd BrkPedlPsd

KeyInsertSts1

KeyInsertSt KeyInsertSt

**PASE**

**Remote Engine Starter**

**Interdmain** 

TrsmNrGearAct

**SwtPush**

**CylOfKeyMecl**

- AUTOSAR CONFIDENTIAL-

**TerminalClampControl Fig1**

**TerminalClmpCtrlMgr**

AUTOSAR CP Release 4.3.1

TerminalClmpMod

TerminalClmpMod

**PowerManager**

**Powertrain**

**Immobilizer**

**Interdomain**

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

**4.10.1 Explanation of SW-Cs**

Terminal Clamp Manager arbitrates and controls the change requests of power supply and driving motion power from driver and/or some systems, and generates power supply request which is independent of real request devices such as mechanical key

It provides the key position in mechanical cylinder which driver changed to, the Terminal Clamp Manager collects this driver's request to change power supply and driv-

It detects driver's request to change the operation mode such as "Start" or "Stop",

Power Manager supplies optimally power to whole vehicle systems based on diverse reqesests from other systems related to energy managements in case not only normal driving but also shipping, exhibition display, further more low energy and so on. The TerminalClmpModReq1 is the final target mode of power supply and driving motion power generated by Terminal Clamp Manager from view of driver's requests including remote engine starter. Power Manager and powertrain shall control power

The PwrSplySts1 is defined as current power supply mode in Power Manager. It's used by Terminal Clamp Manager to observe the current status of power supply

The PtFlgEngRun1 is status whether engine is running or not. It is used by Terminal Clamp Manager to observe the current status of driving motion power mode.

Power Manager and Powertrain shall be informed each mode status of operation in PwrSplySts1 and PtFlgEngRun1 to Terminal Clamp Manager as feedback

It provides a car operation mode related to power supply and traction drive. It could

In the following picture are detailed all the possible levels of vehicle operation states

It provides also the position of driver with remote if he/she is in a car or not.

supply mode and driving motion power mode by taking into account it.

and provides the driver's request to Terminal Clamp Manager.

It provides request on Engine start/stop by owner.

**Interdomain Power Manager, Powertrain**

<span id="page-71-0"></span>**Terminal Clamp Manager:**

**Mechanical Key Cylinder**

**Remote Engine Starter**

or Push Start.

ing motion power.

**SwitchPush**

**PASE**

mode.

data.

**Operation Mode Manager**

be seen as abstracted car operation mode.

("OperModeSts1") and the possible transition:

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

73 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

Ralay Starter Motor

M

Starter

TerminalClampControl Fig.2 : **OperModeSts1** levels and transition

This is an example in case of mechanical cylinder with Accessory position. In this use

case, TerminalClmpModReq1 states changes as transition of keypositions. To change from "IgnitionOn" to "Start", gear position and clutch pedal (in case manual

Accessory Relay

Ignition Relay1

Ignition Relay2

Engine ECM

**4.10.2 Use case descriptions**

transmission) shall be taken care.

Terminal Clamp Control

Mechanical Switch

Gear position P/N

**4.10.2.1 Mechanical Cylinder with Accessory**

Power Management

> Starting Control

<span id="page-72-0"></span>To understand more detail, 4 types of use cases are shown below.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

**TerminalClampControl Fig.3**

KeyPosition: Accessory -> Ignition On

KeyPosition: IgnitionOn -> Start && Gear position == Parking or Neutral &&

**TerminalClampControl Fig.4**

This is an example in case of mechanical cylinder without Accessory position. In this use case, TerminalClmpModReq1 changes to "Accesory" when a key is inserted, and after a key removed, state changes to "Off" Others are same as in case of Me-

> KeyPosition: Off -> Ignition On

KeyPosition: IgnitionOn -> Start && Gear position == Parking or Neutral && Clutch == ON ( in case of MT)

Accessory

KeyInsert

KeyPosition: Off -> Accessory

Accessory

Off

IgnitionOn

KeyPosition: IgnitionOn -> Accessory KeyPosition: Accessory -> Off

chanical Cylinder with Accessory.

KeyPosition: IgnitionOn->Off

Remove

Off

IgnitionOn

KeyPosition: Start -> IgnitionOn

Start

Start

Clutch <sup>=</sup> =ON ( in case of MT) KeyPosition: Start -> IgnitionOn

**4.10.2.2 Mechanical Cylinder without Accessory**

74 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

**TerminalClampControl Fig.5**

AUTOSAR CP Release 4.3.1

Accessory

(Pushing &&TransmitterPosition==inside) && (Gear Position == Parking or Neutral )&& (Brake == On )&& (PtFlgEngRun1 == false)

Interfaces of the Body and Comfort Domain

Ignition Relay2

Engine ECM

This is an example in case of Push Start System. In this use case every transitions of TerminalClmpModReq1 are done by event caused by pushing start/stop. Transmitter Position that means driver has the transmitter shall be taken care because of antitheft issues. Only transmitter position is in vehicle, TerminalClmpModReq1

To change from "Off" or "Accessory" to "IgnitionOn", it is required to confirm if Gear-Position is Parking or Neutral and braking pedal switch is ON It changes to Start directly as soon as safety confirmed.In case of others, it changes to "Accessory".

Accessory Relay

**TerminalClampControl Fig.6**

Ralay Starter Motor

M

Starter

Off

Pushing &&TransmitterPosition==inside && Gear Position == Parking or Neutral && PtFlgEngRun1 == true

Pushing && TransmitterPosition != inside

Power Management

> Starting Control

IgnitionOn

(Pushing &&TransmitterPosition==inside) && (Gear Position == Parking or Neutral )&& (Brake == On )&& (PtFlgEngRun1 == false)

(PtFlgEngRun1 == false) PtFlgEngRun1 == true

Pushing && Brake == OFF || Gear Position != (Parking or Neutral)&& PtFlgEngRun1 == false

Start

**4.10.2.3 Push Start System**

PushSwitch

> Gear position P/N

> BrakeSwitch

states changes from"Off" to other states.

Terminal Clamp Control

75 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

(Pushing &&TransmitterPosition==inside) && (Gear Position == Parking or Neutral )&& (Brake == On )&&

**TerminalClampControl Fig.7**

Pushing && Brake == OFF || Gear Position != (Parking or Neutral)&& PtFlgEngRun1 == false

Pushing &&TransmitterPosition==inside && Brake == OFF || Gear Position !== (Parking or Neutral) && PtFlgEngRun1 == false

Ignition Relay1

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

TCC

**4.10.2.4 Remote Engine Start System**

Start/Stop

EngStrtRemReq1==Start && Gear Position == (Parking or Neutral) && Brake == Off PtFlgEngRun1 == false

<span id="page-75-0"></span>**4.11 Immobilizer**

Start

Stop

start engine from remote place using wireless communication.

This is an example in case of Remote Engine Start System. This system enables to

**TerminalClampControl Fig.8**

Remote Engine Start System has to take care of security and antitheft issue before start engine and during engine running. In case everything is satisfied with security and antitheft issue, Remote Engine Start System requests Terminal Clamp Control to change state to Start. After starting engine system, it changes to "Off" in case Remote Engine Start System request to change to "Off", or timeout defined by system is

fired, or safety situation is changed by such as driver's operation unexpected.

Off

IgnitionOn

Start

PtFlgEngRun1 == true

EngStrtRemReq1==Stop || Timeout || Gear Position != (Parking or Neutral) || Brake == On

Start/Stop

Remote Engine Start

76 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

Immobilizer represents an anti-theft system, which can prevent the vehicle's engine from starting. Immobilizer receives the driver's intentions, senses the environment

and controls the behavior of immobilizer sources in the vehicle.

**TerminalClampControl Fig.9**

AUTOSAR CP Release 4.3.1

**Engine Control Module**

**HMI / Autoradio**

**Anti-Theft Warning System**

**Horn AlrmAcoustCmd1**

**Steering-column LockStOfSteerCol1**

**LockStOfSteerCol**

**AntithftPasSts1**

**KeyAuthn KeyAuthn**

**EngId EngId**

**Authn1**

**EngIdReq EngIdReq**

**Authn1**

**LockStOfSteerCol LockStsOfSteerCol**

**ImobAlrmReq ImobAlrmReq**

**ImobSts1**

**ImobSts ImobSts**

Interfaces of the Body and Comfort Domain

In case of any attempt for unauthorized engine start, immobilizer requests for visual

All these decisions are taken based on the status of user provided key authorization.

- Immobilizer with Fob (with transponder),for getting key code and Fob status - Immobilizer with ECM (Engine Control Module), for key learning and verifica-

**ImobMgr**

Following input interfaces of the Immobilizer decomposition exists:

Following outputs interfaces of the Immobilizer decomposition exists:

- Terminal Clamp Control, with operation mode status

- Central locking, with status of central locking request

- ATWS, to provide key authentication status operation

Following interfaces of the Immobilizer decomposition exists:

**Authn1**

**FobIdReq FobIdReq**

**FobId FobId**

**Authn1**

**BattU1**

**BattU BattU**

**ImobnWirels ImobnWirels VehSpdLgt VehSpdLgt**

**LockgCen LockgCen**

**ImobnWirelsReq1 VehSpdLgt1**

**LockgCenSts1**

**TerminalClmpModReq1**

**TerminalClmpMod TerminalClmpMod**

**RkeKeyVld RkeKeyVld**

**PaseKeylsInvld PaseKeylsInvld**

- Steering Column, with lock state information

and acoustical alarms to be generated.

- PaSE, with key status - RKE, with key status

- Inter-domain Interfaces

Immobilizer Decomposition

**Fob**

**Central Locking Master**

> **Inter-Domain Interfaces**

**Terminal Clamp Manager**

tion operation

- Horn, for acoustic alarm operation

- HMI, for Immobilizer status display

**PASE PaseKeylsInvldSts1**

**RKE RkeKeyVld1 \***

*Note: \* - This interface is not fully defined for R4.0 Rev3*

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

**Immobilizer Fig 1**

The core functionality of Immobilizer is implemented within the Immobilizer Manager. It incorporates the basic functionalities like key learning, learnt key verification, Im-

In normal mode operation, Immobilizer Manager shall verify the key fob depending on

The data shared between Fob, Immobilizer and ECM shall be encrypted to ensure

ATWS shall use the interface *"AntithftPasSts1"* to generate a visual alarm with Exte-

The interface *"AlrmAcoustCmd1"* shall be used to generate an acoustic alarm com-

1. The ports/interfaces between Fob, Immobilizer Manager and ECM use an array type data structure to provide flexibility and ensure signal security (e.g. key

2. Exchange of encrypted data between Fob, Immobilizer and ECM is possible using the array structure. E.g. Possibility of vehicle theft by replacement of

3. Decomposition of Fob (key with transponder) is not part of this immobilizer de-

4. Timing constraints for the Immobilizer system are implementation specific, like

Timeout implementation for command/Request and the Status.

6. Detailed synchronization of Immobilizer SW-C specification with Remote Keyless Entry, Passive Access System SW-C specification is to be completed.

 End of Immobilizer response and start of ECM new request. 5. Transponder type used has no impact on Immobilizer decomposition architec-

End of Immobilizer request and start of Fob response.

ATWS, to process user provided key authentication and exterior light for

the status of dependent modules and Immobilizer's environment.

Horn, to arm/diarm the acoustic alarm indication.

mobilizer diagnostics etc…

security operations.

rior Light (AlmVisCmd1) module.

The Immobilizer status will be provided to

warning indications.

HMI, to display Immobilizer status.

<span id="page-77-0"></span>mand with Horn Control, if the vehicle has no ATWS.

immobilizer, Fob and ECM shall be reduced.

Inter bit / byte timing for commands.

**4.11.1 Constraints/Limitations**

learning, key verification).

composition.

ture.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

<span id="page-78-1"></span><span id="page-78-0"></span>**4.12Seat Climatization** 

**4.12.1 Introduction**

ture of the seats inside the car.

Arrows indicate data flows.

status/fault of driver.

79 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

The Seat Climatization functionality provides the possibility of regulating the tempera-

In this section is provided the hierarchical decomposition of the Seat Climatization

In the decomposition are present also feedback signals from actuator indicating the

This decomposition is taking car only of the seat climatization of main four seats in a

<span id="page-78-2"></span>Regulations for both heating and cooling of the seats are included.

functionality divided into Manager SW-C, Sensor and Actuator SW-Cs.

**4.12.2 Seat Climatization Decomposition**

car (driver, front passenger, left and right rear passengers).

**SeatAdpr**

CoolgCmdTo ActrOfSeatCoolg

SeatT

SeatTCmd HeatgCmdTo ActrOfSeatHeatg

BattU

HeatSeatFlt

CoolSeatFlt

FltOfSeatClima CoolFltOf[SeatForClima]

80 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

**HMI**

> **Inter- Domain Interfaces**

**Terminal**

OperMod

PresStOfOccptAtRowSecRi PresStOfOccptAtRowSecLe

PresStOfPass

BattU

HmiBtn1 DrvrBtnForSeatClima

HmiBtn1 HmiBtn1 HmiBtn1

PassBtnForSeatClima BtnReLeForSeatClima BtnReRiForSeatClima

DrvrStgDispForSeatClima PassStgDispForSeatClima StgDispReLeForSeatClima StgDispReRiForSeatClima

**Control Clamp**

**OPSafety**

EgyMngtSts1 EgyMngt

OperModSts1

PresStOfOccpt1 PresStOfOccpt1 PresStOfOccpt1

PresStOfDrvr PresStOfOccpt1

BattU1

StgDisp1

DrvrBtnForSeatClima PassBtnForSeatClima BtnReLeForSeatClima BtnReRiForSeatClima

> StgDisp1 StgDisp1 StgDisp1

**SeatBtnMgr**

DrvrStgForSeatClima StgReq1

StgReq1 StgReq1 StgReq1

PassStgForSeatClima StgReLeForSeatClima StgReRiForSeatClima

- AUTOSAR CONFIDENTIAL-

SeatClimatization Fig 1

**SeatClimaMgr**

HeatFltOf[SeatForClima]

SeatTCmdOf [SeatForClima] SeatTCmd1

EgyMngt

OperMod

PresStOfPass PresStOfDrvr

DrvrStgForSeatClima PassStgForSeatClima StgReLeForSeatClima StgReRiForSeatClima

DrvrStgDispForSeatClima PassStgDispForSeatClima StgDispReLeForSeatClima StgDispReRiForSeatClima

PresStOfOccptAtRowSecRi PresStOfOccptAtRowSecLe AUTOSAR CP Release 4.3.1

**ActrOf Heatg** FltOfSeatClima

> **ActrOf Coolg**

SeatClimaCmd

SeatT **SnsrOfT**

SeatClimaCmd

FltStsOfSeatClima1

FltStsOfSeatClima1

SeatClimaCmd1

**SeatForClima**

SeatClimaCmd1

SeatTVal1

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

Converts the switch status (on/off) into requests (stage 1,2,…). Heat-

 Generates the required temperature to the adapter ([OFF, Adapter-TemperatureLevel1, AdapterTemperatureLevel2,…]) , depending on the user request, the occupation of the seat, and the car state (energy

Provides a status of the Seat Climatization to the HMI display.

Cooling (e.g. fan) or heating (e.g. mat) element.

The Passive entry functionality represents a locking system which can help

CentralLockingMaster to lock or unlock the car based on Remote Card Id

the user to enter his car without using his key physically. It requests

Reports any fault detected (short circuit, open load,…).

Each actuator can control several physical elements (for seat,

Controls the Seat Climatization and is furtherly decomposed into

 Controls the cooling/heating element(s) in order to reach the requested temperature, measured from one or several sensors in the seat.

Receives the requests from the user (ReqStage).

management and operation mode).

Adapter SWCs and Actuator SWCs.

backrest,…).

**DESCRIPTION**

• **SeatButtonManager**

• **SeatForClimatization**

<span id="page-80-1"></span><span id="page-80-0"></span>**4.13PASE (PASsive Entry)**

**4.13.1 Introduction**

<span id="page-80-2"></span>information and Doors sensors information.

**4.13.2 PASE Decomposition**

• **Adapter**

• **Actuator**

ing or cooling

• **SeatClimatizationManager**

81 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort - AUTOSAR CONFIDENTIAL-

Here in the following is provided the SWCs decomposition for PASE functionality.

**PaseMgr**

PaseAcsRemKeylsRxn

TrsmIdFromRxn

DispPaseDfct

LockgFb

DoorHndl

82 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

TrsmPosnForPase TrsmPosnForPase TrsmPosn1

LockgCenReq1

TrsmAuthent1

TrsmAuthent1

TrsmId1

FromPaseMgr TrsmAuthentFromPaseMgr

TrsmAuthentFromRxn TrsmAuthentFromRxn

**Inter- Domain Interfaces**

**Intra- Domain Interfaces**

**DoorSnsr**

**Central Door Locking**

PaseAcsRemKeyls

TrsmAuthent

ForTrsm

**PaseTrsmKeyls**

LockgFbReq1

LockgCenReq1

TrsmId1

TrsmId TrsmId

TrsmRxnOfPasePanicReq1 TrsmRxnOfPasePanic TrsmRxnOfPasePanic

TrsmAuthent1 TrsmAuthent

**PaseKeylsRxn**

LockgCenReq1

AcsKeyls AcsKeyls

PaseAcsRemKeylsRxn

PaseAcsRemKeyls

ForTrsm

TrsmIdFromRxn

TrsmAuthent

PasePanic

**PaseActvn**

DrvgSide DrvgSide1 DrvgSide

IdCfmdSts1 PaseIdCfmd PaseIdCfmd

VehMod

DoorHndlSenSts1 DoorHndlSen

PaseActvnSts1 PaseActvn VehModSts1 PaseActvn

LockgFb

 DoorHndl DoorHndlSts1 DoorHndlSen

VehMod

- AUTOSAR CONFIDENTIAL-

PassiveEntry Fig1

AUTOSAR CP Release 4.3.1

DispPaseDfct1

DispPaseDfct

PasePanic

TrsmPosn1 LocnOfPaseKeyls LocnOfPaseKeyls

PaseKeylsInvldSts1 PaseKeylsInvld PaseKeylsInvld

TrsmPosnFromPaseMgr TrsmPosnFromPaseMgr

TrsmPosn1

PasePanicReq1

**TerminalClmpMgr**

**System AntiTheft**

**Adjustment**

**Seat**

**HMI**

**IMMOBILIZER**

nent receiver

PaseMgr (PassiveEntry siveEntry-Manager)

PaseMgr (PassiveEntry siveEntry-Manager)

PaseMgr (PassiveEntry siveEntry-Manager)

PaseActvn (Pas-

siveEntryActivation)

Inter-Domain-Interfaces

PaseMgr (PassiveEntry siveEntry-Manager)

83 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

Port emitter Interface Port receiver SW compo-

LockgFb (LockingFeed-

DoorHndl (DoorHandle)

DoorHndlSen (DoorHandle-Sensing)

VehModSts (VehicleModeStatus)

PaseActvn (PaseActiva-

AcsKeyls (AccessKeyless)

tion)

back)

LockgFbReq1 (LockingFeedbackRequest)

DoorHndlSts1 (DoorHandleSta-

DoorHndlSenSts1 (DoorHandle-SensingStatus)

VehMod1 (Vehi-

PaseActvnSts1 (PaseActivation-

LockgCenReq1 (LockingCentralRequest)

cleMode)

Status)

tus)

SW component

LockgFb (LockingFeedback)

DoorHndl (DoorHandle)

DoorHndlSen (DoorHandle-Sensing)

VehModSts (VehicleModeStatus)

PaseActvn (PaseActivation)

AcsKeyls (AccessKeyless)

Central-Door-

emitter

Locking

DoorSnsr (Door sensor)

DoorSnsr (Door sensor)

Inter-Domain-Interfaces

PassiveEntryAc-

PaseMgr (PassiveEntryManag-

tivation

er)

- AUTOSAR CONFIDENTIAL-

AUTOSAR CP Release 4.3.1

Information needed to know for

1/ needed to know if the order sent by PASE has been taken

2/ needed to know if another order of locking or unlocking has been sent (e.g. synchronization of PASE with mechanical key)

In case of a pull detector implemented on the door handle

In case of a touched sensor implemented on the door handle

This information is needed to know if the vehicle is in factory mode, show room mode, cus-

Activate or deactivate considering vehicle mode information

Needed to know if a command of locking or unlocking is coming from the Keyless and if it shall be taken into account by PASE

Comments/justification

the following reasons:

into account

tomer mode

nent receiver

PaseMgr (PassiveEntry siveEntry-Manager)

PaseKeylsRxn (Pas-

n)

siveEntryKeylessReceiptio

Inter-Domain-Interfaces

siveEntryKeylessReceiptio

PaseKeylsRxn (Pas-

n)

84 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

Port emitter Interface Port receiver SW compo-

TrsmPosnForPase (TransmissionPosition-ForPassiveEntry)

TrsmId (TransmissionIdentifier)

play-

eyless

sForTrsm (PaseAccessRemoteKeyless-ForTransmis-

Pa-

sion)

DispPaseDfct (DefectDisplay

PassiveEntry)

LocnOfPaseKeyls (LocationOfPaseK-

seAcsRemKeyl

TrsmPosn1

sition)

(TransmissionPo-

TrsmId1 (TransmissionIdentifier)

DispPaseDfct1

PassiveEntryDe-

LocnOfPaseK-

(LocationOfPaseKeylessStatus)

LockgCenReq1 (CentralLockingRequest)

(Display-

eylsSts1

fect)

SW component

PaseKeylsRxn

TrsmPosnForPase (TransmissionPosition-ForPassiveEntry)

TrsmId (TransmissionIdentifi-

DispPaseDfct (DefectDisplay-PassiveEntry)

LocnOfPaseKeyls (Location-OfPaseKeyless)

seAcsRemKeyls

(PaseAccessRe-

er)

Pa-

ForTrsm

cessRemoteKeyless-ForTransmis-

sion)

siveEntryKeylessReceiption)

PaseTrsmKeyls

siveEntryTransmissionKeyless)

PaseMgr (PassiveEntryManag-

PaseMgr (PassiveEntryManag-

PaseTrsmKeyls

siveEntryTransmissionKeyless)

emitter

(Pas-

(Pas-

er)

er)

(Pas-

- AUTOSAR CONFIDENTIAL-

AUTOSAR CP Release 4.3.1

Needed to know the position of

Needed to know the ID of all

Needed to know if the Keyless is

Request of locking or unlocking from the transmitter of PASE

inside or outside the car

Comments/justification

all transmitters such as - Near or far from the car - rear or front of the car - right or left side of the car - Inside or Outside the car

transmitters

HMI Display of PASE defects

nent receiver

siveEntryKeylessReceiptio

PaseMgr (PassiveEntry siveEntry-Manager)

PaseMgr (PassiveEntry siveEntry-Manager)

PaseMgr (PassiveEntry siveEntry-Manager)

PaseKeylsRxn (Pas-

n)

85 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

Port emitter Interface Port receiver SW compo-

TrsmAuthent (TransmissionAuthenti-

seAcsRemKeyl sRxn (AccessRemote-PaseKeylessReception)

TrsmIdFrom-Rxn (TransmissionIdenitifierFromReception)

TrsmAu-

ception)

thentFromRxn (TransmissionAuthenticationFromRe-

cation)

Pa-

TrsmAuthent1 (TransmissionAuthentication)

LockgCenReq1 (CentralLockingRequest)

TrsmId1 (TransmissionIdenitifier)

TrsmAuthent1 (TransmissionAuthentication)

SW component

PaseTrsmKeyls

TrsmAuthent (Transmission-Authentication)

seAcsRemKeyls

cessRemotePa-

lessReception)

(TransmissionIdenitifierFromRecep-

TrsmIdFromRxn

Pa-

Rxn (Ac-

seKey-

tion)

TrsmAu-

thentFromRxn (Transmission-Authentication-FromReception)

siveEntryTransmissionKeyless)

PaseKeylsRxn

siveEntryKeylessReceiption)

PaseKeylsRxn

siveEntryKeylessReceiption)

PaseKeylsRxn

siveEntryKeylessReceiption)

emitter

(Pas-

(Pas-

(Pas-

(Pas-

- AUTOSAR CONFIDENTIAL-

AUTOSAR CP Release 4.3.1

Comments/justification

(Password sent)

of PASE

PASE

ager:

Authentification process between transitter and receiver (device inside the car): Request from the transmission device

Request of locking or unlocking from the transmitter to receiver

The ID of the Pase keyless device is provided to the receiver and from the receiver to the

Authentification process between receiver and PASE man-

The request originally from the transmission device is sent by

the receiption device to PaseMgr (Password sent)

nent receiver

siveEntryKeylessReceiptio

Inter-Domain-Interfaces

Inter-Domain-Interfaces

Inter-Domain-Interfaces

PaseKeylsRxn (Pas-

n)

86 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

Port emitter Interface Port receiver SW compo-

TrsmAu-

ager)

thentFromPas eMgr (TransmissionAuthentication-FromPaseMan

PaseIdCfmd (PaseIdentifierComfirmed)

eylsInvld (Pa-

PasePanic (PasePanic)

PaseK-

seKeylessInvalid)

TrsmAuthent1 (TransmissionAuthentication)

IdCfmdSts1 (IdentifierComfirmed-

Status)

PaseK-

quest)

eylsInvldSts1 (PaseKey-

lessInvalidStatus)

PasePanicReq1 (PasePanicRe-

SW component

PaseMgr (PassiveEntryManag-

PaseMgr (PassiveEntryManag-

PaseMgr (PassiveEntryManager)

PaseKeylsRxn (PassiveEntryKeylessReceiption)

er)

TrsmAu-

tion-

ger)

thentFromPase Mgr (TransmissionAuthentica-

FromPaseMana

PaseIdCfmd (PaseIdentifierComfirmed)

PaseKeylsInvld

PasePanic (Pa-

(PaseKeylessInvalid)

sePanic)

emitter

er)

- AUTOSAR CONFIDENTIAL-

AUTOSAR CP Release 4.3.1

Comments/justification

ager

ing, finished

tification

known

is valid or not

a Panic Request

Authentification process between receiver and PASE man-

This information contains

- a staus of the process: Ongo-

- a status of the authentification process (succeful or failed)

- if successful, an answer ciphered to the request of authen-

This information is needed to Confirm to other functionalities that the PASE emmitter is

Needed to know if the pase Key

Needed to transfer the request of the customer from PASE manager to interdomain to have

nent receiver

siveEntryKeylessReceiptio

Inter-Domain-Interfaces

Seat Adjust-

PaseMgr (PassiveEntry siveEntry-Manager)

PaseKeylsRxn (Pas-

n)

+

ment

87 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

Port emitter Interface Port receiver SW compo-

TrsmRxnOfPa

sePanic (TransmissionReceptionOfPaseP-

anic)

TrsmPosnFromPaseMgr (TransmissionPositionFromPase-Manager)

DrvgSide (DrivingSide)

TrsmRxnOfPaseP

(TransmissionReceptionOfPasePanicRequest)

(TransmissionPo-

anicReq1

TrsmPosn1

DrvgSide1 (DrivingSide)

sition)

SW component

PaseTrsmKeyls (PassiveEntry-Transmission-

PaseMgr (PassiveEntryManager)

Inter-Domain-Interfaces

TrsmRxnOfPase Panic (TransmissionReceptionOfPaseP-

anic)

TrsmPos-

DrvgSide (DrivingSide)

nFromPaseMgr (Transmission-PositionFrom-PaseManager)

emitter

Keyless)

- AUTOSAR CONFIDENTIAL-

AUTOSAR CP Release 4.3.1

Comments/justification

Needed to receive the panic request of the customer delivered by PASE transmitter

Needed to know the position of

all transmitters such as - Near or far from the car - rear or front of the car - right or left side of the car This interface is used to communicate the information

through the system

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

<span id="page-87-1"></span><span id="page-87-0"></span>**4.14RKE (Remote Keyless Entry)**

**4.14.1 Introduction**

access to automobiles.

Typical RKE functions are:

approach light

RemoteKeylessEntry Fig 1

alarm activation/deactivation

 comfort Open (open all windows) comfort Close (close all windows)

 lock unlock

tionally.

88 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfor - AUTOSAR CONFIDENTIAL-

Remote keyless entry (RKE) system is a system designed to remotely lock or unlock

 RKE transmission requires two components - a transmitter and a receiver. Transmitter - RKE key fob, other ID device with RKE integrated Receiver - Body Control ECU, other ECU with integrated RKE RKE operates by broadcasting radio waves on a particular frequency unidirec-

RKE systems implement encryption and rolling code algorithms to prevent car

thieves from intercepting and spoofing the telegrams.

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

A BiCom system is the extention of the unidirectional RKE to bidirectional RKE

car -> keyfob (car status information for displaying on the keyfob by LED or

keyfob -> car (like a unidirectional RKE system)

Typical BiCom status information transmitted to the keyfob are:

system.

display)

RemoteKeylessEntry Fig 2

 window status alarm status

 service information car battery info fuel status oil status

door status

AUTOSAR CP Release 4.3.1

**Intra-domain Interfaces** KeyAcsRem LidAcsRemRe

> **KeyData Management**

RkeKeyVld

KeyDataErase KeyDataRead KeyDataWr

KeyDataMngtSts NrOfKeyLrn DataWrFinshd

KeyId

**Cryptography**

CryptoProcSts CryptoProcStop CryptoProcStrt

CryptoProcFinshd

RadioFrqPanic

**ATWS**

Interfaces of the Body and Comfort Domain

RadioFrqPanicReq1

LockgCenReq1 LockgCenReq1

RkeKeyVld1

DataWrReq1 DataReadReq1

DataVldtReq1 DataStsReq1 NrOfKeyReq1 DataWrNotifSts1

CryptoProcFinshdReq1

CryptoProcStsReq1

CryptoProcStrtReq1 CryptoProcStopReq1

EraseDataCmd1 KeyDataErase

CryptoProcSts

CryptoProcFinshd

CryptoProcStop CryptoProcStrt

RadioFrqPanic

KeyAcsRem LidAcsRemRe

RkeKeyVld

KeyDataRead KeyDataWr

KeyDataMngtSts NrOfKeyLrn

DataWrFinshd

KeyId

**4.14.2 RKE Decomposition**

DoorSts1

DoorSts1 DoorSts1 DoorSts1 DoorSts1 DoorSts1

EgyMngtSts1 LockgCenSts1

AlrmSts1 AlrmSt AlrmSt

RxActvtCmd1

RxDiCmd1 RxAdrFilEnaCmd1 RxAdrFilDiCmd1

EraseReqOfRxAdr1 RxAdrAddlReq1

TxSeqFinshdSts1

TxRdySts1

TxPrepReq1 TrsmTxCmd1 TxDataUpdReq1 TxStopCmd1

protocol evaluation module

Management SWCs.

command evaluation module

RkeDataRxnReq1 RxEnaCmd1

LockgCenSts1 LockgCen

BattU

RkeTelgrmRxn RxrOn ScanMod RxrOff FilOn FilOff DataAddlFil EraseDataFil TxFinshd TxRdy StoreTxBuf SndTxData UpdTxBuf StopTxData

EgyMngt

LidReSts BackliteWinSts

**KeyRemoteManager**

DoorStsOfDrvrDoorLock DoorStsOfPassDoorLock DoorStsOfDoorLockReLe DoorStsOfDoorLockReRi

<span id="page-89-0"></span>**CentralLocking**

DoorStsOfDrvrDoorLock DoorStsOfPassDoorLock DoorStsOfDoorLockReLe DoorStsOfDoorLockReRi

> **IntraDomain Interfaces**

> > **ATWS**

**RadioFrequency Communication**

> RkeTelgrmRxn RxrOn ScanMod RxrOff FilOn FilOff DataAddlFil EraseDataFil

> > TxFinshd TxRdy StoreTxBuf SndTxData UpdTxBuf StopTxData

**KeyRemoteManager:**

the decomposition):

LockgCen

LidReSts BackliteWinSts

EgyMngt

BattU

90 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfor - AUTOSAR CONFIDENTIAL-

*This part will be enhanced in a future version*

RemoteKeylessEntry Fig 3

RKE Manager can be theoretically splitted into two main sections (not highlighted in

Mainly provide exchanging information with Cryptography and KeyData-

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

comfort handling

 id filtering control resynchronization

 learning mode detection learning procedure

store diagnosis relevant data

provide diagnosis relevant functions

The AUTOSAR RTE could be located between both RKE modules.

volatile memory and provides some service functions like: status of the key data management module

learning

diagnosis

 Cryptography Process Start Cryptography Process Stop Cryptography Process Status Cryptography Process Finished

**Radio Frequency Communication:**

Transmissioi buffer activity

be replaced.

**Cryptography:**

**KeyDataManagement :**

 read key data erase key data validate the key ID number of learned keys

 Receiver mode Filtering operation

sumed:

command execution precondition check

command execution trigger (e.g. CL, CAN, ...)

remark: locking feedback will be requested by CL (flasher, ...)

Justification for this architectural design is, to make a change to a other RKE system easier. All protocol and RKE system relevant parts are located in the protocol evaluation module. The command evaluation module is getting the extracted data in a abstracted form. For changing a RKE system (protocol, cryptograpy, telegram definition) but to keeping the command behavior, only the protocol evaluation module shall

For encryption/decryption of RKE/Bicom telegram, following functions will be con-

A separate module is managing the key data. This means it controls writing in a non

write key data (notification callback must be provided by RKE)

In this module are collected the following parts of the functionality:

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

<span id="page-91-1"></span><span id="page-91-0"></span>**4.15Convertible Control** 

the trunk

**4.15.1 Introduction**

Convertible control represents the feature to open or close a roof for a convertible

- Convertible sensor, to check if the roof is unlocked ( in case of manual locking

- HMI, to deal with convertible command and the wish to up / down the roof in

- Parking Aid, to check if an obstacle is near the trunk. In this case, it will not be

- Interdomain, for Energy management, vehicule speed condition, Road condi-

- Powertrain, to check which gear is engaged, and if the handbrake is locked

<span id="page-91-2"></span>- Wiper Washer and ATWS, to provide a status of the operation progress.

Here in the following is provided the SWCs decomposition for Convertible Control

car. The roof can be a hard or soft roof, with no disctinction

The different inputs of the decomposition are the following:

system ), and if the roof switch is also locked

- Remote key, to open the roof outside of the car

- Terminal Clamp control, for operation mode

- Roof convertible command, to command the roof

**4.15.2 Convertible Control decomposition**

always possible to open the roof

- Window control, for Window status

- Battery monitor (Future function)

- Intradomain, with trailer hitch

tion and crash status

- Rool hoop status

The outputs are :

functionality.

- Convertible actuator

Only one Manager composes the convertible control decomposition.

- Central door locking, to check if the door / roof can be opened

93 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

- AUTOSAR CONFIDENTIAL-

ConvertibleControl Fig 1

AUTOSAR CP Release 4.3.1

94 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

The BodySensors functionality represents the ability of the system to sense the environment.

EngHoodSts1

TrlrSts1 IndcrTurnReq1 LiExtReq1 LiExtReq1 PrkgLiIndcn1 LiExtReq1 LiExtReq1 LiExtReq1 LiExtReq1 LiExtReq1 LiExtReq1 LiExtReq1 LiExtReq1

**4.16 BodySensors**

WiprWshr (WiperWasher)

<span id="page-93-2"></span><span id="page-93-1"></span><span id="page-93-0"></span>ExtrLi (ExteriorLight)

**4.16.1 Introduction**

**4.16.2 BodySensors decomposition**

- AUTOSAR CONFIDENTIAL-

**BodySensors Fig 1**

SwtHomeCmngAndHomeLvng

**SnsrBody (**SensorBody)

SwtFogLiRe

SwtFogLiFrnt

SwtLiDaytiRunng

SwtForHzrdWarn

SwtBeamHi

EngHoodSts

SwtIndcr SwtLiAut SwtLiPosn PrkgLiSwt SwtFlashBeam SwtBeamLo

TrlrSwt

AUTOSAR CP Release 4.3.1

nent receiver

(ExteriorLight)

(ExteriorLight)

(ExteriorLight)

(ExteriorLight)

(ExteriorLight)

(ExteriorLight)

(ExteriorLight)

(ExteriorLight)

(ExteriorLight)

WiprWshr (WiperWasher)

ExtrLi

ExtrLi

ExtrLi

ExtrLi

ExtrLi

ExtrLi

ExtrLi

ExtrLi

ExtrLi

95 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

ch)

Port emitter Interface Port receiver SW compo-

EngHoodSts (EngineHood-Status)

TrlrSwt (TrailerSwitch)

SwtIndcr Sig-

nalLeverSwitch)

SwtLiAut (AutomaticlightSwitch)

SwtLiPosn (PositionlightSwitch)

SwtFlashBeam

SwtBeamLo (LowBeamSwitch)

SwtBeamHi (High-BeamSwitch)

SwtFogLiFrnt (FrontFoglightSwit

PrkgLiSwt (Parking-LightSwitch)

(Flash-BeamSwitch)

EngHoodSts1 (EngineHoodState1)

TrlrSts1 (TrailerStatus1)

IndcrTurnReq1 (IndicatorTurnRequest1)

LiExtReq1 (LightExte-

LiExtReq1 (LightExte-

LiExtReq1 (LightExte-

LiExtReq1 (LightExte-

LiExtReq1 (LightExte-

LiExtReq1 (LightExte-

riorRequest1)

riorRequest1)

orRequest)

riorRequest1)

riorRequest1)

riorRequest1)

riorRequest1)

PrkgLiExtReq1 (ParkingLightExteri-

SW component

EngHoodSts (EngineHood-Status)

TrlrSwt (TrailerSwitch)

SwtIndcr (Turn- (TurnSig-Sig-

nalLeverSwitch)

SwtLiAut (Au-

ticlightSwitch)

SwtLiPosn (Po-

SwtFlashBeam

SwtBeamLo (LowBeamSwitc

SwtBeamHi (High-BeamSwitch)

SwtFogLiFrnt (FrontFoglightS

toma-

sitionlightSwitch)

(Flash-BeamSwitch)

h)

witch)

PrkgLiSwt (Parking-LightSwitch)

emitter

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

- AUTOSAR CONFIDENTIAL-

SnsrBody SwtFogLiRe LiExtReq1 (LightExte- SwtFogLiRe ExtrLi exterior lights request : Rear Fog Light

AUTOSAR CP Release 4.3.1

Comments/justification

Trailer attached 0 means 'not present' 1 means 'present'

should be set.

matic mode

This interface represents the status of the Engine Hood: Open or closed

Detection of presence of a trailer by switch type detection. Information:

Demand to activate/ deactivate left or right indicator blinking or temporary blinking left / right ("Autobahnblinken"). As long as direction indication is requested, the corresponding value

exterior lights request from an auto-

exterior lights request on position light

exterior lights request on parking light

exterior lights request on flash beam

exterior lights request : low beam

exterior lights request : high beam

exterior lights request : Front Fog Light

nent receiver

(ExteriorLight)

(ExteriorLight)

(ExteriorLight)

(ExteriorLight)

ExtrLi

ExtrLi

ExtrLi

96 of 98 Document ID 268: AUTOSAR\_EXP\_AIBodyAndComfort

Port emitter Interface Port receiver SW compo-

FoglightSwitch)

SwtHome-CmngAndHomeL vng (Coming-HomeLeaving-HomeSwitch)

Switch)

SwtLiDaytiRunng (DaytimeRunninglightSwitch)

SwtForHzrdWarn (HazardWarning-

riorRequest1) (Rear-

LiExtReq1 (LightExte-

LiExtReq1 (LightExte-

LiExtReq1 (LightExte-

riorRequest1)

riorRequest1)

riorRequest1)

SW component

(SensorBody) (Rear-

FoglightSwitch)

SwtLiDaytiRunng (DaytimeRunninglightSwitch)

SwtHome-CmngAndHome Lvng (Coming-HomeLeaving-HomeSwitch)

SwtForHzrd-Warn (Hazard-WarningSwitch)

emitter

SnsrBody (SensorBody)

SnsrBody (SensorBody)

SnsrBody (SensorBody)

- AUTOSAR CONFIDENTIAL-

AUTOSAR CP Release 4.3.1

Comments/justification

and leaving home light

light

exterior lights request : Day time Light

exterior lights request : Coming home

exterior lights request :Hazard Warning

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

<span id="page-96-0"></span>**4.17KeyPad**

See chapter [4.5 Central Locking](#page-31-0)

AUTOSAR CP Release 4.3.1

Interfaces of the Body and Comfort Domain

<span id="page-97-0"></span>**5 Additional Information (Optional)**

Proper sub-titles needed.

ent vendors should be standardized.

appropriate, recommendations may be provided.

them.

This chapter shall contain information that doesn't fit into the previous chapters.

This design standard is the AUTOSAR-architecture for Body domain functionalities. It provides a decomposition into SW-Cs and a list of standardized interfaces related to

Each decomposition is limited in granularity to sensor components, adapter components, the core functionality and actuator components. The intent is for the decomposition to get not to atomic SW-Cs but to "purchasable" SW-Cs. These SW-Cs will be obtained as a unit so that all the internal (and hence not AUTOSAR standardized) interfaces are controlled by a single vendor, even if there are SW-Cs within the bought unit that reside on different ECUs. All interfaces between SW-Cs from differ-

In addition, all ports are described, showing their AUTOSAR data qualities. Invalidation (where needed) is defined as in-band invalidation. Init values are specified where appropriate e.g. "off", "idle", "undefined", "unknown" … Where standardization is in-