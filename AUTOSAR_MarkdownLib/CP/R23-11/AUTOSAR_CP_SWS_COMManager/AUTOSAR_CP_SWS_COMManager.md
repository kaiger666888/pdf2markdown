• Document structure rework

handling (part2)"

handling (part2)"

"VNSM (part1)"

of concept

• Introduced validation findings of concept "ReworkOfPNCrelatedComMandNM

• Introduced validation findings of concept "ReworkOfPNCrelatedComMandNM

• Introduced validation findings of concept

• Removed obsolete marked requirements

"ReworkOfPNCrelatedComMandNM

"EthernetWakeOnDataLine (part1)"

synchronize the PNC status with Nm and set the usage of ComSignals to obsolete

• Introduced ComMChannelPerTxOnlyPnc to support transmission-only PNCs

• Set requirements to valid which relates to forward an wake up request if an PNC

• Re-worked the service interfaces to support the Pn learning phase

handling (part1/part2)" and

• Introduced dedicated APIs to

is actively requested

**Document Title** Specification of Communication Manager

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Document Identification No** 79

• Added optional feature for dynamic

• Added optional handling to transfer kind of communication request (either active

ComM\_GetCurrentComMode, to obtain

according the assignment of managed

• Introduce handling of PNC coordinator if serval ComM channels have the same

PncGatewayTypeEnum is set to "none."

• Changed Document Status from Final to

• Introduce "managing" and "managed"

• Clarification regarding communication inhibition and bus wake up inhibition

• Added the possiblity to switch ehternet switch ports according to ComM channel

• Added the wake up handling in case of a ECU which is controlling a Ethernet

• Remove relations to EcuMfixed

• Enabled ComM to be used for BSW distribution (multicore use case)

PNC-to-channel mapping

or passive) to lower layers

• Extend ComM service interface

the PNC state of the mapped

• Added restriction for ComM users

and managing channels

PNC assignment but

• Minor corrections

ComM channels

• Minor corrections

request / release

• Minor corrections

5

2 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

switch and using PNCs.

published

completely

ComMUser

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

• Chapter added to explain partial network

• Release of PNC related FULL\_COM request already upon leaving

• Max. number of supported PNCs by

• ComM supports VariantPostBuild

• Introduced modeling of Service

• Removed chapter(s) on change

bus names for Bus SMs

UserData bits specified

individual channels anymore

• Assignment of ComMPncId to Nm

• Restrictions for PNCs with

Interfaces in Chapt. [8](#page-93-0)

instead of VariantPostBuildSelectable

ComMChannels of ComMNmVariant

• Repair the reset after forcing NO\_COM

• ComM allows configuration of arbitrary

• Nm Variant Passive not configurable on

4

usecase

• Minor corrections

PNC\_REQUESTED

• Several clarifications

• Minor corrections

ComM now 56

"PASSIVE"

Feature

• Editorial changes

documentation

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

5

3 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

• Partial Network Cluster Management

• Improved/Corrected illustration of start-up sequences (chap [9\)](#page-140-0)

• Forbid assigning ComM users to channels with NmVariant=PASSIVE

• Removed re-request of unchanged communication mode in case of mismatch with BusStateManager

• Removed remains of DEM error

• Table for interaction between ComM and

COMM\_E\_NET\_START\_IND\_CHANNEL

• Lower range of configuration parameter "ComMMainFunctionPeriod" modified

• Changed interaction between ComM and ECU State Manager (EcuM)

• Changed interaction between ComM and Diagnostic Communication Manager

• Added dependencies to new modules Basic Software Mode Manager (BswM)

and Ethernet State Manager

• Legal disclaimer revised

• Legal disclaimer revised

(ComM901)

reporting

NM added

removed

(DCM)

• Production error

4

Administration

Administration

Administration

Administration

5

4 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

• Bus specific error handling (e.g. bus off

• Control of the actual bus states removed

• Initialization of Communication stack

• Document meta information extended

• Restart (silent com. -> full com.) now possible even if mode limitation is active

• Mode indication API to RTE changed

• Usage of channel specific API (EcuM

communication channel has been woken

• Channel state machine changed

• Sequence diagrams changed

• New services to upper layers

• New calls to other modules

up and has gone to sleep

• API for NM control canged (Nm\_PassiveStartUp, Nm\_NetworkRequest, Nm\_NetworkRelease)

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

Administration • Initial Release

5 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

and ComM) to indicate that a

• PDU group handling removed

• Small layout adaptations made

handling) removed

removed

• Changed features

4

Administration

Administration

2007-07-24 2.1.18 AUTOSAR

2007-01-24 2.1.19 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-12-0) 13

[2 Acronyms and definitions](#page-13-0) 14

[3 Related documentation](#page-15-0) 16

[4 Constraints and assumptions](#page-17-0) 18

[5 Dependencies to other modules](#page-18-0) 19

[6 Requirements Tracing](#page-21-0) 22

[7 Functional specification](#page-26-0) 27

[7.1 Partial Network Cluster Management](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [7.1.1 Overview](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.2 Partial Network Cluster Management Functionality](#page-28-2) . . . . . . 29 [7.1.3 ComM PNC state machine](#page-30-0) . . . . . . . . . . . . . . . . . . . 31 [7.1.3.1 Behavior in PNC main state](#page-32-0) COMM\_PNC\_NO\_COMMU-

[7.1.3.2 On entry of PNC main state](#page-34-0) COMM\_PNC\_NO\_COMMU-

[7.1.3.3 Behavior in PNC main state](#page-34-1) COMM\_PNC\_FULL\_COM-

[7.1.3.8 On entry of PNC sub state](#page-41-0) COMM\_PNC\_PREPARE\_-

7 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[7.1.3.4 On entry of PNC sub state](#page-34-2) COMM\_PNC\_REQUESTED 35 [7.1.3.5 Behavior in PNC sub state](#page-35-0) COMM\_PNC\_REQUESTED 36 [7.1.3.6 On entry PNC sub state](#page-40-0) COMM\_PNC\_READY\_SLEEP 41 [7.1.3.7 Behavior in PNC sub state](#page-40-1) COMM\_PNC\_READY\_SLEEP 41

[NICATION](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33

NICATION [from PowerOff](#page-34-0) . . . . . . . . . . . . . . . 35

[MUNICATION](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . 35

[SLEEP](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[3.1 Input documents & related standards and norms](#page-15-1) . . . . . . . . . . . . 16 [3.2 Related specification](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Limitations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2 Applicability to car domains](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18

[5.1 File structure](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2 AUTOSAR Runtime Environment \(RTE\)](#page-18-2) . . . . . . . . . . . . . . . . . 19 [5.3 ECU State Manager \(EcuM\)](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.4 Basic Software Mode Manager \(BswM\)](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [5.5 NVRAM Manager](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6 Diagnostic Communication Manager \(DCM\)](#page-19-3) . . . . . . . . . . . . . . . 20 [5.7 LIN State Manager](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.8 CAN State Manager](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.9 FlexRay State Manager](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.10 Ethernet State Manager](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.11 Network Management \(NM\)](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.12 Default Error Tracer \(DET\)](#page-20-5) . . . . . . . . . . . . . . . . . . . . . . . . . 21

**Contents**

[7.1.3.9 Behavior in PNC sub state](#page-41-1) COMM\_PNC\_PREPARE\_-

[7.1.4 PNC Gateway](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.1.4.1 Support for not coordinated PNCs assigned to multi-](#page-43-0)

[7.2 ComM channel state machine](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [7.2.1 ComM managed and managing channels](#page-58-0) . . . . . . . . . . . 59 7.2.2 Behavior in state [COMM\\_NO\\_COMMUNICATION](#page-59-0) . . . . . . . . 60 7.2.2.1 [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-60-0) sub-state . 61 7.2.2.2 [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-62-0) sub-state . . . 63 7.2.3 Behavior in state [COMM\\_SILENT\\_COMMUNICATION](#page-62-1) . . . . . 63 7.2.4 Behavior in state [COMM\\_FULL\\_COMMUNICATION](#page-63-0) . . . . . . . 64 7.2.4.1 [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-65-0) sub-state 66 7.2.4.2 [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-67-0) sub-state . . . . . 68

[7.3 ComM User to PNC Relations](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . 70 [7.4 Extended functionality](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.4.1 Communication inhibition](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [7.4.1.1 Bus wake up inhibition](#page-73-0) . . . . . . . . . . . . . . . . . 74 7.4.1.2 Limit to [COMM\\_NO\\_COMMUNICATION](#page-74-0) mode . . . . . 75

[7.5 Bus communication management](#page-75-0) . . . . . . . . . . . . . . . . . . . . . 76 [7.6 Network management dependencies](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [7.7 Bus error management](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.7.1 Network Start Indication](#page-77-1) . . . . . . . . . . . . . . . . . . . . . 78 [7.8 Test support requirements](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.8.1 Inhibited Full Communication Request Counter](#page-77-3) . . . . . . . . 78 [7.9 Error Classification](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [7.9.1 Development Errors](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . 79 [7.9.2 Runtime Errors](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [7.9.3 Transient Faults](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [7.9.4 Production Errors](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . . . 80 [7.9.5 Extended Production Errors](#page-79-3) . . . . . . . . . . . . . . . . . . . 80 [7.10 Communication Manager Module Services](#page-79-4) . . . . . . . . . . . . . . . . 80 [7.10.1 Architecture](#page-79-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [7.10.2 Use Cases](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.10.2.1 SW-Cs does not care about the ComM module at all](#page-80-1) 81

8 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[7.1.4.2 Active PNC Gateway](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [7.1.4.3 Passive PNC Gateway](#page-44-1) . . . . . . . . . . . . . . . . . 45 [7.1.4.4 Synchronized PNC shutdown](#page-45-0) . . . . . . . . . . . . . 46 [7.1.4.5 Support for multiple top-level PNC coordinators](#page-47-0) . . . 48 [7.1.5 Dynamic PNC-to-channel-mapping \(optional\)](#page-48-0) . . . . . . . . . 49 [7.1.5.1 Update PNC-to-channel-mapping](#page-50-0) . . . . . . . . . . . 51 [7.1.5.2 PNC Membership Forwarding](#page-50-1) . . . . . . . . . . . . . 51 [7.1.6 Partial Networking Configuration Hints](#page-50-2) . . . . . . . . . . . . . 51 [7.1.6.1 Bi-directional PNC handling](#page-51-0) . . . . . . . . . . . . . . 52 [7.1.6.2 Uni-directional PNC handling](#page-51-1) . . . . . . . . . . . . . 52 [7.1.6.3 Transmission only PNC handling](#page-52-0) . . . . . . . . . . . 53

[SLEEP](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[ple channels](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44

[7.10.2.2 SW-Cs only cares about the state of its communica-](#page-80-2)

[7.10.2.3 SW-Cs explicitly wants to take influence on its com-](#page-82-0)

[7.10.2.4 SW-C wants to interact directly with physical chan-](#page-83-0)

[7.10.3 Specification of Ports and Port Interfaces](#page-84-0) . . . . . . . . . . . 85 [7.10.3.1 Types used by the interfaces](#page-84-1) . . . . . . . . . . . . . 85 [7.10.3.2 Ports and Port Interface for User Requests](#page-84-2) . . . . . 85

[7.10.3.3 Ports and Port Interfaces for the current mode of the](#page-85-0)

[7.10.3.4 Ports and Port Interfaces for the ComM users cur-](#page-85-1)

[7.10.3.7 Ports and Port Interface for interface Channel Limi-](#page-87-0)

[7.10.3.8 Definition of the Service of the Communication Man-](#page-87-1)

[7.10.4 Runnables and Entry points](#page-89-0) . . . . . . . . . . . . . . . . . . . 90 [7.10.4.1 Internal behaviour](#page-89-1) . . . . . . . . . . . . . . . . . . . 90

[7.10.4.2 Header file to be included by the Communication](#page-91-0)

[7.11 Multicore Distribution](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [7.12 Non functional requirements](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . . 92 [7.13 Security Events](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93

[8 API specification](#page-93-0) 94

9 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[8.1 Imported types](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.1.1 Standard types](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.2 Type definitions](#page-93-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.2.1 ComM\\_InitStatusType](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . 95 [8.2.2 ComM\\_PncModeType](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . 95 [8.2.3 ComM\\_StateType](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.2.4 ComM\\_ConfigType](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . 96 [8.3 Function definitions](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [8.3.1 ComM\\_Init](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.3.2 ComM\\_DeInit](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.3.3 ComM\\_GetStatus](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.3.4 ComM\\_GetInhibitionStatus](#page-98-0) . . . . . . . . . . . . . . . . . . . 99 [8.3.5 ComM\\_RequestComMode](#page-98-1) . . . . . . . . . . . . . . . . . . . 99 [8.3.6 ComM\\_GetMaxComMode](#page-99-0) . . . . . . . . . . . . . . . . . . . 100 [8.3.7 ComM\\_GetRequestedComMode](#page-100-0) . . . . . . . . . . . . . . . . 101 [8.3.8 ComM\\_GetCurrentComMode](#page-101-0) . . . . . . . . . . . . . . . . . . 102 [8.3.9 ComM\\_GetCurrentPNCComMode](#page-101-1) . . . . . . . . . . . . . . . 102 [8.3.10 ComM\\_GetPncToChannelMapping](#page-103-0) . . . . . . . . . . . . . . 104

[7.10.3.5 Ports and Port Interface for ECU Mode Limitation](#page-86-0) . . 87 [7.10.3.6 Ports and Port Interface for Channel Wake up](#page-86-1) . . . . 87

[tion system](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . 81

[munication state](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83

[nels activate ECU Mode Limitation](#page-83-0) . . . . . . . . . . 84

[Communication Manager Module](#page-85-0) . . . . . . . . . . . 86

rently requesting [COMM\\_FULL\\_COMMUNICATION](#page-85-1) . . 86

[tation](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 88

[ager Module](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . 88

[Manager Module](#page-91-0) . . . . . . . . . . . . . . . . . . . . 92

[8.3.11 ComM\\_UpdatePncToChannelMapping](#page-104-0) . . . . . . . . . . . . 105 [8.3.12 ComM\\_ResetPncToChannelMapping](#page-105-0) . . . . . . . . . . . . . 106 [8.3.13 ComM\\_PnLearningRequest](#page-106-0) . . . . . . . . . . . . . . . . . . 107 [8.3.14 ComM\\_UpdatePncMembership](#page-107-0) . . . . . . . . . . . . . . . . 108 [8.3.15 ComM\\_PreventWakeUp](#page-108-0) . . . . . . . . . . . . . . . . . . . . . 109 [8.3.16 ComM\\_LimitChannelToNoComMode](#page-108-1) . . . . . . . . . . . . . 109 [8.3.17 ComM\\_LimitECUToNoComMode](#page-109-0) . . . . . . . . . . . . . . . 110 [8.3.18 ComM\\_ReadInhibitCounter](#page-110-0) . . . . . . . . . . . . . . . . . . . 111 [8.3.19 ComM\\_ResetInhibitCounter](#page-110-1) . . . . . . . . . . . . . . . . . . 111 [8.3.20 ComM\\_SetECUGroupClassification](#page-111-0) . . . . . . . . . . . . . . 112 [8.3.21 ComM\\_GetVersionInfo](#page-111-1) . . . . . . . . . . . . . . . . . . . . . 112 [8.4 Callback notifications](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [8.4.1 AUTOSAR Network Management Interface](#page-112-1) . . . . . . . . . . 113 [8.4.1.1 ComM\\_Nm\\_NetworkStartIndication](#page-112-2) . . . . . . . . . 113 [8.4.1.2 ComM\\_Nm\\_NetworkMode](#page-112-3) . . . . . . . . . . . . . . . 113 [8.4.1.3 ComM\\_Nm\\_PrepareBusSleepMode](#page-113-0) . . . . . . . . . 114 [8.4.1.4 ComM\\_Nm\\_BusSleepMode](#page-113-1) . . . . . . . . . . . . . . 114 [8.4.1.5 ComM\\_Nm\\_RestartIndication](#page-114-0) . . . . . . . . . . . . . 115 [8.4.1.6 ComM\\_Nm\\_RepeatMessageLeftIndication](#page-114-1) . . . . . 115 [8.4.1.7 ComM\\_Nm\\_PncLearningBitIndication](#page-115-0) . . . . . . . . 116 [8.4.1.8 ComM\\_Nm\\_ForwardSynchronizedPncShutdown](#page-115-1) . . 116 [8.4.1.9 ComM\\_Nm\\_UpdateEIRA](#page-116-0) . . . . . . . . . . . . . . . 117 [8.4.1.10 ComM\\_Nm\\_UpdateERA](#page-116-1) . . . . . . . . . . . . . . . . 117 [8.4.2 AUTOSAR Diagnostic Communication Manager Interface](#page-117-0) . . 118 [8.4.2.1 ComM\\_DCM\\_ActiveDiagnostic](#page-117-1) . . . . . . . . . . . . 118 [8.4.2.2 ComM\\_DCM\\_InactiveDiagnostic](#page-117-2) . . . . . . . . . . . 118 [8.4.3 AUTOSAR ECU State Manager Interface](#page-118-0) . . . . . . . . . . . 119 [8.4.3.1 ComM\\_EcuM\\_WakeUpIndication](#page-118-1) . . . . . . . . . . . 119 [8.4.3.2 ComM\\_EcuM\\_PNCWakeUpIndication](#page-118-2) . . . . . . . . 119

[8.4.4 AUTOSAR ECU State Manager and Basic Software Mode](#page-119-0)

[8.5 Scheduled functions](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.5.1 ComM\\_MainFunction](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . 122 [8.6 Expected interfaces](#page-121-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.6.1 Mandatory interfaces](#page-121-3) . . . . . . . . . . . . . . . . . . . . . . 122 [8.6.1.1 AUTOSAR NVRAM Manager module](#page-122-0) . . . . . . . . . 123 [8.6.1.2 AUTOSAR Bus State Manager](#page-123-0) . . . . . . . . . . . . 124 [8.6.1.3 AUTOSAR Network Management Interface](#page-123-1) . . . . . 124

[8.6.1.4 AUTOSAR Diagnostic Communication Manager](#page-123-2)

[8.6.1.5 AUTOSAR RTE interface provided by RTE to ComM](#page-124-0)

10 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[Module](#page-123-2) . . . . . . . . . . . . . . . . . . . . . . . . . 124

[for the SW-C](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . 125

[Manager Interface](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . 120

[8.4.4.1 ComM\\_CommunicationAllowed](#page-119-1) . . . . . . . . . . . . 120 [8.4.5 Bus State Manager Interface](#page-120-0) . . . . . . . . . . . . . . . . . . 121 [8.4.5.1 ComM\\_BusSM\\_ModeIndication](#page-120-1) . . . . . . . . . . . . 121 [8.4.5.2 ComM\\_BusSM\\_BusSleepMode](#page-120-2) . . . . . . . . . . . . 121

[8.6.1.6 Basic Software Mode Manager \(BswM\)](#page-125-0) . . . . . . . 126 [8.6.2 Optional interfaces](#page-125-1) . . . . . . . . . . . . . . . . . . . . . . . . 126 [8.6.3 Configurable interfaces](#page-125-2) . . . . . . . . . . . . . . . . . . . . . 126 [8.7 Service Interfaces](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [8.7.1 Sender-Receiver-Interfaces](#page-126-1) . . . . . . . . . . . . . . . . . . . 127 [8.7.1.1 ComM\\_CurrentChannelRequest](#page-126-2) . . . . . . . . . . . 127 [8.7.2 Client-Server-Interfaces](#page-126-3) . . . . . . . . . . . . . . . . . . . . . 127 [8.7.2.1 ComM\\_ChannelLimitation](#page-126-4) . . . . . . . . . . . . . . . 127 [8.7.2.2 ComM\\_ChannelWakeup](#page-127-0) . . . . . . . . . . . . . . . . 128 [8.7.2.3 ComM\\_ECUModeLimitation](#page-128-0) . . . . . . . . . . . . . . 129 [8.7.2.4 ComM\\_UserRequest](#page-129-0) . . . . . . . . . . . . . . . . . . 130 [8.7.2.5 ComM\\_PncToChannelMapping](#page-131-0) . . . . . . . . . . . . 132 [8.7.2.6 ComM\\_DynamicPncToChannelMapping](#page-133-0) . . . . . . . 134 [8.7.3 Mode-Switch-Interfaces](#page-134-0) . . . . . . . . . . . . . . . . . . . . . 135 [8.7.3.1 ComM\\_CurrentMode](#page-134-1) . . . . . . . . . . . . . . . . . . 135 [8.7.4 Implementation Data Types](#page-134-2) . . . . . . . . . . . . . . . . . . . 135 [8.7.4.1 ComM\\_InhibitionStatusType](#page-134-3) . . . . . . . . . . . . . . 135 [8.7.4.2 ComM\\_ModeType](#page-135-0) . . . . . . . . . . . . . . . . . . . 136 [8.7.4.3 ComM\\_UserHandleType](#page-135-1) . . . . . . . . . . . . . . . . 136 [8.7.4.4 ComM\\_UserHandleArrayType](#page-136-0) . . . . . . . . . . . . . 137 [8.7.4.5 ComM\\_UserHandleSubArrayType](#page-136-1) . . . . . . . . . . 137 [8.7.5 Ports](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.7.5.1 ComM\\_CL](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.7.5.2 ComM\\_CR](#page-137-2) . . . . . . . . . . . . . . . . . . . . . . . 138 [8.7.5.3 ComM\\_CW](#page-137-3) . . . . . . . . . . . . . . . . . . . . . . . 138 [8.7.5.4 ComM\\_modeLimitation](#page-138-0) . . . . . . . . . . . . . . . . 139 [8.7.5.5 ComM\\_UM](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . . 139 [8.7.5.6 ComM\\_UR](#page-138-2) . . . . . . . . . . . . . . . . . . . . . . . 139 [8.7.5.7 ComM\\_PncToChannelMapping](#page-139-0) . . . . . . . . . . . . 140 [8.7.5.8 ComM\\_DynamicPncToChannelMapping](#page-139-1) . . . . . . . 140 [8.7.6 ModeDeclarationGroups](#page-139-2) . . . . . . . . . . . . . . . . . . . . 140 [8.7.6.1 ComMMode](#page-139-3) . . . . . . . . . . . . . . . . . . . . . . . 140

[9 Sequence diagrams](#page-140-0) 141

[10 Configuration specification](#page-149-0) 150

11 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[10.1 How to read this chapter](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2 Containers and configuration parameters](#page-149-2) . . . . . . . . . . . . . . . . . 150 [10.2.1 ComM](#page-149-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2.2 ComMGeneral](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [10.2.3 ComMConfigSet](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . 158 [10.2.4 ComMUser](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159

[9.1 Transmission and Reception start \(CAN\)](#page-140-1) . . . . . . . . . . . . . . . . . 141 [9.2 Passive Wake-up \(CAN\)](#page-140-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [9.3 Network shutdown \(CAN\)](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . 143 [9.4 Communication request](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [9.5 Synchronized PNC shutdown](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . 146

[10.2.5 ComMChannel](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [10.2.6 ComMNetworkManagement](#page-167-0) . . . . . . . . . . . . . . . . . . 168 [10.2.7 ComMUserPerChannel](#page-169-0) . . . . . . . . . . . . . . . . . . . . . 170 [10.2.8 ComMPnc](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [10.3 Published Information](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 174

[A Not applicable requirements](#page-174-0) 175

12 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-12-0"></span>**1 Introduction and functional overview**

communication access requests.

the communication bus.

The purpose of the ComM module is:

simplified network management handling.

wake up the bus with a so called wake-up pattern.

a channel state machine for every channel.

nication' mode (see section [7.4.1.2](#page-74-0) for details).

sponding Bus State Manager module.

requested Communication Mode.

physical busses and networks

The Communication Manager Module (COM Manager, ComM) is a component of the Basic Software (BSW). It is a Resource Manager, which encapsulates the control of the underlying communication services. The ComM module controls basic software modules relating to communication and not software components or runnable entities. The ComM module collects the bus communication access requests from communication requestors (see definition of term "User" in chapter [2\)](#page-13-0) and coordinates the bus

Simplifying the usage of the bus communication stack for the user. This includes a

Coordinating the availability of the bus communication stack (allow sending and receiv-

*Comment:* A user should not have any knowledge about the hardware (e.g. on which channel to communicate). A user simply requests a "Communication Mode" and ComM module switches the communication capability of the corresponding channel on/off.

Offer an API to disable sending of signals to prevent the ECU from (actively) waking up

*Comment:* On CAN every message wakes up the bus, on FlexRay it is only possible to

Controlling of more than one communication bus channel of an ECU by implementing

*Comment:* The ComM module requests a Communication Mode from the corresponding Bus State Manager module. The actual bus states are controlled by the corre-

Offering the possibility to force an ECU that keeps the bus awake to the 'No Commu-

Simplifying the resource management by allocating all resources necessary for the

*Comment:* E.g. check if communication is allowed when a user requests 'Full Commu-

Further, the PNC extension allows users to request and keep awake a logical group of ECUs all over the network, a so-called "partial network cluster". The "PNC gateway" allows to span these (logical) network clusters over different, hierarchically structured

13 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

nication' mode, and prevent the ECU from shutdown during communication.

ing of signals) of multiple independent software components on one ECU.

<span id="page-13-0"></span>**2 Acronyms and definitions**

**Abbreviation / Acronym: Description:** BSW Basic Software

Det Default Error Tracer EcuM ECU State Manager module I-PDU Information Protocol Data Unit NM Network Management PDU Protocol Data Unit SW-C Software Component VMM Vehicle Message Matrix

tion Manager module that are not included in the [\[1\]](#page-15-2).

BswM Basic Software Mode Manager ComM Communication Manager

DCM Diagnostic Communication Manager

OA TC10 Open Alliance TC10 specification (see [\[2\]](#page-15-3))

IRA Internal Request Array. This is a bit vector which contains the aggregated

EIRA External and Internal Request Array. This is a bit vector which contains the

ERA External Request Array. This is a bit vector which contains the aggregated

ERAn All External Request Arrays which are available in ComM, i.e. "n"

Request Arrays in ComM

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

14 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

aggregated external and internal PNC requests

external PNC requests. Each ComMChannel which has a [ComMPncGatewayType](#page-164-0) set is has one corresponding ERA

internal PNC requests per channel. (see also chapter [8.6.2](#page-125-1) "Nm\_UpdateIRA")

ComMChannels where [ComMPncGatewayType](#page-164-0) is set, result in "n" External

The glossary below includes acronyms and abbreviations relevant to the Communica-

communication" = [COMM\\_FULL\\_COMMUNICATION](#page-135-2) for diagnostic purpose

application signals is performed by the Communication Module, scheduling of LIN application I-PDUs (a PDU containing signals) is performed by the LIN interface and scheduling of FlexRay application PDUs is performed by the

communication bus. This can be either a diagnostic message or an application

Note: [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) can not be requested by a user. Internal

by the diagnostic module, scheduling of LIN diagnostic PDUs is performed by the diagnostic module and the LIN interface and scheduling of FlexRay diagnostic PDUs is performed by the diagnostic module and the FlexRay Interface module.

functions with a minimum amount of interfaces to other software applications on an ECU. This can be e.g. a basic software component or an application software

internal context of the ComM) for making a default request and for overriding the

Communication Manager Module. A user may be the BswM, a runnable entity, a SW-C or a group of SW-Cs, which act as a single unit towards the ECU State

Manager module and the Communication Manager Module.

**Term: Description:**

DCM\_ActiveDiagnostic indication The DCM module indicates an active diagnostic session. DCM need "full

Application signal scheduling Sending of application signals according to the VMM. Scheduling of CAN

FlexRay Interface module. Bus sleep No activity required on the communication bus (e.g. CAN bus sleep). Bus communication messages Bus communication messages are all messages that are sent on the

COM Inhibition status Defines whether full communication, silent communication or wake-up is allowed

"full communication" = [COMM\\_FULL\\_COMMUNICATION](#page-135-2) "no communication" = [COMM\\_NO\\_COMMUNICATION](#page-135-3)

mode for synchronizing network at shutdown

Diagnostic PDU scheduling Sending of diagnostic PDUs. Scheduling of CAN diagnostic PDUs is performed

Passive wake-up Wake-up by another ECU and propagated (e.g. by bus or wake-up-line) to the

System User An administration functionality (a specific "user", which is generated within the

Managed channel A ComM channel that is referenced exclusively from one other channel by ECUC parameter [ComMManageReference](#page-165-0). Managing channel A ComM channel that references 1..n other channels by ECUC parameter [ComMManageReference](#page-165-0).

**Table 2.2: Definitions used in the scope of this Document**

15 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Fan-out Same message/indication are sent to multiple destinations/receivers Independent software component A separately developed software component performing a coherent set of

ECU currently in focus.

User Concept for requestors of the ECU State Manager module and of the

User Request A User can request different Communication Modes from ComM

component.

user requests.

"silent communication" = [COMM\\_SILENT\\_COMMUNICATION](#page-135-4)

Communication Channel The medium used to convey information from a sender (or transmitter) to a

Active wake-up Wake-up caused by the hosting ECU e.g. by a sensor.

message.

or not.

receiver. Communication Mode Mode determining which kind of communication are allowed:

ECU shut down See ECU State Manager specification [\[3\]](#page-15-4).

<span id="page-15-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-15-4"></span>[3] Specification of ECU State Manager

[5] List of Basic Software Modules

[6] Layered Software Architecture

[7] Specification of LIN Interface

[9] Specification of CAN Interface

[11] Specification of PDU Router

AUTOSAR\_CP\_TR\_BSWModuleList

AUTOSAR\_CP\_SWS\_LINInterface

[8] Specification of CAN Transceiver Driver

AUTOSAR\_CP\_SWS\_CANInterface

[10] Specification of FlexRay Transceiver Driver

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_IPDUMultiplexer

[13] Basic Software Module Description Template

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-15-5"></span>[14] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-15-8"></span>[17] General Requirements on Basic Software Modules

16 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[12] Specification of I-PDU Multiplexer

<span id="page-15-6"></span>[15] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-15-7"></span>[16] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_CANTransceiverDriver

AUTOSAR\_CP\_SWS\_FlexRayTransceiverDriver

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-15-2"></span>[1] Glossary

<span id="page-15-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-15-3"></span>[2] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

[4] Requirements on Basic Software Module Description Template AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SRS\_ModeManagement

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_NVRAMManager

AUTOSAR\_CP\_SWS\_LINStateManager

AUTOSAR\_CP\_SWS\_CANStateManager

AUTOSAR\_CP\_SWS\_FlexRayStateManager

AUTOSAR\_CP\_SWS\_EthernetStateManager

<span id="page-16-11"></span>[28] Specification of Diagnostic Communication Manager

AUTOSAR\_CP\_SWS\_NetworkManagementInterface

AUTOSAR\_CP\_SWS\_DiagnosticCommunicationManager

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-15-5), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

17 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-16-10"></span>[27] Specification of Network Management Interface

<span id="page-16-12"></span>[29] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-16-0"></span>**3.2 Related specification**

also valid for Communication Manager.

quired specification for Communication Manager.

AUTOSAR\_CP\_EXP\_ModeManagementGuide

AUTOSAR\_CP\_EXP\_BSWDistributionGuide

<span id="page-16-1"></span>[18] Requirements on Mode Management

<span id="page-16-2"></span>[19] Guide to Mode Management

<span id="page-16-4"></span>[21] Guide to BSW Distribution

<span id="page-16-5"></span>[22] Specification of NVRAM Manager

<span id="page-16-6"></span>[23] Specification of LIN State Manager

<span id="page-16-7"></span>[24] Specification of CAN State Manager

<span id="page-16-8"></span>[25] Specification of FlexRay State Manager

<span id="page-16-9"></span>[26] Specification of Ethernet State Manager

<span id="page-16-3"></span>[20] System Template

<span id="page-17-0"></span>**4 Constraints and assumptions**

<span id="page-17-2"></span>**4.2 Applicability to car domains**

18 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-17-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

«module» NvM

NvM\_WriteBlock

«realize»

«mandatory»

NvM\_ReadBlock

«realize»

«mandatory»

<span id="page-18-0"></span>**5 Dependencies to other modules**

«module» Rte

ComM\_Types

«use»

Rte

«use»

«realize»

<span id="page-18-3"></span>«module» FrSM

FrSM\_RequestComMode

«use»

«realize»

cies to other modules is shown in Figure [5.1:](#page-18-3)

ResourceManager

«module» EthSM

<span id="page-18-1"></span>**5.1 File structure**

users (for details refer to [\[15\]](#page-15-6)).

EthSM\_RequestComMode

«use»

«module» SchM

«use»

A context view which shows the Communication Manager Module and the dependen-

«module» Det

«module» Dcm

Dcm\_ComM

«realize»

ComM\_Dcm

«realize»

«mandatory»

ComM\_BusSM\_ModeIndication

«mandatory»

«realize»

CanSM\_RequestComMode LinSM\_RequestComMode

«mandatory»

«module» LinSM

«module» ComM

Det\_ReportError

«optional»

«mandatory» «realize»

«realize»

«module» CanSM

**Figure 5.1: Communication Manager Module context view**

The Communication Manager Module requests the communication capabilities, re-

Every user can request a Communication Mode. The RTE propagates the user request to the ComM module and the Communication Mode indications from the ComM to the

19 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«realize»

«use» «mandatory»

«use»

«realize» «realize»

«mandatory»

quested from the users, from the Bus State Manager modules.

<span id="page-18-2"></span>**5.2 AUTOSAR Runtime Environment (RTE)**

AUTOSAR CP R23-11

ComM\_EcuM

«use»

«modu... BswM

«realize»

BswM\_RequestMode

«realize»

«use»

«module» Nm

Nm

«realize»

«use»

<span id="page-19-0"></span>**5.3 ECU State Manager (EcuM)**

<span id="page-19-1"></span>**5.4 Basic Software Mode Manager (BswM)**

lists of BswM to be able to request ComM modes via BswM.

state changes to the BswM.c*[\(SRS\\_ModeMgm\\_09251\)](#page-24-0)*

if the call of Com\_IpduGroupControl is configured in the action list.

details on initial values of the NVRAM data refer to Chapter [10.](#page-149-0)

<span id="page-19-3"></span>**5.6 Diagnostic Communication Manager (DCM)**

data. When ComM is de-initialized, it writes non-volatile data to NVRAM.

wake-up is validated.

BswM. (see [\[3\]](#page-15-4) for details)

<span id="page-19-2"></span>**5.5 NVRAM Manager**

EcuM is responsible to validate wake-up events and send an indication to ComM if a

Communication allowed and shutdown of ECU is handled by EcuM together with

The BswM realizes two functionalities Mode Arbitration and Mode Control to allow the application of an Application Mode Management and a Vehicle Mode Management.

The BswM propagates user requests to the ComM module, if configured in the action

The BswM controls the PDU Groups in the AUTOSAR Communication Module (COM),

<span id="page-19-4"></span>**[SWS\_ComM\_00976]** dComM indicates all channel main state changes and all PNC

If EcuM-Flex is used, BswM will indicate to ComM if communication is allowed or not.

The ComM module uses the NVRAM Manager to store and read non-volatile data. For

*Comment:* The NVRAM Manager must be initialized after a power up or reset of the ECU. It must be initialized before ComM, as when ComM is initialized, ComM assumes that NVRAM is ready to be used, and that it can read back non-volatile configuration

The DCM performs the scheduling of diagnostic PDUs. The DCM acts as a user by requesting Communication Mode [COMM\\_FULL\\_COMMUNICATION](#page-139-4) via a "DCM\_ActiveDiagnostic" indication if diagnostics shall be performed. The DCM does not provide an API to start/stop sending and receiving but guarantees that the commu-

20 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

nication capabilities are according to the ComM module Communication Modes.

The LIN State Manager controls the actual states of the LIN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the LIN State Manager and the LIN State Manager maps the

The CAN State Manager controls the actual states of the CAN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the CAN State Manager and the CAN State Manager maps the

The FlexRay State Manager controls the actual states of the FlexRay bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the FlexRay State Manager and the FlexRay State Man-

The Ethernet State Manager controls the actual states of the Ethernet bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the Ethernet State Manager and the Ethernet State Man-

The ComM module uses the NM to synchronize the control of communication capabilities across the network (synchronous start-up and shutdown). Additionally the status information about PNCs is exchanged via dedicated APIs between ComM and Nm.

The DET (see [\[16\]](#page-15-7))provides services for reporting development, runtime, and transient

21 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-20-0"></span>**5.7 LIN State Manager**

Communication Mode to a bus state.

Communication Mode to a bus state.

<span id="page-20-2"></span>**5.9 FlexRay State Manager**

<span id="page-20-3"></span>**5.10 Ethernet State Manager**

ager maps the Communication Mode to a bus state.

ager maps the Communication Mode to a bus state.

<span id="page-20-4"></span>**5.11 Network Management (NM)**

<span id="page-20-5"></span>**5.12 Default Error Tracer (DET)**

errors. (see Section [7.9\)](#page-78-0)

<span id="page-20-1"></span>**5.8 CAN State Manager**

<span id="page-21-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[17\]](#page-15-8) and [\[18\]](#page-16-1) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_ComM\\_00418\]](#page-173-1)

[\[SWS\\_ComM\\_00146\]](#page-96-1)

[\[SWS\\_ComM\\_00419\]](#page-149-4)

[\[SWS\\_ComM\\_00234\]](#page-78-2)

[\[SWS\\_ComM\\_91027\]](#page-93-4)

[\[SWS\\_ComM\\_00147\]](#page-97-2)

[\[SWS\\_ComM\\_00459\]](#page-91-3)

[\[SWS\\_ComM\\_00820\]](#page-93-5)

[\[SWS\\_ComM\\_00820\]](#page-93-5)

[\[SWS\\_ComM\\_00146\]](#page-96-1)

[\[SWS\\_ComM\\_91027\]](#page-93-4)

[\[SWS\\_ComM\\_00429\]](#page-121-4)

[\[SWS\\_ComM\\_91027\]](#page-93-4)

[\[SWS\\_ComM\\_00234\]](#page-78-2)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

pre-processor check of the versions of all imported include files

Modules shall provide configuration rules and constraints to enable

Modules shall check passed API

<span id="page-21-2"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_ComM\\_00234\]](#page-78-2)

strictly separate error and status

<span id="page-21-3"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_ComM\\_00234\]](#page-78-2)

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

constants shall be placed and organized in a standard type header

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-21-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_ComM\\_00234\]](#page-78-2)

5

22 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

configuration and conditions for

able to initialize variables and hardware in a separate initialization

<span id="page-21-17"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-21-12"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

plausibility checks

parameters for validity

<span id="page-21-16"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-21-1"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-21-9"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-21-14"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-21-6"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

information

even mixed

<span id="page-21-7"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-21-8"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-21-13"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-21-10"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-21-15"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

a module specific types

detecting an error

<span id="page-21-11"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-21-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

[\[SWS\\_ComM\\_00242\]](#page-97-3) [\[SWS\\_ComM\\_00612\]](#page-78-3)

[\[SWS\\_ComM\\_00863\]](#page-93-6) [\[SWS\\_ComM\\_91027\]](#page-93-4)

[\[SWS\\_ComM\\_01019\]](#page-91-4) [\[SWS\\_ComM\\_01020\]](#page-91-5)

[\[SWS\\_ComM\\_00869\]](#page-65-1) [\[SWS\\_ComM\\_00870\]](#page-66-0) [\[SWS\\_ComM\\_00929\]](#page-34-3) [\[SWS\\_ComM\\_01069\]](#page-34-4) [\[SWS\\_ComM\\_01071\]](#page-35-1) [\[SWS\\_ComM\\_01086\]](#page-40-2)

[\[SWS\\_ComM\\_00066\]](#page-74-1) [\[SWS\\_ComM\\_00215\]](#page-75-1) [\[SWS\\_ComM\\_00303\]](#page-74-2) [\[SWS\\_ComM\\_00355\]](#page-75-2) [\[SWS\\_ComM\\_00740\]](#page-86-2) [\[SWS\\_ComM\\_00744\]](#page-88-0) [\[SWS\\_ComM\\_00745\]](#page-89-2) [\[SWS\\_ComM\\_00752\]](#page-87-2) [\[SWS\\_ComM\\_00800\]](#page-109-1) [\[SWS\\_ComM\\_00801\]](#page-109-2)

[\[SWS\\_ComM\\_00582\]](#page-75-3) [\[SWS\\_ComM\\_00686\]](#page-27-0) [\[SWS\\_ComM\\_00736\]](#page-86-3) [\[SWS\\_ComM\\_00744\]](#page-88-0) [\[SWS\\_ComM\\_00745\]](#page-89-2) [\[SWS\\_ComM\\_00848\]](#page-82-1)

[\[SWS\\_ComM\\_00051\]](#page-54-0) [\[SWS\\_ComM\\_00744\]](#page-88-0)

[\[SWS\\_ComM\\_00485\]](#page-57-0) [\[SWS\\_ComM\\_00845\]](#page-26-1) [\[SWS\\_ComM\\_00846\]](#page-26-2) [\[SWS\\_ComM\\_00866\]](#page-27-1) [\[SWS\\_ComM\\_00867\]](#page-26-3) [\[SWS\\_ComM\\_00868\]](#page-26-4) [\[SWS\\_ComM\\_00879\]](#page-57-1) [\[SWS\\_ComM\\_00880\]](#page-57-2) [\[SWS\\_ComM\\_00881\]](#page-57-3) [\[SWS\\_ComM\\_00897\]](#page-62-2)

[\[SWS\\_ComM\\_00083\]](#page-101-2) [\[SWS\\_ComM\\_00734\]](#page-85-2) [\[SWS\\_ComM\\_00744\]](#page-88-0) [\[SWS\\_ComM\\_00745\]](#page-89-2)

[\[SWS\\_ComM\\_00091\]](#page-124-1) [\[SWS\\_ComM\\_00472\]](#page-57-4) [\[SWS\\_ComM\\_00663\]](#page-124-2) [\[SWS\\_ComM\\_00733\]](#page-85-3) [\[SWS\\_ComM\\_00778\]](#page-124-3) [\[SWS\\_ComM\\_00847\]](#page-85-4)

[\[SWS\\_ComM\\_00893\]](#page-60-1) [\[SWS\\_ComM\\_00894\]](#page-61-0)

[\[SWS\\_ComM\\_00157\]](#page-74-4) [\[SWS\\_ComM\\_00302\]](#page-73-1) [\[SWS\\_ComM\\_00747\]](#page-86-4) [\[SWS\\_ComM\\_00799\]](#page-108-2)

[\[SWS\\_ComM\\_00662\]](#page-124-4) [\[SWS\\_ComM\\_00795\]](#page-99-1) [\[SWS\\_ComM\\_00796\]](#page-100-1) [\[SWS\\_ComM\\_00798\]](#page-101-3) [\[SWS\\_ComM\\_00995\]](#page-70-0) [\[SWS\\_ComM\\_01025\]](#page-102-0)

[\[SWS\\_ComM\\_00858\]](#page-78-4)

[\[SWS\\_ComM\\_00370\]](#page-111-2)

[\[SWS\\_ComM\\_00146\]](#page-96-1)

[\[SWS\\_ComM\\_01059\]](#page-91-6)

[\[SWS\\_ComM\\_00842\]](#page-74-3)

[\[SWS\\_ComM\\_00745\]](#page-89-2)

[\[SWS\\_ComM\\_00110\]](#page-98-2)

4

**Requirement Description Satisfied by**

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

execute a service offered by a BSW module in different partitions

The Communication Manager shall initiate the wake-up and keep awake

communication modes independently

The Communication Manager shall coordinate multiple communication

The Communication Manager shall provide an API allowing collecting communication requests

The Communication Manager shall support two communication modes for each physical channel

The Communication Manager shall provide an API which allows application to query the current communication mode

The Communication Manager shall

communication request after wakeup

The Communication Manager shall be able to prevent waking up physical

Relationship between users and physical channels shall be configurable at pre compile time

5

23 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

provide an indication of communication mode changes

The Minimum duration of

shall be configurable

channels

Each physical channel shall be controlled by an independent communication mode

<span id="page-22-9"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-22-15"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-22-13"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-22-12"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-22-11"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

requests

<span id="page-22-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-6"></span>**[SRS\_ModeMgm\_-**

**00049]**

**09071]**

**09078]**

**09080]**

**09081]**

**09083]**

**09084]**

**09085]**

**09087]**

**09089]**

**09090]**

implementation

physical channels

It shall be possible to limit

for each physical channel

[\[SWS\\_ComM\\_00288\]](#page-59-1) [\[SWS\\_ComM\\_00583\]](#page-77-4) [\[SWS\\_ComM\\_00599\]](#page-76-1) [\[SWS\\_ComM\\_00602\]](#page-76-2)

[\[SWS\\_ComM\\_00079\]](#page-100-2) [\[SWS\\_ComM\\_00374\]](#page-100-3) [\[SWS\\_ComM\\_00744\]](#page-88-0) [\[SWS\\_ComM\\_00745\]](#page-89-2) [\[SWS\\_ComM\\_01022\]](#page-102-1) [\[SWS\\_ComM\\_01023\]](#page-102-2)

[\[SWS\\_ComM\\_00138\]](#page-77-6) [\[SWS\\_ComM\\_00140\]](#page-77-7) [\[SWS\\_ComM\\_00141\]](#page-77-8) [\[SWS\\_ComM\\_00142\]](#page-77-9) [\[SWS\\_ComM\\_00625\]](#page-74-5) [\[SWS\\_ComM\\_00803\]](#page-111-3)

[\[SWS\\_ComM\\_00108\]](#page-110-2) [\[SWS\\_ComM\\_00143\]](#page-77-10) [\[SWS\\_ComM\\_00224\]](#page-110-3) [\[SWS\\_ComM\\_00802\]](#page-110-4)

[\[SWS\\_ComM\\_00124\]](#page-109-3) [\[SWS\\_ComM\\_00156\]](#page-108-3) [\[SWS\\_ComM\\_00163\]](#page-108-4) [\[SWS\\_ComM\\_00744\]](#page-88-0)

[\[SWS\\_ComM\\_00664\]](#page-75-4) [\[SWS\\_ComM\\_00744\]](#page-88-0)

[\[SWS\\_ComM\\_00176\]](#page-101-4) [\[SWS\\_ComM\\_00744\]](#page-88-0)

[\[SWS\\_ComM\\_00825\]](#page-28-3) [\[SWS\\_ComM\\_00827\]](#page-31-0) [\[SWS\\_ComM\\_00910\]](#page-28-4) [\[SWS\\_ComM\\_00911\]](#page-28-5) [\[SWS\\_ComM\\_00926\]](#page-32-1) [\[SWS\\_ComM\\_00953\]](#page-30-1) [\[SWS\\_ComM\\_00979\]](#page-53-1) [\[SWS\\_ComM\\_00980\]](#page-53-2) [\[SWS\\_ComM\\_00982\]](#page-28-6) [\[SWS\\_ComM\\_00987\]](#page-31-1)

[\[SWS\\_ComM\\_00151\]](#page-26-5) [\[SWS\\_ComM\\_00500\]](#page-27-2) [\[SWS\\_ComM\\_00827\]](#page-31-0) [\[SWS\\_ComM\\_00877\]](#page-63-1) [\[SWS\\_ComM\\_00932\]](#page-33-0) [\[SWS\\_ComM\\_00948\]](#page-41-2) [\[SWS\\_ComM\\_00972\]](#page-31-2) [\[SWS\\_ComM\\_00991\]](#page-36-0) [\[SWS\\_ComM\\_01025\]](#page-102-0) [\[SWS\\_ComM\\_01075\]](#page-36-1)

[\[SWS\\_ComM\\_00907\]](#page-30-2) [\[SWS\\_ComM\\_00909\]](#page-30-3) [\[SWS\\_ComM\\_00920\]](#page-30-4) [\[SWS\\_ComM\\_00924\]](#page-30-5) [\[SWS\\_ComM\\_00978\]](#page-30-6) [\[SWS\\_ComM\\_01087\]](#page-40-3)

[\[SWS\\_ComM\\_00694\]](#page-61-1) [\[SWS\\_ComM\\_00940\]](#page-40-4) [\[SWS\\_ComM\\_01014\]](#page-61-2) [\[SWS\\_ComM\\_01015\]](#page-62-3) [\[SWS\\_ComM\\_01060\]](#page-29-0) [\[SWS\\_ComM\\_01061\]](#page-29-1) [\[SWS\\_ComM\\_01062\]](#page-30-7) [\[SWS\\_ComM\\_01065\]](#page-33-1) [\[SWS\\_ComM\\_01068\]](#page-34-5) [\[SWS\\_ComM\\_01072\]](#page-35-2) [\[SWS\\_ComM\\_01085\]](#page-40-5) [\[SWS\\_ComM\\_01087\]](#page-40-3) [\[SWS\\_ComM\\_01088\]](#page-41-3) [\[SWS\\_ComM\\_01089\]](#page-42-1) [\[SWS\\_ComM\\_91028\]](#page-116-2) [\[SWS\\_ComM\\_91029\]](#page-116-3)

[\[SWS\\_ComM\\_00667\]](#page-77-5)

[\[SWS\\_ComM\\_00995\]](#page-70-0)

[\[SWS\\_ComM\\_01024\]](#page-102-3)

[\[SWS\\_ComM\\_00962\]](#page-123-3)

[\[SWS\\_ComM\\_00745\]](#page-89-2)

[\[SWS\\_ComM\\_00745\]](#page-89-2)

[\[SWS\\_ComM\\_00745\]](#page-89-2)

[\[SWS\\_ComM\\_00957\]](#page-123-4)

[\[SWS\\_ComM\\_01087\]](#page-40-3)

[\[SWS\\_ComM\\_01083\]](#page-39-0)

4

**Requirement Description Satisfied by**

Manager

channel

Ethernet

users on PNCs

instantiated

functionality

activation requests

no physical channel

specific state managers

It shall be possible to assign Network Management to physical channels

It shall be possible to assign physical channels to the Communication

The Communication Manager shall provide an API for querying the requested communication mode

The Communication Manager shall provide a counter for inhibited communication requests

It shall be provided an API to retrieve the number of inhibited "Full Communication" mode requests

It shall be possible to revoke a communication mode limitation, independently for each physical

The Communication Manager shall support users that are connected to

It shall be possible to evaluate the current communication mode

ComM shall allow for additional bus

The Communication Manager shall be able to handle the Partial Networks on Flexray, CAN and

The communication manager shall arbitrate and coordinate requests from users on physical channel and

For each configured PNC an independent state machine shall be

it shall be possible to distinguish between internal and external PNC

PNC gateway and coordination

5

24 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-23-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-4"></span>**[SRS\_ModeMgm\_-**

**09132]**

**09133]**

**09149]**

**09155]**

**09156]**

**09157]**

**09168]**

**09172]**

**09207]**

**09243]**

**09246]**

**09247]**

**09248]**

**09249]**

[\[SWS\\_ComM\\_01060\]](#page-29-0) [\[SWS\\_ComM\\_01061\]](#page-29-1) [\[SWS\\_ComM\\_01062\]](#page-30-7) [\[SWS\\_ComM\\_01079\]](#page-37-0) [\[SWS\\_ComM\\_01080\]](#page-37-1) [\[SWS\\_ComM\\_01081\]](#page-38-0) [\[SWS\\_ComM\\_01085\]](#page-40-5) [\[SWS\\_ComM\\_01092\]](#page-50-3) [\[SWS\\_ComM\\_01093\]](#page-50-4) [\[SWS\\_ComM\\_91028\]](#page-116-2)

[\[SWS\\_ComM\\_00908\]](#page-30-8) [\[SWS\\_ComM\\_00976\]](#page-19-4)

[\[SWS\\_ComM\\_01073\]](#page-35-3) [\[SWS\\_ComM\\_01074\]](#page-36-2) [\[SWS\\_ComM\\_01076\]](#page-36-3) [\[SWS\\_ComM\\_01077\]](#page-37-2) [\[SWS\\_ComM\\_01078\]](#page-37-3) [\[SWS\\_ComM\\_01079\]](#page-37-0) [\[SWS\\_ComM\\_01080\]](#page-37-1) [\[SWS\\_ComM\\_01081\]](#page-38-0)

[\[SWS\\_ComM\\_01034\]](#page-103-1) [\[SWS\\_ComM\\_01037\]](#page-104-1) [\[SWS\\_ComM\\_01041\]](#page-105-1) [\[SWS\\_ComM\\_01044\]](#page-106-1) [\[SWS\\_ComM\\_01047\]](#page-107-1) [\[SWS\\_ComM\\_01091\]](#page-50-5)

[\[SWS\\_ComM\\_01035\]](#page-103-2) [\[SWS\\_ComM\\_01036\]](#page-103-3) [\[SWS\\_ComM\\_01038\]](#page-104-2) [\[SWS\\_ComM\\_01039\]](#page-104-3) [\[SWS\\_ComM\\_01040\]](#page-104-4) [\[SWS\\_ComM\\_01042\]](#page-105-2) [\[SWS\\_ComM\\_01043\]](#page-105-3) [\[SWS\\_ComM\\_91013\]](#page-103-4) [\[SWS\\_ComM\\_91015\]](#page-104-5) [\[SWS\\_ComM\\_91017\]](#page-105-4) [\[SWS\\_ComM\\_91102\]](#page-131-1) [\[SWS\\_ComM\\_91107\]](#page-139-5)

[\[SWS\\_ComM\\_01026\]](#page-49-0) [\[SWS\\_ComM\\_01045\]](#page-106-2) [\[SWS\\_ComM\\_01046\]](#page-106-3) [\[SWS\\_ComM\\_01048\]](#page-107-2) [\[SWS\\_ComM\\_01049\]](#page-107-3) [\[SWS\\_ComM\\_01058\]](#page-106-4)

[\[SWS\\_ComM\\_01028\]](#page-49-1) [\[SWS\\_ComM\\_01090\]](#page-49-2) [\[SWS\\_ComM\\_01093\]](#page-50-4) [\[SWS\\_ComM\\_91026\]](#page-115-2)

[\[SWS\\_ComM\\_01029\]](#page-49-3) [\[SWS\\_ComM\\_91024\]](#page-114-2)

[\[SWS\\_ComM\\_01017\]](#page-66-1) [\[SWS\\_ComM\\_01018\]](#page-64-0)

[\[SWS\\_ComM\\_00915\]](#page-66-2) [\[SWS\\_ComM\\_01018\]](#page-64-0)

[\[SWS\\_ComM\\_00069\]](#page-63-2) [\[SWS\\_ComM\\_01056\]](#page-58-1) [\[SWS\\_ComM\\_01057\]](#page-64-1) [\[SWS\\_ComM\\_01067\]](#page-34-6) [\[SWS\\_ComM\\_01070\]](#page-35-4) [\[SWS\\_ComM\\_01071\]](#page-35-1)

[\[SWS\\_ComM\\_01082\]](#page-38-1) [\[SWS\\_ComM\\_01083\]](#page-39-0) [\[SWS\\_ComM\\_01097\]](#page-39-1) [\[SWS\\_ComM\\_91030\]](#page-115-3)

[\[SWS\\_ComM\\_CONSTR\\_00003\]](#page-71-1)

[\[SWS\\_ComM\\_91029\]](#page-116-3)

[\[SWS\\_ComM\\_01084\]](#page-40-6)

[\[SWS\\_ComM\\_01066\]](#page-33-2)

[\[SWS\\_ComM\\_91019\]](#page-106-5)

[\[SWS\\_ComM\\_01092\]](#page-50-3)

[\[SWS\\_ComM\\_91021\]](#page-107-4)

4

**Requirement Description Satisfied by**

forwarded to the BswM

network

awake

Gateway

(optional)

PNC activation requests shall be exchanged with the Network Management via a PNC bit vector

PNC communication state shall be

PNC Gateway Functionality shall consider systems with more than one gateways connected to the same

ComM shall forward PNC-Clusters also to busses that are currently not

Optional Dynamic Extension of PNC

ComM API shall provide interfaces to access PNC Mapping (optional)

ComM API shall provide an interface to start PNC Learning mechanism for

ComM shall forward the information for Partial Networking Learning

ComM shall set all its assigned PNCs when partial networking learning is

ComM API shall provide an interface to set PNC-membership on Host-ECU (optional)

ComM shall send the information for Partial Networking Learning (optional)

ComM shall support communication channels that act as communication slaves with wake-up capability

ComM shall support communication channels which act as communication slaves without wake-up capability

ComM shall support the possibility to forward the information if the communication request is active or passive to it's lower layer layer

The Communication Manager shall support synchronized PNC shutdown

5

25 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

PNC Mapping (optional)

requested (optional)

<span id="page-24-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-5"></span>**[SRS\_ModeMgm\_-**

**09250]**

**09251]**

**09256]**

**09257]**

**09258]**

**09259]**

**09260]**

**09261]**

**09262]**

**09263]**

**09265]**

**09266]**

**09267]**

**09268]**

**09269]**

[\[SWS\\_ComM\\_00991\]](#page-36-0) [\[SWS\\_ComM\\_01066\]](#page-33-2) [\[SWS\\_ComM\\_01072\]](#page-35-2) [\[SWS\\_ComM\\_01073\]](#page-35-3) [\[SWS\\_ComM\\_01074\]](#page-36-2) [\[SWS\\_ComM\\_01075\]](#page-36-1) [\[SWS\\_ComM\\_01076\]](#page-36-3) [\[SWS\\_ComM\\_01077\]](#page-37-2) [\[SWS\\_ComM\\_01078\]](#page-37-3) [\[SWS\\_ComM\\_01079\]](#page-37-0) [\[SWS\\_ComM\\_01080\]](#page-37-1) [\[SWS\\_ComM\\_01081\]](#page-38-0)

[\[SWS\\_ComM\\_00990\]](#page-33-3) [\[SWS\\_ComM\\_01063\]](#page-32-2)

[\[SWS\\_ComM\\_00947\]](#page-41-4) [\[SWS\\_ComM\\_00952\]](#page-41-5)

[\[SWS\\_ComM\\_01084\]](#page-40-6)

[\[SWS\\_ComM\\_01064\]](#page-33-4)

4

**Table 6.1: RequirementsTracing**

26 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Requirement Description Satisfied by**

the shutdown target

indicated wakeup

PNCs

The ECU State Manager shall provide a service for the selection of

The Communication Manager shall support synchronous and asynchronous request upon a

The Communication Manager shall support a coordinated release of

<span id="page-25-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-2"></span>**[SRS\_ModeMgm\_-**

**09270]**

**09278]**

**09279]**

<span id="page-26-0"></span>**7 Functional specification**

Rationale for [\[SWS\\_ComM\\_00151\]](#page-26-5):

not be requested by a user.

[\[SWS\\_ComM\\_00083\]](#page-101-2))

[\[SWS\\_ComM\\_91002\]](#page-101-5))

*[ModeMgm\\_09083\)](#page-22-0)*

NM.

since release 2.0.

*[ModeMgm\\_09083\)](#page-22-0)*

*[ModeMgm\\_09083\)](#page-22-0)*

Comment:

The Communication Manager (ComM) module simplifies the resource management for the users, whereat users may be runnable entities, SW-Cs, the BswM (e.g. SW-C

<span id="page-26-3"></span>**[SWS\_ComM\_00867]** dThe ComM shall provide three different Communication Modes. The highest Communication Mode shall be [COMM\\_FULL\\_COMMUNICA-](#page-135-2)[TION](#page-135-2). The lowest Communication Mode shall be [COMM\\_NO\\_COMMUNICATION](#page-135-3).c*[\(SRS\\_-](#page-22-0)*

<span id="page-26-5"></span>**[SWS\_ComM\_00151]** dFor a user it shall only be possible to request the Communication Modes [COMM\\_NO\\_COMMUNICATION](#page-135-3) and [COMM\\_FULL\\_COMMUNICATION](#page-135-2) (see

• The Communication Mode [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) and submodes/sub-states are only necessary for synchronization with AUTOSAR

• The Communication Mode [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_RE-](#page-135-5)[QUEST](#page-135-5) is only necessary to request the lower layer to trigger a wake-up on the network (e.g. Ethernet hardware compliant to [\[2,](#page-15-3) OA TC10]). This mode could

<span id="page-26-4"></span>**[SWS\_ComM\_00868]** dThe Communication Mode [COMM\\_SILENT\\_COMMUNICATION](#page-135-4)

Note: The possibility to request [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) mode is removed

• The ComM module allows querying the Communication Mode requested by a particular user (see ComM\_GetRequestedComMode(), [\[SWS\\_ComM\\_00079\]](#page-100-2)).

• The ComM module allows querying the actual Communication Mode of a channel if the user is assigned to channel(see ComM\_GetCurrentComMode(),

• The ComM module allows querying for the current PNC mode if the user is assigned to a PNC (see ComM\_GetCurrentPNCComMode(),

<span id="page-26-1"></span>**[SWS\_ComM\_00845]** dIn [COMM\\_FULL\\_COMMUNICATION](#page-135-2) mode, the ComM module shall allow transmission and reception on the affected physical channel.c*[\(SRS\\_-](#page-22-0)*

<span id="page-26-2"></span>**[SWS\_ComM\_00846]** dIn [COMM\\_NO\\_COMMUNICATION](#page-135-3) mode, the ComM module shall prevent transmission and reception on the affected physical channel.c*[\(SRS\\_-](#page-22-0)*

27 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

shall only be used for network synchronization.c*[\(SRS\\_ModeMgm\\_09083\)](#page-22-0)*

ComM\_RequestComMode(), [\[SWS\\_ComM\\_00110\]](#page-98-2)).c*[\(SRS\\_ModeMgm\\_09246\)](#page-23-0)*

request via BswM) or DCM (communication needed to diagnostic purpose).

<span id="page-27-0"></span>**[SWS\_ComM\_00686]** dIf at least one of multiple independent user requests demands a higher Communication Mode (see [\[SWS\\_ComM\\_00867\]](#page-26-3) and [\[SWS\\_ComM\\_00868\]](#page-26-4)), the ComM module shall set this higher Communication Mode as the target Communi-

Rationale for [\[SWS\\_ComM\\_00686\]](#page-27-0): ComM coordinates multiple independent user requests according to the "highest wins" strategy: [COMM\\_FULL\\_COMMUNICATION](#page-135-2) Com-

<span id="page-27-2"></span>**[SWS\_ComM\_00500]** dThe ComM module shall not queue user requests. The latest user request of the same user shall overwrite an old user request even if the request is

<span id="page-27-1"></span>**[SWS\_ComM\_00866]** dIf configuration parameter ComMNmVariant=[FULL](#page-167-1)|[LIGHT](#page-167-2)[|](#page-167-3) [NONE](#page-167-3) ([\[ECUC\\_ComM\\_00568\]](#page-167-4)), an DCM\_ActiveDiagnostic indication shall be treated as a [COMM\\_FULL\\_COMMUNICATION](#page-135-2) request for the specified communication channel (see ComM\_DCM\_ActiveDiagnostic(channel), [\[SWS\\_ComM\\_00873\]](#page-117-3)).c*[\(SRS\\_-](#page-22-0)*

Rationale for [\[SWS\\_ComM\\_00866\]](#page-27-1): If more channels needed for diagnostic purpose,

**[SWS\_ComM\_00092]** dThere shall be one Communication Mode target state (evaluated according to [\[SWS\\_ComM\\_00686\]](#page-27-0)) per communication channel. This target mode can differ temporarily from the actual mode controlled by the corresponding Bus

Comment: Mode switching by the corresponding Bus State Manager module takes

<span id="page-27-3"></span>**[SWS\_ComM\_00084]** dThe ComM module shall propagate a call of ComM\_GetCurrentComMode() (see [\[SWS\\_ComM\\_00083\]](#page-101-2)) to the Bus State Manager module(s) for the channel(s) the user are configured to (see also [\[SWS\\_ComM\\_00176\]](#page-101-4)

Rationale for [\[SWS\\_ComM\\_00084\]](#page-27-3): State requests have to be propagated to the corresponding Bus State Manager module since the ComM module does not control the

Comment: This feature is not used by a "normal SW-C" because they don't have knowledge about channels. This feature is necessary for privileged SW-Cs, which (have to)

<span id="page-27-4"></span>**[SWS\_ComM\_00884]** dThe ComM module shall store status if communication for a channel is allowed or not allowed in separate CommunicationAllowed boolean flags for all supported channels. The default value after ComM initialization shall be communi-

<span id="page-27-5"></span>**[SWS\_ComM\_00885]** dStatus changes for communication allowed or not allowed in [\[SWS\\_ComM\\_00884\]](#page-27-4) shall be provided to ComM in [ComM\\_CommunicationAllowed](#page-119-2)

28 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

know about the system topology, e.g. system diagnostic functions.

cation is not allowed, i.e. CommunicationAllowed is set to FALSE.c*()*

[\(<channel>, TRUE|FALSE\)](#page-119-2) ([\[SWS\\_ComM\\_00871\]](#page-119-3)) indications.c*()*

cation Mode.c*[\(SRS\\_ModeMgm\\_09078\)](#page-22-1)*

not finished.c*[\(SRS\\_ModeMgm\\_09246\)](#page-23-0)*

*[ModeMgm\\_09083\)](#page-22-0)*

State Manager module.c*()*

and [\[SWS\\_ComM\\_00798\]](#page-101-3))c*()*

actual bus state.

time and a mode inhibition can be active.

munication Mode overrules [COMM\\_NO\\_COMMUNICATION](#page-135-3).

DCM needs to indicate DCM\_ActiveDiagnostic for each channel.

<span id="page-28-0"></span>**7.1 Partial Network Cluster Management**

ComM users are used to request and release the PNCs.

<span id="page-28-2"></span>**7.1.2 Partial Network Cluster Management Functionality**

in document Guide to Mode Management [\[19\]](#page-16-2).

[\[ECUC\\_ComM\\_00878\]](#page-158-1)).c*[\(SRS\\_ModeMgm\\_09243\)](#page-23-1)*

a maximum of 504 bits.c*[\(SRS\\_ModeMgm\\_09243\)](#page-23-1)*

status of a particular PNC. The bit is called "PNC bit".

to one [ComMPncId](#page-170-1) resides, shall be determined as follows:

keep awake whole busses.

the communication mode of a PNC.

<span id="page-28-1"></span>**7.1.1 Overview**

for a simple mapping.

[\[SWS\\_ComM\\_00908\]](#page-30-8))

The ComM offers users the option to wake and keep awake so-called "partial network cluster" (PNC). A PNC is a (logical) group of ECUs which have to be active at the same time to realize some distributed functionality. If PNC-enabled gateways are used, a PNC can span the whole network (different busses on different topology levels of the network hierarchy). Without the PN functionality, NM messages can only wake and

ComM implements a state machine for each partial network cluster (PNC) to represent

Each PNC has its own state. The state definitions are related to the states of ComM

The status of all PNCs on the nodes of a system channel is exchanged within the

Additional information regarding the partial network cluster functionality can be found

<span id="page-28-4"></span>**[SWS\_ComM\_00910]** dPNC functionality shall only exist if the parameter [ComMPnc-](#page-154-0)[Support](#page-154-0) is set to TRUE. (see [\[ECUC\\_ComM\\_00839\]](#page-154-1)).c*[\(SRS\\_ModeMgm\\_09243\)](#page-23-1)*

<span id="page-28-5"></span>**[SWS\_ComM\_00911]** dEnabling or disabling of the PNC functionality shall be post-build configurable using the parameter ComMPncEnabled (see

Comment: The ComM module notifies the BswM about every state change of the PNC state machine by calling BswM\_ComM\_CurrentPncMode(). (refer to

<span id="page-28-6"></span>**[SWS\_ComM\_00982]** dFor exchanging PNC status information between ComM and Nm, bit vectors shall be used. Such a bit vector is called "PNC bit vector" and contain

Comment: The PNC bit vector is provided as a reference to an array of type uint8 to the ComM within the dedicated APIs. Each bit in the PNC bit vector represents the

<span id="page-28-3"></span>**[SWS\_ComM\_00825]** dThe byteIndex and bitIndex, in which a PNC bit corresponding

29 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

so-called PNC bit vector via a network management message (NM message).

• byteIndex=([ComMPncId](#page-170-1) div 8) - <PNC Vector Offset>

Hint: The value of the PNC bit vector length of the corresponding channel can

Comment: [\[SWS\\_ComM\\_00825\]](#page-28-3) defines only the calculation of the byteIndex and

ComM receives the aggregated state of internal and external PNC requests as PNC bit vector via the callback function ComM\_Nm\_UpdateEIRA(<PNC bit vector of internal

<span id="page-29-0"></span>**[SWS\_ComM\_01060]** dIf ComM\_Nm\_UpdateEIRA(<PNC bit vector of EIRA>) is called, then ComM shall transfer the content of the given PNC bit vector to the EIRA of ComM with respect to the PNC bit vector length configured in NmIf.c*[\(SRS\\_-](#page-23-2)*

Note for [\[SWS\\_ComM\\_01060\]](#page-29-0): It is assumed that one buffer for the EIRA PNC bit vector per PNC is implemented. The length of this buffer should have the maximum length of the configured PNC bit vectors associated with the channels which are referenced by this PNC. For example, if PNC refer to ComMChannel A and ComMChannel B and the PNC bit vector length configured for those channels deviate (ChannelA-PncBitVectorLenth = 10Byte and ChannelB-PncBitVectorLength = 20), then one EIRA

ComM receives the aggregated state of external PNC requests as PNC bit vector per channel via the callback function ComM\_Nm\_UpdateERA(<Channel>, <PNC bit vector

<span id="page-29-1"></span>**[SWS\_ComM\_01061]** dIf the configuration parameter [ComMPncGatewayEnabled](#page-153-0) (see [\[ECUC\\_ComM\\_00887\]](#page-153-1)) is set to TRUE, ComM\_Nm\_UpdateERA(<channel>, <PNC bit vector of ERA>) is called and the parameter [ComMPncGatewayType](#page-164-0) is set for the given channel, then ComM shall transfer the content of the given PNC bit vector to the ERA of ComM with respect to the given channel and the PNC bit vector length

• ComM tranfers the EIRA PNC bit vector provided by Nm in one internal EIRA (see [\[SWS\\_ComM\\_01060\]](#page-29-0)) and each ERA PNC bit vector in one ERA per [ComMChan-](#page-160-1)

• Transferring the content of a PNC bit vector result in the internal EIRA / ERA of ComM by setting the PNC bit in the internal EIRA / ERA to '1' if the corresponding PNC bit in the PNC bit vector is set to '1' or setting the PNC bit in the internal EIRA

/ ERA to '0' if the corresponding PNC bit in the PNC bit vector is set to '0'

30 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

buffer for this PNC shall be available with PNC bit vector length set to 20 byte.

configured in NmIf.c*[\(SRS\\_ModeMgm\\_09248,](#page-23-2) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

be obtained from the configuration of the Network Management module.

• bitIndex=([ComMPncId](#page-170-1) mod 8)

bitIndex, not how it shall be implemented.

*[ModeMgm\\_09248,](#page-23-2) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

[nel](#page-160-1) (see [\[SWS\\_ComM\\_01061\]](#page-29-1))

c*[\(SRS\\_ModeMgm\\_09243\)](#page-23-1)*

and external PNC requests>).

of external PNC requests>).

Note:

<span id="page-30-7"></span>**[SWS\_ComM\_01062]** dThe ComM module shall be able to distribute the status of a particular PNC (result of the PNC state machine) across the assigned ComM channels. Therefore ComM shall forward the aggregated state of internal PNC request per communication channel (e.g. bus or network) as PNC bit vector by calling the API Nm\_UpdateIRA(<channel>, <PNC bit vector of aggregated internal PNC requests>). The IRA PNC bit vector designates the status of the internal PNC requests.c*[\(SRS\\_-](#page-23-2)*

• Internal PNC requests are based on ComM user PNC requests and/or PNC re-

<span id="page-30-1"></span>**[SWS\_ComM\_00953]** dIf the PNC functionality is enabled using the configuration parameter ComMPncEnabled set to TRUE (see [\[ECUC\\_ComM\\_00878\]](#page-158-1)), all actions related to PNC changes shall be executed before the channel related actions (channel

<span id="page-30-3"></span>**[SWS\_ComM\_00909]** dFor every Partial Network Cluster, only one PNC state machine shall be implemented (i.e. one PNC state machine per PNC, independent of the

<span id="page-30-4"></span>**[SWS\_ComM\_00920]** dThe ComM module shall support up to 504 PNC state ma-

<span id="page-30-5"></span>**[SWS\_ComM\_00924]** dThe PNC state machine shall consist of the two main states COMM\_PNC\_FULL\_COMMUNICATION and [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3).c*[\(SRS\\_-](#page-23-3)*

<span id="page-30-2"></span>**[SWS\_ComM\_00907]** dThe PNC main state COMM\_PNC\_FULL\_COMMUNICATION shall consist of the sub states [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4), [COMM\\_PNC\\_READY\\_-](#page-94-5)

<span id="page-30-8"></span>**[SWS\_ComM\_00908]** dEvery state change (listed within the [ComM\\_PncModeType](#page-94-7)), excluding entering of the main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) coming from PowerOff, shall be notified by the API call BswM\_ComM\_CurrentPncMode() with the

<span id="page-30-6"></span>**[SWS\_ComM\_00978]** dState transitions of the PNC state machines in ComM, triggered by a call to ComM\_RequestComMode() shall be executed in the

Comment: Every PNC activation triggers sending of the PNC bit vector n-times, thus it

31 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComM\_MainFunction\_<Channel.ShortName> only.c*[\(SRS\\_ModeMgm\\_09247\)](#page-23-3)*

• The meaning of the PNC bits is defined in [[\[SWS\\_ComM\\_00825\]](#page-28-3)]

*[ModeMgm\\_09248,](#page-23-2) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

quests, due to PNC gateway handling

related actions, see Chapter 7.3).c*[\(SRS\\_ModeMgm\\_09243\)](#page-23-1)*

[SLEEP](#page-94-5) and [COMM\\_PNC\\_REQUESTED](#page-94-6).c*[\(SRS\\_ModeMgm\\_09247\)](#page-23-3)*

entered PNC state.c*[\(SRS\\_ModeMgm\\_09251\)](#page-24-0)*

would increase the busload without debouncing.

amount of [ComMChannel](#page-160-1)s).c*[\(SRS\\_ModeMgm\\_09247\)](#page-23-3)*

<span id="page-30-0"></span>**7.1.3 ComM PNC state machine**

chines.c*[\(SRS\\_ModeMgm\\_09247\)](#page-23-3)*

*[ModeMgm\\_09247\)](#page-23-3)*

Note:

<span id="page-31-2"></span>**[SWS\_ComM\_00972]** dThe trigger "[ComMUser](#page-158-2)" represents a notification about a communication request of a [ComMUser](#page-158-2) by calling the API ComM\_RequestComMode().c

<span id="page-31-1"></span>**[SWS\_ComM\_00987]** dWithin the ComM\_MainFunction\_<Channel.ShortName> of a channel that is mapped to one or more PNCs, the requested state shall be handled in

1. ComM user requests of ComM users mapped to one or more PNCs of that chan-

3. ERA (if the configuration switch [ComMPncGatewayEnabled](#page-153-0) is set to TRUE)

Comment: Requests are handled in main functions of those channels they affect.

according channels.c*[\(SRS\\_ModeMgm\\_09243,](#page-23-1) [SRS\\_ModeMgm\\_09246\)](#page-23-0)*

<span id="page-31-0"></span>**[SWS\_ComM\_00827]** dRegarding "Communication allowed" and mode inhibitions, requests originating from a PNC state machine shall be treated like user requests for the

32 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

2. ComM user requests of ComM users mapped to that channel

*[\(SRS\\_ModeMgm\\_09246\)](#page-23-0)*

c*[\(SRS\\_ModeMgm\\_09243\)](#page-23-1)*

the following order:

nel

4. EIRA

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled =

> ComM\_EcuM\_WakeUpIndication() [ComMSynchronousWakeUp = TRUE] /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

TRUE AND ComMPncGatewayType is set) ] /BswM\_ComM\_CurrentPncMode()

Channel Full Communication Request() Stop ComMPncPrepareSleepTimer ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = NoCom AND (NOT (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND

COMM\_PNC\_FULL\_COMMUNICATION

ComMPncGatewayType is set))] /BswM\_ComM\_CurrentPncMode()

Nm\_UpdateIRA()

/BswM\_ComM\_CurrentPncMode() ComM\_Nm\_Update\_EIRA() [PNC bit

COMM\_PNC\_READY\_SLEEP COMM\_PNC\_PREPARE\_SLEEP

ComM\_Nm\_UpdateEIRA() [PNC bit

/BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

/BswM\_ComM\_CurrentPncMode() Stop ComMPncPrepareSleepTimer

Nm\_UpdateIRA()

Release Channel Full Communication Request

within EIRA = 0]

within EIRA = 1]

COMM\_PNC\_REQUESTED

ComM\_Nm\_Update\_EIRA() [PNC bit within EIRA = 1]

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ] /BswM\_ComM\_CurrentPncMode()

Channel Full Communication Request()

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ] /BswM\_ComM\_CurrentPncMode()

Nm\_UpdateIRA()

*[ModeMgm\\_09278\)](#page-25-0)*

Channel Full Communication Request()

Nm\_UpdateIRA()

COMM\_PNC\_NO\_COMMUNICATION

ComM\_EcuM\_PNCWakeUpIndication() /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

<span id="page-32-3"></span>PowerOff

**Figure 7.1: PNC State Machine**

<span id="page-32-1"></span>**[SWS\_ComM\_00926]** dThe PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) shall

The main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) is the target state as long as the

<span id="page-32-2"></span>**[SWS\_ComM\_01063]** dIf the API ComM\_EcuM\_WakeUpIndication() is called in PNC state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3), the configuration switch [ComMSyn](#page-155-0)[chronousWakeUp](#page-155-0) is set to TRUE (see [\[ECUC\\_ComM\\_00695\]](#page-155-1)) and for all PNCs that reference at least one [ComMChannel](#page-160-1) via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)), the PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) shall be left and the PNC sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4) shall be entered.c*[\(SRS\\_-](#page-25-0)*

33 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-32-0"></span>**7.1.3.1 Behavior in PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3)**

be the default PNC state from power off.c*[\(SRS\\_ModeMgm\\_09243\)](#page-23-1)*

PNC is neither requested ECU internally nor requested externally.

AUTOSAR CP R23-11

ComMPncPrepareSleepTimer [expired]

/BswM\_ComM\_CurrentPncMode()

<span id="page-33-3"></span>**[SWS\_ComM\_00990]** dIf the API ComM\_EcuM\_WakeUpIndication() is called in PNC state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3), and the configuration switch [ComMSyn](#page-155-0)[chronousWakeUp](#page-155-0) is set to FALSE, the PNC main state [COMM\\_PNC\\_NO\\_COMMUNICA-](#page-94-3)

Comment: In case of asynchronous wake up, the PNC state shall stay in [COMM\\_PNC\\_-](#page-94-3) [NO\\_COMMUNICATION](#page-94-3) until the PNC request is received (PNC bit in EIRA is set to '1').

<span id="page-33-4"></span>**[SWS\_ComM\_01064]** dIf the API ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see [\[SWS\\_ComM\\_91001\]](#page-118-3)) is called in PNC state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) and the indicated PNC reference at least one [ComMChannel](#page-160-1) via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)), the PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) shall be left and the PNC sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4) shall be entered.c

<span id="page-33-0"></span>**[SWS\_ComM\_00932]** dWhen at least one [ComMUser](#page-158-2) assigned to this PNC requests "Full Communication" in PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3), this state shall be left and the sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) of the main state COMM\_PNC\_-

<span id="page-33-1"></span>**[SWS\_ComM\_01065]** dWhen in main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) at least one PNC bit representing this PNC in EIRA changes to '1' and this PNC reference at least one [ComMChannel](#page-160-1) via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)), the main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) shall be left and the [COMM\\_PNC\\_-](#page-94-5)

<span id="page-33-2"></span>**[SWS\_ComM\_01066]** dWhen in main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) at least one PNC bit representing this PNC in ERAn changes to '1', then the main state [COMM\\_-](#page-94-3) [PNC\\_NO\\_COMMUNICATION](#page-94-3) shall be left and the sub state [COMM\\_PNC\\_REQUESTED](#page-94-6)

• the parameter [ComMPncGatewayEnabled](#page-153-0) (see [\[ECUC\\_ComM\\_00887\]](#page-153-1)) is set

• this PNC references at least one channel via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) and all referenced channels have the [ComMPncGate-](#page-164-0)

Note: All the channels shall have GW type set which are referred by the PNC irrespective of the type of the reference i.e [ComMChannelPerPnc](#page-171-0) or [ComMChannelPerTx-](#page-171-2)

34 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

FULL\_COMMUNICATION shall be entered.c*[\(SRS\\_ModeMgm\\_09246\)](#page-23-0)*

[READY\\_SLEEP](#page-94-5) shall be entered.c*[\(SRS\\_ModeMgm\\_09248\)](#page-23-2)*

**7.1.3.1.1 PNC gateway related requirements**

shall be entered under the following conditions:

c*[\(SRS\\_ModeMgm\\_09257,](#page-24-2) [SRS\\_ModeMgm\\_09270\)](#page-25-1)*

[TION](#page-94-3) shall be the current state.c*[\(SRS\\_ModeMgm\\_09278\)](#page-25-0)*

*[\(SRS\\_ModeMgm\\_09278\)](#page-25-0)*

to TRUE

[OnlyPnc](#page-171-2).

[wayType](#page-164-0) set

<span id="page-34-0"></span>**7.1.3.2 On entry of PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) from**

Note: After switching on the power supply, main state [COMM\\_PNC\\_NO\\_COMMUNICA-](#page-94-3)

<span id="page-34-3"></span>**[SWS\_ComM\_00929]** dAs long as a specific PNC is in state COMM\_PNC\_FULL\_COM-MUNICATION all [ComMChannel](#page-160-1)s which are referenced by this PNC via [ComMChan](#page-171-0)[nelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) shall be in [COMM\\_FULL\\_COMMUNICATION](#page-135-2).c

<span id="page-34-6"></span>**[SWS\_ComM\_01067]** dWhen entering the PNC sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) from COMM\_PNC\_NO\_COM or [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4), this PNC reference at least one [ComMChannel](#page-160-1) via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) and ComMPncWakeupSleepRequestEnabled of this PNC is set to TRUE, BswM\_ComM\_CurrentPNCMode shall be called with [COMM\\_PNC\\_REQUESTED\\_-](#page-94-8) [WITH\\_WAKEUP\\_REQUEST](#page-94-8), instead of calling BswM\_ComM\_CurrentPNCMode with

Note: Notification towards the BswM with [COMM\\_PNC\\_REQUESTED\\_WITH\\_WAKEUP\\_-](#page-94-8) [REQUEST](#page-94-8) is used for Ethernet switch port switching to trigger a wake-up on the network

<span id="page-34-5"></span>**[SWS\_ComM\_01068]** dWhen entering the PNC sub state [COMM\\_PNC\\_REQUESTED](#page-94-6), then the ComM module shall set the PNC bit with value '1' of the PNC bit representing this PNC within the IRA and forward the aggregated internal PNC requests to each channel which is referenced this PNC by calling Nm\_UpdateIRA(<channel>, <IRA>)

• [ComMPncGatewayType](#page-164-0) is not set on any of the [ComMChannel](#page-160-1)s referenced by

<span id="page-34-4"></span>**[SWS\_ComM\_01069]** dEvery time the sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) is entered from other states, ComM shall request [COMM\\_FULL\\_COMMUNICATION](#page-135-2) for all configured ComM channels which are referenced by this PNC via parameter [ComM-](#page-171-0)[ChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) and where [ComMWakeupSleepRe](#page-164-1)[questEnabled](#page-164-1) is set to FALSE or not available, even if the channel is already re-

35 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

where the used Ethernet hardware is compatible to the OA TC10 (see [\[2\]](#page-15-3))

<span id="page-34-1"></span>**7.1.3.3 Behavior in PNC main state COMM\_PNC\_FULL\_COMMUNICATION**

[TION](#page-94-3) is entered from PowerOff (see [\[SWS\\_ComM\\_00926\]](#page-32-1))

<span id="page-34-2"></span>**7.1.3.4 On entry of PNC sub state [COMM\\_PNC\\_REQUESTED](#page-94-6)**

[COMM\\_PNC\\_REQUESTED](#page-94-6).c*[\(SRS\\_ModeMgm\\_09268\)](#page-24-3)*

• [ComMPncGatewayEnabled](#page-153-0) is set to FALSE

under either of the following conditions:

this PNC

c*[\(SRS\\_ModeMgm\\_09248\)](#page-23-2)*

quested.c*[\(SRS\\_ModeMgm\\_00049\)](#page-22-2)*

**PowerOff**

*[\(SRS\\_ModeMgm\\_00049\)](#page-22-2)*

<span id="page-35-4"></span>**[SWS\_ComM\_01070]** dEvery time the sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) is entered from COMM\_PNC\_NO\_COM or [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4), ComM shall request [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_REQUEST](#page-135-5) for all configured ComM channels which are referenced by this PNC via parameter [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) and where [ComMWakeupSleepRequestEnabled](#page-164-1) is set to

<span id="page-35-1"></span>**[SWS\_ComM\_01071]** dEvery time the sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) is entered from [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5), ComM shall request [COMM\\_FULL\\_COMMUNICATION](#page-135-2) for all configured ComM channels which are referenced by this PNC via parameter [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) and where [ComMWakeupSleep-](#page-164-1)[RequestEnabled](#page-164-1) is set to TRUE, even if the channel is already requested.c*[\(SRS\\_-](#page-24-3)*

Comment on [\[SWS\\_ComM\\_01071\]](#page-35-1): Entering from [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) should not result in a wake-up on the network, since the PNC is already requested remotely

<span id="page-35-2"></span>**[SWS\_ComM\_01072]** dWhen entering the PNC sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) and [ComMPncGatewayEnabled](#page-153-0) is set to TRUE, then ComM shall set the PNC bit with value '1' of the PNC bit representing this PNC within the IRA on all referenced [ComM-](#page-160-1)[Channel](#page-160-1)s where [ComMPncGatewayType](#page-164-0) is set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2) and forward the aggregated internal PNC request accordingly to those [ComMChan](#page-160-1)[nel](#page-160-1)s by calling Nm\_UpdateIRA(<channel>, <IRA>)c*[\(SRS\\_ModeMgm\\_09270,](#page-25-1) [SRS\\_-](#page-23-2)*

**[SWS\_ComM\_00938]** dWhen all [ComMUser](#page-158-2)s assigned to this PNC request "No Communication", the sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) shall be left and the sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) shall be entered, if [ComMPncGatewayEnabled](#page-153-0) is set to FALSE or [ComMPncGatewayType](#page-164-0) is not set on all channels which are referenced by

Note: As long as at least one [ComMUser](#page-158-2) assigned to this PNC requests "Full Communication", [COMM\\_PNC\\_REQUESTED](#page-94-6) will be the current PNC state. Please refer to the

<span id="page-35-3"></span>**[SWS\_ComM\_01073]** dIn sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) when [ComMPncGate](#page-153-0)[wayEnabled](#page-153-0) is set to FALSE and at least one [ComMUser](#page-158-2) assigned to a specific PNC requests "Full Communication", then ComM shall request [COMM\\_FULL\\_COMMU-](#page-135-2)[NICATION](#page-135-2) of those [ComMChannel](#page-160-1)s which are referenced via [ComMChannelPerTx-](#page-171-2)

36 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[OnlyPnc](#page-171-2) by this PNC.c*[\(SRS\\_ModeMgm\\_09270,](#page-25-1) [SRS\\_ModeMgm\\_09256\)](#page-24-4)*

TRUE, even if the channel is already requested.c*[\(SRS\\_ModeMgm\\_09268\)](#page-24-3)*

*[ModeMgm\\_09268,](#page-24-3) [SRS\\_ModeMgm\\_00049\)](#page-22-2)*

**7.1.3.4.1 PNC gateway related requirements**

<span id="page-35-0"></span>**7.1.3.5 Behavior in PNC sub state [COMM\\_PNC\\_REQUESTED](#page-94-6)**

by another ECU

*[ModeMgm\\_09248\)](#page-23-2)*

this PNC.c*()*

following requirements.

<span id="page-36-2"></span>**[SWS\_ComM\_01074]** dIn sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) when [ComMPncGate](#page-153-0)[wayEnabled](#page-153-0) is set to FALSE and all [ComMUser](#page-158-2)s assigned to a specific PNC requests "No Communication", then ComM shall request [COMM\\_NO\\_COMMUNICATION](#page-135-3) of those [ComMChannel](#page-160-1)s which are referenced via [ComMChannelPerTxOnlyPnc](#page-171-2) by

<span id="page-36-0"></span>**[SWS\_ComM\_00991]** dThe sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) shall be left and the sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) shall be entered under the following conditions:

• at least one [ComMChannel](#page-160-1) is referenced via [ComMChannelPerPnc](#page-171-0) (see

• all [ComMChannel](#page-160-1)s referenced by this PNC have [ComMPncGatewayType](#page-164-0) param-

<span id="page-36-1"></span>**[SWS\_ComM\_01075]** dThe sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) shall be left and the sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) shall be entered under the following conditions:

• all [ComMChannel](#page-160-1)s referenced by this PNC have [ComMPncGatewayType](#page-164-0) param-

<span id="page-36-3"></span>**[SWS\_ComM\_01076]** dIn sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) when [ComMPncGate](#page-153-0)[wayEnabled](#page-153-0) is set to TRUE and at least one [ComMUser](#page-158-2) assigned to a specific PNC requests "Full Communication", then ComM shall set the PNC bit representing this

• which have [ComMPncGatewayType](#page-164-0) parameter set to [COMM\\_GATEWAY\\_TYPE\\_-](#page-164-3)

• referenced either via [ComMChannelPerPnc](#page-171-0) or via [ComMChannelPerTxOn-](#page-171-2)

and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>).c*[\(SRS\\_-](#page-25-1)*

37 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• all [ComMUser](#page-158-2)s assigned to this PNC request "No Communication"

• the parameter [ComMPncGatewayEnabled](#page-153-0) is set to TRUE

specific PNC to value '1' within the IRA of those [ComMChannel](#page-160-1)s

• all [ComMUser](#page-158-2)s assigned to this PNC request "No Communication"

• the parameter [ComMPncGatewayEnabled](#page-153-0) is set to TRUE

• the PNC bit representing this PNC equals to '0' in ERAn

this PNC.c*[\(SRS\\_ModeMgm\\_09270,](#page-25-1) [SRS\\_ModeMgm\\_09256\)](#page-24-4)*

**7.1.3.5.1 PNC gateway related requirements**

[\[ECUC\\_ComM\\_00880\]](#page-171-1)) by this PNC

c*[\(SRS\\_ModeMgm\\_09246,](#page-23-0) [SRS\\_ModeMgm\\_09270\)](#page-25-1)*

c*[\(SRS\\_ModeMgm\\_09246,](#page-23-0) [SRS\\_ModeMgm\\_09270\)](#page-25-1)*

eter set

eter NOT set

[PASSIVE](#page-164-3) and

[lyPnc](#page-171-2) by this PNC,

*[ModeMgm\\_09270,](#page-25-1) [SRS\\_ModeMgm\\_09256\)](#page-24-4)*

<span id="page-37-2"></span>**[SWS\_ComM\_01077]** dIn sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) when [ComMPncGate](#page-153-0)[wayEnabled](#page-153-0) is set to TRUE and the PNC bit representing a specific PNC equals to '1' in at least one ERA, whose corresponding [ComMChannel](#page-160-1) has the [ComMPncGateway-](#page-164-0)[Type](#page-164-0) parameter set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2), then ComM shall set the PNC bit representing this specific PNC to value '1' within the IRA of those [ComMChannel](#page-160-1)s

• which have [ComMPncGatewayType](#page-164-0) parameter set to [COMM\\_GATEWAY\\_TYPE\\_-](#page-164-3)

• referenced via [ComMChannelPerPnc](#page-171-0) or via [ComMChannelPerTxOnlyPnc](#page-171-2) by

and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>).c*[\(SRS\\_-](#page-25-1)*

<span id="page-37-3"></span>**[SWS\_ComM\_01078]** dIn sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) when [ComMPncGate](#page-153-0)[wayEnabled](#page-153-0) is set to TRUE and at least one [ComMUser](#page-158-2) assigned to a specific PNC requests "Full Communication", then ComM shall request [COMM\\_FULL\\_COMMUNICA-](#page-135-2)[TION](#page-135-2) of those [ComMChannel](#page-160-1)s which are referenced via [ComMChannelPerTxOn-](#page-171-2)

<span id="page-37-0"></span>**[SWS\_ComM\_01079]** dIn sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) when [ComMPncGate-](#page-153-0)

• all [ComMUser](#page-158-2)s assigned to a specific PNC request "No Communication" and

then ComM shall set the PNC bit representing this specific PNC to value '0' within

• the PNC bit representing this specific PNC equals to '0' in ERAn, whose corresponding [ComMChannel](#page-160-1) has the [ComMPncGatewayType](#page-164-0) parameter set to

• which have [ComMPncGatewayType](#page-164-0) parameter set to [COMM\\_GATEWAY\\_TYPE\\_-](#page-164-3)

• which are referenced via [ComMChannelPerPnc](#page-171-0) or via [ComMChannelPerTxOn-](#page-171-2)

and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>).c*[\(SRS\\_-](#page-25-1)*

<span id="page-37-1"></span>**[SWS\_ComM\_01080]** dIn sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) when [ComMPncGate-](#page-153-0)

• all [ComMUser](#page-158-2)s assigned to a specific PNC request "No Communication" and

then ComM shall set the PNC bit representing this specific PNC to value '0' within

38 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• the [ComMChannel](#page-160-1)s which are referenced by this PNC have the [ComMPncGate-](#page-164-0)

*[ModeMgm\\_09270,](#page-25-1) [SRS\\_ModeMgm\\_09256,](#page-24-4) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

[lyPnc](#page-171-2) by this PNC.c*[\(SRS\\_ModeMgm\\_09270,](#page-25-1) [SRS\\_ModeMgm\\_09256\)](#page-24-4)*

[PASSIVE](#page-164-3) and

[wayEnabled](#page-153-0) is set to TRUE, if

the IRA of those [ComMChannel](#page-160-1)s

[lyPnc](#page-171-2) by this PNC,

[wayEnabled](#page-153-0) is set to TRUE, if

[wayType](#page-164-0) parameter not set,

[PASSIVE](#page-164-3) and

*[ModeMgm\\_09270,](#page-25-1) [SRS\\_ModeMgm\\_09256\)](#page-24-4)*

[COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2),

this PNC,

the IRA of all [ComMChannel](#page-160-1)s which are referenced by this PNC and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>)c*[\(SRS\\_ModeMgm\\_09270,](#page-25-1)*

<span id="page-38-0"></span>**[SWS\_ComM\_01081]** dIn sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) when [ComMPncGate](#page-153-0)[wayEnabled](#page-153-0) is set to TRUE and all [ComMUser](#page-158-2)s assigned to a specific PNC request "No Communication", then ComM shall request [COMM\\_NO\\_COMMUNICATION](#page-135-3) of those [ComMChannel](#page-160-1)s which are referenced via [ComMChannelPerTxOnlyPnc](#page-171-2) by this PNC.c*[\(SRS\\_ModeMgm\\_09270,](#page-25-1) [SRS\\_ModeMgm\\_09256,](#page-24-4) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

<span id="page-38-1"></span>**[SWS\_ComM\_01082]** dWhen a request to forward a synchronized PNC shutdown has been indicated via a call of ComM\_Nm\_ForwardSynchronizedPncShutdown(<channel>, <PNC bit vector>) in

• all corresponding PNC bits are set to '0' in ERAn of all channels which are referenced by this PNC via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) where the channel attribute [ComMPncGatewayType](#page-164-0) is set to [COMM\\_GATEWAY\\_-](#page-164-2)

• the indicated channel of the ComM\_Nm\_ForwardSynchronizedPncShutdown call is assigned to this PNC and the PNC is indicated for a shutdown (PNC bit set to

• the indicated channel has [ComMPncGatewayType](#page-164-0) set to [COMM\\_GATEWAY\\_-](#page-164-3) [TYPE\\_PASSIVE](#page-164-3) and the channel is referenced via [ComMChannelPerPnc](#page-171-0) (see

• ComM shall set the ERA bit to '0' of this PNC in the ERA of all channels which are referenced by this PNC via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) where the channel attribute [ComMPncGatewayType](#page-164-0) is set to [COMM\\_GATEWAY\\_-](#page-164-3)

• ComM shall call Nm\_RequestSynchronizedPncShutdown (<channel>, <PncId>) for each <channel> with <PncId> of the current handled PNC, where [ComMP](#page-164-0)[ncGatewayType](#page-164-0) is set to "[COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2)" and the channel is

• The sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) shall be left and the sub state [COMM\\_-](#page-94-5)

39 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

referenced via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1))

sub-state [COMM\\_PNC\\_REQUESTED](#page-94-6) and all following conditions apply:

• [ComMSynchronizedPncShutdownEnabled](#page-154-2) is set to TRUE,

then the ComM module shall perform the following actions:

[PNC\\_READY\\_SLEEP](#page-94-5) shall be entered

• all ComM users assigned to this PNC request "No Com",

*[SRS\\_ModeMgm\\_09256,](#page-24-4) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

[TYPE\\_ACTIVE](#page-164-2),

'1' in the given PNC bit vector),

[\[ECUC\\_ComM\\_00880\]](#page-171-1)),

[TYPE\\_PASSIVE](#page-164-3)

c*[\(SRS\\_ModeMgm\\_09269\)](#page-24-5)*

Comment on [[\[SWS\\_ComM\\_01082\]](#page-38-1)]:

• Every time an intermediate PNC coordinator (PNC coordinator which have at least one [ComMChannel](#page-160-1) with [ComMPncGatewayType](#page-164-0) set to [COMM\\_GATEWAY\\_-](#page-164-3) [TYPE\\_PASSIVE](#page-164-3)) receive a Nm frame as PN shutdown message from the toplevel PNC coordinator, ComM shall immediately release the PNC, forward the PNC bit vector of the PN shutdown message and request a synchronized PNC shutdown (request to transmit a PN shutdown message) on those [ComMChan](#page-160-1)[nel](#page-160-1)s which are are assigned to the affected PNC and where [ComMPncGate-](#page-164-0)

• ComM has to ensure that the procedure upon the reception of Nm frame as PN shutdown message has to be performed as fast as possible, to minimize the delay

• The forwarding of a synchronized PNC shutdown is not performed if a local user has indicated to request the affected PNC, or a PNC request was received via a ComM channel with [ComMPncGatewayType](#page-164-0) set to [COMM\\_GATEWAY\\_TYPE\\_-](#page-164-2) [ACTIVE](#page-164-2). The request for a PNC either local requested or remotely requested

• Synchronized PNC shutdown handling is only performed if the indicated PNCs

<span id="page-39-1"></span>**[SWS\_ComM\_01097]** dIf a request to forward a synchronized PNC shutdown has been indicated via a call of ComM\_Nm\_ForwardSynchronizedPncShutdown(<channel>) for this PNC, the PNC is qualified to be released and the precondition to forward the synchronized PNC request are not fulfilled (see [\[SWS\\_ComM\\_01082\]](#page-38-1)), then the ComM module shall reject to perform the forwarding of a synchronized PNC shutdown and if [ComMPncNmRequest](#page-168-0) is set to TRUE, then ComM shall request the network again by invoking Nm\_NetworkRequest for all [ComMChannel](#page-160-1)s which are assigned to this PNC, even though the current state of an affected channel is already "Full communication"c

<span id="page-39-0"></span>**[SWS\_ComM\_01083]** dIf [ComMSynchronizedPncShutdownEnabled](#page-154-2) is set to TRUE and [ComMPncGatewayType](#page-164-0) set to [COMM\\_GATEWAY\\_-](#page-164-2) [TYPE\\_ACTIVE](#page-164-2) on all ComM channels assigned to this PNC, the API Nm\_RequestSynchronizedPncShutdown (<channel>, <PncId>) shall be called, whereat <channel> represent the current handled [ComMChannel](#page-160-1) and <PncId> the

• The channel is referenced via [ComMChannelPerPnc](#page-171-0) (see

Comment on [\[SWS\\_ComM\\_01083\]](#page-39-0): Everytime a PNC is released, synchronized PNC shutdown is configured and the ECU act as a top-level PNC coordinator for this PNC, a

40 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• all [ComMUser](#page-158-2)s assigned to this PNC request "No Communication"

[wayType](#page-164-0) is set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2)

always overrule a request for a synchronized PNC shutdown.

(given within the PNC bit vector) reside in [COMM\\_PNC\\_REQUESTED](#page-94-6)

of the synchronized PNC shutdown

[ComMPncId](#page-170-1) of this PNC under the following conditions:

• corresponding PNC bit in ERAn is equal to "0"

[\[ECUC\\_ComM\\_00880\]](#page-171-1)) by this PNC

c*[\(SRS\\_ModeMgm\\_09269,](#page-24-5) [SRS\\_ModeMgm\\_09249\)](#page-23-4)*

*[\(SRS\\_ModeMgm\\_09269\)](#page-24-5)*

PN shutdown message has to be transmitted on the affected [ComMChannel](#page-160-1)s. Therefore ComM forward the PNC bit vector regarding the detection of a released PNC to NmIf by calling Nm\_RequestSynchronizedPncShutdown for each [ComMChannel](#page-160-1) the PNC is assigned to. NmIf is forwarding the call to the affected <Bus>Nm. The PN

<span id="page-40-6"></span>**[SWS\_ComM\_01084]** dIn sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) if ComM0PncVectorAvoidance is set to TRUE and all PNC bits in the calculated IRA of a [ComMChannel](#page-160-1) referenced via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) are set to '0', the ComM module shall release this [ComMChannel](#page-160-1). As soon as at least one bit in the IRA changes back to '1' again, the ComM module shall request this

Comment on [\[SWS\\_ComM\\_01084\]](#page-40-6): As long as a PNC is requested remotely (i.e. at least one PNC bit within ERAn assigned to this PNC equals '1') and the configuration switch [ComMPncGatewayEnabled](#page-153-0) is set to TRUE, [COMM\\_PNC\\_REQUESTED](#page-94-6) will be the

<span id="page-40-5"></span>**[SWS\_ComM\_01085]** dWhen entering the PNC sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) from [COMM\\_PNC\\_REQUESTED](#page-94-6), then the PNC bit representing this PNC within the IRA shall be set to value '0' and the aggregated internal PNC requests shall be forwarded to each channel which is referenced by this PNC by calling Nm\_UpdateIRA(<channel>,

<span id="page-40-2"></span>**[SWS\_ComM\_01086]** dWhen entering the PNC sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) from [COMM\\_PNC\\_REQUESTED](#page-94-6), ComM shall release the [COMM\\_FULL\\_COMMUNICATION](#page-135-2) request for all configured ComM channels referenced via [ComMChannelPerPnc](#page-171-0) (see

As long as the PNC is requested (i.e. the PNC bit representing this PNC within EIRA equals '1') and no [ComMUser](#page-158-2) assigned to this PNC requests "Full Communication",

<span id="page-40-4"></span>**[SWS\_ComM\_00940]** dIf the PNC is released (i.e. the PNC bit representing this PNC within EIRA equals '0'), the sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) shall be left and the sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4) shall be entered.c*[\(SRS\\_ModeMgm\\_09248\)](#page-23-2)*

<span id="page-40-3"></span>**[SWS\_ComM\_01087]** dThe sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) shall be left and the sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) shall be entered if at least one [ComMUser](#page-158-2) assigned to this PNC requests "Full Communication".c*[\(SRS\\_ModeMgm\\_09246,](#page-23-0) [SRS\\_-](#page-23-3)*

41 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

shutdown message is transmitted within the <Bus>Nm\_Mainfunction.

[ComMChannel](#page-160-1) again.c*[\(SRS\\_ModeMgm\\_09270,](#page-25-1) [SRS\\_ModeMgm\\_09256\)](#page-24-4)*

<span id="page-40-0"></span>**7.1.3.6 On entry PNC sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5)**

<IRA>)c*[\(SRS\\_ModeMgm\\_09248,](#page-23-2) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

[\[ECUC\\_ComM\\_00880\]](#page-171-1)) by this PNCc*[\(SRS\\_ModeMgm\\_00049\)](#page-22-2)*

<span id="page-40-1"></span>**7.1.3.7 Behavior in PNC sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5)**

[COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) will be the current state.

*[ModeMgm\\_09247,](#page-23-3) [SRS\\_ModeMgm\\_09248\)](#page-23-2)*

current PNC state.

**7.1.3.7.1 PNC gateway related requirement**

under the following conditions:

to TRUE,

[wayType](#page-164-0) set

c*[\(SRS\\_ModeMgm\\_09248\)](#page-23-2)*

[SLEEP](#page-94-4) will be the current state.

entered.c*[\(SRS\\_ModeMgm\\_09279\)](#page-25-2)*

*[09246\)](#page-23-0)*

<span id="page-41-3"></span>**[SWS\_ComM\_01088]** dWhen in sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) at least one PNC bit representing this PNC in ERAn changes to '1', the sub state [COMM\\_PNC\\_-](#page-94-5) [READY\\_SLEEP](#page-94-5) shall be left and the sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) shall be entered

• the parameter [ComMPncGatewayEnabled](#page-153-0) (see [\[ECUC\\_ComM\\_00887\]](#page-153-1)) is set

• this PNC references at least one channel via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) and the referenced channels have the [ComMPncGate-](#page-164-0)

<span id="page-41-5"></span>**[SWS\_ComM\_00952]** dIf the sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4) is entered, the timer [ComMPncPrepareSleepTimer](#page-153-2) (see [\[ECUC\\_ComM\\_00841\]](#page-153-3)) shall be started

As long as the timer [ComMPncPrepareSleepTimer](#page-153-2) (see [\[ECUC\\_ComM\\_00841\]](#page-153-3)) is running and no changes in [ComMUser](#page-158-2), EIRA or ERAn occur, [COMM\\_PNC\\_PREPARE\\_-](#page-94-4)

<span id="page-41-4"></span>**[SWS\_ComM\_00947]** dWhen the timer [ComMPncPrepareSleepTimer](#page-153-2) (see [\[ECUC\\_ComM\\_00841\]](#page-153-3)) expires, the PNC sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4) shall be left and the PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) shall be

<span id="page-41-2"></span>**[SWS\_ComM\_00948]** dWhen in [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4) at least one [ComMUser](#page-158-2) assigned to this PNC requests "Full Communication", the [COMM\\_PNC\\_PREPARE\\_-](#page-94-4) [SLEEP](#page-94-4) state shall be left. The timer [ComMPncPrepareSleepTimer](#page-153-2) shall be stopped and the sub state [COMM\\_PNC\\_REQUESTED](#page-94-6) state shall be entered.c*[\(SRS\\_ModeMgm\\_-](#page-23-0)*

**[SWS\_ComM\_00950]** dWhen in [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4) the PNC bit representing this PNC within EIRA changes to '1' and this PNC references at least one channel via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)), the sub state [COMM\\_PNC\\_-](#page-94-4) [PREPARE\\_SLEEP](#page-94-4) shall be left. The timer [ComMPncPrepareSleepTimer](#page-153-2) shall be

42 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

stopped and the sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5) shall be entered.c*()*

<span id="page-41-0"></span>**7.1.3.8 On entry of PNC sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4)**

<span id="page-41-1"></span>**7.1.3.9 Behavior in PNC sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4)**

with the configured initial value.c*[\(SRS\\_ModeMgm\\_09279\)](#page-25-2)*

**7.1.3.9.1 PNC gateway related requirements**

to TRUE,

[wayType](#page-164-0) set

<span id="page-42-0"></span>**7.1.4 PNC Gateway**

c*[\(SRS\\_ModeMgm\\_09248\)](#page-23-2)*

multiple physical channels.)

mapping, see [Figure](#page-43-1) [7.2\)](#page-43-1).

state as the gateway.

of active).

<span id="page-42-1"></span>**[SWS\_ComM\_01089]** dWhen in sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-94-4) at least one PNC bit representing this PNC in ERAn changes to '1', then sub state [COMM\\_PNC\\_-](#page-94-4) [PREPARE\\_SLEEP](#page-94-4) shall be left, [COMM\\_PNC\\_REQUESTED](#page-94-6) shall be entered and timer [ComMPncPrepareSleepTimer](#page-153-2) shall be stopped under the following conditions:

• the parameter [ComMPncGatewayEnabled](#page-153-0) (see [\[ECUC\\_ComM\\_00887\]](#page-153-1)) is set

• this PNC references at least one channel via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) and the referenced channels have the [ComMPncGate-](#page-164-0)

The PNC Gateway feature is used to span (logical) partial network clusters across bus / communication channel boundaries, "gatewaying" PNC requests from one bus/network to the others. (Therefore, for a PNC gateway to exist, it needs to be connected to

To do so, the PNC gateway configuration contains information for each PNC which physical channels are required to reach all members of that PNC (PNC-to-channel-

The PNC gateway collects PNC requests from all of its multiple active channels (which are called active since it actively keeps them awake, if required) and aggregates them. The PNC gateway sends the aggregated PNC state in the network to all its active channels, which causes all nodes to have the same view on the global PNC request

If the PNC gateway is not the topmost PNC gateway in the network hierarchy, the PNC gateway will also send the aggregated PNC request state of all subordinate nodes, plus its own internal request state, to its superior PNC coordinator, which is connected via the so-called "passive" channel (which is called passive because it's the opposite

The superior PNC coordinators will aggregate the subordinate coordinators' PNC request states, so the top level coordinator will know about all active PNC requests in the

Subordinate PNC coordinators forward the PNC request information received on their passive channel to their active channels to distribute the top level coordinators holistic view of the PNC request state to all leaf nodes in the logical hierarchy, so every node

43 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

network, and send that info to the subordinate nodes.

in the system is on the same page regarding the PNC request state.

ComM

PNC Gateway

Bus X Bus Y

A PNC coordinator must never aggregate and send back the information received via its passive channel in order not to create an endless mirroring loop of "phantom PNC

ECU

PNC1

PNC3

<span id="page-43-1"></span>**Figure 7.2: PNC-to-channel-mapping**

The PNC to channel mapping is provided statically by configuration. Additionally, the optional feature Dynamic PNC-to-channel-mapping (see chapter [7.5\)](#page-75-0) could be used to

Note that when PNC Gateway is active and even if a PNC is only assigned to one channel, coordination might occur when request comes in from another channel where PNC is not assigned to. This is intended as there might be only PNC-requestor on the

Comment: When a Partial Network is assigned to more than one [ComMChannel](#page-160-1) than this PNC is coordinated either on all affected [ComMChannel](#page-160-1)s or not at all (see [\[20,](#page-16-3)

Note: If PNCs are assigned to different [ComMChannel](#page-160-1)s and those [ComMChannel](#page-160-1)s are not coordinated by a PNC gateway, then the network topology and communication design has to ensure, that the affected [ComMChannel](#page-160-1)s are requested and released to the same point in time. If PNCs are used, an application should not care about [ComMChannel](#page-160-1) states, and additionally, ComM will not take care about [ComMChannel](#page-160-1) states for this use case, since the PNC coordination for those [ComMChannel](#page-160-1)s is not performed. Or in other words, if a PNC is requested (passively) then also all referenced [ComMChannel](#page-160-1)s shall be requested (passively), because an application expects that all [ComMChannel](#page-160-1)s assigned to this PNCs reside in [COMM\\_FULL\\_COMMUNICATION](#page-135-2).

[Figure](#page-44-2) [7.3](#page-44-2) depict an example for a PNC gateway (Node2) with not coordinated [ComM-](#page-160-1)

44 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

other channel which is not interested in being kept awake by this PNC.

<span id="page-43-0"></span>**7.1.4.1 Support for not coordinated PNCs assigned to multiple channels**

ECU

PNC 1 PNC 2 PNC 3 (…)

extend the PNC-to-channel mapping during run-time.

Bus X x x

System Template] [constr\_5094]).

[Channel](#page-160-1)s

Bus Y x x

requests".

(…)

AUTOSAR CP R23-11

ECU

ECU

PNC1

PNC2

AUTOSAR CP R23-11

<sup>N</sup> ComMPncGatewayType

NOT set

Node4 [PNC1, PNC2]

Ch1 N

ComMPncGatewayType set

Node2 [PNC1, PNC2]

Node3 [PNC1, PNC2]

Ch1 N

Ch1

N Ch2

N

to PASSIVE

**Figure 7.3: Example for a PNC gateway with not coordinated [ComMChannel](#page-160-1)s (see Node2)**

Note: Even if the configuration parameter [ComMPncGatewayEnabled](#page-153-0) (see [\[ECUC\\_ComM\\_00887\]](#page-153-1)) is TRUE and the parameter [ComMPncGatewayType](#page-164-0) is set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2) for a [ComMChannel](#page-160-1) (see [\[ECUC\\_ComM\\_00842\]](#page-164-4)), the active PNC gateway still behaves as shown in [Figure](#page-32-3) [7.1](#page-32-3) ["PNC State Machine"](#page-32-3).

Comment: An active PNC gateway on a system channel shall be the last node on a

Comment: If the PNC bit for a PNC is equal to zero in all ERAn, no other node than

Comment: The passively coordinated channels exist only if they are connected to more than one PNC gateway. If the PNC gateway functionality of ComM is enabled ([ComMP](#page-153-0)[ncGatewayEnabled](#page-153-0) is set to TRUE) ComM channels mapped to this PNC gateway

45 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<sup>A</sup> <sup>P</sup> ComMPncGatewayType set

<span id="page-44-0"></span>**7.1.4.2 Active PNC Gateway**

system channel that releases a PNC.

<span id="page-44-1"></span>**7.1.4.3 Passive PNC Gateway**

the PNC gateway is requesting the PNC.

PNC-Coor2 [PNC1, PNC2]

A

Ch3

A

Ch2

Node1 [PNC1, PNC2]

Ch1

N

PNC-Coor1 [PNC1, PNC2]

A

A

Ch2

Ch1

P

Ch1

<span id="page-44-2"></span>to ACTIVE

can be set to type active or passive ([COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2) or [COMM\\_GATE-](#page-164-3)[WAY\\_TYPE\\_PASSIVE](#page-164-3)). If a ComM channel is mapped to two different PNC gateways, only one gateway coordinates this channel actively, while the other passively. That means, a PNC gateway is always mapped to at least one ComM channel type active

Comment: A PNC gateway requests the PNC if a local ComM user requests the PNC or at least one PNC bit within ERA originate from the actively coordinated system

Comment to [\[SWS\\_ComM\\_01079\]](#page-37-0) and [\[SWS\\_ComM\\_01080\]](#page-37-1): A PNC gateway calculates the PNCs bit value in the ERA Tx PNC bit vectors to be sent for a passively coordinated channel, in the same manner as the PNC bit value in ERA for an actively coordinated channel, but sets the PNC's bit to '0' according to the rules of

A PN topology always reflects a hierarchical topology, where the so-called top-level PNC coordinator is located on the highest level. On the subordinated levels multiple

46 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

so-called intermediate PNC coordinators and PNC leaf nodes could reside.

and may be mapped to one or some ComM channels type passive.

channels of a passive PNC gateway is not equal to 0.

[\[SWS\\_ComM\\_01079\]](#page-37-0) and [\[SWS\\_ComM\\_01080\]](#page-37-1).

<span id="page-45-0"></span>**7.1.4.4 Synchronized PNC shutdown**

Node2 [PNC1, PNC2]

Ch1

A N

Ch2

PNC-Coor1 [PNC1, PNC2]

> A Ch1

> > P

Ch1

PNC-Coor2 [PNC1, PNC2]

A

Ch2

Node1 [PNC1, PNC2]

<sup>A</sup> <sup>P</sup> ComMPncGatewayType set

to ACTIVE

Ch1

N

AUTOSAR CP R23-11

<sup>N</sup> ComMPncGatewayType

NOT set

ComMPncGatewayType set

to PASSIVE

**Figure 7.4: Example for a partial network (PN) topology that reflect the hierarchy**

Figure 5 shows PNC-Coor1 as top-level PNC coordinator, PNC-Coor2 as intermediate PNC coordinator, Node1 and Node2 as PNC leaf node which resides on the lowest level of the PN topology. For example, if Node1 requests PNC1, then the PNC request is propagated across the PN to the top-level PNC coordinator. The top-level PNC coordinator "takes over" the PNC request and ensures that the PNC request is distributed across the PN. Therefore the top-level PNC coordinator mirrors back the PNC request on channel 1 (PNC-Coor1.Ch1) and forward the PNC request to channel 2 (PNC-Coor2.Ch2). If for example Node1 releases PNC1 and no other ECU in the network has PNC1 requested, then Node1 will still receive Nm frames from the top-level PNC coordinator where the PNC1 is requested. The release of the PNC leaf node is not forwarded immediately across the PN topology from the PNC leaf node to the top-level PNC coordinator. The release of a PNC is delayed by the PN reset time on each PN topology level. If the top-level PNC coordinator detects that a PN reset timer for a particular PNC expires, then no other ECU in the PN request this PNC. The top-level PNC coordinator resets the PN reset timer of the released PNC once more and transmits a so-called PN shutdown message to ensure a nearly synchronized shutdown of the PNC, across all PN levels from the top-level PNC coordinator down to the PNC leaf nodes. An intermediate PNC coordinator reacts immediately upon reception

47 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

on a PN shutdown message. Therefore the intermediate PNC coordinator releases the indicated PNC, resets the PN reset timer once more and forwards the PN shutdown message on all [ComMChannel](#page-160-1)s which are actively coordinated and assigned to the affected PNC. Thus, all PNC state machines of the released PNC across all PN level from the top-level PNC coordinator down to the PNC leaf nodes reside in [COMM\\_PNC\\_-](#page-94-5) [READY\\_SLEEP](#page-94-5) and reset the corresponding PN reset timer nearly at the same point in time. This will lead to a synchronized PNC shutdown to avoid timeouts on application

Please refer also to the sequence diagrams [Figure](#page-146-0) [9.5,](#page-146-0) [Figure](#page-147-0) [9.6](#page-147-0) and [Figure](#page-148-0) [9.7](#page-148-0) which depict the handling of a synchronized PNC shutdown in the role of a top-level

• For [ComMChannel](#page-160-1)s which are configured for a uni-directional PNC handling (see

• For PNCs which reference a [ComMChannel](#page-160-1) via the parameter [ComMChan](#page-171-2)[nelPerTxOnlyPnc](#page-171-2) (see [7.1.6.3\)](#page-52-0), no synchronized PNC shutdown is performed.

According to chapter [7.1.4.4](#page-45-0) a PN topology always have at least one top-level PNC coordinator. The top-level PNC coordinator for a particular PNC is designated if all [ComMChannel](#page-160-1)s have [ComMPncGatewayType](#page-164-0) set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2) where this particular PNC is assigned to (see [\[SWS\\_ComM\\_01083\]](#page-39-0)). Thus, for different PNCs it is possible to have different top-level PNC coordinators. But for the same PNC only one top-level coordinator is supported. The modelling of such a PN topology has to ensure a strict separation of PNCs. Figure 6 shows a supported PN topology

48 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

PNC coordinator and an intermediate PNC coordinator.

[7.1.6.2\)](#page-51-1), no synchronized PNC shutdown is performed.

<span id="page-47-0"></span>**7.1.4.5 Support for multiple top-level PNC coordinators**

for multiple top-level PNC coordinators.

level.

Note:

**PNC-Coor2**

**Node1**

[PNC1, PNC2]

P

Ch1

A

Ch2

[PNC1, PNC2]

to ACTIVE

ComMChannelPerPnc

shutdown for PNC3.

supported PN topology

channel-mapping accordingly.

<sup>A</sup> <sup>P</sup> ComMPncGatewayType set

Ch1 N

PNC-Coor1 [PNC1, PNC2]

> A Ch2

> > **PNC-Coor3**

**Node2**

to PASSIVE

**Figure 7.5: top-level PNC coordinators**

In Figure 6 PNC-Coor1 act as top-level PNC coordinator for PNC1 and PNC2. PNC-Coor3 act as top-level PNC coordinator for PNC3. Thus, if synchronized PNC shutdown is enabled, then PNC-Coor1 is responsible to initiate a synchronized PNC shutdown for PNC1 and PNC2. PNC-Coor3 is responsible to initiate a synchronized PNC

Note: The network topology and communication design has to ensure a valid and

This feature adds the possibility to update the PNC-to-channel-mapping of the PNC Gateway during runtime. This update works via a request-response-based learning process of all participating Nodes. When Partial Network learning is requested within the Nm PDUs, all participating Nodes will respond their current PNC membership on the corresponding channel and the PNC Gateway then updates the current PNC-to-

49 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-48-0"></span>**7.1.5 Dynamic PNC-to-channel-mapping (optional)**

[PNC1, PNC2] [PNC3]

P Ch1

A

[PNC1, PNC2] Ch1 N

ComMPncGatewayType set

Ch2

A

Ch3

A

Ch1

AUTOSAR CP R23-11

**Node3**

NOT set

[PNC3]

<sup>N</sup> ComMPncGatewayType

N Ch1

**[SWS\_ComM\_CONSTR\_00004]** dIf at least one channel is referenced by a PNC by using [ComMChannelPerTxOnlyPnc](#page-171-2), then [ComMDynamicPncToChannelMapping-](#page-152-0)[Support](#page-152-0) shall be set to FALSE. Otherwise the configuration is invalid. A configuration

<span id="page-49-0"></span>**[SWS\_ComM\_01026]** dIf the function ComM\_Nm\_PncLearningBitIndication has been called on a channel where ComMDynamicPncToChannelMappingEnabled is set to TRUE or when ComM calls Nm\_PnLearningRequest on a channel ComM shall set the PNC Learning Phase to active for the according channel.c*[\(SRS\\_ModeMgm\\_09260\)](#page-24-6)*

<span id="page-49-3"></span>**[SWS\_ComM\_01029]** dIf [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE and function ComM\_Nm\_RepeatMessageLeftIndication has been called ComM shall set the PNC Learning Phase to inactive for the according channel.c*[\(SRS\\_-](#page-24-7)*

<span id="page-49-1"></span>**[SWS\_ComM\_01028]** dIf [ComMPncGatewayEnabled](#page-153-0) is set to TRUE and the function ComM\_Nm\_PncLearningBitIndication has been called for a channel either of the

• when ComM\_Nm\_PncLearningBitIndication is called for a channel where [ComMPncGatewayType](#page-164-0) is set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2), ComM shall forward the Learning Request by calling Nm\_PnLearningRequest on all further coordinated ComM channels (active or passive) with [ComMDynamicPnc-](#page-161-0)

• when ComM\_Nm\_PncLearningBitIndication is called for a channel where [ComMPncGatewayType](#page-164-0) is set to [COMM\\_GATEWAY\\_TYPE\\_PASSIVE](#page-164-3), ComM shall forward the Learning Request by calling Nm\_PnLearningRequest on ComM channels with [ComMPncGatewayType](#page-164-0) set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2)

and [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE

Rational: Partial network learning bit needs to be forwarded to all nodes in the network but it needs not to be mirrored back even in the case when network topology contains

<span id="page-49-2"></span>**[SWS\_ComM\_01090]** dIf [ComMPncGatewayEnabled](#page-153-0) and ComMPncDynamicMappingSupport are set to TRUE and when the PNC Learning Phase is active, then ComM shall forward received ERA Rx information on channels where [ComMDynamicPnc-](#page-161-0)[ToChannelMappingEnabled](#page-161-0) is set to TRUE. ComM shall set the affected PNC bit(s) in all affected ERAn on all other channels where [ComMDynamicPncToChannelMap-](#page-161-0)

• Rx ERA received on channels with [ComMPncGatewayType](#page-164-0) set to [COMM\\_GATE-](#page-164-2)[WAY\\_TYPE\\_ACTIVE](#page-164-2) shall be forwarded on all other coordinated channels (active

• Rx ERA received on channel with [ComMPncGatewayType](#page-164-0) set to [COMM\\_GATE-](#page-164-3)[WAY\\_TYPE\\_PASSIVE](#page-164-3) shall be forwarded on all other channels where [ComMPnc-](#page-164-0)

50 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

tool shall reject such a configuration as invalid (error).c*()*

[ToChannelMappingEnabled](#page-161-0) is set to TRUE

[pingEnabled](#page-161-0) is set to TRUE considering the following rules:

[GatewayType](#page-164-0) set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2)

*[ModeMgm\\_09265\)](#page-24-7)*

following actions shall be performed:

c*[\(SRS\\_ModeMgm\\_09261\)](#page-24-8)*

or passive)

circles.

c*[\(SRS\\_ModeMgm\\_09261\)](#page-24-8)*

*[\(SRS\\_ModeMgm\\_09258\)](#page-24-9)*

runtime.

<span id="page-50-0"></span>**7.1.5.1 Update PNC-to-channel-mapping**

<span id="page-50-1"></span>**7.1.5.2 PNC Membership Forwarding**

*[\(SRS\\_ModeMgm\\_09261,](#page-24-8) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

<span id="page-50-2"></span>**7.1.6 Partial Networking Configuration Hints**

ships received from other channels.

The PNC Gateway needs to be capable to update its PNC-to-channel Mapping on

<span id="page-50-5"></span>**[SWS\_ComM\_01091]**{DRAFT} dIf [ComMPncGatewayEnabled](#page-153-0) is set to TRUE and when the PNC Learning Phase is active and an PNC bit in the ERA is set to "1" on a channel where [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE ComM shall set PNC-to-channel Mapping to 1 for every ComMPnc on the according channel where this PNC bit in the ERA has been set to "1" for the according PNC.c

Every participating Node has to transmit its current PNC membership during PNC Learning phase. The PNC Gateway needs additionally also forward PNC member-

<span id="page-50-3"></span>**[SWS\_ComM\_01092]** dIf [ComMPncGatewayEnabled](#page-153-0) is set to FALSE and when the PNC Learning Phase is active, the ComM shall set the corresponding PNC bits in the IRA with the value of the current PNC membership and call Nm\_UpdateIRA(<channel>, <IRA>) for all ComM channels where [ComMDynamicPncToChannelMappingEn-](#page-161-0)

<span id="page-50-4"></span>**[SWS\_ComM\_01093]** dIf [ComMPncGatewayEnabled](#page-153-0) is set to TRUE and when the PNC Learning Phase is active, the ComM shall call Nm\_UpdateIRA(<channel>, <IRA>) for all ComM channels where [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE with the IRA set with the value of the current PNC membership merged with the PNC information that needs to be forwarded according to [\[SWS\\_ComM\\_01090\]](#page-49-2).c

The partial network configuration has to consider the configuration of the corresponding PN filter mask in NM of the corresponding NM-channels. If using a SystemDescriptionExtract to configure the BSW stack and the modelled partial network is available within the SystemDescriptionExtract, then the PN filter mask is derived automatically per each NM-channel. It is up to the integration process and the integration restriction to change the PN filter mask manually after the derivation. The integration process and

51 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

particular restrictions is not dedined by AUTOSAR to support flexibility.

[abled](#page-161-0) is set to TRUE.c*[\(SRS\\_ModeMgm\\_09262,](#page-24-10) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

The following chapters describe the supported use cases to be considered for a proper

This means, that PNC requests are always transferred in both directions. The handling

• PNC gateways forward incoming (external) PNC request and mirror them back

Thus, ComM transmit and handle received PNC requests for a PNC on those [ComM-](#page-160-1)[Channel](#page-160-1)s, where a particular PNC refer to the [ComMChannel](#page-160-1) by using the parameter [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)). The correctness of received PNCs within the PNC bit vector according to the [ComMChannel](#page-160-1) assignment has to be ensured by a proper configuration of the PN filter mask per NM-channel in the NmIf.

Note: ComM doesn't check the correctness of the received PNC according to the

• For EIRA updates, ComM has no possibility to check on which [ComMChannel](#page-160-1) the PNC request was received, since the [ComMChannel](#page-160-1) information is not forwarded

• For ERA updates, a check could be done, but it was decided in AUTOSAR to

In both cases (PNC gateway use case and none PNC gateway) the PN filter mask of a NM-channel have to pass all PNCs which are reference the corresponding [ComM-](#page-160-1)

This means, that PNC requests are transferred in one direction. The handling of PNC

• PNC gateways forward incoming (external) PNC request but do not mirror it back

• None PNC gateways transmit PNC requests for PNCs on [ComMChannel](#page-160-1)s, where

For PNC gateways the PN filter mask of a NM-channel has to pass all PNCs which are acceptable to be received on a [ComMChannel](#page-160-1) and the PNCs do NOT refer the ComM-Channes via [ComMChannelPerPnc](#page-171-0) (no PNC-channel relation exist). Addtionally, the PNC ERA handling has to be enabled for the according NM-channel. For received PNC

52 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• None PNC gateways react on incoming PNC request and transmit PNC requests

PNC handling of PNC gateways and none PNC gateways

of PNC request is symmetrically for transmission and reception:

<span id="page-51-0"></span>**7.1.6.1 Bi-directional PNC handling**

according to PNC assignment

release ComM from this responsibility.

request is asymmetrically for transmission and reception:

on the [ComMChannel](#page-160-1) the PNC request was received

[Channel](#page-160-1)s via [ComMChannelPerPnc](#page-171-0)

<span id="page-51-1"></span>**7.1.6.2 Uni-directional PNC handling**

this PNC is not assigned to

[ComMChannel](#page-160-1) assignment:

by the NmIf.

requests on [ComMChannel](#page-160-1) where no PNC-channel relation exit, only the forwarding of PNC requests and no mirroring back on the receiving [ComMChannel](#page-160-1) will be performed. For received PNC requests on a [ComMChannel](#page-160-1) where a PNC-channel relation exit, the

The uni-directional PNC handling for PNC gateways could be used, e.g. when a network needs information from a certain PNC but there is no need to provide any infor-

For none PNC gateways the PN filter mask of a NM-channel has to reject all PNCs which are considered to be only transmitted on a [ComMChannel](#page-160-1). Received PNC request of those [ComMChannel](#page-160-1) should not be handled and therefore should not reach

The uni-directional PNC handling for none PNC gateways could be used, e.g. when an

This means, that internal PNC requests due to PNC coordination (i.e. triggered externally by a received PNC request (PNC bit set in the ERA)) are transferred for transmission. Thereby only the internal request array (IRA) is updated without requesting the according [ComMChannel](#page-160-1). A local [ComMUser](#page-158-2) request which refer to this PNC, would result in [ComMChannel](#page-160-1) request. This could be achieved via a proper configuration,

• If a PNC refers to a [ComMChannel](#page-160-1) (e.g. ComMChannel\_A) by using the reference [ComMChannelPerTxOnlyPnc](#page-171-2) (see [\[ECUC\\_ComM\\_00900\]](#page-171-3)), this PNC refers to at least one further [ComMChannel](#page-160-1) (e.g. ComMChannel\_B) by using [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) and this PNC is requested externally by a received PNC request (PNC bit set in the ERA), then the corresponding PNC state machine transit to [COMM\\_PNC\\_REQUESTED](#page-94-6) the IRA of all referenced [ComMChannel](#page-160-1)s are updated and the channel state machine of ComM-Channel\_B is requested, while the channel state machine of ComMChannel\_A is

• If a PNC refers exclusively to [ComMChannel](#page-160-1)s by using the reference [ComMChan](#page-171-2)[nelPerTxOnlyPnc](#page-171-2) (see [\[ECUC\\_ComM\\_00900\]](#page-171-3)), this PNC is requested externally by a received PNC request (PNC bit set in the ERA) and no local user requests this PNC, then the corresponding PNC state machine and the according

**–** PNC statemachine stays in [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3) and therefore

**–** the referenced [ComMChannel](#page-160-1) state machines are NOT requested

53 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

IRAs for those [ComMChannel](#page-160-1)s are NOT updated

ECU needs to wake-up or keep-alive some functionality without being part of it.

such that a PNC refer to a [ComMChannel](#page-160-1) via [ComMChannelPerTxOnlyPnc](#page-171-2).

bi-directional PNC handling will be performed.

<span id="page-52-0"></span>**7.1.6.3 Transmission only PNC handling**

Expected runtime behaviour:

NOT requested.

[ComMChannel](#page-160-1)s are not affected:

mation back.

ComM.

• If a PNC refer to a [ComMChannel](#page-160-1) by using the reference [ComMChannelPerTx-](#page-171-2)[OnlyPnc](#page-171-2) (see [\[ECUC\\_ComM\\_00900\]](#page-171-3)) and this PNC is requested locally by [ComMUser](#page-158-2), then the corresponding PNC state machine transit to [COMM\\_PNC\\_-](#page-94-6) [REQUESTED](#page-94-6), IRA for this [ComMChannel](#page-160-1) is updated and the referenced [ComM-](#page-160-1)

[Channel](#page-160-1) state machine is requested with [COMM\\_FULL\\_COMMUNICATION](#page-135-2).

bit set to '1' as long as the PNC is externally requested.

request only PNCs without additionally requesting the NM.

[\[SWS\\_ComM\\_01066\]](#page-33-2))

[nel](#page-160-1)s and the according NM.

<span id="page-53-0"></span>**7.2 ComM channel state machine**

related actions are executed.c*[\(SRS\\_ModeMgm\\_09243\)](#page-23-1)*

• If a PNC refer to a [ComMChannel](#page-160-1) by using the reference [ComMChannelPerTx-](#page-171-2)[OnlyPnc](#page-171-2) (see [\[ECUC\\_ComM\\_00900\]](#page-171-3)), this PNC is requested locally by [Com-](#page-158-2)[MUser](#page-158-2) and additional externally by a received PNC request (PNC bit set in the ERA), then the corresponding PNC state machine transit to [COMM\\_PNC\\_-](#page-94-6) [REQUESTED](#page-94-6), IRA for this [ComMChannel](#page-160-1) is updated and the referenced [ComM-](#page-160-1)[Channel](#page-160-1) state machine is requested with [COMM\\_FULL\\_COMMUNICATION](#page-135-2). If the local [ComMUser](#page-158-2) release the request for this PNC, then the [ComMChannel](#page-160-1) will be released, but the IRA of this [ComMChannel](#page-160-1) will still have the corresponding PNC

• If a PNC refer to a [ComMChannel](#page-160-1) by using the reference [ComMChannelPerTx-](#page-171-2)[OnlyPnc](#page-171-2) (see [\[ECUC\\_ComM\\_00900\]](#page-171-3)), the [ComMChannel](#page-160-1) is not referenced by another PNC via [ComMChannelPerPnc](#page-171-0) and a wake up is detected, then the PNC statemachine will stay in [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3). (Please refer to [\[SWS\\_ComM\\_01063\]](#page-32-2), [\[SWS\\_ComM\\_01064\]](#page-33-4), [\[SWS\\_ComM\\_01065\]](#page-33-1),

The transmission-only-PNC handling could be used e.g. for none PNC gateways to

The transmission only PNC handling could be used e.g. for PNC gateways to receive uni-directional PNC request (PNC1) on one channel (channel A) and forward the PNC request without requesting the NM on another channel (channel B). On channel B PNC1 is configured for bi-directional PNC handling, therefore a received PNC request for PNC1 is forwarded to channel A by considering to request the affected [ComMChan-](#page-160-1)

Note: The reference [ComMChannelPerTxOnlyPnc](#page-171-2) cannot be derived from a SystemDescriptionExtract. The reference from a PNC to a ComM channel via [ComM-](#page-171-2)[ChannelPerTxOnlyPnc](#page-171-2) could only be added manually within the integration phase.

<span id="page-53-1"></span>**[SWS\_ComM\_00979]** dIf the optional PNC functionality is enabled (see [\[ECUC\\_ComM\\_00839\]](#page-154-1)), all PNC actions shall be performed before the channel

<span id="page-53-2"></span>**[SWS\_ComM\_00980]** dIf the parameter [ComMPncNmRequest](#page-168-0) is set to TRUE (see [\[ECUC\\_ComM\\_00886\]](#page-168-1)), if the "FULL Communication" is requested due to a change in the PNC state machine to [COMM\\_PNC\\_REQUESTED](#page-94-6) (see [\[SWS\\_ComM\\_01068\]](#page-34-5)) API

54 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Nm\_NetworkRequest() shall be called, even if the current state is already "Full com-

Rationale: It is the trigger to enable the NM to transmit the NM message immediately n-times (n=configurable) to ensure a wake up and a synchronization of the PNC

<span id="page-54-0"></span>**[SWS\_ComM\_00051]** dComM shall implement one channel state machine for every

Note to [\[SWS\\_ComM\\_00051\]](#page-54-0): The channel state maching is shown in [Figure](#page-55-0) [7.6](#page-55-0) and an overview of the requirements for the channel state machine transtions is listed in

Rationale for [\[SWS\\_ComM\\_00051\]](#page-54-0): Needed communication capability of channels

Use Case for [\[SWS\\_ComM\\_00051\]](#page-54-0): On an ECU with CAN and LIN channel, only the LIN requires full communication to request e.g. sensor values while the CAN remains

55 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

communication channel independently.c*[\(SRS\\_ModeMgm\\_09080\)](#page-22-3)*

may be different, thus the controlling must be independent.

munication".c*[\(SRS\\_ModeMgm\\_09243\)](#page-23-1)*

transceiver.

[Table](#page-56-0) [7.1](#page-56-0)

inactive.

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

ComM\_Nm\_NetworkMode(ChX)

COMM\_FULL\_COMMUNICATION

COMM\_FULL\_COM\_NETWORK\_REQUESTED COMM\_FULL\_COM\_READY\_SLEEP

ComM\_DCM\_ActiveDiagnostic(ChX)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

Timer ComMTMinFullComModeDuration has

No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = FULL]

No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION [ComMNmVariant =

[ComMNmVariant = PASSIVE | SLAVE\_PASSIVE]

Communication limitation requested [No

COMM\_NO\_COMMUNICATION

ComM\_Nm\_BusSleepMode(ChX)

ComM\_Nm\_PrepareBusSleepMode(ChX)

COMM\_NO\_COM\_REQUEST\_PENDING COMM\_NO\_COM\_NO\_PENDING\_REQUEST

ComM\_EcuM\_PNCWakeUpIndication(PNC)or ComM\_EcuM\_WakeUpIndication(ChX) or ComM\_Nm\_RestartIndication(ChX) or ComM\_Nm\_NetworkStartIndication(ChX)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

ComM\_DCM\_ActiveDiagnostic(ChX)

COMM\_FULL\_COMMUNICATION canceled

**Figure 7.6: ComM channel state machine**

56 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Pending request for

COMM\_SILENT\_COMMUNICATION

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

ComM\_DCM\_ActiveDiagnostic(ChX)

SLAVE\_ACTIVE]

active Diagnostic on ChX]

expired No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = LIGHT | NONE]

-

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

 

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

disabled]

[EcuM entered RUN for the channel] [CommunicationAllowed=TRUE]

 -


 -

 -

 

<span id="page-55-0"></span>

AUTOSAR CP R23-11

ComM\_RequestComMode(<user>,

limitation enabled]

[ComMBusType =

Timer ComMLightTimeout

ComM\_BusSM\_BusSleepMode(ChX)

ComM\_Nm\_BusSleepMode(ChX)

[ComMNmVariant = SLAVE\_ACTIVE or

SLAVE\_PASSIVE]

has expired

[ComMNmVariant = LIGHT]

COMM\_BUS\_TYPE\_INTERNAL]

COMM\_FULL\_COMMUNICATION) [Communication

Entering state: [\[SWS\\_ComM\\_00898\]](#page-59-2), [\[SWS\\_ComM\\_00313\]](#page-59-3), [\[SWS\\_ComM\\_00073\]](#page-59-4),

Entering state: [\[SWS\\_ComM\\_00071\]](#page-62-5)

Entering state: [\[SWS\\_ComM\\_00069\]](#page-63-2)

In sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2): [\[SWS\\_ComM\\_00875\]](#page-60-2), [\[SWS\\_ComM\\_00876\]](#page-60-3), [\[SWS\\_ComM\\_00893\]](#page-60-1), [\[SWS\\_ComM\\_00894\]](#page-61-0), [\[SWS\\_ComM\\_00694\]](#page-61-1), [\[SWS\\_ComM\\_01014\]](#page-61-2),

In sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3): [\[SWS\\_ComM\\_00895\]](#page-62-4) ,[\[SWS\\_ComM\\_00897\]](#page-62-2)

In state: [\[SWS\\_ComM\\_00877\]](#page-63-1), [\[SWS\\_ComM\\_00878\]](#page-63-3) [\[SWS\\_ComM\\_00295\]](#page-63-4), [\[SWS\\_ComM\\_00296\]](#page-63-5)

In state: [\[SWS\\_ComM\\_00637\]](#page-64-2), [\[SWS\\_ComM\\_00826\]](#page-64-3)

sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4): In sub-state: [\[SWS\\_ComM\\_00869\]](#page-65-1), [\[SWS\\_ComM\\_00870\]](#page-66-0),

In sub-state: [\[SWS\\_ComM\\_00610\]](#page-67-2), [\[SWS\\_ComM\\_00671\]](#page-68-0),

[\[SWS\\_ComM\\_00665\]](#page-65-2), [\[SWS\\_ComM\\_00888\]](#page-66-3), [\[SWS\\_ComM\\_00889\]](#page-66-4), [\[SWS\\_ComM\\_00890\]](#page-66-5)

sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) Entering sub-state: [\[SWS\\_ComM\\_00133\]](#page-67-1)

[\[SWS\\_ComM\\_00882\]](#page-68-1), [\[SWS\\_ComM\\_00883\]](#page-68-2)

[\[SWS\\_ComM\\_00893\]](#page-60-1), [\[SWS\\_ComM\\_00894\]](#page-61-0), [\[SWS\\_ComM\\_00694\]](#page-61-1), [\[SWS\\_ComM\\_00875\]](#page-60-2) [\[SWS\\_ComM\\_00876\]](#page-60-3), [\[SWS\\_ComM\\_01014\]](#page-61-2),

[\[SWS\\_ComM\\_00882\]](#page-68-1), [\[SWS\\_ComM\\_00883\]](#page-68-2)

[\[SWS\\_ComM\\_00610\]](#page-67-2), [\[SWS\\_ComM\\_00671\]](#page-68-0)

[\[SWS\\_ComM\\_00877\]](#page-63-1), [\[SWS\\_ComM\\_00878\]](#page-63-3)

[\[SWS\\_ComM\\_00288\]](#page-59-1)

[\[SWS\\_ComM\\_01015\]](#page-62-3)

[subsubsection](#page-65-0) [7.2.4.1](#page-65-0)

[subsubsection](#page-67-0) [7.2.4.2](#page-67-0)

[\[SWS\\_ComM\\_01015\]](#page-62-3)

[\[SWS\\_ComM\\_00665\]](#page-65-2)

[\[SWS\\_ComM\\_00826\]](#page-64-3)

[\[SWS\\_ComM\\_00296\]](#page-63-5)

[\[SWS\\_ComM\\_00295\]](#page-63-4)

**Table 7.1: Link to detailed explanation of the channel state machine resp. transition**

57 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-56-0"></span>State Section / Requirement [COMM\\_NO\\_COMMUNICATION](#page-135-3) [subsection](#page-59-0) [7.2.2](#page-59-0)

[COMM\\_SILENT\\_COMMUNICATION](#page-135-4) [subsection](#page-62-1) [7.2.3](#page-62-1)

[COMM\\_FULL\\_COMMUNICATION](#page-135-2) [subsection](#page-63-0) [7.2.4](#page-63-0)

Transition Requirement

[COMM\\_FULL\\_COMMUNICATION](#page-135-2) [COMM\\_NO\\_COMMUNICATION](#page-135-3) [\[SWS\\_ComM\\_00637\]](#page-64-2)

[COMM\\_NO\\_COMMUNICATION](#page-135-3) [COMM\\_FULL\\_COMMUNICATION](#page-135-2)

[COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5)

[COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4)

[COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) [COMM\\_NO\\_COMMUNICATION](#page-135-3)

[COMM\\_SILENT\\_COMMUNICATION](#page-135-4) [COMM\\_FULL\\_COMMUNICATION](#page-135-2)

[COMM\\_SILENT\\_COMMUNICATION](#page-135-4) [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5)

[COMM\\_SILENT\\_COMMUNICATION](#page-135-4) [COMM\\_NO\\_COMMUNICATION](#page-135-3)

[COMM\\_FULL\\_COMMUNICATION](#page-135-2) [COMM\\_SILENT\\_COMMUNICATION](#page-135-4)

<span id="page-57-1"></span>**[SWS\_ComM\_00879]** dThe ComM channel state machine shall consist of the three main states corresponding to the Communication Modes: [COMM\\_NO\\_COMMUNICA-](#page-135-3)[TION](#page-135-3), [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) and [COMM\\_FULL\\_COMMUNICATION](#page-135-2).c*[\(SRS\\_-](#page-22-0)*

<span id="page-57-2"></span>**[SWS\_ComM\_00880]** dThe [COMM\\_FULL\\_COMMUNICATION](#page-135-2) state shall have two substates [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) and [COMM\\_FULL\\_COM\\_READY\\_-](#page-95-5)

<span id="page-57-3"></span>**[SWS\_ComM\_00881]** dThe [COMM\\_NO\\_COMMUNICATION](#page-135-3) state shall have two substates [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3) and [COMM\\_NO\\_COM\\_NO\\_PENDING\\_RE-](#page-95-2)

Rationale for [\[SWS\\_ComM\\_00879\]](#page-57-1) and [\[SWS\\_ComM\\_00880\]](#page-57-2): [COMM\\_FULL\\_COM\\_-](#page-95-5) [READY\\_SLEEP](#page-95-5) and [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) are necessary to synchronize a communication shutdown on the bus. If only one ECU switches the communication off,

Comment: The main states present an abstracted status of communication capabilities per channel, which are in focus of the users' interests. The sub-states represent intermediate states, which perform activities to support a synchronized transition with

<span id="page-57-0"></span>**[SWS\_ComM\_00485]** dThe default state for each ComM channel state machine shall

<span id="page-57-5"></span>**[SWS\_ComM\_00896]** dEach ComM channel state machine shall only evaluate its corresponding communication status flag CommunicationAllowed according to

Rationale for [\[SWS\\_ComM\\_00896\]](#page-57-5): A [ComM\\_CommunicationAllowed\(<chan](#page-119-2)[nel>,FALSE\)](#page-119-2) ([\[SWS\\_ComM\\_00871\]](#page-119-3)) indication has no visible effect if the channel is not in sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3), i.e. ComM channel state machine will not immediately change to state [COMM\\_NO\\_COMMUNICATION](#page-135-3) if in another

Note for [\[SWS\\_ComM\\_00896\]](#page-57-5): It is assumed, that CommunicationAllowed is set to TRUE via [ComM\\_CommunicationAllowed\(\)](#page-119-2) after a ECU was woken up and all potential validation checks are finalized to ensure a proper communication via the corresponding channel. Therefore no transition from [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3) to [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2) is available, since CommunicationAllowed is already set to TRUE or will be set to TRUE via [ComM\\_CommunicationAllowed\(\)](#page-119-2)

<span id="page-57-4"></span>**[SWS\_ComM\_00472]** dMain state changes (see [\[SWS\\_ComM\\_00879\]](#page-57-1)) shall be indicated to the users with the corresponding notifications. Exception: Default state after

Comment on [\[SWS\\_ComM\\_00472\]](#page-57-4): If more than one user is related to the corresponding channel state machine, the ComM module has to perform a Fan-out to all users.

58 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

initialization, see [\[SWS\\_ComM\\_00313\]](#page-59-3).c*[\(SRS\\_ModeMgm\\_09085\)](#page-22-4)*

the others store errors because this ECU stops sending application signals.

[\[SWS\\_ComM\\_00884\]](#page-27-4) in sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3).c*()*

external partners and managing protocols (e.g. NM)

state as e.g. [COMM\\_FULL\\_COMMUNICATION](#page-135-2)

within the wake-up processing of an ECU.

be [COMM\\_NO\\_COMMUNICATION](#page-135-3).c*[\(SRS\\_ModeMgm\\_09083\)](#page-22-0)*

*[ModeMgm\\_09083\)](#page-22-0)*

[SLEEP](#page-95-5).c*[\(SRS\\_ModeMgm\\_09083\)](#page-22-0)*

[QUEST](#page-95-2)c*[\(SRS\\_ModeMgm\\_09083\)](#page-22-0)*

([ComMNmVariant](#page-167-5)[=](#page-167-1)

[FULL](#page-167-1))

requested

requested

released

released

Note for [\[SWS\\_ComM\\_00472\]](#page-57-4): For more details regarding the notification refer to

**[SWS\_ComM\_00191]** dThe internal functionality of the ComM channel state machine(s) shall be invisible for the users. The user neither needs nor shall get any information about the internal mechanisms and rules (e.g. "highest wins" strategy) of

An overview of the requested communication capabilities in the Corresponding Mode

On On Bus communication

On On Bus communication

Off On Bus communication

Off Off Bus communication

**Table 7.2: Granted communication capabilities in the corresponding modes**

<span id="page-58-1"></span>**[SWS\_ComM\_01056]** dRequests for communication mode [COMM\\_FULL\\_COMMUNI-](#page-135-5)[CATION\\_WITH\\_WAKEUP\\_REQUEST](#page-135-5) shall be handled as request for [COMM\\_FULL\\_COM-](#page-135-2)[MUNICATION](#page-135-2) within the ComM channel state machine. Deviations of ComM channel machine state transitions and behavior within the states are specified explicitly.c*[\(SRS\\_-](#page-24-3)*

• Each ComM channel state machine is responsible to handle one channel/network with a connected Bus State Manager ("corresponding" = the channel/network the

• The ComM module contains one or several ComM channel state machine(s). ComM channel state machine communicates directly with its connected Bus

A ComM channel could reference other ComM channels. The reference is configurable by setting [ComMManageReference](#page-165-0) (see [\[ECUC\\_ComM\\_00893\]](#page-165-1)). The source ComM channel of a [ComMManageReference](#page-165-0) is called "managing channel" and the target ComM channel is called "managed channel". A managing channel could reference

59 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

State Manager, other interfaces are handled by the ComM module.

ComM channel state machine is responsible for).

<span id="page-58-0"></span>**7.2.1 ComM managed and managing channels**

Message Reception NM

[subsubsection](#page-124-0) [8.6.1.5](#page-124-0) and [subsubsection](#page-125-0) [8.6.1.6.](#page-125-0)

the ComM channel state machine.c*()*

Transmission

is shown in [Table](#page-58-2) [7.2.](#page-58-2)

[COMM\\_FULL\\_-](#page-135-2) [COMMUNICATION](#page-135-2)

[COMM\\_FULL\\_-](#page-135-5) [COMMUNICATION\\_-](#page-135-5) [WITH\\_WAKEUP\\_-](#page-135-5) [REQUEST](#page-135-5)

[COMM\\_SILENT\\_-](#page-135-4) [COMMUNICATION](#page-135-4)

*[ModeMgm\\_09268\)](#page-24-3)*

Notes for section 7.1.1 - 7.1.3:

[COMM\\_NO\\_-](#page-135-3) [COMMUNICATION](#page-135-3)

<span id="page-58-2"></span>Communication Mode Message

AUTOSAR CP R23-11

Wake-up/Restart capability

Request the lower layer to trigger a wake-up on the network

• User/diagnostic request

• User/diagnostic request • Passive wake-up

• Network indication

N/A

0..n managed channels. A managed channel could be referenced by exclusively 1

This is used to support use cases, were a managing channel handle the interaction

• ComMNmVariant of a managing channel is set to [FULL](#page-167-1) (see

• ComMNmVariant of a managed channel is set to [LIGHT](#page-167-2), since the managing channel is responsible for the interaction with the NmChannel (see

• [ComMPncGatewayType](#page-164-0) of a managed channel is neither set to [COMM\\_-](#page-164-2) [GATEWAY\\_TYPE\\_ACTIVE](#page-164-2) nor [COMM\\_GATEWAY\\_TYPE\\_PASSIVE](#page-164-3) (see

<span id="page-59-2"></span>**[SWS\_ComM\_00898]** dOn entering state [COMM\\_NO\\_COMMUNICATION](#page-135-3) the ComM channel state machine shall go to sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2).c

<span id="page-59-3"></span>**[SWS\_ComM\_00313]** dOn entering state [COMM\\_NO\\_COMMUNICATION](#page-135-3) by default after initialization, ComM module shall not indicate the mode change to users via RTE or

Rationale for [\[SWS\\_ComM\\_00313\]](#page-59-3): The RTE is not yet initialized at this point in time.

<span id="page-59-4"></span>**[SWS\_ComM\_00073]** dOn entering state [COMM\\_NO\\_COMMUNICATION](#page-135-3) the ComM channel state machine shall switch off the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (<Bus>SM\_RequestComMode(network:=<channel state machine's network>, mode:=

Rationale for [\[SWS\\_ComM\\_00073\]](#page-59-4): The [COMM\\_NO\\_COMMUNICATION](#page-135-3) mode forbids sending and receiving of bus communication PDUs for the corresponding channels.

<span id="page-59-1"></span>**[SWS\_ComM\_00288]** dOn entering state [COMM\\_NO\\_COMMUNICATION](#page-135-3) and configuration parameter ComMNmVariant=[FULL](#page-167-1) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)) the ComM module shall request release of the network from the Network Management module,

60 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Note: The following limitation have to be considered for a managing channel:

Note: The following limitations have to be considered for a managed channel:

with the NM module and the managed channel has no NM.

<span id="page-59-0"></span>**7.2.2 Behavior in state [COMM\\_NO\\_COMMUNICATION](#page-135-3)**

[COMM\\_NO\\_COMMUNICATION](#page-135-3)), see [\[SWS\\_ComM\\_00829\]](#page-125-3)).c*()*

Nm\_NetworkRelease().c*[\(SRS\\_ModeMgm\\_09132\)](#page-23-5)*

managing channel.

[\[ECUC\\_ComM\\_00568\]](#page-167-4))

[\[ECUC\\_ComM\\_00568\]](#page-167-4))

[\[ECUC\\_ComM\\_00842\]](#page-164-4))

*()*

BswM.c*()*

Note: Nm\_NetworkRelease is needed if ComM has requested the NM (Nm\_NetworkRequest or Nm\_PassiveStartup) for that channel before and has not yet

Rationale for [\[SWS\\_ComM\\_00073\]](#page-59-4), [\[SWS\\_ComM\\_00288\]](#page-59-1) , [\[SWS\\_ComM\\_00875\]](#page-60-2) and [\[SWS\\_ComM\\_00876\]](#page-60-3): FlexRay shutdown cannot be interrupted to avoid partial net-

Comment: In state [COMM\\_NO\\_COMMUNICATION](#page-135-3) ComM channel state machine may not request bus communication for the configured channel from the Bus State Manager

Use Case for above Comment: The ECU is performing control functions locally without

Comment: The communication mode is local for one channel, thus the ECU may still

<span id="page-60-2"></span>**[SWS\_ComM\_00875]** dIn sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2) and user requests [COMM\\_FULL\\_COMMUNICATION](#page-135-2) and communication limitation is disabled, the ComM channel state machine shall immediately switch to sub-state [COMM\\_-](#page-95-3)

Note to [\[SWS\\_ComM\\_00875\]](#page-60-2): For more details on communication limitation refer to

<span id="page-60-3"></span>**[SWS\_ComM\_00876]** dIn sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2) ,configuration parameter ComMNmVariant=[FULL](#page-167-1)|[LIGHT](#page-167-2)|[NONE](#page-167-3) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)) and DCM indicate ComM\_DCM\_ActiveDiagnostic (see [\[SWS\\_ComM\\_00873\]](#page-117-3)), the ComM channel state machine shall immediately switch to sub-state [COMM\\_NO\\_COM\\_-](#page-95-3)

Rationale for [\[SWS\\_ComM\\_00876\]](#page-60-3): A potential communication limitation (see [sub](#page-72-0)[section](#page-72-0) [7.4.1\)](#page-72-0) shall temporarily be inactive during an active diagnostic session (see

Note for [\[SWS\\_ComM\\_00876\]](#page-60-3): For diagnostic activation it is assumed that diagnostic tester keeps the bus awake, therefore no special handling needed for managed

<span id="page-60-1"></span>**[SWS\_ComM\_00893]** dIf ComM\_EcuM\_WakeUpIndication is called in sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2) and configuration parameter [ComMSyn](#page-155-0)[chronousWakeUp](#page-155-0) is set to FALSE (see [\[ECUC\\_ComM\\_00695\]](#page-155-1)), the ComM module shall switch the requested ComM channel state machine (resp. channels) to substate [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3). If the indicated ComM channel is a managed channel, then the ComM channel state machine of the referencing managing

61 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-60-0"></span>**7.2.2.1 [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2) sub-state**

released it.

works.

module.

participation in bus communication.

communicate via other channels.

[NO\\_COM\\_REQUEST\\_PENDING](#page-95-3).c*()*

[subsection](#page-72-0) [7.4.1](#page-72-0)

[REQUEST\\_PENDING](#page-95-3).c*()*

[\[SWS\\_ComM\\_00182\]](#page-72-1))

channels.

channel (see [\[ECUC\\_ComM\\_00893\]](#page-165-1)) shall also be switched to sub-state [COMM\\_NO\\_-](#page-95-3)

<span id="page-61-0"></span>**[SWS\_ComM\_00894]** dIn sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2) and the NM module indicates a restart, ComM\_Nm\_RestartIndication() [\[SWS\\_ComM\\_00792\]](#page-114-3), the ComM channel state machine shall immediately switch to sub-state [COMM\\_NO\\_-](#page-95-3)

Rationale for [\[SWS\\_ComM\\_00893\]](#page-60-1) and [\[SWS\\_ComM\\_00894\]](#page-61-0): It must be guaranteed

Comment: The ComM channel state machine switches immediately to sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) after entering the [COMM\\_FULL\\_COMMUNI-](#page-135-2)[CATION](#page-135-2) state. If no user requests [COMM\\_FULL\\_COMMUNICATION](#page-135-2) mode, the AU-TOSAR NM resp. the ComM module timer for [ComMTMinFullComModeDura](#page-155-2)[tion](#page-155-2)([\[ECUC\\_ComM\\_00557\]](#page-155-3)) prevent toggling between [COMM\\_NO\\_COMMUNICATION](#page-135-3) and [COMM\\_FULL\\_COMMUNICATION](#page-135-2) to overcome the init-/start-up time of the system,

<span id="page-61-1"></span>**[SWS\_ComM\_00694]** dIf ComM\_EcuM\_WakeUpIndication is called in sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2) and configuration parameter [ComMSyn](#page-155-0)[chronousWakeUp](#page-155-0) is set to TRUE (see [\[ECUC\\_ComM\\_00695\]](#page-155-1)), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state [COMM\\_-](#page-95-3)

<span id="page-61-2"></span>**[SWS\_ComM\_01014]** dIf ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see [\[SWS\\_ComM\\_91001\]](#page-118-3)) is called in sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_-](#page-95-2) [REQUEST](#page-95-2), the configuration parameters [ComMSynchronousWakeUp](#page-155-0) is set to FALSE (see [\[ECUC\\_ComM\\_00695\]](#page-155-1)) and [ComMPncSupport](#page-154-0) is set to TRUE (see [\[ECUC\\_ComM\\_00839\]](#page-154-1)), the ComM module shall switch those ComM channel state machines (resp. channels) which are referenced via [ComMChannelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) by the given PNC to sub-state [COMM\\_NO\\_COM\\_REQUEST\\_-](#page-95-3)

• This includes ComM channel state machines of managing channels, which are referenced by the indicated managed channels, as [ComMPnc](#page-170-2)s reference always

• A channel which is referenced via [ComMChannelPerTxOnlyPnc](#page-171-2), [ComMSyn](#page-155-0)[chronousWakeUp](#page-155-0) is set to FALSE and a PNC related wake-up is configured (call of EcuM\_ComM\_PNCWakeupIndication()), need always a EcuMWakeupSource which refer to this channel to ensure a proper [ComMChannel](#page-160-1) handling. A wake up on this channel would bring the channel to a defined state, but the PNC will stay in [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3), since this PNC reference the channel

62 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[COM\\_REQUEST\\_PENDING](#page-95-3).c*[\(SRS\\_ModeMgm\\_09087\)](#page-22-5)*

[COM\\_REQUEST\\_PENDING](#page-95-3).c*[\(SRS\\_ModeMgm\\_09087\)](#page-22-5)*

[NO\\_COM\\_REQUEST\\_PENDING](#page-95-3).c*[\(SRS\\_ModeMgm\\_09248\)](#page-23-2)*

before possible user requests occur.

[PENDING](#page-95-3).c*[\(SRS\\_ModeMgm\\_09248\)](#page-23-2)*

both types (see [\[20\]](#page-16-3) [constr\_3484])

via [ComMChannelPerTxOnlyPnc](#page-171-2)

Note for [\[SWS\\_ComM\\_01014\]](#page-61-2):

that communication starts as soon as possible after a bus wake up.

<span id="page-62-3"></span>**[SWS\_ComM\_01015]** dIf ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see [\[SWS\\_ComM\\_91001\]](#page-118-3)) is called in sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_-](#page-95-2) [REQUEST](#page-95-2) and configuration parameters [ComMSynchronousWakeUp](#page-155-0) is set to TRUE (see [\[ECUC\\_ComM\\_00695\]](#page-155-1)) and ComMPncSupportis set to TRUE (see [\[ECUC\\_ComM\\_00839\]](#page-154-1)), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3).c

<span id="page-62-4"></span>**[SWS\_ComM\_00895]** dIn sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3) the ComM channel state machine shall evaluate its corresponding CommunicationAllowed flag, stored and set according to [\[SWS\\_ComM\\_00884\]](#page-27-4) and [\[SWS\\_ComM\\_00885\]](#page-27-5). If evaluated to CommunicationAllowed is set to TRUE, the ComM channel state machine shall

<span id="page-62-2"></span>**[SWS\_ComM\_00897]** dIn sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3) and no longer any valid pending request for [COMM\\_FULL\\_COMMUNICATION](#page-135-2), the ComM channel state machine shall switch back to default sub-state [COMM\\_NO\\_COM\\_NO\\_PEND-](#page-95-2)

Rationale for [\[SWS\\_ComM\\_00897\]](#page-62-2): This enable the possibility to switch back to default sub-state if communication for some reason was never allowed. E.g. transition to [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3) triggered by user request for ComM\_RequestComMode(<user>,[COMM\\_-](#page-135-2) [FULL\\_COMMUNICATION](#page-135-2))(see [\[SWS\\_ComM\\_00871\]](#page-119-3)) or DCM indicated ComM\_DCM\_ActiveDiagnostic(<channel>) (see [\[SWS\\_ComM\\_00873\]](#page-117-3)), but now canceled with ComM\_RequestComMode(<user>,[COMM\\_NO\\_COMMUNICATION](#page-135-3)) (see [\[SWS\\_ComM\\_00871\]](#page-119-3)) or DCM ComM\_DCM\_InactiveDiagnostic(<channel>) (see

<span id="page-62-5"></span>**[SWS\_ComM\_00071]** dOn entering state [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) the ComM channel state machine shall switch off the transmission capability (and keep reception capability on). This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (<Bus>SM\_RequestComMode(network:=<channel state machine's network>,

Rationale for [\[SWS\\_ComM\\_00071\]](#page-62-5): The [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) mode permits receiving of bus communication PDUs and forbids sending of bus communication

Comment: It may happen that nothing is received (e.g. during bus off) despite receiving

63 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

mode:= [COMM\\_SILENT\\_COMMUNICATION](#page-135-4)), see [\[SWS\\_ComM\\_00829\]](#page-125-3)).c*()*

*[\(SRS\\_ModeMgm\\_09248\)](#page-23-2)*

[\[SWS\\_ComM\\_00874\]](#page-117-4)).

capability is switched on.

PDUs.

<span id="page-62-0"></span>**7.2.2.2 [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3) sub-state**

immediately switch to state [COMM\\_FULL\\_COMMUNICATION](#page-135-2).c*()*

<span id="page-62-1"></span>**7.2.3 Behavior in state [COMM\\_SILENT\\_COMMUNICATION](#page-135-4)**

[ING\\_REQUEST](#page-95-2).c*[\(SRS\\_ModeMgm\\_09083\)](#page-22-0)*

Use Case: Shut down coordination with means of the NM module (prepare bus sleep

<span id="page-63-1"></span>**[SWS\_ComM\_00877]** dIn state [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) and user requests [COMM\\_FULL\\_COMMUNICATION](#page-135-2) and communication limitation is disabled, the ComM channel state machine shall switch to state [COMM\\_FULL\\_COMMUNICATION](#page-135-2).c*[\(SRS\\_-](#page-23-0)*

Note to [\[SWS\\_ComM\\_00877\]](#page-63-1): For more details on communication limitation refer to

<span id="page-63-3"></span>**[SWS\_ComM\_00878]** dIn state [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) ,configuration parameter ComMNmVariant=[FULL](#page-167-1)|[LIGHT](#page-167-2)|[NONE](#page-167-3) ([\[ECUC\\_ComM\\_00568\]](#page-167-4)) and DCM indicate ComM\_DCM\_ActiveDiagnostic([\[SWS\\_ComM\\_00873\]](#page-117-3)), the ComM channel state

Rationale for [\[SWS\\_ComM\\_00878\]](#page-63-3): A potential communication limitation (see [sub](#page-72-0)[section](#page-72-0) [7.4.1\)](#page-72-0) shall temporarily be inactive during an active diagnostic session, see

<span id="page-63-4"></span>**[SWS\_ComM\_00295]** dIn state [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) and the Network Manager module indicates ComM\_Nm\_BusSleepMode()([\[SWS\\_ComM\\_00392\]](#page-113-2)), the ComM channel state machine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-135-3).c*()*

<span id="page-63-5"></span>**[SWS\_ComM\_00296]** dIn state [COMM\\_SILENT\\_COMMUNICATION](#page-135-4) and the Network Manager module indicates ComM\_Nm\_NetworkMode() ([\[SWS\\_ComM\\_00390\]](#page-112-4)), the ComM channel state machine shall switch to state [COMM\\_FULL\\_COMMUNICATION](#page-135-2) and

<span id="page-63-6"></span>**[SWS\_ComM\_00899]** dOn entering state [COMM\\_FULL\\_COMMUNICATION](#page-135-2) the ComM channel state machine shall go to sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4),

Rationale for [\[SWS\\_ComM\\_00899\]](#page-63-6): When switching from [COMM\\_SILENT\\_COMMUNI-](#page-135-4)[CATION](#page-135-4), the ComM channel state machine can switch directly to sub-state [COMM\\_-](#page-95-5) [FULL\\_COM\\_READY\\_SLEEP](#page-95-5), if specified in the transition, see [\[SWS\\_ComM\\_00296\]](#page-63-5).

<span id="page-63-2"></span>**[SWS\_ComM\_00069]** dOn entering state [COMM\\_FULL\\_COMMUNICATION](#page-135-2) the ComM channel state machine shall switch on the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the corresponding

• If Communication Mode [COMM\\_FULL\\_COMMUNICATION](#page-135-2) was requested , then <Bus>SM\_RequestComMode(network:=<channel state machine's network>,

64 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

machine shall switch to state [COMM\\_FULL\\_COMMUNICATION](#page-135-2).c*()*

sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5).c*()*

<span id="page-63-0"></span>**7.2.4 Behavior in state [COMM\\_FULL\\_COMMUNICATION](#page-135-2)**

if not a specific sub-state is specified in the transition.c*()*

Communication Mode from the Bus State Manager module:

mode:= [COMM\\_FULL\\_COMMUNICATION](#page-135-2)) shall be called

state).

*[ModeMgm\\_09246\)](#page-23-0)*

[subsection](#page-72-0) [7.4.1](#page-72-0)

[\[SWS\\_ComM\\_00182\]](#page-72-1)

• If Communication Mode [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_RE-](#page-135-5)[QUEST](#page-135-5) was requested and [ComMWakeupSleepRequestEnabled](#page-164-1) of the ComM channel is set to TRUE, then <Bus>SM\_RequestComMode(network:=<channel state machine's network>, mode:= [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_-](#page-135-5)

• If Communication Mode [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_-](#page-135-5) [WAKEUP\\_REQUEST](#page-135-5) was requested and ComMWakeupSleepRequestEnabled of the ComM channel is set to FALSE or not available, then <Bus>SM\_RequestComMode(network:=<channel state machine's network>,

Rationale for [\[SWS\\_ComM\\_00069\]](#page-63-2): The [COMM\\_FULL\\_COMMUNICATION](#page-135-2) or [COMM\\_-](#page-135-5) [FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_REQUEST](#page-135-5) mode permits sending and receiv-

<span id="page-64-1"></span>**[SWS\_ComM\_01057]** dEvery time a ComM channel is requested with [COMM\\_FULL\\_-](#page-135-5) [COMMUNICATION\\_WITH\\_WAKEUP\\_REQUEST](#page-135-5) and [ComMWakeupSleepRequestEn](#page-164-1)[abled](#page-164-1) of the ComM channel is set to TRUE, ComM shall request the corresponding

<Bus>SM\_RequestComMode([COMM\\_FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_RE-](#page-135-5)[QUEST](#page-135-5)), even if the ComM channel is already in state [COMM\\_FULL\\_COMMUNICATION](#page-135-2). If [ComMWakeupSleepRequestEnabled](#page-164-1) of the ComM channel is set to FALSE or not

Note: The re-trigger of the <Bus>SM state machine is used to trigger a wake-up on the network, if the used hardware is supporting such a functionality (e.g. Ethernet

<span id="page-64-2"></span>**[SWS\_ComM\_00637]** dIn state [COMM\\_FULL\\_COMMUNICATION](#page-135-2) and the Network Manager module indicates ComM\_Nm\_BusSleepMode() ([\[SWS\\_ComM\\_00392\]](#page-113-2)), the ComM channel state machine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-135-3).c*()*

Rationale for [\[SWS\\_ComM\\_00637\]](#page-64-2): A user may request to keep the bus awake "too late" (NM is not able to send a vote to keep the bus awake because the cluster already

<span id="page-64-0"></span>**[SWS\_ComM\_01018]** dIn state [COMM\\_FULL\\_COMMUNICATION](#page-135-2) and configuration parameter ComMNmVariant=[SLAVE\\_ACTIVE](#page-167-6) | [SLAVE\\_PASSIVE](#page-167-7) and the Bus State Manager module indicates ComM\_BusSm\_BusSleepMode() (see [\[SWS\\_ComM\\_91000\]](#page-120-3)), the ComM channel state machine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-135-3).c*[\(SRS\\_ModeMgm\\_09266,](#page-24-11) [SRS\\_ModeMgm\\_09267\)](#page-24-12)*

<span id="page-64-3"></span>**[SWS\_ComM\_00826]** dIn [COMM\\_FULL\\_COMMUNICATION](#page-135-2) and configuration parameter ComMNmVariant=[FULL](#page-167-1)|[PASSIVE](#page-167-8) ([\[ECUC\\_ComM\\_00568\]](#page-167-4)) and the Network Manager module indicates ComM\_Nm\_PrepareBusSleepMode() ([\[SWS\\_ComM\\_00391\]](#page-113-3)), the ComM state machine shall switch to state [COMM\\_SILENT\\_COMMUNICATION](#page-135-4).c*()*

65 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

available, the ComM shall ignore the request.c*[\(SRS\\_ModeMgm\\_09268\)](#page-24-3)*

[WAKEUP\\_REQUEST](#page-135-5)) shall be called

c*[\(SRS\\_ModeMgm\\_09268\)](#page-24-3)*

network of the ComM channel by calling

hardware compliant to OA TC10 (see [\[2\]](#page-15-3)))

agreed to shutdown).

mode:= [COMM\\_FULL\\_COMMUNICATION](#page-135-2)) shall be called

ing of bus communication PDUs for the corresponding channels.

Rationale for [\[SWS\\_ComM\\_00826\]](#page-64-3): ComM\_Nm\_PrepareBusSleepMode() cannot be received before an active request is released via Nm\_NetworkRelease(), and a PAS-SIVE channel cannot be woken up by an active wake-up, therefore it is safe to assume

**[SWS\_ComM\_00886]** dOn entering sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_-](#page-95-4) [REQUESTED](#page-95-4) and configuration parameter ComMNmVariant=[LIGHT](#page-167-2)|[NONE](#page-167-3) ([\[ECUC\\_ComM\\_00568\]](#page-167-4)), the timer for [ComMTMinFullComModeDuration](#page-155-2)

<span id="page-65-2"></span>**[SWS\_ComM\_00665]** dOn entering sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_RE-](#page-95-4)[QUESTED](#page-95-4) from [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-95-3) and EcuM module has indicated a wake-up by ComM\_EcuM\_WakeUpIndication(<channel>) (see [\[SWS\\_ComM\\_00275\]](#page-118-4)) or by ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see [\[SWS\\_ComM\\_91001\]](#page-118-3)), the ComM module shall request Nm\_PassiveStartup(<channel>) from the Network Management. If the indicated ComM channel is a managed channel, the ComM module shall request Nm\_PassiveStartup(<referencing managing channel>) (see

**[SWS\_ComM\_01016]** dIf the indicated ComM channel is a managed channel, the ComM module shall request Nm\_PassiveStartup(<referencing managing channel>)

**[SWS\_ComM\_00902]** dOn entering sub-state [COMM\\_FULL\\_COM\\_-](#page-95-4) [NETWORK\\_REQUESTED](#page-95-4) and Nm module has indicated a restart, ComM\_Nm\_RestartIndication(<channel>) ([\[SWS\\_ComM\\_00792\]](#page-114-3)), the ComM module

<span id="page-65-3"></span>**[SWS\_ComM\_00903]** dOn entering sub-state [COMM\\_FULL\\_COM\\_NET-](#page-95-4)[WORK\\_REQUESTED](#page-95-4) and Nm module has indicated a Network start, ComM\_Nm\_NetworkStartIndication(<channel>) ([\[SWS\\_ComM\\_00383\]](#page-112-5)), the ComM module shall request Nm\_PassiveStartup(<channel>) from the Network Managementc

This is not a "normal" transition to [COMM\\_FULL\\_COMMUNICATION](#page-135-2), ComM handle ComM\_Nm\_NetworkStartIndication() as "race condition" error (see [subsection](#page-77-1) [7.7.1\)](#page-77-1)

<span id="page-65-1"></span>**[SWS\_ComM\_00869]** dOn entering sub-state [COMM\\_FULL\\_COM\\_NET-](#page-95-4)[WORK\\_REQUESTED](#page-95-4) from another state or substate, if configuration parameter ComMNmVariant=[FULL](#page-167-1) ([\[ECUC\\_ComM\\_00568\]](#page-167-4)) and if a user has requested ComM\_RequestComMode(<user>,[COMM\\_FULL\\_COMMU-](#page-135-2)[NICATION](#page-135-2)) ([\[SWS\\_ComM\\_00110\]](#page-98-2)) the ComM module shall request Nm\_NetworkRequest(<channel>) from the Network Management for the corre-

66 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

shall request Nm\_PassiveStartup(<channel>) from the Network Managementc*()*

<span id="page-65-0"></span>**7.2.4.1 [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) sub-state**

[\[ECUC\\_ComM\\_00893\]](#page-165-1)) from the Network Management.c*()*

(see [\[ECUC\\_ComM\\_00893\]](#page-165-1)) from the Network Management.c*()*

that the transition is always valid.

*()*

([\[ECUC\\_ComM\\_00557\]](#page-155-3)) shall be started.c*()*

Comment for [\[SWS\\_ComM\\_00903\]](#page-65-3):

sponding NM channel.c*[\(SRS\\_ModeMgm\\_00049\)](#page-22-2)*

Note: Additionally Nm\_NetworkRequest may be invoked due to [\[SWS\\_ComM\\_00980\]](#page-53-2).

<span id="page-66-0"></span>**[SWS\_ComM\_00870]** dOn entering sub-state [COMM\\_FULL\\_COM\\_-](#page-95-4) [NETWORK\\_REQUESTED](#page-95-4), if configuration parameter ComMNmVariant=FULL ([\[ECUC\\_ComM\\_00568\]](#page-167-4)) and the DCM has indicated ComM\_DCM\_ActiveDiagnostic(<channel>) ([\[SWS\\_ComM\\_00873\]](#page-117-3)), the ComM module shall request Nm\_NetworkRequest(<channel>) from the Network Management for

<span id="page-66-4"></span>**[SWS\_ComM\_00889]** dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) and configuration parameter ComMNmVariant=[LIGHT](#page-167-2)|[NONE](#page-167-3) ([\[ECUC\\_ComM\\_00568\]](#page-167-4)) and timer for [ComMTMinFullComModeDuration](#page-155-2)([\[ECUC\\_ComM\\_00557\]](#page-155-3)) has expired and no user request ComM\_RequestComMode(<user>[,](#page-135-2) [COMM\\_FULL\\_COMMUNICATION](#page-135-2)) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)([\[SWS\\_ComM\\_00873\]](#page-117-3)), the ComM channel state machine shall switch to sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5).c

As long as timer for [ComMTMinFullComModeDuration](#page-155-2) has not expired the sub-state

<span id="page-66-3"></span>**[SWS\_ComM\_00888]** dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) and configuration parameter ComMNmVariant=[FULL](#page-167-1) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)) and no user request ComM\_RequestComMode(<user>,[COMM\\_FULL\\_COMMUNICATION](#page-135-2)) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)(see [\[SWS\\_ComM\\_00873\]](#page-117-3)), the ComM channel state machine shall switch to sub-state

No timer needed if AUTOSAR NM is used. This avoids redundant functionality because

<span id="page-66-1"></span>**[SWS\_ComM\_01017]** dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) and configuration parameter ComMNmVariant=[SLAVE\\_ACTIVE](#page-167-6) ([\[ECUC\\_ComM\\_00568\]](#page-167-4)) and no user request ComM\_RequestComMode(<user>,[COMM\\_FULL\\_COMMUNICA-](#page-135-2)[TION](#page-135-2)), the ComM channel state machine shall switch to sub-state [COMM\\_FULL\\_COM\\_-](#page-95-5)

<span id="page-66-2"></span>**[SWS\_ComM\_00915]** dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) and configuration parameter ComMNmVariant=[PASSIVE](#page-167-8) | [SLAVE\\_PASSIVE](#page-167-7) ([\[ECUC\\_ComM\\_00568\]](#page-167-4)), the ComM channel state machine shall switch to sub-

<span id="page-66-5"></span>**[SWS\_ComM\_00890]** dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)(see [\[SWS\\_ComM\\_00873\]](#page-117-3)) and communication limitation is requested (see section [REF]),

67 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5).c*[\(SRS\\_ModeMgm\\_09267\)](#page-24-12)*

the corresponding NM channel.c*[\(SRS\\_ModeMgm\\_00049\)](#page-22-2)*

Rationale for [\[SWS\\_ComM\\_00889\]](#page-66-4):

[COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5).c*()*

Rationale for [\[SWS\\_ComM\\_00888\]](#page-66-3):

AUTOSAR NM also ensures this functionality

[READY\\_SLEEP](#page-95-5).c*[\(SRS\\_ModeMgm\\_09266\)](#page-24-11)*

shall be kept, to prevent toggling.

*()*

ComM channel state machine shall immediately switch to sub-state [COMM\\_FULL\\_-](#page-95-5) [COM\\_READY\\_SLEEP](#page-95-5) and cancel the timer for [ComMTMinFullComModeDuration](#page-155-2).c

<span id="page-67-1"></span>**[SWS\_ComM\_00133]** dOn entering sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) and configuration parameter ComMNmVariant=[FULL](#page-167-1) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)), the ComM module shall request Nm\_NetworkRelease() from the Network Management

**[SWS\_ComM\_00891]** dOn entering sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) and configuration parameter ComMNmVariant=[LIGHT](#page-167-2) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)), the timer for [ComMNmLightTimeout](#page-167-9) (see [\[ECUC\\_ComM\\_00606\]](#page-167-10)) shall be started.c*()*

<span id="page-67-2"></span>**[SWS\_ComM\_00610]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) and configuration parameter ComMNmVariant=[LIGHT](#page-167-2) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)), this [ComM-](#page-160-1)[Channel](#page-160-1) has no PNC relation (either [ComMPncSupport](#page-154-0) is set to FALSE or this [ComMChannel](#page-160-1) is not referenced by a PNC) and the timer for [ComMNmLightTime](#page-167-9)[out](#page-167-9) (see [\[ECUC\\_ComM\\_00606\]](#page-167-10)) has expired, the ComM channel state machine shall

<span id="page-67-3"></span>**[SWS\_ComM\_01095]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) and configuration parameter ComMNmVariant=[LIGHT](#page-167-2) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)), this [ComM-](#page-160-1)[Channel](#page-160-1) is referenced by a PNC and the timer for [ComMNmLightTimeout](#page-167-9) (see [\[ECUC\\_ComM\\_00606\]](#page-167-10)) has expired, the ComM channel state machine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-135-3) as soon as all referencing PNCs reside in [COMM\\_-](#page-94-3)

Note: [\[SWS\\_ComM\\_01095\]](#page-67-3) prevents a [ComMChannel](#page-160-1) to transit to [COMM\\_NO\\_COMMU-](#page-135-3)[NICATION](#page-135-3), if this [ComMChannel](#page-160-1) acts in the role of a managed channel, this [ComM-](#page-160-1)[Channel](#page-160-1) is referenced by at least one PNC and the PNC is requested passively (PNC

<span id="page-67-4"></span>**[SWS\_ComM\_01096]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) and configuration parameter ComMNmVariant=[LIGHT](#page-167-2) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)), this [ComM-](#page-160-1)[Channel](#page-160-1) act in role of an managed channel and is referenced by a [ComMChannel](#page-160-1) in the role of a managing channel but not referenced by any PNC and the timer for [ComM-](#page-167-9)[NmLightTimeout](#page-167-9) (see [\[ECUC\\_ComM\\_00606\]](#page-167-10)) has expired, the ComM channel state machine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-135-3) as soon as the referencing [ComMChannel](#page-160-1) (managing channel) transit to [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-94-3).c*()*

Note: [\[SWS\\_ComM\\_01096\]](#page-67-4) prevents a [ComMChannel](#page-160-1) to transit to [COMM\\_NO\\_COMMU-](#page-135-3)[NICATION](#page-135-3), if this [ComMChannel](#page-160-1) acts in the role of a managed channel, this [ComM-](#page-160-1)[Channel](#page-160-1) is referenced by a [ComMChannel](#page-160-1) in the role of a managing channel without any referencing PNC and this [ComMChannel](#page-160-1) is requested passively (ComM channel

68 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

statemachine reside in [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5)).

<span id="page-67-0"></span>**7.2.4.2 [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) sub-state**

for the corresponding NM channels.c*()*

switch to state [COMM\\_NO\\_COMMUNICATION](#page-135-3).c*()*

[PNC\\_NO\\_COMMUNICATION](#page-94-3).c*()*

reside in [COMM\\_PNC\\_READY\\_SLEEP](#page-94-5)).

*()*

<span id="page-68-0"></span>**[SWS\_ComM\_00671]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) and configuration parameter ComMBusType=[COMM\\_BUS\\_TYPE\\_INTERNAL](#page-160-2) ([\[ECUC\\_ComM\\_00567\]](#page-160-3)), the ComM channel state machine shall immediately

<span id="page-68-1"></span>**[SWS\_ComM\_00882]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) and a user request [COMM\\_FULL\\_COMMUNICATION](#page-135-2) and communication limitation is disabled (see Section [REF]), the ComM channel state machine shall immediately switch to sub-state

<span id="page-68-2"></span>**[SWS\_ComM\_00883]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5), configuration parameter ComMNmVariant=[FULL](#page-167-1)|[LIGHT](#page-167-2)|[NONE](#page-167-3) ([\[ECUC\\_ComM\\_00568\]](#page-167-4)) and DCM indicate ComM\_DCM\_ActiveDiagnostic([\[SWS\\_ComM\\_00873\]](#page-117-3)), the ComM channel state machine shall switch to sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4).c*()*

Rationale for [\[SWS\\_ComM\\_00883\]](#page-68-2): A potential communication limitation (see Section [REF]) shall temporarily be inactive during an active diagnostic session, see

**[SWS\_ComM\_00892]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-95-5) and configuration parameter ComMNmVariant=LIGHT ([\[ECUC\\_ComM\\_00568\]](#page-167-4)) and a switch to sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4), due to request for [COMM\\_-](#page-135-2) [FULL\\_COMMUNICATION](#page-135-2) according to requirements in [\[SWS\\_ComM\\_00882\]](#page-68-1) or [\[SWS\\_ComM\\_00883\]](#page-68-2), the timer for [ComMNmLightTimeout](#page-167-9) ([\[ECUC\\_ComM\\_00606\]](#page-167-10))

69 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

switch to state [COMM\\_NO\\_COMMUNICATION](#page-135-3).c*()*

[COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4).c*()*

[\[SWS\\_ComM\\_00182\]](#page-72-1)

shall be canceled.c*()*

User

Channel

5: Configuration

without Partial Network 2: Redundant

User

PNC 2

Channel 2

3: Configuration with Partial Network Gateway Use Case 1

PNC 1

Channel 1

User

Channel

Control

EthIfSwitch-Portgroup

7: Configuration without Partial Network and EthIfSwitchportgroup control via Channel request

> Channel managing

10: Configuration

the same

PNC

With a ComMChannelPerTxOnlyPnc in combination with a managing and managed channel. Note: The kind of reference to reference the managed channel and the corresponding managing channel has to be

**Figure 7.7: User to Partial network and channel Mapping Use Cases**

**[SWS\_ComM\_00994]** dNo restrictions from the configuration of the <Bus>Nm Filter

Comment: The <Bus>NM Filter configuration shall be independent from the ComM

Rational: This enables waking up a PNC without being a member of the PNC, e.g. if a node just triggers a wake up of a PNC but the node is not kept awake by the PNC and

70 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

for partial networking shall apply to ComM user assignment to PNCs.c*()*

User

Channel 1

User

PNC

4: Configuration with Partial Network Gateway Use Case 2

> Channel managing

Otherwise the configuration is invalid

8: Configuration

Channel managed

Channel 2

User User PNC

with managing and managed channel. Note: if a user is mapped to a managed channel, then this user has also to be mapped to the corresponding managing channel.

Channel managed

User

<span id="page-69-0"></span>**7.3 ComM User to PNC Relations**

User

PNC

Channel

Configuration

User

User

PNC

Channel

1: Configuration with Partial Network

User

PNC

Channel

Link-Information

EthIfSwitch-Portgroup

6: Configuration with Partial Network and EthIfSwitchportgroup control via BswM

User

PNC-1

Channel1 Channel2

With a ComMChannelPerTxOnlyPnc. Note: PNC-1 request is transmitted on Channel2 only. A received PNC-1 request on Channel2 is discarded

other nodes keep the PNC awake

9: Configuration

PNC configuration.

Reference ComMChannelPerPnc Reference ComMChannelPerTxOnlyPnc

<span id="page-69-1"></span>ComMManageReference

<span id="page-70-0"></span>**[SWS\_ComM\_00995]** dIt shall be possible to map a configurable amount of [Com-](#page-158-2)[MUser](#page-158-2)s to one or more ComM channels using the parameter ComMUserPerChannel.c

1. The existing mapping of ComM users to system channels shall still be possible for backward compatibility. (i.e. the configuration containers will stay untouched)

2. In a multi channel system each user can be assigned to one or more channels. If the user requests a mode, all channels assigned to this user, shall switch to the

**[SWS\_ComM\_00912]** dIt shall be possible to map a configurable amount of [ComMUser](#page-158-2)s to one or more PNCs using the parameter ComMUserPerPnc (see

<span id="page-70-1"></span>**[SWS\_ComM\_01094]** dIt shall be possible to map a configurable amount of PNC(s) to a configurable amount of ComM channels by using the parameter [ComMChan](#page-171-0)[nelPerPnc](#page-171-0) (see [\[ECUC\\_ComM\\_00880\]](#page-171-1)) or [ComMChannelPerTxOnlyPnc](#page-171-2) (see [\[ECUC\\_ComM\\_00900\]](#page-171-3)). The mapping shall be possible for all [ComMChannel](#page-160-1)s in com-

• ComMVariant=[LIGHT](#page-167-2), if the [ComMChannel](#page-160-1) is in the role of a managed [ComM-](#page-160-1)[Channel](#page-160-1) and the corresponding managing [ComMChannel](#page-160-1) is also mapped to this

Note to [\[SWS\\_ComM\\_01094\]](#page-70-1): For more details regarding managed and managing

<span id="page-70-2"></span>**[SWS\_ComM\_00996]** dIt shall not be possible to map a [ComMUser](#page-158-2)s to a PNC and in

Rational for [\[SWS\\_ComM\\_00996\]](#page-70-2): Avoid redundant configuration since the channel is

<span id="page-70-3"></span>**[SWS\_ComM\_CONSTR\_00001]** dComM channel's that are referenced by a PNC are not allowed to be referenced by any [ComMUser](#page-158-2)s, if the PNC references at least one EthIfSwitchPortGroup . A configuration tool shall reject such a configuration as invalid (error). This constraint is only valid for a host ecu that control an Ethernet switch. In all other UseCases [ComMChannel](#page-160-1)s can be referenced by a PNC's and [ComMUser](#page-158-2)s.c*()*

71 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Note on [\[SWS\\_ComM\\_00996\]](#page-70-2): For more details refer to [Figure](#page-69-1) [7.7](#page-69-1) "use case 2"

addition to a ComM channel which is already referenced by the PNC.c*()*

corresponding mode. All other channels shall not be affected.

*[\(SRS\\_ModeMgm\\_09133,](#page-23-6) [SRS\\_ModeMgm\\_09090\)](#page-22-6)*

Comment:

[\[ECUC\\_ComM\\_00876\]](#page-172-0)).c*()*

• ComMVariant=[FULL](#page-167-1)

PNC

c*()*

bination with the following ComMNmVariants:

ComM channels refer to [subsection](#page-58-0) [7.2.1](#page-58-0)

implicitly already referenced by the PNC.

1

Rational on [\[SWS\\_ComM\\_CONSTR\\_00001\]](#page-70-3): If using PN in combination with EthIfSwitchPortGroups (derivation from a SystemDescriptionExtract if EcuInstance.ethSwitchPortGroupDerivation is set to TRUE), then the EthIfSwitchPort-Groups are switched by the EthIf\_SwitchPortGroupRequestMode API and not by a

Note for [\[SWS\\_ComM\\_CONSTR\\_00001\]](#page-70-3): For more details refer to [Figure](#page-69-1) [7.7](#page-69-1) "use

**[SWS\_ComM\_CONSTR\_00002]** dIf a ComM user reference a managed channel, then this ComM user shall also reference the corresponding managing channel. Otherwise the configuration is invalid. A configuration tool shall reject a configuration as invalid (error), if a user references a managed channel without referencing the corresponding

<span id="page-71-1"></span>**[SWS\_ComM\_CONSTR\_00003]**{DRAFT} dComM channels with ComMNmVariant = [SLAVE\\_PASSIVE](#page-167-7) are not allowed to be referenced by any [ComMUser](#page-158-2) or PNC. A configuration tool shall reject such a configuration as invalid (error).c*[\(SRS\\_ModeMgm\\_-](#page-24-11)*

Rational: ComM channels with ComMNmVariant = [SLAVE\\_PASSIVE](#page-167-7) shall always follow the communication request of their communication master and are not allowed to

**[SWS\_ComM\_CONSTR\_00005]** dIf a PNC references a ComM channel, then this PNC shall reference that ComM channel either using [ComMChannelPerPnc](#page-171-0) or [ComM-](#page-171-2)[ChannelPerTxOnlyPnc](#page-171-2), but not both. Otherwise the configuration is invalid. A con-

**[SWS\_ComM\_CONSTR\_00006]** dThe kind of reference (either [ComMChan](#page-171-0)[nelPerPnc](#page-171-0) or [ComMChannelPerTxOnlyPnc](#page-171-2)) from a PNC to a managed channel and the corresponding managing channel shall be the same. Otherwise the configuration is invalid. A configuration tool shall reject such a configuration as invalid (error).c

<span id="page-71-2"></span>**[SWS\_ComM\_00470]** dThe extended functionality described in this chapter shall be

Rationale for [\[SWS\\_ComM\\_00470\]](#page-71-2): During runtime a change in the inhibition / limita-

Comment: Configurable with parameter [ComMEcuGroupClassification](#page-152-1) (see

72 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

individually configurable during runtime per feature (e.g. enable wake up

tion strategy is required in order to cope with changing conditions.

inhibition but disable limitation to no communication).c*()*

Use Case: Change the wakeup inhibition via diagnostics.

request the corresponding master to wake-up the communication channel.

figuration tool shall reject such a configuration as invalid (error).c*()*

channel request.

managing channel.c*()*

<span id="page-71-0"></span>**7.4 Extended functionality**

[\[ECUC\\_ComM\\_00563\]](#page-152-2)).

Case 6".

*[09266\)](#page-24-11)*

*()*

• The purpose of mode inhibition is to limit the communication capabilities. For

• The following parameters are relevant to communication inhibition and have rela-

**–** [ComMNoCom](#page-162-0): "request bit" of mode inhibition (limit to NoCom), can be controlled by ComM\_LimitChannelToNoComMode() and ComM\_LimitECUToNoComMode(), only if [ComMEcuGroupClas](#page-152-1)[sification](#page-152-1) enable this functionality (see [\[ECUC\\_ComM\\_00563\]](#page-152-2),

**–** [ComMNoWakeup](#page-163-0): "request bit" of mode inhibition (wakeup inhibition), can be controlled by ComM\_PreventWakeUp(), only if [ComMEcuGroup-](#page-152-1)[Classification](#page-152-1) enable this functionality (see [\[ECUC\\_ComM\\_00563\]](#page-152-2),

**–** [ComMEcuGroupClassification](#page-152-1): "mask bits" of mode inhibition behavior, can be controlled by ComM\_SetECUGroupClassification(), regardless of

**[SWS\_ComM\_00301]** dThe ComM module shall offer interfaces to request and release

Comment: The ComM module doesn't care about who requests the mode inhibition

**[SWS\_ComM\_00488]** dIt shall be possible to enable and disable the mode inhibition for each channel (channel state machine) independently. This functionality shall not be

<span id="page-72-2"></span>**[SWS\_ComM\_00839]** dThe ComM module shall store the status of the user requests.c

Comment: [\[SWS\\_ComM\\_00839\]](#page-72-2) describes the desired behaviour during an active

<span id="page-72-3"></span>**[SWS\_ComM\_00840]** dThe ComM module shall store the updated status of the user

Rationale for [\[SWS\\_ComM\\_00840\]](#page-72-3): User requests shall be granted if the inhibition

Comment: Amount of active user requests from different users. [\[SWS\\_ComM\\_00840\]](#page-72-3)

<span id="page-72-1"></span>**[SWS\_ComM\_00182]** dThe communication inhibition shall get temporarily inactive

73 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

requests if a user releases a request during an active mode inhibition.c*()*

describes the desired behaviour during an active mode limitation.

but it is not a "normal" SW-C. It is a privileged SW-C or an OEM specific BSW.

details see [subsubsection](#page-73-0) [7.4.1.1](#page-73-0) and [subsubsection](#page-74-0) [7.4.1.2.](#page-74-0)

[\[SWS\\_ComM\\_00163\]](#page-108-4), [\[SWS\\_ComM\\_00124\]](#page-109-3)).

[ComMNoCom](#page-162-0) and [ComMNoWakeup](#page-163-0) values

<span id="page-72-0"></span>**7.4.1 Communication inhibition**

tionship to APIs described below:

[\[SWS\\_ComM\\_00156\]](#page-108-3)).

the corresponding mode inhibitions.c*()*

used by the ComM module itself.c*()*

during an active diagnostic session.c*()*

Note:

*()*

mode limitation.

gets disabled.

Rationale for [\[SWS\\_ComM\\_00182\]](#page-72-1): ECUs must not fall asleep during an active diag-

Comment: The DCM indicates the start of an active diagnostic session with ComM\_DCM\_ActiveDiagnostic(<channel>)([\[SWS\\_ComM\\_00873\]](#page-117-3)) and the end of a diagnostic session with ComM\_DCM\_InactiveDiagnostic(<channel>)([\[SWS\\_ComM\\_00874\]](#page-117-4)).

Information: Bus wake up inhibition in context of the ComM module means that the ComM module should take precautions against awaking other ECUs by starting the

Rationale: Awaking other ECUs by communication should be avoided because it is assumed that the ECU wakes up the bus because of an error (e.g. broken sensor).

Use Case: An error was detected on signal path of an active wake up line and this non reliable wake-up-source should not be able to awake the whole system anymore. An SW-C that controls error-reactions could set the wake up inhibition-status of related communication channels that usually get communication-requests from SW-Cs as the consequence of this event. This corrupts the forwarding of communication systemwide, based on unreliable wake up events. Or in case of application-specific system control, there is an SW-C that should switch off forwarding system wide wakeup's by

<span id="page-73-1"></span>**[SWS\_ComM\_00302]** dBus wake up Inhibition shall be performed by ignoring user

Comment: Ignoring user requests means accepting the requests but not executing them due to mode inhibition. The "highest win" strategy would apply immediately as soon as mode inhibition is switched off (see [\[SWS\\_ComM\\_00839\]](#page-72-2) and

<span id="page-73-2"></span>**[SWS\_ComM\_00218]** dA communication request ([COMM\\_FULL\\_COMMUNICATION](#page-135-2)) by a user shall be inhibited if the ComM Inhibition status is equal to [ComMNoWakeup](#page-163-0) is set to TRUE (see [\[ECUC\\_ComM\\_00569\]](#page-163-1)) for the corresponding channel and the current state of the channel is [COMM\\_NO\\_COMMUNICATION](#page-135-3) or [COMM\\_SILENT\\_COMMUNICA-](#page-135-4)

Rationale for [\[SWS\\_ComM\\_00218\]](#page-73-2): The inhibition should not get active, if the

<span id="page-73-3"></span>**[SWS\_ComM\_00219]** dThe inhibition shall not get active if the current communication

Rationale for [\[SWS\\_ComM\\_00219\]](#page-73-3): The bus is already awake if the current communi-

74 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

inhibition-status is set but the communication channel is already active.

communication under conditions like e.g. transport mode.

nostic session.

communication.

<span id="page-73-0"></span>**7.4.1.1 Bus wake up inhibition**

requests.c*[\(SRS\\_ModeMgm\\_09089\)](#page-22-7)*

state is [COMM\\_FULL\\_COMMUNICATION](#page-135-2) .c*()*

cation state is [COMM\\_FULL\\_COMMUNICATION](#page-135-2).

[\[SWS\\_ComM\\_00840\]](#page-72-3)).

[TION](#page-135-4)c*()*

<span id="page-74-1"></span>**[SWS\_ComM\_00066]** dThe ComM module shall never inhibit the "passive wake-up"

Rationale for [\[SWS\\_ComM\\_00066\]](#page-74-1): It must be always possible to react on bus wake

Comment: Reception is switched off in [COMM\\_NO\\_COMMUNICATION](#page-135-3) mode but the

<span id="page-74-4"></span>**[SWS\_ComM\_00157]** d[ComMNoWakeup](#page-163-0) status must be stored non volatile.c*[\(SRS\\_-](#page-22-7)*

Rationale for [\[SWS\\_ComM\\_00157\]](#page-74-4): Information must be available during start-up, before the communication is active ("Full Communication" mode entered). Changing or query is only possible after start-up with active communication (usually the "master",

<span id="page-74-5"></span>**[SWS\_ComM\_00625]** dThe status of the user requests shall also be updated if a user

<span id="page-74-2"></span>**[SWS\_ComM\_00303]** dIf the current state is [COMM\\_FULL\\_COM\\_NETWORK\\_RE-](#page-95-4)[QUESTED](#page-95-4) and when mode limitation to [COMM\\_NO\\_COMMUNICATION](#page-135-3) has been requested for the corresponding channel, ComM module shall switch to [COMM\\_FULL\\_-](#page-95-5) [COM\\_READY\\_SLEEP](#page-95-5) state to initiate a shutdown despite any user requests for [COMM\\_-](#page-135-2)

Rationale for [\[SWS\\_ComM\\_00303\]](#page-74-2): Forcing into [COMM\\_NO\\_COMMUNICATION](#page-135-3) mode is

Comment for [\[SWS\\_ComM\\_00303\]](#page-74-2): Limit to [COMM\\_NO\\_COMMUNICATION](#page-135-3) will only be performed if a channel was request actively. In that case all current user requests for full communication or even new requests will be ignored (see also [\[SWS\\_ComM\\_00215\]](#page-75-1)). The limit to no communication will not be performed, if a ComM

<span id="page-74-3"></span>**[SWS\_ComM\_00842]** dWhen ComM\_LimitChannelToNoComMode() is called, ComM module shall update the inhibition status (limitation to [COMM\\_NO\\_COMMUNICATION](#page-135-3)) for

Note: An update of the inhibition status due to a request for limit to [COMM\\_NO\\_COMMU-](#page-135-3)

75 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

needed to shut down software components, which keeps the bus awake.

[NICATION](#page-135-3) has to be performed always, independent of the current state.

who decides if the inhibition is active or not, is not on the same ECU).

capability.c*[\(SRS\\_ModeMgm\\_09071\)](#page-22-8)*

ups indicated by the EcuM module.

wake up capability is switched on.

releases a request.c*[\(SRS\\_ModeMgm\\_09155\)](#page-23-7)*

<span id="page-74-0"></span>**7.4.1.2 Limit to [COMM\\_NO\\_COMMUNICATION](#page-135-3) mode**

[FULL\\_COMMUNICATION](#page-135-2).c*[\(SRS\\_ModeMgm\\_09071\)](#page-22-8)*

channel is remotely kept awake due to a passive wakeup.

the corresponding channel.c*[\(SRS\\_ModeMgm\\_09071\)](#page-22-8)*

*[ModeMgm\\_09089\)](#page-22-7)*

<span id="page-75-2"></span>**[SWS\_ComM\_00355]** dIf [ComMResetAfterForcingNoComm](#page-154-3) is set to TRUE ( see [\[ECUC\\_ComM\\_00558\]](#page-154-4)) and when ComM enters [COMM\\_NO\\_COMMUNICATION](#page-135-3) after state transition from [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-95-4) to [COMM\\_FULL\\_-](#page-95-5) [COM\\_READY\\_SLEEP](#page-95-5) has been forced due to mode limitation to [COMM\\_NO\\_-](#page-135-3) [COMMUNICATION](#page-135-3) request ( see [\[SWS\\_ComM\\_00303\]](#page-74-2) ), then ComM shall call

Note: A call of BswM\_ComM\_InitiateReset() is the trigger for an ECU reset which has to be executed as soon as possible, depending on further needed actions (e.g. storing

Rationale: It is assumed that a faulty user will not release his "Full Communication" request without a re-initialization. Keeping the "Full Communication" request active

Use Case: It is assumed that a faulty ECU keeps the bus awake. As a consequence a

<span id="page-75-1"></span>**[SWS\_ComM\_00215]** dWhen mode limitation to [COMM\\_NO\\_COMMUNICATION](#page-135-3) has been requested, ComM module shall ignore all user requests with [COMM\\_FULL\\_COM-](#page-135-2)

<span id="page-75-3"></span>**[SWS\_ComM\_00582]** dThe ComM module shall clear the user requests after all the channels that belong to the corresponding user enter [COMM\\_NO\\_COMMUNICATION](#page-135-3)

Rationale for [\[SWS\\_ComM\\_00582\]](#page-75-3): Stored (faulty) user requests, which are assumed

Description: The ComM module shall reload the default value of the ComM inhibition

Comment: The current [ComMNoCom](#page-162-0) status for each channel shall not be stored persistently. [\[SWS\\_ComM\\_00582\]](#page-75-3) describes the desired behaviour after an executed mode

**[SWS\_ComM\_00402]** dThe ComM module shall use the corresponding interfaces of

<span id="page-75-4"></span>**[SWS\_ComM\_00664]** dThe ComM module shall omit calls to control the communication capabilities if configuration parameter [ComMBusType](#page-160-4)=[COMM\\_BUS\\_TYPE\\_INTER-](#page-160-2)

Rationale for [\[SWS\\_ComM\\_00664\]](#page-75-4): Internal communication has no corresponding bus

76 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

the Bus State Manager modules to control the communication capabilities.c*()*

BswM\_ComM\_InitiateReset().c*[\(SRS\\_ModeMgm\\_09071\)](#page-22-8)*

"network master" decides to force all ECUs to go to sleep.

leads to a toggling between network shutdown and network startup.

[MUNICATION](#page-135-2) for the corresponding channel.c*[\(SRS\\_ModeMgm\\_09071\)](#page-22-8)*

status from [ComMNoCom](#page-162-0) (see [\[ECUC\\_ComM\\_00571\]](#page-162-1)) during initialization.

all NvM blocks).

limitation.

interface.

mode.c*[\(SRS\\_ModeMgm\\_09078\)](#page-22-1)*

to keep the bus awake, must be cleared.

<span id="page-75-0"></span>**7.5 Bus communication management**

[NAL](#page-160-2) ([\[ECUC\\_ComM\\_00567\]](#page-160-3)).c*[\(SRS\\_ModeMgm\\_09168\)](#page-23-8)*

<span id="page-76-0"></span>**7.6 Network management dependencies**

Note on [\[SWS\\_ComM\\_00599\]](#page-76-1): For more details refer to [Table](#page-76-3) [7.3.](#page-76-3)

channel.

awake

[NONE](#page-167-3) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)).c*[\(SRS\\_ModeMgm\\_09132\)](#page-23-5)*

[SLAVE\\_ACTIVE](#page-167-6) No (but the corresponding master

[SLAVE\\_PASSIVE](#page-167-7) No (the slave will always follow the

[PASSIVE](#page-167-8) ECU is not allowed to keep the bus

<span id="page-76-3"></span>NM variant Keep bus awake capability Shutdown synchronization [NONE](#page-167-3) No shutdown synchronization by

> could trigger a wake-up based on a slave request for a wake-up. E.g. the LIN State Manager of a LIN master restarts wake-up repetition)

communication request of the corresponding master. The slave has no possibility to request a wake-up on the corresponding communication

[LIGHT](#page-167-2) Shutdown synchronization by ComM

[FULL](#page-167-1) ECU is allowed to keep the bus awake. Shutdown synchronization by ComM

**Table 7.3: Network management variants supported by the Communication Manager**

Comment: A synchronized shutdown is not possible with the [LIGHT](#page-167-2) variant thus the ECU may continuously restart ("toggle") because of a message from a node shutting

<span id="page-76-2"></span>**[SWS\_ComM\_00602]** dThe ComM module shall omit calls of NM services if configuration parameter ComMNmVariant = [LIGHT](#page-167-2) | [SLAVE\\_ACTIVE](#page-167-6) | [SLAVE\\_PASSIVE](#page-167-7) |

Rationale for [\[SWS\\_ComM\\_00602\]](#page-76-2): NM services are not available if no NM is avail-

77 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

networks are ready to go to sleep.

**Module**

down later.

able.

<span id="page-76-1"></span>**[SWS\_ComM\_00599]** dThe ComM module shall support the shutdown synchronization variants (configured with ComMNmVariant, see [\[ECUC\\_ComM\\_00568\]](#page-167-4)) [LIGHT](#page-167-2), [SLAVE\\_ACTIVE](#page-167-6), [SLAVE\\_PASSIVE](#page-167-7), [PASSIVE](#page-167-8) and [FULL](#page-167-1).c*[\(SRS\\_ModeMgm\\_09132\)](#page-23-5)*

Comment on [\[SWS\\_ComM\\_00599\]](#page-76-1): Only variant [FULL](#page-167-1) and [PASSIVE](#page-167-8) guarantees a synchronized shutdown between all nodes of a network. Note that since the NmIf cannot start the synchronized shutdown of coordinated networks before all networks are ready to go to sleep, requests from ComM to NmIf to release network communication on such a coordinated bus will be considered, but not always acted on directly. The NmIf will still answer with E\_OK, but network will not be released until all coordinated

AUTOSAR CP R23-11

ComM. Shutdown by switching off the

Synchronized by its master (e.g. LIN

Synchronized by its master (e.g. ComM channel with [ComMBusType](#page-160-4) set to [COMM\\_BUS\\_TYPE\\_ETH](#page-160-5) and used Ethernet hardware is compliant to OA

with means of a timeout (configured with [ComMNmLightTimeout](#page-167-9), [\[ECUC\\_ComM\\_00606\]](#page-167-10))

Shutdown synchronization by ComM with means of AUTOSAR NM.

with means of AUTOSAR NM.

power of the ECU.

TC10 (see [\[2\]](#page-15-3)))

master)

<span id="page-77-5"></span>**[SWS\_ComM\_00667]** dThe ComM module shall omit to call Nm\_NetworkRequest() from NM if configuration parameter ComMNmVariant= [LIGHT](#page-167-2)|[SLAVE\\_ACTIVE](#page-167-6)[|](#page-167-7)

[SLAVE\\_PASSIVE](#page-167-7)|[NONE](#page-167-3) (see [\[ECUC\\_ComM\\_00568\]](#page-167-4)).c*[\(SRS\\_ModeMgm\\_09132\)](#page-23-5)*

<span id="page-77-0"></span>**7.7 Bus error management**

<span id="page-77-2"></span>**7.8 Test support requirements**

*[\(SRS\\_ModeMgm\\_09155\)](#page-23-7)*

ory.c*[\(SRS\\_ModeMgm\\_09155\)](#page-23-7)*

*[ModeMgm\\_09155\)](#page-23-7)*

<span id="page-77-3"></span>**7.8.1 Inhibited Full Communication Request Counter**

problems related to unmotivated communication bus wake ups.

counter value is reached.c*[\(SRS\\_ModeMgm\\_09155\)](#page-23-7)*

value by a ComM module API call.c*[\(SRS\\_ModeMgm\\_09156\)](#page-23-9)*

<span id="page-77-1"></span>**7.7.1 Network Start Indication**

tions".

Rationale for [\[SWS\\_ComM\\_00667\]](#page-77-5): Service Nm\_NetworkRequest() is not available.

<span id="page-77-4"></span>**[SWS\_ComM\_00583]** dThe ComM module shall switch channel X to [COMM\\_FULL\\_-](#page-135-2) [COMMUNICATION](#page-135-2) if NM indicates ComM\_Nm\_NetworkStartIndication(<channel X>)

Use Case for [\[SWS\\_ComM\\_00583\]](#page-77-4): A node sends an NM message in "Prepare Bus Sleep" state but other nodes are already in "Bus Sleep" state because of "race condi-

<span id="page-77-6"></span>**[SWS\_ComM\_00138]** dThe ComM module shall provide one Inhibit counter for all rejected [COMM\\_FULL\\_COMMUNICATION](#page-135-2) mode requests. It shall count user requests, which cannot be fulfilled because the system has inhibited communication modes.c

Rationale for [\[SWS\\_ComM\\_00138\]](#page-77-6): The counter is used for detecting latent software

<span id="page-77-7"></span>**[SWS\_ComM\_00140]** dThe Inhibit counter ([\[SWS\\_ComM\\_00138\]](#page-77-6)) for all rejected [COMM\\_FULL\\_COMMUNICATION](#page-135-2) mode requests shall be stored in non-volatile mem-

<span id="page-77-8"></span>**[SWS\_ComM\_00141]** dThe range of the Inhibit counter ([\[SWS\\_ComM\\_00138\]](#page-77-6)) for all rejected [COMM\\_FULL\\_COMMUNICATION](#page-135-2) mode requests shall be 0 to 65535.c*[\(SRS\\_-](#page-23-7)*

<span id="page-77-9"></span>**[SWS\_ComM\_00142]** dThe Inhibit counter ([\[SWS\\_ComM\\_00138\]](#page-77-6)) for all rejected [COMM\\_FULL\\_COMMUNICATION](#page-135-2) mode requests shall stop to increment if the maximum

<span id="page-77-10"></span>**[SWS\_ComM\_00143]** dIt shall be possible to read out and reset the Inhibit counter ([\[SWS\\_ComM\\_00138\]](#page-77-6)) for all rejected [COMM\\_FULL\\_COMMUNICATION](#page-135-2) mode requests

78 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

and CommunicationAllowed flag is set to TRUE.c*[\(SRS\\_ModeMgm\\_09132\)](#page-23-5)*

Use Case for [\[SWS\\_ComM\\_00143\]](#page-77-10): It shall be possible to read out and reset the

Section "Error Handling" of the document [\[14\]](#page-15-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-78-2"></span>**[SWS\_ComM\_00234] Definiton of development errors in module ComM** d

<span id="page-78-5"></span>API service used without module initialization COMM\_E\_UNINIT 0x1 API service used with wrong parameters COMM\_E\_WRONG\_PARAMETERS 0x2 API Service used with a null pointer COMM\_E\_PARAM\_POINTER 0x3 Initialization failed COMM\_E\_INIT\_FAILED 0x4

*Type of error Related error code Error value*

c*[\(SRS\\_BSW\\_00323,](#page-21-1) [SRS\\_BSW\\_00327,](#page-21-2) [SRS\\_BSW\\_00337,](#page-21-3) [SRS\\_BSW\\_00385,](#page-21-4)*

<span id="page-78-3"></span>**[SWS\_ComM\_00612]** dIf ComM is not initialized, all ComM module and all API service other than ComM\_Init() (see [\[SWS\\_ComM\\_00146\]](#page-96-1)), ComM\_GetVersionInfo() (see [\[SWS\\_ComM\\_00370\]](#page-111-2)) and ComM\_GetStatus() (see [\[SWS\\_ComM\\_00242\]](#page-97-3)); shall:

<span id="page-78-4"></span>**[SWS\_ComM\_00858]** dIf development error detection is enabled by ComMDevErrorDetect (see [\[ECUC\\_ComM\\_00555\]](#page-151-1)): the function shall check that the service ComM\_Init was previously called. If the check fails, the function shall raise the de-

79 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

current status of the counter by a diagnostic service.

<span id="page-78-0"></span>**7.9 Error Classification**

the respective subsections below.

<span id="page-78-1"></span>**7.9.1 Development Errors**

*[SRS\\_BSW\\_00386\)](#page-21-5)*

c*[\(SRS\\_BSW\\_00406\)](#page-22-9)*

• not execute their normal operation,

• and return E\_NOT\_OK, if it has a standard return type.

velopment error COMM\_E\_UNINITc*[\(SRS\\_BSW\\_00406\)](#page-22-9)*

BSW modules.

<span id="page-79-0"></span>**7.9.2 Runtime Errors**

<span id="page-79-1"></span>**7.9.3 Transient Faults**

There are no transient faults.

<span id="page-79-2"></span>**7.9.4 Production Errors**

Service (ComM).

[Figure](#page-80-3) [7.8:](#page-80-3)

<span id="page-79-5"></span>**7.10.1 Architecture**

There are no production errors.

<span id="page-79-3"></span>**7.9.5 Extended Production Errors**

There are no extended production errors.

<span id="page-79-4"></span>**7.10 Communication Manager Module Services**

This section defines the AUTOSAR Interfaces of the Communication Manager Module

The overall architecture of the Communication Manager Module service is depicted in

80 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

c*()*

**[SWS\_ComM\_91110] Definiton of runtime errors in module ComM** d

<span id="page-79-6"></span>*Type of error Related error code Error value* Reading of data from NVRAM failed COMM\_E\_READ\_NV\_FAILED 0x01

UR000

UM000

. . .

URnnn

UMnnn

CW000

CL000

modeLimitation

provide

provide

provide

provide

…

provide

ComM\_RequestMode

ComM\_CurrentMode

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

**SW-C**

. . . require

require

require

require

…

require

ComM\_RequestMode

ComM\_CurrentMode

ComM\_ChannelWakeup

ComM\_ChannelLimitation

<span id="page-80-3"></span>ComM\_ECUModeLimitation

<span id="page-80-1"></span>**7.10.2.1 SW-Cs does not care about the ComM module at all**

… …

**Figure 7.8: ARPackage of the Communication Manager Module**

A SW-C that does not care about the Communication Manager Module will not require any of the interfaces defined in the ARPackage of the Communication Manager

In this use case, a SW-C wants to know what communication capabilities it has (expressed by a communication mode 'none', 'silent' or 'full' - see [ComM\\_Mode-](#page-135-6)[Type](#page-135-6)). The SW-C finds out about that by defining a port requiring the Interface ComM\_GetCurrentComMode. Depending on the available communication capabilities, the SW-C can specify that certain runnables of the SW-C should be executed or not. The Communication Manager Module must be configured correctly (with e.g. the physical channels that this SW-C uses for its logical communication) such that it has a port that provides this information about the current communication mode to the SW-C.

81 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-80-2"></span>**7.10.2.2 SW-Cs only cares about the state of its communication system**

**SW-C**

**Vehicle Mode Manager**

<span id="page-80-0"></span>**7.10.2 Use Cases**

Module.

AUTOSAR CP R23-11

UM000

. . .

provide

ComM\_CurrentMode

**Figure 7.9: SW-C requests state changes to the Communication Manager Module**

82 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**SW-C**

require

ComM\_CurrentMode

AUTOSAR CP R23-11

UR000

UM000

. . .

provide

provide

ComM\_RequestMode

ComM\_CurrentMode

<span id="page-82-0"></span>**7.10.2.3 SW-Cs explicitly wants to take influence on its communication state**

**Figure 7.10: SW-C requires state changes within the Communication Manager Module**

In this use case, the SW-C wants to explicitly take influence on the communicationstate of the physical channels it needs. The SW-C indicates this by a specific port. Through this port, the SW-C can then request the Communication Manager Module mode "No Communication" or "Full Communication". The Communication Manager Module will use these calls to request the corresponding communication mode from

<span id="page-82-1"></span>**[SWS\_ComM\_00848]** dThe Communication Manager Module shall provide an AUTOSAR port to allow the request of an communication mode by calling 'ComM\_RequestComMode' (see [\[SWS\\_ComM\\_00110\]](#page-98-2)).c*[\(SRS\\_ModeMgm\\_09078\)](#page-22-1)*

For a SW-C using the "direct API" of the RTE, the SW-C could for example do the

<sup>4</sup> e = Rte\_Call\_comRequest\_RequestComMode(COMM\_FULL\_COMMUNICATION);

<sup>7</sup> // successfully requested the Com Manager Module to move to

83 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**SW-C**

require

require

**and reads out current communication state**

the corresponding Bus State Manager module.

<sup>3</sup> // SW-C wants to send and receive data

<sup>1</sup> MySW-C\_Runnable\_Init(self)

<sup>5</sup> if (e == RTE\_E\_OK)

following:

<sup>2</sup> {

<sup>6</sup> {

ComM\_RequestMode

ComM\_CurrentMode

AUTOSAR CP R23-11

// full communication mode

// an error occurred when

// that mode;

MySW-C\_Runnable\_Loop(self)

**Mode Limitation**

if (status == ready\_to\_sleep)

if (e == E\_MODE\_LIMITATION)

// interacting with the Com Manager module

Rte\_Call\_comRequest\_GetMaxComMode(&max);

// a more serious error occurred ...

if (max==COMM\_NO\_COMMUNICATION)

// a current ComMMode limitation forbids going into

// let's ask what the maximal allowed ComMMode is

//no need to send; ready for shutdown communication

Rte\_Call\_comRequest\_RequestComMode(COMM\_NO\_COMMUNICATION);

Comment: Note that these APIs do not require that the SW-C has knowledge of the

<span id="page-83-0"></span>**7.10.2.4 SW-C wants to interact directly with physical channels activate ECU**

The SW-C shall request mode from BswM. BswM will handle the direct communication

84 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

 } else {

{

{

 }; }; ... };

{

{

with ComM.

 ... }; };

channels that it needs.

 ... }; } else {

CW000

CW001

CL000

CL001

modeLimitation

provide

provide

provide

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

**Figure 7.11: Interaction between BswM and the ComM module**

This section specifies the Port Interfaces that are needed to operate the Communica-

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface the SW-C can set the desired state of all communication channels that are relevant for that component, to "No Communication" or "Full Communication". In order to keep the SW-Cs code independent from the values of the handles that are used to identify the user towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_UserRequest. As a further consequence of this approach, the Communication Manager Module has a

85 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Basic Software Mode Manager** require

require

require

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

<span id="page-84-0"></span>**7.10.3 Specification of Ports and Port Interfaces**

<span id="page-84-2"></span>**7.10.3.2 Ports and Port Interface for User Requests**

tion Manager Module functionality over the RTE.

<span id="page-84-1"></span>**7.10.3.1 Types used by the interfaces**

See [8.7.4](#page-134-2) ["Implementation Data Types"](#page-134-2).

**7.10.3.2.1 General Approach**

separate port for each user.

AUTOSAR CP R23-11

**7.10.3.2.2 Data Types**

No data types are needed for this interface.

See [8.7.2.4](#page-129-0) ["ComM\\_UserRequest"](#page-129-0).

**Manager Module**

**7.10.3.3.1 General approach**

*[\(SRS\\_ModeMgm\\_09085\)](#page-22-4)*

**7.10.3.2.3 Port interface ComM\_UserRequest**

**7.10.3.3.2 Port interface ComM\_CurrentMode**

**[COMM\\_FULL\\_COMMUNICATION](#page-135-2)**

receiver interface ComM\_CurrentChannelRequest'.

See [8.7.3.1](#page-134-1) ["ComM\\_CurrentMode"](#page-134-1).

**7.10.3.4.1 General approach**

*[ModeMgm\\_09084\)](#page-22-10)*

<span id="page-85-0"></span>**7.10.3.3 Ports and Port Interfaces for the current mode of the Communication**

<span id="page-85-4"></span>**[SWS\_ComM\_00847]** dThe Communication Manager Module shall have an AU-TOSAR port providing the ModeSwitchInterface interface 'ComM\_CurrentMode'.c

<span id="page-85-3"></span>**[SWS\_ComM\_00733]** dThe Communication Manager Module shall have a separate port providing the ModeSwitchInterface interface 'ComM\_CurrentMode' for each con-

A SW-C that wants to get informed about its current Communication Manager Module

<span id="page-85-1"></span>**7.10.3.4 Ports and Port Interfaces for the ComM users currently requesting**

<span id="page-85-2"></span>**[SWS\_ComM\_00734]** dThe Communication Manager Module shall have an optional (see [\[ECUC\\_ComM\\_00787\]](#page-162-2)) separate port providing the sender-receiver interface 'ComM\_CurrentChannelRequest' for each configured ComM channel.c*[\(SRS\\_-](#page-22-10)*

Rationale for [\[SWS\\_ComM\\_00734\]](#page-85-2): A SW-C that wants to get informed about, which users are currently requesting [COMM\\_FULL\\_COMMUNICATION](#page-135-2) requires the sender-

86 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

figured user, to which a SW-C is connected.c*[\(SRS\\_ModeMgm\\_09085\)](#page-22-4)*

Mode requires the ModeSwitchInterface interface ComM\_CurrentMode.

<span id="page-86-3"></span>**[SWS\_ComM\_00736]** dWhenever the set of ComM users currently requesting [COMM\\_-](#page-135-2) [FULL\\_COMMUNICATION](#page-135-2) for a channel changes, the Communication Manager Module shall update the data element fullComRequestors. A change shall update the data element only, when the Communication Manager Module accepts the communication

Note: Requests which are accepted but not processed because of active ModeLimita-

<span id="page-86-2"></span>**[SWS\_ComM\_00740]** dThe Communication Manager Module can be configured to have an AUTOSAR port providing the client-server interface

A SW-C, which plays the role of a "Mode Manager", can use this interface to change

<span id="page-86-4"></span>**[SWS\_ComM\_00747]** dThe Communication Manager Module can be configured to have an AUTOSAR port providing the Client-Server Interface

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to take precautions against awaking other ECU's by

87 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

request of the ComM user.c*[\(SRS\\_ModeMgm\\_09078\)](#page-22-1)*

**7.10.3.4.3 Port Interface ComM\_CurrentChannelRequest**

<span id="page-86-0"></span>**7.10.3.5 Ports and Port Interface for ECU Mode Limitation**

ComM\_ECUModeLimitation.c*[\(SRS\\_ModeMgm\\_09071\)](#page-22-8)*

**7.10.3.5.2 Port interface ComM\_ECUModeLimitation**

<span id="page-86-1"></span>**7.10.3.6 Ports and Port Interface for Channel Wake up**

ComM\_ChannelWakeup.c*[\(SRS\\_ModeMgm\\_09089\)](#page-22-7)*

tions will lead to an update of the data element.

See [8.7.4.4](#page-136-0) ["ComM\\_UserHandleArrayType"](#page-136-0).

See [8.7.1.1](#page-126-2) ["ComM\\_CurrentChannelRequest"](#page-126-2).

**7.10.3.4.2 Data Types**

**7.10.3.5.1 General approach**

the behaviour of the entire ECU.

**7.10.3.6.1 General approach**

See [8.7.2.3](#page-128-0) ["ComM\\_ECUModeLimitation"](#page-128-0).

starting the communication. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelWakeup. As a further consequence of this approach, the Communication Manager Module has separate ports for each channel.

**7.10.3.6.2 Port interface ComM\_ChannelWakeup**

ComM\_ChannelLimitation.c*[\(SRS\\_ModeMgm\\_09071\)](#page-22-8)*

**7.10.3.7.2 Port interface ComM\_ChannelLimitation**

<span id="page-87-0"></span>**7.10.3.7 Ports and Port Interface for interface Channel Limitation**

<span id="page-87-2"></span>**[SWS\_ComM\_00752]** dThe Communication Manager Module can be configured to have an AUTOSAR port providing the Client-Server Interface

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to inhibit communication mode for a given channel. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modelled as "port defined argument values" of the Provide Ports on the Communication Manager Module side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelLimitation. As a further consequence of this approach, the Communication Manager Module has

<span id="page-87-1"></span>**7.10.3.8 Definition of the Service of the Communication Manager Module**

This section provides guidance on the definition of the Communication Manager Module service. There are ports on both sides of the RTE. This description of the Communication Manager Module service defines the ports below the RTE. Each SW-C, which uses the Service, must contain "service ports" in its own SW-C description which will

88 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

See [8.7.2.2](#page-127-0) ["ComM\\_ChannelWakeup"](#page-127-0).

**7.10.3.7.1 General approach**

separate ports for each channel.

See [8.7.2.1](#page-126-4) ["ComM\\_ChannelLimitation"](#page-126-4).

be connected to the ports of the COM Manager module, so that the RTE can be gen-

Comment: Note that these definitions can only be completed during ECU configuration (because it depends on certain configuration parameters of the Communication Manager Module, which determine the number of ports provided by the Communication Manager Module service). Also note that the implementation of an SW-C does not

/\* This is the definition of the Communication Manager Module as a

This is the 'outside-view' of the Communication Manager Module \*/

ProvidePort ComM\_ECUModeLimitation modeLimitation;

// if ComMModeLimitationEnabled (see ECUC\_ComM\_00560);

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see ECUC\_ComM\_00559)

// To facilitate configuration, the index of this user shall

// configuration of the Communication Manager Module.

ProvidePort ComM\_UserRequest UR000; // (see 7.10.3.2.2)

ProvidePort ComM\_UserRequest UR001; //(see 7.10.3.2.2)

 ProvidePort ComM\_UserRequest UR<COMM\_USER\_LIST.size-1>; ProvidePort ComM\_CurrentMode UM<COMM\_USER\_LIST.size-1>;

// port present for each channel if configured

ProvidePort ComM\_CurrentChannelRequest CR000;

ProvidePort ComM\_CurrentChannelRequest CR<NC-1>;

// port present for each channel

// port present for each channel

ProvidePort ComM\_ChannelWakeup CW000;

ProvidePort ComM\_CurrentMode UM000;

ProvidePort ComM\_CurrentMode UM001;

 // (see ECUC\_ComM\_00787) // there are NC channels;

*[ModeMgm\\_09071,](#page-22-8) [SRS\\_ModeMgm\\_09157\)](#page-23-12)*

ProvidePort ComM\_ChannelWakeup CW<NC-1>;

ProvidePort ComM\_ChannelLimitation CL000;

ProvidePort ComM\_ChannelLimitation CL<NC-1>;

// there are NC channels;

// port present if ComMModeLimitationEnabled (see ECUC\_ComM\_00560)

// For each user the Communication Manager Module provides 2 ports.

// correspond to the index in the array COMM\_USER\_LIST used for the

// The number of users must correspond to the size of this array.

c*[\(SRS\\_ModeMgm\\_09078,](#page-22-1) [SRS\\_ModeMgm\\_09080,](#page-22-3) [SRS\\_ModeMgm\\_09084,](#page-22-10) [SRS\\_ModeMgm\\_09172,](#page-23-10) [SRS\\_ModeMgm\\_09149,](#page-23-11) [SRS\\_ModeMgm\\_09168,](#page-23-8) [SRS\\_-](#page-22-8)*

89 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

erated.

depend on these definitions.

service.

<span id="page-88-0"></span>**[SWS\_ComM\_00744]** d

Service ComM

{

...

...

...

...

};

<span id="page-89-0"></span>**7.10.4 Runnables and Entry points**

This is the inside description of the Communication Manager Module. This detailed

description is only needed for the configuration of the local RTE.

RunnableEntity LimitECUToNoComMode

 canbeInvokedConcurrently = FALSE RunnableEntity ReadInhibitCounter

 canbeInvokedConcurrently = FALSE RunnableEntity ResetInhibitCounter

 canbeInvokedConcurrently = FALSE RunnableEntity SetECUGroupClassification

 canbeInvokedConcurrently = FALSE RunnableEntity LimitChannelToNoComMode

 canbeInvokedConcurrently = FALSE RunnableEntity GetInhibitionStatus

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = TRUE

 canbeInvokedConcurrently = TRUE RunnableEntity GetRequestedComMode symbol "ComM\_GetRequestedComMode" canbeInvokedConcurrently = TRUE RunnableEntity GetCurrentComMode

canbeInvokedConcurrently = TRUE

 modeLimitation.SetECUGroupClassification -> SetECUGroupClassification // per-channel behaviour only present

 RunnableEntity PreventWakeup symbol "ComM\_PreventWakeup" canbeInvokedConcurrently = FALSE

RunnableEntity RequestComMode

RunnableEntity GetMaxComMode

// (see ECUC\_ComM\_00560)

// there are NC channels

\*/

InternalBehavior of the Communication Manager Module

// Runnable entities of the Communication Manager Module

symbol "ComM\_LimitECUToNoComMode" /\* see SWS\_ComM\_00124\*/

symbol "ComM\_ReadInhibitCounter" /\* see SWS\_ComM\_00224 \*/

symbol "ComM\_ResetInhibitCounter" /\* see SWS\_ComM\_00108 \*/

symbol "ComM\_SetECUGroupClassification" /\* see SWS\_ComM\_00552

symbol "ComM\_LimitChannelToNoComMode" /\* see SWS\_ComM\_00163 \*/

symbol "ComM\_GetInhibitionStatus" /\*see SWS\_ComM\_00619 \*/

symbol "ComM\_RequestComMode" /\* see SWS\_ComM\_00110 \*/

symbol "ComM\_GetMaxComMode" /\* see SWS\_ComM\_00085 \*/

symbol "ComM\_GetCurrentComMode" /\*see SWS\_ComM\_00083 \*/

 modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode modeLimitation.ReadInhibitCounter -> ReadInhibitCounter modeLimitation.ResetInhibitCounter -> ResetInhibitCounter

// the following applies if ComMModeLimitationEnabled

// if ComMModeLimitationEnabled (see ECUC\_ComM\_00560)

90 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-89-1"></span>**7.10.4.1 Internal behaviour**

<span id="page-89-2"></span>**[SWS\_ComM\_00745]** d

{

// To facilitate configuration, the names of the channels

CL000.LimitChannelToNoComMode -> LimitChannelToNoComMode

value.value=Channel[0].COMM\_CHANNEL\_ID}

CLnnn.LimitChannelToNoComMode -> LimitChannelToNoComMode

value.value=Channel[nnn].COMM\_CHANNEL\_ID}

value.value=Channel[0].COMM\_CHANNEL\_ID}

value.value=Channel[nnn].COMM\_CHANNEL\_ID}

// Note that the port-argument value must be consistent with the

// Note that the exact data-type of the UserHandleType must of

// be defined BEFORE RTE\_configuration, but does NOT affect the

c*[\(SRS\\_ModeMgm\\_09078,](#page-22-1) [SRS\\_ModeMgm\\_09080,](#page-22-3) [SRS\\_ModeMgm\\_09084,](#page-22-10) [SRS\\_ModeMgm\\_09172,](#page-23-10) [SRS\\_ModeMgm\\_09149,](#page-23-11) [SRS\\_ModeMgm\\_09168,](#page-23-8) [SRS\\_-](#page-22-8)*

91 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see ECUC\_ComM\_00559)

// configure the Communication Manager Module

value.type=NetworkHandleType,

CLnnn.GetInhibitionStatus -> GetInhibitionStatus

value.type=NetworkHandleType,

value.type=NetworkHandleType,

value.type=NetworkHandleType,

// value in the configuration COMM\_USER\_LIST

// API seen by the SW-Cs that use the service

 UR000.GetRequestedComMode -> GetRequestedComMode UR000.GetCurrentComMode -> GetCurrentComMode

 value.type= ComM\_UserhandleType, value.value=COMM\_USER\_LIST[0]}

 URnnn.GetRequestedComMode -> GetRequestedComMode URnnn.GetCurrentComMode -> GetCurrentComMode

 value.type= ComM\_UserhandleType, value.value=COMM\_USER\_LIST[n]}

 UR000.RequestComMode -> RequestComMode UR000.GetMaxComMode -> GetMaxComMode

 URnnn.RequestComMode -> RequestComMode URnnn.GetMaxComMode -> GetMaxComMode

// per-channel behaviour only present

CW000.preventWakeUp -> PreventWakeUp

CWnnn.preventWakeUp -> PreventWakeUp

CL000.GetInhibitionStatus -> GetInhibitionStatus

// to the index of the channel in the "Channel" container used to

correspond

PortArgument {port=CL000,

PortArgument {port=CLnnn,

PortArgument {port=CW000,

PortArgument {port=CWnnn,

// per-user behaviour

course

PortArgument {port=UR000,

PortArgument {port=URnnn,

*[ModeMgm\\_09071,](#page-22-8) [SRS\\_ModeMgm\\_09157\)](#page-23-12)*

...

...

...

};

Comment:

'modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode' is supposed to define an OperationInvokedEvent that links the OperationPrototype to the runnable

<span id="page-91-0"></span>**7.10.4.2 Header file to be included by the Communication Manager Module**

The RTE deals with the Communication Manager Module as with any normal SW-C. The RTE will be able to generate a header-file based on the internal-behaviour description of the Communication Manager Module which contains for instance a definition of the API's (like Rte\_Ports\_CurrentMode\_P) which are available to the Communication Manager Module. This implies that an implementation of the Communication Manager

In its role as central module dealing with different network types the ComM interaction spans across partitions in case the Com-Stack is distributed and so shall provide required multi-core features to ensure a clean architecture and keep the network de-

<span id="page-91-4"></span>**[SWS\_ComM\_01019]** dThe ComM module shall apply appropriate mechanisms to allow calls of its APIs from other partitions than its main function, e.g. by providing a

<span id="page-91-5"></span>**[SWS\_ComM\_01020]** dComM shall interact with <Bus>SM (i.e. call <Bus>SM APIs) only in the partition, where the respective <Bus>SM module is assigned to.c*[\(SRS\\_-](#page-22-11)*

<span id="page-91-6"></span>**[SWS\_ComM\_01059]** dComM shall interact with Dcm (i.e. call Dcm APIs) only in the

Note: Even though the basic software is distributed across several partitions, ComM and Nm Masters should reside in the same partition in order to keep mode interfaces between the two modules simple (for further information see chapter Master/Satellite-

<span id="page-91-3"></span>**[SWS\_ComM\_00459]** dIt shall be possible to integrate the ComM module delivered as

92 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

partition, where the Dcm module is assigned to.c*[\(SRS\\_BSW\\_00459\)](#page-22-11)*

• Allow IP protection and guaranteed test coverage: object code

entity that is supposed to be executed.

Module must include this generated header-file.

pendent clusters free of multi-partition (multi-core) add-ons.

<span id="page-91-1"></span>**7.11 Multicore Distribution**

ComM satellite.c*[\(SRS\\_BSW\\_00459\)](#page-22-11)*

approach in [\[21\]](#page-16-4) (Guide to BSW Distribution)).

<span id="page-91-2"></span>**7.12 Non functional requirements**

source or object code into the AUTOSAR stack.

*[BSW\\_00459\)](#page-22-11)*

Rationale:

• Allow high efficiency and configurability at system generation time (by integrator):

93 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

source code.

<span id="page-92-0"></span>**7.13 Security Events**

The module does not report security events.

c*[\(SRS\\_BSW\\_00342\)](#page-21-6)*

2 Function call has been successful

<span id="page-93-8"></span>3 Function could not provide the

4 Function could not provide the

5 Function call has been

affected user

affected user

but mode can not be granted because of mode inhibition.

current mode of the PNC, since multiple PNCs are assigned to the

current mode of the PNC, since no PNC is assigned to the

successfully, but functionality cannot be executed because PNC learning phase is active.

<span id="page-93-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

ComStack\_Types.h PNCHandleType

*Module Header File Imported Type* ComStack\_Types ComStack\_Types.h NetworkHandleType

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-93-7"></span>COMM\_E\_MODE\_ LIMITATION

COMM\_E\_MULTIPLE\_ PNC\_ASSIGNED

COMM\_E\_NO\_PNC\_

<span id="page-93-10"></span>COMM\_E\_LEARNING\_

<span id="page-93-9"></span>ASSIGNED

ACTIVE

fined in this Specification.c*[\(SRS\\_BSW\\_00441\)](#page-22-12)*

*Description* – *Available via* ComM.h

<span id="page-93-3"></span>**8.2 Type definitions**

c*[\(SRS\\_BSW\\_00348,](#page-21-7) [SRS\\_BSW\\_00357\)](#page-21-8)*

<span id="page-93-5"></span>**[SWS\_ComM\_00820] Definition of imported datatypes of module ComM** d

Rte\_NvM\_Type.h NvM\_RequestResultType

<span id="page-93-4"></span>**[SWS\_ComM\_91027] Definition of Std\_ReturnType-extension for module ComM**

c*[\(SRS\\_BSW\\_00331,](#page-21-9) [SRS\\_BSW\\_00369,](#page-21-10) [SRS\\_BSW\\_00377,](#page-21-11) [SRS\\_BSW\\_00441\)](#page-22-12)*

<span id="page-93-6"></span>**[SWS\_ComM\_00863]** dThe following Data Types shall be used for the functions de-

94 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Std\_Types.h Std\_VersionInfoType

The ComM API uses the following extension to Std\_ReturnType:

<span id="page-93-1"></span>**8.1 Imported types**

<span id="page-93-2"></span>**8.1.1 Standard types**

d

*Range*

usable. This shall be the default value after reset. This status shall have the value 0.

<span id="page-94-0"></span>**8.2.1 ComM\_InitStatusType**

*Name* ComM\_InitStatusType

*Description* Initialization status of ComM.

*Kind* Enumeration

*Available via* ComM.h

<span id="page-94-1"></span>**8.2.2 ComM\_PncModeType**

*Kind* Enumeration

*Name* ComM\_PncModeType

*Description* Current mode of a PNC

*Available via* ComM.h

<span id="page-94-2"></span>**8.2.3 ComM\_StateType**

*Kind* Type *Derived from* uint8

*Name* ComM\_StateType

COMM\_PNC\_READY\_

COMM\_PNC\_NO\_ COMMUNICATION

COMM\_PNC\_ REQUESTED\_WITH\_ WAKEUP\_REQUEST

COMM\_PNC\_PREPARE\_

<span id="page-94-5"></span>SLEEP

<span id="page-94-4"></span>SLEEP

*Range*

c*()*

*Range*

c*()*

**[SWS\_ComM\_00668] Definition of datatype ComM\_InitStatusType** d

**[SWS\_ComM\_00673] Definition of datatype ComM\_PncModeType** d

**[SWS\_ComM\_00674] Definition of datatype ComM\_StateType** d

5

95 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-94-9"></span>COMM\_UNINIT 0x00 The COM Manager is not initialized or not

COMM\_INIT 0x01 The COM Manager is initialized and usable.

COMM\_PNC\_REQUESTED 0x00 PNC is requested by a local ComM user

<span id="page-94-7"></span><span id="page-94-6"></span>0x01 PNC is requested by a remote ComM user

0x02 PNC is active with no deadline monitoring

<span id="page-94-8"></span>0x04 PNC is requested by a local ComM user. The

Ethernet hardware).

mode is used to indicate the BswM, that an active PNC request should trigger also a wake-up of the used communication hardware, if this is supported and configured (e.g. used for Ethernet switch port switching in combination with OA TC10 compliant

<span id="page-94-3"></span>0x03 PNC does not communicate

4

COMM\_SILENT\_COM 4 –

SILENT\_COM: Communicatio Mode='Silent Communication'

specific

Note: All functions in this chapter requires previous initialization (ComM\_Init), except

96 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* This type contains the implementation-specific post build configuration structure.

**[SWS\_ComM\_00162] Definition of datatype ComM\_ConfigType** d

<span id="page-95-6"></span>implementation specific *Type* –

This is a list of functions provided for upper layer modules.

<span id="page-95-2"></span>0 –

<span id="page-95-3"></span>1 –

<span id="page-95-4"></span>2 –

3 –

ComM states vs. Communication Modes: COMM\_NO\_COM\* : Communication Mode='No Communication' COMM\_FULL\_COM\*: Communication Mode='Full Communication' COMM\_

*Comment* The contents of the initialization data structure are implementation

COMM\_NO\_COM\_NO\_ PENDING\_REQUEST

COMM\_NO\_COM\_ REQUEST\_PENDING

*Range*

c*()*

*Elements*

c*()*

COMM\_FULL\_COM\_ NETWORK\_REQUESTED

<span id="page-95-5"></span>COMM\_FULL\_COM\_ READY\_SLEEP

*Description* State and sub-state of ComM state machine

*Available via* ComM.h

<span id="page-95-0"></span>**8.2.4 ComM\_ConfigType**

*Kind* Structure

*Available via* ComM.h

the following ones:

• ComM\_Init

<span id="page-95-1"></span>**8.3 Function definitions**

• ComM\_GetVersionInfo

*Name* ComM\_ConfigType

<span id="page-96-0"></span>**8.3.1 ComM\_Init**

*Service Name* ComM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComM.h

channels of the PNC Gateway.c*()*

ComM\_UpdatePncToChannelMapping.

[\[SWS\\_ComM\\_00103\]](#page-122-1).

*()*

shall be 0.c*()*

*Syntax* void ComM\_Init (

)

<span id="page-96-1"></span>**[SWS\_ComM\_00146] Definition of API function ComM\_Init** d

[const ComM\\_ConfigType\\*](#page-95-6) ConfigPtr

*Description* Initializes the AUTOSAR Communication Manager and restarts the internal state machines.

**[SWS\_ComM\_00793]** dCaveats of ComM\_Init(): The NVRAM Manager module has to be initialized to have the possibility to "direct" access the ComM module's parameters.c

**[SWS\_ComM\_00864]** dIn ComM\_Init() ComM shall read non-volatile parameters specified in [\[SWS\\_ComM\\_00103\]](#page-122-1) with the values read from non-volatile memory (NVRAM). If no parameters are available (e.g. reading of NvM Block fails), ComM

**[SWS\_ComM\_01098]** dDefault value used for initialization of the inhibition counter

**[SWS\_ComM\_01099]** dDefault value used for initialization of the PNC-to-channel Mapping shall be a two-dimensional array with the statically configured mapping of PNC to

<span id="page-96-2"></span>**[SWS\_ComM\_01100]** dDefault value used for initialization of the PNC Membership shall be a PNC bit vector that holds the statically configured PNCs for the node.c*()*

Note for [\[SWS\\_ComM\\_01100\]](#page-96-2): Default values for [ComMEcuGroupClassification](#page-152-1) and inhibition status are used according to configuration parameters referenced in

<span id="page-96-3"></span>**[SWS\_ComM\_01101]** dIf reading the data from non-volatile memory (NVRAM) fails,

Note to [\[SWS\\_ComM\\_01101\]](#page-96-3): If ComM reports [COMM\\_E\\_READ\\_NV\\_FAILED](#page-79-6), an application could react on this error scenario, e.g. update PNC Membership by calling ComM\_UpdatePncMembership or update PNC-to-channel Mapping by calling

97 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComM shall report the runtime error [COMM\\_E\\_READ\\_NV\\_FAILED](#page-79-6) to DET.c*()*

*Parameters (in)* ConfigPtr Pointer to post-build configuration data

c*[\(SRS\\_BSW\\_00101,](#page-21-12) [SRS\\_BSW\\_00358,](#page-21-13) [SRS\\_BSW\\_00414\)](#page-22-13)*

shall use the default values for the initialization.c*()*

<span id="page-97-0"></span>**8.3.2 ComM\_DeInit**

*Service Name* ComM\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComM.h

<span id="page-97-1"></span>**8.3.3 ComM\_GetStatus**

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* ComM\_GetStatus

c*[\(SRS\\_BSW\\_00336\)](#page-21-14)*

*()*

called.

*Syntax* void ComM\_DeInit (

void )

specified in [\[SWS\\_ComM\\_00103\]](#page-122-1) to NVRAM.c*()*

*Syntax* Std\_ReturnType ComM\_GetStatus (

)

<span id="page-97-2"></span>**[SWS\_ComM\_00147] Definition of API function ComM\_DeInit** d

*Description* This API de-initializes the AUTOSAR Communication Manager.

<span id="page-97-4"></span>**[SWS\_ComM\_00794]** dDe-initialization in ComM\_DeInit() shall only be performed if all channels controlled by the ComM module are in [COMM\\_NO\\_COMMUNICATION](#page-139-6) mode.c

Rationale for [\[SWS\\_ComM\\_00794\]](#page-97-4): Since the ComM\_DeInit()API cannot return an error message, it must be assured that all channels are in [COMM\\_NO\\_COMMUNICATION](#page-139-6) mode and [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-95-2) sub-state before ComM\_DeInit()is

**[SWS\_ComM\_00865]** dIn ComM\_DeInit ComM shall store non-volatile parameters

<span id="page-97-3"></span>**[SWS\_ComM\_00242] Definition of API function ComM\_GetStatus** d

[ComM\\_InitStatusType\\*](#page-94-9) Status

*Parameters (out)* Status COMM\_UNINIT: The ComM is not initialized or not usable.

5

98 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Default value after startup or after ComM\_DeInit() is called. COMM\_INIT: The ComM is initialized and usable.

E\_NOT\_OK: Return of initialization status failed

E\_NOT\_OK: Return of Inhibition Status failed

M\_DeInit() ComM should have status COMM\_UNINIT, and a new call to ComM\_Init needed to

4

*Description* Returns the initialization status of the AUTOSAR Communication Manager. After a call to Com

make sure ComM restart internal state machines to defailt values.

**[SWS\_ComM\_00619] Definition of API function ComM\_GetInhibitionStatus** d

*Return value* Std\_ReturnType E\_OK: Successfully return of initialization status

*Available via* ComM.h

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* ComM.h

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-98-1"></span>**8.3.5 ComM\_RequestComMode**

*Service Name* ComM\_RequestComMode

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-98-0"></span>**8.3.4 ComM\_GetInhibitionStatus**

*Service Name* ComM\_GetInhibitionStatus

)

*Syntax* Std\_ReturnType ComM\_GetInhibitionStatus (

*Parameters (in)* Channel See NetworkHandleType

*Description* Returns the inhibition status of a ComM channel.

*Syntax* Std\_ReturnType ComM\_RequestComMode (

<span id="page-98-4"></span>[ComM\\_UserHandleType](#page-135-7) User, [ComM\\_ModeType](#page-135-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

*Parameters (out)* Status See ComM\_InhibitionStatusType

*Return value* Std\_ReturnType E\_OK: Successfully returned Inhibition Status

<span id="page-98-2"></span>**[SWS\_ComM\_00110] Definition of API function ComM\_RequestComMode** d

ComMode COMM\_FULL\_COMMUNICATION COMM\_NO\_ COMMUNICATION

5

99 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-98-3"></span>NetworkHandleType Channel, [ComM\\_InhibitionStatusType\\*](#page-134-4) Status

c*[\(SRS\\_BSW\\_00406\)](#page-22-9)*

[COMM\\_E\\_MODE\\_LIMITATION](#page-93-7): Mode can not be granted because

E\_NOT\_OK: Return of maximum allowed Communication Mode

E\_NOT\_OK: Changing to the new mode failed

4

<span id="page-99-1"></span>**[SWS\_ComM\_00795]** dConfiguration of ComM\_RequestComMode: Relationship between users and channels. A user is statically mapped to one or more channels.c

**[SWS\_ComM\_00085] Definition of API function ComM\_GetMaxComMode** d

*Return value* Std\_ReturnType E\_OK: Successfully returned maximum allowed Communication Mode

failed *Description* Function to query the maximum allowed Communication Mode of the corresponding user.

c*()* Use Case: This function provides the possibility to request the maximum possible mode (e.g. user wants to check if it is possible to get "Full Communication" mode or if

100 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-99-2"></span>[ComM\\_UserHandleType](#page-135-7) User, [ComM\\_ModeType\\*](#page-135-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

a limitation/inhibition is active). This is needed for diagnosis/debugging..

of mode inhibition.

The following modes are no vaild user requests, since they are used as internal modes: - COMM\_SILENT\_COMMUNICATION (this mode is used for synchronization at shutdown) - COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST (this mode is used internally within the ComM channel statemachine to trigger the lower layers to request a wakeup on the network if the used hardware support such a feature. (e.g. Ethernet hardware which is

- COMM\_FULL\_COMMUNICATION. The communication request could also be released due to

*Return value* Std\_ReturnType E\_OK: Successfully changed to the new mode

The following modes are valid user requests:

*Description* Requesting of a Communication Mode by a user.

compatible with OA TC10).

- COMM\_NO\_COMMUNICATION

a ComM communication inhibition

Note:

*Parameters (out)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09081\)](#page-22-14)*

*[\(SRS\\_ModeMgm\\_09090\)](#page-22-6)*

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* ComM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-99-0"></span>**8.3.6 ComM\_GetMaxComMode**

*Service Name* ComM\_GetMaxComMode

)

*Syntax* Std\_ReturnType ComM\_GetMaxComMode (

*Parameters (out)* ComMode See ComM\_ModeType

E\_NOT\_OK: Return of requested Communication Mode failed

<span id="page-100-3"></span>**[SWS\_ComM\_00374]** dIf more than one channel is linked to one user request and the maximum allowed modes of the channels are different, then the function ComM\_GetMaxComMode shall return the lowest mode (see [\[SWS\\_ComM\\_00867\]](#page-26-3)

<span id="page-100-1"></span>**[SWS\_ComM\_00796]** dConfiguration of ComM\_GetMaxComMode: Relationship between users and channels. A user is statically mapped to one or more channels.c

<span id="page-100-2"></span>**[SWS\_ComM\_00079] Definition of API function ComM\_GetRequestedComMode**

*Return value* Std\_ReturnType E\_OK: Successfully returned requested Communication Mode

*Description* Function to query the currently requested Communication Mode of the corresponding user.

Module itself, to prevent redundant storage of status information by the users.

c*[\(SRS\\_ModeMgm\\_09149\)](#page-23-11)* Rationale for [\[SWS\\_ComM\\_00079\]](#page-100-2): The requested user "Communication Mode" has to be stored volatile within the Communication Manager

Comment: If the Communication Manager Module would not have this service every user has to store the status on its own –> redundant and possibly inconsistent storage

Note: A user is statically mapped to one or more channels. The relationship between users and channels is reflected by the configuration (see [\[ECUC\\_ComM\\_00658\]](#page-169-1)).

101 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

and [\[SWS\\_ComM\\_00868\]](#page-26-4)).c*[\(SRS\\_ModeMgm\\_09149\)](#page-23-11)*

*[\(SRS\\_ModeMgm\\_09090\)](#page-22-6)*

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* ComM.h

of the same data.

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

<span id="page-100-0"></span>**8.3.7 ComM\_GetRequestedComMode**

*Service Name* ComM\_GetRequestedComMode

)

*Syntax* Std\_ReturnType ComM\_GetRequestedComMode (

<span id="page-100-4"></span>[ComM\\_UserHandleType](#page-135-7) User, [ComM\\_ModeType\\*](#page-135-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

*Parameters (out)* ComMode Name of the requested mode

E\_NOT\_OK: Return of Communication Mode from Bus State

<span id="page-101-0"></span>**8.3.8 ComM\_GetCurrentComMode**

*Service Name* ComM\_GetCurrentComMode

)

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09084\)](#page-22-10)*

*[\(SRS\\_ModeMgm\\_09172\)](#page-23-10)*

*[\(SRS\\_ModeMgm\\_09090\)](#page-22-6)*

*Service ID [hex]* 0x6a

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

<span id="page-101-1"></span>**8.3.9 ComM\_GetCurrentPNCComMode**

*Service Name* ComM\_GetCurrentPNCComMode

)

*Syntax* Std\_ReturnType ComM\_GetCurrentPNCComMode (

[ComM\\_UserHandleType](#page-135-7) User, [ComM\\_ModeType\\*](#page-135-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType ComM\_GetCurrentComMode (

*Parameters (out)* ComMode See ComM\_ModeType

<span id="page-101-6"></span>[ComM\\_UserHandleType](#page-135-7) User, [ComM\\_ModeType\\*](#page-135-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

<span id="page-101-2"></span>**[SWS\_ComM\_00083] Definition of API function ComM\_GetCurrentComMode** d

*Return value* Std\_ReturnType E\_OK: Successfully returned Communication Mode from Bus

*Description* Function to query the current Communication Mode. ComM shall use the corresponding

State Manager

Manager failed

(Call to Bus State Manager API: <Bus>SM \_GetCurrentComMode(...))

<span id="page-101-4"></span>**[SWS\_ComM\_00176]** dIf more than one channel is linked to one user request and the modes of the channels are different, the function ComM\_GetCurrentComMode shall return the lowest mode (see [\[SWS\\_ComM\\_00867\]](#page-26-3) and [\[SWS\\_ComM\\_00868\]](#page-26-4)).c

<span id="page-101-3"></span>**[SWS\_ComM\_00798]** dConfiguration of ComM\_GetCurrentComMode: Relationship between users and channels. A user is statically mapped to one or more channels.c

<span id="page-101-5"></span>**[SWS\_ComM\_91002] Definition of API function ComM\_GetCurrentPNCComMode**

<span id="page-101-7"></span>5

102 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

interfaces of the Bus State Managers to get the current Communication Mode of the network.

E\_NOT\_OK: Return of the PNC state referenced by the given Com

[COMM\\_E\\_MULTIPLE\\_PNC\\_ASSIGNED](#page-93-8): Function could not provide the current mode of the PNC, since multiple PNCs are

[COMM\\_E\\_NO\\_PNC\\_ASSIGNED](#page-93-9): Function could not provide the current mode of the PNC, since no PNC is assigned to the

4

*Return value* Std\_ReturnType E\_OK: Successfully returned the state of the PNC referenced by

<span id="page-102-4"></span>the given ComMUser

assigned to the affected user

MUser failed

affected user

*Description* The function returns the current Communication Mode of the corresponding PNC the affected

<span id="page-102-1"></span>**[SWS\_ComM\_01022]** dIf more than one PNC is assigned to the affected user, the function ComM\_GetCurrentPNCComMode shall return [COMM\\_E\\_MULTIPLE\\_PNC\\_-](#page-93-8)

Comment to [\[SWS\\_ComM\\_01022\]](#page-102-1): For multiple PNCs it is not possible to return a consistent communication mode since the PNCs could have different communication

<span id="page-102-2"></span>**[SWS\_ComM\_01023]** dIf no PNC is assigned to the affected user, the function ComM\_GetCurrentPNCComMode shall return [COMM\\_E\\_NO\\_PNC\\_ASSIGNED](#page-93-9) as [Com-](#page-102-4)

<span id="page-102-3"></span>**[SWS\_ComM\_01024]** dIf [\[SWS\\_ComM\\_01022\]](#page-102-1) and [\[SWS\\_ComM\\_01023\]](#page-102-2) do not apply, the function shall query for the current communication mode of the corresponding PNC statemachine the user is assigned to. If the corresponding PNC statemachine is in main state COMM\_PNC\_FULL\_COMMUNICATION, then the function shall return [COMM\\_-](#page-139-4) [FULL\\_COMMUNICATION](#page-139-4) as [ComMode](#page-102-4). If the corresponding PNC statemachine is main state COMM\_PNC\_NO\_COMMUNCATION, then the function shall return [COMM\\_NO\\_-](#page-139-6)

Note: The service interface ComM\_UserRequest provides the possibility among others to query for the current mode of a channel and to query for the current mode of a PNC. Since the service interface has [ComM\\_ModeType](#page-135-6) as a return value type, the main state of the ComM PNC statemachine has to be mapped to the main state of the ComM

<span id="page-102-0"></span>**[SWS\_ComM\_01025]** dConfiguration of ComM\_GetCurrentPNCComMode: Relationship between users and PNCs. A user is statically mapped to one or more PNCs.c

103 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Parameters (out)* ComMode See ComM\_ModeType

user is assigned to.

[ASSIGNED](#page-93-8) as [ComMode](#page-102-4) .c*[\(SRS\\_ModeMgm\\_09149\)](#page-23-11)*

[COMMUNICATION](#page-139-6) as [ComMode](#page-102-4).c*[\(SRS\\_ModeMgm\\_09149\)](#page-23-11)*

*[\(SRS\\_ModeMgm\\_09090,](#page-22-6) [SRS\\_ModeMgm\\_09246\)](#page-23-0)*

*Parameters (inout)* None

*Available via* ComM.h

[Mode](#page-102-4).c*[\(SRS\\_ModeMgm\\_09149\)](#page-23-11)*

channel statemachine

c*()*

modes.

<span id="page-103-0"></span>**8.3.10 ComM\_GetPncToChannelMapping**

*Service Name* ComM\_GetPncToChannelMapping

<span id="page-103-7"></span>)

*Service ID [hex]* 0x68

*Parameters (in)* None *Parameters (inout)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

[TIVE](#page-93-10).c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

*[ModeMgm\\_09259\)](#page-24-13)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_GetPncToChannelMapping ( uint8\* MappingTable, uint8\* ChannelCnt, uint8\* PNCBitVectorLength

**ping** d

<span id="page-103-4"></span>**[SWS\_ComM\_91013] Definition of API function ComM\_GetPncToChannelMap-**

MappingTable Pointer to an array of uint8 which stores for each channel a PNC

PNCBitVectorLength Pointer to the length in bytes of the PNC bit vector where each bit

because PNC learning phase is active.

<span id="page-103-5"></span>ChannelCnt Pointer to the number of physical channels passed in the

<span id="page-103-6"></span>MappingTable

*Return value* Std\_ReturnType E\_OK: Successfully get PNC-to-channel-mapping entry

*Description* This function returns the current configuration of the ECUs PNC-to-channel-mapping.

[pingSupport](#page-152-0) are set to TRUE.c*[\(SRS\\_ModeMgm\\_09258\)](#page-24-9)*

<span id="page-103-1"></span>**[SWS\_ComM\_01034]** dFunction ComM\_GetPncToChannelMapping shall be only available if [ComMPncGatewayEnabled](#page-153-0) and [ComMDynamicPncToChannelMap-](#page-152-0)

<span id="page-103-2"></span>**[SWS\_ComM\_01035]** dIf [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE on at least one channel and when PNC learning phase is active, then the function ComM\_GetPncToChannelMapping shall return with [COMM\\_E\\_LEARNING\\_AC-](#page-93-10)

<span id="page-103-3"></span>**[SWS\_ComM\_01036]** dIf [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE on at least one channel and when PNC learning phase is not active, then the function ComM\_GetPncToChannelMapping shall provide within MappingTable the current PNC-to-channel mapping as a two-dimensional array where on first dimension all ComM channels where [ComMPncGatewayType](#page-164-0) is set are handled according to their derived order in ComM and on second dimension all configured [ComMPnc](#page-170-2) according to their order given by their [ComMPncId](#page-170-1). ComM shall also set the parameter [ChannelCnt](#page-103-5) and [PNCBitVectorLength](#page-103-6) accordingly and return with E\_OK.c*[\(SRS\\_-](#page-24-13)*

Note: The content of this MappingTable can only be interpreted correctly by application

104 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

or tester correctly if the number of Channels and PNCs and their order is known.

represents one PNC

bit vector representing the mapping of PNCs to the channel

E\_NOT\_OK: Getting of PNC-to-channel-mapping entry failed [COMM\\_E\\_LEARNING\\_ACTIVE](#page-93-10): Functionality cannot be executed

<span id="page-104-0"></span>**8.3.11 ComM\_UpdatePncToChannelMapping**

*Service Name* ComM\_UpdatePncToChannelMapping

)

*Service ID [hex]* 0x62

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

*[ModeMgm\\_09259\)](#page-24-13)*

[TIVE](#page-93-10).c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_UpdatePncToChannelMapping ( const uint8\* MappingTable,

> uint8 channelCnt, uint8 PNCBitVectorLength

[pingSupport](#page-152-0) are set to TRUE.c*[\(SRS\\_ModeMgm\\_09258\)](#page-24-9)*

**Mapping** d

*Parameters (in)*

<span id="page-104-5"></span>**[SWS\_ComM\_91015] Definition of API function ComM\_UpdatePncToChannel**

MappingTable Pointer to an array of uint8 which stores for each channel a PNC

PNCBitVectorLength Length in bytes of the PNC bit vector where each bit represents

because PNC learning phase is active.

channelCnt Number of physical channels passed in the MappingTable

<span id="page-104-6"></span>one PNC

<span id="page-104-1"></span>**[SWS\_ComM\_01037]** dFunction ComM\_UpdatePncToChannelMapping shall be only available if [ComMPncGatewayEnabled](#page-153-0) and [ComMDynamicPncToChannelMap-](#page-152-0)

<span id="page-104-2"></span>**[SWS\_ComM\_01038]** dIf [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE on at least one channel and the function ComM\_UpdatePncToChannelMapping is called, ComM shall check if ChannelCnt matches the number of ComM channels where [ComMPncGatewayType](#page-164-0) is set and [PNCBitVectorLength](#page-104-6) matches the length PNC bit vector. If one parameter does not match and ComMDevErrorDetect is set to TRUE, then ComM shall call Det\_ReportError with [COMM\\_E\\_WRONG\\_PARAMETERS](#page-78-5). If one parameter does not match, then ComM shall return with E\_NOT\_OK.c*[\(SRS\\_-](#page-24-13)*

<span id="page-104-3"></span>**[SWS\_ComM\_01039]** dIf [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE on at least one channel, when passed parameters match (see [\[SWS\\_ComM\\_01038\]](#page-104-2)) and when PNC learning phase is active, then the function ComM\_UpdatePncToChannelMapping shall return with [COMM\\_E\\_LEARNING\\_AC-](#page-93-10)

<span id="page-104-4"></span>**[SWS\_ComM\_01040]** dIf [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE on at least one channel, when passed parameters match (see [\[SWS\\_ComM\\_01038\]](#page-104-2)) and PNC learning phase is not active, then the function

105 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Return value* Std\_ReturnType E\_OK: Successfully set PNC-to-channel-mapping entry

*Description* This function can be used to set entries within the ECUs PNC-to-channel-mapping

<span id="page-104-7"></span>bit vector representing the mapping of PNCs to the channel

E\_NOT\_OK: Set of PNC-to-channel-mapping entry failed [COMM\\_E\\_LEARNING\\_ACTIVE](#page-93-10): Functionality cannot be executed

E\_NOT\_OK: Reset of PNC-to-channel-mapping to default failed [COMM\\_E\\_LEARNING\\_ACTIVE](#page-93-10): Functionality cannot be executed

because PNC learning phase is active.

ComM\_UpdatePncToChannelMapping shall merge for all PNCs the provided information with their current PNC-to-channel mappings whereby MappingTable shall be interpreted as a two-dimensional array with on first dimension all ComM channels where [ComMPncGatewayType](#page-164-0) is set are handled according to their derived order in ComM and on second dimension all configured [ComMPnc](#page-170-2) according to their order given by their [ComMPncId](#page-170-1). Additionally it shall return with E\_OK.c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

<span id="page-105-4"></span>**[SWS\_ComM\_91017] Definition of API function ComM\_ResetPncToChannelMap-**

*Return value* Std\_ReturnType E\_OK: Successfully reset PNC-to-channel-mapping to default

*Description* This function resets dynamic entries within the ECUs PNC-to-channel-mapping to default

<span id="page-105-1"></span>**[SWS\_ComM\_01041]** dFunction ComM\_ResetPncToChannelMapping shall be only available if [ComMPncGatewayEnabled](#page-153-0) and [ComMDynamicPncToChannelMap-](#page-152-0)

<span id="page-105-2"></span>**[SWS\_ComM\_01042]** dIf [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE on at least one channel and when PNC learning phase is active, then the function ComM\_ResetPncToChannelMapping shall return with [COMM\\_E\\_LEARNING\\_AC-](#page-93-10)

<span id="page-105-3"></span>**[SWS\_ComM\_01043]** dIf [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE on at least one channel and when PNC learning phase is not active, then the function ComM\_ResetPncToChannelMapping shall set the PNC-to-channel mappings to the default values from the original configuration (i.e. static entries) and return with

106 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-105-0"></span>**8.3.12 ComM\_ResetPncToChannelMapping**

*Service Name* ComM\_ResetPncToChannelMapping

values

[pingSupport](#page-152-0) are set to TRUE.c*[\(SRS\\_ModeMgm\\_09258\)](#page-24-9)*

<span id="page-105-5"></span>void )

*Syntax* Std\_ReturnType ComM\_ResetPncToChannelMapping (

**ping** d

*Service ID [hex]* 0x63

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

[TIVE](#page-93-10).c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

E\_OK.c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: PNC Learning algorithm could not be started [COMM\\_E\\_LEARNING\\_ACTIVE](#page-93-10): Functionality cannot be executed

because PNC learning phase is active.

Learning Bit (in order for receiving nodes to respond) together with the Repeat Message Request Bit (in order for receiving nodes to return into NM Repeat Message State). This

function is used for the optional Dynamic PNC-to-channel-mapping feature.

<span id="page-106-1"></span>**[SWS\_ComM\_01044]** dFunction ComM\_PnLearningRequest shall be only available if [ComMDynamicPncToChannelMappingSupport](#page-152-0) is set to TRUE.c*[\(SRS\\_ModeMgm\\_-](#page-24-9)*

<span id="page-106-2"></span>**[SWS\_ComM\_01045]** dIf [ComMDynamicPncToChannelMappingSupport](#page-152-0) is set to TRUE on at least one channel and when PNC learning phase is active, then the function ComM\_PnLearningRequest shall return with [COMM\\_E\\_LEARNING\\_ACTIVE](#page-93-10).c

<span id="page-106-4"></span>**[SWS\_ComM\_01058]** dIf ComM\_PnLearningRequest is called, PNC learning phase is inactive and at least one ComMChannel resides in another state than [COMM\\_-](#page-139-4) [FULL\\_COMMUNICATION](#page-139-4), then the function ComM\_PnLearningRequest shall return

Note: When ComM\_PnLearningRequest is called, all relevant communication channels need to be already in [COMM\\_FULL\\_COMMUNICATION](#page-139-4) state. This could be achieved by requesting an active diagnostic session via call of ComM\_DCM\_ActiveDiagnostic(). The learning phase may be triggered by a diagnostic

<span id="page-106-3"></span>**[SWS\_ComM\_01046]** dIf [ComMDynamicPncToChannelMappingSupport](#page-152-0) is set to TRUE on at least one channel and when the PNC learning phase is not active, then the function ComM\_PnLearningRequest shall call the API Nm\_PnLearningRequest on all channels where [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE

107 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-106-0"></span>**8.3.13 ComM\_PnLearningRequest**

*Service Name* ComM\_PnLearningRequest

*Service ID [hex]* 0x64

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09260\)](#page-24-6)*

*[\(SRS\\_ModeMgm\\_09260\)](#page-24-6)*

with E\_NOT\_OK.c*[\(SRS\\_ModeMgm\\_09260\)](#page-24-6)*

and return with E\_OK.c*[\(SRS\\_ModeMgm\\_09260\)](#page-24-6)*

*[09258\)](#page-24-9)*

tester.

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_PnLearningRequest (

<span id="page-106-6"></span>void )

<span id="page-106-5"></span>**[SWS\_ComM\_91019] Definition of API function ComM\_PnLearningRequest** d

*Return value* Std\_ReturnType E\_OK: Successfully started PNC Learning algorithm

*Description* Triggers the NM to return into NM Repeat Message State and send the Partial Network

<span id="page-107-0"></span>**8.3.14 ComM\_UpdatePncMembership**

*Service Name* ComM\_UpdatePncMembership

)

*Service ID [hex]* 0x65

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09263\)](#page-24-14)*

*[\(SRS\\_ModeMgm\\_09260\)](#page-24-6)*

• Return with E\_OK.

c*[\(SRS\\_ModeMgm\\_09260\)](#page-24-6)*

*[ModeMgm\\_09258\)](#page-24-9)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_UpdatePncMembership ( boolean Control,

<span id="page-107-5"></span>const uint8\* PncMembership

*Return value* Std\_ReturnType E\_OK: ComM\_PncMembership successfully updated

*Description* This function is used by SWCs to update the PNC membership which is transmitted during PNC

<span id="page-107-1"></span>**[SWS\_ComM\_01047]** dFunction ComM\_UpdatePncMembership shall be only available if [ComMDynamicPncToChannelMappingSupport](#page-152-0) is set to TRUE.c*[\(SRS\\_-](#page-24-9)*

<span id="page-107-2"></span>**[SWS\_ComM\_01048]** dIf [ComMDynamicPncToChannelMappingSupport](#page-152-0) is set to TRUE on at least on channel and when PNC learning phase is active, then the function ComM\_UpdatePncMembership shall return with [COMM\\_E\\_LEARNING\\_ACTIVE](#page-93-10).c

<span id="page-107-3"></span>**[SWS\_ComM\_01049]** dIf [ComMDynamicPncToChannelMappingEnabled](#page-161-0) is set to TRUE on at least on channel and PNC Learning phase is not active, then the function

• When Control = 0, then the current PNC membership shall be applied with logical AND (conjunction) operation on the parameter PncMembership (This would only

• When Control = 1, then the current PNC membership shall be applied with logical OR (disjunction) operation on the parameter PncMembership (This would only set

108 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComM\_UpdatePncMembership shall perform the following actions:

unset the bits out of the PncBitMask)

the bits out of the PncBitMask)

<span id="page-107-4"></span>**[SWS\_ComM\_91021] Definition of API function ComM\_UpdatePncMembership** d

Control Boolean Parameter: 0 = Unset the corresponding Bits in PncBit

PncMembership Array of uint8 with <PNC Vector Length> Elements that holds the current PNC Membership of the node

because PNC learning phase is active.

Learning. This function is used for the optional Dynamic PNC-to-channel-mapping feature.

Mask 1 = Set the corresponding Bits in PncBitMask

E\_NOT\_OK: Error occurred while updating the PNC membership. [COMM\\_E\\_LEARNING\\_ACTIVE](#page-93-10): Functionality cannot be executed

E\_NOT\_OK: Change of wake up status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see

<span id="page-108-0"></span>**8.3.15 ComM\_PreventWakeUp**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09157\)](#page-23-12)*

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*[ModeMgm\\_09089\)](#page-22-7)*

**Mode** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* ComM\_PreventWakeUp

)

<span id="page-108-1"></span>**8.3.16 ComM\_LimitChannelToNoComMode**

*Service Name* ComM\_LimitChannelToNoComMode

)

*Syntax* Std\_ReturnType ComM\_LimitChannelToNoComMode ( NetworkHandleType Channel,

<span id="page-108-5"></span>boolean Status

*Parameters (in)* Channel See NetworkHandleType

*Syntax* Std\_ReturnType ComM\_PreventWakeUp (

boolean Status

*Parameters (in)* Channel See NetworkHandleType

<span id="page-108-3"></span>**[SWS\_ComM\_00156] Definition of API function ComM\_PreventWakeUp** d

*Return value* Std\_ReturnType E\_OK: Successfully changed wake up status for the channel

<span id="page-108-2"></span>**[SWS\_ComM\_00799]** dConfiguration of ComM\_PreventWakeUp: Configurable with [ComMWakeupInhibitionEnabled](#page-156-0) (see [\[ECUC\\_ComM\\_00559\]](#page-156-1)).c*[\(SRS\\_-](#page-22-7)*

<span id="page-108-4"></span>**[SWS\_ComM\_00163] Definition of API function ComM\_LimitChannelToNoCom**

enabled

5

109 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Status FALSE: Limit channel to COMM\_NO\_COMMUNICATION

disabled TRUE: Limit channel to COMM\_NO\_COMMUNICATION

*Description* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding channel.

Status FALSE: Wake up inhibition is switched off TRUE: Wake up inhibition is switched on

ECUC\_ComM\_00563)

<span id="page-108-6"></span>NetworkHandleType Channel,

E\_NOT\_OK: Change of inhibition status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see

<span id="page-109-4"></span>TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

E\_NOT\_OK: Change of inhibition status for the ECU failed, e.g. ComMEcuGroupClassification disables the functionality (see

4 *Return value* Std\_ReturnType E\_OK: Successfully changed inhibition status for the channel

<span id="page-109-1"></span>**[SWS\_ComM\_00800]** dConfiguration of ComM\_LimitChannelToNoComMode: Configurable with [ComMModeLimitationEnabled](#page-153-4) (see [\[ECUC\\_ComM\\_00560\]](#page-153-5)) and [ComMResetAfterForcingNoComm](#page-154-3) (see [\[ECUC\\_ComM\\_00558\]](#page-154-4)).c*[\(SRS\\_-](#page-22-8)*

<span id="page-109-3"></span>**[SWS\_ComM\_00124] Definition of API function ComM\_LimitECUToNoComMode**

*Parameters (in)* Status FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

ECUC\_ComM\_00563)

COMMUNICATION to a higher Communication Mode. (See also ComM\_LimitChannelToNo

*Return value* Std\_ReturnType E\_OK: Successfully changed inhibition status for the ECU

*Description* Changes the inhibition status for the ECU (=all channels) for changing from COMM\_NO\_

ComMode, same functionality but for a specific channels)

<span id="page-109-2"></span>**[SWS\_ComM\_00801]** dConfiguration of ComM\_LimitECUToNoComMode: Configurable with [ComMModeLimitationEnabled](#page-153-4) (see [\[ECUC\\_ComM\\_00560\]](#page-153-5)) and [ComMResetAfterForcingNoComm](#page-154-3) (see [\[ECUC\\_ComM\\_00558\]](#page-154-4)).c*[\(SRS\\_-](#page-22-8)*

110 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* Changes the inhibition status for the channel for changing from COMM\_NO\_

Mode, same functionality but for all channels)

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09157\)](#page-23-12)*

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09157\)](#page-23-12)*

*[ModeMgm\\_09071\)](#page-22-8)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-109-0"></span>**8.3.17 ComM\_LimitECUToNoComMode**

*Service Name* ComM\_LimitECUToNoComMode

)

*Syntax* Std\_ReturnType ComM\_LimitECUToNoComMode ( boolean Status

*[ModeMgm\\_09071\)](#page-22-8)*

d

ECUC\_ComM\_00563)

COMMUNICATION to a higher Communication Mode. (See also ComM\_LimitECUToNoCom

<span id="page-110-0"></span>**8.3.18 ComM\_ReadInhibitCounter**

*Service Name* ComM\_ReadInhibitCounter

*Service ID [hex]* 0x0d

*Parameters (in)* None *Parameters (inout)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09156\)](#page-23-9)*

*Service ID [hex]* 0x0e

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

c*[\(SRS\\_ModeMgm\\_09156\)](#page-23-9)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-110-1"></span>**8.3.19 ComM\_ResetInhibitCounter**

*Service Name* ComM\_ResetInhibitCounter

<span id="page-110-6"></span>void )

*Syntax* Std\_ReturnType ComM\_ResetInhibitCounter (

*Return value* Std\_ReturnType E\_OK: Successfully reset of Inhibit

*[09156\)](#page-23-9)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-110-5"></span>)

*Syntax* Std\_ReturnType ComM\_ReadInhibitCounter ( uint16\* CounterValue

<span id="page-110-3"></span>**[SWS\_ComM\_00224] Definition of API function ComM\_ReadInhibitCounter** d

*Parameters (out)* CounterValue Amount of rejected COMM\_FULL\_COMMUNICATION user requests.

*Description* This function returns the amount of rejected COMM\_FULL\_COMMUNICATION user requests.

<span id="page-110-4"></span>**[SWS\_ComM\_00802]** dConfiguration of ComM\_ReadInhibitCounter: Configurable with [ComMModeLimitationEnabled](#page-153-4) (see [\[ECUC\\_ComM\\_00560\]](#page-153-5)). Function will only be available if [ComMModeLimitationEnabled](#page-153-4) (see [\[ECUC\\_ComM\\_00560\]](#page-153-5)) is enabled and [ComMGlobalNvMBlockDescriptor](#page-156-2) is configured.c*[\(SRS\\_ModeMgm\\_-](#page-23-9)*

<span id="page-110-2"></span>**[SWS\_ComM\_00108] Definition of API function ComM\_ResetInhibitCounter** d

E\_NOT\_OK: Return of Inhibition Counter failed

COMM\_FULL\_COMMUNICATION Counter

Counter failed

111 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* This function resets the Inhibited COMM\_FULL\_COMMUNICATION request Counter.

E\_NOT\_OK: Reset of Inhibit COMM\_FULL\_COMMUNICATION

*Return value* Std\_ReturnType E\_OK: Successfully returned Inhibition Counter

E\_NOT\_OK: Change of the ECU Group Classification Status failed

<span id="page-111-3"></span>**[SWS\_ComM\_00803]** dConfiguration of ComM\_ResetInhibitCounter: Configurable with [ComMModeLimitationEnabled](#page-153-4) (see [\[ECUC\\_ComM\\_00560\]](#page-153-5)). Function will only be available if [ComMModeLimitationEnabled](#page-153-4) (see [\[ECUC\\_ComM\\_00560\]](#page-153-5)) is enabled and [ComMGlobalNvMBlockDescriptor](#page-156-2) is configured.c*[\(SRS\\_ModeMgm\\_-](#page-23-7)*

**[SWS\_ComM\_00552] Definition of API function ComM\_SetECUGroupClassifica-**

*Return value* Std\_ReturnType E\_OK: Successfully change the ECU Group Classification Status

*[09155\)](#page-23-7)*

**tion** d

c*()*

<span id="page-111-0"></span>**8.3.20 ComM\_SetECUGroupClassification**

*Service Name* ComM\_SetECUGroupClassification

)

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

<span id="page-111-1"></span>**8.3.21 ComM\_GetVersionInfo**

*Service ID [hex]* 0x10

*Return value* None

c*[\(SRS\\_BSW\\_00407\)](#page-22-15)*

*Available via* ComM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* ComM\_GetVersionInfo

*Syntax* void ComM\_GetVersionInfo (

*Parameters (out)* Versioninfo See Std\_VersionInfoType

*Description* This function returns the version information of this module

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_SetECUGroupClassification (

*Parameters (in)* Status See ComM\_InhibitionStatusType

*Description* Changes the ECU Group Classification status (see chapter 10.2.2)

<span id="page-111-2"></span>**[SWS\_ComM\_00370] Definition of API function ComM\_GetVersionInfo** d

Std\_VersionInfoType\* Versioninfo

112 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-111-4"></span>[ComM\\_InhibitionStatusType](#page-134-4) Status

**[SWS\_ComM\_00620]** dAll the provided indication functions shall be implemented pre-

Note: All functions in this chapter requires that the ComM module is initialized correctly.

<span id="page-112-5"></span>**[SWS\_ComM\_00383] Definition of callback function ComM\_Nm\_NetworkStartIn-**

*Description* Indication that a NM-message has been received in the Bus Sleep Mode, what indicates that some nodes in the network have already entered the Network Mode.

<span id="page-112-4"></span>**[SWS\_ComM\_00390] Definition of callback function ComM\_Nm\_NetworkMode** d

5

113 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

NetworkHandleType Channel

<span id="page-112-0"></span>**8.4 Callback notifications**

<span id="page-112-1"></span>**8.4.1 AUTOSAR Network Management Interface**

<span id="page-112-2"></span>**8.4.1.1 ComM\_Nm\_NetworkStartIndication**

*Service Name* ComM\_Nm\_NetworkStartIndication

)

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

<span id="page-112-3"></span>**8.4.1.2 ComM\_Nm\_NetworkMode**

*Service Name* ComM\_Nm\_NetworkMode

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void ComM\_Nm\_NetworkMode (

*Parameters (in)* Channel Channel

)

*Syntax* void ComM\_Nm\_NetworkStartIndication (

*Parameters (in)* Channel See NetworkHandleType

NetworkHandleType Channel

compile time.c*()*

**dication** d

c*()*

4

<span id="page-113-3"></span>**[SWS\_ComM\_00391] Definition of callback function ComM\_Nm\_PrepareBus**

*Description* Notification that the network management has entered Prepare Bus-Sleep Mode. Reentrancy:

<span id="page-113-2"></span>**[SWS\_ComM\_00392] Definition of callback function ComM\_Nm\_BusSleepMode**

5

114 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Reentrant (but not for the same NM-Channel)

NetworkHandleType Channel

*Description* Notification that the network management has entered Network Mode.

NetworkHandleType Channel

*Available via* ComM\_Nm.h

<span id="page-113-0"></span>**8.4.1.3 ComM\_Nm\_PrepareBusSleepMode**

*Service Name* ComM\_Nm\_PrepareBusSleepMode

*Parameters (in)* Channel Channel

)

*Syntax* void ComM\_Nm\_PrepareBusSleepMode (

c*()*

c*()*

d

**SleepMode** d

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

<span id="page-113-1"></span>**8.4.1.4 ComM\_Nm\_BusSleepMode**

*Service Name* ComM\_Nm\_BusSleepMode

)

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void ComM\_Nm\_BusSleepMode (

*Parameters (in)* Channel Channel

4 *Description* Notification that the network management has entered Bus-Sleep Mode. This callback function

<span id="page-114-3"></span>**[SWS\_ComM\_00792] Definition of callback function ComM\_Nm\_RestartIndica-**

*Description* If NmIf has started to shut down the coordinated busses, AND not all coordinated busses have

<span id="page-114-2"></span>**[SWS\_ComM\_91024] Definition of API function ComM\_Nm\_RepeatMessageLeft**

5

115 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

indicated bus sleep state, AND on at least on one of the coordinated busses NM is restarted, THEN the NM Interface shall call the callback function ComM\_Nm\_RestartIndication with the

nmNetworkHandle of the channels which have already indicated bus sleep state.

*Available via* ComM\_Nm.h

<span id="page-114-0"></span>**8.4.1.5 ComM\_Nm\_RestartIndication**

*Service Name* ComM\_Nm\_RestartIndication

)

*Parameters (in)* Channel Channel

<span id="page-114-1"></span>**8.4.1.6 ComM\_Nm\_RepeatMessageLeftIndication**

*Service Name* ComM\_Nm\_RepeatMessageLeftIndication

)

*Service ID [hex]* 0x66

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void ComM\_Nm\_RepeatMessageLeftIndication (

*Parameters (in)* Channel See NetworkHandleType

NetworkHandleType Channel

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

*Syntax* void ComM\_Nm\_RestartIndication (

NetworkHandleType Channel

c*()*

**tion** d

c*()*

**Indication** d

should perform a transition of the hardware and transceiver to bus-sleep mode.

4

<span id="page-115-2"></span>**[SWS\_ComM\_91026] Definition of API function ComM\_Nm\_PncLearningBitIndi-**

*Description* Service to indicate that an NM message with set PNC Learning Bit has been received.

<span id="page-115-3"></span>**[SWS\_ComM\_91030] Definition of callback function ComM\_Nm\_ForwardSyn-**

5

116 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

PncBitVectorPtr Pointer to PNC Bit vector with all PNC bits set to "1" which are

indicated for a synchronized PNC shutdown

indicate by the optional Dynamic PNC-to-channel-mapping feature to indicate that learning

*Description* Notification that the state of all <Bus>Nm has left RepeatMessage. This interface is used to

*Return value* None

c*[\(SRS\\_ModeMgm\\_09265\)](#page-24-7)*

*Service ID [hex]* 0x69

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

c*[\(SRS\\_ModeMgm\\_09261\)](#page-24-8)*

**chronizedPncShutdown** d

*Service ID [hex]* 0x6b

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

**cation** d

*Available via* ComM\_Nm.h

phase ends.

<span id="page-115-0"></span>**8.4.1.7 ComM\_Nm\_PncLearningBitIndication**

*Service Name* ComM\_Nm\_PncLearningBitIndication

)

*Syntax* void ComM\_Nm\_PncLearningBitIndication (

*Parameters (in)* Channel See NetworkHandleType

<span id="page-115-1"></span>**8.4.1.8 ComM\_Nm\_ForwardSynchronizedPncShutdown**

*Syntax* void ComM\_Nm\_ForwardSynchronizedPncShutdown ( NetworkHandleType Channel, const uint8\* PncBitVectorPtr

*Service Name* ComM\_Nm\_ForwardSynchronizedPncShutdown

)

*Parameters (in)* Channel Channel

NetworkHandleType Channel

4

*Description* If an ECU in role of an intermediate PNC coordinator receives a PN shutdown message via a

<span id="page-116-2"></span>**[SWS\_ComM\_91028] Definition of callback function ComM\_Nm\_UpdateEIRA** d

const uint8\* PncBitVectorPtr

*Parameters (in)* PncBitVectorPtr Pointer to the PNC bit vector which contain the current

*Description* Function to indicate the current aggregated external / internal PNC request called by Nm.

<span id="page-116-3"></span>**[SWS\_ComM\_91029] Definition of callback function ComM\_Nm\_UpdateERA** d

5

117 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

NetworkHandleType Channel, const uint8\* PncBitVectorPtr

<Bus>Nm, then ComM is immediately indicated via ComM\_Nm\_ForwardSynchronizedPnc Shutdown to forward the request for a synchronized PNC shutdown of the affected PNCs given by PncBitVectorPtr. Therefore, ComM will immediately release the affected PNC state machines and forward the PNC bit vector to the affected ComM Channels and the corresponding NM channels, respectively. Note: This supports a nearly synchronized PNC shutdown across the PN topology from the top-level PNC coordinator down to the subordinated

aggregated internal and external PNC requests (EIRA)

*Parameters (out)* None *Return value* None

*Available via* ComM\_Nm.h

<span id="page-116-0"></span>**8.4.1.9 ComM\_Nm\_UpdateEIRA**

*Service Name* ComM\_Nm\_UpdateEIRA

*Syntax* void ComM\_Nm\_UpdateEIRA (

c*[\(SRS\\_ModeMgm\\_09248,](#page-23-2) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

)

c*[\(SRS\\_ModeMgm\\_09269\)](#page-24-5)*

*Service ID [hex]* 0x6c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

<span id="page-116-1"></span>**8.4.1.10 ComM\_Nm\_UpdateERA**

*Service Name* ComM\_Nm\_UpdateERA *Syntax* void ComM\_Nm\_UpdateERA (

*Service ID [hex]* 0x6d

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

PNC node.

4

<span id="page-117-3"></span>**[SWS\_ComM\_00873] Definition of callback function ComM\_DCM\_ActiveDiag-**

<span id="page-117-4"></span>**[SWS\_ComM\_00874] Definition of callback function ComM\_DCM\_InactiveDiag-**

5

118 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* Function to indicate the current external PNC request per channel called by Nm.

<span id="page-117-0"></span>**8.4.2 AUTOSAR Diagnostic Communication Manager Interface**

<span id="page-117-5"></span>NetworkHandleType Channel

*Parameters (in)* Channel Channel needed for Diagnostic communication

PncBitVectorPtr PNC bit vector which contain the current external PNC requests (ERA) received on the given channel

*Parameters (in)* Channel Channel

c*[\(SRS\\_ModeMgm\\_09248,](#page-23-2) [SRS\\_ModeMgm\\_09250\)](#page-24-1)*

<span id="page-117-1"></span>**8.4.2.1 ComM\_DCM\_ActiveDiagnostic**

*Service Name* ComM\_DCM\_ActiveDiagnostic

)

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_Dcm.h

*Syntax* void ComM\_DCM\_ActiveDiagnostic (

*Description* Indication of active diagnostic by the DCM.

<span id="page-117-2"></span>**8.4.2.2 ComM\_DCM\_InactiveDiagnostic**

*Service Name* ComM\_DCM\_InactiveDiagnostic

)

*Service ID [hex]* 0x20

*Syntax* void ComM\_DCM\_InactiveDiagnostic (

NetworkHandleType Channel

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**nostic** d

c*()*

**nostic** d

*Available via* ComM\_Nm.h

4

<span id="page-118-4"></span>**[SWS\_ComM\_00275] Definition of callback function ComM\_EcuM\_WakeUpIndi-**

<span id="page-118-3"></span>**[SWS\_ComM\_91001] Definition of callback function ComM\_EcuM\_PNCWakeUp**

5

119 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Parameters (in)* Channel Channel no longer needed for Diagnostic communication

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_Dcm.h

*Description* Indication of inactive diagnostic by the DCM.

<span id="page-118-0"></span>**8.4.3 AUTOSAR ECU State Manager Interface**

<span id="page-118-1"></span>**8.4.3.1 ComM\_EcuM\_WakeUpIndication**

*Service Name* ComM\_EcuM\_WakeUpIndication

)

*Parameters (in)* Channel Channel

<span id="page-118-2"></span>**8.4.3.2 ComM\_EcuM\_PNCWakeUpIndication**

*Service Name* ComM\_EcuM\_PNCWakeUpIndication

)

*Service ID [hex]* 0x37

*Syntax* void ComM\_EcuM\_PNCWakeUpIndication (

PNCHandleType PNCid

*Description* Notification of a wake up on the corresponding channel.

*Service ID [hex]* 0x2a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_EcuM.h

*Syntax* void ComM\_EcuM\_WakeUpIndication (

NetworkHandleType Channel

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

**cation** d

c*()*

**Indication** d

4

<span id="page-119-0"></span>**8.4.4 AUTOSAR ECU State Manager and Basic Software Mode Manager Inter-**

<span id="page-119-3"></span>**[SWS\_ComM\_00871] Definition of callback function ComM\_CommunicationAl-**

allowed

*Description* EcuM or BswM shall indicate to ComM when communication is allowed. If EcuM/Flex is used:

120 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Allowed TRUE: Communication is allowed FALSE: Communication is not

*Parameters (in)* PNCid Identifier of the partial network cluster

*Description* Notification of a wake up on the corresponding partial network cluster.

<span id="page-119-2"></span>NetworkHandleType Channel,

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_EcuM.h

<span id="page-119-1"></span>**8.4.4.1 ComM\_CommunicationAllowed**

*Service Name* ComM\_CommunicationAllowed

)

*Parameters (in)* Channel Channel

BswM

*Syntax* void ComM\_CommunicationAllowed (

boolean Allowed

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**face**

*Service ID [hex]* 0x35

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* ComM\_BswM.h

c*()*

**lowed** d

c*()*

<span id="page-120-0"></span>**8.4.5 Bus State Manager Interface**

**tion** d

c*()*

**Mode** d

<span id="page-120-1"></span>**8.4.5.1 ComM\_BusSM\_ModeIndication**

*Service Name* ComM\_BusSM\_ModeIndication

)

<span id="page-120-2"></span>**8.4.5.2 ComM\_BusSM\_BusSleepMode**

*Service Name* ComM\_BusSM\_BusSleepMode

)

*Syntax* void ComM\_BusSM\_BusSleepMode (

PASSIVE.

NetworkHandleType Channel

*Parameters (in)* Channel Identification of the channel

*Service ID [hex]* 0x33

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComM.h

*Service ID [hex]* 0x34

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void ComM\_BusSM\_ModeIndication (

*Parameters (in)* Channel See NetworkHandleType

NetworkHandleType Channel, [ComM\\_ModeType](#page-135-6) ComMode

ComMode See ComM\_ModeType

*Description* Indication of the actual bus mode by the corresponding Bus State Manager. ComM shall

<span id="page-120-3"></span>**[SWS\_ComM\_91000] Definition of callback function ComM\_BusSM\_BusSleep**

*Description* Notification of the corresponding Bus State Manager that the actual bus mode is Bus-Sleep.

SLAVE\_PASSIVE and EthTrcvActAsSlavePassiveEnabled set to TRUE)

121 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Only applicable for ComM channels with ComMNmVariant set to SLAVE\_ACTIVE or SLAVE\_

E.g. LIN slaves (ComMNMVariant = SLAVE\_ACTIVE) or Ethernet channels with OA TC10 compliant Ethernet hardware which act as passive communication slave (ComMNMVariant =

propagate the indicated state to the users with means of the RTE and BswM.

**[SWS\_ComM\_00675] Definition of callback function ComM\_BusSM\_ModeIndica-**

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-121-4"></span>**[SWS\_ComM\_00429] Definition of scheduled function ComM\_MainFunc-**

*Description* This function shall perform the processing of the AUTOSAR ComM activities that are not

**[SWS\_ComM\_00818]** dChannel.ShortName shall be used to configure

Note: ComMChannel.ShortName is the short name of the ComMChannel container

In this chapter all interfaces required from other modules are shown. An overview of

This section defines all interfaces, which are required to fulfill the core functionality of

122 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

that will be managed by the ComM\_MainFunction\_<ComMChannel.ShortName>

ComM\_MainFunction\_<ComMChannel.ShortName> (see section 10.2.2) .c*()*

directly initiated by the calls e.g. from the RTE. There shall be one dedicated Main Function for

c*()*

<span id="page-121-0"></span>**8.5 Scheduled functions**

<span id="page-121-1"></span>**8.5.1 ComM\_MainFunction**

*Service ID [hex]* 0x60

c*[\(SRS\\_BSW\\_00373\)](#page-21-15)*

function

the module.

*Available via* SchM\_ComM.h

<span id="page-121-2"></span>**8.6 Expected interfaces**

<span id="page-121-3"></span>**8.6.1 Mandatory interfaces**

the required interfaces is shown in Figure [5.1.](#page-18-3)

**tion\_<ComMChannel.ShortName>** d

*Service Name* ComM\_MainFunction\_<ComMChannel.ShortName>

each channel of ComM.

void )

*Syntax* void ComM\_MainFunction\_<ComMChannel.ShortName> (

Precondition: ComM shall be initialized

from the <Bus> State Manager.

communication mode of a ComM channel.

mode change to COMM\_SILENT\_

mode change to COMM\_FULL\_COMMUNICATION.

mode change to COMM\_NO\_COMMUNICATION.

bus specific function in case NmBusType is not set to NM\_BUSNM\_LOCALNM (e.g. CanNm\_Network Release function is called if channel is configured as

(e.g. CanNm\_NetworkRequest function is called if channel is configured as CAN) function in case Nm BusType is not set to NM\_BUSNM\_LOCALNM.

function in case NmBusType is not set to NM\_ BUSNM\_LOCALNM (e.g. CanNm\_PassiveStartUp function is called for NM\_BUSNM\_CANNM).

<Bus> State Manager.

COMMUNICATION.

CAN).

information.

corresponding RAM block.

corresponding NV block.

corresponding permanent RAM block.

**[SWS\_ComM\_00828] Definition of mandatory interfaces in module ComM** d

<Bus>SM\_GetCurrentComMode <Bus>SM.h Function to query the actual communication mode

<Bus>SM\_RequestComMode <Bus>SM.h Function to request a communication mode from the

BswM\_ComM\_CurrentMode BswM\_ComM.h Function called by ComM to indicate the current

Dcm\_ComM\_FullComModeEntered Dcm\_ComM.h This call informs the Dcm module about a ComM

Dcm\_ComM\_NoComModeEntered Dcm\_ComM.h This call informs the Dcm module about a ComM

Dcm\_ComM\_SilentComModeEntered Dcm\_ComM.h This call informs the Dcm module about a ComM

Nm\_NetworkRelease Nm.h This function calls the <Bus>Nm\_NetworkRelease

Nm\_NetworkRequest Nm.h This function calls the <Bus>Nm\_NetworkRequest

Nm\_PassiveStartUp Nm.h This function calls the <Bus>Nm\_PassiveStartUp

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

<span id="page-122-1"></span>**[SWS\_ComM\_00103]** dThe ComM module shall use the corresponding standardized services of the NVRAM Manager module (see SWS\_ComM\_00828) for storing and reading non-volatile configuration data ComMNoWakeup (see ECUC\_Com M\_00569), ComMEcuGroupClassification (see ECUC\_ComM\_00563), inhibition status (see SWS\_ComM\_00157), the Inhibit counter (see SWS\_ComM\_00140), the PNC-to-channel Mapping (see [SWS\_ComM\_01040]) and the PNC membership (see

Comment: See SWS\_ComM\_00864 and SWS\_ComM\_00865 when configuration data

123 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

For details refer to the AUTOSAR NVRAM Manager module Specification [\[22\]](#page-16-5).

NvM\_RestorePRAMBlockDefaults NvM.h Service to restore the default data to its

<span id="page-122-0"></span>**8.6.1.1 AUTOSAR NVRAM Manager module**

[SWS\_ComM\_01049]).c*()*

shall be read and stored

c*()*

*API Function Header File Description*

<span id="page-123-0"></span>**8.6.1.2 AUTOSAR Bus State Manager**

accordingly.c*[\(SRS\\_ModeMgm\\_09155\)](#page-23-7)*

*[ModeMgm\\_09207\)](#page-23-13)*

cation [\[23\]](#page-16-6), [\[24\]](#page-16-7), [\[25\]](#page-16-8), [\[26\]](#page-16-9).

troller numbers are used.

ComM\_00828).

the DCM module.c*()*

Module states.

if necessary.c*()*

mode.c*()*

<span id="page-123-3"></span>**[SWS\_ComM\_00962]** dThe prefix for the StateManager APIs ("<Bus>SM") shall be CanSM, LinSM, FrSM, EthSM if the Parameter ComMBusType is COMM\_BUS\_TYPE\_ CAN, COMM\_BUS\_TYPE\_LIN, COMM\_BUS\_TYPE\_FR or COMM\_BUS\_TYPE\_ETH

<span id="page-123-4"></span>**[SWS\_ComM\_00957]** dIf ComMBusType = "COMM\_BUS\_TYPE\_CDD" the API prefix ("<Bus>SM") shall be configured in the Parameter "ComMCDDBusPrefix".c*[\(SRS\\_-](#page-23-13)*

**[SWS\_ComM\_00963]** dThe Communication Manager module shall use <Bus>SM\_Get CurrentComMode() from the State Manager to query the current communication mode

**[SWS\_ComM\_00958]** dThe Communication Manager module shall use <BusSm>\_ RequestComMode() from the State Manager to request a dedicated communication

When it is necessary to request a dedicated communication mode depends on the

For details of the functionality of the Bus State Manager modules refer to their Specifi-

Comment: Those APIs can be called re-entrant, as long as different channel & con-

**[SWS\_ComM\_00261]** dThe ComM module shall use the corresponding functions to synchronize the bus start-up and shutdown of the Network Management (see SWS\_

**[SWS\_ComM\_00266]** dThe ComM module shall use the corresponding functions provided by DCM (see SWS\_ComM\_00828) to control the communication capabilities of

Comment: DCM provides no functions to start/stop transmission and reception. DCM ensures to control communication according the indicated Communication Manager

124 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

current status of each instance of the channel state machine (see above).

<span id="page-123-1"></span>**8.6.1.3 AUTOSAR Network Management Interface**

For details refer to the AUTOSAR NM Interface Specification [\[27\]](#page-16-10).c*()*

<span id="page-123-2"></span>**8.6.1.4 AUTOSAR Diagnostic Communication Manager Module**

For details refer to the AUTOSAR DCM Specification [\[28\]](#page-16-11).

<span id="page-124-0"></span>**8.6.1.5 AUTOSAR RTE interface provided by RTE to ComM for the SW-C**

the Communication Manager Module.c*[\(SRS\\_ModeMgm\\_09085\)](#page-22-4)*

to the user.c*[\(SRS\\_ModeMgm\\_09085\)](#page-22-4)*

to address specific users directly.

mode port will be created.

*[09090\)](#page-22-6)*

*[09085\)](#page-22-4)*

details).

port UM001 \*/

LIST array.

<span id="page-124-1"></span>**[SWS\_ComM\_00091]** dThe ComM module shall use the corresponding function provided by RTE to indicate modes to the users. There shall be one indication per user. Fan-out in case of a mode indication related to more than one user shall be done by

<span id="page-124-2"></span>**[SWS\_ComM\_00663]** dIf more than one channel is linked to one user request and the modes of the channels are different, the ComM module shall indicate the lowest mode

<span id="page-124-4"></span>**[SWS\_ComM\_00662]** dThe sequence of users shall start with user 0 up to user N and the name of the mode ports shall be UM000, UM001, ... UM<N>.c*[\(SRS\\_ModeMgm\\_-](#page-22-6)*

Rationale for SWS\_ComM\_00662: It shall be possible to use the port based API also

<span id="page-124-3"></span>**[SWS\_ComM\_00778]** dThe ComM module shall explicitly indicate changes in modes to each individual user, to which a SW-C is connected. The ComM module shall do this by calling the right API on the RTE through the ports "UMnnn".c*[\(SRS\\_ModeMgm\\_-](#page-22-4)*

Comment: There is one such port per configured user to which a SW-C is connected. For users not used by SW-Cs (e.g. the users created due to ECUC\_ComM\_00840) no

Implementation Hint: An implementation of the ComM module could use any of the normal RTE-mechanisms to signal changes in the mode to the users. Given the specific configurability of the Communication Manager Module, using the RTE "Indirect API" seems most appropriate. This works as follows (consult the RTE specification for

An implementation of the Communication Manager Module can use the "Rte\_Ports"

/\* Return an array of all ports that provide the interface ComM\_CurrentMode. Because of the specific naming conventions chosen, the element n in this array of ports will reference to the port UM<nnn>. For example userModePorts[1] will be a handle on

The number of such userModePorts can be obtained through the call Rte\_NPorts\_ ComM\_CurrentMode\_P(). This value corresponds to the size of the COMM\_USER\_

To signal that a user n is in a new mode, the Communication Manager Module should:

125 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

API to obtain an array of the "UMnnn" ports at run-time:

userModePorts = Rte\_Ports\_ComM\_CurrentMode\_P();

userModePorts[n].Switch\_currentMode(newMode)

Comment: Within the array of ports, the ports are named alphabetically.

For details refer to the AUTOSAR RTE specification [\[15\]](#page-15-6) and AUTOSAR Services Mode

**[SWS\_ComM\_00861]** dThe ComM module shall use the corresponding function provided by BswM to report the states of Communication Manager Module channels (see

This section defines all interfaces, which are required to fulfill an optional functionality

BswM\_ComM\_CurrentPNCMode BswM\_ComM.h Function is called by ComM to indicate the current

BswM\_ComM\_InitiateReset BswM\_ComM.h Function is called by ComM to signal a shutdown.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Nm\_PnLearningRequest Nm.h Set Repeat Message Request Bit and Partial

Nm\_UpdateIRA Nm.h Indication by ComM of internal PNC requests. This

126 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

mode of the PNC.

Nm.h This function store the request for a synchronized

PNC shutdown requests.

been configured then this callout shall be called.

This is needed for the optional Dynamic PNC-to-channel-mapping feature.

Network Learning Bit for NM messages transmitted next on the bus. For that purpose <Bus>Nm\_Pn LearningRequest shall be called (e.g. CanNm\_Pn LearningRequest function if channel is configured as CAN). This will force all nodes to enter the PNC Learning Phase and re-enter Repeat Message Stat.

PNC shutdown of a particular PNC given by PncId per given NM-Channel. The handling of the synchronized PNC shutdown process is mainly done in the context of the Nm\_Mainfunction.

The function call is only valid if NmStandardBusType

is not set to NM\_BUSNM\_LOCALNM as a <Bus>Nm like CanNm is needed to transmit the

is used to aggregate the internal PNC requests.

<span id="page-125-3"></span>**[SWS\_ComM\_00829] Definition of optional interfaces in module ComM** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

For details refer to AUTOSAR Basic Software Mode Manager module [\[29\]](#page-16-12).

Management specification [\[19\]](#page-16-2).

SWS\_ComM\_00828).c*()*

<span id="page-125-1"></span>**8.6.2 Optional interfaces**

Nm\_RequestSynchronizedPnc

<span id="page-125-2"></span>**8.6.3 Configurable interfaces**

Shutdown

c*()*

None.

of the module.

<span id="page-125-0"></span>**8.6.1.6 Basic Software Mode Manager (BswM)**

<span id="page-126-0"></span>**8.7 Service Interfaces**

*IsService* true

<span id="page-126-3"></span>**8.7.2 Client-Server-Interfaces**

<span id="page-126-4"></span>**8.7.2.1 ComM\_ChannelLimitation**

*Name* ComM\_ChannelLimitation

*Operation* GetInhibitionStatus

*Mapped to API* [ComM\\_GetInhibitionStatus](#page-98-3)

*Comment* returns the inhibition status of a channel

Status

*Direction* OUT *Comment* –

*Variation* –

*IsService* true

*Variation* –

*Parameters*

*Data Elements*

c*()*

**tion** d

<span id="page-126-1"></span>**8.7.1 Sender-Receiver-Interfaces**

**ChannelRequest\_{channel\_name}** d

<span id="page-126-2"></span>**8.7.1.1 ComM\_CurrentChannelRequest**

*Name* ComM\_CurrentChannelRequest\_{channel\_name}

fullComRequestors

== true

**[SWS\_ComM\_00904] Definition of SenderReceiverInterface ComM\_Current**

*Comment* Array of ComMUserIdentifier, that currently hold FULL\_COM requests for this channel. The

*Variation* {ecuc(ComM/ComMConfigSet/ComMChannel/ComMFullCommRequestNotificationEnabled)}

*Type* [ComM\\_UserHandleArrayType\\_{channel\\_name}](#page-136-2)

**[SWS\_ComM\_00743] Definition of ClientServerInterface ComM\_ChannelLimita-**

<span id="page-126-7"></span>Communication Manager Module to inhibit communication mode for a given channel.

*Comment* A SW-C playing the role of a "Mode Manager" can use this interface to configure the

<span id="page-126-6"></span><span id="page-126-5"></span>1 E\_NOT\_OK Operation failed

5

127 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true *Possible Errors* 0 E\_OK Operation successful

*Type* [ComM\\_InhibitionStatusType](#page-134-4)

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/Com MChannel.SHORT-NAME)}

<span id="page-126-8"></span>size of the attribute fullComRequestors.handleArray is NUM\_COMM\_USER\_PER\_CHANNEL

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

4

(See also ComM\_LimitECUToNoComMode, same functionality but for all channels)

*Comment* FALSE: Limit channel to COMM\_NO\_COMMUNICATION disabled

<span id="page-127-3"></span>Communication Manager Module to take precautions against awakening other ECU's by

**[SWS\_ComM\_00742] Definition of ClientServerInterface ComM\_ChannelWakeup**

*Comment* A SW-C playing the role of a "Mode Manager" can use this interface to configure the

<span id="page-127-2"></span><span id="page-127-1"></span>1 E\_NOT\_OK Operation failed

128 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

starting the communication.

*Variation* {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true *Possible Errors* 0 E\_OK Operation successful

*Type* [ComM\\_InhibitionStatusType](#page-134-4)

TRUE: Limit channel to COMM\_NO\_COMMUNICATION enabled

*Comment* Changes the inhibition status for the channel for changing from COMM\_NO\_ COMMUNICATION to a higher Communication Mode.

*Possible Errors* [E\\_OK](#page-126-5)

*Variation* –

*Possible Errors* [E\\_OK](#page-126-5)

*IsService* true

*Variation* –

*Possible Errors* [E\\_OK](#page-127-1)

*Parameters*

<span id="page-127-0"></span>**8.7.2.2 ComM\_ChannelWakeup**

*Name* ComM\_ChannelWakeup

*Operation* GetInhibitionStatus

*Mapped to API* [ComM\\_GetInhibitionStatus](#page-98-3)

*Comment* returns the inhibition status of a channel

Status

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-127-2)

*Parameters*

c*()*

d

[E\\_NOT\\_OK](#page-126-6)

*Mapped to API* [ComM\\_LimitChannelToNoComMode](#page-108-5)

Status

*Type* boolean *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-126-6)

*Operation* LimitChannelToNoComMode

*Operation* PreventWakeUp

*Variation* –

*Possible Errors* [E\\_OK](#page-127-1)

*IsService* true

*Variation* –

*Possible Errors* [E\\_OK](#page-128-1)

*Operation* ReadInhibitCounter

*Mapped to API* [ComM\\_ReadInhibitCounter](#page-110-5)

*Parameters*

*Parameters*

c*()*

**tation** d

*Mapped to API* [ComM\\_PreventWakeUp](#page-108-6)

<span id="page-128-0"></span>**8.7.2.3 ComM\_ECUModeLimitation**

*Name* ComM\_ECUModeLimitation

*Operation* LimitECUToNoComMode

*Mapped to API* [ComM\\_LimitECUToNoComMode](#page-109-4)

Status

*Type* boolean *Direction* IN

*Comment* returns the value of the 'inhibited full communication request counter'

*Variation* {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

5

129 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Variation* –

[E\\_NOT\\_OK](#page-128-2)

Status

*Type* boolean *Direction* IN *Comment* –

<span id="page-128-3"></span>behavior of the entire ECU.

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true *Possible Errors* 0 E\_OK Operation successful

*Variation* –

[E\\_NOT\\_OK](#page-127-2)

*Comment* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding channel.

**[SWS\_ComM\_00741] Definition of ClientServerInterface ComM\_ECUModeLimi-**

*Comment* A SW-C which plays the role of a "Mode Manager" can use this interface to change the

<span id="page-128-2"></span><span id="page-128-1"></span>1 E\_NOT\_OK Operation failed

*Comment* Changes the inhibition status for the ECU (=all channels) for changing from COMM\_NO\_ COMMUNICATION to a higher Communication Mode.

(See also ComM\_LimitChannelToNoComMode, same functionality but for a specific channels)

TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

*Comment* FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

4

CounterValue

*Parameters*

*Possible Errors* [E\\_OK](#page-128-1)

*Possible Errors* [E\\_OK](#page-128-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-128-1)

<span id="page-129-0"></span>**8.7.2.4 ComM\_UserRequest**

*IsService* true *Variation* –

*Possible Errors*

*Name* ComM\_UserRequest

*Parameters*

c*()*

*Operation* ResetInhibitCounter

*Mapped to API* [ComM\\_ResetInhibitCounter](#page-110-6)

*Operation* SetECUGroupClassification

*Type* uint16 *Direction* OUT *Comment* –

*Comment* reset the "inhibited full communication request counter"

*Variation* {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

*Type* [ComM\\_InhibitionStatusType](#page-134-4)

**[SWS\_ComM\_01000] Definition of ClientServerInterface ComM\_UserRequest** d

*Comment* A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU

<span id="page-129-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-129-3"></span><span id="page-129-2"></span>5

130 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

3 E\_MULTIPLE\_PNC\_ ASSIGNED

<span id="page-129-5"></span>towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface, the SW-C could either set the desired state of all communication channels (if the user is mapped to one or more channels) or of all PNCs (if the user is mapped to one or more PNCs) that are relevant for that component to "No Communication" or "Full Communication".

2 E\_MODE\_LIMITATION ComMMode cannot be granted because of Com

<span id="page-129-4"></span>MMode inhibition

Operation is not possible since multiple PNCs are

assigned to the affected ComMUser

*Variation* –

[E\\_NOT\\_OK](#page-128-2)

[E\\_NOT\\_OK](#page-128-2)

*Comment* changes the ECU group classification status

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-128-2)

*Mapped to API* [ComM\\_SetECUGroupClassification](#page-111-4)

Status

4

*Comment* Returns the current Communication Manager Module mode for the SW-C-Return the current

*Comment* Return the current Communication Manager Modul PNC mode to the SW-C. Please note: the

than the operation shall return E\_NO\_PNC\_ASSIGNED.

*Operation* GetCurrentComMode

*Variation* –

*Possible Errors* [E\\_OK](#page-129-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-129-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-129-1)

*Operation* GetMaxComMode

*Mapped to API* [ComM\\_GetMaxComMode](#page-99-2)

*Parameters*

*Parameters*

*Parameters*

Mode) *Mapped to API* [ComM\\_GetCurrentComMode](#page-101-6)

ComMode

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-129-2)

*Operation* GetCurrentPNCComMode

*Mapped to API* [ComM\\_GetCurrentPNCComMode](#page-101-7)

ComMode

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-129-2)

ComMode

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-129-2)

*Type* [ComM\\_ModeType](#page-135-6)

*Type* [ComM\\_ModeType](#page-135-6)

[E\\_MULTIPLE\\_PNC\\_ASSIGNED](#page-129-3) [E\\_NO\\_PNC\\_ASSIGNED](#page-130-0)

*Type* [ComM\\_ModeType](#page-135-6)

*Comment* Returns the current Communication Manager Module mode for the SW-C

131 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

4 E\_NO\_PNC\_ASSIGNED Operation is not possible since no PNC is assigned

Communication Manager Modul channel mode to the SW-C. Please note: the channel mode is returned. Even though the affected user is assigned to a PNC. (see ComM\_GetCurrentCom

PNC mode is returned as ComM\_ModeType (COMM\_NO\_COMMUNICATION == COMM\_ PNC\_NO\_COMMUNICATIO, COMM\_FULL\_COMMUNICATION == COMM\_PNC\_FULL\_ COMMUNICATION). If the affected ComM user is mapped to multiple PNCs than the operation shall return E\_MULTIPLE\_PNC\_ASSIGNED. If the affected ComM user is mapped to no PNC

<span id="page-130-0"></span>to the affected ComMUser

*Operation* GetRequestedComMode

*Mapped to API* [ComM\\_RequestComMode](#page-98-4)

ComMode

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-129-2)

*Mapped to API* [ComM\\_GetRequestedComMode](#page-100-4)

ComMode

*Direction* IN *Comment* –

*Variation* –

[E\\_MODE\\_LIMITATION](#page-129-4)

[E\\_NOT\\_OK](#page-129-2)

<span id="page-131-0"></span>**8.7.2.5 ComM\_PncToChannelMapping**

*Name* ComM\_PncToChannelMapping

*Operation* GetPncToChannelMapping

*Mapped to API* [ComM\\_GetPncToChannelMapping](#page-103-7)

*Comment* Returns the current PNC-to-channel-mapping **Tags:** atp.Status=draft

*Variation* –

*Possible Errors* [E\\_OK](#page-129-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-129-1)

*IsService* true

*Operation* RequestComMode

*Parameters*

*Parameters*

c*()*

**Mapping** d

*Possible Errors*

*Comment* Returns that last Communication Manager Module Mode requested by the SW-C

*Comment* The SW-C requests that all communication channels it needs are in the provided

<span id="page-131-1"></span>**[SWS\_ComM\_91102] Definition of ClientServerInterface ComM\_PncToChannel**

*Comment* Client-server interface to get, update or clear the PNC-to-channel-mapping

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

<span id="page-131-5"></span><span id="page-131-3"></span><span id="page-131-2"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-131-4"></span>5

132 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

5 E\_LEARNING\_ACTIVE Operation not possible as PNC Learning Phase is active

Communication Manager Module mode

*Type* [ComM\\_ModeType](#page-135-6)

*Type* [ComM\\_ModeType](#page-135-6)

4

*Comment* Pointer to an array of uint8 which stores for each channel a PNC bit vector representing the mapping of PNCs to the channel

*Comment* Length in bytes of the PNC bit vector where each bit represents one PNC

*Comment* Pointer to an array of uint8 which stores for each channel a PNC bit vector representing the mapping of PNCs to the channel

*Comment* Number of physical channels passed in the MappingTable

5

133 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Comment* Number of physical channels passed in the MappingTable

*Variation* –

*Possible Errors* [E\\_OK](#page-131-2)

*Variation* – *Possible Errors* [E\\_OK](#page-131-2)

*Variation* –

*Parameters*

*Parameters*

MappingTable

*Type* uint8\* *Direction* OUT

*Variation* – ChannelCnt

*Variation* – PNCBitVectorLength *Type* uint8 *Direction* OUT

*Variation* –

[E\\_LEARNING\\_ACTIVE](#page-131-4)

**Tags:** atp.Status=draft

[E\\_LEARNING\\_ACTIVE](#page-131-4)

*Comment* Resets the current PNC-to-channel mapping to its static configured default

[E\\_NOT\\_OK](#page-131-3)

*Operation* ResetPncToChannelMapping

*Operation* UpdatePncToChannelMapping

*Mapped to API* [ComM\\_ResetPncToChannelMapping](#page-105-5)

[E\\_NOT\\_OK](#page-131-3)

*Comment* Updates the current PNC-to-channel-mapping **Tags:** atp.Status=draft

*Mapped to API* [ComM\\_UpdatePncToChannelMapping](#page-104-7)

MappingTable

*Direction* IN

*Variation* – channelCnt

*Variation* –

PNCBitVectorLength

*Type* uint8 *Direction* IN

*Type* const uint8\*

*Type* uint8 *Direction* OUT

4

**[SWS\_ComM\_91108] Definition of ClientServerInterface ComM\_DynamicPncTo**

*Comment* A SW-C can use this interface in order to update during runtime the PNC membership and

<span id="page-133-2"></span><span id="page-133-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Comment* Used by SWCs to update the PNC membership which is transmitted during PNC Learning

5

134 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

*Comment* Length in bytes of the PNC bit vector where each bit represents one PNC

<span id="page-133-4"></span>trigger a learning request by sending NM messages with Partial Network Learning and Repeat

<span id="page-133-3"></span>5 E\_LEARNING\_ACTIVE Operation not possible as PNC Learning Phase is active

*Type* uint8 *Direction* IN

*Variation* –

[E\\_LEARNING\\_ACTIVE](#page-131-4)

[E\\_NOT\\_OK](#page-131-3)

<span id="page-133-0"></span>**8.7.2.6 ComM\_DynamicPncToChannelMapping**

*Name* ComM\_DynamicPncToChannelMapping

*Operation* ComM\_PnLearningRequest *Comment* Triggers a learning request *Mapped to API* [ComM\\_PnLearningRequest](#page-106-6)

[E\\_NOT\\_OK](#page-133-2)

*Operation* ComM\_UpdatePncMembership

*Mapped to API* [ComM\\_UpdatePncMembership](#page-107-5)

Control

[E\\_LEARNING\\_ACTIVE](#page-133-3)

*Type* boolean *Direction* IN *Comment* – *Variation* – PncMembership

*Type* const uint8\*

*Direction* IN

Message Request bits set.

*Possible Errors* [E\\_OK](#page-131-2)

c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

**ChannelMapping** d

*IsService* true

*Variation* – *Possible Errors* [E\\_OK](#page-133-1)

*Variation* –

*Parameters*

*Possible Errors*

4

Membership of the node.

**[SWS\_ComM\_01001] Definition of ModeSwitchInterface ComM\_CurrentMode** d

*Comment* A SW-C that wants to get informed about its current Communication Manager Module Mode requires the ModeSwitchInterface ComM\_CurrentMode.

**[SWS\_ComM\_00669] Definition of ImplementationDataType ComM\_Inhibition**

<span id="page-134-4"></span>*Kind Name Mask Description*

135 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

bit WakeupInhibitionActive 0x01 Bit 0 (LSB): Wake Up inhibition

e.g. status=00000011 -> Wake up inhibition and limitation to COMM\_NO\_COMMUNICATION mode

bit LimitedToNoCom 0x02 Bit 1: Limit to COMM\_NO\_

active

COMMUNICATION mode

*Variation* –

<span id="page-134-5"></span>[E\\_LEARNING\\_ACTIVE](#page-133-3)

*ModeGroup* currentMode [ComMMode](#page-139-7)

[E\\_NOT\\_OK](#page-133-2)

*Possible Errors* [E\\_OK](#page-133-1)

<span id="page-134-0"></span>**8.7.3 Mode-Switch-Interfaces**

<span id="page-134-1"></span>**8.7.3.1 ComM\_CurrentMode**

*IsService* true *Variation* –

*Name* ComM\_CurrentMode

<span id="page-134-2"></span>**8.7.4 Implementation Data Types**

<span id="page-134-3"></span>**8.7.4.1 ComM\_InhibitionStatusType**

*Name* ComM\_InhibitionStatusType

active

*Available via* Rte\_ComM\_Type.h

*Description* Defines whether a mode inhibition is active or not. Inhibition status of ComM.

c*()*

c*()*

**StatusType** d

*Elements*

c*()*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Comment* Array of uint8 with <PNC Vector Length> Elements that holds the current PNC

<span id="page-135-6"></span><span id="page-135-3"></span>0 ComM state machine is in "No

<span id="page-135-4"></span>1 ComM state machine is in "Silent

<span id="page-135-2"></span>2 ComM state machine is in "Full

<span id="page-135-5"></span>3 ComM state machine is in "Full

capability.

capability.

statemachine.

Communication" mode.

Communication" mode. Configured channel shall have only reception capability, no transmission capability.

Communication" mode. Configured channel shall have both transmission and reception

Communication" mode. Configured channel shall have both transmission and reception towards the lower layer (e.g. Ethernet hardware compliant to OA TC10). This is only for internal use within the ComM channel

Configured channel shall have no transmission or reception

**[SWS\_ComM\_00672] Definition of ImplementationDataType ComM\_ModeType** d

<span id="page-135-0"></span>**8.7.4.2 ComM\_ModeType**

*Name* ComM\_ModeType

COMM\_NO\_ COMMUNICATION

COMM\_SILENT\_ COMMUNICATION

COMM\_FULL\_ COMMUNICATION

COMM\_FULL\_

COMMUNICATION\_WITH\_ WAKEUP\_REQUEST

*Description* Current mode of the Communication Manager (main state of the state machine).

**[SWS\_ComM\_00670] Definition of ImplementationDataType ComM\_UserHandle**

*Description* Handle to identify a user. For each user, a unique value must be defined at system generation

136 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-135-7"></span>time. Maximum number of users is 65535. Legal user IDs are in the range 0 .. 65534; user ID 65535 is reserved and shall have the symbolic representation COMM\_NOT\_USED\_USER\_ID.

*Kind* Type *Derived from* uint8

*Variation* –

c*()*

**Type** d

c*()*

*Available via* Rte\_ComM\_Type.h

<span id="page-135-1"></span>**8.7.4.3 ComM\_UserHandleType**

*Name* ComM\_UserHandleType

*Available via* Rte\_ComM\_Type.h

*Kind* Type *Derived from* uint16

*Variation* –

*Range*

<span id="page-136-0"></span>**8.7.4.4 ComM\_UserHandleArrayType**

*Name* ComM\_UserHandleArrayType\_{channel\_name}

<span id="page-136-2"></span>numberOfRequesters

handleArray

<span id="page-136-1"></span>**8.7.4.5 ComM\_UserHandleSubArrayType**

*Name* ComM\_UserHandleSubArrayType\_{channel\_name}

*Type* uint8 *Comment* –

*Comment* –

MAX\_CHANNEL\_REQUESTER }

**ArrayType\_{channel\_name}** d

*Available via* Rte\_ComM\_Type.h

**SubArrayType\_{channel\_name}** d

*Available via* Rte\_ComM\_Type.h

*Kind* Structure

*Elements*

c*()*

c*()*

**[SWS\_ComM\_00906] Definition of ImplementationDataType ComM\_UserHandle**

*Type* [ComM\\_UserHandleSubArrayType\\_{channel\\_name}](#page-136-3)

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/Com MChannel.SHORT-NAME)}

member. If no user keeps the channel requested, this is zero {LOWER-LIMIT=0, UPPER-LIMIT=

<span id="page-136-3"></span>starting in its first entries. The size of the array MAX\_CHANNEL\_REQUESTERS is the maximum

*Description* numberOfRequesters contains the number of valid user handle entries in the "handleArray"

**[SWS\_ComM\_01005] Definition of ImplementationDataType ComM\_UserHandle**

137 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

*Kind* Array *Element type* [ComM\\_UserHandleType](#page-135-7)

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

of the number of users requesting a channel.

*Size* COUNT{ecuc(ComM/ComMConfigSet/ComMChannel/ComMUserPerChannel)} Elements *Description* This element contains the user handles of the users which keep the channel requested (if any),

**[SWS\_ComM\_01006] Definition of Port CL\_{channel\_name} provided by module**

*Argument Value(s) Value* {ecuc(ComM/ComMConfigSet/ComMChannel/ComMChannelId.value)}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

**[SWS\_ComM\_01007] Definition of Port CR\_{channel\_name} provided by module**

*Kind* ProvidedPort *Interface* [ComM\\_CurrentChannelRequest\\_{channel\\_name}](#page-126-8)

*Variation* {ecuc(ComM/ComMConfigSet/ComMChannel/ComMFullCommRequestNotificationEnabled)} ==

**[SWS\_ComM\_01008] Definition of Port CW\_{channel\_name} provided by module**

*Argument Value(s) Value* {ecuc(ComM/ComMConfigSet/ComMChannel/ComMChannelId.value)}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

138 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Kind* ProvidedPort *Interface* [ComM\\_ChannelWakeup](#page-127-3)

*Variation* {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

*Kind* ProvidedPort *Interface* [ComM\\_ChannelLimitation](#page-126-7)

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

<span id="page-137-0"></span>**8.7.5 Ports**

**ComM** d

c*()*

**ComM** d

c*()*

**ComM** d

c*()*

<span id="page-137-1"></span>**8.7.5.1 ComM\_CL**

*Description* –

<span id="page-137-2"></span>**8.7.5.2 ComM\_CR**

*Description* –

<span id="page-137-3"></span>**8.7.5.3 ComM\_CW**

*Description* –

*Name* CL\_{channel\_name}

*Name* CR\_{channel\_name}

*Name* CW\_{channel\_name}

*Port Defined Type* NetworkHandleType

true

*Port Defined Type* NetworkHandleType

**[SWS\_ComM\_01009] Definition of Port modeLimitation provided by module Com**

**[SWS\_ComM\_01010] Definition of Port UM\_{user\_name} provided by module**

**[SWS\_ComM\_01011] Definition of Port UR\_{user\_name} provided by module**

*Argument Value(s) Value* ecuc(ComM/ComMConfigSet/ComMUser/ComMUserIdentifier.value)}

139 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Kind* ProvidedPort *Interface* [ComM\\_ECUModeLimitation](#page-128-3)

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

*Kind* ProvidedPort *Interface* [ComM\\_CurrentMode](#page-134-5)

*Kind* ProvidedPort *Interface* [ComM\\_UserRequest](#page-129-5)

*Variation* user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

*Port Defined Type* [ComM\\_UserHandleType](#page-135-7)

*Variation* user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

<span id="page-138-0"></span>**8.7.5.4 ComM\_modeLimitation**

*Name* modeLimitation

*Name* UM\_{user\_name}

*Name* UR\_{user\_name}

*Description* –

<span id="page-138-1"></span>**8.7.5.5 ComM\_UM**

*Description* –

<span id="page-138-2"></span>**8.7.5.6 ComM\_UR**

*Description* –

**M** d

c*()*

**ComM** d

c*()*

**ComM** d

c*()*

<span id="page-139-0"></span>**8.7.5.7 ComM\_PncToChannelMapping**

<span id="page-139-1"></span>**8.7.5.8 ComM\_DynamicPncToChannelMapping**

*Name* ComM\_DynamicPncToChannelMapping

*Name* PncToChannelMapping

**ule ComM** d

*Description* –

c*[\(SRS\\_ModeMgm\\_09259\)](#page-24-13)*

**provided by module ComM** d

<span id="page-139-2"></span>**8.7.6 ModeDeclarationGroups**

*Name* ComMMode

*On transition value* –

*Description* –

*Kind* ModeDeclarationGroup *Category* ALPHABETIC\_ORDER

*Initial mode* [COMM\\_NO\\_COMMUNICATION](#page-139-6)

*Description* –

<span id="page-139-3"></span>**8.7.6.1 ComMMode**

c*()*

*Modes*

c*()*

<span id="page-139-5"></span>**[SWS\_ComM\_91107] Definition of Port PncToChannelMapping provided by mod-**

**[SWS\_ComM\_91109] Definition of Port ComM\_DynamicPncToChannelMapping**

*Kind* ProvidedPort *Interface* [ComM\\_PncToChannelMapping](#page-131-5)

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

*Kind* ProvidedPort *Interface* [ComM\\_DynamicPncToChannelMapping](#page-133-4)

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

**[SWS\_ComM\_01012] Definition of ModeDeclarationGroup ComMMode** d

<span id="page-139-7"></span><span id="page-139-6"></span><span id="page-139-4"></span>COMM\_FULL\_COMMUNICATION – COMM\_NO\_COMMUNICATION –

COMM\_SILENT\_COMMUNICATION –

140 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» Nm

<span id="page-140-0"></span>**9 Sequence diagrams**

«module» ComM

-- 

 -

 - - --

 - - #

 !!-  

<span id="page-140-2"></span>**9.2 Passive Wake-up (CAN)**

and Ethernet just with different API names.

 !" 

 

> \$  \$

alt NM variant [Active startup]

[Passive startup]

<span id="page-140-1"></span>**9.1 Transmission and Reception start (CAN)**

=COMM\_FULL\_COMMUNICATION)

[Figure](#page-140-3) [9.1](#page-140-3) shows the sequence for starting transmission and reception on CAN. The behaviour is equal for LIN, FlexRay and Ethernet just with different API names.

CanSM\_RequestComMode(...)=E\_OK

%-

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle,ComM\_Mode:

 - 

ComM\_BusSM\_ModeIndication(Channel,ComMode:

=COMM\_FULL\_COMMUNICATION)

Std\_ReturnType:=Nm\_NetworkRequest(NetworkHandle)

Nm\_NetworkRequest(...)=E\_OK

Nm\_PassiveStartUp(...)=E\_OK

Std\_ReturnType:=Nm\_PassiveStartUp(NetworkHandle)

ComM\_Nm\_NetworkMode(...)

<span id="page-140-3"></span>**Figure 9.1: Starting transmission and reception on CAN**

[Figure](#page-141-0) [9.2](#page-141-0) shows the behaviour after a wake-up indicated by the ECU State Manager module, or the Nm module for a CAN channel. The behaviour is equal for LIN, FlexRay

141 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComM\_Nm\_NetworkMode(Channel)

AUTOSAR CP R23-11

«module» CanSM

«module» Nm

CanSM\_RequestComMode(...)=E\_OK

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_FULL\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode:=COMM\_FULL\_COMMUNICATION)

ComMTMinFullComModeDuration

ComM\_Nm\_NetworkMode(Channel)

ComM\_Nm\_NetworkMode(...)

Start timer

Nm\_PassiveStartUp(...)=E\_OK Nm\_PassiveStartUp(Std\_ReturnType, NetworkHandleType)

Wait for CommunicationAllowed =

ComM\_Nm\_NetworkStartIndication(NetworkHandleType)

ComM\_Nm\_RestartIndication(NetworkHandleType)

True

«module» EcuM

alt Passive start up [ECUM Wake up indication]

[EcuM PNC Wakeup indication]

[NM restart indication]

[NM Network Start Indication]

«module» Dcm

«module» Rte

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

ComM\_EcuM\_PNCWakeUpIndication(PNCHandleType)

-- 

 

COMM\_NO\_COM\_REQUEST\_PENDING

COMM\_FULL\_COM\_NETWORK\_REQUESTED

alt NM Variant [Full/Passive]

[None/Light]

<span id="page-141-0"></span>**Figure 9.2: Reaction on a wake-up indicated by the ECU State Manager module**

142 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

AUTOSAR CP R23-11

«module» CanSM

<span id="page-142-0"></span>**9.3 Network shutdown (CAN)**

[Figure](#page-143-0) [9.3](#page-143-0) shows the possibilities to shutdown the CAN network. It can be either initiated if the last user releases his [COMM\\_FULL\\_COMMUNICATION](#page-139-4) request or [ComM\\_-](#page-108-5) [LimitChannelToNoComMode](#page-108-5) (see [\[SWS\\_ComM\\_00163\]](#page-108-4)) is called. The behaviour

143 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

is equal for LIN, FlexRay and Ethernet just with different API names.

«module» Rte

 

«module» VehicleModeManager

«module» BswM

> --- 
>  -

«module» Dcm

ComM\_LimitChannelToNoComMode(...)=E\_OK

Std\_ReturnType:=ComM\_LimitChannelToNoComMode(Channel, Status:=TRUE)

 ( 

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_NO\_COMMUNICATION)

<span id="page-143-0"></span>**Figure 9.3: Network shutdown (CAN)**

144 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

CanSM\_RequestComMode(...)=E\_OK

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_SILENT\_COMMUNICATION)

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_SILENT\_COMMUNICATION)

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(NetworkHandle, ComM\_Mode:=COMM\_NO\_COMMUNICATION)

CanSM\_RequestComMode(...)=E\_OK

Nm

[No user requests COMM\_FULL\_COMMUNICATION and no DCM ActiveDiagnostics]

Std\_ReturnType:=ComM\_RequestComMode(User, ComMode:

Std\_ReturnType:=Nm\_NetworkRelease(NetworkHandle)

Switch to SUBS\_COMM\_READY\_SLEEP state()

COMM\_SILENT\_COMMUNICATION()

ComM\_GetRequestedComMode(...)=E\_OK

«module» EcuM

! (

- +"

- -,- # "

+" \$ -

")-

 \* -&

ComM\_Nm\_BusSleepMode(Channel)

COMM\_NO\_COMMUNICATION()

Dcm\_ComM\_SilentComModeEntered()

Dcm\_ComM\_SilentComModeEntered(uint8)

BswM\_ComM\_CurrentMode(Network, COMM\_SILENT\_COMMUNICATION)

BswM\_ComM\_CurrentMode()

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

Switch to

ComM\_Nm\_BusSleepMode()

Dcm\_ComM\_NoComModeEntered()

Dcm\_ComM\_NoComModeEntered(uint8)

BswM\_ComM\_CurrentMode()

BswM\_ComM\_CurrentMode(Network, COMM\_NO\_COMMUNICATION)

) -

( .-

) "

«module» ComM

alt Shutdown initiation

[Forcing to COMM\_NO\_COMMUNICATION state]

=COMM\_NO\_COMMUNICATION)

Nm\_NetworkRelease(...)=E\_OK

ComM\_Nm\_PrepareBusSleepMode(...)

Switch to

ComM\_Nm\_PrepareBusSleepMode(Channel)

AUTOSAR CP R23-11

-

-

 ()- -

- --- ! -"# ! \$

---

\$\$-

&'

\*

! % -

\* -

«module» CanSM

«module» Nm

 

CanSM\_RequestComMode(...)=E\_OK

=COMM\_FULL\_COMMUNICATION)

Nm\_NetworkRequest(NetworkHandle)

Wait for Communication Allowed =

ComM\_BusSM\_ModeIndication(Channel, ComMode:

Start timer

ComM\_Nm\_NetworkMode(Channel)

NM\_NetworkRequest(...)=E\_OK

ComM\_Nm\_NetworkMode(...)

ComM\_Nm\_NetworkMode(Channel)

ComMTMinFullComModeDuration

<span id="page-144-1"></span>=COMM\_FULL\_COMMUNICATION)

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

<span id="page-144-0"></span>**9.4 Communication request**

«module» Dcm

alt Active start up [User request]

[Active diagnostic]

ComM\_ModeType)

ComM\_DCM\_ActiveDiagnostic (NetworkHandleType)

«module» EcuM

[Figure](#page-144-1) [9.4](#page-144-1) shows the possibilities to start [COMM\\_FULL\\_COMMUNICATION](#page-139-4) on CAN. It can be either initiated if a user requests [COMM\\_FULL\\_COMMUNICATION](#page-139-4) request or DCM indicates [ComM\\_DCM\\_ActiveDiagnostic](#page-117-5) (see [\[SWS\\_ComM\\_00873\]](#page-117-3)). The behaviour is equal for LIN, FlexRay and Ethernet just with different API names.

> «module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

-- 

COMM\_NO\_COM\_REQUEST\_PENDING

true

COMM\_FULL\_COM\_NETWORK\_REQUESTED

alt NM Variant [Full]

[Passive]

[None/Light]

**Figure 9.4: Request Communication**

145 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» Rte

ComM\_RequestComMode(Std\_ReturnType, ComM\_UserHandleType,

AUTOSAR CP R23-11

«module» CanSM

<span id="page-145-0"></span>**9.5 Synchronized PNC shutdown**

tion

Note: The sequence diagrams shows the expected behaviour, but not the implementa-

146 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» <Bus>Nm

Network Mode Normal Operation

[Figure](#page-146-0) [9.5](#page-146-0) shows the request for a synchronized PNC shutdown if an ECU in the role of a top-level PNC coordinator detects a release of a PNC.

> «module» Nm

opt Create a NM-PDU

 

 

 

 

 

&'

 

&'

[Transmission of PN shutdown message has been activated]

 

 

 

( 

 

# 

<span id="page-146-0"></span>**Figure 9.5: Request for a synchronized PNC shutdown in the role of a top-level PNC**

147 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

 

 

alt Requests for synchronized PNC shutdown pending

Nm\_Mainfunction()

& -   

" #

[Transmission of PN shutdown message has been de-activated and request to transmit a cycle NM-PDU is available]

 

 

# 

/

 

<Bus>Nm\_ActivateTxPnShutdownMsg(NetworkHandleType)

# 

opt NM-PDU is configured for immediate transmission

 

 

 

 

!  

<Bus>If\_Transmit(PduIdType, const PduInfoType\*)

<Bus>\_TxConfirmation(PduIdType, Std\_ReturnType)

 

 

&'

" 

<Bus>Nm\_Mainfuntion()

 0)0 " 

% 

% 

 

 

 

\$ 

\$ 

 

 <sup>+</sup>,, 

alt Transmit NM-PDU either as PN shutdown message or as typical cyclic NM message

 ! "

 ! "

)

)

 

 

 

Nm\_PncBitVectorTxConfirmation(NetworkHandleType, const uint8\*, Std\_ReturnType)

 \*  

 
" - ,,,.

 

«module» ComM

COMM\_PNC\_REQUESTED

COMM\_PNC\_READY\_SLEEP

**coordinator (TLPC)**

Nm\_RequestSynchronizedPncShutdown (NetworkHandleType, PNCHandleType)

ComM\_MainFunction<Channel>()

Detect PNC release()

PNC statemachine()

AUTOSAR CP R23-11

<Bus>If

«module» <Bus>Nm

Network Mode Normal Operation

[NM message qualified as "PN shutdown message"]

\$%& '( -

<Bus>\_RxIndication()

 - -<sup>+</sup>

-

opt Qualify NM message

 \* -

#- - -

-

Nm\_ForwardSynchronizedPncShutdown(NetworkHandleType)

[Figure](#page-147-0) [9.6](#page-147-0) and [Figure](#page-148-0) [9.7](#page-148-0) shows the request to forward a received synchronized PNC shutdown if an ECU in role of an intermediate PNC coordinator receives a PN shutdown message.

> «module» Nm

[Alll ComM user assigned to this PNC request No Com and ERAn of all active coordinated channel this PNC is assigned are set to 0]

 -
-

"-

**Figure 9.6: Request to forward a synchronized PNC shutdown in the role of an interme-**

148 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

 - - 

 

 -
-

-

-

 - -

«module» ComM

COMM\_PNC\_REQUESTED

assert Pending requests for synchronized PNC shutdown available

 -

consider Check if synchronized PNC shutdown could be performed

PNC statemachine()

ComM\_Mainfunction<channel>()

Nm\_RequestSynchronizedPncShutdown (NetworkHandleType, PNCHandleType)

ComM\_Nm\_ForwardSynchronizedPncShutdown(NetworkHandleType)

COMM\_PNC\_READY\_SLEEP


-

 !- -
-

 

#-

 

 

-

**diate PNC coordinator (part 1)**

-

#-

 - 
--

 

<span id="page-147-0"></span> 

AUTOSAR CP R23-11

<Bus>If

)

«module» <Bus>Nm

«module» ComM

opt Create an NM-PDU

[Transmission of PN shutdown message has been activated]

 --

&' ( ! )

 -

 -

&' ! )

 -

% 

 -

 -

% 

 -

 - 

 -- 

 

 -

 - 

 -- 

 

 -

-

**diate PNC coordinator (part 2)**

 - 

 - - -

 -

[Transmission of PN shutdown message has been de-activated and request to transmit a cycle NM-PDU is available]

-

 

 " 

 " 

 -

&' /)/ " 

 

 

<Bus>Nm\_ActivateTxPnShutdownMsg (NetworkHandleType)

Nm\_Mainfunction()

 

 

 -

 -# -

 -

 -# -

-

 

Nm\_PncBitVectorTxConfirmation(NetworkHandleType, const uint8\*, Std\_ReturnType)

#

 

 -

 " -- ,,,.

 -

 \* 

<Bus>\_TxConfirmation(PduIdType, StdReturnType)

! 

! 

<Bus>If\_Transmit(PduIdType, const PduInfoType\*)

\$ 

\$ 

 "

<Bus>Nm\_Mainfuntion()

opt NM-PDU is configured for immediate transmission

 

opt Transmit NM-PDU either as PN shutdown message or as typical cyclic NM message

 -

 +,, -

<span id="page-148-0"></span>**Figure 9.7: Request to forward a synchronized PNC shutdown in the role of an interme-**

149 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» Nm

,,, -

alt Requests for synchronized PNC shutdown pending

 #-# AUTOSAR CP R23-11

<Bus>If

<span id="page-149-0"></span>**10 Configuration specification**

Communication Manager.

ness.c*[\(SRS\\_BSW\\_00167\)](#page-21-16)*

bus type for each channel.c*()*

depends on the bus type.

implementation.c*()*

<span id="page-149-3"></span>**10.2.1 ComM**

<span id="page-149-1"></span>**10.1 How to read this chapter**

<span id="page-149-2"></span>**10.2 Containers and configuration parameters**

Rationale for [\[SWS\\_ComM\\_00464\]](#page-149-6): Easy and clear configuration.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Description** Configuration of the ComM (Communications Manager) module.

**SWS Item [ECUC\_ComM\_00890]**

<span id="page-149-7"></span>**Module Name** ComM

**Post-Build Variant Support** true

of the parameters describe Chapter [7](#page-26-0) and Chapter [8.](#page-93-0)

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-149-1) describes fundamentals.

Chapter [10.2](#page-149-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-173-0) specifies published information of the module Communication Manager.

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[14\]](#page-15-5).

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-149-4"></span>**[SWS\_ComM\_00419]** dThe ComM module pre-compile time and link time configuration parameters shall be checked statically (at the latest during link time) for correct-

<span id="page-149-5"></span>**[SWS\_ComM\_00322]** dThe ComM module configuration shall support configuration of

Rationale for [\[SWS\\_ComM\\_00322\]](#page-149-5): Interfaces for controlling the communication stack

<span id="page-149-6"></span>**[SWS\_ComM\_00464]** dThe ComM module shall strictly separate configuration from

150 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComMManageReference: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

ComMWakeupSleepRequestEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

containers of the AUTOSAR ComM module.

+subContainer

+reference

+subContainer

+parameter

+destination

**Included Containers**

ComM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

ComMConfigSet: EcucParamConfContainerDef

+container

AUTOSARParameterDefinition: EcucDefinitionCollection

**Container Name Multiplicity Scope / Dependency**

+container

+subContainer

+subContainer

[ComMConfigSet](#page-157-1) 1 This container contains the configuration parameters and sub

Manager.

ComMGeneral: EcucParamConfContainerDef

[ComMGeneral](#page-151-2) 1 General configuration parameters of the Communication

upperMultiplicity = 1 lowerMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMPncEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.1: Configuration ComM**

151 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

+subContainer

+parameter

ComMUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

<span id="page-151-0"></span>**10.2.2 ComMGeneral**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_ComM\_00554]**

**SWS Item [ECUC\_ComM\_00892] Parameter Name** ComM0PncVectorAvoidance

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00555] Parameter Name** ComMDevErrorDetect **Parent Container** [ComMGeneral](#page-151-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00840] Parameter Name** ComMDirectUserMapping

<span id="page-151-2"></span>enabled.

**Description** General configuration parameters of the Communication Manager.

**Description** This parameter avoids sending of 0-PNC-Vectors in case ComMPncGatewayEnabled is

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

**Pre-compile time** X All Variants

<span id="page-151-1"></span>dependency: ComMPncGatewayEnabled is enabled

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** If this parameter is set to true the configuration tool shall automatically create a Com

not be used by SWCs (only available for BswM).

5

152 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Id, e.g. ChannelUser\_25

MUser per ComMPnc and a ComMUser per ComMChannel.

The shortName of the generated ComMUsers shall follow the following naming convention: PNCUser\_ComMPncId, e.g. PNCUser\_13 ChannelUser\_ComMChannel

Restriction: ComMUser, which are created due to this configuration parameter, shall

**Pre-compile time** X All Variants

**Container Name** ComMGeneral **Parent Container** [ComM](#page-149-7)

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 0..1

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Precompile time switch to enable the dynamic PNC-to-channel-mapping handling.

PNC-to-channel-mapping is enabled

**Link time** –

**Post-build time** –

000: No mode inhibition can be activated 001: Wake up inhibition can be enabled

**Link time** –

**Post-build time** –

5

153 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Description** Defines whether a mode inhibition affects the ECU or not.

Examples:

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-152-0"></span>False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X All Variants

<span id="page-152-2"></span><span id="page-152-1"></span>dependency: shall only be TRUE if ComMPncSupport = TRUE

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 3 **Post-Build Variant Value** false

**SWS Item [ECUC\_ComM\_00895]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00563] Parameter Name** ComMEcuGroupClassification

**Type** EcucIntegerParamDef

**Parameter Name** ComMDynamicPncToChannelMappingSupport

**Multiplicity Configuration Class**

**Value Configuration Class**

dependency: Shall be stored non volatile (value must be kept during a reset) at least if Wake up inhibition is enabled/allowed. Can be changed during runtime with ComM\_Set ECUGroupClassification() thus the default values shall be set only once (first ECU

<span id="page-153-0"></span>False: Partial Networking Gateway is disabled True: Partial Networking Gateway is

<span id="page-153-4"></span>4

**Description** true if mode limitation functionality shall be enabled. true: Enabled false: Disabled

**Link time** –

<span id="page-153-1"></span>**Post-build time** –

**Description** Enables or disables support of Partial Network Gateway.

enabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-153-3"></span><span id="page-153-2"></span>**Post-build time** –

**Description** Time in seconds the PNC state machine shall wait in COMM\_PNC\_PREPARE\_SLEEP.

5

154 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-153-5"></span>initialization).

**Scope / Dependency** scope: local

**SWS Item [ECUC\_ComM\_00560] Parameter Name** ComMModeLimitationEnabled

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00887] Parameter Name** ComMPncGatewayEnabled

**Type** EcucBooleanParamDef

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. 63] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_ComM\_00841] Parameter Name** ComMPncPrepareSleepTimer

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**SWS Item [ECUC\_ComM\_00839] Parameter Name** ComMPncSupport **Parent Container** [ComMGeneral](#page-151-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00558]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00897]**

**Parameter Name** ComMSynchronizedPncShutdownEnabled

**Parameter Name** ComMResetAfterForcingNoComm

**Description** Enables or disables support of partial networking.

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-154-1"></span>dependency: #CanNm: (NmPnResetTime + ComMPncPrepareSleepTimer) < CanNm TimeoutTime # FrNm: (NmPnResetTime + ComMPncPrepareSleepTimer) < ( (FrNm ReadySleepCnt +1) \* FrNmRepetitionCycle \* "Duration of one FlexRay Cycle" ) # Udp Nm: (NmPnResetTime + ComMPncPrepareSleepTimer) < UdpNmTimeoutTime

<span id="page-154-0"></span>False: Partial Networking is disabled True: Partial Networking is enabled

**Pre-compile time** X All Variants

**Link time** –

<span id="page-154-4"></span><span id="page-154-3"></span>**Post-build time** –

**Description** ComM shall perform a reset after entering "No Communication" mode because of an active mode limitation to "No Communication" mode.

**Pre-compile time** X All Variants

true: Enabled false: Disabled

**Link time** –

**Post-build time** –

<span id="page-154-2"></span>5

155 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

4

FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled

or intermediate PNC within the PNC network

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Wake up of one channel shall lead to a wake up of all channels if true. true: Enabled false: Disabled

**Link time** –

<span id="page-155-3"></span>**Post-build time** –

**Description** Minimum time duration in seconds, spent in the COMM\_FULL\_COMMUNICATION

**Link time** –

**Post-build time** –

156 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-155-1"></span><span id="page-155-0"></span>to TRUE.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-155-2"></span>sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED.

**Pre-compile time** X All Variants

NOTE: This is only possible for ECU that has the role of an top-level PNC coordinator

dependency: Parameter can only be set to TRUE if ComMPncGatewayEnabled is set

**Description** Enables or disables support of synchronized PNC shutdown.

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**Type** EcucFloatParamDef **Range** [0.001 .. 65]

**Multiplicity** 1

**Default value** 5 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_ComM\_00695] Parameter Name** ComMSynchronousWakeUp

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00557]**

**Parameter Name** ComMTMinFullComModeDuration

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00622] Parameter Name** ComMVersionInfoApi **Parent Container** [ComMGeneral](#page-151-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00559]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00783]**

**Parameter Name** ComMGlobalNvMBlockDescriptor

**Type** Symbolic name reference to NvMBlockDescriptor

**Parameter Name** ComMWakeupInhibitionEnabled

**Description** true if wake up inhibition functionality enabled.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-151-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Description** Switches the possibility to read the version information with the service ComM\_Get VersionInfo(). true: Enabled false: Disabled

**Link time** –

<span id="page-156-1"></span>**Post-build time** –

<span id="page-156-0"></span>true: Enabled false: Disabled

**Link time** –

<span id="page-156-2"></span>**Post-build time** –

**Description** Reference to NVRAM block containing the none volatile data. If this parameter is not configured it means that no NVRam is used at all.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dependency: Derived from NvM configuration

157 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

max = 65 min = 0.001 defaultValue = 5

max = 255 min = 0 defaultValue = 3

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComM0PncVectorAvoidance: EcucBooleanParamDef

defaultValue = false

defaultValue = false ComMTMinFullComModeDuration:

+parameter

+parameter

+parameter

+parameter

ComMDevErrorDetect: EcucBooleanParamDef

ComMWakeupInhibitionEnabled: EcucBooleanParamDef

ComMModeLimitationEnabled: EcucBooleanParamDef

ComMSynchronousWakeUp: EcucBooleanParamDef

ComMVersionInfoApi: EcucBooleanParamDef

ComMGlobalNvMBlockDescriptor: EcucReferenceDef

ComMPncSupport: EcucBooleanParamDef

ComMPncGatewayEnabled: EcucBooleanParamDef

ComMDynamicPncToChannelMappingSupport: EcucBooleanParamDef

**Figure 10.2: Configuration ComMGeneral**

<span id="page-157-1"></span>5

158 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

defaultValue = false

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

defaultValue = false

defaultValue = false lowerMultiplicity = 0

defaultValue = false lowerMultiplicity = 1

defaultValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-157-0"></span>**10.2.3 ComMConfigSet**

**Parent Container** [ComM](#page-149-7)

**SWS Item [ECUC\_ComM\_00879] Container Name** ComMConfigSet

+parameter

+reference

defaultValue = false

ComMGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

AUTOSAR CP R23-11

EcucFloatParamDef

ComMEcuGroupClassification: EcucIntegerParamDef

ComMResetAfterForcingNoComm: EcucBooleanParamDef

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 ComMDirectUserMapping:

+parameter

+parameter

+destination

upperMultiplicity = 1 ComMSynchronizedPncShutdownEnabled:

+parameter

ComMPncPrepareSleepTimer: EcucFloatParamDef

EcucBooleanParamDef

EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

4

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

the whole communication stack.

channel(s). The channel parameters shall be harmonized within

refer to a user in the system which is designated to request

**Description** This container contains the configuration parameters and sub containers of the

**Description** Defines whether in this configuration set the partial networking is enabled. true: Enabled false: Disabled

**Link time** –

**Link time** –

[ComMChannel](#page-160-1) 1..256 This container contains the configuration (parameters) of the bus

[ComMPnc](#page-170-2) 0..504 This container contains the configuration of the partial network

[ComMUser](#page-158-2) 0..65535 This container contains a list of identifiers that are needed to

**Description** This container contains a list of identifiers that are needed to refer to a user in the

5

159 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-158-2"></span>system which is designated to request Communication modes.

cluster (PNC).

Communication modes.

dependency: ComMPncSupport

**Container Name Multiplicity Scope / Dependency**

<span id="page-158-1"></span>AUTOSAR ComM module.

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_ComM\_00653]**

**SWS Item [ECUC\_ComM\_00654] Parameter Name** ComMUserIdentifier **Parent Container** [ComMUser](#page-158-2)

**Container Name** ComMUser **Parent Container** [ComMConfigSet](#page-157-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

<span id="page-158-0"></span>**10.2.4 ComMUser**

**Configuration Parameters**

**SWS Item [ECUC\_ComM\_00878] Parameter Name** ComMPncEnabled **Parent Container** [ComMConfigSet](#page-157-1)

**Type** EcucBooleanParamDef

4 **Description** An identifier that is needed to refer to a user in the system which is designated to

ImplementationType: ComM\_UserHandleType

**Pre-compile time** X All Variants

dependency: EcuMUser: The concept of users is very similar to the concept of requestors in the ECU State Manager specification. These two parameters shall be

stopped, the communication request shall be cancelled in the ComM to avoid a

request Communication Modes.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

withAuto = true

harmonized during the configuration process.

**Description** Denotes in which "EcucPartition" the requester is executed. When the partition is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

160 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

stay-awake situation of the bus due to a stopped partition.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

**Parent Container** [ComMUser](#page-158-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_ComM\_00786] Parameter Name** ComMUserEcucPartitionRef

**Type** Reference to EcucPartition

+destination

ComMUserIdentifier: EcucIntegerParamDef

ComMUserEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: Configuration ComMUser**

**Description** This container contains the configuration (parameters) of the bus channel(s). The

<span id="page-160-5"></span>COMM\_BUS\_TYPE\_CAN – COMM\_BUS\_TYPE\_CDD – COMM\_BUS\_TYPE\_ETH – COMM\_BUS\_TYPE\_FR – COMM\_BUS\_TYPE\_INTERNAL –

<span id="page-160-2"></span>COMM\_BUS\_TYPE\_LIN –

**Link time** –

**Post-build time** –

161 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X All Variants

ComMUserChannel: EcucReferenceDef

<span id="page-160-4"></span><span id="page-160-3"></span><span id="page-160-1"></span>channel parameters shall be harmonized within the whole communication stack.

min = 0 max = 65534 withAuto = true symbolicNameValue = true

+reference

+reference

+parameter

+destination

ComMUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

> ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

**SWS Item [ECUC\_ComM\_00565]**

**SWS Item [ECUC\_ComM\_00567]**

**Type** EcucEnumerationParamDef

**Description** Identifies the bus type of the channel.

**Parameter Name** ComMBusType **Parent Container** [ComMChannel](#page-160-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Container Name** ComMChannel **Parent Container** [ComMConfigSet](#page-157-1)

<span id="page-160-0"></span>**10.2.5 ComMChannel**

**Configuration Parameters**

**Range**

AUTOSAR CP R23-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_ComM\_00888] Parameter Name** ComMCDDBusPrefix **Parent Container** [ComMChannel](#page-160-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_ComM\_00896]**

**Type** EcucBooleanParamDef

**Parent Container** [ComMChannel](#page-160-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_ComM\_00635] Parameter Name** ComMChannelId **Parent Container** [ComMChannel](#page-160-1)

**Value Configuration Class**

**Description** Prefix to be used for API calls to CDD.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only applicable if ComMBusType equals COMM\_BUS\_TYPE\_CDD.

dependency: Shall be harmonized with channel IDs of networkmanagement and the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Channel identification number of the corresponding channel.

bus interfaces. withAuto = true

**Parameter Name** ComMDynamicPncToChannelMappingEnabled

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Channel-specific parameter to enable the dynamic PNC-to-channel-mapping feature.

<span id="page-161-0"></span>5

162 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

PNC-to-channel-mapping is enabled

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

4

**Post-build time** –

**Post-build time** –

**Description** Defines if the optional SenderReceiver Port of Interface ComM\_CurrentChannel

**Link time** –

**Post-build time** –

**Description** Specifies the period in seconds that the MainFunction has to be triggered with.

**Link time** –

<span id="page-162-1"></span>**Post-build time** –

<span id="page-162-0"></span>5

163 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [ComMChannel](#page-160-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMChannel](#page-160-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.02 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** ComMNoCom **Parent Container** [ComMChannel](#page-160-1)

**SWS Item [ECUC\_ComM\_00571]**

**SWS Item [ECUC\_ComM\_00787]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00556] Parameter Name** ComMMainFunctionPeriod

**Parameter Name** ComMFullCommRequestNotificationEnabled

**Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

<span id="page-162-2"></span>TRUE and ComMNmVariant is set to FULL for this ComMChannel.

**Pre-compile time** X All Variants

dependency: Shall only be TRUE if ComMDynamicPncToChannelMappingSupport is

Request will be provided for this channel. True means enabled. False means disabled

dependency: Shall be stored none volatile (value must be kept during a reset).

Comment: ComM scheduling shall be at least as fast as the communication stack and

a schedule longer than 100ms makes no sense for communication.

**Pre-compile time** X All Variants

true: Enabled - Not allowed to switch to Communication Modes above. false: Disabled -

Shall be possible to change parameter during runtime with ComM API's. ECU/All channels: ComM\_LimitECUToNoComMode(). Separate channels: ComM\_Limit

This is the default/init value of a runtime variable that can be changed during runtime

dependency: Shall be stored none volatile (value must be kept during a reset).

stored (in some implementation specific way) in the block pointed to by ComMGlobal

4 **Description** Not allowed to change state of ComM channel to COMM\_SILENT\_COMMUNICATION

Allowed to switch Communication Modes above.

**Pre-compile time** X All Variants

or COMM\_FULL\_COMMUNICATION.

**Link time** –

**Post-build time** –

<span id="page-163-1"></span><span id="page-163-0"></span>dependency: ComMModeLimitationEnabled

**Description** Defines if an ECU is not allowed to wake-up the channel. true: Enabled (not allowed to

**Pre-compile time** X All Variants

ChannelToNoComMode().

wake-up)) false: Disabled

using ComM\_PreventWakeUp().

**Link time** –

**Post-build time** –

**Description** If this parameter is set to "true", the NoWakeUp inhibition state of the channel shall be

**Link time** –

**Post-build time** –

5

164 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X All Variants

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMChannel](#page-160-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00569] Parameter Name** ComMNoWakeup **Parent Container** [ComMChannel](#page-160-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_ComM\_00789]**

**Type** EcucBooleanParamDef

**Parameter Name** ComMNoWakeUpInhibitionNvmStorage

NvmBlockDescriptor.

dependency: If the parameter is set to true, a valid Nvm block reference must be given in the (existing, i.e. multiplicity 1) ComMGlobalNvmBlockDescriptor pointing to a

–

dependency: Parameter shall not be used for managed channel (shall neither be set to COMM\_GATEWAY\_TYPE\_ACTIVE nor COMM\_GATEWAY\_TYPE\_PASSIVE).

<span id="page-164-1"></span>and/or sleep request capability on the network, e.g. OA TC10 compatible PHYs for

dependency: Only applicable if ComMBusType equals COMM\_BUS\_TYPE\_ETH and the used Ethernet hardware (e.g. PHY, Ethernet switch) is compatible with the OA

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-164-0"></span>4

<span id="page-164-4"></span>sufficiently big Nvm block.

**Description** Identifies the Partial Network Gateway behaviour of a ComMChannel.

<span id="page-164-2"></span>COMM\_GATEWAY\_TYPE\_

COMM\_GATEWAY\_TYPE\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Used for communication channels where the corresponding hardware support wake-up

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

165 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

TC10 specification.

ACTIVE **Range** –

<span id="page-164-3"></span>PASSIVE

**Default value** [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-164-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_ComM\_00842] Parameter Name** ComMPncGatewayType

**Type** EcucEnumerationParamDef

**Parent Container** [ComMChannel](#page-160-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ComMChannel](#page-160-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_ComM\_00898]**

**Type** EcucBooleanParamDef

**Parameter Name** ComMWakeupSleepRequestEnabled

Ethernet.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_ComM\_00894] Parameter Name** ComMChannelPartitionRef

**Type** Reference to EcucPartition

**Description** Reference to EcucPartition, where the according ComMChannel is assigned to.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-165-1"></span><span id="page-165-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[ComMNetworkManagement](#page-167-11) 1 This container contains the configuration parameters of the

[ComMUserPerChannel](#page-169-2) 0..255 This container contains a list of identifiers that are needed to

**[SWS\_ComM\_00690]** dConfiguration parameter [ComMNoCom](#page-162-0) (see [\[ECUC\\_ComM\\_00571\]](#page-162-1)) need not to be evaluated in case [ComMModeLimita](#page-153-4)[tionEnabled](#page-153-4) = FALSE = Disabled (see [\[ECUC\\_ComM\\_00560\]](#page-153-5)) thus it can be

166 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Description** Represents the reference between a ComMChannel with role managing channel and a ComMChannel with role managed channel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

networkmanagement.

refer to a user in the system which is linked to a channel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [ComMChannel](#page-160-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMChannel](#page-160-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_ComM\_00893] Parameter Name** ComMManageReference

**Type** Reference to [ComMChannel](#page-160-1)

**Container Name Multiplicity Scope / Dependency**

removed in that case to reduce/optimize the configuration.c*()*

**Multiplicity Configuration Class**

**Value Configuration Class**

COMM\_BUS\_TYPE\_CAN: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_FR: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_INTERNAL: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_LIN: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_ETH: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_CDD: EcucEnumerationLiteralDef

ComMCDDBusPrefix: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+destination

COMM\_GATEWAY\_TYPE\_ACTIVE: EcucEnumerationLiteralDef

ComMDynamicPncToChannelMappingEnabled: EcucBooleanParamDef

> COMM\_GATEWAY\_TYPE\_PASSIVE: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComMWakeupSleepRequestEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> ComMNoWakeup: EcucBooleanParamDef defaultValue = false

ComMMainFunctionPeriod: EcucFloatParamDef

> ComMChannelId: EcucIntegerParamDef

ComMBusType: EcucEnumerationParamDef

+literal

+literal

+literal

+literal

+literal

+literal

max = INF min = 0 defaultValue = 0.020

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

+reference

+parameter

ComMNoCom: EcucBooleanParamDef defaultValue = false

ComMFullCommRequestNotificationEnabled: EcucBooleanParamDef

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

ComMNoWakeUpInhibitionNvmStorage: EcucBooleanParamDef

defaultValue = false

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

ComMPncGatewayType: EcucEnumerationParamDef defaultValue = COMM\_GATEWAY\_TYPE\_ACTIVE

**Figure 10.4: Configuration ComMChannel**

167 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComMChannelPartitionRef: EcucReferenceDef

<span id="page-167-0"></span>**10.2.6 ComMNetworkManagement**

**Parent Container** [ComMChannel](#page-160-1)

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 255] **Default value** 10 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** [FULL](#page-167-1) **Post-Build Variant Value** false

**Range**

**SWS Item [ECUC\_ComM\_00568] Parameter Name** ComMNmVariant

**Parent Container** [ComMNetworkManagement](#page-167-11)

**Type** EcucEnumerationParamDef

**Description** Defines the functionality of the networkmanagement.

**SWS Item [ECUC\_ComM\_00607] Container Name** ComMNetworkManagement

**SWS Item [ECUC\_ComM\_00606] Parameter Name** ComMNmLightTimeout **Parent Container** [ComMNetworkManagement](#page-167-11)

**Type** EcucFloatParamDef

**Description** This container contains the configuration parameters of the networkmanagement.

**Description** Defines the timeout (in seconds) after COMM\_FULL\_COMMUNICATION sub-state

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Shall be harmonized with NM configuration.

<span id="page-167-3"></span>NONE No NM available

5

168 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-167-5"></span><span id="page-167-4"></span>dependency: Only used if ComMNmVariant is configured as ComMLight

<span id="page-167-1"></span>FULL AUTOSAR NM is available (default).

<span id="page-167-8"></span><span id="page-167-6"></span>PASSIVE AUTOSAR NM running in passive mode available. SLAVE\_ACTIVE No NM is available. This is used for e.g. LIN slaves.

<span id="page-167-2"></span>LIGHT No AUTOSAR NM is available, but functionality

<span id="page-167-7"></span>SLAVE\_PASSIVE No NM is available. This used for e.g. Ethernet

compliant hardware.

to shut down a channel.

communication channels with OA TC10

less or equal to 255.0.

<span id="page-167-11"></span><span id="page-167-10"></span><span id="page-167-9"></span>COMM\_FULL\_COM\_READY\_SLEEP is left. The range shall be greater than 0.0 and

4

**Link time** –

**Post-build time** –

<span id="page-168-1"></span><span id="page-168-0"></span>Variant shall be FULL for managing channels.

**Description** If this parameter equals true, then Nm shall be requested again by calling Nm\_Network

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

169 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

MNmVariant is FULL.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_ComM\_00886] Parameter Name** ComMPncNmRequest **Parent Container** [ComMNetworkManagement](#page-167-11)

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

dependency: ComMNmVariant shall be NONE if ComMBusType = COMM\_BUS\_ TYPE\_INTERNAL. ComMNmVariant shall be LIGHT for managed channels. ComMNm

Request under either the following conditions: - every time a FULL Communication is requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED -

dependency: It shall only be possible to set ComMPncNmRequest to TRUE, if Com

if a shutdown for a PNC coincides with a PNC request of the same PNC

NONE: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

LIGHT: EcucEnumerationLiteralDef

PASSIVE: EcucEnumerationLiteralDef

FULL: EcucEnumerationLiteralDef

SLAVE\_ACTIVE: EcucEnumerationLiteralDef

SLAVE\_PASSIVE: EcucEnumerationLiteralDef

ComMNmVariant: EcucEnumerationParamDef defaultValue = FULL

ComMNmLightTimeout: EcucFloatParamDef

<span id="page-169-2"></span>ComMPncNmRequest: EcucBooleanParamDef defaultValue = false

**Figure 10.5: Configuration ComMNetworkManagement**

**Description** This container contains a list of identifiers that are needed to refer to a user in the system which is linked to a channel.

<span id="page-169-1"></span>ImplementationType: COMM\_UserHandleType

5

170 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Description** Reference to the ComMUser that corresponds to this channel user.

**Value Configuration Class Pre-compile time** X All Variants

max = 255 min = 0 defaultValue = 10 upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter

+parameter

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

<span id="page-169-0"></span>**10.2.7 ComMUserPerChannel**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item [ECUC\_ComM\_00657] Container Name** ComMUserPerChannel **Parent Container** [ComMChannel](#page-160-1)

**SWS Item [ECUC\_ComM\_00658] Parameter Name** ComMUserChannel **Parent Container** [ComMUserPerChannel](#page-169-2)

**Type** Reference to [ComMUser](#page-158-2)

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

ComMUserPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

+reference

+destination

4

ComMUser: EcucParamConfContainerDef

ComMChannelPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

**Figure 10.6: Configuration ComMUserPerChannel and ComUserPerPNC**

**Description** This container contains the configuration of the partial network cluster (PNC).

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-170-1"></span>5

171 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

+reference

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

lowerMultiplicity = 0 upperMultiplicity = 65535

+destination

ComMUserChannel: EcucReferenceDef

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

+reference

+subContainer

<span id="page-170-0"></span>**10.2.8 ComMPnc**

**Configuration Parameters**

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

**SWS Item [ECUC\_ComM\_00843]**

**SWS Item [ECUC\_ComM\_00874]**

**Description** Partial network cluster identification number.

**Container Name** ComMPnc **Parent Container** [ComMConfigSet](#page-157-1)

**Parameter Name** ComMPncId **Parent Container** [ComMPnc](#page-170-2)

**Multiplicity** 1

**Range** 8 .. 511 **Default value** –

<span id="page-170-2"></span>+destination

**No Included Containers**

4

**Description** Used for PNCs where a requested PNC shall report an active communication request

used e.g. for Ethernet Switch port group switching.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-171-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-171-1"></span>**Post-build time** –

<span id="page-171-0"></span>ImplementationType: NetworkHandleType

**Link time** –

**Link time** –

<span id="page-171-2"></span>5

172 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Description** Reference to the ComMChannel that is required for this PNC.

towards the BswM. The BswM forward the active communication request to the lower layer communication channels where the used hardware support wake-up and/or sleep request capability on the network, e.g. OA TC10 compatible PHYs for Ethernet. This is

**Link time** –

**Post-build time** –

withAuto = true

**Parameter Name** ComMPncWakeupSleepRequestEnabled

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ComMPnc](#page-170-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMPnc](#page-170-2)

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComMPnc](#page-170-2)

**SWS Item [ECUC\_ComM\_00900] Parameter Name** ComMChannelPerTxOnlyPnc

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_ComM\_00880] Parameter Name** ComMChannelPerPnc

**Type** Reference to [ComMChannel](#page-160-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_ComM\_00899]**

**Type** EcucBooleanParamDef

**Value Configuration Class**

4 **Description** Reference to the ComMChannel that is required for this PNC. This PNC is considered

ImplementationType: NetworkHandleType

**Link time** –

**Link time** –

**Description** Reference to the PortGroups that correspond to this PNC. Note: This is only for

**Post-build time** –

<span id="page-172-0"></span>**Post-build time** –

ImplementationType: COMM\_UserHandleType

**Link time** –

**Link time** –

5

173 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Description** Reference to the ComMUsers that correspond to this PNC.

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComMPnc](#page-170-2)

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_ComM\_00876] Parameter Name** ComMUserPerPnc **Parent Container** [ComMPnc](#page-170-2)

**Type** Reference to [ComMUser](#page-158-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_ComM\_00891]**

**Parameter Name** ComMPncEthIfSwitchPortGroupRef

documentation.

**Type** Symbolic name reference to EthIfSwitchPortGroup

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** Reference to [ComMChannel](#page-160-1)

to be only transmitted on this channel as internal PNC request.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMPncGatewayType: EcucEnumerationParamDef defaultValue = COMM\_GATEWAY\_TYPE\_ACTIVE

+parameter

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

4

ComMPncId: EcucIntegerParamDef

ComMChannelPerTxOnlyPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

ComMChannelPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

ComMPncEthIfSwitchPortGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255 requiresSymbolicNameValue = true

ComMPncWakeupSleepRequestEnabled: EcucBooleanParamDef

**Figure 10.7: Configuration ComMPnc**

<span id="page-173-1"></span>**[SWS\_ComM\_00418]** dThe version information in the module header and source files shall be validated and consistent (e.g. by comparing the version information in the module header and source files with a pre-processor macro).c*[\(SRS\\_BSW\\_00004\)](#page-21-17)*

174 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-173-0"></span>**10.3 Published Information**

+reference

min = 8 max = 511 withAuto = true symbolicNameValue = true

+reference

+reference

+parameter

**Scope / Dependency** scope: local

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

**No Included Containers**

<span id="page-174-0"></span>**A Not applicable requirements**

**[SWS\_ComM\_NA\_00499]** dThese requirements are not applicable to this specification.c*(SRS\_ModeMgm\_09277, SRS\_ModeMgm\_09276, SRS\_ModeMgm\_- 09275, SRS\_ModeMgm\_09274, SRS\_ModeMgm\_09272, SRS\_ModeMgm\_- 09271, SRS\_ModeMgm\_09264, SRS\_ModeMgm\_09255, SRS\_ModeMgm\_- 09254, SRS\_ModeMgm\_09253, SRS\_ModeMgm\_09245, SRS\_ModeMgm\_- 09244, SRS\_ModeMgm\_09241, SRS\_ModeMgm\_09240, SRS\_ModeMgm\_- 09239, SRS\_ModeMgm\_09238, SRS\_ModeMgm\_09237, SRS\_ModeMgm\_- 09236, SRS\_ModeMgm\_09235, SRS\_ModeMgm\_09234, SRS\_ModeMgm\_- 09233, SRS\_ModeMgm\_09232, SRS\_ModeMgm\_09231, SRS\_ModeMgm\_- 09230, SRS\_ModeMgm\_09229, SRS\_ModeMgm\_09228, SRS\_ModeMgm\_- 09226, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09223, SRS\_ModeMgm\_- 09222, SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09220, SRS\_ModeMgm\_- 09199, SRS\_ModeMgm\_09194, SRS\_ModeMgm\_09190, SRS\_ModeMgm\_- 09189, SRS\_ModeMgm\_09188, SRS\_ModeMgm\_09187, SRS\_ModeMgm\_- 09186, SRS\_ModeMgm\_09185, SRS\_ModeMgm\_09184, SRS\_ModeMgm\_- 09183, SRS\_ModeMgm\_09182, SRS\_ModeMgm\_09180, SRS\_ModeMgm\_- 09179, SRS\_ModeMgm\_09178, SRS\_ModeMgm\_09177, SRS\_ModeMgm\_- 09176, SRS\_ModeMgm\_09175, SRS\_ModeMgm\_09174, SRS\_ModeMgm\_- 09173, SRS\_ModeMgm\_09169, SRS\_ModeMgm\_09166, SRS\_ModeMgm\_- 09165, SRS\_ModeMgm\_09164, SRS\_ModeMgm\_09163, SRS\_ModeMgm\_- 09162, SRS\_ModeMgm\_09161, SRS\_ModeMgm\_09160, SRS\_ModeMgm\_- 09159, SRS\_ModeMgm\_09158, SRS\_ModeMgm\_09147, SRS\_ModeMgm\_- 09146, SRS\_ModeMgm\_09145, SRS\_ModeMgm\_09143, SRS\_ModeMgm\_- 09141, SRS\_ModeMgm\_09136, SRS\_ModeMgm\_09128, SRS\_ModeMgm\_- 09127, SRS\_ModeMgm\_09126, SRS\_ModeMgm\_09125, SRS\_ModeMgm\_- 09122, SRS\_ModeMgm\_09120, SRS\_ModeMgm\_09119, SRS\_ModeMgm\_- 09118, SRS\_ModeMgm\_09116, SRS\_ModeMgm\_09115, SRS\_ModeMgm\_- 09114, SRS\_ModeMgm\_09113, SRS\_ModeMgm\_09112, SRS\_ModeMgm\_- 09110, SRS\_ModeMgm\_09109, SRS\_ModeMgm\_09107, SRS\_ModeMgm\_- 09106, SRS\_ModeMgm\_09104, SRS\_ModeMgm\_09102, SRS\_ModeMgm\_- 09101, SRS\_ModeMgm\_09100, SRS\_ModeMgm\_09098, SRS\_ModeMgm\_09097, SRS\_ModeMgm\_09072, SRS\_ModeMgm\_09028, SRS\_ModeMgm\_09017, SRS\_- ModeMgm\_09009, SRS\_ModeMgm\_09001, SRS\_BSW\_00494, SRS\_BSW\_00492, SRS\_BSW\_00490, SRS\_BSW\_00487, SRS\_BSW\_00486, SRS\_BSW\_00485, SRS\_BSW\_00483, SRS\_BSW\_00482, SRS\_BSW\_00481, SRS\_BSW\_00480, SRS\_BSW\_00479, SRS\_BSW\_00478, SRS\_BSW\_00473, SRS\_BSW\_00472, SRS\_BSW\_00471, SRS\_BSW\_00470, SRS\_BSW\_00469, SRS\_BSW\_00172, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00330, SRS\_BSW\_00345, SRS\_BSW\_00350, SRS\_BSW\_00351, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00399, SRS\_BSW\_00401, SRS\_BSW\_00403, SRS\_BSW\_00419, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458,*

175 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00466, SRS\_ModeMgm\_09281, SRS\_BSW\_00005, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00341, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00353, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_00398, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432,*

*SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439)*

176 of 176 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager