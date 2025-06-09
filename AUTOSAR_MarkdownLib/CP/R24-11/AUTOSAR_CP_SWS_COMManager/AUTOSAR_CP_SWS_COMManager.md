• Introduced validation findings of concept "ReworkOfPNCrelatedComMandNM

• Harmonized names of possible erros at

• Introduced validation findings of concept "ReworkOfPNCrelatedComMandNM

• Introduced validation findings of concept "ReworkOfPNCrelatedComMandNM

• Introduced validation findings of concept

• Removed obsolete marked requirements

"ReworkOfPNCrelatedComMandNM

"EthernetWakeOnDataLine (part1)"

handling (part1/part2)" and

handling (part2)

service interfaces

handling (part2)"

handling (part2)"

"VNSM (part1)"

of concept

5

1 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• Document structure rework

• Minor bug fixes

<span id="page-0-0"></span>**Document Title** Specification of Communication Manager

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 79

synchronize the PNC status with Nm and set the usage of ComSignals to obsolete

• Introduced ComMChannelPerTxOnlyPnc to support transmission-only PNCs

• Set requirements to valid which relates to forward an wake up request if an PNC

• Re-worked the service interfaces to support the Pn learning phase

• Added optional feature for dynamic

• Added optional handling to transfer kind of communication request (either active

ComM\_GetCurrentComMode, to obtain

according the assignment of managed

• Introduce handling of PNC coordinator if serval ComM channels have the same

PncGatewayTypeEnum is set to "none."

• Changed Document Status from Final to

• Introduce "managing" and "managed"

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

published

completely

5

2 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComMUser

• Introduced dedicated APIs to

is actively requested

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

• Clarification regarding communication inhibition and bus wake up inhibition

• Added the possiblity to switch ehternet switch ports according to ComM channel

• Added the wake up handling in case of a ECU which is controlling a Ethernet

• Chapter added to explain partial network

• Release of PNC related FULL\_COM request already upon leaving

• Max. number of supported PNCs by

• ComM supports VariantPostBuild

• Introduced modeling of Service

• Removed chapter(s) on change

• Restrictions for PNCs with

Interfaces in Chapt. [8](#page-108-0)

instead of VariantPostBuildSelectable

ComMChannels of ComMNmVariant

• Repair the reset after forcing NO\_COM

request / release

• Minor corrections

• Minor corrections

PNC\_REQUESTED

• Several clarifications

• Minor corrections

ComM now 56

"PASSIVE"

Feature

5

3 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• Editorial changes

documentation

usecase

switch and using PNCs.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• ComM allows configuration of arbitrary

• Nm Variant Passive not configurable on

bus names for Bus SMs

UserData bits specified

(ComM901)

reporting

NM added

removed

(DCM)

• Production error

individual channels anymore

• Assignment of ComMPncId to Nm

• Improved/Corrected illustration of start-up sequences (chap [9\)](#page-165-0)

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

• Partial Network Cluster Management

4

Administration

Administration

Administration

Administration

Administration

5

4 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

2013-03-15 4.1.1 AUTOSAR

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

5 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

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

6 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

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

[6 Requirements Tracing](#page-22-0) 23

[7 Functional specification](#page-27-0) 28

[7.1 Partial Network Cluster Management](#page-29-0) . . . . . . . . . . . . . . . . . . . 30 [7.1.1 Overview](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.2 Partial Network Cluster Management Functionality](#page-30-1) . . . . . . 31 [7.1.3 ComM PNC state machine](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [7.1.3.1 Behavior in PNC main state](#page-35-0) COMM\_PNC\_NO\_COMMU-

[7.1.3.2 On entry of PNC main state](#page-37-0) COMM\_PNC\_NO\_COMMU-

[7.1.3.3 Behavior in PNC main state](#page-37-1) COMM\_PNC\_FULL\_COM-

[7.1.3.8 On entry of PNC sub state](#page-46-0) COMM\_PNC\_PREPARE\_-

7 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[7.1.3.4 On entry of PNC sub state](#page-38-0) COMM\_PNC\_REQUESTED 39 [7.1.3.5 Behavior in PNC sub state](#page-39-0) COMM\_PNC\_REQUESTED 40 [7.1.3.6 On entry PNC sub state](#page-45-0) COMM\_PNC\_READY\_SLEEP 46 [7.1.3.7 Behavior in PNC sub state](#page-45-1) COMM\_PNC\_READY\_SLEEP 46

[NICATION](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36

NICATION [from PowerOff](#page-37-0) . . . . . . . . . . . . . . . 38

[MUNICATION](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . 38

[SLEEP](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[3.1 Input documents & related standards and norms](#page-15-1) . . . . . . . . . . . . 16 [3.2 Related specification](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Limitations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2 Applicability to car domains](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18

[5.1 File structure](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2 AUTOSAR Runtime Environment \(RTE\)](#page-18-2) . . . . . . . . . . . . . . . . . 19 [5.3 ECU State Manager \(EcuM\)](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.4 Basic Software Mode Manager \(BswM\)](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [5.5 NVRAM Manager](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6 Diagnostic Communication Manager \(DCM\)](#page-19-3) . . . . . . . . . . . . . . . 20 [5.7 LIN State Manager](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.8 CAN State Manager](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.9 FlexRay State Manager](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.10 Ethernet State Manager](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.11 Network Management \(NM\)](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.12 Default Error Tracer \(DET\)](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22

**Contents**

[7.1.3.9 Behavior in PNC sub state](#page-47-0) COMM\_PNC\_PREPARE\_-

[7.1.4 PNC Gateway](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.1.4.1 Support for not coordinated PNCs assigned to multi-](#page-49-0)

[7.2 ComM channel state machine](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [7.2.1 ComM managed and managing channels](#page-67-0) . . . . . . . . . . . 68 7.2.2 Behavior in state [COMM\\_NO\\_COMMUNICATION](#page-68-0) . . . . . . . . 69 7.2.2.1 [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-69-0) sub-state . 70 7.2.2.2 [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-71-0) sub-state . . . 72 7.2.3 Behavior in state [COMM\\_SILENT\\_COMMUNICATION](#page-72-0) . . . . . 73 7.2.4 Behavior in state [COMM\\_FULL\\_COMMUNICATION](#page-73-0) . . . . . . . 74 7.2.4.1 [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-75-0) sub-state 76 7.2.4.2 [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-78-0) sub-state . . . . . 79

[7.3 ComM User to PNC Relations](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . 81 [7.4 Extended functionality](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [7.4.1 Communication inhibition](#page-83-1) . . . . . . . . . . . . . . . . . . . . 84 [7.4.1.1 Bus wake up inhibition](#page-85-0) . . . . . . . . . . . . . . . . . 86 7.4.1.2 Limit to [COMM\\_NO\\_COMMUNICATION](#page-87-0) mode . . . . . 88

[7.5 Bus communication management](#page-88-0) . . . . . . . . . . . . . . . . . . . . . 89 [7.6 Network management dependencies](#page-89-0) . . . . . . . . . . . . . . . . . . . 90 [7.7 Bus error management](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [7.7.1 Network Start Indication](#page-90-1) . . . . . . . . . . . . . . . . . . . . . 91 [7.8 Test support requirements](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . 92 [7.8.1 Inhibited Full Communication Request Counter](#page-91-1) . . . . . . . . 92 [7.9 Error Classification](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [7.9.1 Development Errors](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . 93 [7.9.2 Runtime Errors](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [7.9.3 Production Errors](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . 94 [7.9.4 Extended Production Errors](#page-93-2) . . . . . . . . . . . . . . . . . . . 94 [7.10 Communication Manager Module Services](#page-93-3) . . . . . . . . . . . . . . . . 94 [7.10.1 Architecture](#page-93-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [7.10.2 Use Cases](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [7.10.2.1 SW-Cs does not care about the ComM module at all](#page-94-1) 95

8 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[7.1.4.2 Active PNC Gateway](#page-50-0) . . . . . . . . . . . . . . . . . . 51 [7.1.4.3 Passive PNC Gateway](#page-50-1) . . . . . . . . . . . . . . . . . 51 [7.1.4.4 Synchronized PNC shutdown](#page-51-0) . . . . . . . . . . . . . 52 [7.1.4.5 Support for multiple top-level PNC coordinators](#page-53-0) . . . 54 [7.1.5 Dynamic PNC-to-channel-mapping \(optional\)](#page-56-0) . . . . . . . . . 57 [7.1.5.1 Update PNC-to-channel-mapping](#page-58-0) . . . . . . . . . . . 59 [7.1.5.2 PNC Membership Forwarding](#page-58-1) . . . . . . . . . . . . . 59 [7.1.6 Partial Networking Configuration Hints](#page-59-0) . . . . . . . . . . . . . 60 [7.1.6.1 Bi-directional PNC handling](#page-59-1) . . . . . . . . . . . . . . 60 [7.1.6.2 Uni-directional PNC handling](#page-59-2) . . . . . . . . . . . . . 60 [7.1.6.3 Transmission only PNC handling](#page-60-0) . . . . . . . . . . . 61

[SLEEP](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[ple channels](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . 50

[7.10.2.2 SW-Cs only cares about the state of its communica-](#page-94-2)

[7.10.2.3 SW-Cs explicitly wants to take influence on its com-](#page-96-0)

[7.10.2.4 SW-C wants to interact directly with physical chan-](#page-97-0)

[7.10.3 Specification of Ports and Port Interfaces](#page-98-0) . . . . . . . . . . . 99 [7.10.3.1 Types used by the interfaces](#page-98-1) . . . . . . . . . . . . . 99 [7.10.3.2 Ports and Port Interface for User Requests](#page-98-2) . . . . . 99

[7.10.3.3 Ports and Port Interfaces for the current mode of the](#page-99-0)

[7.10.3.4 Ports and Port Interfaces for the ComM users cur-](#page-100-0)

[7.10.3.7 Ports and Port Interface for interface Channel Limi-](#page-102-0)

[7.10.3.8 Definition of the Service of the Communication Man-](#page-102-1)

[7.10.4 Runnables and Entry points](#page-104-0) . . . . . . . . . . . . . . . . . . . 105 [7.10.4.1 Internal behaviour](#page-104-1) . . . . . . . . . . . . . . . . . . . 105

[7.10.4.2 Header file to be included by the Communication](#page-106-0)

[7.11 Multicore Distribution](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [7.12 Non functional requirements](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . 108 [7.13 Security Events](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108

[8 API specification](#page-108-0) 109

9 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[8.1 Imported types](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [8.1.1 Standard types](#page-108-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [8.2 Type definitions](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [8.2.1 ComM\\_InitStatusType](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . 110 [8.2.2 ComM\\_PncModeType](#page-109-2) . . . . . . . . . . . . . . . . . . . . . . 110 [8.2.3 ComM\\_StateType](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.2.4 ComM\\_ConfigType](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . . 111 [8.3 Function definitions](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.3.1 ComM\\_Init](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.3.2 ComM\\_DeInit](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [8.3.3 ComM\\_GetStatus](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.3.4 ComM\\_GetInhibitionStatus](#page-114-1) . . . . . . . . . . . . . . . . . . . 115 [8.3.5 ComM\\_RequestComMode](#page-115-0) . . . . . . . . . . . . . . . . . . . 116 [8.3.6 ComM\\_GetMaxComMode](#page-116-0) . . . . . . . . . . . . . . . . . . . 117 [8.3.7 ComM\\_GetRequestedComMode](#page-117-0) . . . . . . . . . . . . . . . . 118 [8.3.8 ComM\\_GetCurrentComMode](#page-118-0) . . . . . . . . . . . . . . . . . . 119 [8.3.9 ComM\\_GetCurrentPNCComMode](#page-119-0) . . . . . . . . . . . . . . . 120 [8.3.10 ComM\\_GetPncToChannelMapping](#page-120-0) . . . . . . . . . . . . . . 121

[7.10.3.5 Ports and Port Interface for ECU Mode Limitation](#page-101-0) . . 102 [7.10.3.6 Ports and Port Interface for Channel Wake up](#page-101-1) . . . . 102

[tion system](#page-94-2) . . . . . . . . . . . . . . . . . . . . . . . 95

[munication state](#page-96-0) . . . . . . . . . . . . . . . . . . . . 97

[nels activate ECU Mode Limitation](#page-97-0) . . . . . . . . . . 98

[Communication Manager Module](#page-99-0) . . . . . . . . . . . 100

rently requesting [COMM\\_FULL\\_COMMUNICATION](#page-100-0) . . 101

[tation](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 103

[ager Module](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . 103

[Manager Module](#page-106-0) . . . . . . . . . . . . . . . . . . . . 107

[8.3.11 ComM\\_UpdatePncToChannelMapping](#page-122-0) . . . . . . . . . . . . 123 [8.3.12 ComM\\_ResetPncToChannelMapping](#page-123-0) . . . . . . . . . . . . . 124 [8.3.13 ComM\\_PnLearningRequest](#page-124-0) . . . . . . . . . . . . . . . . . . 125 [8.3.14 ComM\\_UpdatePncMembership](#page-126-0) . . . . . . . . . . . . . . . . 127 [8.3.15 ComM\\_PreventWakeUp](#page-127-0) . . . . . . . . . . . . . . . . . . . . . 128 [8.3.16 ComM\\_LimitChannelToNoComMode](#page-128-0) . . . . . . . . . . . . . 129 [8.3.17 ComM\\_LimitECUToNoComMode](#page-129-0) . . . . . . . . . . . . . . . 130 [8.3.18 ComM\\_ReadInhibitCounter](#page-130-0) . . . . . . . . . . . . . . . . . . . 131 [8.3.19 ComM\\_ResetInhibitCounter](#page-130-1) . . . . . . . . . . . . . . . . . . 131 [8.3.20 ComM\\_SetECUGroupClassification](#page-131-0) . . . . . . . . . . . . . . 132 [8.3.21 ComM\\_GetVersionInfo](#page-132-0) . . . . . . . . . . . . . . . . . . . . . 133 [8.4 Callback notifications](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [8.4.1 AUTOSAR Network Management Interface](#page-133-0) . . . . . . . . . . 134 [8.4.1.1 ComM\\_Nm\\_NetworkStartIndication](#page-133-1) . . . . . . . . . 134 [8.4.1.2 ComM\\_Nm\\_NetworkMode](#page-133-2) . . . . . . . . . . . . . . . 134 [8.4.1.3 ComM\\_Nm\\_PrepareBusSleepMode](#page-134-0) . . . . . . . . . 135 [8.4.1.4 ComM\\_Nm\\_BusSleepMode](#page-134-1) . . . . . . . . . . . . . . 135 [8.4.1.5 ComM\\_Nm\\_RestartIndication](#page-135-0) . . . . . . . . . . . . . 136 [8.4.1.6 ComM\\_Nm\\_RepeatMessageLeftIndication](#page-135-1) . . . . . 136 [8.4.1.7 ComM\\_Nm\\_PncLearningBitIndication](#page-136-0) . . . . . . . . 137 [8.4.1.8 ComM\\_Nm\\_ForwardSynchronizedPncShutdown](#page-136-1) . . 137 [8.4.1.9 ComM\\_Nm\\_UpdateEIRA](#page-137-0) . . . . . . . . . . . . . . . 138 [8.4.1.10 ComM\\_Nm\\_UpdateERA](#page-138-0) . . . . . . . . . . . . . . . . 139 [8.4.2 AUTOSAR Diagnostic Communication Manager Interface](#page-138-1) . . 139 [8.4.2.1 ComM\\_DCM\\_ActiveDiagnostic](#page-138-2) . . . . . . . . . . . . 139 [8.4.2.2 ComM\\_DCM\\_InactiveDiagnostic](#page-139-0) . . . . . . . . . . . 140 [8.4.3 AUTOSAR ECU State Manager Interface](#page-139-1) . . . . . . . . . . . 140 [8.4.3.1 ComM\\_EcuM\\_WakeUpIndication](#page-139-2) . . . . . . . . . . . 140 [8.4.3.2 ComM\\_EcuM\\_PNCWakeUpIndication](#page-140-0) . . . . . . . . 141

[8.4.4 AUTOSAR ECU State Manager and Basic Software Mode](#page-141-0)

[8.5 Scheduled functions](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [8.5.1 ComM\\_MainFunction](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . 144 [8.6 Expected interfaces](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 144 [8.6.1 Mandatory interfaces](#page-143-2) . . . . . . . . . . . . . . . . . . . . . . 144 [8.6.1.1 AUTOSAR NVRAM Manager module](#page-144-0) . . . . . . . . . 145 [8.6.1.2 AUTOSAR Bus State Manager](#page-145-0) . . . . . . . . . . . . 146 [8.6.1.3 AUTOSAR Network Management Interface](#page-146-0) . . . . . 147

[8.6.1.4 AUTOSAR Diagnostic Communication Manager](#page-146-1)

[8.6.1.5 AUTOSAR RTE interface provided by RTE to ComM](#page-146-2)

10 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[Module](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . . 147

[for the SW-C](#page-146-2) . . . . . . . . . . . . . . . . . . . . . . 147

[Manager Interface](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . 142

[8.4.4.1 ComM\\_CommunicationAllowed](#page-141-1) . . . . . . . . . . . . 142 [8.4.5 Bus State Manager Interface](#page-141-2) . . . . . . . . . . . . . . . . . . 142 [8.4.5.1 ComM\\_BusSM\\_ModeIndication](#page-141-3) . . . . . . . . . . . . 142 [8.4.5.2 ComM\\_BusSM\\_BusSleepMode](#page-142-0) . . . . . . . . . . . . 143

[8.6.1.6 Basic Software Mode Manager \(BswM\)](#page-148-0) . . . . . . . 149 [8.6.2 Optional interfaces](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . . 149 [8.6.3 Configurable interfaces](#page-149-0) . . . . . . . . . . . . . . . . . . . . . 150 [8.7 Service Interfaces](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [8.7.1 Sender-Receiver-Interfaces](#page-149-2) . . . . . . . . . . . . . . . . . . . 150 [8.7.1.1 ComM\\_CurrentChannelRequest](#page-149-3) . . . . . . . . . . . 150 [8.7.2 Client-Server-Interfaces](#page-149-4) . . . . . . . . . . . . . . . . . . . . . 150 [8.7.2.1 ComM\\_ChannelLimitation](#page-149-5) . . . . . . . . . . . . . . . 150 [8.7.2.2 ComM\\_ChannelWakeup](#page-150-0) . . . . . . . . . . . . . . . . 151 [8.7.2.3 ComM\\_ECUModeLimitation](#page-151-0) . . . . . . . . . . . . . . 152 [8.7.2.4 ComM\\_UserRequest](#page-152-0) . . . . . . . . . . . . . . . . . . 153 [8.7.2.5 ComM\\_PncToChannelMapping](#page-154-0) . . . . . . . . . . . . 155 [8.7.2.6 ComM\\_DynamicPncToChannelMapping](#page-156-0) . . . . . . . 157 [8.7.3 Mode-Switch-Interfaces](#page-157-0) . . . . . . . . . . . . . . . . . . . . . 158 [8.7.3.1 ComM\\_CurrentMode](#page-157-1) . . . . . . . . . . . . . . . . . . 158 [8.7.4 Implementation Data Types](#page-158-0) . . . . . . . . . . . . . . . . . . . 159 [8.7.4.1 ComM\\_InhibitionStatusType](#page-158-1) . . . . . . . . . . . . . . 159 [8.7.4.2 ComM\\_ModeType](#page-158-2) . . . . . . . . . . . . . . . . . . . 159 [8.7.4.3 ComM\\_UserHandleType](#page-159-0) . . . . . . . . . . . . . . . . 160 [8.7.4.4 ComM\\_UserHandleArrayType](#page-159-1) . . . . . . . . . . . . . 160 [8.7.4.5 ComM\\_UserHandleSubArrayType](#page-160-0) . . . . . . . . . . 161 [8.7.5 Ports](#page-160-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [8.7.5.1 ComM\\_CL](#page-160-2) . . . . . . . . . . . . . . . . . . . . . . . . 161 [8.7.5.2 ComM\\_CR](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . 162 [8.7.5.3 ComM\\_CW](#page-161-1) . . . . . . . . . . . . . . . . . . . . . . . 162 [8.7.5.4 ComM\\_modeLimitation](#page-162-0) . . . . . . . . . . . . . . . . 163 [8.7.5.5 ComM\\_UM](#page-162-1) . . . . . . . . . . . . . . . . . . . . . . . 163 [8.7.5.6 ComM\\_UR](#page-162-2) . . . . . . . . . . . . . . . . . . . . . . . 163 [8.7.5.7 ComM\\_PncToChannelMapping](#page-163-0) . . . . . . . . . . . . 164 [8.7.5.8 ComM\\_DynamicPncToChannelMapping](#page-163-1) . . . . . . . 164 [8.7.6 ModeDeclarationGroups](#page-163-2) . . . . . . . . . . . . . . . . . . . . 164 [8.7.6.1 ComMMode](#page-163-3) . . . . . . . . . . . . . . . . . . . . . . . 164

[9 Sequence diagrams](#page-165-0) 166

[10 Configuration specification](#page-174-0) 175

11 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[10.1 How to read this chapter](#page-174-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [10.2 Containers and configuration parameters](#page-174-2) . . . . . . . . . . . . . . . . . 175 [10.2.1 ComM](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [10.2.2 ComMGeneral](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [10.2.3 ComMConfigSet](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . . 186 [10.2.4 ComMUser](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188

[9.1 Transmission and Reception start \(CAN\)](#page-165-1) . . . . . . . . . . . . . . . . . 166 [9.2 Passive Wake-up \(CAN\)](#page-165-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [9.3 Network shutdown \(CAN\)](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . . . . 168 [9.4 Communication request](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [9.5 Synchronized PNC shutdown](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . 171

[10.2.5 ComMChannel](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 189 [10.2.6 ComMNetworkManagement](#page-197-0) . . . . . . . . . . . . . . . . . . 198 [10.2.7 ComMUserPerChannel](#page-199-0) . . . . . . . . . . . . . . . . . . . . . 200 [10.2.8 ComMPnc](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 202 [10.3 Published Information](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 206

[lease R22-11](#page-207-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 208

[lease R23-11](#page-207-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 208 [B.2.1 Added Specification Items in R23-11](#page-207-3) . . . . . . . . . . . . . . 208 [B.2.2 Changed Specification Items in R23-11](#page-209-0) . . . . . . . . . . . . 210 [B.2.3 Deleted Specification Items in R23-11](#page-209-1) . . . . . . . . . . . . . 210 [B.2.4 Added Constraints in R23-11](#page-209-2) . . . . . . . . . . . . . . . . . . 210 [B.2.5 Changed Constraints in R23-11](#page-210-0) . . . . . . . . . . . . . . . . 211 [B.2.6 Deleted Constraints in R23-11](#page-210-1) . . . . . . . . . . . . . . . . . 211

[lease R24-11](#page-210-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 211 [B.3.1 Added Specification Items in R24-11](#page-210-3) . . . . . . . . . . . . . . 211 [B.3.2 Changed Specification Items in R24-11](#page-210-4) . . . . . . . . . . . . 211 [B.3.3 Deleted Specification Items in R24-11](#page-211-0) . . . . . . . . . . . . . 212 [B.3.4 Added Constraints in R24-11](#page-211-1) . . . . . . . . . . . . . . . . . . 212 [B.3.5 Changed Constraints in R24-11](#page-211-2) . . . . . . . . . . . . . . . . 212 [B.3.6 Deleted Constraints in R24-11](#page-211-3) . . . . . . . . . . . . . . . . . 212

[A Not applicable requirements](#page-206-0) 207

[B Change history of AUTOSAR traceable items](#page-207-0) 208

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-207-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-207-2)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-210-2)

12 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-12-0"></span>**1 Introduction and functional overview**

communication access requests.

the communication bus.

The purpose of the ComM module is:

simplified network management handling.

wake up the bus with a so called wake-up pattern.

a channel state machine for every channel.

nication' mode (see section [7.4.1.2](#page-87-0) for details).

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

13 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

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

14 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

aggregated external and internal PNC requests

external PNC requests. Each ComMChannel which has a [ComMPncGatewayType](#page-193-0) set is has one corresponding ERA

internal PNC requests per channel. (see also chapter [8.6.2](#page-148-1) "Nm\_UpdateIRA")

ComMChannels where [ComMPncGatewayType](#page-193-0) is set, result in "n" External

The glossary below includes acronyms and abbreviations relevant to the Communica-

communication" = [COMM\\_FULL\\_COMMUNICATION](#page-158-3) for diagnostic purpose

application signals is performed by the Communication Module, scheduling of LIN application I-PDUs (a PDU containing signals) is performed by the LIN interface and scheduling of FlexRay application PDUs is performed by the

communication bus. This can be either a diagnostic message or an application

Note: [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) can not be requested by a user. Internal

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

"full communication" = [COMM\\_FULL\\_COMMUNICATION](#page-158-3) "no communication" = [COMM\\_NO\\_COMMUNICATION](#page-158-4)

mode for synchronizing network at shutdown

Diagnostic PDU scheduling Sending of diagnostic PDUs. Scheduling of CAN diagnostic PDUs is performed

Passive wake-up Wake-up by another ECU and propagated (e.g. by bus or wake-up-line) to the

System User An administration functionality (a specific "user", which is generated within the

Managed channel A ComM channel that is referenced exclusively from one other channel by ECUC parameter [ComMManageReference](#page-195-0). Managing channel A ComM channel that references 1..n other channels by ECUC parameter [ComMManageReference](#page-195-0).

**Table 2.2: Definitions used in the scope of this Document**

15 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Fan-out Same message/indication are sent to multiple destinations/receivers Independent software component A separately developed software component performing a coherent set of

ECU currently in focus.

User Concept for requestors of the ECU State Manager module and of the

User Request A User can request different Communication Modes from ComM

component.

user requests.

"silent communication" = [COMM\\_SILENT\\_COMMUNICATION](#page-158-5)

Communication Channel The medium used to convey information from a sender (or transmitter) to a

Active wake-up Wake-up caused by the hosting ECU e.g. by a sensor.

message.

or not.

receiver. Communication Mode Mode determining which kind of communication are allowed:

ECU shut down See ECU State Manager specification [\[3\]](#page-15-4).

<span id="page-15-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-15-4"></span>[3] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_ECUStateManager

[5] Basic Software Module Description Template

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_RS\_ModeManagement

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_NVRAMManager

AUTOSAR\_CP\_SWS\_LINStateManager

AUTOSAR\_CP\_SWS\_CANStateManager

16 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-15-8"></span>[9] General Requirements on Basic Software Modules

AUTOSAR\_CP\_EXP\_ModeManagementGuide

AUTOSAR\_CP\_EXP\_BSWDistributionGuide

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-15-7"></span>[8] Specification of Default Error Tracer

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-15-9"></span>[10] Requirements on Mode Management

<span id="page-15-10"></span>[11] Guide to Mode Management

<span id="page-15-12"></span>[13] Guide to BSW Distribution

<span id="page-15-13"></span>[14] Specification of NVRAM Manager

<span id="page-15-14"></span>[15] Specification of LIN State Manager

<span id="page-15-15"></span>[16] Specification of CAN State Manager

<span id="page-15-16"></span>[17] Specification of FlexRay State Manager

<span id="page-15-11"></span>[12] System Template

<span id="page-15-6"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-15-5"></span>[6] General Specification of Basic Software Modules

<span id="page-15-2"></span>[1] Glossary

<span id="page-15-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-15-3"></span>[2] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

[4] Requirements on Basic Software Module Description Template AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_CP\_SWS\_FlexRayStateManager

AUTOSAR\_CP\_SWS\_EthernetStateManager

<span id="page-16-3"></span>[20] Specification of Diagnostic Communication Manager

AUTOSAR\_CP\_SWS\_NetworkManagementInterface

AUTOSAR\_CP\_SWS\_DiagnosticCommunicationManager

AUTOSAR provides a General Specification on Basic Software modules [\[6\]](#page-15-5), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

17 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-16-2"></span>[19] Specification of Network Management Interface

<span id="page-16-4"></span>[21] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-16-0"></span>**3.2 Related specification**

also valid for Communication Manager.

quired specification for Communication Manager.

<span id="page-16-1"></span>[18] Specification of Ethernet State Manager

<span id="page-17-0"></span>**4 Constraints and assumptions**

<span id="page-17-2"></span>**4.2 Applicability to car domains**

18 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-17-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

«module» NvM

NvM\_WriteBlock

«mandatory»

«realize»

NvM\_ReadBlock

«mandatory»

<span id="page-18-0"></span>**5 Dependencies to other modules**

«module» Rte

ComM\_Types

«realize»

«use»

Rte

«use»

«mandatory»

quested from the users, from the Bus State Manager modules.

<span id="page-18-2"></span>**5.2 AUTOSAR Runtime Environment (RTE)**

«realize»

<span id="page-18-3"></span>«module» FrSM

FrSM\_RequestComMode

«use»

«realize» «realize» «realize»

cies to other modules is shown in Figure [5.1:](#page-18-3)

ResourceManager

«module» EthSM

<span id="page-18-1"></span>**5.1 File structure**

users (for details refer to [\[7\]](#page-15-6)).

EthSM\_RequestComMode

«use»

«module» SchM

«use»

A context view which shows the Communication Manager Module and the dependen-

«module» Det

«module» Dcm

Dcm\_ComM

«realize»

«mandatory» «realize»

«mandatory»

ComM\_Dcm

«realize»

ComM\_BusSM\_ModeIndication

«realize»

«mandatory»

CanSM\_RequestComMode LinSM\_RequestComMode

«mandatory»

«module» LinSM

«module» ComM

«use» «mandatory»

«use»

Det\_ReportError

«realize»

«optional»

«module» CanSM

**Figure 5.1: Communication Manager Module context view**

The Communication Manager Module requests the communication capabilities, re-

Every user can request a Communication Mode. The RTE propagates the user request to the ComM module and the Communication Mode indications from the ComM to the

19 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR CP R24-11

ComM\_EcuM

«use»

«modu... BswM

«realize»

BswM\_RequestMode

«realize»

«use»

«module» Nm

«realize» «realize»

Nm

«use»

<span id="page-19-0"></span>**5.3 ECU State Manager (EcuM)**

<span id="page-19-1"></span>**5.4 Basic Software Mode Manager (BswM)**

lists of BswM to be able to request ComM modes via BswM.

*Upstream requirements:* [SRS\\_ModeMgm\\_09251](#page-25-0)

if the call of Com\_IpduGroupControl is configured in the action list.

details on initial values of the NVRAM data refer to Chapter [10.](#page-174-0)

<span id="page-19-3"></span>**5.6 Diagnostic Communication Manager (DCM)**

data. When ComM is de-initialized, it writes non-volatile data to NVRAM.

wake-up is validated.

BswM. (see [\[3\]](#page-15-4) for details)

<span id="page-19-4"></span>**[SWS\_ComM\_00976]**

<span id="page-19-2"></span>**5.5 NVRAM Manager**

BswM.c

EcuM is responsible to validate wake-up events and send an indication to ComM if a

Communication allowed and shutdown of ECU is handled by EcuM together with

The BswM realizes two functionalities Mode Arbitration and Mode Control to allow the application of an Application Mode Management and a Vehicle Mode Management.

The BswM propagates user requests to the ComM module, if configured in the action

The BswM controls the PDU Groups in the AUTOSAR Communication Module (COM),

dComM indicates all channel main state changes and all PNC state changes to the

If EcuM-Flex is used, BswM will indicate to ComM if communication is allowed or not.

The ComM module uses the NVRAM Manager to store and read non-volatile data. For

*Comment:* The NVRAM Manager must be initialized after a power up or reset of the ECU. It must be initialized before ComM, as when ComM is initialized, ComM assumes that NVRAM is ready to be used, and that it can read back non-volatile configuration

The DCM performs the scheduling of diagnostic PDUs. The DCM acts as a user by requesting Communication Mode [COMM\\_FULL\\_COMMUNICATION](#page-163-4) via a "DCM\_ActiveDiagnostic" indication if diagnostics shall be performed. The DCM does

20 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

not provide an API to start/stop sending and receiving but guarantees that the commu-

The LIN State Manager controls the actual states of the LIN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the LIN State Manager and the LIN State Manager maps the

The CAN State Manager controls the actual states of the CAN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the CAN State Manager and the CAN State Manager maps the

The FlexRay State Manager controls the actual states of the FlexRay bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the FlexRay State Manager and the FlexRay State Man-

The Ethernet State Manager controls the actual states of the Ethernet bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the Ethernet State Manager and the Ethernet State Man-

The ComM module uses the NM to synchronize the control of communication capabilities across the network (synchronous start-up and shutdown). Additionally the status information about PNCs is exchanged via dedicated APIs between ComM and Nm.

21 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

nication capabilities are according to the ComM module Communication Modes.

<span id="page-20-0"></span>**5.7 LIN State Manager**

Communication Mode to a bus state.

Communication Mode to a bus state.

<span id="page-20-2"></span>**5.9 FlexRay State Manager**

<span id="page-20-3"></span>**5.10 Ethernet State Manager**

ager maps the Communication Mode to a bus state.

ager maps the Communication Mode to a bus state.

<span id="page-20-4"></span>**5.11 Network Management (NM)**

<span id="page-20-1"></span>**5.8 CAN State Manager**

<span id="page-21-0"></span>**5.12 Default Error Tracer (DET)**

errors. (see Section [7.9\)](#page-92-0)

The DET (see [\[8\]](#page-15-7))provides services for reporting development, runtime, and transient

22 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-22-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[9\]](#page-15-8) and [\[10\]](#page-15-9) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_ComM\\_00418\]](#page-205-1)

[\[SWS\\_ComM\\_01101\]](#page-112-3)

[\[SWS\\_ComM\\_00464\]](#page-174-3)

[\[SWS\\_ComM\\_00690\]](#page-195-1)

[\[SWS\\_ComM\\_00234\]](#page-92-2)

[\[SWS\\_ComM\\_91027\]](#page-108-3)

[\[SWS\\_ComM\\_00147\]](#page-113-1)

[\[SWS\\_ComM\\_00459\]](#page-107-2)

[\[SWS\\_ComM\\_00820\]](#page-108-4)

[\[SWS\\_ComM\\_00820\]](#page-108-4)

[\[SWS\\_ComM\\_00146\]](#page-111-2)

[\[SWS\\_ComM\\_91027\]](#page-108-3)

[\[SWS\\_ComM\\_00429\]](#page-143-3)

[\[SWS\\_ComM\\_91027\]](#page-108-3)

[\[SWS\\_ComM\\_00146\]](#page-111-2) [\[SWS\\_ComM\\_00793\]](#page-111-3) [\[SWS\\_ComM\\_00864\]](#page-111-4) [\[SWS\\_ComM\\_01098\]](#page-112-0) [\[SWS\\_ComM\\_01099\]](#page-112-1) [\[SWS\\_ComM\\_01100\]](#page-112-2)

[\[SWS\\_ComM\\_00419\]](#page-174-4) [\[SWS\\_ComM\\_00464\]](#page-174-3)

[\[SWS\\_ComM\\_00464\]](#page-174-3) [\[SWS\\_ComM\\_00620\]](#page-132-2)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

pre-processor check of the versions of all imported include files

Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

Modules shall check passed API

<span id="page-22-2"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_ComM\\_00234\]](#page-92-2)

strictly separate error and status

<span id="page-22-3"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_ComM\\_00234\]](#page-92-2)

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

pre-compile configuration

constants shall be placed and organized in a standard type header

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

5

23 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

able to initialize variables and hardware in a separate initialization

<span id="page-22-17"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-22-10"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-22-16"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-22-15"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-22-1"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-22-7"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-22-12"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-22-4"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-22-13"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-22-5"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-22-6"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-22-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-22-8"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-22-14"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

a module specific types

<span id="page-22-9"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

information

even mixed

configuration

plausibility checks

parameters for validity

[\[SWS\\_ComM\\_00858\]](#page-92-4) [\[SWS\\_ComM\\_00865\]](#page-113-2)

[\[SWS\\_ComM\\_00863\]](#page-109-3) [\[SWS\\_ComM\\_91027\]](#page-108-3)

[\[SWS\\_ComM\\_01019\]](#page-106-2) [\[SWS\\_ComM\\_01020\]](#page-106-3)

[\[SWS\\_ComM\\_00261\]](#page-146-3) [\[SWS\\_ComM\\_00402\]](#page-88-1) [\[SWS\\_ComM\\_00869\]](#page-76-0) [\[SWS\\_ComM\\_00870\]](#page-76-1) [\[SWS\\_ComM\\_00929\]](#page-37-2) [\[SWS\\_ComM\\_01069\]](#page-38-1) [\[SWS\\_ComM\\_01071\]](#page-39-1) [\[SWS\\_ComM\\_01086\]](#page-45-2)

[\[SWS\\_ComM\\_00066\]](#page-86-0) [\[SWS\\_ComM\\_00215\]](#page-88-2) [\[SWS\\_ComM\\_00301\]](#page-84-0) [\[SWS\\_ComM\\_00303\]](#page-87-1) [\[SWS\\_ComM\\_00355\]](#page-87-2) [\[SWS\\_ComM\\_00470\]](#page-83-2) [\[SWS\\_ComM\\_00488\]](#page-84-1) [\[SWS\\_ComM\\_00740\]](#page-101-2) [\[SWS\\_ComM\\_00744\]](#page-103-0) [\[SWS\\_ComM\\_00745\]](#page-104-2) [\[SWS\\_ComM\\_00752\]](#page-102-2) [\[SWS\\_ComM\\_00800\]](#page-128-1) [\[SWS\\_ComM\\_00801\]](#page-129-1) [\[SWS\\_ComM\\_00840\]](#page-84-2) [\[SWS\\_ComM\\_00842\]](#page-87-3) [\[SWS\\_ComM\\_00890\]](#page-77-0)

[\[SWS\\_ComM\\_00092\]](#page-29-1) [\[SWS\\_ComM\\_00582\]](#page-88-3) [\[SWS\\_ComM\\_00686\]](#page-28-0) [\[SWS\\_ComM\\_00736\]](#page-100-1) [\[SWS\\_ComM\\_00744\]](#page-103-0) [\[SWS\\_ComM\\_00745\]](#page-104-2)

[\[SWS\\_ComM\\_00051\]](#page-62-1) [\[SWS\\_ComM\\_00092\]](#page-29-1) [\[SWS\\_ComM\\_00744\]](#page-103-0) [\[SWS\\_ComM\\_00745\]](#page-104-2)

[\[SWS\\_ComM\\_00073\]](#page-68-1) [\[SWS\\_ComM\\_00092\]](#page-29-1) [\[SWS\\_ComM\\_00402\]](#page-88-1) [\[SWS\\_ComM\\_00485\]](#page-65-0) [\[SWS\\_ComM\\_00637\]](#page-74-0) [\[SWS\\_ComM\\_00794\]](#page-113-3) [\[SWS\\_ComM\\_00845\]](#page-28-1) [\[SWS\\_ComM\\_00846\]](#page-28-2) [\[SWS\\_ComM\\_00866\]](#page-28-3) [\[SWS\\_ComM\\_00867\]](#page-27-1) [\[SWS\\_ComM\\_00868\]](#page-27-2) [\[SWS\\_ComM\\_00875\]](#page-69-1) [\[SWS\\_ComM\\_00876\]](#page-69-2) [\[SWS\\_ComM\\_00879\]](#page-65-1) [\[SWS\\_ComM\\_00880\]](#page-65-2) [\[SWS\\_ComM\\_00881\]](#page-65-3) [\[SWS\\_ComM\\_00897\]](#page-71-1) [\[SWS\\_ComM\\_00899\]](#page-73-1)

[\[SWS\\_ComM\\_00083\]](#page-118-1) [\[SWS\\_ComM\\_00734\]](#page-100-2) [\[SWS\\_ComM\\_00744\]](#page-103-0) [\[SWS\\_ComM\\_00745\]](#page-104-2)

[\[SWS\\_ComM\\_00091\]](#page-146-4) [\[SWS\\_ComM\\_00313\]](#page-68-2) [\[SWS\\_ComM\\_00472\]](#page-66-0) [\[SWS\\_ComM\\_00663\]](#page-146-5) [\[SWS\\_ComM\\_00733\]](#page-99-1) [\[SWS\\_ComM\\_00778\]](#page-147-0) [\[SWS\\_ComM\\_00847\]](#page-99-2) [\[SWS\\_ComM\\_00876\]](#page-69-2)

[\[SWS\\_ComM\\_00234\]](#page-92-2)

[\[SWS\\_ComM\\_00370\]](#page-132-3)

[\[SWS\\_ComM\\_00146\]](#page-111-2)

[\[SWS\\_ComM\\_01059\]](#page-106-4)

[\[SWS\\_ComM\\_00848\]](#page-96-1)

[\[SWS\\_ComM\\_00110\]](#page-115-1)

4

<span id="page-23-8"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_ComM\\_00242\]](#page-114-2) [\[SWS\\_ComM\\_00612\]](#page-92-3)

**Requirement Description Satisfied by**

detecting an error

implementation

physical channels

It shall be possible to limit

for each physical channel

<span id="page-23-7"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-23-14"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-23-12"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-23-11"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-23-10"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

requests

<span id="page-23-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-4"></span>**[SRS\_ModeMgm\_-**

**00049]**

**09071]**

**09078]**

**09080]**

**09081]**

**09083]**

**09084]**

**09085]**

<span id="page-23-6"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_ComM\\_00234\]](#page-92-2)

configuration and conditions for

function to read out the version information of a dedicated module

configuration structure as single

execute a service offered by a BSW module in different partitions

The Communication Manager shall initiate the wake-up and keep awake

communication modes independently

The Communication Manager shall coordinate multiple communication

Each physical channel shall be controlled by an independent communication mode

The Communication Manager shall provide an API allowing collecting communication requests

The Communication Manager shall support two communication modes for each physical channel

The Communication Manager shall provide an API which allows application to query the current communication mode

The Communication Manager shall

5

24 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

provide an indication of communication mode changes

[\[SWS\\_ComM\\_00886\]](#page-75-1) [\[SWS\\_ComM\\_00890\]](#page-77-0) [\[SWS\\_ComM\\_00893\]](#page-70-0) [\[SWS\\_ComM\\_00894\]](#page-70-1)

[\[SWS\\_ComM\\_00157\]](#page-86-1) [\[SWS\\_ComM\\_00302\]](#page-85-1) [\[SWS\\_ComM\\_00470\]](#page-83-2) [\[SWS\\_ComM\\_00747\]](#page-101-3)

[\[SWS\\_ComM\\_00662\]](#page-147-1) [\[SWS\\_ComM\\_00795\]](#page-115-2) [\[SWS\\_ComM\\_00796\]](#page-116-1) [\[SWS\\_ComM\\_00798\]](#page-118-2) [\[SWS\\_ComM\\_00995\]](#page-81-0) [\[SWS\\_ComM\\_01025\]](#page-120-1)

[\[SWS\\_ComM\\_00133\]](#page-78-1) [\[SWS\\_ComM\\_00288\]](#page-68-3) [\[SWS\\_ComM\\_00583\]](#page-90-2) [\[SWS\\_ComM\\_00599\]](#page-89-1) [\[SWS\\_ComM\\_00602\]](#page-90-3) [\[SWS\\_ComM\\_00665\]](#page-75-2) [\[SWS\\_ComM\\_00667\]](#page-90-4) [\[SWS\\_ComM\\_00902\]](#page-76-2)

[\[SWS\\_ComM\\_00322\]](#page-174-5) [\[SWS\\_ComM\\_00995\]](#page-81-0)

[\[SWS\\_ComM\\_00066\]](#page-86-0) [\[SWS\\_ComM\\_00157\]](#page-86-1) [\[SWS\\_ComM\\_00218\]](#page-85-2) [\[SWS\\_ComM\\_00219\]](#page-86-2) [\[SWS\\_ComM\\_00302\]](#page-85-1) [\[SWS\\_ComM\\_00625\]](#page-86-3)

[\[SWS\\_ComM\\_00079\]](#page-117-1) [\[SWS\\_ComM\\_00084\]](#page-29-2) [\[SWS\\_ComM\\_00191\]](#page-66-1) [\[SWS\\_ComM\\_00374\]](#page-116-2) [\[SWS\\_ComM\\_00744\]](#page-103-0) [\[SWS\\_ComM\\_00745\]](#page-104-2) [\[SWS\\_ComM\\_01022\]](#page-119-1) [\[SWS\\_ComM\\_01023\]](#page-119-2)

[\[SWS\\_ComM\\_00138\]](#page-91-2) [\[SWS\\_ComM\\_00140\]](#page-91-3) [\[SWS\\_ComM\\_00141\]](#page-91-4) [\[SWS\\_ComM\\_00142\]](#page-91-5) [\[SWS\\_ComM\\_00470\]](#page-83-2) [\[SWS\\_ComM\\_00625\]](#page-86-3) [\[SWS\\_ComM\\_00803\]](#page-131-1) [\[SWS\\_ComM\\_00839\]](#page-84-3) [\[SWS\\_ComM\\_00840\]](#page-84-2) [\[SWS\\_ComM\\_00962\]](#page-145-1)

[\[SWS\\_ComM\\_00108\]](#page-130-2) [\[SWS\\_ComM\\_00143\]](#page-91-6) [\[SWS\\_ComM\\_00224\]](#page-130-3) [\[SWS\\_ComM\\_00802\]](#page-130-4)

[\[SWS\\_ComM\\_00124\]](#page-129-2) [\[SWS\\_ComM\\_00156\]](#page-127-2) [\[SWS\\_ComM\\_00163\]](#page-128-2) [\[SWS\\_ComM\\_00182\]](#page-85-3) [\[SWS\\_ComM\\_00470\]](#page-83-2) [\[SWS\\_ComM\\_00744\]](#page-103-0) [\[SWS\\_ComM\\_00745\]](#page-104-2) [\[SWS\\_ComM\\_00840\]](#page-84-2)

[\[SWS\\_ComM\\_00664\]](#page-88-4) [\[SWS\\_ComM\\_00744\]](#page-103-0)

[\[SWS\\_ComM\\_00092\]](#page-29-1) [\[SWS\\_ComM\\_00176\]](#page-118-3) [\[SWS\\_ComM\\_00191\]](#page-66-1) [\[SWS\\_ComM\\_00744\]](#page-103-0)

[\[SWS\\_ComM\\_00825\]](#page-31-0) [\[SWS\\_ComM\\_00827\]](#page-34-0) [\[SWS\\_ComM\\_00910\]](#page-30-2) [\[SWS\\_ComM\\_00911\]](#page-30-3) [\[SWS\\_ComM\\_00926\]](#page-35-1) [\[SWS\\_ComM\\_00953\]](#page-32-1) [\[SWS\\_ComM\\_00979\]](#page-62-2) [\[SWS\\_ComM\\_00980\]](#page-62-3) [\[SWS\\_ComM\\_00982\]](#page-30-4) [\[SWS\\_ComM\\_00987\]](#page-34-1)

[\[SWS\\_ComM\\_00799\]](#page-127-1)

[\[SWS\\_ComM\\_00903\]](#page-76-3)

[\[SWS\\_ComM\\_01024\]](#page-120-2)

[\[SWS\\_ComM\\_00745\]](#page-104-2)

[\[SWS\\_ComM\\_00745\]](#page-104-2)

[\[SWS\\_ComM\\_00957\]](#page-145-2)

[\[SWS\\_ComM\\_00911\]](#page-30-3)

4

**Requirement Description Satisfied by**

The Minimum duration of

shall be configurable

channels

Manager

channel

Ethernet

no physical channel

specific state managers

communication request after wakeup

The Communication Manager shall be able to prevent waking up physical

Relationship between users and physical channels shall be configurable at pre compile time

It shall be possible to assign Network Management to physical channels

It shall be possible to assign physical channels to the Communication

The Communication Manager shall be able to configure the physical channel wake-up prevention

The Communication Manager shall provide an API for querying the requested communication mode

The Communication Manager shall provide a counter for inhibited communication requests

It shall be provided an API to retrieve the number of inhibited "Full Communication" mode requests

It shall be possible to revoke a communication mode limitation, independently for each physical

The Communication Manager shall support users that are connected to

It shall be possible to evaluate the current communication mode

ComM shall allow for additional bus

The Communication Manager shall be able to handle the Partial Networks on Flexray, CAN and

Enabling or disabling the Partial Network Cluster management in Com M shall be post-build selectable.

5

25 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-24-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-9"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-13"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-14"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-24-3"></span>**[SRS\_ModeMgm\_-**

**09087]**

**09089]**

**09090]**

**09132]**

**09133]**

**09141]**

**09149]**

**09155]**

**09156]**

**09157]**

**09168]**

**09172]**

**09207]**

**09243]**

**09245]**

[\[SWS\\_ComM\\_00151\]](#page-27-3) [\[SWS\\_ComM\\_00500\]](#page-28-4) [\[SWS\\_ComM\\_00827\]](#page-34-0) [\[SWS\\_ComM\\_00877\]](#page-72-1) [\[SWS\\_ComM\\_00912\]](#page-81-1) [\[SWS\\_ComM\\_00932\]](#page-36-0) [\[SWS\\_ComM\\_00938\]](#page-39-2) [\[SWS\\_ComM\\_00948\]](#page-47-1) [\[SWS\\_ComM\\_00950\]](#page-47-2) [\[SWS\\_ComM\\_00972\]](#page-34-2) [\[SWS\\_ComM\\_00991\]](#page-40-0) [\[SWS\\_ComM\\_00996\]](#page-82-0) [\[SWS\\_ComM\\_01025\]](#page-120-1) [\[SWS\\_ComM\\_01075\]](#page-40-1) [\[SWS\\_ComM\\_01087\]](#page-46-1) [\[SWS\\_ComM\\_01094\]](#page-81-2)

[\[SWS\\_ComM\\_00898\]](#page-68-4) [\[SWS\\_ComM\\_00907\]](#page-33-0) [\[SWS\\_ComM\\_00909\]](#page-33-1) [\[SWS\\_ComM\\_00920\]](#page-33-2) [\[SWS\\_ComM\\_00924\]](#page-33-3) [\[SWS\\_ComM\\_00978\]](#page-33-4)

[\[SWS\\_ComM\\_00694\]](#page-70-2) [\[SWS\\_ComM\\_00940\]](#page-46-2) [\[SWS\\_ComM\\_01014\]](#page-70-3) [\[SWS\\_ComM\\_01015\]](#page-71-2) [\[SWS\\_ComM\\_01060\]](#page-31-1) [\[SWS\\_ComM\\_01061\]](#page-32-2) [\[SWS\\_ComM\\_01062\]](#page-32-3) [\[SWS\\_ComM\\_01065\]](#page-36-1) [\[SWS\\_ComM\\_01068\]](#page-38-2) [\[SWS\\_ComM\\_01072\]](#page-39-3) [\[SWS\\_ComM\\_01085\]](#page-45-3) [\[SWS\\_ComM\\_01087\]](#page-46-1) [\[SWS\\_ComM\\_01088\]](#page-46-3) [\[SWS\\_ComM\\_01089\]](#page-47-3) [\[SWS\\_ComM\\_91028\]](#page-137-1) [\[SWS\\_ComM\\_91029\]](#page-138-3)

[\[SWS\\_ComM\\_01061\]](#page-32-2) [\[SWS\\_ComM\\_01066\]](#page-37-3) [\[SWS\\_ComM\\_01068\]](#page-38-2) [\[SWS\\_ComM\\_01072\]](#page-39-3) [\[SWS\\_ComM\\_01075\]](#page-40-1) [\[SWS\\_ComM\\_01083\]](#page-44-0)

[\[SWS\\_ComM\\_01060\]](#page-31-1) [\[SWS\\_ComM\\_01061\]](#page-32-2) [\[SWS\\_ComM\\_01062\]](#page-32-3) [\[SWS\\_ComM\\_01079\]](#page-42-0) [\[SWS\\_ComM\\_01080\]](#page-42-1) [\[SWS\\_ComM\\_01081\]](#page-42-2) [\[SWS\\_ComM\\_01085\]](#page-45-3) [\[SWS\\_ComM\\_01092\]](#page-58-2) [\[SWS\\_ComM\\_01093\]](#page-58-3) [\[SWS\\_ComM\\_91028\]](#page-137-1)

[\[SWS\\_ComM\\_00861\]](#page-148-2) [\[SWS\\_ComM\\_00908\]](#page-33-5)

[\[SWS\\_ComM\\_01073\]](#page-40-2) [\[SWS\\_ComM\\_01074\]](#page-40-3) [\[SWS\\_ComM\\_01076\]](#page-41-0) [\[SWS\\_ComM\\_01077\]](#page-41-1) [\[SWS\\_ComM\\_01078\]](#page-41-2) [\[SWS\\_ComM\\_01079\]](#page-42-0) [\[SWS\\_ComM\\_01080\]](#page-42-1) [\[SWS\\_ComM\\_01081\]](#page-42-2)

[\[SWS\\_ComM\\_01034\]](#page-121-0) [\[SWS\\_ComM\\_01037\]](#page-122-1) [\[SWS\\_ComM\\_01041\]](#page-124-1) [\[SWS\\_ComM\\_01044\]](#page-125-0) [\[SWS\\_ComM\\_01047\]](#page-126-1) [\[SWS\\_ComM\\_01091\]](#page-58-4)

[\[SWS\\_ComM\\_01035\]](#page-121-1) [\[SWS\\_ComM\\_01036\]](#page-121-2) [\[SWS\\_ComM\\_01038\]](#page-122-2) [\[SWS\\_ComM\\_01039\]](#page-123-1) [\[SWS\\_ComM\\_01040\]](#page-123-2) [\[SWS\\_ComM\\_01042\]](#page-124-2) [\[SWS\\_ComM\\_01043\]](#page-124-3) [\[SWS\\_ComM\\_91013\]](#page-120-3) [\[SWS\\_ComM\\_91015\]](#page-122-3) [\[SWS\\_ComM\\_91017\]](#page-123-3) [\[SWS\\_ComM\\_91102\]](#page-154-1) [\[SWS\\_ComM\\_91107\]](#page-163-5)

[\[SWS\\_ComM\\_01026\]](#page-56-1) [\[SWS\\_ComM\\_01045\]](#page-125-1) [\[SWS\\_ComM\\_01046\]](#page-125-2) [\[SWS\\_ComM\\_01048\]](#page-126-2) [\[SWS\\_ComM\\_01049\]](#page-126-3) [\[SWS\\_ComM\\_01058\]](#page-125-3)

[\[SWS\\_ComM\\_01028\]](#page-57-0) [\[SWS\\_ComM\\_01090\]](#page-57-1) [\[SWS\\_ComM\\_01093\]](#page-58-3) [\[SWS\\_ComM\\_91026\]](#page-136-2)

[\[SWS\\_ComM\\_01087\]](#page-46-1)

[\[SWS\\_ComM\\_01089\]](#page-47-3)

[\[SWS\\_ComM\\_91029\]](#page-138-3)

[\[SWS\\_ComM\\_00976\]](#page-19-4)

[\[SWS\\_ComM\\_01084\]](#page-45-4)

[\[SWS\\_ComM\\_01066\]](#page-37-3)

[\[SWS\\_ComM\\_91019\]](#page-124-4)

4

**Requirement Description Satisfied by**

For each configured PNC an independent state machine shall be

it shall be possible to distinguish between internal and external PNC

PNC gateway and coordination

PNC activation requests shall be exchanged with the Network Management via a PNC bit vector

PNC communication state shall be

PNC Gateway Functionality shall consider systems with more than one gateways connected to the same

ComM shall forward PNC-Clusters also to busses that are currently not

Optional Dynamic Extension of PNC

ComM API shall provide interfaces to access PNC Mapping (optional)

ComM API shall provide an interface to start PNC Learning mechanism for

ComM shall forward the information for Partial Networking Learning

5

26 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

PNC Mapping (optional)

forwarded to the BswM

network

awake

Gateway

(optional)

users on PNCs

instantiated

functionality

activation requests

The communication manager shall arbitrate and coordinate requests from users on physical channel and

<span id="page-25-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-10"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-11"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-25-9"></span>**[SRS\_ModeMgm\_-**

**09246]**

**09247]**

**09248]**

**09249]**

**09250]**

**09251]**

**09256]**

**09257]**

**09258]**

**09259]**

**09260]**

**09261]**

[\[SWS\\_ComM\\_01029\]](#page-57-2) [\[SWS\\_ComM\\_91024\]](#page-135-2)

[\[SWS\\_ComM\\_01017\]](#page-77-1) [\[SWS\\_ComM\\_01018\]](#page-75-3)

[\[SWS\\_ComM\\_00915\]](#page-77-2) [\[SWS\\_ComM\\_01018\]](#page-75-3)

[\[SWS\\_ComM\\_00069\]](#page-73-2) [\[SWS\\_ComM\\_01056\]](#page-67-1) [\[SWS\\_ComM\\_01057\]](#page-74-1) [\[SWS\\_ComM\\_01067\]](#page-38-3) [\[SWS\\_ComM\\_01070\]](#page-38-4) [\[SWS\\_ComM\\_01071\]](#page-39-1)

[\[SWS\\_ComM\\_01082\]](#page-43-0) [\[SWS\\_ComM\\_01083\]](#page-44-0) [\[SWS\\_ComM\\_01097\]](#page-44-1) [\[SWS\\_ComM\\_91030\]](#page-136-3)

[\[SWS\\_ComM\\_00990\]](#page-36-2) [\[SWS\\_ComM\\_01063\]](#page-36-3)

[\[SWS\\_ComM\\_00947\]](#page-47-4) [\[SWS\\_ComM\\_00952\]](#page-46-4)

[\[SWS\\_ComM\\_01092\]](#page-58-2)

[\[SWS\\_ComM\\_91021\]](#page-126-4)

[\[SWS\\_ComM\\_01064\]](#page-36-4)

4

**Requirement Description Satisfied by**

requested (optional)

ComM shall set all its assigned PNCs when partial networking learning is

ComM API shall provide an interface to set PNC-membership on Host-ECU (optional)

ComM shall send the information for Partial Networking Learning (optional)

ComM shall support communication channels that act as communication slaves with wake-up capability

ComM shall support communication channels which act as communication slaves without wake-up capability

ComM shall support the possibility to forward the information if the communication request is active or passive to it's lower layer layer

The Communication Manager shall support synchronized PNC shutdown

The Communication Manager shall support synchronous and asynchronous request upon a

The Communication Manager shall support a coordinated release of

**Table 6.1: Requirements Tracing**

27 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

indicated wakeup

PNCs

<span id="page-26-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-26-3"></span>**[SRS\_ModeMgm\_-**

**09262]**

**09263]**

**09265]**

**09266]**

**09267]**

**09268]**

**09269]**

**09278]**

**09279]**

<span id="page-27-0"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

Mode shall be [COMM\\_NO\\_COMMUNICATION](#page-158-4).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

Rationale for [\[SWS\\_ComM\\_00151\]](#page-27-3):

not be requested by a user.

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

ComM\_RequestComMode(), [\[SWS\\_ComM\\_00110\]](#page-115-1)).c

<span id="page-27-1"></span>**[SWS\_ComM\_00867]**

<span id="page-27-3"></span>**[SWS\_ComM\_00151]**

NM.

<span id="page-27-2"></span>**[SWS\_ComM\_00868]**

network synchronization.c

since release 2.0.

Comment:

The Communication Manager (ComM) module simplifies the resource management for the users, whereat users may be runnable entities, SW-Cs, the BswM (e.g. SW-C

dThe ComM shall provide three different Communication Modes. The highest Communication Mode shall be [COMM\\_FULL\\_COMMUNICATION](#page-158-3). The lowest Communication

dFor a user it shall only be possible to request the Communication Modes [COMM\\_NO\\_COMMUNICATION](#page-158-4) and [COMM\\_FULL\\_COMMUNICATION](#page-158-3) (see

• The Communication Mode [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) and submodes/sub-states are only necessary for synchronization with AUTOSAR

• The Communication Mode [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_RE-](#page-159-2)[QUEST](#page-159-2) is only necessary to request the lower layer to trigger a wake-up on the network (e.g. Ethernet hardware compliant to [\[2,](#page-15-3) OA TC10]). This mode could

dThe Communication Mode [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) shall only be used for

Note: The possibility to request [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) mode is removed

• The ComM module allows querying the Communication Mode requested by a particular user (see ComM\_GetRequestedComMode(), [\[SWS\\_ComM\\_00079\]](#page-117-1)).

28 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

request via BswM) or DCM (communication needed to diagnostic purpose).

• The ComM module allows querying the actual Communication Mode of a channel if the user is assigned to channel(see ComM\_GetCurrentComMode(),

• The ComM module allows querying for the current PNC mode if the user is assigned to a PNC (see ComM\_GetCurrentPNCComMode(),

dIn [COMM\\_FULL\\_COMMUNICATION](#page-158-3) mode, the ComM module shall allow transmission

dIn [COMM\\_NO\\_COMMUNICATION](#page-158-4) mode, the ComM module shall prevent transmission

dIf at least one of multiple independent user requests demands a higher Communication Mode (see [\[SWS\\_ComM\\_00867\]](#page-27-1) and [\[SWS\\_ComM\\_00868\]](#page-27-2)), the ComM module

Rationale for [\[SWS\\_ComM\\_00686\]](#page-28-0): ComM coordinates multiple independent user requests according to the "highest wins" strategy: [COMM\\_FULL\\_COMMUNICATION](#page-158-3) Com-

dThe ComM module shall not queue user requests. The latest user request of the same user shall overwrite an old user request even if the request is not finished.c

dIf configuration parameter ComMNmVariant=[FULL](#page-198-0)|[LIGHT](#page-198-1)|[NONE](#page-198-2) ([\[ECUC\\_ComM\\_00568\]](#page-198-3)), an DCM\_ActiveDiagnostic indication shall be treated as a [COMM\\_FULL\\_COMMUNICATION](#page-158-3) request for the specified communication channel

29 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

(see ComM\_DCM\_ActiveDiagnostic(channel), [\[SWS\\_ComM\\_00873\]](#page-138-4)).c

shall set this higher Communication Mode as the target Communication Mode.c

[\[SWS\\_ComM\\_00083\]](#page-118-1))

[\[SWS\\_ComM\\_91002\]](#page-119-3))

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09078](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

munication Mode overrules [COMM\\_NO\\_COMMUNICATION](#page-158-4).

and reception on the affected physical channel.c

and reception on the affected physical channel.c

<span id="page-28-1"></span>**[SWS\_ComM\_00845]**

<span id="page-28-2"></span>**[SWS\_ComM\_00846]**

<span id="page-28-0"></span>**[SWS\_ComM\_00686]**

<span id="page-28-4"></span>**[SWS\_ComM\_00500]**

<span id="page-28-3"></span>**[SWS\_ComM\_00866]**

Rationale for [\[SWS\\_ComM\\_00866\]](#page-28-3): If more channels needed for diagnostic purpose,

*Upstream requirements:* [SRS\\_ModeMgm\\_09078,](#page-23-1) [SRS\\_ModeMgm\\_09080,](#page-23-2) [SRS\\_ModeMgm\\_-](#page-23-0)

dThere shall be one Communication Mode target state (evaluated according to [\[SWS\\_ComM\\_00686\]](#page-28-0)) per communication channel. This target mode can differ temporarily from the actual mode controlled by the corresponding Bus State Manager mod-

Comment: Mode switching by the corresponding Bus State Manager module takes

dThe ComM module shall propagate a call of ComM\_GetCurrentComMode() (see [\[SWS\\_ComM\\_00083\]](#page-118-1)) to the Bus State Manager module(s) for the channel(s) the user

Rationale for [\[SWS\\_ComM\\_00084\]](#page-29-2): State requests have to be propagated to the corresponding Bus State Manager module since the ComM module does not control the

Comment: This feature is not used by a "normal SW-C" because they don't have knowledge about channels. This feature is necessary for privileged SW-Cs, which (have to)

<span id="page-29-3"></span>**[SWS\_ComM\_00884]** dThe ComM module shall store status if communication for a channel is allowed or not allowed in separate CommunicationAllowed boolean flags for all supported channels. The default value after ComM initialization shall be communi-

<span id="page-29-4"></span>**[SWS\_ComM\_00885]** dStatus changes for communication allowed or not allowed in [\[SWS\\_ComM\\_00884\]](#page-29-3) shall be provided to ComM in [ComM\\_CommunicationAllowed](#page-141-4)

The ComM offers users the option to wake and keep awake so-called "partial network cluster" (PNC). A PNC is a (logical) group of ECUs which have to be active at the same

30 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

are configured to (see also [\[SWS\\_ComM\\_00176\]](#page-118-3) and [\[SWS\\_ComM\\_00798\]](#page-118-2))c

know about the system topology, e.g. system diagnostic functions.

cation is not allowed, i.e. CommunicationAllowed is set to FALSE.c

[\(<channel>, TRUE|FALSE\)](#page-141-4) ([\[SWS\\_ComM\\_00871\]](#page-141-5)) indications.c

<span id="page-29-0"></span>**7.1 Partial Network Cluster Management**

DCM needs to indicate DCM\_ActiveDiagnostic for each channel.

[09083,](#page-23-0) [SRS\\_ModeMgm\\_09172](#page-24-0)

<span id="page-29-1"></span>**[SWS\_ComM\_00092]**

<span id="page-29-2"></span>**[SWS\_ComM\_00084]**

actual bus state.

time and a mode inhibition can be active.

*Upstream requirements:* [SRS\\_ModeMgm\\_09149](#page-24-1)

ule.c

time to realize some distributed functionality. If PNC-enabled gateways are used, a PNC can span the whole network (different busses on different topology levels of the network hierarchy). Without the PN functionality, NM messages can only wake and

ComM implements a state machine for each partial network cluster (PNC) to represent

Each PNC has its own state. The state definitions are related to the states of ComM

The status of all PNCs on the nodes of a system channel is exchanged within the

Additional information regarding the partial network cluster functionality can be found

dPNC functionality shall only exist if the parameter [ComMPncSupport](#page-181-0) is set to TRUE.

dEnabling or disabling of the PNC functionality shall be post-build configurable using

Comment: The ComM module notifies the BswM about every state change of the PNC state machine by calling BswM\_ComM\_CurrentPncMode(). (refer to

dFor exchanging PNC status information between ComM and Nm, bit vectors shall be used. Such a bit vector is called "PNC bit vector" and contain a maximum of 504 bits.c

31 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

so-called PNC bit vector via a network management message (NM message).

keep awake whole busses.

the communication mode of a PNC.

ComM users are used to request and release the PNCs.

<span id="page-30-1"></span>**7.1.2 Partial Network Cluster Management Functionality**

*Upstream requirements:* [SRS\\_ModeMgm\\_09243,](#page-24-2) [SRS\\_ModeMgm\\_09245](#page-24-3)

the parameter ComMPncEnabled (see [\[ECUC\\_ComM\\_00878\]](#page-186-0)).c

in document Guide to Mode Management [\[11\]](#page-15-10).

*Upstream requirements:* [SRS\\_ModeMgm\\_09243](#page-24-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_09243](#page-24-2)

<span id="page-30-0"></span>**7.1.1 Overview**

for a simple mapping.

<span id="page-30-2"></span>**[SWS\_ComM\_00910]**

<span id="page-30-3"></span>**[SWS\_ComM\_00911]**

[\[SWS\\_ComM\\_00908\]](#page-33-5))

<span id="page-30-4"></span>**[SWS\_ComM\_00982]**

(see [\[ECUC\\_ComM\\_00839\]](#page-181-1)).c

Comment: The PNC bit vector is provided as a reference to an array of type uint8 to the ComM within the dedicated APIs. Each bit in the PNC bit vector represents the

dThe byteIndex and bitIndex, in which a PNC bit corresponding to one [ComMPncId](#page-201-1)

Hint: The value of the PNC bit vector length of the corresponding channel can

Comment: [\[SWS\\_ComM\\_00825\]](#page-31-0) defines only the calculation of the byteIndex and

ComM receives the aggregated state of internal and external PNC requests as PNC bit vector via the callback function ComM\_Nm\_UpdateEIRA(<PNC bit vector of internal

dIf ComM\_Nm\_UpdateEIRA(<PNC bit vector of EIRA>) is called, then ComM shall transfer the content of the given PNC bit vector to the EIRA of ComM with respect to

Note for [\[SWS\\_ComM\\_01060\]](#page-31-1): It is assumed that one buffer for the EIRA PNC bit vector per PNC is implemented. The length of this buffer should have the maximum length of the configured PNC bit vectors associated with the channels which are referenced by this PNC. For example, if PNC refer to ComMChannel A and ComMChannel B and the PNC bit vector length configured for those channels deviate (ChannelA-PncBitVectorLenth = 10Byte and ChannelB-PncBitVectorLength = 20), then one EIRA

ComM receives the aggregated state of external PNC requests as PNC bit vector per channel via the callback function ComM\_Nm\_UpdateERA(<Channel>, <PNC bit vector

32 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

buffer for this PNC shall be available with PNC bit vector length set to 20 byte.

be obtained from the configuration of the Network Management module.

*Upstream requirements:* [SRS\\_ModeMgm\\_09248,](#page-25-2) [SRS\\_ModeMgm\\_09250](#page-25-3)

status of a particular PNC. The bit is called "PNC bit".

• byteIndex=([ComMPncId](#page-201-1) div 8) - <PNC Vector Offset>

*Upstream requirements:* [SRS\\_ModeMgm\\_09243](#page-24-2)

resides, shall be determined as follows:

• bitIndex=([ComMPncId](#page-201-1) mod 8)

bitIndex, not how it shall be implemented.

the PNC bit vector length configured in NmIf.c

and external PNC requests>).

of external PNC requests>).

<span id="page-31-1"></span>**[SWS\_ComM\_01060]**

<span id="page-31-0"></span>**[SWS\_ComM\_00825]**

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09248,](#page-25-2) [SRS\\_ModeMgm\\_09250,](#page-25-3) [SRS\\_ModeMgm\\_-](#page-25-4)

dIf the configuration parameter [ComMPncGatewayEnabled](#page-180-0) (see [\[ECUC\\_ComM\\_00887\]](#page-180-1)) is set to TRUE, ComM\_Nm\_UpdateERA(<channel>, <PNC bit vector of ERA>) is called and the parameter [ComMPncGatewayType](#page-193-0) is set for the given channel, then ComM shall transfer the content of the given PNC bit vector to the ERA of ComM with respect to the given channel and the PNC bit vector length

• ComM tranfers the EIRA PNC bit vector provided by Nm in one internal EIRA (see [\[SWS\\_ComM\\_01060\]](#page-31-1)) and each ERA PNC bit vector in one ERA per [ComMChan-](#page-189-0)

• Transferring the content of a PNC bit vector result in the internal EIRA / ERA of ComM by setting the PNC bit in the internal EIRA / ERA to '1' if the corresponding PNC bit in the PNC bit vector is set to '1' or setting the PNC bit in the internal EIRA

/ ERA to '0' if the corresponding PNC bit in the PNC bit vector is set to '0'

dThe ComM module shall be able to distribute the status of a particular PNC (result of the PNC state machine) across the assigned ComM channels. Therefore ComM shall forward the aggregated state of internal PNC request per communication channel (e.g. bus or network) as PNC bit vector by calling the API Nm\_UpdateIRA(<channel>, <PNC bit vector of aggregated internal PNC requests>). The IRA PNC bit vector designates

• Internal PNC requests are based on ComM user PNC requests and/or PNC re-

dIf the PNC functionality is enabled using the configuration parameter ComMPncEnabled set to TRUE (see [\[ECUC\\_ComM\\_00878\]](#page-186-0)), all actions related to PNC changes

33 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09248,](#page-25-2) [SRS\\_ModeMgm\\_09250](#page-25-3)

• The meaning of the PNC bits is defined in [[\[SWS\\_ComM\\_00825\]](#page-31-0)]

<span id="page-32-2"></span>**[SWS\_ComM\_01061]**

configured in NmIf.c

<span id="page-32-3"></span>**[SWS\_ComM\_01062]**

Note:

Note:

[09249](#page-25-4)

[nel](#page-189-0) (see [\[SWS\\_ComM\\_01061\]](#page-32-2))

the status of the internal PNC requests.c

<span id="page-32-0"></span>**7.1.3 ComM PNC state machine**

<span id="page-32-1"></span>**[SWS\_ComM\_00953]**

quests, due to PNC gateway handling

*Upstream requirements:* [SRS\\_ModeMgm\\_09243](#page-24-2)

shall be executed before the channel related actions (channel related actions, see

dFor every Partial Network Cluster, only one PNC state machine shall be implemented (i.e. one PNC state machine per PNC, independent of the amount of [ComMChan-](#page-189-0)

<span id="page-33-6"></span>d The PNC state machine shall consist of the two main states [COMM\\_PNC\\_FULL\\_-](#page-33-6)

dThe PNC main state [COMM\\_PNC\\_FULL\\_COMMUNICATION](#page-33-6) shall consist of the sub states [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5), [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) and [COMM\\_PNC\\_RE-](#page-109-7)

dEvery state change (listed within the [ComM\\_PncModeType](#page-109-8)), excluding entering of the main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) coming from PowerOff, shall be notified

dState transitions of the PNC state machines in ComM, triggered by a call to ComM\_RequestComMode() shall be executed in the

Comment: Every PNC activation triggers sending of the PNC bit vector n-times, thus it

34 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

by the API call BswM\_ComM\_CurrentPncMode() with the entered PNC state.c

Chapter 7.3).c

[nel](#page-189-0)s).c

<span id="page-33-1"></span>**[SWS\_ComM\_00909]**

<span id="page-33-2"></span>**[SWS\_ComM\_00920]**

<span id="page-33-3"></span>**[SWS\_ComM\_00924]**

<span id="page-33-0"></span>**[SWS\_ComM\_00907]**

<span id="page-33-5"></span>**[SWS\_ComM\_00908]**

<span id="page-33-4"></span>**[SWS\_ComM\_00978]**

[QUESTED](#page-109-7).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09247](#page-25-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09247](#page-25-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09247](#page-25-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09247](#page-25-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09251](#page-25-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09247](#page-25-5)

ComM\_MainFunction\_<Channel.ShortName> only.c

would increase the busload without debouncing.

dThe ComM module shall support up to 504 PNC state machines.c

[COMMUNICATION](#page-33-6) and [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4).c

<span id="page-34-2"></span>**[SWS\_ComM\_00972]**

<span id="page-34-1"></span>**[SWS\_ComM\_00987]**

nel

4. EIRA

<span id="page-34-0"></span>**[SWS\_ComM\_00827]**

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09243](#page-24-2)

a [ComMUser](#page-187-1) by calling the API ComM\_RequestComMode().c

2. ComM user requests of ComM users mapped to that channel

*Upstream requirements:* [SRS\\_ModeMgm\\_09243,](#page-24-2) [SRS\\_ModeMgm\\_09246](#page-25-1)

tionAllowed boolean flag) and "Communication inhibition")c

dThe trigger "[ComMUser](#page-187-1)" represents a notification about a communication request of

dWithin the ComM\_MainFunction\_<Channel.ShortName> of a channel that is mapped to one or more PNCs, the requested state shall be handled in the following order:

1. ComM user requests of ComM users mapped to one or more PNCs of that chan-

3. ERA (if the configuration switch [ComMPncGatewayEnabled](#page-180-0) is set to TRUE)

Comment: Requests are handled in main functions of those channels they affect.

dComM channel requests originating from a PNC state machine shall be treated like user requests for the according channels. This includes impact on ComM channel state machine which comes along with "Communication allowed" (see Communica-

Note: Please refer to (see [Section](#page-83-1) [7.4.1](#page-83-1) for details regarding communication inhibition

35 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled =

> ComM\_EcuM\_WakeUpIndication() [ComMSynchronousWakeUp = TRUE] /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

/BswM\_ComM\_CurrentPncMode() Nm\_UpdateIRA() Channel Full Communication Request() Stop ComMPncPrepareSleepTimer

TRUE AND ComMPncGatewayType is set) ]

COMM\_PNC\_FULL\_COMMUNICATION

COMM\_PNC\_READY\_SLEEP COMM\_PNC\_PREPARE\_SLEEP

within EIRA = 0]

/BswM\_ComM\_CurrentPncMode() Nm\_UpdateIRA() Release Channel Full Communication Request

ComMPncGatewayType is set))]

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = NoCom AND (NOT (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND

within EIRA = 1]

ComM\_Nm\_Update\_EIRA() [PNC bit

ComM\_Nm\_UpdateEIRA() [PNC bit

/BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

/BswM\_ComM\_CurrentPncMode() Stop ComMPncPrepareSleepTimer

COMM\_PNC\_REQUESTED

ComM\_Nm\_Update\_EIRA() [PNC bit within EIRA = 1]

/BswM\_ComM\_CurrentPncMode()

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ]

/BswM\_ComM\_CurrentPncMode() Nm\_UpdateIRA() Channel Full Communication Request()

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ]

/BswM\_ComM\_CurrentPncMode() Nm\_UpdateIRA() Channel Full Communication Request()

<span id="page-35-1"></span>**[SWS\_ComM\_00926]**

from power off.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09243](#page-24-2)

COMM\_PNC\_NO\_COMMUNICATION

ComM\_EcuM\_PNCWakeUpIndication() /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

<span id="page-35-2"></span>PowerOff

**Figure 7.1: PNC State Machine**

dThe PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) shall be the default PNC state

The main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) is the target state as long as the

36 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-35-0"></span>**7.1.3.1 Behavior in PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4)**

PNC is neither requested ECU internally nor requested externally.

AUTOSAR CP R24-11

ComMPncPrepareSleepTimer [expired]

/BswM\_ComM\_CurrentPncMode()

<span id="page-36-3"></span>**[SWS\_ComM\_01063]**

<span id="page-36-2"></span>**[SWS\_ComM\_00990]**

<span id="page-36-4"></span>**[SWS\_ComM\_01064]**

<span id="page-36-0"></span>**[SWS\_ComM\_00932]**

shall be entered.c

entered.c

<span id="page-36-1"></span>**[SWS\_ComM\_01065]**

state.c

to '1').

*Upstream requirements:* [SRS\\_ModeMgm\\_09278](#page-26-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09278](#page-26-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09278](#page-26-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09248](#page-25-2)

[PREPARE\\_SLEEP](#page-109-5) shall be entered.c

dIf the API ComM\_EcuM\_WakeUpIndication() is called in PNC state [COMM\\_PNC\\_NO\\_-](#page-109-4) [COMMUNICATION](#page-109-4), the configuration switch [ComMSynchronousWakeUp](#page-182-0) is set to TRUE (see [\[ECUC\\_ComM\\_00695\]](#page-182-1)) and for all PNCs that reference at least one [ComMChan](#page-189-0)[nel](#page-189-0) via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)), the PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) shall be left and the PNC sub state [COMM\\_PNC\\_-](#page-109-5)

dIf the API ComM\_EcuM\_WakeUpIndication() is called in PNC state [COMM\\_PNC\\_NO\\_-](#page-109-4) [COMMUNICATION](#page-109-4), and the configuration switch [ComMSynchronousWakeUp](#page-182-0) is set to FALSE, the PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) shall be the current

Comment: In case of asynchronous wake up, the PNC state shall stay in [COMM\\_PNC\\_-](#page-109-4) [NO\\_COMMUNICATION](#page-109-4) until the PNC request is received (PNC bit in EIRA/ERAn is set

dIf the API ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see [\[SWS\\_ComM\\_91001\]](#page-140-1)) is called in PNC state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) and the indicated PNC reference at least one [ComMChannel](#page-189-0) via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)), the PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) shall

dWhen at least one [ComMUser](#page-187-1) assigned to this PNC requests "Full Communication" in PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4), this state shall be left and the sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) of the main state [COMM\\_PNC\\_FULL\\_COMMUNICATION](#page-33-6)

dWhen in main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) at least one PNC bit representing this PNC in EIRA changes to '1' and this PNC reference at least one [ComMChan](#page-189-0)[nel](#page-189-0) via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)), the main state [COMM\\_-](#page-109-4) [PNC\\_NO\\_COMMUNICATION](#page-109-4) shall be left and the [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) shall be

37 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

be left and the PNC sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5) shall be entered.c

**7.1.3.1.1 PNC gateway related requirements**

*Upstream requirements:* [SRS\\_ModeMgm\\_09257,](#page-25-6) [SRS\\_ModeMgm\\_09249](#page-25-4)

dWhen in main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) at least one PNC bit representing this PNC in ERAn changes to '1', then the main state [COMM\\_PNC\\_NO\\_COMMUNI-](#page-109-4)[CATION](#page-109-4) shall be left and the sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) shall be entered under

• the parameter [ComMPncGatewayEnabled](#page-180-0) (see [\[ECUC\\_ComM\\_00887\]](#page-180-1)) is set

• this PNC references at least one channel via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) and all referenced channels have the [ComMPncGate-](#page-193-0)

Note: All the channels shall have GW type set which are referred by the PNC irrespective of the type of the reference i.e [ComMChannelPerPnc](#page-202-0) or [ComMChannelPerTx-](#page-203-0)

<span id="page-37-0"></span>**7.1.3.2 On entry of PNC main state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) from**

Note: After switching on the power supply, main state [COMM\\_PNC\\_NO\\_COMMUNICA-](#page-109-4)

dAs long as a specific PNC is in state [COMM\\_PNC\\_FULL\\_COMMUNICATION](#page-33-6) all [ComMChannel](#page-189-0)s which are referenced by this PNC via [ComMChannelPerPnc](#page-202-0) (see

38 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-37-1"></span>**7.1.3.3 Behavior in PNC main state [COMM\\_PNC\\_FULL\\_COMMUNICATION](#page-33-6)**

[\[ECUC\\_ComM\\_00880\]](#page-202-1)) shall be in [COMM\\_FULL\\_COMMUNICATION](#page-158-3).c

[TION](#page-109-4) is entered from PowerOff (see [\[SWS\\_ComM\\_00926\]](#page-35-1))

*Upstream requirements:* [SRS\\_ModeMgm\\_00049](#page-23-3)

<span id="page-37-3"></span>**[SWS\_ComM\_01066]**

the following conditions:

[wayType](#page-193-0) set

**PowerOff**

<span id="page-37-2"></span>**[SWS\_ComM\_00929]**

to TRUE

c

[OnlyPnc](#page-203-0).

<span id="page-38-0"></span>**7.1.3.4 On entry of PNC sub state [COMM\\_PNC\\_REQUESTED](#page-109-7)**

dWhen entering the PNC sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) from COMM\_PNC\_NO\_COM or [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5), this PNC reference at least one [ComMChannel](#page-189-0) via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) and ComMPncWakeupSleepRequestEnabled of this PNC is set to TRUE, BswM\_ComM\_CurrentPNCMode shall be called with [COMM\\_PNC\\_REQUESTED\\_-](#page-109-9) [WITH\\_WAKEUP\\_REQUEST](#page-109-9), instead of calling BswM\_ComM\_CurrentPNCMode with

Note: Notification towards the BswM with [COMM\\_PNC\\_REQUESTED\\_WITH\\_WAKEUP\\_-](#page-109-9) [REQUEST](#page-109-9) is used for Ethernet switch port switching to trigger a wake-up on the network

dWhen entering the PNC sub state [COMM\\_PNC\\_REQUESTED](#page-109-7), then the ComM module shall set the PNC bit with value '1' of the PNC bit representing this PNC within the IRA and forward the aggregated internal PNC requests to each channel which is referenced this PNC by calling Nm\_UpdateIRA(<channel>, <IRA>) under either of the following

• [ComMPncGatewayType](#page-193-0) is not set on any of the [ComMChannel](#page-189-0)s referenced by

dEvery time the sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) is entered from other states, ComM shall request [COMM\\_FULL\\_COMMUNICATION](#page-158-3) for all configured ComM channels which are referenced by this PNC via parameter [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) and where [ComMWakeupSleepRequestEnabled](#page-194-0) is set to

dEvery time the sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) is entered from [C](#page-159-2)OMM\_PNC\_NO\_COM or [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5), ComM shall request

39 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

where the used Ethernet hardware is compatible to the OA TC10 (see [\[2\]](#page-15-3))

*Upstream requirements:* [SRS\\_ModeMgm\\_09248,](#page-25-2) [SRS\\_ModeMgm\\_09249](#page-25-4)

FALSE or not available, even if the channel is already requested.c

• [ComMPncGatewayEnabled](#page-180-0) is set to FALSE

*Upstream requirements:* [SRS\\_ModeMgm\\_00049](#page-23-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09268](#page-26-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09268](#page-26-1)

<span id="page-38-3"></span>**[SWS\_ComM\_01067]**

[COMM\\_PNC\\_REQUESTED](#page-109-7).c

<span id="page-38-2"></span>**[SWS\_ComM\_01068]**

conditions:

c

this PNC

<span id="page-38-1"></span>**[SWS\_ComM\_01069]**

<span id="page-38-4"></span>**[SWS\_ComM\_01070]**

[COMM\\_FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_REQUEST](#page-159-2) for all configured ComM channels which are referenced by this PNC via parameter [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) and where [ComMWakeupSleepRequestEnabled](#page-194-0) is set

dEvery time the sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) is entered from [COMM\\_PNC\\_-](#page-109-6) [READY\\_SLEEP](#page-109-6), ComM shall request [COMM\\_FULL\\_COMMUNICATION](#page-158-3) for all configured ComM channels which are referenced by this PNC via parameter [ComM-](#page-202-0)[ChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) and where [ComMWakeupSleepRe-](#page-194-0)

Comment on [\[SWS\\_ComM\\_01071\]](#page-39-1): Entering from [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) should not result in a wake-up on the network, since the PNC is already requested remotely

dWhen entering the PNC sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) and [ComMPncGate](#page-180-0)[wayEnabled](#page-180-0) is set to TRUE, then ComM shall set the PNC bit with value '1' of the PNC bit representing this PNC within the IRA on all referenced [ComMChannel](#page-189-0)s where [ComMPncGatewayType](#page-193-0) is set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1) and forward the aggregated internal PNC request accordingly to those [ComMChannel](#page-189-0)s by calling

dWhen all [ComMUser](#page-187-1)s assigned to this PNC request "No Communication", the sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) shall be left and the sub state [COMM\\_PNC\\_READY\\_-](#page-109-6) [SLEEP](#page-109-6) shall be entered, if [ComMPncGatewayEnabled](#page-180-0) is set to FALSE or [ComMP-](#page-193-0)

40 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[ncGatewayType](#page-193-0) is not set on all channels which are referenced by this PNC.c

to TRUE, even if the channel is already requested.c

**7.1.3.4.1 PNC gateway related requirements**

*Upstream requirements:* [SRS\\_ModeMgm\\_09268,](#page-26-1) [SRS\\_ModeMgm\\_00049](#page-23-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09248,](#page-25-2) [SRS\\_ModeMgm\\_09249](#page-25-4)

<span id="page-39-0"></span>**7.1.3.5 Behavior in PNC sub state [COMM\\_PNC\\_REQUESTED](#page-109-7)**

[questEnabled](#page-194-0) is set to TRUE, even if the channel is already requested.c

<span id="page-39-1"></span>**[SWS\_ComM\_01071]**

by another ECU

<span id="page-39-3"></span>**[SWS\_ComM\_01072]**

<span id="page-39-2"></span>**[SWS\_ComM\_00938]**

Nm\_UpdateIRA(<channel>, <IRA>)c

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

Note: As long as at least one [ComMUser](#page-187-1) assigned to this PNC requests "Full Communication", [COMM\\_PNC\\_REQUESTED](#page-109-7) will be the current PNC state. Please refer to the

dIn sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) when [ComMPncGatewayEnabled](#page-180-0) is set to FALSE and at least one [ComMUser](#page-187-1) assigned to a specific PNC requests "Full Communication", then ComM shall request [COMM\\_FULL\\_COMMUNICATION](#page-158-3) of those [ComM-](#page-189-0)[Channel](#page-189-0)s which are referenced via [ComMChannelPerTxOnlyPnc](#page-203-0) by this PNC.c

dIn sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) when [ComMPncGatewayEnabled](#page-180-0) is set to FALSE and all [ComMUser](#page-187-1)s assigned to a specific PNC requests "No Communication", then ComM shall request [COMM\\_NO\\_COMMUNICATION](#page-158-4) of those [ComMChannel](#page-189-0)s which

dThe sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) shall be left and the sub state [COMM\\_PNC\\_-](#page-109-6)

• at least one [ComMChannel](#page-189-0) is referenced via [ComMChannelPerPnc](#page-202-0) (see

• all [ComMChannel](#page-189-0)s referenced by this PNC have [ComMPncGatewayType](#page-193-0) param-

dThe sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) shall be left and the sub state [COMM\\_PNC\\_-](#page-109-6)

41 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• all [ComMUser](#page-187-1)s assigned to this PNC request "No Communication"

following requirements.

<span id="page-40-2"></span>**[SWS\_ComM\_01073]**

<span id="page-40-3"></span>**[SWS\_ComM\_01074]**

<span id="page-40-0"></span>**[SWS\_ComM\_00991]**

eter set

<span id="page-40-1"></span>**[SWS\_ComM\_01075]**

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09256](#page-25-7)

*Upstream requirements:* [SRS\\_ModeMgm\\_09256](#page-25-7)

**7.1.3.5.1 PNC gateway related requirements**

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

[\[ECUC\\_ComM\\_00880\]](#page-202-1)) by this PNC

are referenced via [ComMChannelPerTxOnlyPnc](#page-203-0) by this PNC.c

[READY\\_SLEEP](#page-109-6) shall be entered under the following conditions:

• the parameter [ComMPncGatewayEnabled](#page-180-0) is set to TRUE

• the PNC bit representing this PNC equals to '0' in ERAn

*Upstream requirements:* [SRS\\_ModeMgm\\_09246,](#page-25-1) [SRS\\_ModeMgm\\_09249](#page-25-4)

[READY\\_SLEEP](#page-109-6) shall be entered under the following conditions:

• all [ComMUser](#page-187-1)s assigned to this PNC request "No Communication"

• all [ComMChannel](#page-189-0)s referenced by this PNC have [ComMPncGatewayType](#page-193-0) param-

dIn sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) when [ComMPncGatewayEnabled](#page-180-0) is set to TRUE and at least one [ComMUser](#page-187-1) assigned to a specific PNC requests "Full Communication", then ComM shall set the PNC bit representing this specific PNC to value

• which have [ComMPncGatewayType](#page-193-0) parameter set to [COMM\\_GATEWAY\\_TYPE\\_-](#page-194-2)

• referenced either via [ComMChannelPerPnc](#page-202-0) or via [ComMChannelPerTxOn-](#page-203-0)

and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>).c

dIn sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) when [ComMPncGatewayEnabled](#page-180-0) is set to TRUE and the PNC bit representing a specific PNC equals to '1' in at least one ERA, whose corresponding [ComMChannel](#page-189-0) has the [ComMPncGatewayType](#page-193-0) parameter set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1), then ComM shall set the PNC bit representing this

• which have [ComMPncGatewayType](#page-193-0) parameter set to [COMM\\_GATEWAY\\_TYPE\\_-](#page-194-2)

• referenced via [ComMChannelPerPnc](#page-202-0) or via [ComMChannelPerTxOnlyPnc](#page-203-0) by

and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>).c

dIn sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) when [ComMPncGatewayEnabled](#page-180-0) is set to TRUE and at least one [ComMUser](#page-187-1) assigned to a specific PNC requests "Full Communication", then ComM shall request [COMM\\_FULL\\_COMMUNICATION](#page-158-3) of those [ComM-](#page-189-0)[Channel](#page-189-0)s which are referenced via [ComMChannelPerTxOnlyPnc](#page-203-0) by this PNC.c

42 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• the parameter [ComMPncGatewayEnabled](#page-180-0) is set to TRUE

eter NOT set

<span id="page-41-0"></span>**[SWS\_ComM\_01076]**

[PASSIVE](#page-194-2) and

<span id="page-41-1"></span>**[SWS\_ComM\_01077]**

[PASSIVE](#page-194-2) and

this PNC,

<span id="page-41-2"></span>**[SWS\_ComM\_01078]**

[lyPnc](#page-203-0) by this PNC,

*Upstream requirements:* [SRS\\_ModeMgm\\_09256](#page-25-7)

'1' within the IRA of those [ComMChannel](#page-189-0)s

*Upstream requirements:* [SRS\\_ModeMgm\\_09256](#page-25-7)

*Upstream requirements:* [SRS\\_ModeMgm\\_09256](#page-25-7)

specific PNC to value '1' within the IRA of those [ComMChannel](#page-189-0)s

c

<span id="page-42-0"></span>**[SWS\_ComM\_01079]**

TRUE, if

*Upstream requirements:* [SRS\\_ModeMgm\\_09256,](#page-25-7) [SRS\\_ModeMgm\\_09250](#page-25-3)

[COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1),

the IRA of those [ComMChannel](#page-189-0)s

[lyPnc](#page-203-0) by this PNC,

[wayType](#page-193-0) parameter not set,

[PASSIVE](#page-194-2) and

<span id="page-42-1"></span>**[SWS\_ComM\_01080]**

<span id="page-42-2"></span>**[SWS\_ComM\_01081]**

TRUE, if

dIn sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) when [ComMPncGatewayEnabled](#page-180-0) is set to

• all [ComMUser](#page-187-1)s assigned to a specific PNC request "No Communication" and

then ComM shall set the PNC bit representing this specific PNC to value '0' within

and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>).c

dIn sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) when [ComMPncGatewayEnabled](#page-180-0) is set to

• all [ComMUser](#page-187-1)s assigned to a specific PNC request "No Communication" and

then ComM shall set the PNC bit representing this specific PNC to value '0' within

the IRA of all [ComMChannel](#page-189-0)s which are referenced by this PNC and forward the up-

dIn sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) when [ComMPncGatewayEnabled](#page-180-0) is set to TRUE and all [ComMUser](#page-187-1)s assigned to a specific PNC request "No Communication", then ComM shall request [COMM\\_NO\\_COMMUNICATION](#page-158-4) of those [ComMChannel](#page-189-0)s which

43 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• the [ComMChannel](#page-189-0)s which are referenced by this PNC have the [ComMPncGate-](#page-193-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09256,](#page-25-7) [SRS\\_ModeMgm\\_09250](#page-25-3)

dated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>)c

*Upstream requirements:* [SRS\\_ModeMgm\\_09256,](#page-25-7) [SRS\\_ModeMgm\\_09250](#page-25-3)

are referenced via [ComMChannelPerTxOnlyPnc](#page-203-0) by this PNC.c

• the PNC bit representing this specific PNC equals to '0' in ERAn, whose corresponding [ComMChannel](#page-189-0) has the [ComMPncGatewayType](#page-193-0) parameter set to

• which have [ComMPncGatewayType](#page-193-0) parameter set to [COMM\\_GATEWAY\\_TYPE\\_-](#page-194-2)

• which are referenced via [ComMChannelPerPnc](#page-202-0) or via [ComMChannelPerTxOn-](#page-203-0)

<span id="page-43-0"></span>**[SWS\_ComM\_01082]**

[TYPE\\_ACTIVE](#page-194-1),

[TYPE\\_PASSIVE](#page-194-2)

c

[\[ECUC\\_ComM\\_00880\]](#page-202-1)),

*Upstream requirements:* [SRS\\_ModeMgm\\_09269](#page-26-2)

dWhen a request to forward a synchronized PNC shutdown has been indicated via a call of ComM\_Nm\_ForwardSynchronizedPncShutdown(<channel>, <PNC bit vector>)

• all corresponding PNC bits are set to '0' in ERAn of all channels which are referenced by this PNC via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) where the channel attribute [ComMPncGatewayType](#page-193-0) is set to [COMM\\_GATEWAY\\_-](#page-194-1)

• the PNC is indicated for a shutdown (PNC bit set to '1' in the given PNC bit vector)

• the indicated channel has [ComMPncGatewayType](#page-193-0) set to [COMM\\_GATEWAY\\_-](#page-194-2) [TYPE\\_PASSIVE](#page-194-2) and the channel is referenced via [ComMChannelPerPnc](#page-202-0) (see

• ComM shall set the ERA bit to '0' of this PNC in the ERA of all channels which are referenced by this PNC via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) where the channel attribute [ComMPncGatewayType](#page-193-0) is set to [COMM\\_GATEWAY\\_-](#page-194-2)

• ComM shall call Nm\_RequestSynchronizedPncShutdown (<channel>, <PncId>) for each <channel> with <PncId> of the current handled PNC, where [ComMP](#page-193-0)[ncGatewayType](#page-193-0) is set to "[COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1)" and the channel is

• The sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) shall be left and the sub state [COMM\\_-](#page-109-6)

• Every time an intermediate PNC coordinator (PNC coordinator which have at least one [ComMChannel](#page-189-0) with [ComMPncGatewayType](#page-193-0) set to [COMM\\_GATEWAY\\_-](#page-194-2) [TYPE\\_PASSIVE](#page-194-2)) receive a Nm frame as PN shutdown message from the toplevel PNC coordinator, ComM shall immediately release the PNC, forward the PNC bit vector of the PN shutdown message and request a synchronized PNC shutdown (request to transmit a PN shutdown message) on those [ComMChan](#page-189-0)[nel](#page-189-0)s which are are assigned to the affected PNC and where [ComMPncGate-](#page-193-0)

44 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

referenced via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1))

within the call of [ComM\\_Nm\\_ForwardSynchronizedPncShutdown](#page-136-4)

• [ComMSynchronizedPncShutdownEnabled](#page-182-2) is set to TRUE,

then the ComM module shall perform the following actions:

[PNC\\_READY\\_SLEEP](#page-109-6) shall be entered

[wayType](#page-193-0) is set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1)

Comment on [[\[SWS\\_ComM\\_01082\]](#page-43-0)]:

in sub-state [COMM\\_PNC\\_REQUESTED](#page-109-7) and all following conditions apply:

• all ComM users assigned to this PNC request "No Com",

• ComM has to ensure that the procedure upon the reception of Nm frame as PN shutdown message has to be performed as fast as possible, to minimize the delay

• The forwarding of a synchronized PNC shutdown is not performed if a local user has indicated to request the affected PNC, or a PNC request was received via a ComM channel with [ComMPncGatewayType](#page-193-0) set to [COMM\\_GATEWAY\\_TYPE\\_-](#page-194-1) [ACTIVE](#page-194-1). The request for a PNC either local requested or remotely requested

• Synchronized PNC shutdown handling is only performed if the indicated PNCs

dIf a request to forward a synchronized PNC shutdown has been indicated via a call of ComM\_Nm\_ForwardSynchronizedPncShutdown(<channel>) for this PNC, the PNC is qualified to be released and the precondition to forward the synchronized PNC request are not fulfilled (see [\[SWS\\_ComM\\_01082\]](#page-43-0)), then the ComM module shall reject to perform the forwarding of a synchronized PNC shutdown and if [ComMPncN](#page-198-4)[mRequest](#page-198-4) is set to TRUE, then ComM shall request the network again by invoking Nm\_NetworkRequest for all [ComMChannel](#page-189-0)s which are assigned to this PNC, even

though the current state of an affected channel is already "Full communication"c

dIf [ComMSynchronizedPncShutdownEnabled](#page-182-2) is set to TRUE and [ComMPncGate](#page-193-0)[wayType](#page-193-0) set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1) on all ComM channels assigned to this PNC, the API Nm\_RequestSynchronizedPncShutdown (<channel>, <PncId>) shall be called, whereat <channel> represent the current handled [ComMChannel](#page-189-0) and <Pn-

• The channel is referenced via [ComMChannelPerPnc](#page-202-0) (see

Comment on [\[SWS\\_ComM\\_01083\]](#page-44-0): Everytime a PNC is released, synchronized PNC shutdown is configured and the ECU act as a top-level PNC coordinator for this PNC, a PN shutdown message has to be transmitted on the affected [ComMChannel](#page-189-0)s. Therefore ComM forward the PNC bit vector regarding the detection of a released PNC to NmIf by calling Nm\_RequestSynchronizedPncShutdown for each [ComMChannel](#page-189-0) the

45 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09269,](#page-26-2) [SRS\\_ModeMgm\\_09249](#page-25-4)

cId> the [ComMPncId](#page-201-1) of this PNC under the following conditions:

• all [ComMUser](#page-187-1)s assigned to this PNC request "No Communication"

• corresponding PNC bit in ERAn is equal to "0"

[\[ECUC\\_ComM\\_00880\]](#page-202-1)) by this PNC

always overrule a request for a synchronized PNC shutdown.

(given within the PNC bit vector) reside in [COMM\\_PNC\\_REQUESTED](#page-109-7)

of the synchronized PNC shutdown

*Upstream requirements:* [SRS\\_ModeMgm\\_09269](#page-26-2)

<span id="page-44-1"></span>**[SWS\_ComM\_01097]**

<span id="page-44-0"></span>**[SWS\_ComM\_01083]**

c

PNC is assigned to. NmIf is forwarding the call to the affected <Bus>Nm. The PN

dIn sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) if ComM0PncVectorAvoidance is set to TRUE and all PNC bits in the calculated IRA of a [ComMChannel](#page-189-0) referenced via [ComMChan](#page-202-0)[nelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) are set to '0', the ComM module shall release this [ComMChannel](#page-189-0). As soon as at least one bit in the IRA changes back to '1'

Comment on [\[SWS\\_ComM\\_01084\]](#page-45-4): As long as a PNC is requested remotely (i.e. at least one PNC bit within ERAn assigned to this PNC equals '1') and the configuration switch [ComMPncGatewayEnabled](#page-180-0) is set to TRUE, [COMM\\_PNC\\_REQUESTED](#page-109-7) will be the

dWhen entering the PNC sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) from [COMM\\_PNC\\_RE-](#page-109-7)[QUESTED](#page-109-7), then the PNC bit representing this PNC within the IRA shall be set to value '0' and the aggregated internal PNC requests shall be forwarded to each channel which

dWhen entering the PNC sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) from [COMM\\_-](#page-109-7) [PNC\\_REQUESTED](#page-109-7), ComM shall release the [COMM\\_FULL\\_COMMUNICATION](#page-158-3) request for all configured ComM channels referenced via [ComMChannelPerPnc](#page-202-0) (see

As long as the PNC is requested (i.e. the PNC bit representing this PNC within EIRA equals '1') and no [ComMUser](#page-187-1) assigned to this PNC requests "Full Communication",

46 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

shutdown message is transmitted within the <Bus>Nm\_Mainfunction.

again, the ComM module shall request this [ComMChannel](#page-189-0) again.c

<span id="page-45-0"></span>**7.1.3.6 On entry PNC sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6)**

*Upstream requirements:* [SRS\\_ModeMgm\\_09248,](#page-25-2) [SRS\\_ModeMgm\\_09250](#page-25-3)

<span id="page-45-1"></span>**7.1.3.7 Behavior in PNC sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6)**

[COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) will be the current state.

is referenced by this PNC by calling Nm\_UpdateIRA(<channel>, <IRA>)c

<span id="page-45-4"></span>**[SWS\_ComM\_01084]**

current PNC state.

<span id="page-45-3"></span>**[SWS\_ComM\_01085]**

<span id="page-45-2"></span>**[SWS\_ComM\_01086]**

*Upstream requirements:* [SRS\\_ModeMgm\\_00049](#page-23-3)

[\[ECUC\\_ComM\\_00880\]](#page-202-1)) by this PNCc

*Upstream requirements:* [SRS\\_ModeMgm\\_09256](#page-25-7)

<span id="page-46-2"></span>**[SWS\_ComM\_00940]**

<span id="page-46-1"></span>**[SWS\_ComM\_01087]**

"Full Communication".c

<span id="page-46-3"></span>**[SWS\_ComM\_01088]**

to TRUE,

c

[wayType](#page-193-0) set

<span id="page-46-4"></span>**[SWS\_ComM\_00952]**

initial value.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09248](#page-25-2)

[09248](#page-25-2)

**7.1.3.7.1 PNC gateway related requirement**

*Upstream requirements:* [SRS\\_ModeMgm\\_09248](#page-25-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_09279](#page-26-3)

[PREPARE\\_SLEEP](#page-109-5) shall be entered.c

dIf the PNC is released (i.e. the PNC bit representing this PNC within EIRA equals '0'), the sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) shall be left and the sub state [COMM\\_PNC\\_-](#page-109-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09246,](#page-25-1) [SRS\\_ModeMgm\\_09247,](#page-25-5) [SRS\\_ModeMgm\\_-](#page-25-2)

dThe sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) shall be left and the sub state [COMM\\_PNC\\_-](#page-109-7) [REQUESTED](#page-109-7) shall be entered if at least one [ComMUser](#page-187-1) assigned to this PNC requests

dWhen in sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) at least one PNC bit representing this PNC in ERAn changes to '1', the sub state [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6) shall be left and the sub state [COMM\\_PNC\\_REQUESTED](#page-109-7) shall be entered under the following conditions:

• the parameter [ComMPncGatewayEnabled](#page-180-0) (see [\[ECUC\\_ComM\\_00887\]](#page-180-1)) is set

• this PNC references at least one channel via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) and the referenced channels have the [ComMPncGate-](#page-193-0)

dIf the sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5) is entered, the timer [ComMPncPre](#page-180-2)[pareSleepTimer](#page-180-2) (see [\[ECUC\\_ComM\\_00841\]](#page-180-3)) shall be started with the configured

47 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-46-0"></span>**7.1.3.8 On entry of PNC sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5)**

<span id="page-47-0"></span>**7.1.3.9 Behavior in PNC sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5)**

[SLEEP](#page-109-5) will be the current state.

*Upstream requirements:* [SRS\\_ModeMgm\\_09279](#page-26-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

[PNC\\_REQUESTED](#page-109-7) state shall be entered.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

**7.1.3.9.1 PNC gateway related requirements**

[mer](#page-180-2) shall be stopped under the following conditions:

*Upstream requirements:* [SRS\\_ModeMgm\\_09248,](#page-25-2) [SRS\\_ModeMgm\\_09249](#page-25-4)

[PNC\\_READY\\_SLEEP](#page-109-6) shall be entered.c

state [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) shall be entered.c

<span id="page-47-4"></span>**[SWS\_ComM\_00947]**

<span id="page-47-1"></span>**[SWS\_ComM\_00948]**

<span id="page-47-2"></span>**[SWS\_ComM\_00950]**

<span id="page-47-3"></span>**[SWS\_ComM\_01089]**

to TRUE,

As long as the timer [ComMPncPrepareSleepTimer](#page-180-2) (see [\[ECUC\\_ComM\\_00841\]](#page-180-3)) is running and no changes in [ComMUser](#page-187-1), EIRA or ERAn occur, [COMM\\_PNC\\_PREPARE\\_-](#page-109-5)

dWhen the timer [ComMPncPrepareSleepTimer](#page-180-2) (see [\[ECUC\\_ComM\\_00841\]](#page-180-3)) expires, the PNC sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5) shall be left and the PNC main

dWhen in [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5) at least one [ComMUser](#page-187-1) assigned to this PNC requests "Full Communication", the [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5) state shall be left. The timer [ComMPncPrepareSleepTimer](#page-180-2) shall be stopped and the sub state [COMM\\_-](#page-109-7)

dWhen in [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5) the PNC bit representing this PNC within EIRA changes to '1' and this PNC references at least one channel via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)), the sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5) shall be left. The timer [ComMPncPrepareSleepTimer](#page-180-2) shall be stopped and the sub state [COMM\\_-](#page-109-6)

dWhen in sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5) at least one PNC bit representing this PNC in ERAn changes to '1', then sub state [COMM\\_PNC\\_PREPARE\\_SLEEP](#page-109-5) shall be left, [COMM\\_PNC\\_REQUESTED](#page-109-7) shall be entered and timer [ComMPncPrepareSleepTi-](#page-180-2)

• the parameter [ComMPncGatewayEnabled](#page-180-0) (see [\[ECUC\\_ComM\\_00887\]](#page-180-1)) is set

48 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• this PNC references at least one channel via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) and the referenced channels have the [ComMPncGate-](#page-193-0)

The PNC Gateway feature is used to span (logical) partial network clusters across bus / communication channel boundaries, "gatewaying" PNC requests from one bus/network to the others. (Therefore, for a PNC gateway to exist, it needs to be connected to

To do so, the PNC gateway configuration contains information for each PNC which physical channels are required to reach all members of that PNC (PNC-to-channel-

The PNC gateway collects PNC requests from all of its multiple active channels (which are called active since it actively keeps them awake, if required) and aggregates them. The PNC gateway sends the aggregated PNC state in the network to all its active channels, which causes all nodes to have the same view on the global PNC request

If the PNC gateway is not the topmost PNC gateway in the network hierarchy, the PNC gateway will also send the aggregated PNC request state of all subordinate nodes, plus its own internal request state, to its superior PNC coordinator, which is connected via the so-called "passive" channel (which is called passive because it's the opposite

The superior PNC coordinators will aggregate the subordinate coordinators' PNC request states, so the top level coordinator will know about all active PNC requests in the

Subordinate PNC coordinators forward the PNC request information received on their passive channel to their active channels to distribute the top level coordinators holistic view of the PNC request state to all leaf nodes in the logical hierarchy, so every node

A PNC coordinator must never aggregate and send back the information received via its passive channel in order not to create an endless mirroring loop of "phantom PNC

49 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

network, and send that info to the subordinate nodes.

in the system is on the same page regarding the PNC request state.

[wayType](#page-193-0) set

<span id="page-48-0"></span>**7.1.4 PNC Gateway**

multiple physical channels.)

mapping, see [Figure](#page-49-1) [7.2\)](#page-49-1).

state as the gateway.

of active).

requests".

c

ComM

PNC Gateway

Bus X Bus Y

ECU

PNC1

PNC3

<span id="page-49-1"></span>**Figure 7.2: PNC-to-channel-mapping**

The PNC to channel mapping is provided statically by configuration. Additionally, the optional feature Dynamic PNC-to-channel-mapping (see chapter [7.5\)](#page-88-0) could be used to

Note that when PNC Gateway is active and even if a PNC is only assigned to one channel, coordination might occur when request comes in from another channel where PNC is not assigned to. This is intended as there might be only PNC-requestor on the

Comment: When a Partial Network is assigned to more than one [ComMChannel](#page-189-0) than this PNC is coordinated either on all affected [ComMChannel](#page-189-0)s or not at all (see [\[12,](#page-15-11)

Note: If PNCs are assigned to different [ComMChannel](#page-189-0)s and those [ComMChannel](#page-189-0)s are not coordinated by a PNC gateway, then the network topology and communication design has to ensure, that the affected [ComMChannel](#page-189-0)s are requested and released to the same point in time. If PNCs are used, an application should not care about [ComMChannel](#page-189-0) states, and additionally, ComM will not take care about [ComMChannel](#page-189-0) states for this use case, since the PNC coordination for those [ComMChannel](#page-189-0)s is not performed. Or in other words, if a PNC is requested (passively) then also all referenced [ComMChannel](#page-189-0)s shall be requested (passively), because an application expects that all [ComMChannel](#page-189-0)s assigned to this PNCs reside in [COMM\\_FULL\\_COMMUNICATION](#page-158-3).

[Figure](#page-50-2) [7.3](#page-50-2) depict an example for a PNC gateway (Node2) with not coordinated [ComM-](#page-189-0)

50 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

other channel which is not interested in being kept awake by this PNC.

<span id="page-49-0"></span>**7.1.4.1 Support for not coordinated PNCs assigned to multiple channels**

ECU

PNC 1 PNC 2 PNC 3 (…)

extend the PNC-to-channel mapping during run-time.

Bus X x x

System Template] [constr\_5094]).

[Channel](#page-189-0)s

Bus Y x x

(…)

AUTOSAR CP R24-11

ECU

ECU

PNC1

PNC2

AUTOSAR CP R24-11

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

**Figure 7.3: Example for a PNC gateway with not coordinated [ComMChannel](#page-189-0)s (see Node2)**

Note: Even if the configuration parameter [ComMPncGatewayEnabled](#page-180-0) (see [\[ECUC\\_ComM\\_00887\]](#page-180-1)) is TRUE and the parameter [ComMPncGatewayType](#page-193-0) is set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1) for a [ComMChannel](#page-189-0) (see [\[ECUC\\_ComM\\_00842\]](#page-193-1)), the active PNC gateway still behaves as shown in [Figure](#page-35-2) [7.1](#page-35-2) ["PNC State Machine"](#page-35-2).

Comment: An active PNC gateway on a system channel shall be the last node on a

Comment: If the PNC bit for a PNC is equal to zero in all ERAn, no other node than

Comment: The passively coordinated channels exist only if they are connected to more than one PNC gateway. If the PNC gateway functionality of ComM is enabled ([ComMP](#page-180-0)[ncGatewayEnabled](#page-180-0) is set to TRUE) ComM channels mapped to this PNC gateway

51 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<sup>A</sup> <sup>P</sup> ComMPncGatewayType set

<span id="page-50-0"></span>**7.1.4.2 Active PNC Gateway**

system channel that releases a PNC.

<span id="page-50-1"></span>**7.1.4.3 Passive PNC Gateway**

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

<span id="page-50-2"></span>to ACTIVE

can be set to type active or passive ([COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1) or [COMM\\_GATE-](#page-194-2)[WAY\\_TYPE\\_PASSIVE](#page-194-2)). If a ComM channel is mapped to two different PNC gateways, only one gateway coordinates this channel actively, while the other passively. That means, a PNC gateway is always mapped to at least one ComM channel type active

Comment: A PNC gateway requests the PNC if a local ComM user requests the PNC or at least one PNC bit within ERA originate from the actively coordinated system

Comment to [\[SWS\\_ComM\\_01079\]](#page-42-0) and [\[SWS\\_ComM\\_01080\]](#page-42-1): A PNC gateway calculates the PNCs bit value in the ERA Tx PNC bit vectors to be sent for a passively coordinated channel, in the same manner as the PNC bit value in ERA for an actively coordinated channel, but sets the PNC's bit to '0' according to the rules of

A PN topology always reflects a hierarchical topology, where the so-called top-level PNC coordinator is located on the highest level. On the subordinated levels multiple

52 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

so-called intermediate PNC coordinators and PNC leaf nodes could reside.

and may be mapped to one or some ComM channels type passive.

channels of a passive PNC gateway is not equal to 0.

[\[SWS\\_ComM\\_01079\]](#page-42-0) and [\[SWS\\_ComM\\_01080\]](#page-42-1).

<span id="page-51-0"></span>**7.1.4.4 Synchronized PNC shutdown**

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

AUTOSAR CP R24-11

<sup>N</sup> ComMPncGatewayType

NOT set

ComMPncGatewayType set

to PASSIVE

**Figure 7.4: Example for a partial network (PN) topology that reflect the hierarchy**

Figure 5 shows PNC-Coor1 as top-level PNC coordinator, PNC-Coor2 as intermediate PNC coordinator, Node1 and Node2 as PNC leaf node which resides on the lowest level of the PN topology. For example, if Node1 requests PNC1, then the PNC request is propagated across the PN to the top-level PNC coordinator. The top-level PNC coordinator "takes over" the PNC request and ensures that the PNC request is distributed across the PN. Therefore the top-level PNC coordinator mirrors back the PNC request on channel 1 (PNC-Coor1.Ch1) and forward the PNC request to channel 2 (PNC-Coor2.Ch2). If for example Node1 releases PNC1 and no other ECU in the network has PNC1 requested, then Node1 will still receive Nm frames from the top-level PNC coordinator where the PNC1 is requested. The release of the PNC leaf node is not forwarded immediately across the PN topology from the PNC leaf node to the top-level PNC coordinator. The release of a PNC is delayed by the PN reset time on each PN topology level. If the top-level PNC coordinator detects that a PN reset timer for a particular PNC expires, then no other ECU in the PN request this PNC. The top-level PNC coordinator resets the PN reset timer of the released PNC once more and transmits a so-called PN shutdown message to ensure a nearly synchronized shutdown of the PNC, across all PN levels from the top-level PNC coordinator down to the PNC leaf nodes. An intermediate PNC coordinator reacts immediately upon reception

53 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

on a PN shutdown message. Therefore the intermediate PNC coordinator releases the indicated PNC, resets the PN reset timer once more and forwards the PN shutdown message on all [ComMChannel](#page-189-0)s which are actively coordinated and assigned to the affected PNC. Thus, all PNC state machines of the released PNC across all PN level from the top-level PNC coordinator down to the PNC leaf nodes reside in [COMM\\_PNC\\_-](#page-109-6) [READY\\_SLEEP](#page-109-6) and reset the corresponding PN reset timer nearly at the same point in time. This will lead to a synchronized PNC shutdown to avoid timeouts on application

Please refer also to the sequence diagrams [Figure](#page-171-0) [9.5,](#page-171-0) [Figure](#page-172-0) [9.6](#page-172-0) and [Figure](#page-173-0) [9.7](#page-173-0) which depict the handling of a synchronized PNC shutdown in the role of a top-level

• For [ComMChannel](#page-189-0)s which are configured for a uni-directional PNC handling (see

• For PNCs which reference a [ComMChannel](#page-189-0) via the parameter [ComMChan](#page-203-0)[nelPerTxOnlyPnc](#page-203-0) (see [7.1.6.3\)](#page-60-0), no synchronized PNC shutdown is performed.

According to chapter [7.1.4.4](#page-51-0) a PN topology always have at least one top-level PNC coordinator. The top-level PNC coordinator for a particular PNC is designated if all [ComMChannel](#page-189-0)s have [ComMPncGatewayType](#page-193-0) set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1) where this particular PNC is assigned to (see [\[SWS\\_ComM\\_01083\]](#page-44-0)). For different PNCs it is possible to have different top-level PNC coordinators. For the same PNC usually one top-level PNC coordinator is used (see [Figure](#page-54-0) [7.5\)](#page-54-0). But it is also possible to have multiple top-level PNC coordinators for the same PNC, if the PN topology fulfill the design constraint of SystemTemplate constr\_pnc90. [Figure](#page-55-0) [7.6](#page-55-0) shows an example

54 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

PNC coordinator and an intermediate PNC coordinator.

[7.1.6.2\)](#page-59-2), no synchronized PNC shutdown is performed.

<span id="page-53-0"></span>**7.1.4.5 Support for multiple top-level PNC coordinators**

of valid PN with multiple top-level PNC coordinators of the same PNC.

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

<sup>A</sup> <sup>P</sup> ComMPncGatewayType set

Ch1 N

PNC-Coor1 [PNC1, PNC2]

> A Ch2

> > **PNC-Coor3**

**Node2**

<span id="page-54-0"></span>to PASSIVE

**Figure 7.5: One top-level PNC coordinator per PNC**

In [Figure](#page-54-0) [7.5](#page-54-0) PNC-Coor1 act as top-level PNC coordinator for PNC1 and PNC2. PNC-Coor3 act as top-level PNC coordinator for PNC3. Thus, if synchronized PNC shutdown is enabled, then PNC-Coor1 is responsible to initiate a synchronized PNC shutdown for PNC1 and PNC2. PNC-Coor3 is responsible to initiate a synchronized PNC

55 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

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

AUTOSAR CP R24-11

**Node3**

NOT set

[PNC3]

<sup>N</sup> ComMPncGatewayType

N Ch1

<span id="page-55-0"></span>**Figure 7.6: Multiple top-level PNC coordinators of the same PNC**

In [Figure](#page-55-0) [7.6](#page-55-0) PNC-Coor2 and PNC-Coor3 act as top-level PNC coordinator for PNC3. For a proper behaviour, the NM filter mask at PNC-Coor3.Ch1 need to be configured such that PNC3 bit pass the filter. If synchronized PNC shutdown is enabled, then the

• if PNC-Coor2 request the PNC3, then this PNC request is forwarded by PNC-

• if only PNC-Coor2 has requested PNC3 and PNC-Coor2 release PNC3, then PNC-Coor2 transmit a PN shutdown message. PNC-Coor3 forward the synchronized PNC shutdown to PNC-Coor3.Ch3 (see [\[SWS\\_ComM\\_01082\]](#page-43-0)). Therefore PNC3 synchronously shutdown on all affected nodes from PNC-Coor2, across PNC-Coor3 down to Node3. Thus, PNC-Coor2 act as the top-level coordinator

• If only Node3 request PNC3, then PNC-Coor3 consider only PNC-Coor3.Ch3 to mirror back the PNC request. The PNC request is not forwarded to any other

channel for this PNC request, since PNC3 reference only PNC-Coor3.Ch3.

56 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

expected behaviour should be as described in the following point:

Coor3 to Node3

for PNC3 in that scenario.

• If only Node3 has requested PNC3 and Node3 release PNC, then PNC-Coor3 transmit a PN shutdown message on PNC-Coor3.Ch3. Thus, PNC-Coor3 act as

• If Node3 and PNC-Coor2 has requested PNC3 and Node3 release PNC3, then

• If Node3 and PNC-Coor2 has requested PNC3 and PNC-Coor2 release PNC3, then PNC-Coor2 transmit a PN shutdown message on PNC-Coor2.Ch3. PNC-Coor3 will not forward the PN shutdown request on PNC-Coor3-Ch3, since ERA of PNC-Coor3.Ch3 still contain PNC3 request from Node3 (see [\[SWS\\_ComM\\_01082\]](#page-43-0)). Thus, PNC-Coor2 will asynchronously shutdown PNC3, since PNC-Coor3 will consider the PNC request from Node3 as long as Node3 request PNC3. After Node3 has released PNC3, PNC-Coor3 and Node3 shutdown PNC3 synchronously, sinc PNC-Coor3 act as top-level PNC coordinator

Note: The network topology and communication design has to ensure a valid and

This feature adds the possibility to update the PNC-to-channel-mapping of the PNC Gateway during runtime. This update works via a request-response-based learning process of all participating Nodes. When Partial Network learning is requested within the Nm PDUs, all participating Nodes will respond their current PNC membership on the corresponding channel and the PNC Gateway then updates the current PNC-to-

<span id="page-56-2"></span>**[SWS\_ComM\_CONSTR\_00004]** dIf at least one channel is referenced by a PNC by using [ComMChannelPerTxOnlyPnc](#page-203-0), then [ComMDynamicPncToChannelMapping-](#page-179-0)[Support](#page-179-0) shall be set to FALSE. Otherwise the configuration is invalid. A configuration

dIf the function ComM\_Nm\_PncLearningBitIndication has been called on a channel where ComMDynamicPncToChannelMappingEnabled is set to TRUE or when ComM calls Nm\_PnLearningRequest on a channel ComM shall set the PNC Learning Phase

57 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

the top-level coordinator for PNC3 in that scenario.

<span id="page-56-0"></span>**7.1.5 Dynamic PNC-to-channel-mapping (optional)**

tool shall reject such a configuration as invalid (error).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09260](#page-25-8)

to active for the according channel.c

supported PN topology

channel-mapping accordingly.

<span id="page-56-1"></span>**[SWS\_ComM\_01026]**

the PNC3 request of PNC-Coor2 keep PNC3 requested.

<span id="page-57-2"></span>**[SWS\_ComM\_01029]**

<span id="page-57-0"></span>**[SWS\_ComM\_01028]**

c

circles.

<span id="page-57-1"></span>**[SWS\_ComM\_01090]**

or passive)

*Upstream requirements:* [SRS\\_ModeMgm\\_09261](#page-25-9)

to TRUE considering the following rules:

*Upstream requirements:* [SRS\\_ModeMgm\\_09265](#page-26-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_09261](#page-25-9)

following actions shall be performed:

Learning Phase to inactive for the according channel.c

[ToChannelMappingEnabled](#page-191-0) is set to TRUE

dIf [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE and function ComM\_Nm\_RepeatMessageLeftIndication has been called ComM shall set the PNC

dIf [ComMPncGatewayEnabled](#page-180-0) is set to TRUE and the function ComM\_Nm\_PncLearningBitIndication has been called for a channel either of the

• when ComM\_Nm\_PncLearningBitIndication is called for a channel where [ComMPncGatewayType](#page-193-0) is set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1), ComM shall forward the Learning Request by calling Nm\_PnLearningRequest on all further coordinated ComM channels (active or passive) with [ComMDynamicPnc-](#page-191-0)

• when ComM\_Nm\_PncLearningBitIndication is called for a channel where [ComMPncGatewayType](#page-193-0) is set to [COMM\\_GATEWAY\\_TYPE\\_PASSIVE](#page-194-2), ComM shall forward the Learning Request by calling Nm\_PnLearningRequest on ComM channels with [ComMPncGatewayType](#page-193-0) set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1)

and [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE

Rational: Partial network learning bit needs to be forwarded to all nodes in the network but it needs not to be mirrored back even in the case when network topology contains

dIf [ComMPncGatewayEnabled](#page-180-0) and ComMPncDynamicMappingSupport are set to TRUE and when the PNC Learning Phase is active, then ComM shall forward received ERA Rx information on channels where [ComMDynamicPncToChannelMappingEn](#page-191-0)[abled](#page-191-0) is set to TRUE. ComM shall set the affected PNC bit(s) in all affected ERAn on all other channels where [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set

• Rx ERA received on channels with [ComMPncGatewayType](#page-193-0) set to [COMM\\_GATE-](#page-194-1)[WAY\\_TYPE\\_ACTIVE](#page-194-1) shall be forwarded on all other coordinated channels (active

• Rx ERA received on channel with [ComMPncGatewayType](#page-193-0) set to [COMM\\_GATE-](#page-194-2)[WAY\\_TYPE\\_PASSIVE](#page-194-2) shall be forwarded on all other channels where [ComMPnc-](#page-193-0)

58 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[GatewayType](#page-193-0) set to [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1)

c

runtime.

<span id="page-58-4"></span>**[SWS\_ComM\_01091]**

*Status:* DRAFT

<span id="page-58-0"></span>**7.1.5.1 Update PNC-to-channel-mapping**

*Upstream requirements:* [SRS\\_ModeMgm\\_09258](#page-25-10)

ERA has been set to "1" for the according PNC.c

<span id="page-58-1"></span>**7.1.5.2 PNC Membership Forwarding**

ships received from other channels.

<span id="page-58-2"></span>**[SWS\_ComM\_01092]**

<span id="page-58-3"></span>**[SWS\_ComM\_01093]**

The PNC Gateway needs to be capable to update its PNC-to-channel Mapping on

dIf [ComMPncGatewayEnabled](#page-180-0) is set to TRUE and when the PNC Learning Phase is active and an PNC bit in the ERA is set to "1" on a channel where [ComMDynam](#page-191-0)[icPncToChannelMappingEnabled](#page-191-0) is set to TRUE ComM shall set PNC-to-channel Mapping to 1 for every ComMPnc on the according channel where this PNC bit in the

Every participating Node has to transmit its current PNC membership during PNC Learning phase. The PNC Gateway needs additionally also forward PNC member-

dIf [ComMPncGatewayEnabled](#page-180-0) is set to FALSE and when the PNC Learning Phase is active, the ComM shall set the corresponding PNC bits in the IRA with the value of the current PNC membership and call Nm\_UpdateIRA(<channel>, <IRA>) for all ComM channels where [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE.c

dIf [ComMPncGatewayEnabled](#page-180-0) is set to TRUE and when the PNC Learning Phase is active, the ComM shall call Nm\_UpdateIRA(<channel>, <IRA>) for all ComM channels where [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE with the IRA set with the value of the current PNC membership merged with the PNC information

59 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09262,](#page-26-5) [SRS\\_ModeMgm\\_09250](#page-25-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09261,](#page-25-9) [SRS\\_ModeMgm\\_09250](#page-25-3)

that needs to be forwarded according to [\[SWS\\_ComM\\_01090\]](#page-57-1).c

<span id="page-59-0"></span>**7.1.6 Partial Networking Configuration Hints**

The partial network configuration has to consider the configuration of the corresponding PN filter mask in NM of the corresponding NM-channels. If using a SystemDescriptionExtract to configure the BSW stack and the modelled partial network is available within the SystemDescriptionExtract, then the PN filter mask is derived automatically per each NM-channel. It is up to the integration process and the integration restriction to change the PN filter mask manually after the derivation. The integration process and

The following chapters describe the supported use cases to be considered for a proper

This means, that PNC requests are always transferred in both directions. The handling

• PNC gateways forward incoming (external) PNC request and mirror them back

Thus, ComM transmit and handle received PNC requests for a PNC on those [ComM-](#page-189-0)[Channel](#page-189-0)s, where a particular PNC refer to the [ComMChannel](#page-189-0) by using the parameter [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)). The correctness of received PNCs within the PNC bit vector according to the [ComMChannel](#page-189-0) assignment has to be ensured by a proper configuration of the PN filter mask per NM-channel in the NmIf.

Note: ComM doesn't check the correctness of the received PNC according to the

• For EIRA updates, ComM has no possibility to check on which [ComMChannel](#page-189-0) the PNC request was received, since the [ComMChannel](#page-189-0) information is not forwarded

• For ERA updates, a check could be done, but it was decided in AUTOSAR to

In both cases (PNC gateway use case and none PNC gateway) the PN filter mask of a NM-channel have to pass all PNCs which are reference the corresponding [ComM-](#page-189-0)

This means, that PNC requests are transferred in one direction. The handling of PNC

60 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• None PNC gateways react on incoming PNC request and transmit PNC requests

particular restrictions is not dedined by AUTOSAR to support flexibility.

PNC handling of PNC gateways and none PNC gateways

of PNC request is symmetrically for transmission and reception:

<span id="page-59-1"></span>**7.1.6.1 Bi-directional PNC handling**

according to PNC assignment

release ComM from this responsibility.

request is asymmetrically for transmission and reception:

[Channel](#page-189-0)s via [ComMChannelPerPnc](#page-202-0)

<span id="page-59-2"></span>**7.1.6.2 Uni-directional PNC handling**

[ComMChannel](#page-189-0) assignment:

by the NmIf.

• PNC gateways forward incoming (external) PNC request but do not mirror it back

• None PNC gateways transmit PNC requests for PNCs on [ComMChannel](#page-189-0)s, where

For PNC gateways the PN filter mask of a NM-channel has to pass all PNCs which are acceptable to be received on a [ComMChannel](#page-189-0) and the PNCs do NOT refer the ComM-Channes via [ComMChannelPerPnc](#page-202-0) (no PNC-channel relation exist). Addtionally, the PNC ERA handling has to be enabled for the according NM-channel. For received PNC requests on [ComMChannel](#page-189-0) where no PNC-channel relation exit, only the forwarding of PNC requests and no mirroring back on the receiving [ComMChannel](#page-189-0) will be performed. For received PNC requests on a [ComMChannel](#page-189-0) where a PNC-channel relation exit, the

The uni-directional PNC handling for PNC gateways could be used, e.g. when a network needs information from a certain PNC but there is no need to provide any infor-

For none PNC gateways the PN filter mask of a NM-channel has to reject all PNCs which are considered to be only transmitted on a [ComMChannel](#page-189-0). Received PNC request of those [ComMChannel](#page-189-0) should not be handled and therefore should not reach

The uni-directional PNC handling for none PNC gateways could be used, e.g. when an

This means, that internal PNC requests due to PNC coordination (i.e. triggered externally by a received PNC request (PNC bit set in the ERA)) are transferred for transmission. Thereby only the internal request array (IRA) is updated without requesting the according [ComMChannel](#page-189-0). A local [ComMUser](#page-187-1) request which refer to this PNC, would result in [ComMChannel](#page-189-0) request. This could be achieved via a proper configuration,

• If a PNC refers to a [ComMChannel](#page-189-0) (e.g. ComMChannel\_A) by using the reference [ComMChannelPerTxOnlyPnc](#page-203-0) (see [\[ECUC\\_ComM\\_00900\]](#page-203-1)), this PNC refers to at least one further [ComMChannel](#page-189-0) (e.g. ComMChannel\_B) by using [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) and this PNC is requested externally by a received PNC request (PNC bit set in the ERA), then the corresponding PNC state machine transit to [COMM\\_PNC\\_REQUESTED](#page-109-7) the IRA of all referenced [ComMChannel](#page-189-0)s are updated and the channel state machine of ComM-Channel\_B is requested, while the channel state machine of ComMChannel\_A is

61 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ECU needs to wake-up or keep-alive some functionality without being part of it.

such that a PNC refer to a [ComMChannel](#page-189-0) via [ComMChannelPerTxOnlyPnc](#page-203-0).

on the [ComMChannel](#page-189-0) the PNC request was received

this PNC is not assigned to

bi-directional PNC handling will be performed.

<span id="page-60-0"></span>**7.1.6.3 Transmission only PNC handling**

Expected runtime behaviour:

NOT requested.

mation back.

ComM.

• If a PNC refers exclusively to [ComMChannel](#page-189-0)s by using the reference [ComMChan](#page-203-0)[nelPerTxOnlyPnc](#page-203-0) (see [\[ECUC\\_ComM\\_00900\]](#page-203-1)), this PNC is requested externally by a received PNC request (PNC bit set in the ERA) and no local user requests this PNC, then the corresponding PNC state machine and the according

**–** PNC statemachine stays in [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4) and therefore

**–** the referenced [ComMChannel](#page-189-0) state machines are NOT requested

[Channel](#page-189-0) state machine is requested with [COMM\\_FULL\\_COMMUNICATION](#page-158-3).

• If a PNC refer to a [ComMChannel](#page-189-0) by using the reference [ComMChannelPerTx-](#page-203-0)[OnlyPnc](#page-203-0) (see [\[ECUC\\_ComM\\_00900\]](#page-203-1)), this PNC is requested locally by [Com-](#page-187-1)[MUser](#page-187-1) and additional externally by a received PNC request (PNC bit set in the ERA), then the corresponding PNC state machine transit to [COMM\\_PNC\\_-](#page-109-7) [REQUESTED](#page-109-7), IRA for this [ComMChannel](#page-189-0) is updated and the referenced [ComM-](#page-189-0)[Channel](#page-189-0) state machine is requested with [COMM\\_FULL\\_COMMUNICATION](#page-158-3). If the local [ComMUser](#page-187-1) release the request for this PNC, then the [ComMChannel](#page-189-0) will be released, but the IRA of this [ComMChannel](#page-189-0) will still have the corresponding PNC

• If a PNC refer to a [ComMChannel](#page-189-0) by using the reference [ComMChannelPerTx-](#page-203-0)[OnlyPnc](#page-203-0) (see [\[ECUC\\_ComM\\_00900\]](#page-203-1)), the [ComMChannel](#page-189-0) is not referenced by another PNC via [ComMChannelPerPnc](#page-202-0) and a wake up is detected, then the PNC statemachine will stay in [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4). (Please refer to [\[SWS\\_ComM\\_01063\]](#page-36-3), [\[SWS\\_ComM\\_01064\]](#page-36-4), [\[SWS\\_ComM\\_01065\]](#page-36-1),

The transmission-only-PNC handling could be used e.g. for none PNC gateways to

The transmission only PNC handling could be used e.g. for PNC gateways to receive uni-directional PNC request (PNC1) on one channel (channel A) and forward the PNC request without requesting the NM on another channel (channel B). On channel B PNC1 is configured for bi-directional PNC handling, therefore a received PNC request for PNC1 is forwarded to channel A by considering to request the affected [ComMChan-](#page-189-0)

Note: The reference [ComMChannelPerTxOnlyPnc](#page-203-0) cannot be derived from a SystemDescriptionExtract. The reference from a PNC to a ComM channel via [ComM-](#page-203-0)[ChannelPerTxOnlyPnc](#page-203-0) could only be added manually within the integration phase.

62 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• If a PNC refer to a [ComMChannel](#page-189-0) by using the reference [ComMChannelPerTx-](#page-203-0)[OnlyPnc](#page-203-0) (see [\[ECUC\\_ComM\\_00900\]](#page-203-1)) and this PNC is requested locally by [ComMUser](#page-187-1), then the corresponding PNC state machine transit to [COMM\\_PNC\\_-](#page-109-7) [REQUESTED](#page-109-7), IRA for this [ComMChannel](#page-189-0) is updated and the referenced [ComM-](#page-189-0)

IRAs for those [ComMChannel](#page-189-0)s are NOT updated

bit set to '1' as long as the PNC is externally requested.

request only PNCs without additionally requesting the NM.

[ComMChannel](#page-189-0)s are not affected:

[\[SWS\\_ComM\\_01066\]](#page-37-3))

[nel](#page-189-0)s and the according NM.

<span id="page-62-0"></span>**7.2 ComM channel state machine**

*Upstream requirements:* [SRS\\_ModeMgm\\_09243](#page-24-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_09243](#page-24-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_09080](#page-23-2)

may be different, thus the controlling must be independent.

dIf the optional PNC functionality is enabled (see [\[ECUC\\_ComM\\_00839\]](#page-181-1)), all PNC

dIf the parameter [ComMPncNmRequest](#page-198-4) is set to TRUE (see [\[ECUC\\_ComM\\_00886\]](#page-198-5)), if the "FULL Communication" is requested due to a change in the PNC state machine to [COMM\\_PNC\\_REQUESTED](#page-109-7) (see [\[SWS\\_ComM\\_01068\]](#page-38-2)) API Nm\_NetworkRequest() shall

Rationale: It is the trigger to enable the NM to transmit the NM message immediately n-times (n=configurable) to ensure a wake up and a synchronization of the PNC

dComM shall implement one channel state machine for every communication channel

Note to [\[SWS\\_ComM\\_00051\]](#page-62-1): The channel state maching is shown in [Figure](#page-63-0) [7.7](#page-63-0) and an overview of the requirements for the channel state machine transtions is listed in

Rationale for [\[SWS\\_ComM\\_00051\]](#page-62-1): Needed communication capability of channels

Use Case for [\[SWS\\_ComM\\_00051\]](#page-62-1): On an ECU with CAN and LIN channel, only the LIN requires full communication to request e.g. sensor values while the CAN remains

63 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

actions shall be performed before the channel related actions are executed.c

be called, even if the current state is already "Full communication".c

<span id="page-62-2"></span>**[SWS\_ComM\_00979]**

<span id="page-62-3"></span>**[SWS\_ComM\_00980]**

<span id="page-62-1"></span>**[SWS\_ComM\_00051]**

independently.c

[Table](#page-0-0) [7.1](#page-0-0)

inactive.

transceiver.

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

> ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

COMM\_FULL\_COMMUNICATION

COMM\_FULL\_COM\_NETWORK\_REQUESTED COMM\_FULL\_COM\_READY\_SLEEP

Timer ComMTMinFullComModeDuration has

[ComMNmVariant = PASSIVE | SLAVE\_PASSIVE]

ComM\_Nm\_PrepareBusSleepMode(ChX)

Communication limitation requested [No

ComM\_Nm\_NetworkMode(ChX)

No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION [ComMNmVariant =

No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = FULL]

ComM\_DCM\_ActiveDiagnostic(ChX)

expired No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = LIGHT | NONE]

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

COMM\_NO\_COMMUNICATION

ComM\_Nm\_BusSleepMode(ChX)

COMM\_NO\_COM\_REQUEST\_PENDING COMM\_NO\_COM\_NO\_PENDING\_REQUEST

ComM\_EcuM\_PNCWakeUpIndication(PNC)or ComM\_EcuM\_WakeUpIndication(ChX) or ComM\_Nm\_RestartIndication(ChX) or ComM\_Nm\_NetworkStartIndication(ChX)

ComM\_DCM\_ActiveDiagnostic(ChX)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

COMM\_FULL\_COMMUNICATION canceled

**Figure 7.7: ComM channel state machine**

64 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

COMM\_SILENT\_COMMUNICATION

SLAVE\_ACTIVE]

active Diagnostic on ChX]

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

ComM\_DCM\_ActiveDiagnostic(ChX)

Pending request for

-

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

[EcuM entered RUN for the channel] [CommunicationAllowed=TRUE]

disabled]

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

 

 -


 -

 -

 

<span id="page-63-0"></span>

AUTOSAR CP R24-11

ComM\_RequestComMode(<user>,

limitation enabled]

[ComMBusType =

Timer ComMLightTimeout

ComM\_Nm\_BusSleepMode(ChX)

ComM\_BusSM\_BusSleepMode(ChX)

[ComMNmVariant = SLAVE\_ACTIVE or

SLAVE\_PASSIVE]

has expired

[ComMNmVariant = LIGHT]

 COMM\_BUS\_TYPE\_INTERNAL]

COMM\_FULL\_COMMUNICATION) [Communication

Entering state: [\[SWS\\_ComM\\_00898\]](#page-68-4), [\[SWS\\_ComM\\_00313\]](#page-68-2), [\[SWS\\_ComM\\_00073\]](#page-68-1),

Entering state: [\[SWS\\_ComM\\_00071\]](#page-72-2)

Entering state: [\[SWS\\_ComM\\_00069\]](#page-73-2)

In sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2): [\[SWS\\_ComM\\_00875\]](#page-69-1), [\[SWS\\_ComM\\_00876\]](#page-69-2), [\[SWS\\_ComM\\_00893\]](#page-70-0), [\[SWS\\_ComM\\_00894\]](#page-70-1), [\[SWS\\_ComM\\_00694\]](#page-70-2), [\[SWS\\_ComM\\_01014\]](#page-70-3),

In sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3): [\[SWS\\_ComM\\_00895\]](#page-71-3) ,[\[SWS\\_ComM\\_00897\]](#page-71-1)

In state: [\[SWS\\_ComM\\_00877\]](#page-72-1), [\[SWS\\_ComM\\_00878\]](#page-72-3) [\[SWS\\_ComM\\_00295\]](#page-73-3), [\[SWS\\_ComM\\_00296\]](#page-73-4)

In state: [\[SWS\\_ComM\\_00637\]](#page-74-0), [\[SWS\\_ComM\\_00826\]](#page-75-4)

sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4): In sub-state: [\[SWS\\_ComM\\_00869\]](#page-76-0), [\[SWS\\_ComM\\_00870\]](#page-76-1),

In sub-state: [\[SWS\\_ComM\\_00610\]](#page-78-2), [\[SWS\\_ComM\\_00671\]](#page-79-0),

[\[SWS\\_ComM\\_00665\]](#page-75-2), [\[SWS\\_ComM\\_00888\]](#page-77-3), [\[SWS\\_ComM\\_00889\]](#page-76-4), [\[SWS\\_ComM\\_00890\]](#page-77-0)

sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) Entering sub-state: [\[SWS\\_ComM\\_00133\]](#page-78-1)

[\[SWS\\_ComM\\_00882\]](#page-79-1), [\[SWS\\_ComM\\_00883\]](#page-79-2)

[\[SWS\\_ComM\\_00893\]](#page-70-0), [\[SWS\\_ComM\\_00894\]](#page-70-1), [\[SWS\\_ComM\\_00694\]](#page-70-2), [\[SWS\\_ComM\\_00875\]](#page-69-1) [\[SWS\\_ComM\\_00876\]](#page-69-2), [\[SWS\\_ComM\\_01014\]](#page-70-3),

[\[SWS\\_ComM\\_00882\]](#page-79-1), [\[SWS\\_ComM\\_00883\]](#page-79-2)

[\[SWS\\_ComM\\_00610\]](#page-78-2), [\[SWS\\_ComM\\_00671\]](#page-79-0)

[\[SWS\\_ComM\\_00877\]](#page-72-1), [\[SWS\\_ComM\\_00878\]](#page-72-3)

[\[SWS\\_ComM\\_00288\]](#page-68-3)

[\[SWS\\_ComM\\_01015\]](#page-71-2)

[Section](#page-75-0) [7.2.4.1](#page-75-0)

[Section](#page-78-0) [7.2.4.2](#page-78-0)

[\[SWS\\_ComM\\_01015\]](#page-71-2)

[\[SWS\\_ComM\\_00665\]](#page-75-2)

[\[SWS\\_ComM\\_00826\]](#page-75-4)

[\[SWS\\_ComM\\_00296\]](#page-73-4)

[\[SWS\\_ComM\\_00295\]](#page-73-3)

**Table 7.1: Link to detailed explanation of the channel state machine resp. transition**

65 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

State Section / Requirement

[COMM\\_NO\\_COMMUNICATION](#page-158-4) [Section](#page-68-0) [7.2.2](#page-68-0)

[COMM\\_SILENT\\_COMMUNICATION](#page-158-5) [Section](#page-72-0) [7.2.3](#page-72-0)

[COMM\\_FULL\\_COMMUNICATION](#page-158-3) [Section](#page-73-0) [7.2.4](#page-73-0)

Transition Requirement

[COMM\\_FULL\\_COMMUNICATION](#page-158-3) [COMM\\_NO\\_COMMUNICATION](#page-158-4) [\[SWS\\_ComM\\_00637\]](#page-74-0)

[COMM\\_NO\\_COMMUNICATION](#page-158-4) [COMM\\_FULL\\_COMMUNICATION](#page-158-3)

[COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5)

[COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4)

[COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) [COMM\\_NO\\_COMMUNICATION](#page-158-4)

[COMM\\_SILENT\\_COMMUNICATION](#page-158-5) [COMM\\_FULL\\_COMMUNICATION](#page-158-3)

[COMM\\_SILENT\\_COMMUNICATION](#page-158-5) [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5)

[COMM\\_SILENT\\_COMMUNICATION](#page-158-5) [COMM\\_NO\\_COMMUNICATION](#page-158-4)

[COMM\\_FULL\\_COMMUNICATION](#page-158-3) [COMM\\_SILENT\\_COMMUNICATION](#page-158-5)

<span id="page-65-1"></span>**[SWS\_ComM\_00879]**

<span id="page-65-2"></span>**[SWS\_ComM\_00880]**

<span id="page-65-3"></span>**[SWS\_ComM\_00881]**

<span id="page-65-0"></span>**[SWS\_ComM\_00485]**

[NICATION](#page-158-4).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

external partners and managing protocols (e.g. NM)

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

state as e.g. [COMM\\_FULL\\_COMMUNICATION](#page-158-3)

[MUNICATION](#page-158-5) and [COMM\\_FULL\\_COMMUNICATION](#page-158-3).c

dThe ComM channel state machine shall consist of the three main states corresponding to the Communication Modes: [COMM\\_NO\\_COMMUNICATION](#page-158-4), [COMM\\_SILENT\\_COM-](#page-158-5)

dThe [COMM\\_FULL\\_COMMUNICATION](#page-158-3) state shall have two sub-states [COMM\\_FULL\\_-](#page-110-4)

dThe [COMM\\_NO\\_COMMUNICATION](#page-158-4) state shall have two sub-states [COMM\\_NO\\_COM\\_-](#page-110-3)

Rationale for [\[SWS\\_ComM\\_00879\]](#page-65-1) and [\[SWS\\_ComM\\_00880\]](#page-65-2): [COMM\\_FULL\\_COM\\_-](#page-110-5) [READY\\_SLEEP](#page-110-5) and [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) are necessary to synchronize a communication shutdown on the bus. If only one ECU switches the communication off,

Comment: The main states present an abstracted status of communication capabilities per channel, which are in focus of the users' interests. The sub-states represent intermediate states, which perform activities to support a synchronized transition with

dThe default state for each ComM channel state machine shall be [COMM\\_NO\\_COMMU-](#page-158-4)

<span id="page-65-4"></span>**[SWS\_ComM\_00896]** dEach ComM channel state machine shall only evaluate its corresponding communication status flag CommunicationAllowed according to

Rationale for [\[SWS\\_ComM\\_00896\]](#page-65-4): A [ComM\\_CommunicationAllowed\(<chan](#page-141-4)[nel>,FALSE\)](#page-141-4) ([\[SWS\\_ComM\\_00871\]](#page-141-5)) indication has no visible effect if the channel is not in sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3), i.e. ComM channel state machine will not immediately change to state [COMM\\_NO\\_COMMUNICATION](#page-158-4) if in another

66 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[\[SWS\\_ComM\\_00884\]](#page-29-3) in sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3).c

the others store errors because this ECU stops sending application signals.

[COM\\_NETWORK\\_REQUESTED](#page-110-4) and [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5).c

[REQUEST\\_PENDING](#page-110-3) and [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2)c

Note for [\[SWS\\_ComM\\_00896\]](#page-65-4): It is assumed, that CommunicationAllowed is set to TRUE via [ComM\\_CommunicationAllowed\(\)](#page-141-4) after a ECU was woken up and all potential validation checks are finalized to ensure a proper communication via the corresponding channel. Therefore no transition from [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3) to [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2) is available, since CommunicationAllowed is already set to TRUE or will be set to TRUE via [ComM\\_CommunicationAllowed\(\)](#page-141-4)

dMain state changes (see [\[SWS\\_ComM\\_00879\]](#page-65-1)) shall be indicated to the users with the corresponding notifications. Exception: Default state after initialization, see

Comment on [\[SWS\\_ComM\\_00472\]](#page-66-0): If more than one user is related to the corresponding channel state machine, the ComM module has to perform a Fan-out to all users.

Note for [\[SWS\\_ComM\\_00472\]](#page-66-0): For more details regarding the notification refer to

dThe internal functionality of the ComM channel state machine(s) shall be invisible for the users. The user neither needs nor shall get any information about the internal mechanisms and rules (e.g. "highest wins" strategy) of the ComM channel state

An overview of the requested communication capabilities in the Corresponding Mode

On On Bus communication

On On Bus communication

Off On Bus communication

5

67 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Message Reception NM

([ComMNmVariant](#page-198-6)[=](#page-198-0)

Wake-up/Restart capability

Request the lower layer to trigger a wake-up on the network

• User/diagnostic request

• Network indication

N/A

[FULL](#page-198-0))

requested

requested

released

*Upstream requirements:* [SRS\\_ModeMgm\\_09172,](#page-24-0) [SRS\\_ModeMgm\\_09149](#page-24-1)

within the wake-up processing of an ECU.

*Upstream requirements:* [SRS\\_ModeMgm\\_09085](#page-23-4)

<span id="page-66-0"></span>**[SWS\_ComM\_00472]**

[\[SWS\\_ComM\\_00313\]](#page-68-2).c

<span id="page-66-1"></span>**[SWS\_ComM\_00191]**

is shown in [Table](#page-0-0) [7.2.](#page-0-0)

Communication Mode Message

Transmission

machine.c

[COMM\\_FULL\\_-](#page-158-3) [COMMUNICATION](#page-158-3)

[COMM\\_FULL\\_-](#page-159-2) [COMMUNICATION\\_-](#page-159-2) [WITH\\_WAKEUP\\_-](#page-159-2) [REQUEST](#page-159-2)

[COMM\\_SILENT\\_-](#page-158-5) [COMMUNICATION](#page-158-5)

[Section](#page-146-2) [8.6.1.5](#page-146-2) and [Section](#page-148-0) [8.6.1.6.](#page-148-0)

([ComMNmVariant](#page-198-6)[=](#page-198-0)

[FULL](#page-198-0))

released

4

Off Off Bus communication

**Table 7.2: Granted communication capabilities in the corresponding modes**

dRequests for communication mode [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_-](#page-159-2) [WAKEUP\\_REQUEST](#page-159-2) shall be handled as request for [COMM\\_FULL\\_COMMUNICATION](#page-158-3) within the ComM channel state machine. Deviations of ComM channel machine state

• Each ComM channel state machine is responsible to handle one channel/network with a connected Bus State Manager ("corresponding" = the channel/network the

• The ComM module contains one or several ComM channel state machine(s). ComM channel state machine communicates directly with its connected Bus

A ComM channel could reference other ComM channels. The reference is configurable by setting [ComMManageReference](#page-195-0) (see [\[ECUC\\_ComM\\_00893\]](#page-195-2)). The source ComM channel of a [ComMManageReference](#page-195-0) is called "managing channel" and the target ComM channel is called "managed channel". A managing channel could reference 0..n managed channels. A managed channel could be referenced by exclusively 1

This is used to support use cases, were a managing channel handle the interaction

• ComMNmVariant of a managing channel is set to [FULL](#page-198-0) (see

68 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Note: The following limitation have to be considered for a managing channel:

Note: The following limitations have to be considered for a managed channel:

State Manager, other interfaces are handled by the ComM module.

transitions and behavior within the states are specified explicitly.c

ComM channel state machine is responsible for).

<span id="page-67-0"></span>**7.2.1 ComM managed and managing channels**

with the NM module and the managed channel has no NM.

Message Reception NM

Communication Mode Message

<span id="page-67-1"></span>**[SWS\_ComM\_01056]**

Notes for section 7.1.1 - 7.1.3:

managing channel.

[\[ECUC\\_ComM\\_00568\]](#page-198-3))

[COMM\\_NO\\_-](#page-158-4) [COMMUNICATION](#page-158-4) Transmission

*Upstream requirements:* [SRS\\_ModeMgm\\_09268](#page-26-1)

AUTOSAR CP R24-11

Wake-up/Restart capability

• User/diagnostic request • Passive wake-up

• ComMNmVariant of a managed channel is set to [LIGHT](#page-198-1), since the managing channel is responsible for the interaction with the NmChannel (see

• [ComMPncGatewayType](#page-193-0) of a managed channel is neither set to [COMM\\_-](#page-194-1) [GATEWAY\\_TYPE\\_ACTIVE](#page-194-1) nor [COMM\\_GATEWAY\\_TYPE\\_PASSIVE](#page-194-2) (see

dOn entering state [COMM\\_NO\\_COMMUNICATION](#page-158-4) the ComM channel state machine

dOn entering state [COMM\\_NO\\_COMMUNICATION](#page-158-4) by default after initialization, ComM

Rationale for [\[SWS\\_ComM\\_00313\]](#page-68-2): The RTE is not yet initialized at this point in time.

dOn entering state [COMM\\_NO\\_COMMUNICATION](#page-158-4) the ComM channel state machine shall switch off the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (<Bus>SM\_RequestComMode(network:=<channel state machine's network>, mode:=

Rationale for [\[SWS\\_ComM\\_00073\]](#page-68-1): The [COMM\\_NO\\_COMMUNICATION](#page-158-4) mode forbids sending and receiving of bus communication PDUs for the corresponding channels.

dOn entering state [COMM\\_NO\\_COMMUNICATION](#page-158-4) and configuration parameter ComMNmVariant=[FULL](#page-198-0) (see [\[ECUC\\_ComM\\_00568\]](#page-198-3)) the ComM module shall request release

69 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

of the network from the Network Management module, Nm\_NetworkRelease().c

[\[ECUC\\_ComM\\_00568\]](#page-198-3))

[\[ECUC\\_ComM\\_00842\]](#page-193-1))

<span id="page-68-4"></span>**[SWS\_ComM\_00898]**

<span id="page-68-2"></span>**[SWS\_ComM\_00313]**

<span id="page-68-1"></span>**[SWS\_ComM\_00073]**

<span id="page-68-3"></span>**[SWS\_ComM\_00288]**

<span id="page-68-0"></span>**7.2.2 Behavior in state [COMM\\_NO\\_COMMUNICATION](#page-158-4)**

shall go to sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2).c

module shall not indicate the mode change to users via RTE or BswM.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09247](#page-25-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09085](#page-23-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09132](#page-24-4)

[COMM\\_NO\\_COMMUNICATION](#page-158-4)), see [\[SWS\\_ComM\\_00829\]](#page-148-3)).c

Note: Nm\_NetworkRelease is needed if ComM has requested the NM (Nm\_NetworkRequest or Nm\_PassiveStartup) for that channel before and has not yet

Rationale for [\[SWS\\_ComM\\_00073\]](#page-68-1), [\[SWS\\_ComM\\_00288\]](#page-68-3) , [\[SWS\\_ComM\\_00875\]](#page-69-1) and [\[SWS\\_ComM\\_00876\]](#page-69-2): FlexRay shutdown cannot be interrupted to avoid partial net-

Comment: In state [COMM\\_NO\\_COMMUNICATION](#page-158-4) ComM channel state machine may not request bus communication for the configured channel from the Bus State Manager

Use Case for above Comment: The ECU is performing control functions locally without

Comment: The communication mode is local for one channel, thus the ECU may still

dIn sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2) and user requests [COMM\\_-](#page-158-3) [FULL\\_COMMUNICATION](#page-158-3) and communication limitation is disabled, the ComM channel state machine shall immediately switch to sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PEND-](#page-110-3)

Note to [\[SWS\\_ComM\\_00875\]](#page-69-1): For more details on communication limitation refer to

dIn sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2) ,configuration parameter ComMNmVariant=[FULL](#page-198-0)|[LIGHT](#page-198-1)|[NONE](#page-198-2) (see [\[ECUC\\_ComM\\_00568\]](#page-198-3)) and DCM indicate ComM\_DCM\_ActiveDiagnostic (see [\[SWS\\_ComM\\_00873\]](#page-138-4)), the ComM channel state machine shall immediately switch to sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3).c

Rationale for [\[SWS\\_ComM\\_00876\]](#page-69-2): A potential communication limitation (see [Sec](#page-83-1)[tion](#page-83-1) [7.4.1\)](#page-83-1) shall temporarily be inactive during an active diagnostic session (see

Note for [\[SWS\\_ComM\\_00876\]](#page-69-2): For diagnostic activation it is assumed that diagnostic tester keeps the bus awake, therefore no special handling needed for managed

70 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-69-0"></span>**7.2.2.1 [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2) sub-state**

*Upstream requirements:* [SRS\\_ModeMgm\\_09083,](#page-23-0) [SRS\\_ModeMgm\\_09085](#page-23-4)

released it.

works.

module.

[ING](#page-110-3).c

[Section](#page-83-1) [7.4.1](#page-83-1)

<span id="page-69-2"></span>**[SWS\_ComM\_00876]**

[\[SWS\\_ComM\\_00182\]](#page-85-3))

channels.

participation in bus communication.

communicate via other channels.

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

<span id="page-69-1"></span>**[SWS\_ComM\_00875]**

<span id="page-70-0"></span>**[SWS\_ComM\_00893]**

[QUEST\\_PENDING](#page-110-3).c

[ING](#page-110-3).c

<span id="page-70-1"></span>**[SWS\_ComM\_00894]**

*Upstream requirements:* [SRS\\_ModeMgm\\_09087](#page-24-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09087](#page-24-5)

before possible user requests occur.

*Upstream requirements:* [SRS\\_ModeMgm\\_09248](#page-25-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_09248](#page-25-2)

<span id="page-70-2"></span>**[SWS\_ComM\_00694]**

<span id="page-70-3"></span>**[SWS\_ComM\_01014]**

dIf ComM\_EcuM\_WakeUpIndication is called in sub-state [COMM\\_NO\\_COM\\_NO\\_PEND-](#page-110-2)[ING\\_REQUEST](#page-110-2) and configuration parameter [ComMSynchronousWakeUp](#page-182-0) is set to FALSE (see [\[ECUC\\_ComM\\_00695\]](#page-182-1)), the ComM module shall switch the requested ComM channel state machine (resp. channels) to sub-state [COMM\\_NO\\_COM\\_RE-](#page-110-3)[QUEST\\_PENDING](#page-110-3). If the indicated ComM channel is a managed channel, then the ComM channel state machine of the referencing managing channel (see [\[ECUC\\_ComM\\_00893\]](#page-195-2)) shall also be switched to sub-state [COMM\\_NO\\_COM\\_RE-](#page-110-3)

dIn sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2) and the NM module indicates a restart, ComM\_Nm\_RestartIndication() [\[SWS\\_ComM\\_00792\]](#page-135-3), the ComM channel state machine shall immediately switch to sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PEND-](#page-110-3)

Rationale for [\[SWS\\_ComM\\_00893\]](#page-70-0) and [\[SWS\\_ComM\\_00894\]](#page-70-1): It must be guaranteed

Comment: The ComM channel state machine switches immediately to sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) after entering the [COMM\\_FULL\\_COMMUNI-](#page-158-3)[CATION](#page-158-3) state. If no user requests [COMM\\_FULL\\_COMMUNICATION](#page-158-3) mode, the AU-TOSAR NM resp. the ComM module timer for [ComMTMinFullComModeDura](#page-183-0)[tion](#page-183-0)([\[ECUC\\_ComM\\_00557\]](#page-183-1)) prevent toggling between [COMM\\_NO\\_COMMUNICATION](#page-158-4) and [COMM\\_FULL\\_COMMUNICATION](#page-158-3) to overcome the init-/start-up time of the system,

dIf ComM\_EcuM\_WakeUpIndication is called in sub-state [COMM\\_NO\\_COM\\_NO\\_PEND-](#page-110-2)[ING\\_REQUEST](#page-110-2) and configuration parameter [ComMSynchronousWakeUp](#page-182-0) is set to TRUE (see [\[ECUC\\_ComM\\_00695\]](#page-182-1)), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3).c

dIf ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see [\[SWS\\_ComM\\_91001\]](#page-140-1)) is called in sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2), the configuration parameters [ComMSynchronousWakeUp](#page-182-0) is set to FALSE (see [\[ECUC\\_ComM\\_00695\]](#page-182-1)) and [ComMPncSupport](#page-181-0) is set to TRUE (see [\[ECUC\\_ComM\\_00839\]](#page-181-1)), the ComM module

71 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

that communication starts as soon as possible after a bus wake up.

shall switch those ComM channel state machines (resp. channels) which are referenced via [ComMChannelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) by the given PNC to

• This includes ComM channel state machines of managing channels, which are referenced by the indicated managed channels, as [ComMPnc](#page-201-2)s reference always

• A channel which is referenced via [ComMChannelPerTxOnlyPnc](#page-203-0), [ComMSyn](#page-182-0)[chronousWakeUp](#page-182-0) is set to FALSE and a PNC related wake-up is configured (call of EcuM\_ComM\_PNCWakeupIndication()), need always a EcuMWakeupSource which refer to this channel to ensure a proper [ComMChannel](#page-189-0) handling. A wake up on this channel would bring the channel to a defined state, but the PNC will stay in [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4), since this PNC reference the channel

dIf ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see [\[SWS\\_ComM\\_91001\]](#page-140-1)) is called in sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2) and configuration parameters [ComMSynchronousWakeUp](#page-182-0) is set to TRUE (see [\[ECUC\\_ComM\\_00695\]](#page-182-1)) and ComMPncSupportis set to TRUE (see [\[ECUC\\_ComM\\_00839\]](#page-181-1)), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state [COMM\\_-](#page-110-3)

<span id="page-71-3"></span>**[SWS\_ComM\_00895]** dIn sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3) the ComM channel state machine shall evaluate its corresponding CommunicationAllowed flag, stored and set according to [\[SWS\\_ComM\\_00884\]](#page-29-3) and [\[SWS\\_ComM\\_00885\]](#page-29-4). If evaluated to CommunicationAllowed is set to TRUE, the ComM channel state machine shall

dIn sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3) and no longer any valid pending request for [COMM\\_FULL\\_COMMUNICATION](#page-158-3), the ComM channel state machine shall

72 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

switch back to default sub-state [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2).c

sub-state [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3).c

both types (see [\[12\]](#page-15-11) [constr\_3484])

via [ComMChannelPerTxOnlyPnc](#page-203-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09248](#page-25-2)

<span id="page-71-0"></span>**7.2.2.2 [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3) sub-state**

immediately switch to state [COMM\\_FULL\\_COMMUNICATION](#page-158-3).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

Note for [\[SWS\\_ComM\\_01014\]](#page-70-3):

<span id="page-71-2"></span>**[SWS\_ComM\_01015]**

<span id="page-71-1"></span>**[SWS\_ComM\_00897]**

[NO\\_COM\\_REQUEST\\_PENDING](#page-110-3).c

Rationale for [\[SWS\\_ComM\\_00897\]](#page-71-1): This enable the possibility to switch back to default sub-state if communication for some reason was never allowed. E.g. transition to [COMM\\_NO\\_COM\\_REQUEST\\_PENDING](#page-110-3) triggered by user request for ComM\_RequestComMode(<user>,[COMM\\_-](#page-158-3) [FULL\\_COMMUNICATION](#page-158-3))(see [\[SWS\\_ComM\\_00871\]](#page-141-5)) or DCM indicated ComM\_DCM\_ActiveDiagnostic(<channel>) (see [\[SWS\\_ComM\\_00873\]](#page-138-4)), but now canceled with ComM\_RequestComMode(<user>,[COMM\\_NO\\_COMMUNICATION](#page-158-4)) (see [\[SWS\\_ComM\\_00871\]](#page-141-5)) or DCM ComM\_DCM\_InactiveDiagnostic(<channel>) (see

<span id="page-72-2"></span>**[SWS\_ComM\_00071]** dOn entering state [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) the ComM channel state machine shall switch off the transmission capability (and keep reception capability on). This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (<Bus>SM\_RequestComMode(network:=<channel state machine's network>,

Rationale for [\[SWS\\_ComM\\_00071\]](#page-72-2): The [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) mode permits receiving of bus communication PDUs and forbids sending of bus communication

Comment: It may happen that nothing is received (e.g. during bus off) despite receiving

Use Case: Shut down coordination with means of the NM module (prepare bus sleep

dIn state [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) and user requests [COMM\\_FULL\\_COMMU-](#page-158-3)[NICATION](#page-158-3) and communication limitation is disabled, the ComM channel state machine

Note to [\[SWS\\_ComM\\_00877\]](#page-72-1): For more details on communication limitation refer to

<span id="page-72-3"></span>**[SWS\_ComM\_00878]** dIn state [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) ,configuration parameter ComMNmVariant=[FULL](#page-198-0)|[LIGHT](#page-198-1)|[NONE](#page-198-2) ([\[ECUC\\_ComM\\_00568\]](#page-198-3)) and DCM indicate ComM\_DCM\_ActiveDiagnostic([\[SWS\\_ComM\\_00873\]](#page-138-4)), the ComM channel state

73 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

mode:= [COMM\\_SILENT\\_COMMUNICATION](#page-158-5)), see [\[SWS\\_ComM\\_00829\]](#page-148-3)).c

<span id="page-72-0"></span>**7.2.3 Behavior in state [COMM\\_SILENT\\_COMMUNICATION](#page-158-5)**

[\[SWS\\_ComM\\_00874\]](#page-139-3)).

PDUs.

state).

capability is switched on.

<span id="page-72-1"></span>**[SWS\_ComM\_00877]**

[Section](#page-83-1) [7.4.1](#page-83-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

shall switch to state [COMM\\_FULL\\_COMMUNICATION](#page-158-3).c

machine shall switch to state [COMM\\_FULL\\_COMMUNICATION](#page-158-3).c

Rationale for [\[SWS\\_ComM\\_00878\]](#page-72-3): A potential communication limitation (see [Sec](#page-83-1)[tion](#page-83-1) [7.4.1\)](#page-83-1) shall temporarily be inactive during an active diagnostic session, see

<span id="page-73-3"></span>**[SWS\_ComM\_00295]** dIn state [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) and the Network Manager module indicates ComM\_Nm\_BusSleepMode()([\[SWS\\_ComM\\_00392\]](#page-134-2)), the ComM channel state machine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-158-4).c

<span id="page-73-4"></span>**[SWS\_ComM\_00296]** dIn state [COMM\\_SILENT\\_COMMUNICATION](#page-158-5) and the Network Manager module indicates ComM\_Nm\_NetworkMode() ([\[SWS\\_ComM\\_00390\]](#page-133-3)), the ComM channel state machine shall switch to state [COMM\\_FULL\\_COMMUNICATION](#page-158-3) and

dOn entering state [COMM\\_FULL\\_COMMUNICATION](#page-158-3) the ComM channel state machine shall go to sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4), if not a specific sub-

Rationale for [\[SWS\\_ComM\\_00899\]](#page-73-1): When switching from [COMM\\_SILENT\\_COMMUNI-](#page-158-5)[CATION](#page-158-5), the ComM channel state machine can switch directly to sub-state [COMM\\_-](#page-110-5) [FULL\\_COM\\_READY\\_SLEEP](#page-110-5), if specified in the transition, see [\[SWS\\_ComM\\_00296\]](#page-73-4).

dOn entering state [COMM\\_FULL\\_COMMUNICATION](#page-158-3) the ComM channel state machine shall switch on the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode

• If Communication Mode [COMM\\_FULL\\_COMMUNICATION](#page-158-3) was requested , then <Bus>SM\_RequestComMode(network:=<channel state machine's network>,

• If Communication Mode [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_RE-](#page-159-2)[QUEST](#page-159-2) was requested and [ComMWakeupSleepRequestEnabled](#page-194-0) of the ComM channel is set to TRUE, then <Bus>SM\_RequestComMode(network:=<channel state machine's network>, mode:= [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_-](#page-159-2)

74 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

mode:= [COMM\\_FULL\\_COMMUNICATION](#page-158-3)) shall be called

[\[SWS\\_ComM\\_00182\]](#page-85-3)

<span id="page-73-1"></span>**[SWS\_ComM\_00899]**

<span id="page-73-2"></span>**[SWS\_ComM\_00069]**

sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09268](#page-26-1)

[WAKEUP\\_REQUEST](#page-159-2)) shall be called

from the Bus State Manager module:

state is specified in the transition.c

<span id="page-73-0"></span>**7.2.4 Behavior in state [COMM\\_FULL\\_COMMUNICATION](#page-158-3)**

• If Communication Mode [COMM\\_FULL\\_COMMUNICATION\\_WITH\\_-](#page-159-2) [WAKEUP\\_REQUEST](#page-159-2) was requested and ComMWakeupSleepRequestEnabled of the ComM channel is set to FALSE or not available, then <Bus>SM\_RequestComMode(network:=<channel state machine's network>,

Rationale for [\[SWS\\_ComM\\_00069\]](#page-73-2): The [COMM\\_FULL\\_COMMUNICATION](#page-158-3) or [COMM\\_-](#page-159-2) [FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_REQUEST](#page-159-2) mode permits sending and receiv-

dEvery time a ComM channel is requested with [COMM\\_FULL\\_COMMUNICATION\\_-](#page-159-2) [WITH\\_WAKEUP\\_REQUEST](#page-159-2) and [ComMWakeupSleepRequestEnabled](#page-194-0) of the ComM channel is set to TRUE, ComM shall request the corresponding network of the ComM

<Bus>SM\_RequestComMode([COMM\\_FULL\\_COMMUNICATION\\_WITH\\_WAKEUP\\_RE-](#page-159-2)[QUEST](#page-159-2)), even if the ComM channel is already in state [COMM\\_FULL\\_COMMUNICATION](#page-158-3). If [ComMWakeupSleepRequestEnabled](#page-194-0) of the ComM channel is set to FALSE or not

Note: The re-trigger of the <Bus>SM state machine is used to trigger a wake-up on the network, if the used hardware is supporting such a functionality (e.g. Ethernet

dIn state [COMM\\_FULL\\_COMMUNICATION](#page-158-3) and the Network Manager module indicates ComM\_Nm\_BusSleepMode() ([\[SWS\\_ComM\\_00392\]](#page-134-2)), the ComM channel state ma-

Rationale for [\[SWS\\_ComM\\_00637\]](#page-74-0): A user may request to keep the bus awake "too late" (NM is not able to send a vote to keep the bus awake because the cluster already

75 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

mode:= [COMM\\_FULL\\_COMMUNICATION](#page-158-3)) shall be called

ing of bus communication PDUs for the corresponding channels.

*Upstream requirements:* [SRS\\_ModeMgm\\_09268](#page-26-1)

available, the ComM shall ignore the request.c

hardware compliant to OA TC10 (see [\[2\]](#page-15-3)))

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

chine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-158-4).c

c

<span id="page-74-1"></span>**[SWS\_ComM\_01057]**

channel by calling

<span id="page-74-0"></span>**[SWS\_ComM\_00637]**

agreed to shutdown).

<span id="page-75-3"></span>**[SWS\_ComM\_01018]**

that the transition is always valid.

*Upstream requirements:* [SRS\\_ModeMgm\\_09087](#page-24-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09132](#page-24-4)

[\[ECUC\\_ComM\\_00893\]](#page-195-2)) from the Network Management.c

(see [\[ECUC\\_ComM\\_00893\]](#page-195-2)) from the Network Management.c

<span id="page-75-1"></span>**[SWS\_ComM\_00886]**

<span id="page-75-2"></span>**[SWS\_ComM\_00665]**

*Upstream requirements:* [SRS\\_ModeMgm\\_09266,](#page-26-6) [SRS\\_ModeMgm\\_09267](#page-26-7)

nel state machine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-158-4).c

<span id="page-75-0"></span>**7.2.4.1 [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) sub-state**

dIn state [COMM\\_FULL\\_COMMUNICATION](#page-158-3) and configuration parameter ComMNmVariant=[SLAVE\\_ACTIVE](#page-198-7) | [SLAVE\\_PASSIVE](#page-198-8) and the Bus State Manager module indicates ComM\_BusSm\_BusSleepMode() (see [\[SWS\\_ComM\\_91000\]](#page-142-2)), the ComM chan-

<span id="page-75-4"></span>**[SWS\_ComM\_00826]** dIn [COMM\\_FULL\\_COMMUNICATION](#page-158-3) and configuration parameter ComMNmVariant=[FULL](#page-198-0)|[PASSIVE](#page-198-9) ([\[ECUC\\_ComM\\_00568\]](#page-198-3)) and the Network Manager module indicates ComM\_Nm\_PrepareBusSleepMode() ([\[SWS\\_ComM\\_00391\]](#page-134-3)), the ComM state machine shall switch to state [COMM\\_SILENT\\_COMMUNICATION](#page-158-5).c

Rationale for [\[SWS\\_ComM\\_00826\]](#page-75-4): ComM\_Nm\_PrepareBusSleepMode() cannot be received before an active request is released via Nm\_NetworkRelease(), and a PAS-SIVE channel cannot be woken up by an active wake-up, therefore it is safe to assume

dOn entering sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) and configuration parameter ComMNmVariant=[LIGHT](#page-198-1)|[NONE](#page-198-2) ([\[ECUC\\_ComM\\_00568\]](#page-198-3)), the timer for [ComMTMinFullComModeDuration](#page-183-0) ([\[ECUC\\_ComM\\_00557\]](#page-183-1)) shall be started.c

dOn entering sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) from [COMM\\_-](#page-110-3) [NO\\_COM\\_REQUEST\\_PENDING](#page-110-3) and EcuM module has indicated a wake-up by ComM\_EcuM\_WakeUpIndication(<channel>) (see [\[SWS\\_ComM\\_00275\]](#page-139-4)) or by ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see [\[SWS\\_ComM\\_91001\]](#page-140-1)), the ComM module shall request Nm\_PassiveStartup(<channel>) from the Network Management. If the indicated ComM channel is a managed channel, the ComM module shall request Nm\_PassiveStartup(<referencing managing channel>) (see

<span id="page-75-5"></span>**[SWS\_ComM\_01016]** dIf the indicated ComM channel is a managed channel, the ComM module shall request Nm\_PassiveStartup(<referencing managing channel>)

76 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-76-2"></span>**[SWS\_ComM\_00902]**

<span id="page-76-3"></span>**[SWS\_ComM\_00903]**

<span id="page-76-0"></span>**[SWS\_ComM\_00869]**

sponding NM channel.c

<span id="page-76-1"></span>**[SWS\_ComM\_00870]**

the corresponding NM channel.c

Managementc

*Upstream requirements:* [SRS\\_ModeMgm\\_09132](#page-24-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_09132](#page-24-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_00049](#page-23-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_00049](#page-23-3)

Comment for [\[SWS\\_ComM\\_00903\]](#page-76-3):

dOn entering sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) and Nm module has indicated a restart, ComM\_Nm\_RestartIndication(<channel>) ([\[SWS\\_ComM\\_00792\]](#page-135-3)), the ComM module shall request Nm\_PassiveStartup(<channel>) from the Network

dOn entering sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) and Nm module has indicated a Network start, ComM\_Nm\_NetworkStartIndication(<channel>) ([\[SWS\\_ComM\\_00383\]](#page-133-4)), the ComM module shall request

This is not a "normal" transition to [COMM\\_FULL\\_COMMUNICATION](#page-158-3), ComM handle ComM\_Nm\_NetworkStartIndication() as "race condition" error (see [Section](#page-90-1) [7.7.1\)](#page-90-1)

dOn entering sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) from another state or substate, if configuration parameter ComM-NmVariant=[FULL](#page-198-0) ([\[ECUC\\_ComM\\_00568\]](#page-198-3)) and if a user has requested ComM\_RequestComMode(<user>,[COMM\\_FULL\\_COMMUNI-](#page-158-3)[CATION](#page-158-3)) ([\[SWS\\_ComM\\_00110\]](#page-115-1)) the ComM module shall request Nm\_NetworkRequest(<channel>) from the Network Management for the corre-

Note: Additionally Nm\_NetworkRequest may be invoked due to [\[SWS\\_ComM\\_00980\]](#page-62-3).

dOn entering sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4), if configuration parameter ComMNmVariant=FULL ([\[ECUC\\_ComM\\_00568\]](#page-198-3)) and the DCM has indicated ComM\_DCM\_ActiveDiagnostic(<channel>) ([\[SWS\\_ComM\\_00873\]](#page-138-4)), the ComM module shall request Nm\_NetworkRequest(<channel>) from the Network Management for

<span id="page-76-4"></span>**[SWS\_ComM\_00889]** dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) and configuration parameter ComMNmVariant=[LIGHT](#page-198-1)|[NONE](#page-198-2) ([\[ECUC\\_ComM\\_00568\]](#page-198-3)) and timer for [ComMTMinFullComModeDuration](#page-183-0)([\[ECUC\\_ComM\\_00557\]](#page-183-1))

77 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Nm\_PassiveStartup(<channel>) from the Network Managementc

has expired and no user request ComM\_RequestComMode(<user>[,](#page-158-3) [COMM\\_FULL\\_COMMUNICATION](#page-158-3)) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)([\[SWS\\_ComM\\_00873\]](#page-138-4)), the ComM chan-

As long as timer for [ComMTMinFullComModeDuration](#page-183-0) has not expired the sub-state

<span id="page-77-3"></span>**[SWS\_ComM\_00888]** dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) and configuration parameter ComMNmVariant=[FULL](#page-198-0) (see [\[ECUC\\_ComM\\_00568\]](#page-198-3)) and no user request ComM\_RequestComMode(<user>,[COMM\\_FULL\\_COMMUNICATION](#page-158-3)) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)(see [\[SWS\\_ComM\\_00873\]](#page-138-4)), the ComM channel state machine shall switch to sub-state

No timer needed if AUTOSAR NM is used. This avoids redundant functionality because

dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) and configuration parameter ComMNmVariant=[SLAVE\\_ACTIVE](#page-198-7) ([\[ECUC\\_ComM\\_00568\]](#page-198-3)) and no user request ComM\_RequestComMode(<user>,[COMM\\_FULL\\_COMMUNICATION](#page-158-3)), the ComM chan-

dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) and configuration parameter ComMNmVariant=[PASSIVE](#page-198-9) | [SLAVE\\_PASSIVE](#page-198-8) ([\[ECUC\\_ComM\\_00568\]](#page-198-3)), the ComM channel state machine shall switch to sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5).c

dIn sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)(see [\[SWS\\_ComM\\_00873\]](#page-138-4)) and communication limitation is requested (see section [REF]), ComM channel state machine shall immediately switch to sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) and cancel the

78 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

nel state machine shall switch to sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09071,](#page-23-5) [SRS\\_ModeMgm\\_09087](#page-24-5)

nel state machine shall switch to sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5).c

Rationale for [\[SWS\\_ComM\\_00889\]](#page-76-4):

shall be kept, to prevent toggling.

[COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5).c

Rationale for [\[SWS\\_ComM\\_00888\]](#page-77-3):

<span id="page-77-1"></span>**[SWS\_ComM\_01017]**

<span id="page-77-2"></span>**[SWS\_ComM\_00915]**

<span id="page-77-0"></span>**[SWS\_ComM\_00890]**

AUTOSAR NM also ensures this functionality

*Upstream requirements:* [SRS\\_ModeMgm\\_09266](#page-26-6)

*Upstream requirements:* [SRS\\_ModeMgm\\_09267](#page-26-7)

timer for [ComMTMinFullComModeDuration](#page-183-0).c

<span id="page-78-0"></span>**7.2.4.2 [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) sub-state**

dOn entering sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) and configuration parameter ComMNmVariant=[FULL](#page-198-0) (see [\[ECUC\\_ComM\\_00568\]](#page-198-3)), the ComM module shall request Nm\_NetworkRelease() from the Network Management for the corresponding NM

<span id="page-78-5"></span>**[SWS\_ComM\_00891]** dOn entering sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) and configuration parameter ComMNmVariant=[LIGHT](#page-198-1) (see [\[ECUC\\_ComM\\_00568\]](#page-198-3)), the timer for [ComMNmLightTimeout](#page-197-1) (see [\[ECUC\\_ComM\\_00606\]](#page-197-2)) shall be started.c

<span id="page-78-2"></span>**[SWS\_ComM\_00610]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) and configuration parameter ComMNmVariant=[LIGHT](#page-198-1) (see [\[ECUC\\_ComM\\_00568\]](#page-198-3)), this [ComM-](#page-189-0)[Channel](#page-189-0) has no PNC relation (either [ComMPncSupport](#page-181-0) is set to FALSE or this [ComMChannel](#page-189-0) is not referenced by a PNC) and the timer for [ComMNmLightTime](#page-197-1)[out](#page-197-1) (see [\[ECUC\\_ComM\\_00606\]](#page-197-2)) has expired, the ComM channel state machine shall

<span id="page-78-3"></span>**[SWS\_ComM\_01095]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) and configuration parameter ComMNmVariant=[LIGHT](#page-198-1) (see [\[ECUC\\_ComM\\_00568\]](#page-198-3)), this [ComM-](#page-189-0)[Channel](#page-189-0) is referenced by a PNC and the timer for [ComMNmLightTimeout](#page-197-1) (see [\[ECUC\\_ComM\\_00606\]](#page-197-2)) has expired, the ComM channel state machine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-158-4) as soon as all referencing PNCs reside in [COMM\\_-](#page-109-4)

Note: [\[SWS\\_ComM\\_01095\]](#page-78-3) prevents a [ComMChannel](#page-189-0) to transit to [COMM\\_NO\\_COMMU-](#page-158-4)[NICATION](#page-158-4), if this [ComMChannel](#page-189-0) acts in the role of a managed channel, this [ComM-](#page-189-0)[Channel](#page-189-0) is referenced by at least one PNC and the PNC is requested passively (PNC

<span id="page-78-4"></span>**[SWS\_ComM\_01096]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) and configuration parameter ComMNmVariant=[LIGHT](#page-198-1) (see [\[ECUC\\_ComM\\_00568\]](#page-198-3)), this [ComM-](#page-189-0)[Channel](#page-189-0) act in role of an managed channel and is referenced by a [ComMChannel](#page-189-0) in the role of a managing channel but not referenced by any PNC and the timer for [ComM-](#page-197-1)[NmLightTimeout](#page-197-1) (see [\[ECUC\\_ComM\\_00606\]](#page-197-2)) has expired, the ComM channel state machine shall switch to state [COMM\\_NO\\_COMMUNICATION](#page-158-4) as soon as the referencing [ComMChannel](#page-189-0) (managing channel) transit to [COMM\\_PNC\\_NO\\_COMMUNICATION](#page-109-4).c

Note: [\[SWS\\_ComM\\_01096\]](#page-78-4) prevents a [ComMChannel](#page-189-0) to transit to [COMM\\_NO\\_COMMU-](#page-158-4)[NICATION](#page-158-4), if this [ComMChannel](#page-189-0) acts in the role of a managed channel, this [ComM-](#page-189-0)[Channel](#page-189-0) is referenced by a [ComMChannel](#page-189-0) in the role of a managing channel without

79 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09132](#page-24-4)

switch to state [COMM\\_NO\\_COMMUNICATION](#page-158-4).c

[PNC\\_NO\\_COMMUNICATION](#page-109-4).c

reside in [COMM\\_PNC\\_READY\\_SLEEP](#page-109-6)).

<span id="page-78-1"></span>**[SWS\_ComM\_00133]**

channels.c

any referencing PNC and this [ComMChannel](#page-189-0) is requested passively (ComM channel

<span id="page-79-0"></span>**[SWS\_ComM\_00671]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) and configuration parameter ComMBusType=[COMM\\_BUS\\_TYPE\\_INTERNAL](#page-189-1) ([\[ECUC\\_ComM\\_00567\]](#page-189-2)), the ComM channel state machine shall immediately

<span id="page-79-1"></span>**[SWS\_ComM\_00882]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) and a user request [COMM\\_FULL\\_COMMUNICATION](#page-158-3) and communication limitation is disabled (see Section [REF]), the ComM channel state machine shall immediately switch to sub-state

<span id="page-79-2"></span>**[SWS\_ComM\_00883]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5), configuration parameter ComMNmVariant=[FULL](#page-198-0)|[LIGHT](#page-198-1)|[NONE](#page-198-2) ([\[ECUC\\_ComM\\_00568\]](#page-198-3)) and DCM indicate ComM\_DCM\_ActiveDiagnostic([\[SWS\\_ComM\\_00873\]](#page-138-4)), the ComM channel state machine shall switch to sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4).c

Rationale for [\[SWS\\_ComM\\_00883\]](#page-79-2): A potential communication limitation (see Section [REF]) shall temporarily be inactive during an active diagnostic session, see

<span id="page-79-3"></span>**[SWS\_ComM\_00892]** dIn sub-state [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) and configuration parameter ComMNmVariant=LIGHT ([\[ECUC\\_ComM\\_00568\]](#page-198-3)) and a switch to sub-state [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4), due to request for [COMM\\_-](#page-158-3) [FULL\\_COMMUNICATION](#page-158-3) according to requirements in [\[SWS\\_ComM\\_00882\]](#page-79-1) or [\[SWS\\_ComM\\_00883\]](#page-79-2), the timer for [ComMNmLightTimeout](#page-197-1) ([\[ECUC\\_ComM\\_00606\]](#page-197-2))

80 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

statemachine reside in [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5)).

switch to state [COMM\\_NO\\_COMMUNICATION](#page-158-4).c

[COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4).c

[\[SWS\\_ComM\\_00182\]](#page-85-3)

shall be canceled.c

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

for partial networking shall apply to ComM user assignment to PNCs.c

10: Configuration

the same

PNC

With a ComMChannelPerTxOnlyPnc in combination with a managing and managed channel. Note: The kind of reference to reference the managed channel and the corresponding managing channel has to be

**Figure 7.8: User to Partial network and channel Mapping Use Cases**

<span id="page-80-2"></span>**[SWS\_ComM\_00994]** dNo restrictions from the configuration of the <Bus>Nm Filter

Comment: The <Bus>NM Filter configuration shall be independent from the ComM

81 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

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

<span id="page-80-0"></span>**7.3 ComM User to PNC Relations**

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

9: Configuration

PNC configuration.

Reference ComMChannelPerPnc Reference ComMChannelPerTxOnlyPnc

<span id="page-80-1"></span>ComMManageReference

Rational: This enables waking up a PNC without being a member of the PNC, e.g. if a node just triggers a wake up of a PNC but the node is not kept awake by the PNC and

dIt shall be possible to map a configurable amount of [ComMUser](#page-187-1)s to one or more ComM

1. The existing mapping of ComM users to system channels shall still be possible for backward compatibility. (i.e. the configuration containers will stay untouched)

2. In a multi channel system each user can be assigned to one or more channels. If the user requests a mode, all channels assigned to this user, shall switch to the

dIt shall be possible to map a configurable amount of [ComMUser](#page-187-1)s to one or more PNCs

dIt shall be possible to map a configurable amount of PNC(s) to a configurable amount of ComM channels by using the parameter [ComMChan](#page-202-0)[nelPerPnc](#page-202-0) (see [\[ECUC\\_ComM\\_00880\]](#page-202-1)) or [ComMChannelPerTxOnlyPnc](#page-203-0) (see [\[ECUC\\_ComM\\_00900\]](#page-203-1)). The mapping shall be possible for all [ComMChannel](#page-189-0)s in com-

• ComMVariant=[LIGHT](#page-198-1), if the [ComMChannel](#page-189-0) is in the role of a managed [ComM-](#page-189-0)[Channel](#page-189-0) and the corresponding managing [ComMChannel](#page-189-0) is also mapped to this

Note to [\[SWS\\_ComM\\_01094\]](#page-81-2): For more details regarding managed and managing

82 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

corresponding mode. All other channels shall not be affected.

using the parameter ComMUserPerPnc (see [\[ECUC\\_ComM\\_00876\]](#page-204-0)).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09133,](#page-24-6) [SRS\\_ModeMgm\\_09090](#page-24-7)

channels using the parameter ComMUserPerChannel.c

other nodes keep the PNC awake

<span id="page-81-0"></span>**[SWS\_ComM\_00995]**

<span id="page-81-1"></span>**[SWS\_ComM\_00912]**

<span id="page-81-2"></span>**[SWS\_ComM\_01094]**

• ComMVariant=[FULL](#page-198-0)

ComM channels refer to [Section](#page-67-0) [7.2.1](#page-67-0)

PNC

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

bination with the following ComMNmVariants:

Comment:

1

<span id="page-82-0"></span>**[SWS\_ComM\_00996]**

channel request.

managing channel.c

*Status:* DRAFT

as invalid (error).c

<span id="page-82-3"></span>**[SWS\_ComM\_CONSTR\_00003]**

Case 6".

*Upstream requirements:* [SRS\\_ModeMgm\\_09246](#page-25-1)

implicitly already referenced by the PNC.

channel which is already referenced by the PNC.c

dIt shall not be possible to map a [ComMUser](#page-187-1)s to a PNC and in addition to a ComM

Rational for [\[SWS\\_ComM\\_00996\]](#page-82-0): Avoid redundant configuration since the channel is

<span id="page-82-1"></span>**[SWS\_ComM\_CONSTR\_00001]** dComM channel's that are referenced by a PNC are not allowed to be referenced by any [ComMUser](#page-187-1)s, if the PNC references at least one EthIfSwitchPortGroup . A configuration tool shall reject such a configuration as invalid (error). This constraint is only valid for a host ecu that control an Ethernet switch. In all other UseCases [ComMChannel](#page-189-0)s can be referenced by a PNC's and [ComMUser](#page-187-1)s.c

Rational on [\[SWS\\_ComM\\_CONSTR\\_00001\]](#page-82-1): If using PN in combination with EthIfSwitchPortGroups (derivation from a SystemDescriptionExtract if EcuInstance.ethSwitchPortGroupDerivation is set to TRUE), then the EthIfSwitchPort-Groups are switched by the EthIf\_SwitchPortGroupRequestMode API and not by a

Note for [\[SWS\\_ComM\\_CONSTR\\_00001\]](#page-82-1): For more details refer to [Figure](#page-80-1) [7.8](#page-80-1) "use

<span id="page-82-2"></span>**[SWS\_ComM\_CONSTR\_00002]** dIf a ComM user reference a managed channel, then this ComM user shall also reference the corresponding managing channel. Otherwise the configuration is invalid. A configuration tool shall reject a configuration as invalid (error), if a user references a managed channel without referencing the corresponding

dComM channels with ComMNmVariant = [SLAVE\\_PASSIVE](#page-198-8) are not allowed to be referenced by any [ComMUser](#page-187-1) or PNC. A configuration tool shall reject such a configuration

Rational: ComM channels with ComMNmVariant = [SLAVE\\_PASSIVE](#page-198-8) shall always follow the communication request of their communication master and are not allowed to

83 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

request the corresponding master to wake-up the communication channel.

Note on [\[SWS\\_ComM\\_00996\]](#page-82-0): For more details refer to [Figure](#page-80-1) [7.8](#page-80-1) "use case 2"

<span id="page-83-3"></span>**[SWS\_ComM\_CONSTR\_00005]** dIf a PNC references a ComM channel, then this PNC shall reference that ComM channel either using [ComMChannelPerPnc](#page-202-0) or [ComM-](#page-203-0)[ChannelPerTxOnlyPnc](#page-203-0), but not both. Otherwise the configuration is invalid. A con-

<span id="page-83-4"></span>**[SWS\_ComM\_CONSTR\_00006]** dThe kind of reference (either [ComMChan](#page-202-0)[nelPerPnc](#page-202-0) or [ComMChannelPerTxOnlyPnc](#page-203-0)) from a PNC to a managed channel and the corresponding managing channel shall be the same. Otherwise the configuration is invalid. A configuration tool shall reject such a configuration as invalid (error).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09071,](#page-23-5) [SRS\\_ModeMgm\\_09157,](#page-24-8) [SRS\\_ModeMgm\\_-](#page-24-9)

Rationale for [\[SWS\\_ComM\\_00470\]](#page-83-2): During runtime a change in the inhibition / limita-

Comment: Configurable with parameter [ComMEcuGroupClassification](#page-179-1) (see

• The purpose of mode inhibition is to limit the communication capabilities. For

• The following parameters are relevant to communication inhibition and have rela-

84 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**–** [ComMNoCom](#page-192-0): "request bit" of mode inhibition (limit to NoCom), can be controlled by ComM\_LimitChannelToNoComMode() and ComM\_LimitECUToNoComMode(), only if [ComMEcuGroupClas](#page-179-1)[sification](#page-179-1) enable this functionality (see [\[ECUC\\_ComM\\_00563\]](#page-179-2),

[09089,](#page-24-9) [SRS\\_ModeMgm\\_09155](#page-24-10)

individually configurable during runtime per feature (e.g. enable wake up

dThe extended functionality described in this chapter shall be

tion strategy is required in order to cope with changing conditions.

inhibition but disable limitation to no communication).c

Use Case: Change the wakeup inhibition via diagnostics.

details see [Section](#page-85-0) [7.4.1.1](#page-85-0) and [Section](#page-87-0) [7.4.1.2.](#page-87-0)

[\[SWS\\_ComM\\_00163\]](#page-128-2), [\[SWS\\_ComM\\_00124\]](#page-129-2)).

tionship to APIs described below:

figuration tool shall reject such a configuration as invalid (error).c

<span id="page-83-0"></span>**7.4 Extended functionality**

<span id="page-83-2"></span>**[SWS\_ComM\_00470]**

[\[ECUC\\_ComM\\_00563\]](#page-179-2)).

Note:

<span id="page-83-1"></span>**7.4.1 Communication inhibition**

**–** [ComMNoWakeup](#page-193-2): "request bit" of mode inhibition (wakeup inhibition), can be controlled by ComM\_PreventWakeUp(), only if [ComMEcuGroup-](#page-179-1)[Classification](#page-179-1) enable this functionality (see [\[ECUC\\_ComM\\_00563\]](#page-179-2),

**–** [ComMEcuGroupClassification](#page-179-1): "mask bits" of mode inhibition behavior, can be controlled by ComM\_SetECUGroupClassification(), regardless of

dThe ComM module shall offer interfaces to request and release the corresponding

Comment: The ComM module doesn't care about who requests the mode inhibition

dIt shall be possible to enable and disable the mode inhibition for each channel (channel state machine) independently. This functionality shall not be used by the ComM

Comment: [\[SWS\\_ComM\\_00839\]](#page-84-3) describes the desired behaviour during an active

*Upstream requirements:* [SRS\\_ModeMgm\\_09155,](#page-24-10) [SRS\\_ModeMgm\\_09071,](#page-23-5) [SRS\\_ModeMgm\\_-](#page-24-8)

dThe ComM module shall store the updated status of the user requests if a user re-

Rationale for [\[SWS\\_ComM\\_00840\]](#page-84-2): User requests shall be granted if the inhibition

Comment: Amount of active user requests from different users. [\[SWS\\_ComM\\_00840\]](#page-84-2)

85 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

but it is not a "normal" SW-C. It is a privileged SW-C or an OEM specific BSW.

[\[SWS\\_ComM\\_00156\]](#page-127-2)).

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09155](#page-24-10)

[09157](#page-24-8)

leases a request during an active mode inhibition.c

dThe ComM module shall store the status of the user requests.c

describes the desired behaviour during an active mode limitation.

<span id="page-84-0"></span>**[SWS\_ComM\_00301]**

<span id="page-84-1"></span>**[SWS\_ComM\_00488]**

<span id="page-84-3"></span>**[SWS\_ComM\_00839]**

<span id="page-84-2"></span>**[SWS\_ComM\_00840]**

module itself.c

mode limitation.

gets disabled.

mode inhibitions.c

[ComMNoCom](#page-192-0) and [ComMNoWakeup](#page-193-2) values

<span id="page-85-3"></span>**[SWS\_ComM\_00182]**

session.c

nostic session.

communication.

<span id="page-85-1"></span>**[SWS\_ComM\_00302]**

[\[SWS\\_ComM\\_00840\]](#page-84-2)).

<span id="page-85-2"></span>**[SWS\_ComM\_00218]**

*Upstream requirements:* [SRS\\_ModeMgm\\_09141](#page-24-11)

*Upstream requirements:* [SRS\\_ModeMgm\\_09157](#page-24-8)

<span id="page-85-0"></span>**7.4.1.1 Bus wake up inhibition**

dThe communication inhibition shall get temporarily inactive during an active diagnostic

Rationale for [\[SWS\\_ComM\\_00182\]](#page-85-3): ECUs must not fall asleep during an active diag-

Comment: The DCM indicates the start of an active diagnostic session with ComM\_DCM\_ActiveDiagnostic(<channel>)([\[SWS\\_ComM\\_00873\]](#page-138-4)) and the end of a diagnostic session with ComM\_DCM\_InactiveDiagnostic(<channel>)([\[SWS\\_ComM\\_00874\]](#page-139-3)).

Information: Bus wake up inhibition in context of the ComM module means that the ComM module should take precautions against awaking other ECUs by starting the

Rationale: Awaking other ECUs by communication should be avoided because it is assumed that the ECU wakes up the bus because of an error (e.g. broken sensor).

Use Case: An error was detected on signal path of an active wake up line and this non reliable wake-up-source should not be able to awake the whole system anymore. An SW-C that controls error-reactions could set the wake up inhibition-status of related communication channels that usually get communication-requests from SW-Cs as the consequence of this event. This corrupts the forwarding of communication systemwide, based on unreliable wake up events. Or in case of application-specific system control, there is an SW-C that should switch off forwarding system wide wakeup's by

Comment: Ignoring user requests means accepting the requests but not executing them due to mode inhibition. The "highest win" strategy would apply immediately as soon as mode inhibition is switched off (see [\[SWS\\_ComM\\_00839\]](#page-84-3) and

dA communication request ([COMM\\_FULL\\_COMMUNICATION](#page-158-3)) by a user shall be inhibited if the ComM Inhibition status is equal to [ComMNoWakeup](#page-193-2) is set to TRUE (see

86 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

communication under conditions like e.g. transport mode.

*Upstream requirements:* [SRS\\_ModeMgm\\_09089,](#page-24-9) [SRS\\_ModeMgm\\_09141](#page-24-11)

dBus wake up Inhibition shall be performed by ignoring user requests.c

[\[ECUC\\_ComM\\_00569\]](#page-193-3)) for the corresponding channel and the current state of the

Rationale for [\[SWS\\_ComM\\_00218\]](#page-85-2): The inhibition should not get active, if the

dThe inhibition shall not get active if the current communication state is [COMM\\_FULL\\_-](#page-158-3)

Rationale for [\[SWS\\_ComM\\_00219\]](#page-86-2): The bus is already awake if the current communi-

Rationale for [\[SWS\\_ComM\\_00066\]](#page-86-0): It must be always possible to react on bus wake

Comment: Reception is switched off in [COMM\\_NO\\_COMMUNICATION](#page-158-4) mode but the

Rationale for [\[SWS\\_ComM\\_00157\]](#page-86-1): Information must be available during start-up, before the communication is active ("Full Communication" mode entered). Changing or query is only possible after start-up with active communication (usually the "master",

dThe status of the user requests shall also be updated if a user releases a request.c

87 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

channel is [COMM\\_NO\\_COMMUNICATION](#page-158-4) or [COMM\\_SILENT\\_COMMUNICATION](#page-158-5)c

inhibition-status is set but the communication channel is already active.

*Upstream requirements:* [SRS\\_ModeMgm\\_09071,](#page-23-5) [SRS\\_ModeMgm\\_09141](#page-24-11)

*Upstream requirements:* [SRS\\_ModeMgm\\_09089,](#page-24-9) [SRS\\_ModeMgm\\_09141](#page-24-11)

who decides if the inhibition is active or not, is not on the same ECU).

*Upstream requirements:* [SRS\\_ModeMgm\\_09155,](#page-24-10) [SRS\\_ModeMgm\\_09141](#page-24-11)

d[ComMNoWakeup](#page-193-2) status must be stored non volatile.c

dThe ComM module shall never inhibit the "passive wake-up" capability.c

<span id="page-86-2"></span>**[SWS\_ComM\_00219]**

[COMMUNICATION](#page-158-3) .c

<span id="page-86-0"></span>**[SWS\_ComM\_00066]**

<span id="page-86-1"></span>**[SWS\_ComM\_00157]**

<span id="page-86-3"></span>**[SWS\_ComM\_00625]**

ups indicated by the EcuM module.

wake up capability is switched on.

*Upstream requirements:* [SRS\\_ModeMgm\\_09141](#page-24-11)

cation state is [COMM\\_FULL\\_COMMUNICATION](#page-158-3).

<span id="page-87-0"></span>**7.4.1.2 Limit to [COMM\\_NO\\_COMMUNICATION](#page-158-4) mode**

dIf the current state is [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) and when mode limitation to [COMM\\_NO\\_COMMUNICATION](#page-158-4) has been requested for the corresponding channel, ComM module shall switch to [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) state to initiate a

Rationale for [\[SWS\\_ComM\\_00303\]](#page-87-1): Forcing into [COMM\\_NO\\_COMMUNICATION](#page-158-4) mode is

Comment for [\[SWS\\_ComM\\_00303\]](#page-87-1): Limit to [COMM\\_NO\\_COMMUNICATION](#page-158-4) will only be performed if a channel was request actively. In that case all current user requests for full communication or even new requests will be ignored (see also [\[SWS\\_ComM\\_00215\]](#page-88-2)). The limit to no communication will not be performed, if a ComM

dWhen ComM\_LimitChannelToNoComMode() is called, ComM module shall update the inhibition status (limitation to [COMM\\_NO\\_COMMUNICATION](#page-158-4)) for the corresponding

Note: An update of the inhibition status due to a request for limit to [COMM\\_NO\\_COMMU-](#page-158-4)

dIf [ComMResetAfterForcingNoComm](#page-181-2) is set to TRUE ( see [\[ECUC\\_ComM\\_00558\]](#page-181-3)) and when ComM enters [COMM\\_NO\\_COMMUNICATION](#page-158-4) after state transition from [COMM\\_FULL\\_COM\\_NETWORK\\_REQUESTED](#page-110-4) to [COMM\\_FULL\\_COM\\_READY\\_SLEEP](#page-110-5) has been forced due to mode limitation to [COMM\\_NO\\_COMMUNICATION](#page-158-4) request ( see

Note: A call of BswM\_ComM\_InitiateReset() is the trigger for an ECU reset which has to be executed as soon as possible, depending on further needed actions (e.g. storing

Rationale: It is assumed that a faulty user will not release his "Full Communication" request without a re-initialization. Keeping the "Full Communication" request active

88 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[\[SWS\\_ComM\\_00303\]](#page-87-1) ), then ComM shall call BswM\_ComM\_InitiateReset().c

leads to a toggling between network shutdown and network startup.

[NICATION](#page-158-4) has to be performed always, independent of the current state.

shutdown despite any user requests for [COMM\\_FULL\\_COMMUNICATION](#page-158-3).c

needed to shut down software components, which keeps the bus awake.

channel is remotely kept awake due to a passive wakeup.

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

<span id="page-87-1"></span>**[SWS\_ComM\_00303]**

<span id="page-87-3"></span>**[SWS\_ComM\_00842]**

<span id="page-87-2"></span>**[SWS\_ComM\_00355]**

all NvM blocks).

channel.c

Use Case: It is assumed that a faulty ECU keeps the bus awake. As a consequence a

dWhen mode limitation to [COMM\\_NO\\_COMMUNICATION](#page-158-4) has been requested, ComM module shall ignore all user requests with [COMM\\_FULL\\_COMMUNICATION](#page-158-3) for the cor-

dThe ComM module shall clear the user requests after all the channels that belong to

Rationale for [\[SWS\\_ComM\\_00582\]](#page-88-3): Stored (faulty) user requests, which are assumed

Description: The ComM module shall reload the default value of the ComM inhibition

Comment: The current [ComMNoCom](#page-192-0) status for each channel shall not be stored persistently. [\[SWS\\_ComM\\_00582\]](#page-88-3) describes the desired behaviour after an executed mode

dThe ComM module shall use the corresponding interfaces of the Bus State Manager

dThe ComM module shall omit calls to control the communication capabilities if configuration parameter [ComMBusType](#page-189-3)=[COMM\\_BUS\\_TYPE\\_INTERNAL](#page-189-1)

Rationale for [\[SWS\\_ComM\\_00664\]](#page-88-4): Internal communication has no corresponding bus

89 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

status from [ComMNoCom](#page-192-0) (see [\[ECUC\\_ComM\\_00571\]](#page-192-1)) during initialization.

the corresponding user enter [COMM\\_NO\\_COMMUNICATION](#page-158-4) mode.c

*Upstream requirements:* [SRS\\_ModeMgm\\_00049,](#page-23-3) [SRS\\_ModeMgm\\_09083](#page-23-0)

"network master" decides to force all ECUs to go to sleep.

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

*Upstream requirements:* [SRS\\_ModeMgm\\_09078](#page-23-1)

to keep the bus awake, must be cleared.

<span id="page-88-0"></span>**7.5 Bus communication management**

modules to control the communication capabilities.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09168](#page-24-12)

<span id="page-88-2"></span>**[SWS\_ComM\_00215]**

responding channel.c

<span id="page-88-3"></span>**[SWS\_ComM\_00582]**

limitation.

<span id="page-88-1"></span>**[SWS\_ComM\_00402]**

<span id="page-88-4"></span>**[SWS\_ComM\_00664]**

([\[ECUC\\_ComM\\_00567\]](#page-189-2)).c

interface.

<span id="page-89-0"></span>**7.6 Network management dependencies**

dThe ComM module shall support the shutdown synchronization variants (configured with ComMNmVariant, see [\[ECUC\\_ComM\\_00568\]](#page-198-3)) [LIGHT](#page-198-1), [SLAVE\\_ACTIVE](#page-198-7),

Comment on [\[SWS\\_ComM\\_00599\]](#page-89-1): Only variant [FULL](#page-198-0) and [PASSIVE](#page-198-9) guarantees a synchronized shutdown between all nodes of a network. Note that since the NmIf cannot start the synchronized shutdown of coordinated networks before all networks are ready to go to sleep, requests from ComM to NmIf to release network communication on such a coordinated bus will be considered, but not always acted on directly. The NmIf will still answer with E\_OK, but network will not be released until all coordinated

Note on [\[SWS\\_ComM\\_00599\]](#page-89-1): For more details refer to [Table](#page-0-0) [7.3.](#page-0-0)

channel.

awake

[SLAVE\\_ACTIVE](#page-198-7) No (but the corresponding master

[SLAVE\\_PASSIVE](#page-198-8) No (the slave will always follow the

[PASSIVE](#page-198-9) ECU is not allowed to keep the bus

NM variant Keep bus awake capability Shutdown synchronization [NONE](#page-198-2) No shutdown synchronization by

> could trigger a wake-up based on a slave request for a wake-up. E.g. the LIN State Manager of a LIN master restarts wake-up repetition)

communication request of the corresponding master. The slave has no possibility to request a wake-up on the corresponding communication

[LIGHT](#page-198-1) Shutdown synchronization by ComM

[FULL](#page-198-0) ECU is allowed to keep the bus awake. Shutdown synchronization by ComM

**Table 7.3: Network management variants supported by the Communication Manager**

Comment: A synchronized shutdown is not possible with the [LIGHT](#page-198-1) variant thus the ECU may continuously restart ("toggle") because of a message from a node shutting

90 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09132](#page-24-4)

[SLAVE\\_PASSIVE](#page-198-8), [PASSIVE](#page-198-9) and [FULL](#page-198-0).c

networks are ready to go to sleep.

**Module**

down later.

<span id="page-89-1"></span>**[SWS\_ComM\_00599]**

AUTOSAR CP R24-11

ComM. Shutdown by switching off the

Synchronized by its master (e.g. LIN

Synchronized by its master (e.g. ComM channel with [ComMBusType](#page-189-3) set to [COMM\\_BUS\\_TYPE\\_ETH](#page-189-4) and used Ethernet hardware is compliant to OA

with means of a timeout (configured with [ComMNmLightTimeout](#page-197-1), [\[ECUC\\_ComM\\_00606\]](#page-197-2))

Shutdown synchronization by ComM with means of AUTOSAR NM.

with means of AUTOSAR NM.

power of the ECU.

TC10 (see [\[2\]](#page-15-3)))

master)

<span id="page-90-3"></span>**[SWS\_ComM\_00602]**

[\[ECUC\\_ComM\\_00568\]](#page-198-3)).c

<span id="page-90-4"></span>**[SWS\_ComM\_00667]**

(see [\[ECUC\\_ComM\\_00568\]](#page-198-3)).c

<span id="page-90-0"></span>**7.7 Bus error management**

*Upstream requirements:* [SRS\\_ModeMgm\\_09132](#page-24-4)

<span id="page-90-1"></span>**7.7.1 Network Start Indication**

<span id="page-90-2"></span>**[SWS\_ComM\_00583]**

flag is set to TRUE.c

tions".

able.

*Upstream requirements:* [SRS\\_ModeMgm\\_09132](#page-24-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_09132](#page-24-4)

dThe ComM module shall omit calls of NM services if configuration parameter ComMNmVariant = [LIGHT](#page-198-1) | [SLAVE\\_ACTIVE](#page-198-7) | [SLAVE\\_PASSIVE](#page-198-8) | [NONE](#page-198-2) (see

Rationale for [\[SWS\\_ComM\\_00602\]](#page-90-3): NM services are not available if no NM is avail-

dThe ComM module shall omit to call Nm\_NetworkRequest() from NM if configuration parameter ComMNmVariant= [LIGHT](#page-198-1)|[SLAVE\\_ACTIVE](#page-198-7)|[SLAVE\\_PASSIVE](#page-198-8)|[NONE](#page-198-2)

Rationale for [\[SWS\\_ComM\\_00667\]](#page-90-4): Service Nm\_NetworkRequest() is not available.

dThe ComM module shall switch channel X to [COMM\\_FULL\\_COMMUNICATION](#page-158-3) if NM indicates ComM\_Nm\_NetworkStartIndication(<channel X>) and CommunicationAllowed

Use Case for [\[SWS\\_ComM\\_00583\]](#page-90-2): A node sends an NM message in "Prepare Bus Sleep" state but other nodes are already in "Bus Sleep" state because of "race condi-

91 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-91-0"></span>**7.8 Test support requirements**

*Upstream requirements:* [SRS\\_ModeMgm\\_09155](#page-24-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09155](#page-24-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09155](#page-24-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09155](#page-24-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09156](#page-24-13)

current status of the counter by a diagnostic service.

[COMMUNICATION](#page-158-3) mode requests shall be 0 to 65535.c

<span id="page-91-2"></span>**[SWS\_ComM\_00138]**

<span id="page-91-3"></span>**[SWS\_ComM\_00140]**

<span id="page-91-4"></span>**[SWS\_ComM\_00141]**

<span id="page-91-5"></span>**[SWS\_ComM\_00142]**

<span id="page-91-6"></span>**[SWS\_ComM\_00143]**

API call.c

<span id="page-91-1"></span>**7.8.1 Inhibited Full Communication Request Counter**

because the system has inhibited communication modes.c

problems related to unmotivated communication bus wake ups.

[TION](#page-158-3) mode requests shall be stored in non-volatile memory.c

dThe ComM module shall provide one Inhibit counter for all rejected [COMM\\_FULL\\_-](#page-158-3) [COMMUNICATION](#page-158-3) mode requests. It shall count user requests, which cannot be fulfilled

Rationale for [\[SWS\\_ComM\\_00138\]](#page-91-2): The counter is used for detecting latent software

dThe Inhibit counter ([\[SWS\\_ComM\\_00138\]](#page-91-2)) for all rejected [COMM\\_FULL\\_COMMUNICA-](#page-158-3)

dThe range of the Inhibit counter ([\[SWS\\_ComM\\_00138\]](#page-91-2)) for all rejected [COMM\\_FULL\\_-](#page-158-3)

dThe Inhibit counter ([\[SWS\\_ComM\\_00138\]](#page-91-2)) for all rejected [COMM\\_FULL\\_COMMUNICA-](#page-158-3)[TION](#page-158-3) mode requests shall stop to increment if the maximum counter value is reached.c

dIt shall be possible to read out and reset the Inhibit counter ([\[SWS\\_ComM\\_00138\]](#page-91-2)) for all rejected [COMM\\_FULL\\_COMMUNICATION](#page-158-3) mode requests value by a ComM module

Use Case for [\[SWS\\_ComM\\_00143\]](#page-91-6): It shall be possible to read out and reset the

92 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Section "Error Handling" of the document [\[6\]](#page-15-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-22-1) [SRS\\_BSW\\_00327,](#page-22-2) [SRS\\_BSW\\_00337,](#page-22-3) [SRS\\_BSW\\_-](#page-23-6)

*Type of error Related error code Error value*

dIf ComM is not initialized, all ComM module and all API service other than ComM\_Init() (see [\[SWS\\_ComM\\_00146\]](#page-111-2)), ComM\_GetVersionInfo() (see [\[SWS\\_ComM\\_00370\]](#page-132-3)) and

dIf development error detection is enabled by ComMDevErrorDetect (see [\[ECUC\\_ComM\\_00555\]](#page-178-0)): the function shall check that the service ComM\_Init was previously called. If the check fails, the function shall raise the development error

93 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

API service used without module initialization COMM\_E\_UNINIT 0x1 API service used with wrong parameters COMM\_E\_WRONG\_PARAMETERS 0x2 API Service used with a null pointer COMM\_E\_PARAM\_POINTER 0x3 Initialization failed COMM\_E\_INIT\_FAILED 0x4

<span id="page-92-2"></span>**[SWS\_ComM\_00234] Definiton of development errors in module ComM**

<span id="page-92-5"></span>[00385,](#page-23-6) [SRS\\_BSW\\_00386](#page-23-7)

<span id="page-92-0"></span>**7.9 Error Classification**

the respective subsections below.

<span id="page-92-1"></span>**7.9.1 Development Errors**

<span id="page-92-3"></span>**[SWS\_ComM\_00612]**

<span id="page-92-4"></span>**[SWS\_ComM\_00858]**

COMM\_E\_UNINITc

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-23-8)

• not execute their normal operation,

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-23-8)

ComM\_GetStatus() (see [\[SWS\\_ComM\\_00242\]](#page-114-2)); shall:

• and return E\_NOT\_OK, if it has a standard return type.

BSW modules.

d

c

c

<span id="page-93-0"></span>**7.9.2 Runtime Errors**

<span id="page-93-1"></span>**7.9.3 Production Errors**

Service (ComM).

[Figure](#page-94-3) [7.9:](#page-94-3)

<span id="page-93-4"></span>**7.10.1 Architecture**

There are no production errors.

<span id="page-93-2"></span>**7.9.4 Extended Production Errors**

There are no extended production errors.

<span id="page-93-3"></span>**7.10 Communication Manager Module Services**

c

<span id="page-93-6"></span>**[SWS\_ComM\_91110] Definiton of runtime errors in module ComM** d

<span id="page-93-5"></span>*Type of error Related error code Error value* Reading of data from NVRAM failed COMM\_E\_READ\_NV\_FAILED 0x01

This section defines the AUTOSAR Interfaces of the Communication Manager Module

The overall architecture of the Communication Manager Module service is depicted in

94 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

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

<span id="page-94-3"></span>ComM\_ECUModeLimitation

<span id="page-94-1"></span>**7.10.2.1 SW-Cs does not care about the ComM module at all**

… …

**Figure 7.9: ARPackage of the Communication Manager Module**

A SW-C that does not care about the Communication Manager Module will not require any of the interfaces defined in the ARPackage of the Communication Manager

In this use case, a SW-C wants to know what communication capabilities it has (expressed by a communication mode 'none', 'silent' or 'full' - see [ComM\\_Mode-](#page-158-6)[Type](#page-158-6)). The SW-C finds out about that by defining a port requiring the Interface ComM\_GetCurrentComMode. Depending on the available communication capabilities, the SW-C can specify that certain runnables of the SW-C should be executed or not. The Communication Manager Module must be configured correctly (with e.g. the physical channels that this SW-C uses for its logical communication) such that it has a port that provides this information about the current communication mode to the SW-C.

95 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-94-2"></span>**7.10.2.2 SW-Cs only cares about the state of its communication system**

**SW-C**

**Vehicle Mode Manager**

<span id="page-94-0"></span>**7.10.2 Use Cases**

Module.

AUTOSAR CP R24-11

UM000

. . .

provide

ComM\_CurrentMode

**Figure 7.10: SW-C requests state changes to the Communication Manager Module**

96 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**SW-C**

require

ComM\_CurrentMode

AUTOSAR CP R24-11

UR000

UM000

. . .

provide

provide

ComM\_RequestMode

ComM\_CurrentMode

<span id="page-96-0"></span>**7.10.2.3 SW-Cs explicitly wants to take influence on its communication state**

**Figure 7.11: SW-C requires state changes within the Communication Manager Module**

In this use case, the SW-C wants to explicitly take influence on the communicationstate of the physical channels it needs. The SW-C indicates this by a specific port. Through this port, the SW-C can then request the Communication Manager Module mode "No Communication" or "Full Communication". The Communication Manager Module will use these calls to request the corresponding communication mode from

dThe Communication Manager Module shall provide an AUTOSAR port to allow the request of an communication mode by calling 'ComM\_RequestComMode' (see

For a SW-C using the "direct API" of the RTE, the SW-C could for example do the

97 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**SW-C**

require

require

**and reads out current communication state**

the corresponding Bus State Manager module.

*Upstream requirements:* [SRS\\_ModeMgm\\_09078](#page-23-1)

<sup>1</sup> MySW-C\_Runnable\_Init(self)

<span id="page-96-1"></span>**[SWS\_ComM\_00848]**

[\[SWS\\_ComM\\_00110\]](#page-115-1)).c

following:

<sup>2</sup> {

ComM\_RequestMode

ComM\_CurrentMode

AUTOSAR CP R24-11

// SW-C wants to send and receive data

// interacting with the Com Manager module

Rte\_Call\_comRequest\_GetMaxComMode(&max);

// a more serious error occurred ...

if (max==COMM\_NO\_COMMUNICATION)

// full communication mode

// an error occurred when

// that mode;

MySW-C\_Runnable\_Loop(self)

**Mode Limitation**

if (status == ready\_to\_sleep)

if (e == E\_MODE\_LIMITATION)

if (e == RTE\_E\_OK)

{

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

e = Rte\_Call\_comRequest\_RequestComMode(COMM\_FULL\_COMMUNICATION);

// successfully requested the Com Manager Module to move to

// a current ComMMode limitation forbids going into

// let's ask what the maximal allowed ComMMode is

//no need to send; ready for shutdown communication

Rte\_Call\_comRequest\_RequestComMode(COMM\_NO\_COMMUNICATION);

Comment: Note that these APIs do not require that the SW-C has knowledge of the

<span id="page-97-0"></span>**7.10.2.4 SW-C wants to interact directly with physical channels activate ECU**

The SW-C shall request mode from BswM. BswM will handle the direct communication

98 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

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

**Figure 7.12: Interaction between BswM and the ComM module**

This section specifies the Port Interfaces that are needed to operate the Communica-

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface the SW-C can set the desired state of all communication channels that are relevant for that component, to "No Communication" or "Full Communication". In order to keep the SW-Cs code independent from the values of the handles that are used to identify the user towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_UserRequest. As a further consequence of this approach, the Communication Manager Module has a

99 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Basic Software Mode Manager** require

require

require

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

<span id="page-98-0"></span>**7.10.3 Specification of Ports and Port Interfaces**

<span id="page-98-2"></span>**7.10.3.2 Ports and Port Interface for User Requests**

tion Manager Module functionality over the RTE.

<span id="page-98-1"></span>**7.10.3.1 Types used by the interfaces**

See [8.7.4](#page-158-0) ["Implementation Data Types"](#page-158-0).

**7.10.3.2.1 General Approach**

separate port for each user.

AUTOSAR CP R24-11

**7.10.3.2.2 Data Types**

No data types are needed for this interface.

See [8.7.2.4](#page-152-0) ["ComM\\_UserRequest"](#page-152-0).

**Manager Module**

*Upstream requirements:* [SRS\\_ModeMgm\\_09085](#page-23-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_09085](#page-23-4)

**7.10.3.3.2 Port interface ComM\_CurrentMode**

See [8.7.3.1](#page-157-1) ["ComM\\_CurrentMode"](#page-157-1).

ModeSwitchInterface interface 'ComM\_CurrentMode'.c

**7.10.3.3.1 General approach**

<span id="page-99-2"></span>**[SWS\_ComM\_00847]**

<span id="page-99-1"></span>**[SWS\_ComM\_00733]**

SW-C is connected.c

**7.10.3.2.3 Port interface ComM\_UserRequest**

<span id="page-99-0"></span>**7.10.3.3 Ports and Port Interfaces for the current mode of the Communication**

dThe Communication Manager Module shall have an AUTOSAR port providing the

dThe Communication Manager Module shall have a separate port providing the ModeSwitchInterface interface 'ComM\_CurrentMode' for each configured user, to which a

A SW-C that wants to get informed about its current Communication Manager Module

100 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Mode requires the ModeSwitchInterface interface ComM\_CurrentMode.

<span id="page-100-0"></span>**7.10.3.4 Ports and Port Interfaces for the ComM users currently requesting**

dThe Communication Manager Module shall have an optional (see [\[ECUC\\_ComM\\_00787\]](#page-191-1)) separate port providing the sender-receiver interface

Rationale for [\[SWS\\_ComM\\_00734\]](#page-100-2): A SW-C that wants to get informed about, which users are currently requesting [COMM\\_FULL\\_COMMUNICATION](#page-158-3) requires the sender-

dWhenever the set of ComM users currently requesting [COMM\\_FULL\\_COMMUNICA-](#page-158-3)[TION](#page-158-3) for a channel changes, the Communication Manager Module shall update the data element fullComRequestors. A change shall update the data element only, when the Communication Manager Module accepts the communication request of the ComM

Note: Requests which are accepted but not processed because of active ModeLimita-

101 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

'ComM\_CurrentChannelRequest' for each configured ComM channel.c

**[COMM\\_FULL\\_COMMUNICATION](#page-158-3)**

*Upstream requirements:* [SRS\\_ModeMgm\\_09084](#page-23-9)

receiver interface ComM\_CurrentChannelRequest'.

*Upstream requirements:* [SRS\\_ModeMgm\\_09078](#page-23-1)

tions will lead to an update of the data element.

See [8.7.4.4](#page-159-1) ["ComM\\_UserHandleArrayType"](#page-159-1).

See [8.7.1.1](#page-149-3) ["ComM\\_CurrentChannelRequest"](#page-149-3).

**7.10.3.4.3 Port Interface ComM\_CurrentChannelRequest**

**7.10.3.4.1 General approach**

<span id="page-100-2"></span>**[SWS\_ComM\_00734]**

<span id="page-100-1"></span>**[SWS\_ComM\_00736]**

**7.10.3.4.2 Data Types**

user.c

<span id="page-101-0"></span>**7.10.3.5 Ports and Port Interface for ECU Mode Limitation**

providing the client-server interface ComM\_ECUModeLimitation.c

**7.10.3.5.2 Port interface ComM\_ECUModeLimitation**

<span id="page-101-1"></span>**7.10.3.6 Ports and Port Interface for Channel Wake up**

providing the Client-Server Interface ComM\_ChannelWakeup.c

**7.10.3.6.2 Port interface ComM\_ChannelWakeup**

See [8.7.2.2](#page-150-0) ["ComM\\_ChannelWakeup"](#page-150-0).

dThe Communication Manager Module can be configured to have an AUTOSAR port

A SW-C, which plays the role of a "Mode Manager", can use this interface to change

dThe Communication Manager Module can be configured to have an AUTOSAR port

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to take precautions against awaking other ECU's by starting the communication. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelWakeup. As a further consequence of this approach, the Communication Manager Module has separate ports for each channel.

102 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**7.10.3.5.1 General approach**

the behaviour of the entire ECU.

**7.10.3.6.1 General approach**

<span id="page-101-3"></span>**[SWS\_ComM\_00747]**

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

See [8.7.2.3](#page-151-0) ["ComM\\_ECUModeLimitation"](#page-151-0).

*Upstream requirements:* [SRS\\_ModeMgm\\_09089](#page-24-9)

<span id="page-101-2"></span>**[SWS\_ComM\_00740]**

<span id="page-102-0"></span>**7.10.3.7 Ports and Port Interface for interface Channel Limitation**

providing the Client-Server Interface ComM\_ChannelLimitation.c

**7.10.3.7.2 Port interface ComM\_ChannelLimitation**

dThe Communication Manager Module can be configured to have an AUTOSAR port

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to inhibit communication mode for a given channel. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modelled as "port defined argument values" of the Provide Ports on the Communication Manager Module side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelLimitation. As a further consequence of this approach, the Communication Manager Module has

<span id="page-102-1"></span>**7.10.3.8 Definition of the Service of the Communication Manager Module**

This section provides guidance on the definition of the Communication Manager Module service. There are ports on both sides of the RTE. This description of the Communication Manager Module service defines the ports below the RTE. Each SW-C, which uses the Service, must contain "service ports" in its own SW-C description which will be connected to the ports of the COM Manager module, so that the RTE can be gen-

Comment: Note that these definitions can only be completed during ECU configuration (because it depends on certain configuration parameters of the Communication Manager Module, which determine the number of ports provided by the Communication Manager Module service). Also note that the implementation of an SW-C does not

103 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**7.10.3.7.1 General approach**

separate ports for each channel.

depend on these definitions.

erated.

See [8.7.2.1](#page-149-5) ["ComM\\_ChannelLimitation"](#page-149-5).

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

<span id="page-102-2"></span>**[SWS\_ComM\_00752]**

*Upstream requirements:* [SRS\\_ModeMgm\\_09078,](#page-23-1) [SRS\\_ModeMgm\\_09080,](#page-23-2) [SRS\\_ModeMgm\\_-](#page-23-9)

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

ProvidePort ComM\_ChannelWakeup CW<NC-1>;

ProvidePort ComM\_ChannelLimitation CL000;

ProvidePort ComM\_ChannelLimitation CL<NC-1>;

// there are NC channels;

// port present if ComMModeLimitationEnabled (see ECUC\_ComM\_00560)

// For each user the Communication Manager Module provides 2 ports.

// correspond to the index in the array COMM\_USER\_LIST used for the

// The number of users must correspond to the size of this array.

104 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[09084,](#page-23-9) [SRS\\_ModeMgm\\_09172,](#page-24-0) [SRS\\_ModeMgm\\_09149,](#page-24-1) [SRS\\_-](#page-24-12) [ModeMgm\\_09168,](#page-24-12) [SRS\\_ModeMgm\\_09071,](#page-23-5) [SRS\\_ModeMgm\\_09157](#page-24-8)

<span id="page-103-0"></span>**[SWS\_ComM\_00744]**

service.

Service ComM

d

{

...

...

...

...

};

c

<span id="page-104-0"></span>**7.10.4 Runnables and Entry points**

This is the inside description of the Communication Manager Module. This detailed

*Upstream requirements:* [SRS\\_ModeMgm\\_09078,](#page-23-1) [SRS\\_ModeMgm\\_09080,](#page-23-2) [SRS\\_ModeMgm\\_-](#page-23-9)

[09084,](#page-23-9) [SRS\\_ModeMgm\\_09172,](#page-24-0) [SRS\\_ModeMgm\\_09149,](#page-24-1) [SRS\\_-](#page-24-12) [ModeMgm\\_09168,](#page-24-12) [SRS\\_ModeMgm\\_09071,](#page-23-5) [SRS\\_ModeMgm\\_09157](#page-24-8)

description is only needed for the configuration of the local RTE.

InternalBehavior of the Communication Manager Module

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

 RunnableEntity PreventWakeup symbol "ComM\_PreventWakeup" canbeInvokedConcurrently = FALSE

RunnableEntity RequestComMode

RunnableEntity GetMaxComMode

// (see ECUC\_ComM\_00560)

\*/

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

 modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode modeLimitation.ReadInhibitCounter -> ReadInhibitCounter

105 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

// the following applies if ComMModeLimitationEnabled

<span id="page-104-1"></span>**7.10.4.1 Internal behaviour**

<span id="page-104-2"></span>**[SWS\_ComM\_00745]**

d

{

modeLimitation.ResetInhibitCounter -> ResetInhibitCounter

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

106 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see ECUC\_ComM\_00559)

// to the index of the channel in the "Channel" container used to

// if ComMModeLimitationEnabled (see ECUC\_ComM\_00560)

 modeLimitation.SetECUGroupClassification -> SetECUGroupClassification // per-channel behaviour only present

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

// there are NC channels

correspond

PortArgument {port=CL000,

PortArgument {port=CLnnn,

PortArgument {port=CW000,

PortArgument {port=CWnnn,

// per-user behaviour

course

PortArgument {port=UR000,

PortArgument {port=URnnn,

...

...

...

};

'modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode' is supposed to define an OperationInvokedEvent that links the OperationPrototype to the runnable

<span id="page-106-0"></span>**7.10.4.2 Header file to be included by the Communication Manager Module**

The RTE deals with the Communication Manager Module as with any normal SW-C. The RTE will be able to generate a header-file based on the internal-behaviour description of the Communication Manager Module which contains for instance a definition of the API's (like Rte\_Ports\_CurrentMode\_P) which are available to the Communication Manager Module. This implies that an implementation of the Communication Manager

In its role as central module dealing with different network types the ComM interaction spans across partitions in case the Com-Stack is distributed and so shall provide required multi-core features to ensure a clean architecture and keep the network de-

dThe ComM module shall apply appropriate mechanisms to allow calls of its APIs from

dComM shall interact with <Bus>SM (i.e. call <Bus>SM APIs) only in the partition,

dComM shall interact with Dcm (i.e. call Dcm APIs) only in the partition, where the

107 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

other partitions than its main function, e.g. by providing a ComM satellite.c

c

Comment:

entity that is supposed to be executed.

Module must include this generated header-file.

pendent clusters free of multi-partition (multi-core) add-ons.

where the respective <Bus>SM module is assigned to.c

<span id="page-106-1"></span>**7.11 Multicore Distribution**

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-23-10)

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-23-10)

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-23-10)

<span id="page-106-2"></span>**[SWS\_ComM\_01019]**

<span id="page-106-3"></span>**[SWS\_ComM\_01020]**

<span id="page-106-4"></span>**[SWS\_ComM\_01059]**

Dcm module is assigned to.c

Note: Even though the basic software is distributed across several partitions, ComM and Nm Masters should reside in the same partition in order to keep mode interfaces between the two modules simple (for further information see chapter Master/Satellite-

dIt shall be possible to integrate the ComM module delivered as source or object code

• Allow high efficiency and configurability at system generation time (by integrator):

108 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• Allow IP protection and guaranteed test coverage: object code

approach in [\[13\]](#page-15-12) (Guide to BSW Distribution)).

<span id="page-107-0"></span>**7.12 Non functional requirements**

*Upstream requirements:* [SRS\\_BSW\\_00342](#page-22-4)

<span id="page-107-2"></span>**[SWS\_ComM\_00459]**

into the AUTOSAR stack.

source code.

<span id="page-107-1"></span>**7.13 Security Events**

The module does not report security events.

Rationale:

c

2 Function call has been successful

<span id="page-108-6"></span>3 Function could not provide the

4 Function could not provide the

5 Function call has been

affected user

affected user

but mode can not be granted because of mode inhibition.

current mode of the PNC, since multiple PNCs are assigned to the

current mode of the PNC, since no PNC is assigned to the

successfully, but functionality cannot be executed because PNC learning phase is active.

<span id="page-108-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Upstream requirements:* [SRS\\_BSW\\_00348,](#page-22-5) [SRS\\_BSW\\_00357](#page-22-6)

*Module Header File Imported Type* Comtype ComStack\_Types.h NetworkHandleType

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

Std Std\_Types.h Std\_ReturnType

[00441](#page-23-11)

<span id="page-108-5"></span>COMM\_E\_MODE\_ LIMITATION

COMM\_E\_MULTIPLE\_ PNC\_ASSIGNED

COMM\_E\_NO\_PNC\_

COMM\_E\_LEARNING\_

<span id="page-108-7"></span>ASSIGNED

<span id="page-108-8"></span>ACTIVE

*Description* – *Available via* ComM.h

<span id="page-108-4"></span>**[SWS\_ComM\_00820] Definition of imported datatypes of module ComM**

ComStack\_Types.h PNCHandleType

Rte\_NvM\_Type.h NvM\_RequestResultType

<span id="page-108-3"></span>**[SWS\_ComM\_91027] Definition of Std\_ReturnType-extension for module ComM** *Upstream requirements:* [SRS\\_BSW\\_00331,](#page-22-7) [SRS\\_BSW\\_00369,](#page-22-8) [SRS\\_BSW\\_00377,](#page-22-9) [SRS\\_BSW\\_-](#page-23-11)

109 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Std\_Types.h Std\_VersionInfoType

The ComM API uses the following extension to Std\_ReturnType:

<span id="page-108-1"></span>**8.1 Imported types**

<span id="page-108-2"></span>**8.1.1 Standard types**

d

c

d

c

*Range*

usable. This shall be the default value after reset. This status shall have the value 0.

<span id="page-109-0"></span>**8.2 Type definitions**

<span id="page-109-1"></span>**8.2.1 ComM\_InitStatusType**

*Name* ComM\_InitStatusType

*Description* Initialization status of ComM.

*Kind* Enumeration

*Available via* ComM.h

<span id="page-109-2"></span>**8.2.2 ComM\_PncModeType**

*Name* ComM\_PncModeType

*Description* Current mode of a PNC

COMM\_PNC\_READY\_

COMM\_PNC\_NO\_ COMMUNICATION

COMM\_PNC\_ REQUESTED\_WITH\_ WAKEUP\_REQUEST

COMM\_PNC\_PREPARE\_

<span id="page-109-6"></span>SLEEP

<span id="page-109-5"></span>SLEEP

*Kind* Enumeration

*Range*

c

*Range*

*Upstream requirements:* [SRS\\_BSW\\_00441](#page-23-11)

dThe following Data Types shall be used for the functions defined in this Specification.c

<span id="page-109-10"></span>COMM\_UNINIT 0x00 The COM Manager is not initialized or not

COMM\_INIT 0x01 The COM Manager is initialized and usable.

COMM\_PNC\_REQUESTED 0x00 PNC is requested by a local ComM user

5

110 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-109-8"></span><span id="page-109-7"></span>0x01 PNC is requested by a remote ComM user

0x02 PNC is active with no deadline monitoring

<span id="page-109-9"></span>0x04 PNC is requested by a local ComM user. The

Ethernet hardware).

mode is used to indicate the BswM, that an active PNC request should trigger also a wake-up of the used communication hardware, if this is supported and configured (e.g. used for Ethernet switch port switching in combination with OA TC10 compliant

<span id="page-109-4"></span>0x03 PNC does not communicate

<span id="page-109-11"></span>**[SWS\_ComM\_00668] Definition of datatype ComM\_InitStatusType** d

<span id="page-109-12"></span>**[SWS\_ComM\_00673] Definition of datatype ComM\_PncModeType** d

<span id="page-109-3"></span>**[SWS\_ComM\_00863]**

4

<span id="page-110-2"></span>0 –

<span id="page-110-3"></span>1 –

<span id="page-110-4"></span>2 –

3 –

ComM states vs. Communication Modes: COMM\_NO\_COM\* : Communication Mode='No Communication' COMM\_FULL\_COM\*: Communication Mode='Full Communication' COMM\_

*Comment* The contents of the initialization data structure are implementation

COMM\_SILENT\_COM 4 –

SILENT\_COM: Communicatio Mode='Silent Communication'

<span id="page-110-7"></span>**[SWS\_ComM\_00162] Definition of datatype ComM\_ConfigType** d

specific

111 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* This type contains the implementation-specific post build configuration structure.

<span id="page-110-6"></span>implementation specific *Type* –

<span id="page-110-8"></span>**[SWS\_ComM\_00674] Definition of datatype ComM\_StateType** d

COMM\_NO\_COM\_NO\_ PENDING\_REQUEST

COMM\_NO\_COM\_ REQUEST\_PENDING

COMM\_FULL\_COM\_ NETWORK\_REQUESTED

<span id="page-110-5"></span>COMM\_FULL\_COM\_ READY\_SLEEP

*Description* State and sub-state of ComM state machine

*Available via* ComM.h

<span id="page-110-0"></span>**8.2.3 ComM\_StateType**

*Kind* Type *Derived from* uint8

*Available via* ComM.h

<span id="page-110-1"></span>**8.2.4 ComM\_ConfigType**

*Kind* Structure

*Available via* ComM.h

*Elements*

c

*Name* ComM\_ConfigType

*Range*

c

*Name* ComM\_StateType

c

<span id="page-111-0"></span>**8.3 Function definitions**

• ComM\_GetVersionInfo

*Service Name* ComM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComM.h

<span id="page-111-3"></span>**[SWS\_ComM\_00793]**

<span id="page-111-4"></span>**[SWS\_ComM\_00864]**

*Syntax* void ComM\_Init (

)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-22-10)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-22-10)

default values for the initialization.c

the following ones:

• ComM\_Init

<span id="page-111-1"></span>**8.3.1 ComM\_Init**

d

c

This is a list of functions provided for upper layer modules.

<span id="page-111-2"></span>**[SWS\_ComM\_00146] Definition of API function ComM\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-22-10) [SRS\\_BSW\\_00358,](#page-22-11) [SRS\\_BSW\\_00414](#page-23-12)

[const ComM\\_ConfigType\\*](#page-110-6) ConfigPtr

*Description* Initializes the AUTOSAR Communication Manager and restarts the internal state machines.

dCaveats of ComM\_Init(): The NVRAM Manager module has to be initialized to have

dIn ComM\_Init() ComM shall read non-volatile parameters specified in [\[SWS\\_ComM\\_00103\]](#page-144-1) with the values read from non-volatile memory (NVRAM). If no parameters are available (e.g. reading of NvM Block fails), ComM shall use the

112 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Parameters (in)* ConfigPtr Pointer to post-build configuration data

the possibility to "direct" access the ComM module's parameters.c

Note: All functions in this chapter requires previous initialization (ComM\_Init), except

<span id="page-112-0"></span>**[SWS\_ComM\_01098]**

<span id="page-112-1"></span>**[SWS\_ComM\_01099]**

<span id="page-112-2"></span>**[SWS\_ComM\_01100]**

[\[SWS\\_ComM\\_00103\]](#page-144-1).

<span id="page-112-3"></span>**[SWS\_ComM\_01101]**

PNC Gateway.c

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-22-10)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-22-10)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-22-10)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-22-10)

ComM\_UpdatePncToChannelMapping.

runtime error [COMM\\_E\\_READ\\_NV\\_FAILED](#page-93-5) to DET.c

that holds the statically configured PNCs for the node.c

dDefault value used for initialization of the inhibition counter shall be 0.c

dDefault value used for initialization of the PNC-to-channel Mapping shall be a twodimensional array with the statically configured mapping of PNC to channels of the

dDefault value used for initialization of the PNC Membership shall be a PNC bit vector

Note for [\[SWS\\_ComM\\_01100\]](#page-112-2): Default values for [ComMEcuGroupClassification](#page-179-1) and inhibition status are used according to configuration parameters referenced in

dIf reading the data from non-volatile memory (NVRAM) fails, ComM shall report the

Note to [\[SWS\\_ComM\\_01101\]](#page-112-3): If ComM reports [COMM\\_E\\_READ\\_NV\\_FAILED](#page-93-5), an application could react on this error scenario, e.g. update PNC Membership by calling ComM\_UpdatePncMembership or update PNC-to-channel Mapping by calling

113 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-113-0"></span>**8.3.2 ComM\_DeInit**

d

c

called.

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-22-12)

*Syntax* void ComM\_DeInit (

void )

*Upstream requirements:* [SRS\\_ModeMgm\\_09083](#page-23-0)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-23-8)

[\[SWS\\_ComM\\_00103\]](#page-144-1) to NVRAM.c

*Service Name* ComM\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComM.h

<span id="page-113-3"></span>**[SWS\_ComM\_00794]**

<span id="page-113-2"></span>**[SWS\_ComM\_00865]**

<span id="page-113-1"></span>**[SWS\_ComM\_00147] Definition of API function ComM\_DeInit**

*Description* This API de-initializes the AUTOSAR Communication Manager.

by the ComM module are in [COMM\\_NO\\_COMMUNICATION](#page-163-6) mode.c

dDe-initialization in ComM\_DeInit() shall only be performed if all channels controlled

Rationale for [\[SWS\\_ComM\\_00794\]](#page-113-3): Since the ComM\_DeInit()API cannot return an error message, it must be assured that all channels are in [COMM\\_NO\\_COMMUNICATION](#page-163-6) mode and [COMM\\_NO\\_COM\\_NO\\_PENDING\\_REQUEST](#page-110-2) sub-state before ComM\_DeInit()is

dIn ComM\_DeInit ComM shall store non-volatile parameters specified in

114 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Default value after startup or after ComM\_DeInit() is called. COMM\_INIT: The ComM is initialized and usable.

E\_NOT\_OK: Return of initialization status failed

E\_NOT\_OK: Return of Inhibition Status failed

M\_DeInit() ComM should have status COMM\_UNINIT, and a new call to ComM\_Init needed to

<span id="page-114-0"></span>**8.3.3 ComM\_GetStatus**

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Available via* ComM.h

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* ComM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-114-1"></span>**8.3.4 ComM\_GetInhibitionStatus**

*Service Name* ComM\_GetInhibitionStatus

)

*Syntax* Std\_ReturnType ComM\_GetInhibitionStatus (

*Parameters (in)* Channel See NetworkHandleType

*Description* Returns the inhibition status of a ComM channel.

*Parameters (out)* Status See ComM\_InhibitionStatusType

*Return value* Std\_ReturnType E\_OK: Successfully returned Inhibition Status

115 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-114-3"></span>NetworkHandleType Channel, [ComM\\_InhibitionStatusType\\*](#page-158-7) Status

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-23-8)

)

*Syntax* Std\_ReturnType ComM\_GetStatus (

*Service Name* ComM\_GetStatus

<span id="page-114-2"></span>**[SWS\_ComM\_00242] Definition of API function ComM\_GetStatus**

[ComM\\_InitStatusType\\*](#page-109-10) Status

*Parameters (out)* Status COMM\_UNINIT: The ComM is not initialized or not usable.

*Description* Returns the initialization status of the AUTOSAR Communication Manager. After a call to Com

make sure ComM restart internal state machines to defailt values.

<span id="page-114-4"></span>**[SWS\_ComM\_00619] Definition of API function ComM\_GetInhibitionStatus** d

*Return value* Std\_ReturnType E\_OK: Successfully return of initialization status

<span id="page-115-0"></span>**8.3.5 ComM\_RequestComMode**

d

*Upstream requirements:* [SRS\\_ModeMgm\\_09081](#page-23-13)

*Syntax* Std\_ReturnType ComM\_RequestComMode (

*Description* Requesting of a Communication Mode by a user.

Note:

*Upstream requirements:* [SRS\\_ModeMgm\\_09090](#page-24-7)

nels. A user is statically mapped to one or more channels.c

<span id="page-115-3"></span>[ComM\\_UserHandleType](#page-159-3) User, [ComM\\_ModeType](#page-158-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

*Return value* Std\_ReturnType E\_OK: Successfully changed to the new mode

which is compatible with OA TC10). The following modes are valid user requests:

to a ComM communication inhibition

dConfiguration of ComM\_RequestComMode: Relationship between users and chan-

116 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

• COMM\_NO\_COMMUNICATION

ComMode COMM\_FULL\_COMMUNICATION COMM\_NO\_ COMMUNICATION

of mode inhibition.

The following modes are no vaild user requests, since they are used as internal modes: • COMM\_SILENT\_COMMUNICATION (this mode is used for synchronization at shutdown) • COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST (this mode is used internally within the ComM channel statemachine to trigger the lower layers to request a wakeup on the network if the used hardware support such a feature. (e.g. Ethernet hardware

• COMM\_FULL\_COMMUNICATION. The communication request could also be released due

E\_NOT\_OK: Changing to the new mode failed

[COMM\\_E\\_MODE\\_LIMITATION](#page-108-5): Mode can not be granted because

*Service Name* ComM\_RequestComMode

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

<span id="page-115-2"></span>**[SWS\_ComM\_00795]**

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-115-1"></span>**[SWS\_ComM\_00110] Definition of API function ComM\_RequestComMode**

E\_NOT\_OK: Return of maximum allowed Communication Mode

<span id="page-116-0"></span>**8.3.6 ComM\_GetMaxComMode**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* ComM.h

<span id="page-116-2"></span>**[SWS\_ComM\_00374]**

<span id="page-116-1"></span>**[SWS\_ComM\_00796]**

*Upstream requirements:* [SRS\\_ModeMgm\\_09149](#page-24-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09090](#page-24-7)

nels. A user is statically mapped to one or more channels.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* ComM\_GetMaxComMode

)

*Syntax* Std\_ReturnType ComM\_GetMaxComMode (

*Parameters (out)* ComMode See ComM\_ModeType

<span id="page-116-4"></span>**[SWS\_ComM\_00085] Definition of API function ComM\_GetMaxComMode** d

*Return value* Std\_ReturnType E\_OK: Successfully returned maximum allowed Communication Mode

failed *Description* Function to query the maximum allowed Communication Mode of the corresponding user.

Use Case: This function provides the possibility to request the maximum possible mode (e.g. user wants to check if it is possible to get "Full Communication" mode

dIf more than one channel is linked to one user request and the maximum allowed modes of the channels are different, then the function ComM\_GetMaxComMode shall

dConfiguration of ComM\_GetMaxComMode: Relationship between users and chan-

117 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

return the lowest mode (see [\[SWS\\_ComM\\_00867\]](#page-27-1) and [\[SWS\\_ComM\\_00868\]](#page-27-2)).c

or if a limitation/inhibition is active). This is needed for diagnosis/debugging..

<span id="page-116-3"></span>[ComM\\_UserHandleType](#page-159-3) User, [ComM\\_ModeType\\*](#page-158-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

E\_NOT\_OK: Return of requested Communication Mode failed

<span id="page-117-0"></span>**8.3.7 ComM\_GetRequestedComMode**

*Upstream requirements:* [SRS\\_ModeMgm\\_09149](#page-24-1)

*Service Name* ComM\_GetRequestedComMode

)

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* ComM.h

of the same data.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType ComM\_GetRequestedComMode (

<span id="page-117-2"></span>[ComM\\_UserHandleType](#page-159-3) User, [ComM\\_ModeType\\*](#page-158-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

*Return value* Std\_ReturnType E\_OK: Successfully returned requested Communication Mode

*Description* Function to query the currently requested Communication Mode of the corresponding user.

Rationale for [\[SWS\\_ComM\\_00079\]](#page-117-1): The requested user "Communication Mode" has to be stored volatile within the Communication Manager Module itself, to prevent re-

Comment: If the Communication Manager Module would not have this service every user has to store the status on its own –> redundant and possibly inconsistent storage

Note: A user is statically mapped to one or more channels. The relationship between users and channels is reflected by the configuration (see [\[ECUC\\_ComM\\_00658\]](#page-200-0)).

118 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Parameters (out)* ComMode Name of the requested mode

dundant storage of status information by the users.

d

c

<span id="page-117-1"></span>**[SWS\_ComM\_00079] Definition of API function ComM\_GetRequestedComMode**

<span id="page-118-0"></span>**8.3.8 ComM\_GetCurrentComMode**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09084](#page-23-9)

*Service Name* ComM\_GetCurrentComMode

)

*Upstream requirements:* [SRS\\_ModeMgm\\_09172](#page-24-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09090](#page-24-7)

(see [\[SWS\\_ComM\\_00867\]](#page-27-1) and [\[SWS\\_ComM\\_00868\]](#page-27-2)).c

channels. A user is statically mapped to one or more channels.c

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* ComM.h

<span id="page-118-3"></span>**[SWS\_ComM\_00176]**

<span id="page-118-2"></span>**[SWS\_ComM\_00798]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType ComM\_GetCurrentComMode (

*Parameters (out)* ComMode See ComM\_ModeType

<span id="page-118-4"></span>[ComM\\_UserHandleType](#page-159-3) User, [ComM\\_ModeType\\*](#page-158-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

<span id="page-118-1"></span>**[SWS\_ComM\_00083] Definition of API function ComM\_GetCurrentComMode**

*Return value* Std\_ReturnType E\_OK: Successfully returned Communication Mode from Bus

*Description* Function to query the current Communication Mode. ComM shall use the corresponding

State Manager

Manager failed

(Call to Bus State Manager API: <Bus>SM \_GetCurrentComMode(...))

dIf more than one channel is linked to one user request and the modes of the channels are different, the function ComM\_GetCurrentComMode shall return the lowest mode

dConfiguration of ComM\_GetCurrentComMode: Relationship between users and

119 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

interfaces of the Bus State Managers to get the current Communication Mode of the network.

E\_NOT\_OK: Return of Communication Mode from Bus State

E\_NOT\_OK: Return of the PNC state referenced by the given Com

[COMM\\_E\\_MULTIPLE\\_PNC\\_ASSIGNED](#page-108-6): Function could not provide the current mode of the PNC, since multiple PNCs are

[COMM\\_E\\_NO\\_PNC\\_ASSIGNED](#page-108-7): Function could not provide the current mode of the PNC, since no PNC is assigned to the

<span id="page-119-0"></span>**8.3.9 ComM\_GetCurrentPNCComMode**

*Service Name* ComM\_GetCurrentPNCComMode

)

*Service ID [hex]* 0x6a

*Parameters (inout)* None

*Available via* ComM.h

<span id="page-119-1"></span>**[SWS\_ComM\_01022]**

<span id="page-119-2"></span>**[SWS\_ComM\_01023]**

as [ComMode](#page-119-4) .c

modes.

[ComMode](#page-119-4).c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType ComM\_GetCurrentPNCComMode (

*Parameters (out)* ComMode See ComM\_ModeType

user is assigned to.

*Upstream requirements:* [SRS\\_ModeMgm\\_09149](#page-24-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09149](#page-24-1)

<span id="page-119-5"></span>[ComM\\_UserHandleType](#page-159-3) User, [ComM\\_ModeType\\*](#page-158-6) ComMode

*Parameters (in)* User Handle of the user who requests a mode

d

c

<span id="page-119-3"></span>**[SWS\_ComM\_91002] Definition of API function ComM\_GetCurrentPNCComMode**

*Return value* Std\_ReturnType E\_OK: Successfully returned the state of the PNC referenced by

<span id="page-119-4"></span>the given ComMUser

assigned to the affected user

MUser failed

affected user

*Description* The function returns the current Communication Mode of the corresponding PNC the affected

dIf more than one PNC is assigned to the affected user, the function ComM\_GetCurrentPNCComMode shall return [COMM\\_E\\_MULTIPLE\\_PNC\\_ASSIGNED](#page-108-6)

Comment to [\[SWS\\_ComM\\_01022\]](#page-119-1): For multiple PNCs it is not possible to return a consistent communication mode since the PNCs could have different communication

dIf no PNC is assigned to the affected user, the function ComM\_GetCurrentPNCComMode shall return [COMM\\_E\\_NO\\_PNC\\_ASSIGNED](#page-108-7) as

120 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-120-2"></span>**[SWS\_ComM\_01024]**

[MUNICATION](#page-163-6) as [ComMode](#page-119-4).c

channel statemachine

<span id="page-120-1"></span>**[SWS\_ComM\_01025]**

**ping**

d

*Upstream requirements:* [SRS\\_ModeMgm\\_09149](#page-24-1)

dIf [\[SWS\\_ComM\\_01022\]](#page-119-1) and [\[SWS\\_ComM\\_01023\]](#page-119-2) do not apply, the function shall query for the current communication mode of the corresponding PNC statemachine the user is assigned to. If the corresponding PNC statemachine is in main state [COMM\\_PNC\\_FULL\\_COMMUNICATION](#page-33-6), then the function shall return [COMM\\_FULL\\_COM-](#page-163-4)[MUNICATION](#page-163-4) as [ComMode](#page-119-4). If the corresponding PNC statemachine is main state COMM\_PNC\_NO\_COMMUNCATION, then the function shall return [COMM\\_NO\\_COM-](#page-163-6)

Note: The service interface ComM\_UserRequest provides the possibility among others to query for the current mode of a channel and to query for the current mode of a PNC. Since the service interface has [ComM\\_ModeType](#page-158-6) as a return value type, the main state of the ComM PNC statemachine has to be mapped to the main state of the ComM

dConfiguration of ComM\_GetCurrentPNCComMode: Relationship between users and

<span id="page-120-3"></span>**[SWS\_ComM\_91013] Definition of API function ComM\_GetPncToChannelMap-**

*Parameters (out)* MappingTable Pointer to an array of uint8 which stores for each channel a PNC

5

121 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

bit vector representing the mapping of PNCs to the channel

*Upstream requirements:* [SRS\\_ModeMgm\\_09090,](#page-24-7) [SRS\\_ModeMgm\\_09246](#page-25-1)

PNCs. A user is statically mapped to one or more PNCs.c

<span id="page-120-0"></span>**8.3.10 ComM\_GetPncToChannelMapping**

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

*Service Name* ComM\_GetPncToChannelMapping

<span id="page-120-4"></span>)

*Service ID [hex]* 0x68

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_GetPncToChannelMapping ( uint8\* MappingTable, uint8\* ChannelCnt, uint8\* PNCBitVectorLength

E\_NOT\_OK: Getting of PNC-to-channel-mapping entry failed [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8): Functionality cannot be executed

4

*Return value* Std\_ReturnType E\_OK: Successfully get PNC-to-channel-mapping entry

*Description* This function returns the current configuration of the ECUs PNC-to-channel-mapping.

dFunction ComM\_GetPncToChannelMapping shall be only available if [ComMPnc-](#page-180-0)[GatewayEnabled](#page-180-0) and [ComMDynamicPncToChannelMappingSupport](#page-179-0) are set to

dIf [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE on at least one channel and when PNC learning phase is active, then the function ComM\_GetPncToChannelMapping shall return with [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8).c

dIf [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE on at least one channel and when PNC learning phase is not active, then the function ComM\_GetPncToChannelMapping shall provide within MappingTable the current PNC-to-channel mapping as a two-dimensional array where on first dimension all ComM channels where [ComMPncGatewayType](#page-193-0) is set are handled according to their derived order in ComM and on second dimension all configured [ComMPnc](#page-201-2) according to their order given by their [ComMPncId](#page-201-1). ComM shall also set the parameter [Channel-](#page-121-3)

Note: The content of this MappingTable can only be interpreted correctly by application

122 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

or tester correctly if the number of Channels and PNCs and their order is known.

[Cnt](#page-121-3) and [PNCBitVectorLength](#page-121-4) accordingly and return with E\_OK.c

*Available via* ComM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_09258](#page-25-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

<span id="page-121-0"></span>**[SWS\_ComM\_01034]**

<span id="page-121-1"></span>**[SWS\_ComM\_01035]**

<span id="page-121-2"></span>**[SWS\_ComM\_01036]**

c

TRUE.c

<span id="page-121-4"></span>MappingTable

represents one PNC

<span id="page-121-3"></span>ChannelCnt Pointer to the number of physical channels passed in the

PNCBitVectorLength Pointer to the length in bytes of the PNC bit vector where each bit

because PNC learning phase is active.

<span id="page-122-0"></span>**8.3.11 ComM\_UpdatePncToChannelMapping**

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

*Service Name* ComM\_UpdatePncToChannelMapping

)

*Service ID [hex]* 0x62

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_09258](#page-25-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

match, then ComM shall return with E\_NOT\_OK.c

<span id="page-122-1"></span>**[SWS\_ComM\_01037]**

<span id="page-122-2"></span>**[SWS\_ComM\_01038]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_UpdatePncToChannelMapping ( const uint8\* MappingTable,

> uint8 channelCnt, uint8 PNCBitVectorLength

**Mapping**

d

c

TRUE.c

<span id="page-122-3"></span>**[SWS\_ComM\_91015] Definition of API function ComM\_UpdatePncToChannel**

MappingTable Pointer to an array of uint8 which stores for each channel a PNC

PNCBitVectorLength Length in bytes of the PNC bit vector where each bit represents

because PNC learning phase is active.

channelCnt Number of physical channels passed in the MappingTable

<span id="page-122-4"></span>one PNC

dFunction ComM\_UpdatePncToChannelMapping shall be only available if [ComMPnc-](#page-180-0)[GatewayEnabled](#page-180-0) and [ComMDynamicPncToChannelMappingSupport](#page-179-0) are set to

dIf [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE on at least one channel and the function ComM\_UpdatePncToChannelMapping is called, ComM shall check if ChannelCnt matches the number of ComM channels where [ComMPncGate](#page-193-0)[wayType](#page-193-0) is set and [PNCBitVectorLength](#page-122-4) matches the length PNC bit vector. If one parameter does not match and ComMDevErrorDetect is set to TRUE, then ComM shall call Det\_ReportError with [COMM\\_E\\_WRONG\\_PARAMETERS](#page-92-5). If one parameter does not

123 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Return value* Std\_ReturnType E\_OK: Successfully set PNC-to-channel-mapping entry

*Description* This function can be used to set entries within the ECUs PNC-to-channel-mapping

<span id="page-122-5"></span>bit vector representing the mapping of PNCs to the channel

E\_NOT\_OK: Set of PNC-to-channel-mapping entry failed [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8): Functionality cannot be executed

<span id="page-123-1"></span>**[SWS\_ComM\_01039]**

<span id="page-123-2"></span>**[SWS\_ComM\_01040]**

turn with E\_OK.c

**ping**

d

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

return with [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

<span id="page-123-0"></span>**8.3.12 ComM\_ResetPncToChannelMapping**

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

*Service Name* ComM\_ResetPncToChannelMapping

values

*Service ID [hex]* 0x63

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-123-4"></span>void )

*Syntax* Std\_ReturnType ComM\_ResetPncToChannelMapping (

dIf [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE on at least one channel, when passed parameters match (see [\[SWS\\_ComM\\_01038\]](#page-122-2)) and when PNC learning phase is active, then the function ComM\_UpdatePncToChannelMapping shall

dIf [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE on at least one channel, when passed parameters match (see [\[SWS\\_ComM\\_01038\]](#page-122-2)) and PNC learning phase is not active, then the function ComM\_UpdatePncToChannelMapping shall merge for all PNCs the provided information with their current PNC-to-channel mappings whereby MappingTable shall be interpreted as a two-dimensional array with on first dimension all ComM channels where [ComMPncGatewayType](#page-193-0) is set are handled according to their derived order in ComM and on second dimension all configured [ComMPnc](#page-201-2) according to their order given by their [ComMPncId](#page-201-1). Additionally it shall re-

<span id="page-123-3"></span>**[SWS\_ComM\_91017] Definition of API function ComM\_ResetPncToChannelMap-**

*Return value* Std\_ReturnType E\_OK: Successfully reset PNC-to-channel-mapping to default

*Description* This function resets dynamic entries within the ECUs PNC-to-channel-mapping to default

5

124 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

E\_NOT\_OK: Reset of PNC-to-channel-mapping to default failed [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8): Functionality cannot be executed

because PNC learning phase is active.

4

dFunction ComM\_ResetPncToChannelMapping shall be only available if [ComMPnc-](#page-180-0)[GatewayEnabled](#page-180-0) and [ComMDynamicPncToChannelMappingSupport](#page-179-0) are set to

dIf [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE on at least one channel and when PNC learning phase is active, then the function ComM\_ResetPncToChannelMapping shall return with [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8).c

dIf [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE on at least one channel and when PNC learning phase is not active, then the function ComM\_ResetPncToChannelMapping shall set the PNC-to-channel mappings to the default values from the original configuration (i.e. static entries) and return with E\_OK.c

<span id="page-124-4"></span>**[SWS\_ComM\_91019] Definition of API function ComM\_PnLearningRequest**

5

125 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Available via* ComM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_09258](#page-25-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

<span id="page-124-0"></span>**8.3.13 ComM\_PnLearningRequest**

*Upstream requirements:* [SRS\\_ModeMgm\\_09260](#page-25-8)

*Syntax* Std\_ReturnType ComM\_PnLearningRequest (

<span id="page-124-5"></span>void )

*Service Name* ComM\_PnLearningRequest

*Service ID [hex]* 0x64

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-124-1"></span>**[SWS\_ComM\_01041]**

<span id="page-124-2"></span>**[SWS\_ComM\_01042]**

<span id="page-124-3"></span>**[SWS\_ComM\_01043]**

c

TRUE.c

d

E\_NOT\_OK: PNC Learning algorithm could not be started [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8): Functionality cannot be executed

because PNC learning phase is active.

Learning Bit (in order for receiving nodes to respond) together with the Repeat Message Request Bit (in order for receiving nodes to return into NM Repeat Message State). This

function is used for the optional Dynamic PNC-to-channel-mapping feature.

dFunction ComM\_PnLearningRequest shall be only available if [ComMDynamicPnc-](#page-179-0)

dIf [ComMDynamicPncToChannelMappingSupport](#page-179-0) is set to TRUE on at least one channel and when PNC learning phase is active, then the function

dIf ComM\_PnLearningRequest is called, PNC learning phase is inactive and at least one ComMChannel resides in another state than [COMM\\_FULL\\_COMMUNICATION](#page-163-4), then

Note: When ComM\_PnLearningRequest is called, all relevant communication channels need to be already in [COMM\\_FULL\\_COMMUNICATION](#page-163-4) state. This could be achieved by requesting an active diagnostic session via call of ComM\_DCM\_ActiveDiagnostic(). The learning phase may be triggered by a diagnostic

dIf [ComMDynamicPncToChannelMappingSupport](#page-179-0) is set to TRUE on at least one channel and when the PNC learning phase is not active, then the function ComM\_PnLearningRequest shall call the API Nm\_PnLearningRequest on all channels where [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE and re-

126 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComM\_PnLearningRequest shall return with [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8).c

the function ComM\_PnLearningRequest shall return with E\_NOT\_OK.c

4

*Return value* Std\_ReturnType E\_OK: Successfully started PNC Learning algorithm

*Available via* ComM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_09258](#page-25-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09260](#page-25-8)

*Upstream requirements:* [SRS\\_ModeMgm\\_09260](#page-25-8)

*Upstream requirements:* [SRS\\_ModeMgm\\_09260](#page-25-8)

[ToChannelMappingSupport](#page-179-0) is set to TRUE.c

<span id="page-125-0"></span>**[SWS\_ComM\_01044]**

<span id="page-125-1"></span>**[SWS\_ComM\_01045]**

<span id="page-125-3"></span>**[SWS\_ComM\_01058]**

<span id="page-125-2"></span>**[SWS\_ComM\_01046]**

turn with E\_OK.c

tester.

c

*Description* Triggers the NM to return into NM Repeat Message State and send the Partial Network

<span id="page-126-0"></span>**8.3.14 ComM\_UpdatePncMembership**

*Upstream requirements:* [SRS\\_ModeMgm\\_09263](#page-26-8)

*Service Name* ComM\_UpdatePncMembership

)

*Upstream requirements:* [SRS\\_ModeMgm\\_09258](#page-25-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09260](#page-25-8)

*Upstream requirements:* [SRS\\_ModeMgm\\_09260](#page-25-8)

[ncToChannelMappingSupport](#page-179-0) is set to TRUE.c

*Service ID [hex]* 0x65

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

<span id="page-126-1"></span>**[SWS\_ComM\_01047]**

<span id="page-126-2"></span>**[SWS\_ComM\_01048]**

<span id="page-126-3"></span>**[SWS\_ComM\_01049]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_UpdatePncMembership ( boolean Control,

<span id="page-126-6"></span>const uint8\* PncMembership

*Return value* Std\_ReturnType E\_OK: ComM\_PncMembership successfully updated

*Description* This function is used by SWCs to update the PNC membership which is transmitted during PNC

dFunction ComM\_UpdatePncMembership shall be only available if [ComMDynamicP-](#page-179-0)

dIf [ComMDynamicPncToChannelMappingSupport](#page-179-0) is set to TRUE on at least on channel and when PNC learning phase is active, then the function

dIf [ComMDynamicPncToChannelMappingEnabled](#page-191-0) is set to TRUE on at least on channel and PNC Learning phase is not active, then the function

127 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComM\_UpdatePncMembership shall return with [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8).c

ComM\_UpdatePncMembership shall perform the following actions:

d

c

<span id="page-126-4"></span>**[SWS\_ComM\_91021] Definition of API function ComM\_UpdatePncMembership**

Control Boolean Parameter: 0 = Unset the corresponding Bits in PncBit

PncMembership Array of uint8 with <PNC Vector Length> Elements that holds the current PNC Membership of the node

because PNC learning phase is active.

Learning. This function is used for the optional Dynamic PNC-to-channel-mapping feature.

<span id="page-126-5"></span>Mask 1 = Set the corresponding Bits in PncBitMask

E\_NOT\_OK: Error occurred while updating the PNC membership. [COMM\\_E\\_LEARNING\\_ACTIVE](#page-108-8): Functionality cannot be executed

• When Control = 0, then the current PNC membership shall be applied with logical AND (conjunction) operation on the parameter [PncMembership](#page-126-5) (This clears all PNC bits of the current membership besides the one provided by the parameter)

• When Control = 1, then the current PNC membership shall be applied with logical OR (disjunction) operation on the parameter [PncMembership](#page-126-5) (This sets addi-

> Status FALSE: Wake up inhibition is switched off TRUE: Wake up inhibition is switched on

> > ECUC\_ComM\_00563)

E\_NOT\_OK: Change of wake up status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see

*Return value* Std\_ReturnType E\_OK: Successfully changed wake up status for the channel

dConfiguration of ComM\_PreventWakeUp: Configurable with [ComMWakeupInhibi-](#page-184-0)

128 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding channel.

tional all PNC bits provided by the parameter to the current membership)

<span id="page-127-2"></span>**[SWS\_ComM\_00156] Definition of API function ComM\_PreventWakeUp**

<span id="page-127-3"></span>NetworkHandleType Channel,

• Return with E\_OK.

<span id="page-127-0"></span>**8.3.15 ComM\_PreventWakeUp**

*Upstream requirements:* [SRS\\_ModeMgm\\_09157](#page-24-8)

*Syntax* Std\_ReturnType ComM\_PreventWakeUp (

boolean Status

*Parameters (in)* Channel See NetworkHandleType

*Service Name* ComM\_PreventWakeUp

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

<span id="page-127-1"></span>**[SWS\_ComM\_00799]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Upstream requirements:* [SRS\\_ModeMgm\\_09089](#page-24-9)

[tionEnabled](#page-184-0) (see [\[ECUC\\_ComM\\_00559\]](#page-184-1)).c

c

d

c

<span id="page-128-0"></span>**8.3.16 ComM\_LimitChannelToNoComMode**

*Upstream requirements:* [SRS\\_ModeMgm\\_09157](#page-24-8)

*Service Name* ComM\_LimitChannelToNoComMode

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

[ingNoComm](#page-181-2) (see [\[ECUC\\_ComM\\_00558\]](#page-181-3)).c

<span id="page-128-1"></span>**[SWS\_ComM\_00800]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_LimitChannelToNoComMode ( NetworkHandleType Channel,

<span id="page-128-3"></span>boolean Status

*Parameters (in)* Channel See NetworkHandleType

**Mode**

d

c

<span id="page-128-2"></span>**[SWS\_ComM\_00163] Definition of API function ComM\_LimitChannelToNoCom**

Status FALSE: Limit channel to COMM\_NO\_COMMUNICATION

ECUC\_ComM\_00563)

COMMUNICATION to a higher Communication Mode. (See also ComM\_LimitECUToNoCom

enabled

*Return value* Std\_ReturnType E\_OK: Successfully changed inhibition status for the channel

dConfiguration of ComM\_LimitChannelToNoComMode: Configurable with [ComMMod](#page-180-4)[eLimitationEnabled](#page-180-4) (see [\[ECUC\\_ComM\\_00560\]](#page-180-5)) and [ComMResetAfterForc-](#page-181-2)

129 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* Changes the inhibition status for the channel for changing from COMM\_NO\_

Mode, same functionality but for all channels)

disabled TRUE: Limit channel to COMM\_NO\_COMMUNICATION

E\_NOT\_OK: Change of inhibition status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see

<span id="page-129-3"></span>TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

E\_NOT\_OK: Change of inhibition status for the ECU failed, e.g. ComMEcuGroupClassification disables the functionality (see

<span id="page-129-0"></span>**8.3.17 ComM\_LimitECUToNoComMode**

*Upstream requirements:* [SRS\\_ModeMgm\\_09157](#page-24-8)

*Service Name* ComM\_LimitECUToNoComMode

)

*Upstream requirements:* [SRS\\_ModeMgm\\_09071](#page-23-5)

[ingNoComm](#page-181-2) (see [\[ECUC\\_ComM\\_00558\]](#page-181-3)).c

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

<span id="page-129-1"></span>**[SWS\_ComM\_00801]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_LimitECUToNoComMode ( boolean Status

d

c

<span id="page-129-2"></span>**[SWS\_ComM\_00124] Definition of API function ComM\_LimitECUToNoComMode**

*Parameters (in)* Status FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

ECUC\_ComM\_00563)

COMMUNICATION to a higher Communication Mode. (See also ComM\_LimitChannelToNo

*Return value* Std\_ReturnType E\_OK: Successfully changed inhibition status for the ECU

*Description* Changes the inhibition status for the ECU (=all channels) for changing from COMM\_NO\_

ComMode, same functionality but for a specific channels)

dConfiguration of ComM\_LimitECUToNoComMode: Configurable with [ComMMode-](#page-180-4)[LimitationEnabled](#page-180-4) (see [\[ECUC\\_ComM\\_00560\]](#page-180-5)) and [ComMResetAfterForc-](#page-181-2)

130 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-130-0"></span>**8.3.18 ComM\_ReadInhibitCounter**

d

c

d

*Upstream requirements:* [SRS\\_ModeMgm\\_09156](#page-24-13)

*Syntax* Std\_ReturnType ComM\_ReadInhibitCounter ( uint16\* CounterValue

*Service Name* ComM\_ReadInhibitCounter

*Service ID [hex]* 0x0d

*Parameters (in)* None *Parameters (inout)* None

*Available via* ComM.h

<span id="page-130-4"></span>**[SWS\_ComM\_00802]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-130-5"></span>)

*Upstream requirements:* [SRS\\_ModeMgm\\_09156](#page-24-13)

[alNvMBlockDescriptor](#page-184-2) is configured.c

<span id="page-130-1"></span>**8.3.19 ComM\_ResetInhibitCounter**

*Upstream requirements:* [SRS\\_ModeMgm\\_09156](#page-24-13)

void )

*Syntax* Std\_ReturnType ComM\_ResetInhibitCounter (

*Service Name* ComM\_ResetInhibitCounter

*Service ID [hex]* 0x0e

<span id="page-130-3"></span>**[SWS\_ComM\_00224] Definition of API function ComM\_ReadInhibitCounter**

*Parameters (out)* CounterValue Amount of rejected COMM\_FULL\_COMMUNICATION user requests.

*Description* This function returns the amount of rejected COMM\_FULL\_COMMUNICATION user requests.

dConfiguration of ComM\_ReadInhibitCounter: Configurable with [ComMModeLimita](#page-180-4)[tionEnabled](#page-180-4) (see [\[ECUC\\_ComM\\_00560\]](#page-180-5)). Function will only be available if [ComM-](#page-180-4)[ModeLimitationEnabled](#page-180-4) (see [\[ECUC\\_ComM\\_00560\]](#page-180-5)) is enabled and [ComMGlob-](#page-184-2)

<span id="page-130-2"></span>**[SWS\_ComM\_00108] Definition of API function ComM\_ResetInhibitCounter**

<span id="page-130-6"></span>5

131 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

E\_NOT\_OK: Return of Inhibition Counter failed

*Return value* Std\_ReturnType E\_OK: Successfully returned Inhibition Counter

4

Counter failed

dConfiguration of ComM\_ResetInhibitCounter: Configurable with [ComMModeLimita](#page-180-4)[tionEnabled](#page-180-4) (see [\[ECUC\\_ComM\\_00560\]](#page-180-5)). Function will only be available if [ComM-](#page-180-4)[ModeLimitationEnabled](#page-180-4) (see [\[ECUC\\_ComM\\_00560\]](#page-180-5)) is enabled and [ComMGlob-](#page-184-2)

<span id="page-131-3"></span>**[SWS\_ComM\_00552] Definition of API function ComM\_SetECUGroupClassifica-**

*Return value* Std\_ReturnType E\_OK: Successfully change the ECU Group Classification Status

132 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* This function resets the Inhibited COMM\_FULL\_COMMUNICATION request Counter.

COMM\_FULL\_COMMUNICATION Counter

E\_NOT\_OK: Reset of Inhibit COMM\_FULL\_COMMUNICATION

E\_NOT\_OK: Change of the ECU Group Classification Status failed

*Return value* Std\_ReturnType E\_OK: Successfully reset of Inhibit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_09155](#page-24-10)

[alNvMBlockDescriptor](#page-184-2) is configured.c

<span id="page-131-0"></span>**8.3.20 ComM\_SetECUGroupClassification**

*Service Name* ComM\_SetECUGroupClassification

)

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* ComM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType ComM\_SetECUGroupClassification (

*Parameters (in)* Status See ComM\_InhibitionStatusType

*Description* Changes the ECU Group Classification status (see chapter 10.2.2)

<span id="page-131-2"></span>[ComM\\_InhibitionStatusType](#page-158-7) Status

<span id="page-131-1"></span>**[SWS\_ComM\_00803]**

c

**tion** d

c

<span id="page-132-0"></span>**8.3.21 ComM\_GetVersionInfo**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-23-14)

*Service Name* ComM\_GetVersionInfo

*Service ID [hex]* 0x10

*Return value* None

<span id="page-132-2"></span>**[SWS\_ComM\_00620]**

*Available via* ComM.h

<span id="page-132-1"></span>**8.4 Callback notifications**

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-22-13)

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void ComM\_GetVersionInfo (

*Parameters (out)* Versioninfo See Std\_VersionInfoType

*Description* This function returns the version information of this module

)

<span id="page-132-3"></span>**[SWS\_ComM\_00370] Definition of API function ComM\_GetVersionInfo**

Std\_VersionInfoType\* Versioninfo

dAll the provided indication functions shall be implemented pre-compile time.c

Note: All functions in this chapter requires that the ComM module is initialized correctly.

133 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-133-0"></span>**8.4.1 AUTOSAR Network Management Interface**

<span id="page-133-4"></span>**[SWS\_ComM\_00383] Definition of callback function ComM\_Nm\_NetworkStartIn-**

*Description* Indication that a NM-message has been received in the Bus Sleep Mode, what indicates that some nodes in the network have already entered the Network Mode.

<span id="page-133-3"></span>**[SWS\_ComM\_00390] Definition of callback function ComM\_Nm\_NetworkMode** d

134 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

NetworkHandleType Channel

*Description* Notification that the network management has entered Network Mode.

<span id="page-133-1"></span>**8.4.1.1 ComM\_Nm\_NetworkStartIndication**

*Service Name* ComM\_Nm\_NetworkStartIndication

)

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

<span id="page-133-2"></span>**8.4.1.2 ComM\_Nm\_NetworkMode**

*Service Name* ComM\_Nm\_NetworkMode

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

*Syntax* void ComM\_Nm\_NetworkMode (

*Parameters (in)* Channel Channel

)

*Syntax* void ComM\_Nm\_NetworkStartIndication (

*Parameters (in)* Channel See NetworkHandleType

NetworkHandleType Channel

**dication** d

c

c

<span id="page-134-0"></span>**8.4.1.3 ComM\_Nm\_PrepareBusSleepMode**

*Service Name* ComM\_Nm\_PrepareBusSleepMode

*Parameters (in)* Channel Channel

)

*Syntax* void ComM\_Nm\_PrepareBusSleepMode (

NetworkHandleType Channel

**SleepMode** d

c

d

c

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

<span id="page-134-1"></span>**8.4.1.4 ComM\_Nm\_BusSleepMode**

*Service Name* ComM\_Nm\_BusSleepMode

)

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

*Syntax* void ComM\_Nm\_BusSleepMode (

*Parameters (in)* Channel Channel

<span id="page-134-3"></span>**[SWS\_ComM\_00391] Definition of callback function ComM\_Nm\_PrepareBus**

*Description* Notification that the network management has entered Prepare Bus-Sleep Mode. Reentrancy:

<span id="page-134-2"></span>**[SWS\_ComM\_00392] Definition of callback function ComM\_Nm\_BusSleepMode**

*Description* Notification that the network management has entered Bus-Sleep Mode. This callback function

135 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

should perform a transition of the hardware and transceiver to bus-sleep mode.

Reentrant (but not for the same NM-Channel)

NetworkHandleType Channel

<span id="page-135-0"></span>**8.4.1.5 ComM\_Nm\_RestartIndication**

*Service Name* ComM\_Nm\_RestartIndication

)

*Parameters (in)* Channel Channel

<span id="page-135-1"></span>**8.4.1.6 ComM\_Nm\_RepeatMessageLeftIndication**

*Upstream requirements:* [SRS\\_ModeMgm\\_09265](#page-26-4)

)

*Service ID [hex]* 0x66

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* ComM\_Nm\_RepeatMessageLeftIndication

phase ends.

*Syntax* void ComM\_Nm\_RepeatMessageLeftIndication (

*Parameters (in)* Channel See NetworkHandleType

NetworkHandleType Channel

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

*Syntax* void ComM\_Nm\_RestartIndication (

NetworkHandleType Channel

**tion** d

c

d

**Indication**

<span id="page-135-3"></span>**[SWS\_ComM\_00792] Definition of callback function ComM\_Nm\_RestartIndica-**

*Description* If NmIf has started to shut down the coordinated busses, AND not all coordinated busses have

<span id="page-135-2"></span>**[SWS\_ComM\_91024] Definition of API function ComM\_Nm\_RepeatMessageLeft**

*Description* Notification that the state of all <Bus>Nm has left RepeatMessage. This interface is used to

5

136 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

indicate by the optional Dynamic PNC-to-channel-mapping feature to indicate that learning

indicated bus sleep state, AND on at least on one of the coordinated busses NM is restarted, THEN the NM Interface shall call the callback function ComM\_Nm\_RestartIndication with the

nmNetworkHandle of the channels which have already indicated bus sleep state.

4

<span id="page-136-2"></span>**[SWS\_ComM\_91026] Definition of API function ComM\_Nm\_PncLearningBitIndi-**

*Available via* ComM\_Nm.h

<span id="page-136-0"></span>**8.4.1.7 ComM\_Nm\_PncLearningBitIndication**

*Upstream requirements:* [SRS\\_ModeMgm\\_09261](#page-25-9)

*Service Name* ComM\_Nm\_PncLearningBitIndication

)

*Service ID [hex]* 0x69

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**chronizedPncShutdown**

*Upstream requirements:* [SRS\\_ModeMgm\\_09269](#page-26-2)

)

*Service Name* ComM\_Nm\_ForwardSynchronizedPncShutdown

*Syntax* void ComM\_Nm\_ForwardSynchronizedPncShutdown ( NetworkHandleType Channel, const uint8\* PncBitVectorPtr

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

*Syntax* void ComM\_Nm\_PncLearningBitIndication (

*Parameters (in)* Channel See NetworkHandleType

<span id="page-136-1"></span>**8.4.1.8 ComM\_Nm\_ForwardSynchronizedPncShutdown**

NetworkHandleType Channel

*Description* Service to indicate that an NM message with set PNC Learning Bit has been received.

<span id="page-136-3"></span>**[SWS\_ComM\_91030] Definition of callback function ComM\_Nm\_ForwardSyn-**

<span id="page-136-4"></span>5

137 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

c

**cation**

d

c

d

4

*Description* If an ECU in role of an intermediate PNC coordinator receives a PN shutdown message via a

<span id="page-137-1"></span>**[SWS\_ComM\_91028] Definition of callback function ComM\_Nm\_UpdateEIRA**

*Upstream requirements:* [SRS\\_ModeMgm\\_09248,](#page-25-2) [SRS\\_ModeMgm\\_09250](#page-25-3)

const uint8\* PncBitVectorPtr

*Parameters (in)* PncBitVectorPtr Pointer to the PNC bit vector which contain the current

*Description* Function to indicate the current aggregated external / internal PNC request called by Nm.

138 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

PncBitVectorPtr Pointer to PNC Bit vector with all PNC bits set to "1" which are

<Bus>Nm, then ComM is immediately indicated via ComM\_Nm\_ForwardSynchronizedPnc Shutdown to forward the request for a synchronized PNC shutdown of the affected PNCs given by PncBitVectorPtr. Therefore, ComM will immediately release the affected PNC state machines and forward the PNC bit vector to the affected ComM Channels and the corresponding NM channels, respectively. Note: This supports a nearly synchronized PNC shutdown across the PN topology from the top-level PNC coordinator down to the subordinated

indicated for a synchronized PNC shutdown

aggregated internal and external PNC requests (EIRA)

*Service ID [hex]* 0x6b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

<span id="page-137-0"></span>**8.4.1.9 ComM\_Nm\_UpdateEIRA**

*Service Name* ComM\_Nm\_UpdateEIRA

*Service ID [hex]* 0x6c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

*Syntax* void ComM\_Nm\_UpdateEIRA (

)

c

d

c

*Parameters (in)* Channel Channel

PNC node.

<span id="page-138-0"></span>**8.4.1.10 ComM\_Nm\_UpdateERA**

*Service Name* ComM\_Nm\_UpdateERA *Syntax* void ComM\_Nm\_UpdateERA (

*Service ID [hex]* 0x6d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_Nm.h

<span id="page-138-2"></span>**8.4.2.1 ComM\_DCM\_ActiveDiagnostic**

*Service Name* ComM\_DCM\_ActiveDiagnostic

)

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void ComM\_DCM\_ActiveDiagnostic (

*Description* Indication of active diagnostic by the DCM.

)

*Parameters (in)* Channel Channel

d

c

**nostic** d

<span id="page-138-3"></span>**[SWS\_ComM\_91029] Definition of callback function ComM\_Nm\_UpdateERA**

PncBitVectorPtr PNC bit vector which contain the current external PNC requests (ERA) received on the given channel

*Upstream requirements:* [SRS\\_ModeMgm\\_09248,](#page-25-2) [SRS\\_ModeMgm\\_09250](#page-25-3)

NetworkHandleType Channel, const uint8\* PncBitVectorPtr

*Description* Function to indicate the current external PNC request per channel called by Nm.

<span id="page-138-4"></span>**[SWS\_ComM\_00873] Definition of callback function ComM\_DCM\_ActiveDiag-**

5

139 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-138-1"></span>**8.4.2 AUTOSAR Diagnostic Communication Manager Interface**

<span id="page-138-5"></span>NetworkHandleType Channel

*Parameters (in)* Channel Channel needed for Diagnostic communication

4

<span id="page-139-3"></span>**[SWS\_ComM\_00874] Definition of callback function ComM\_DCM\_InactiveDiag-**

*Parameters (in)* Channel Channel no longer needed for Diagnostic communication

<span id="page-139-4"></span>**[SWS\_ComM\_00275] Definition of callback function ComM\_EcuM\_WakeUpIndi-**

5

140 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Available via* ComM\_Dcm.h

<span id="page-139-0"></span>**8.4.2.2 ComM\_DCM\_InactiveDiagnostic**

*Service Name* ComM\_DCM\_InactiveDiagnostic

)

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_Dcm.h

*Syntax* void ComM\_DCM\_InactiveDiagnostic (

*Description* Indication of inactive diagnostic by the DCM.

<span id="page-139-1"></span>**8.4.3 AUTOSAR ECU State Manager Interface**

<span id="page-139-2"></span>**8.4.3.1 ComM\_EcuM\_WakeUpIndication**

*Service Name* ComM\_EcuM\_WakeUpIndication

)

*Parameters (in)* Channel Channel

*Service ID [hex]* 0x2a

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void ComM\_EcuM\_WakeUpIndication (

NetworkHandleType Channel

NetworkHandleType Channel

c

**nostic** d

c

**cation** d

4

<span id="page-140-1"></span>**[SWS\_ComM\_91001] Definition of callback function ComM\_EcuM\_PNCWakeUp**

141 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* Notification of a wake up on the corresponding channel.

<span id="page-140-0"></span>**8.4.3.2 ComM\_EcuM\_PNCWakeUpIndication**

*Service Name* ComM\_EcuM\_PNCWakeUpIndication

)

*Syntax* void ComM\_EcuM\_PNCWakeUpIndication (

PNCHandleType PNCid

*Parameters (in)* PNCid Identifier of the partial network cluster

*Description* Notification of a wake up on the corresponding partial network cluster.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

c

**Indication** d

*Service ID [hex]* 0x37

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* ComM\_EcuM.h

*Available via* ComM\_EcuM.h

<span id="page-141-0"></span>**8.4.4 AUTOSAR ECU State Manager and Basic Software Mode Manager Inter-**

<span id="page-141-5"></span>**[SWS\_ComM\_00871] Definition of callback function ComM\_CommunicationAl-**

allowed

*Description* EcuM or BswM shall indicate to ComM when communication is allowed. If EcuM/Flex is used:

<span id="page-141-6"></span>**[SWS\_ComM\_00675] Definition of callback function ComM\_BusSM\_ModeIndica-**

Allowed TRUE: Communication is allowed FALSE: Communication is not

**face**

**lowed** d

c

**tion** d

<span id="page-141-1"></span>**8.4.4.1 ComM\_CommunicationAllowed**

*Service Name* ComM\_CommunicationAllowed

)

*Parameters (in)* Channel Channel

BswM

*Service ID [hex]* 0x35

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* ComM\_BswM.h

<span id="page-141-2"></span>**8.4.5 Bus State Manager Interface**

<span id="page-141-3"></span>**8.4.5.1 ComM\_BusSM\_ModeIndication**

*Service Name* ComM\_BusSM\_ModeIndication

)

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* void ComM\_BusSM\_ModeIndication (

*Parameters (in)* Channel See NetworkHandleType

NetworkHandleType Channel, [ComM\\_ModeType](#page-158-6) ComMode

ComMode See ComM\_ModeType

5

142 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Syntax* void ComM\_CommunicationAllowed (

boolean Allowed

<span id="page-141-4"></span>NetworkHandleType Channel,

4

<span id="page-142-2"></span>**[SWS\_ComM\_91000] Definition of callback function ComM\_BusSM\_BusSleep**

*Description* Notification of the corresponding Bus State Manager that the actual bus mode is Bus-Sleep.

SLAVE\_PASSIVE and EthTrcvActAsSlavePassiveEnabled set to TRUE)

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

143 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Only applicable for ComM channels with ComMNmVariant set to SLAVE\_ACTIVE or SLAVE\_

E.g. LIN slaves (ComMNMVariant = SLAVE\_ACTIVE) or Ethernet channels with OA TC10 compliant Ethernet hardware which act as passive communication slave (ComMNMVariant =

propagate the indicated state to the users with means of the RTE and BswM.

*Description* Indication of the actual bus mode by the corresponding Bus State Manager. ComM shall

*Parameters (out)* None *Return value* None

*Available via* ComM.h

*Service ID [hex]* 0x34

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* ComM.h

<span id="page-142-1"></span>**8.5 Scheduled functions**

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-142-0"></span>**8.4.5.2 ComM\_BusSM\_BusSleepMode**

*Service Name* ComM\_BusSM\_BusSleepMode

)

*Syntax* void ComM\_BusSM\_BusSleepMode (

PASSIVE.

NetworkHandleType Channel

*Parameters (in)* Channel Identification of the channel

c

**Mode** d

c

<span id="page-143-3"></span>**[SWS\_ComM\_00429] Definition of scheduled function ComM\_MainFunc-**

*Description* This function shall perform the processing of the AUTOSAR ComM activities that are not

<span id="page-143-4"></span>**[SWS\_ComM\_00818]** dChannel.ShortName shall be used to configure

Note: ComMChannel.ShortName is the short name of the ComMChannel container

In this chapter all interfaces required from other modules are shown. An overview of

This section defines all interfaces, which are required to fulfill the core functionality of

144 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

that will be managed by the ComM\_MainFunction\_<ComMChannel.ShortName>

ComM\_MainFunction\_<ComMChannel.ShortName> (see section 10.2.2) .c

directly initiated by the calls e.g. from the RTE. There shall be one dedicated Main Function for

<span id="page-143-0"></span>**8.5.1 ComM\_MainFunction**

*Service ID [hex]* 0x60

*Available via* SchM\_ComM.h

<span id="page-143-1"></span>**8.6 Expected interfaces**

<span id="page-143-2"></span>**8.6.1 Mandatory interfaces**

the required interfaces is shown in Figure [5.1.](#page-18-3)

d

c

function

the module.

**tion\_<ComMChannel.ShortName>** *Upstream requirements:* [SRS\\_BSW\\_00373](#page-22-14)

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

<span id="page-144-2"></span>**[SWS\_ComM\_00828] Definition of mandatory interfaces required by module Com**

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

<span id="page-144-1"></span>**[SWS\_ComM\_00103]** dThe ComM module shall use the corresponding standardized services of the NVRAM Manager module (see SWS\_ComM\_00828) for storing and reading non-volatile configuration data ComMNoWakeup (see ECUC\_Com M\_00569), ComMEcuGroupClassification (see ECUC\_ComM\_00563), inhibition status (see SWS\_ComM\_00157), the Inhibit counter (see SWS\_ComM\_00140), the PNC-to-channel Mapping (see [SWS\_ComM\_01040]) and the PNC membership (see

145 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

NvM\_RestorePRAMBlockDefaults NvM.h Service to restore the default data to its

<span id="page-144-0"></span>**8.6.1.1 AUTOSAR NVRAM Manager module**

[SWS\_ComM\_01049]).c

*API Function Header File Description*

**M** d

c

Comment: See SWS\_ComM\_00864 and SWS\_ComM\_00865 when configuration data

dThe prefix for the StateManager APIs ("<Bus>SM") shall be CanSM, LinSM, FrSM, EthSM if the Parameter ComMBusType is COMM\_BUS\_TYPE\_CAN, COMM\_BUS\_

dIf ComMBusType = "COMM\_BUS\_TYPE\_CDD" the API prefix ("<Bus>SM") shall be

<span id="page-145-4"></span>**[SWS\_ComM\_00963]** dThe Communication Manager module shall use <Bus>SM\_ GetCurrentComMode() from the State Manager to query the current communication

<span id="page-145-3"></span>**[SWS\_ComM\_00958]** dThe Communication Manager module shall use <BusSm>\_ RequestComMode() from the State Manager to request a dedicated communication

When it is necessary to request a dedicated communication mode depends on the

For details of the functionality of the Bus State Manager modules refer to their Specifi-

Comment: Those APIs can be called re-entrant, as long as different channel & con-

146 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

current status of each instance of the channel state machine (see above).

TYPE\_LIN, COMM\_BUS\_TYPE\_FR or COMM\_BUS\_TYPE\_ETH accordingly.c

For details refer to the AUTOSAR NVRAM Manager module Specification [\[14\]](#page-15-13).

shall be read and stored

<span id="page-145-1"></span>**[SWS\_ComM\_00962]**

<span id="page-145-2"></span>**[SWS\_ComM\_00957]**

mode if necessary.c

cation [\[15\]](#page-15-14), [\[16\]](#page-15-15), [\[17\]](#page-15-16), [\[18\]](#page-16-1).

troller numbers are used.

mode.c

<span id="page-145-0"></span>**8.6.1.2 AUTOSAR Bus State Manager**

*Upstream requirements:* [SRS\\_ModeMgm\\_09155](#page-24-10)

*Upstream requirements:* [SRS\\_ModeMgm\\_09207](#page-24-14)

configured in the Parameter "ComMCDDBusPrefix".c

<span id="page-146-0"></span>**8.6.1.3 AUTOSAR Network Management Interface**

dThe ComM module shall use the corresponding functions to synchronize the bus start-

<span id="page-146-6"></span>**[SWS\_ComM\_00266]** dThe ComM module shall use the corresponding functions provided by DCM (see SWS\_ComM\_00828) to control the communication capabilities of

Comment: DCM provides no functions to start/stop transmission and reception. DCM ensures to control communication according the indicated Communication Manager

dThe ComM module shall use the corresponding function provided by RTE to indicate modes to the users. There shall be one indication per user. Fan-out in case of a mode indication related to more than one user shall be done by the Communication Manager

dIf more than one channel is linked to one user request and the modes of the channels

147 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

are different, the ComM module shall indicate the lowest mode to the user.c

<span id="page-146-2"></span>**8.6.1.5 AUTOSAR RTE interface provided by RTE to ComM for the SW-C**

up and shutdown of the Network Management (see SWS\_ComM\_00828).

For details refer to the AUTOSAR NM Interface Specification [\[19\]](#page-16-2).c

<span id="page-146-1"></span>**8.6.1.4 AUTOSAR Diagnostic Communication Manager Module**

For details refer to the AUTOSAR DCM Specification [\[20\]](#page-16-3).

*Upstream requirements:* [SRS\\_ModeMgm\\_09085](#page-23-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_09085](#page-23-4)

*Upstream requirements:* [SRS\\_ModeMgm\\_00049](#page-23-3)

<span id="page-146-3"></span>**[SWS\_ComM\_00261]**

the DCM module.c

Module states.

<span id="page-146-4"></span>**[SWS\_ComM\_00091]**

<span id="page-146-5"></span>**[SWS\_ComM\_00663]**

Module.c

<span id="page-147-1"></span>**[SWS\_ComM\_00662]**

<span id="page-147-0"></span>**[SWS\_ComM\_00778]**

mode port will be created.

details).

port UM001 \*/

LIST array.

*Upstream requirements:* [SRS\\_ModeMgm\\_09090](#page-24-7)

ports shall be UM000, UM001, ... UM<N>.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09085](#page-23-4)

API to obtain an array of the "UMnnn" ports at run-time:

userModePorts = Rte\_Ports\_ComM\_CurrentMode\_P();

userModePorts[n].Switch\_currentMode(newMode)

Management specification [\[11\]](#page-15-10).

on the RTE through the ports "UMnnn".c

to address specific users directly.

dThe sequence of users shall start with user 0 up to user N and the name of the mode

Rationale for SWS\_ComM\_00662: It shall be possible to use the port based API also

dThe ComM module shall explicitly indicate changes in modes to each individual user, to which a SW-C is connected. The ComM module shall do this by calling the right API

Comment: There is one such port per configured user to which a SW-C is connected. For users not used by SW-Cs (e.g. the users created due to ECUC\_ComM\_00840) no

Implementation Hint: An implementation of the ComM module could use any of the normal RTE-mechanisms to signal changes in the mode to the users. Given the specific configurability of the Communication Manager Module, using the RTE "Indirect API" seems most appropriate. This works as follows (consult the RTE specification for

An implementation of the Communication Manager Module can use the "Rte\_Ports"

/\* Return an array of all ports that provide the interface ComM\_CurrentMode. Because of the specific naming conventions chosen, the element n in this array of ports will reference to the port UM<nnn>. For example userModePorts[1] will be a handle on

The number of such userModePorts can be obtained through the call Rte\_NPorts\_ ComM\_CurrentMode\_P(). This value corresponds to the size of the COMM\_USER\_

To signal that a user n is in a new mode, the Communication Manager Module should:

For details refer to the AUTOSAR RTE specification [\[7\]](#page-15-6) and AUTOSAR Services Mode

148 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Comment: Within the array of ports, the ports are named alphabetically.

<span id="page-148-0"></span>**8.6.1.6 Basic Software Mode Manager (BswM)**

dThe ComM module shall use the corresponding function provided by BswM to report the states of Communication Manager Module channels (see SWS\_ComM\_00828).c

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-148-3"></span>**[SWS\_ComM\_00829] Definition of optional interfaces requested by module Com**

BswM\_ComM\_CurrentPNCMode BswM\_ComM.h Function is called by ComM to indicate the current

BswM\_ComM\_InitiateReset BswM\_ComM.h Function is called by ComM to signal a shutdown.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Nm\_PnLearningRequest Nm.h Set Repeat Message Request Bit and Partial

Nm\_UpdateIRA Nm.h Indication by ComM of internal PNC requests. This

149 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Det\_ReportError Det.h Service to report development errors.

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

For details refer to AUTOSAR Basic Software Mode Manager module [\[21\]](#page-16-4).

*API Function Header File Description*

*Upstream requirements:* [SRS\\_ModeMgm\\_09251](#page-25-0)

<span id="page-148-2"></span>**[SWS\_ComM\_00861]**

<span id="page-148-1"></span>**8.6.2 Optional interfaces**

Nm\_RequestSynchronizedPnc

Shutdown

c

of the module.

**M** d

<span id="page-149-0"></span>**8.6.3 Configurable interfaces**

<span id="page-149-1"></span>**8.7 Service Interfaces**

<span id="page-149-2"></span>**8.7.1 Sender-Receiver-Interfaces**

**ChannelRequest\_{channel\_name}** d

*IsService* true

<span id="page-149-4"></span>**8.7.2 Client-Server-Interfaces**

<span id="page-149-5"></span>**8.7.2.1 ComM\_ChannelLimitation**

*Name* ComM\_ChannelLimitation

*IsService* true

*Data Elements*

c

**tion** d

<span id="page-149-3"></span>**8.7.1.1 ComM\_CurrentChannelRequest**

*Name* ComM\_CurrentChannelRequest\_{channel\_name}

fullComRequestors

== true

<span id="page-149-11"></span>**[SWS\_ComM\_00904] Definition of SenderReceiverInterface ComM\_Current**

*Comment* Array of ComMUserIdentifier, that currently hold FULL\_COM requests for this channel. The

*Variation* {ecuc(ComM/ComMConfigSet/ComMChannel/ComMFullCommRequestNotificationEnabled)}

*Type* [ComM\\_UserHandleArrayType\\_{channel\\_name}](#page-159-4)

<span id="page-149-10"></span>**[SWS\_ComM\_00743] Definition of ClientServerInterface ComM\_ChannelLimita-**

<span id="page-149-8"></span>Communication Manager Module to inhibit communication mode for a given channel.

*Comment* A SW-C playing the role of a "Mode Manager" can use this interface to configure the

<span id="page-149-7"></span><span id="page-149-6"></span>1 E\_NOT\_OK Operation failed

150 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true *Possible Errors* 0 E\_OK Operation successful

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/Com MChannel.SHORT-NAME)}

<span id="page-149-9"></span>size of the attribute fullComRequestors.handleArray is NUM\_COMM\_USER\_PER\_CHANNEL

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

None.

*Operation* GetInhibitionStatus

*Variation* –

*Possible Errors* [E\\_OK](#page-149-6)

*Variation* –

*Possible Errors* [E\\_OK](#page-149-6)

<span id="page-150-0"></span>**8.7.2.2 ComM\_ChannelWakeup**

*Name* ComM\_ChannelWakeup

*IsService* true

*Parameters*

*Parameters*

c

d

*Mapped to API* [ComM\\_GetInhibitionStatus](#page-114-3)

*Comment* returns the inhibition status of a channel

Status

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-149-7)

*Mapped to API* [ComM\\_LimitChannelToNoComMode](#page-128-3)

Status

*Type* boolean *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-149-7)

*Operation* LimitChannelToNoComMode

*Type* [ComM\\_InhibitionStatusType](#page-158-7)

*Comment* Changes the inhibition status for the channel for changing from COMM\_NO\_ COMMUNICATION to a higher Communication Mode.

(See also ComM\_LimitECUToNoComMode, same functionality but for all channels)

*Comment* FALSE: Limit channel to COMM\_NO\_COMMUNICATION disabled

<span id="page-150-4"></span>**[SWS\_ComM\_00742] Definition of ClientServerInterface ComM\_ChannelWakeup**

<span id="page-150-3"></span>Communication Manager Module to take precautions against awakening other ECU's by

*Comment* A SW-C playing the role of a "Mode Manager" can use this interface to configure the

<span id="page-150-2"></span><span id="page-150-1"></span>1 E\_NOT\_OK Operation failed

151 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

starting the communication.

*Variation* {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true *Possible Errors* 0 E\_OK Operation successful

TRUE: Limit channel to COMM\_NO\_COMMUNICATION enabled

*Operation* GetInhibitionStatus

*Variation* –

*Possible Errors* [E\\_OK](#page-150-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-150-1)

*IsService* true

*Operation* PreventWakeUp

*Mapped to API* [ComM\\_PreventWakeUp](#page-127-3)

<span id="page-151-0"></span>**8.7.2.3 ComM\_ECUModeLimitation**

*Name* ComM\_ECUModeLimitation

*Operation* LimitECUToNoComMode

*Mapped to API* [ComM\\_LimitECUToNoComMode](#page-129-3)

*Parameters*

*Parameters*

c

**tation** d

*Mapped to API* [ComM\\_GetInhibitionStatus](#page-114-3)

*Comment* returns the inhibition status of a channel

Status

*Direction* OUT *Comment* –

*Type* boolean *Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-150-2)

*Variation* –

[E\\_NOT\\_OK](#page-150-2)

Status

*Type* [ComM\\_InhibitionStatusType](#page-158-7)

*Comment* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding channel.

<span id="page-151-4"></span>**[SWS\_ComM\_00741] Definition of ClientServerInterface ComM\_ECUModeLimi-**

*Comment* A SW-C which plays the role of a "Mode Manager" can use this interface to change the

<span id="page-151-2"></span><span id="page-151-1"></span>1 E\_NOT\_OK Operation failed

*Comment* Changes the inhibition status for the ECU (=all channels) for changing from COMM\_NO\_ COMMUNICATION to a higher Communication Mode.

5

152 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

(See also ComM\_LimitChannelToNoComMode, same functionality but for a specific channels)

<span id="page-151-3"></span>behavior of the entire ECU.

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true *Possible Errors* 0 E\_OK Operation successful

4

*Comment* FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

*Variation* –

*Possible Errors* [E\\_OK](#page-151-1)

*Possible Errors* [E\\_OK](#page-151-1)

*Possible Errors* [E\\_OK](#page-151-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-151-1)

<span id="page-152-0"></span>**8.7.2.4 ComM\_UserRequest**

*Parameters*

c

*Operation* ResetInhibitCounter

*Mapped to API* [ComM\\_ResetInhibitCounter](#page-130-6)

*Operation* SetECUGroupClassification

*Operation* ReadInhibitCounter

*Mapped to API* [ComM\\_ReadInhibitCounter](#page-130-5)

*Parameters*

*Parameters*

Status

*Type* boolean *Direction* IN

*Comment* returns the value of the 'inhibited full communication request counter'

*Variation* {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

*Variation* {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

*Type* [ComM\\_InhibitionStatusType](#page-158-7)

<span id="page-152-1"></span>**[SWS\_ComM\_01000] Definition of ClientServerInterface ComM\_UserRequest** d

153 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Variation* –

[E\\_NOT\\_OK](#page-151-2)

CounterValue

*Type* uint16 *Direction* OUT *Comment* –

*Comment* reset the "inhibited full communication request counter"

*Variation* –

[E\\_NOT\\_OK](#page-151-2)

[E\\_NOT\\_OK](#page-151-2)

*Comment* changes the ECU group classification status

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-151-2)

*Mapped to API* [ComM\\_SetECUGroupClassification](#page-131-2)

Status

<span id="page-153-1"></span>ComMMode cannot be granted because of Com

Operation is not possible since multiple PNCs are

Operation is not possible since no PNC is assigned

<span id="page-153-2"></span>assigned to the affected ComMUser

<span id="page-153-3"></span>to the affected ComMUser

*Name* ComM\_UserRequest

*Operation* GetCurrentComMode

Mode) *Mapped to API* [ComM\\_GetCurrentComMode](#page-118-4)

ComMode

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-153-1)

*Operation* GetCurrentPNCComMode

*Mapped to API* [ComM\\_GetCurrentPNCComMode](#page-119-5)

ComMode

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-153-1)

*IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-153-0)

*Variation* –

*Possible Errors* [E\\_OK](#page-153-0)

*Parameters*

*Parameters*

*Possible Errors*

*Comment* A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU

<span id="page-153-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Comment* Returns the current Communication Manager Module mode for the SW-C-Return the current

*Comment* Return the current Communication Manager Modul PNC mode to the SW-C. Please note: the

154 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

no PNC than the operation shall return COMM\_E\_NO\_PNC\_ASSIGNED.

2 COMM\_E\_MODE\_ LIMITATION

3 COMM\_E\_MULTIPLE\_ PNC\_ASSIGNED

4 COMM\_E\_NO\_PNC\_ ASSIGNED

*Type* [ComM\\_ModeType](#page-158-6)

*Type* [ComM\\_ModeType](#page-158-6)

[COMM\\_E\\_MULTIPLE\\_PNC\\_ASSIGNED](#page-153-2) [COMM\\_E\\_NO\\_PNC\\_ASSIGNED](#page-153-3)

<span id="page-153-5"></span>towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface, the SW-C could either set the desired state of all communication channels (if the user is mapped to one or more channels) or of all PNCs (if the user is mapped to one or more PNCs) that are relevant for that component to "No Communication" or "Full Communication".

<span id="page-153-4"></span>MMode inhibition

Communication Manager Modul channel mode to the SW-C. Please note: the channel mode is returned. Even though the affected user is assigned to a PNC. (see ComM\_GetCurrentCom

PNC mode is returned as ComM\_ModeType (COMM\_NO\_COMMUNICATION == COMM\_ PNC\_NO\_COMMUNICATIO, COMM\_FULL\_COMMUNICATION == COMM\_PNC\_FULL\_ COMMUNICATION). If the affected ComM user is mapped to multiple PNCs than the operation shall return COMM\_E\_MULTIPLE\_PNC\_ASSIGNED. If the affected ComM user is mapped to

*Operation* GetMaxComMode

*Variation* –

*Possible Errors* [E\\_OK](#page-153-0)

*Variation* –

*Possible Errors* [E\\_OK](#page-153-0)

*Variation* –

*Possible Errors* [E\\_OK](#page-153-0)

*Operation* RequestComMode

*Parameters*

*Parameters*

*Parameters*

c

**Mapping**

d

*Mapped to API* [ComM\\_GetMaxComMode](#page-116-3)

*Operation* GetRequestedComMode

*Mapped to API* [ComM\\_RequestComMode](#page-115-3)

ComMode

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-153-1)

ComMode

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-153-1)

*Mapped to API* [ComM\\_GetRequestedComMode](#page-117-2)

ComMode

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-153-1)

<span id="page-154-0"></span>**8.7.2.5 ComM\_PncToChannelMapping**

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

*Comment* Returns the current Communication Manager Module mode for the SW-C

*Comment* Returns that last Communication Manager Module Mode requested by the SW-C

*Comment* The SW-C requests that all communication channels it needs are in the provided

<span id="page-154-1"></span>**[SWS\_ComM\_91102] Definition of ClientServerInterface ComM\_PncToChannel**

155 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Communication Manager Module mode

*Type* [ComM\\_ModeType](#page-158-6)

[COMM\\_E\\_MODE\\_LIMITATION](#page-153-4)

*Type* [ComM\\_ModeType](#page-158-6)

*Type* [ComM\\_ModeType](#page-158-6)

<span id="page-155-3"></span><span id="page-155-1"></span>Operation not possible as PNC Learning Phase is

*Name* ComM\_PncToChannelMapping

*Operation* GetPncToChannelMapping

*Mapped to API* [ComM\\_GetPncToChannelMapping](#page-120-4)

*Comment* Returns the current PNC-to-channel-mapping **Tags:** atp.Status=draft

MappingTable

*Type* uint8\* *Direction* OUT

*Variation* – ChannelCnt

*Variation* – PNCBitVectorLength *Type* uint8 *Direction* OUT

*Variation* –

**Tags:** atp.Status=draft

[COMM\\_E\\_LEARNING\\_ACTIVE](#page-155-2)

[COMM\\_E\\_LEARNING\\_ACTIVE](#page-155-2)

*Comment* Resets the current PNC-to-channel mapping to its static configured default

5

156 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[E\\_NOT\\_OK](#page-155-1)

*Operation* ResetPncToChannelMapping

*Operation* UpdatePncToChannelMapping

*Mapped to API* [ComM\\_ResetPncToChannelMapping](#page-123-4)

[E\\_NOT\\_OK](#page-155-1)

*Comment* Updates the current PNC-to-channel-mapping **Tags:** atp.Status=draft

*Mapped to API* [ComM\\_UpdatePncToChannelMapping](#page-122-5)

*Type* uint8 *Direction* OUT

*IsService* true

*Variation* –

*Possible Errors* [E\\_OK](#page-155-0)

*Variation* – *Possible Errors* [E\\_OK](#page-155-0)

*Variation* –

*Possible Errors*

*Parameters*

*Comment* Client-server interface to get, update or clear the PNC-to-channel-mapping

<span id="page-155-2"></span>5 COMM\_E\_LEARNING\_ ACTIVE

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

<span id="page-155-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

active

*Comment* Pointer to an array of uint8 which stores for each channel a PNC bit vector representing the mapping of PNCs to the channel

*Comment* Length in bytes of the PNC bit vector where each bit represents one PNC

*Comment* Number of physical channels passed in the MappingTable

4

*Comment* Number of physical channels passed in the MappingTable

<span id="page-156-5"></span>**[SWS\_ComM\_91108] Definition of ClientServerInterface ComM\_DynamicPncTo**

*Comment* A SW-C can use this interface in order to update during runtime the PNC membership and

<span id="page-156-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

157 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

*Comment* Pointer to an array of uint8 which stores for each channel a PNC bit vector representing the mapping of PNCs to the channel

*Comment* Length in bytes of the PNC bit vector where each bit represents one PNC

trigger a learning request by sending NM messages with Partial Network Learning and Repeat

active

<span id="page-156-4"></span><span id="page-156-2"></span>Operation not possible as PNC Learning Phase is

MappingTable

*Parameters*

*Direction* IN

*Variation* – channelCnt

*Variation* – PNCBitVectorLength *Type* uint8 *Direction* IN

*Variation* –

[COMM\\_E\\_LEARNING\\_ACTIVE](#page-155-2)

[E\\_NOT\\_OK](#page-155-1)

<span id="page-156-0"></span>**8.7.2.6 ComM\_DynamicPncToChannelMapping**

*Name* ComM\_DynamicPncToChannelMapping

*Operation* ComM\_PnLearningRequest *Comment* Triggers a learning request *Mapped to API* [ComM\\_PnLearningRequest](#page-124-5)

[E\\_NOT\\_OK](#page-156-2)

Message Request bits set.

<span id="page-156-3"></span>5 COMM\_E\_LEARNING\_ ACTIVE

[COMM\\_E\\_LEARNING\\_ACTIVE](#page-156-3)

*Possible Errors* [E\\_OK](#page-155-0)

**ChannelMapping** d

*IsService* true

*Variation* – *Possible Errors* [E\\_OK](#page-156-1)

*Possible Errors*

c

*Type* uint8 *Direction* IN

*Type* const uint8\*

*Operation* ComM\_UpdatePncMembership

*Mapped to API* [ComM\\_UpdatePncMembership](#page-126-6)

Control

*Type* boolean *Direction* IN *Comment* – *Variation* – PncMembership

*Type* const uint8\*

[COMM\\_E\\_LEARNING\\_ACTIVE](#page-156-3)

*ModeGroup* currentMode [ComMMode](#page-163-7)

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-156-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-156-1)

<span id="page-157-0"></span>**8.7.3 Mode-Switch-Interfaces**

<span id="page-157-1"></span>**8.7.3.1 ComM\_CurrentMode**

*IsService* true *Variation* –

<span id="page-157-2"></span>*Name* ComM\_CurrentMode

*Parameters*

c

c

*Comment* Used by SWCs to update the PNC membership which is transmitted during PNC Learning

Membership of the node.

<span id="page-157-3"></span>**[SWS\_ComM\_01001] Definition of ModeSwitchInterface ComM\_CurrentMode** d

*Comment* A SW-C that wants to get informed about its current Communication Manager Module Mode requires the ModeSwitchInterface ComM\_CurrentMode.

158 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Comment* Array of uint8 with <PNC Vector Length> Elements that holds the current PNC

active

<span id="page-158-6"></span><span id="page-158-4"></span>0 ComM state machine is in "No

<span id="page-158-5"></span>1 ComM state machine is in "Silent

<span id="page-158-3"></span>2 ComM state machine is in "Full

capability.

capability.

Communication" mode.

Communication" mode. Configured channel shall have only reception capability, no transmission capability.

Communication" mode. Configured channel shall have both transmission and reception

Configured channel shall have no transmission or reception

COMMUNICATION mode

<span id="page-158-0"></span>**8.7.4 Implementation Data Types**

**StatusType** d

*Elements*

c

*Kind* Bitfield *Derived from* uint8

*Variation* –

<span id="page-158-1"></span>**8.7.4.1 ComM\_InhibitionStatusType**

*Name* ComM\_InhibitionStatusType

active

*Available via* Rte\_ComM\_Type.h

<span id="page-158-2"></span>**8.7.4.2 ComM\_ModeType**

*Name* ComM\_ModeType

COMM\_NO\_ COMMUNICATION

COMM\_SILENT\_ COMMUNICATION

COMM\_FULL\_ COMMUNICATION

*Kind* Type *Derived from* uint8

*Range*

*Description* Defines whether a mode inhibition is active or not. Inhibition status of ComM.

<span id="page-158-8"></span>**[SWS\_ComM\_00669] Definition of ImplementationDataType ComM\_Inhibition**

<span id="page-158-7"></span>*Kind Name Mask Description*

<span id="page-158-9"></span>**[SWS\_ComM\_00672] Definition of ImplementationDataType ComM\_ModeType** d

5

159 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

bit WakeupInhibitionActive 0x01 Bit 0 (LSB): Wake Up inhibition

e.g. status=00000011 -> Wake up inhibition and limitation to COMM\_NO\_COMMUNICATION mode

bit LimitedToNoCom 0x02 Bit 1: Limit to COMM\_NO\_

Communication" mode. Configured channel shall have both transmission and reception towards the lower layer (e.g. Ethernet hardware compliant to OA TC10). This is only for internal use within the ComM channel

statemachine.

<span id="page-159-2"></span>3 ComM state machine is in "Full

4

<span id="page-159-5"></span>**[SWS\_ComM\_00670] Definition of ImplementationDataType ComM\_UserHandle**

*Description* Handle to identify a user. For each user, a unique value must be defined at system generation

<span id="page-159-6"></span>**[SWS\_ComM\_00906] Definition of ImplementationDataType ComM\_UserHandle**

*Type* [ComM\\_UserHandleSubArrayType\\_{channel\\_name}](#page-160-3) 5

160 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-159-3"></span>time. Maximum number of users is 65535. Legal user IDs are in the range 0 .. 65534; user ID 65535 is reserved and shall have the symbolic representation COMM\_NOT\_USED\_USER\_ID.

*Description* Current mode of the Communication Manager (main state of the state machine).

COMM\_FULL\_

*Variation* –

c

**Type** d

c

*Available via* Rte\_ComM\_Type.h

<span id="page-159-0"></span>**8.7.4.3 ComM\_UserHandleType**

*Name* ComM\_UserHandleType

*Available via* Rte\_ComM\_Type.h

**ArrayType\_{channel\_name}** d

*Kind* Structure

*Elements*

<span id="page-159-1"></span>**8.7.4.4 ComM\_UserHandleArrayType**

*Name* ComM\_UserHandleArrayType\_{channel\_name}

<span id="page-159-4"></span>numberOfRequesters

handleArray

*Type* uint8 *Comment* –

*Kind* Type *Derived from* uint16

*Variation* –

COMMUNICATION\_WITH\_ WAKEUP\_REQUEST

4

<span id="page-160-4"></span>**[SWS\_ComM\_01005] Definition of ImplementationDataType ComM\_UserHandle**

<span id="page-160-5"></span>**[SWS\_ComM\_01006] Definition of Port CL\_{channel\_name} provided by module**

*Argument Value(s) Value* {ecuc(ComM/ComMConfigSet/ComMChannel/ComMChannelId.value)} 5

161 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* numberOfRequesters contains the number of valid user handle entries in the "handleArray"

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

*Kind* Array *Element type* [ComM\\_UserHandleType](#page-159-3)

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

of the number of users requesting a channel.

*Kind* ProvidedPort *Interface* [ComM\\_ChannelLimitation](#page-149-8)

*Size* COUNT{ecuc(ComM/ComMConfigSet/ComMChannel/ComMUserPerChannel)} Elements *Description* This element contains the user handles of the users which keep the channel requested (if any),

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/Com MChannel.SHORT-NAME)}

member. If no user keeps the channel requested, this is zero {LOWER-LIMIT=0, UPPER-LIMIT=

<span id="page-160-3"></span>starting in its first entries. The size of the array MAX\_CHANNEL\_REQUESTERS is the maximum

*Comment* –

MAX\_CHANNEL\_REQUESTER }

*Available via* Rte\_ComM\_Type.h

**SubArrayType\_{channel\_name}** d

*Available via* Rte\_ComM\_Type.h

*Name* CL\_{channel\_name}

*Port Defined Type* NetworkHandleType

<span id="page-160-0"></span>**8.7.4.5 ComM\_UserHandleSubArrayType**

*Name* ComM\_UserHandleSubArrayType\_{channel\_name}

c

c

<span id="page-160-1"></span>**8.7.5 Ports**

**ComM** d

<span id="page-160-2"></span>**8.7.5.1 ComM\_CL**

*Description* –

4

<span id="page-161-2"></span>**[SWS\_ComM\_01007] Definition of Port CR\_{channel\_name} provided by module**

*Kind* ProvidedPort *Interface* [ComM\\_CurrentChannelRequest\\_{channel\\_name}](#page-149-9)

*Variation* {ecuc(ComM/ComMConfigSet/ComMChannel/ComMFullCommRequestNotificationEnabled)} ==

<span id="page-161-3"></span>**[SWS\_ComM\_01008] Definition of Port CW\_{channel\_name} provided by module**

*Argument Value(s) Value* {ecuc(ComM/ComMConfigSet/ComMChannel/ComMChannelId.value)}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

162 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Kind* ProvidedPort *Interface* [ComM\\_ChannelWakeup](#page-150-3)

*Variation* {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

c

<span id="page-161-0"></span>**8.7.5.2 ComM\_CR**

*Description* –

<span id="page-161-1"></span>**8.7.5.3 ComM\_CW**

*Description* –

*Name* CR\_{channel\_name}

*Name* CW\_{channel\_name}

*Port Defined Type* NetworkHandleType

true

**ComM** d

c

**ComM** d

c

<span id="page-162-3"></span>**[SWS\_ComM\_01009] Definition of Port modeLimitation provided by module Com**

<span id="page-162-4"></span>**[SWS\_ComM\_01010] Definition of Port UM\_{user\_name} provided by module**

<span id="page-162-5"></span>**[SWS\_ComM\_01011] Definition of Port UR\_{user\_name} provided by module**

*Argument Value(s) Value* ecuc(ComM/ComMConfigSet/ComMUser/ComMUserIdentifier.value)}

163 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Kind* ProvidedPort *Interface* [ComM\\_ECUModeLimitation](#page-151-3)

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

*Kind* ProvidedPort *Interface* [ComM\\_CurrentMode](#page-157-2)

*Kind* ProvidedPort *Interface* [ComM\\_UserRequest](#page-153-5)

*Variation* user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

*Port Defined Type* [ComM\\_UserHandleType](#page-159-3)

*Variation* user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

<span id="page-162-0"></span>**8.7.5.4 ComM\_modeLimitation**

*Name* modeLimitation

*Name* UM\_{user\_name}

*Name* UR\_{user\_name}

*Description* –

<span id="page-162-1"></span>**8.7.5.5 ComM\_UM**

*Description* –

<span id="page-162-2"></span>**8.7.5.6 ComM\_UR**

*Description* –

**M** d

c

**ComM** d

**ComM** d

c

c

<span id="page-163-0"></span>**8.7.5.7 ComM\_PncToChannelMapping**

*Upstream requirements:* [SRS\\_ModeMgm\\_09259](#page-25-11)

<span id="page-163-1"></span>**8.7.5.8 ComM\_DynamicPncToChannelMapping**

*Name* ComM\_DynamicPncToChannelMapping

*Name* PncToChannelMapping

**provided by module ComM** d

<span id="page-163-2"></span>**8.7.6 ModeDeclarationGroups**

*Name* ComMMode

*On transition value* –

*Kind* ModeDeclarationGroup *Category* ALPHABETIC\_ORDER

*Initial mode* [COMM\\_NO\\_COMMUNICATION](#page-163-6)

*Description* –

<span id="page-163-3"></span>**8.7.6.1 ComMMode**

*Description* –

**ule ComM**

d

c

c

<span id="page-163-5"></span>**[SWS\_ComM\_91107] Definition of Port PncToChannelMapping provided by mod-**

<span id="page-163-9"></span>**[SWS\_ComM\_91109] Definition of Port ComM\_DynamicPncToChannelMapping**

*Kind* ProvidedPort *Interface* [ComM\\_DynamicPncToChannelMapping](#page-156-4)

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

<span id="page-163-8"></span>**[SWS\_ComM\_01012] Definition of ModeDeclarationGroup ComMMode** d

<span id="page-163-7"></span>COMM\_NO\_COMMUNICATION –

<span id="page-163-6"></span><span id="page-163-4"></span>5

164 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Modes* COMM\_FULL\_COMMUNICATION –

*Kind* ProvidedPort *Interface* [ComM\\_PncToChannelMapping](#page-155-3)

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

4

165 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Description* –

c

COMM\_SILENT\_COMMUNICATION –

«module» Nm

<span id="page-165-0"></span>**9 Sequence diagrams**

«module» ComM

-- 

 -

 - - --

 - - #

 !!-  

<span id="page-165-2"></span>**9.2 Passive Wake-up (CAN)**

and Ethernet just with different API names.

 !" 

 

> \$  \$

alt NM variant [Active startup]

[Passive startup]

<span id="page-165-1"></span>**9.1 Transmission and Reception start (CAN)**

=COMM\_FULL\_COMMUNICATION)

[Figure](#page-165-3) [9.1](#page-165-3) shows the sequence for starting transmission and reception on CAN. The behaviour is equal for LIN, FlexRay and Ethernet just with different API names.

CanSM\_RequestComMode(...)=E\_OK

%-

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle,ComM\_Mode:

 - 

ComM\_BusSM\_ModeIndication(Channel,ComMode:

=COMM\_FULL\_COMMUNICATION)

ComM\_Nm\_NetworkMode(Channel)

ComM\_Nm\_NetworkMode(...)

<span id="page-165-3"></span>**Figure 9.1: Starting transmission and reception on CAN**

[Figure](#page-166-0) [9.2](#page-166-0) shows the behaviour after a wake-up indicated by the ECU State Manager module, or the Nm module for a CAN channel. The behaviour is equal for LIN, FlexRay

166 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Nm\_PassiveStartUp(...)=E\_OK

Std\_ReturnType:=Nm\_PassiveStartUp(NetworkHandle)

Std\_ReturnType:=Nm\_NetworkRequest(NetworkHandle)

Nm\_NetworkRequest(...)=E\_OK

AUTOSAR CP R24-11

«module» CanSM

«module» Nm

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

Wait for CommunicationAllowed =

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_FULL\_COMMUNICATION) CanSM\_RequestComMode(...)=E\_OK

ComM\_Nm\_NetworkStartIndication(NetworkHandleType)

ComM\_Nm\_RestartIndication(NetworkHandleType)

True

Start timer

ComM\_Nm\_NetworkMode(Channel)

ComM\_Nm\_NetworkMode(...)

Nm\_PassiveStartUp(...)=E\_OK

Nm\_PassiveStartUp(Std\_ReturnType, NetworkHandleType)

ComMTMinFullComModeDuration

ComM\_BusSM\_ModeIndication(Channel, ComMode:=COMM\_FULL\_COMMUNICATION)

COMM\_FULL\_COM\_NETWORK\_REQUESTED

alt NM Variant [Full/Passive]

[None/Light]

<span id="page-166-0"></span>**Figure 9.2: Reaction on a wake-up indicated by the ECU State Manager module**

167 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

AUTOSAR CP R24-11

«module» CanSM

<span id="page-167-0"></span>**9.3 Network shutdown (CAN)**

[Figure](#page-168-0) [9.3](#page-168-0) shows the possibilities to shutdown the CAN network. It can be either initiated if the last user releases his [COMM\\_FULL\\_COMMUNICATION](#page-163-4) request or [ComM\\_-](#page-128-3) [LimitChannelToNoComMode](#page-128-3) (see [\[SWS\\_ComM\\_00163\]](#page-128-2)) is called. The behaviour

168 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

is equal for LIN, FlexRay and Ethernet just with different API names.

«module» Rte

 

«module» VehicleModeManager

«module» BswM

> --- 
>  -

«module» Dcm

ComM\_LimitChannelToNoComMode(...)=E\_OK

Std\_ReturnType:=ComM\_LimitChannelToNoComMode(Channel, Status:=TRUE)

ComM\_GetRequestedComMode(...)=E\_OK

 ( 

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_SILENT\_COMMUNICATION)

CanSM\_RequestComMode(...)=E\_OK

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_SILENT\_COMMUNICATION)

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(NetworkHandle, ComM\_Mode:=COMM\_NO\_COMMUNICATION)

CanSM\_RequestComMode(...)=E\_OK

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_NO\_COMMUNICATION)

<span id="page-168-0"></span>**Figure 9.3: Network shutdown (CAN)**

169 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

BswM\_ComM\_CurrentMode() BswM\_ComM\_CurrentMode(Network, COMM\_SILENT\_COMMUNICATION)

Nm

[No user requests COMM\_FULL\_COMMUNICATION and no DCM ActiveDiagnostics]

Std\_ReturnType:=ComM\_RequestComMode(User, ComMode:

Std\_ReturnType:=Nm\_NetworkRelease(NetworkHandle)

COMM\_SILENT\_COMMUNICATION()

Switch to SUBS\_COMM\_READY\_SLEEP state()

«module» EcuM

! (

- +"

- -,- # "

+" \$ -

")-

 \* -&

Dcm\_ComM\_NoComModeEntered()

Dcm\_ComM\_NoComModeEntered(uint8)

BswM\_ComM\_CurrentMode(Network, COMM\_NO\_COMMUNICATION)

BswM\_ComM\_CurrentMode()

) -

( .-

) "

«module» ComM

alt Shutdown initiation

[Forcing to COMM\_NO\_COMMUNICATION state]

Nm\_NetworkRelease(...)=E\_OK

ComM\_Nm\_PrepareBusSleepMode(Channel)

Switch to

ComM\_Nm\_PrepareBusSleepMode(...)

Switch to

ComM\_Nm\_BusSleepMode()

ComM\_Nm\_BusSleepMode(Channel)

COMM\_NO\_COMMUNICATION()

Dcm\_ComM\_SilentComModeEntered(uint8) Dcm\_ComM\_SilentComModeEntered()

=COMM\_NO\_COMMUNICATION)

AUTOSAR CP R24-11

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

 

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

CanSM\_RequestComMode(...)=E\_OK

=COMM\_FULL\_COMMUNICATION)

Nm\_NetworkRequest(NetworkHandle)

Wait for Communication Allowed =

ComM\_Nm\_NetworkMode(Channel)

NM\_NetworkRequest(...)=E\_OK

ComM\_Nm\_NetworkMode(...) ComM\_Nm\_NetworkMode(Channel)

ComMTMinFullComModeDuration

ComM\_BusSM\_ModeIndication(Channel, ComMode:

Start timer

<span id="page-169-1"></span>=COMM\_FULL\_COMMUNICATION)

<span id="page-169-0"></span>**9.4 Communication request**

«module» Dcm

alt Active start up [User request]

[Active diagnostic]

ComM\_ModeType)

ComM\_DCM\_ActiveDiagnostic (NetworkHandleType)

«module» EcuM

[Figure](#page-169-1) [9.4](#page-169-1) shows the possibilities to start [COMM\\_FULL\\_COMMUNICATION](#page-163-4) on CAN. It can be either initiated if a user requests [COMM\\_FULL\\_COMMUNICATION](#page-163-4) request or DCM indicates [ComM\\_DCM\\_ActiveDiagnostic](#page-138-5) (see [\[SWS\\_ComM\\_00873\]](#page-138-4)). The behaviour is equal for LIN, FlexRay and Ethernet just with different API names.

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

170 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» Rte

ComM\_RequestComMode(Std\_ReturnType, ComM\_UserHandleType,

AUTOSAR CP R24-11

«module» CanSM

<span id="page-170-0"></span>**9.5 Synchronized PNC shutdown**

tion

Note: The sequence diagrams shows the expected behaviour, but not the implementa-

171 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» <Bus>Nm

Network Mode Normal Operation

[Figure](#page-171-0) [9.5](#page-171-0) shows the request for a synchronized PNC shutdown if an ECU in the role of a top-level PNC coordinator detects a release of a PNC.

> «module» Nm

opt Create a NM-PDU

 -

 - 

 -- 

 

 -

 - 

 - - 

 

[Transmission of PN shutdown message has been activated]

 -

 -

&' ! )

 -

& -

 -+ -

 " #-

 --

&' ( ! )

 -

-

 -

<span id="page-171-0"></span>**Figure 9.5: Request for a synchronized PNC shutdown in the role of a top-level PNC**

172 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

 - 

#

Nm\_PncBitVectorTxConfirmation(NetworkHandleType, const uint8\*, Std\_ReturnType)

 -

alt Requests for synchronized PNC shutdown pending

Nm\_Mainfunction()

 -

 

<Bus>Nm\_ActivateTxPnShutdownMsg(NetworkHandleType)

,

[Transmission of PN shutdown message has been de-activated and request to transmit a cycle NM-PDU is available]

 -

 -# -

 -

 -# -

 -

 - - - -

> " -+ ///0

opt NM-PDU is configured for immediate transmission

-

 

 .// -

 

! 

! 

 -

 

 " 

<Bus>Nm\_Mainfuntion()

&' \*)\* " 

\$ -

\$ -

 -

<Bus>\_TxConfirmation(PduIdType, Std\_ReturnType)

<Bus>If\_Transmit(PduIdType, const PduInfoType\*)

 

 

% 

% 

 

> 

alt Transmit NM-PDU either as PN shutdown message or as typical cyclic NM message

-

 

 " 

 " 

 

«module» ComM

COMM\_PNC\_REQUESTED

COMM\_PNC\_READY\_SLEEP

**coordinator (TLPC)**

Nm\_RequestSynchronizedPncShutdown (NetworkHandleType, PNCHandleType)

ComM\_MainFunction<Channel>()

PNC statemachine()

Detect PNC release()

AUTOSAR CP R24-11

<Bus>If

«module» <Bus>Nm

Network Mode Normal Operation

[NM message qualified as "PN shutdown message"]

!" -

<Bus>\_RxIndication()

 - - -&

-

opt Qualify NM message

 -

 \$ % 

--

-

Nm\_ForwardSynchronizedPncShutdown(NetworkHandleType)

[Figure](#page-172-0) [9.6](#page-172-0) and [Figure](#page-173-0) [9.7](#page-173-0) shows the request to forward a received synchronized PNC shutdown if an ECU in role of an intermediate PNC coordinator receives a PN shutdown message.

> «module» Nm

[Alll ComM user assigned to this PNC request No Com and ERAn of all active coordinated channel this PNC is assigned are set to 0]

-

( 

Nm\_RequestSynchronizedPncShutdown (NetworkHandleType, PNCHandleType)

> - -

 - -

 -

 -

> -

> > -

 - 

 - -)

 

 -

 -

**Figure 9.6: Request to forward a synchronized PNC shutdown in the role of an interme-**

173 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» ComM

-

 - --

 -

COMM\_PNC\_REQUESTED

assert Pending requests for synchronized PNC shutdown available

 

 

ComM\_Mainfunction<channel>()

ComM\_Nm\_ForwardSynchronizedPncShutdown(NetworkHandleType)

consider Check if synchronized PNC shutdown could be performed

PNC statemachine()

COMM\_PNC\_READY\_SLEEP

 -

\* +-

'- %

<span id="page-172-0"></span>-

**diate PNC coordinator (part 1)**

AUTOSAR CP R24-11

<Bus>If

#  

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

<span id="page-173-0"></span>**Figure 9.7: Request to forward a synchronized PNC shutdown in the role of an interme-**

174 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

«module» Nm

,,, -

alt Requests for synchronized PNC shutdown pending

 #-#

Nm\_Mainfunction()

AUTOSAR CP R24-11

<Bus>If

<span id="page-174-0"></span>**10 Configuration specification**

Communication Manager.

<span id="page-174-4"></span>**[SWS\_ComM\_00419]**

<span id="page-174-5"></span>**[SWS\_ComM\_00322]**

depends on the bus type.

<span id="page-174-3"></span>**[SWS\_ComM\_00464]**

channel.c

<span id="page-174-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-22-15)

*Upstream requirements:* [SRS\\_ModeMgm\\_09133](#page-24-6)

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-174-1) describes fundamentals.

Chapter [10.2](#page-174-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-205-0) specifies published information of the module Communication Manager.

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[6\]](#page-15-5).

The following chapters summarize all configuration parameters. The detailed meanings

dThe ComM module pre-compile time and link time configuration parameters shall be

dThe ComM module configuration shall support configuration of bus type for each

Rationale for [\[SWS\\_ComM\\_00322\]](#page-174-5): Interfaces for controlling the communication stack

175 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

*Upstream requirements:* [SRS\\_BSW\\_00345,](#page-22-13) [SRS\\_BSW\\_00159,](#page-22-16) [SRS\\_BSW\\_00167](#page-22-15)

Rationale for [\[SWS\\_ComM\\_00464\]](#page-174-3): Easy and clear configuration.

dThe ComM module shall strictly separate configuration from implementation.c

<span id="page-174-2"></span>**10.2 Containers and configuration parameters**

checked statically (at the latest during link time) for correctness.c

of the parameters describe Chapter [7](#page-27-0) and Chapter [8.](#page-108-0)

<span id="page-175-0"></span>**10.2.1 ComM**

**Included Containers**

c

**Module Name** ComM

**Post-Build Variant Support** true

**[ECUC\_ComM\_00890] Definition of EcucModuleDef ComM** d

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the ComM (Communications Manager) module.

[ComMConfigSet](#page-186-1) 1 This container contains the configuration parameters and sub

Manager.

176 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[ComMGeneral](#page-176-1) 1 General configuration parameters of the Communication

<span id="page-175-1"></span>containers of the AUTOSAR ComM module.

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComMManageReference: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

ComMWakeupSleepRequestEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

ComMConfigSet: EcucParamConfContainerDef

+container

<span id="page-176-0"></span>**10.2.2 ComMGeneral**

**Configuration Parameters**

**Container Name** ComMGeneral **Parent Container** [ComM](#page-175-1)

d

AUTOSARParameterDefinition: EcucDefinitionCollection

> ComMGeneral: EcucParamConfContainerDef

upperMultiplicity = 1 lowerMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+destination

+reference

+subContainer

+parameter

+subContainer

ComMPncEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-176-1"></span>**Figure 10.1: Configuration ComM**

**[ECUC\_ComM\_00554] Definition of EcucParamConfContainerDef ComMGeneral**

177 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Description** General configuration parameters of the Communication Manager.

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

ComMUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+subContainer

+subContainer

+subContainer

+parameter

+container

**Included Parameters**

**No Included Containers**

**Parameter Name** ComM0PncVectorAvoidance

**Type** EcucBooleanParamDef

<span id="page-177-0"></span>enabled.

**Parent Container** [ComMGeneral](#page-176-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Avoidance** d

c

c

**Parameter Name Multiplicity ECUC ID**

[ComM0PncVectorAvoidance](#page-177-0) 0..1 [\[ECUC\\_ComM\\_00892\]](#page-177-1) [ComMDevErrorDetect](#page-178-1) 1 [\[ECUC\\_ComM\\_00555\]](#page-178-0) [ComMDirectUserMapping](#page-178-2) 0..1 [\[ECUC\\_ComM\\_00840\]](#page-178-3) [ComMDynamicPncToChannelMappingSupport](#page-179-0) 1 [\[ECUC\\_ComM\\_00895\]](#page-179-3) [ComMEcuGroupClassification](#page-179-1) 1 [\[ECUC\\_ComM\\_00563\]](#page-179-2) [ComMModeLimitationEnabled](#page-180-4) 1 [\[ECUC\\_ComM\\_00560\]](#page-180-5) [ComMPncGatewayEnabled](#page-180-0) 0..1 [\[ECUC\\_ComM\\_00887\]](#page-180-1) [ComMPncPrepareSleepTimer](#page-180-2) 0..1 [\[ECUC\\_ComM\\_00841\]](#page-180-3) [ComMPncSupport](#page-181-0) 1 [\[ECUC\\_ComM\\_00839\]](#page-181-1) [ComMResetAfterForcingNoComm](#page-181-2) 1 [\[ECUC\\_ComM\\_00558\]](#page-181-3) [ComMSynchronizedPncShutdownEnabled](#page-182-2) 0..1 [\[ECUC\\_ComM\\_00897\]](#page-182-3) [ComMSynchronousWakeUp](#page-182-0) 1 [\[ECUC\\_ComM\\_00695\]](#page-182-1) [ComMTMinFullComModeDuration](#page-183-0) 1 [\[ECUC\\_ComM\\_00557\]](#page-183-1) [ComMVersionInfoApi](#page-183-2) 1 [\[ECUC\\_ComM\\_00622\]](#page-183-3) [ComMWakeupInhibitionEnabled](#page-184-0) 1 [\[ECUC\\_ComM\\_00559\]](#page-184-1) [ComMGlobalNvMBlockDescriptor](#page-184-2) 0..1 [\[ECUC\\_ComM\\_00783\]](#page-184-3)

<span id="page-177-1"></span>**[ECUC\_ComM\_00892] Definition of EcucBooleanParamDef ComM0PncVector**

**Description** This parameter avoids sending of 0-PNC-Vectors in case ComMPncGatewayEnabled is

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

dependency: ComMPncGatewayEnabled is enabled

178 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-178-0"></span>**[ECUC\_ComM\_00555] Definition of EcucBooleanParamDef ComMDevErrorDe-**

<span id="page-178-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-178-3"></span>**[ECUC\_ComM\_00840] Definition of EcucBooleanParamDef ComMDirectUser**

**Description** If this parameter is set to true the configuration tool shall automatically create a Com

not be used by SWCs (only available for BswM).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

179 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

e.g. ChannelUser\_25

<span id="page-178-2"></span>MUser per ComMPnc and a ComMUser per ComMChannel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The shortName of the generated ComMUsers shall follow the following naming convention: PNCUser\_ComMPncId, e.g. PNCUser\_13 ChannelUser\_ComMChannelId,

Restriction: ComMUser, which are created due to this configuration parameter, shall

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**tect** d

c

**Mapping** d

**Parameter Name** ComMDevErrorDetect **Parent Container** [ComMGeneral](#page-176-1)

**Type** EcucBooleanParamDef

**Parameter Name** ComMDirectUserMapping

**Type** EcucBooleanParamDef

**Parent Container** [ComMGeneral](#page-176-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-179-3"></span>**[ECUC\_ComM\_00895] Definition of EcucBooleanParamDef ComMDynamicPnc**

**Description** Precompile time switch to enable the dynamic PNC-to-channel-mapping handling.

PNC-to-channel-mapping is enabled

**Link time** –

**Post-build time** –

<span id="page-179-0"></span>False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X All Variants

dependency: shall only be TRUE if ComMPncSupport = TRUE

<span id="page-179-2"></span>**[ECUC\_ComM\_00563] Definition of EcucIntegerParamDef ComMEcuGroupClas-**

000: No mode inhibition can be activated 001: Wake up inhibition can be enabled

**Link time** –

**Post-build time** –

180 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X All Variants

dependency: Shall be stored non volatile (value must be kept during a reset) at least if Wake up inhibition is enabled/allowed. Can be changed during runtime with ComM\_Set ECUGroupClassification() thus the default values shall be set only once (first ECU

**ToChannelMappingSupport** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**sification** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ComMGeneral](#page-176-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 3 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-176-1)

**Type** EcucBooleanParamDef

**Parameter Name** ComMEcuGroupClassification

**Description** Defines whether a mode inhibition affects the ECU or not.

<span id="page-179-1"></span>Examples:

initialization).

**Parameter Name** ComMDynamicPncToChannelMappingSupport

<span id="page-180-5"></span>**[ECUC\_ComM\_00560] Definition of EcucBooleanParamDef ComMModeLimita-**

**Description** true if mode limitation functionality shall be enabled. true: Enabled false: Disabled

**Link time** –

**Post-build time** –

<span id="page-180-1"></span>**[ECUC\_ComM\_00887] Definition of EcucBooleanParamDef ComMPncGateway**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-180-3"></span>**[ECUC\_ComM\_00841] Definition of EcucFloatParamDef ComMPncPrepareSleep**

**Description** Time in seconds the PNC state machine shall wait in COMM\_PNC\_PREPARE\_SLEEP.

<span id="page-180-2"></span>5

181 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-180-0"></span>False: Partial Networking Gateway is disabled True: Partial Networking Gateway is

<span id="page-180-4"></span>**Pre-compile time** X All Variants

**tionEnabled** d

**Parameter Name** ComMModeLimitationEnabled

**Type** EcucBooleanParamDef

**Parameter Name** ComMPncGatewayEnabled

**Type** EcucBooleanParamDef

**Description** Enables or disables support of Partial Network Gateway.

enabled

**Parent Container** [ComMGeneral](#page-176-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-176-1)

**Multiplicity** 0..1

**Parameter Name** ComMPncPrepareSleepTimer

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ComMGeneral](#page-176-1)

**Multiplicity** 1

**Value Configuration Class**

c

c

**Timer** d

**Enabled** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: #CanNm: (NmPnResetTime + ComMPncPrepareSleepTimer) < CanNm TimeoutTime # FrNm: (NmPnResetTime + ComMPncPrepareSleepTimer) < ( (FrNm ReadySleepCnt +1) \* FrNmRepetitionCycle \* "Duration of one FlexRay Cycle" ) # Udp Nm: (NmPnResetTime + ComMPncPrepareSleepTimer) < UdpNmTimeoutTime

<span id="page-181-0"></span>False: Partial Networking is disabled True: Partial Networking is enabled

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-181-3"></span>**[ECUC\_ComM\_00558] Definition of EcucBooleanParamDef ComMResetAfter**

**Description** ComM shall perform a reset after entering "No Communication" mode because of an active mode limitation to "No Communication" mode.

<span id="page-181-2"></span>5

182 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-181-1"></span>**[ECUC\_ComM\_00839] Definition of EcucBooleanParamDef ComMPncSupport** d

**Type** EcucFloatParamDef

**Range** [0 .. 63] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComMPncSupport **Parent Container** [ComMGeneral](#page-176-1)

**Type** EcucBooleanParamDef

**Parameter Name** ComMResetAfterForcingNoComm

**Multiplicity** 1

**Value Configuration Class**

**ForcingNoComm** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Description** Enables or disables support of partial networking.

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

4

<span id="page-182-3"></span>**[ECUC\_ComM\_00897] Definition of EcucBooleanParamDef ComMSynchronized**

<span id="page-182-2"></span>FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled

or intermediate PNC within the PNC network

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-182-1"></span>**[ECUC\_ComM\_00695] Definition of EcucBooleanParamDef ComMSynchronous**

<span id="page-182-0"></span>5

183 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Description** Wake up of one channel shall lead to a wake up of all channels if true. true: Enabled false: Disabled

to TRUE.

**Parameter Name** ComMSynchronousWakeUp

**Type** EcucBooleanParamDef

**Parent Container** [ComMGeneral](#page-176-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

NOTE: This is only possible for ECU that has the role of an top-level PNC coordinator

dependency: Parameter can only be set to TRUE if ComMPncGatewayEnabled is set

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**WakeUp** d

**Parameter Name** ComMSynchronizedPncShutdownEnabled

**Description** Enables or disables support of synchronized PNC shutdown.

**Value Configuration Class**

**PncShutdownEnabled** d

c

4

<span id="page-183-1"></span>**[ECUC\_ComM\_00557] Definition of EcucFloatParamDef ComMTMinFullCom**

**Description** Minimum time duration in seconds, spent in the COMM\_FULL\_COMMUNICATION

**Link time** –

**Post-build time** –

<span id="page-183-3"></span>**[ECUC\_ComM\_00622] Definition of EcucBooleanParamDef ComMVersionInfoApi**

**Description** Switches the possibility to read the version information with the service ComM\_Get VersionInfo(). true: Enabled false: Disabled

**Link time** –

**Post-build time** –

184 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-183-2"></span>**Pre-compile time** X All Variants

<span id="page-183-0"></span>sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

**ModeDuration** d

c

c

d

c

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-176-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 65]

**Multiplicity** 1

**Default value** 5 **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** ComMVersionInfoApi **Parent Container** [ComMGeneral](#page-176-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Parameter Name** ComMTMinFullComModeDuration

**Pre-compile time** X All Variants

<span id="page-184-1"></span>**[ECUC\_ComM\_00559] Definition of EcucBooleanParamDef ComMWakeupInhibi-**

**Pre-compile time** X All Variants

**tionEnabled** d

**Parameter Name** ComMWakeupInhibitionEnabled

**Parameter Name** ComMGlobalNvMBlockDescriptor

**Type** Symbolic name reference to NvMBlockDescriptor

**Description** true if wake up inhibition functionality enabled.

<span id="page-184-0"></span>true: Enabled false: Disabled

**Link time** –

<span id="page-184-2"></span>**Post-build time** –

<span id="page-184-3"></span>**[ECUC\_ComM\_00783] Definition of EcucReferenceDef ComMGlobalNvMBlock**

**Description** Reference to NVRAM block containing the none volatile data. If this parameter is not configured it means that no NVRam is used at all.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dependency: Derived from NvM configuration

185 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [ComMGeneral](#page-176-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Descriptor** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMGeneral](#page-176-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

max = 65 min = 0.001 defaultValue = 5

+parameter

+parameter

+parameter

max = 255 min = 0 defaultValue = 3

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComM0PncVectorAvoidance: EcucBooleanParamDef

defaultValue = false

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

**[ECUC\_ComM\_00879] Definition of EcucParamConfContainerDef ComMConfig**

186 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

defaultValue = false

+parameter

+parameter

defaultValue = false

defaultValue = false

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

defaultValue = false

defaultValue = false lowerMultiplicity = 0

defaultValue = false lowerMultiplicity = 1

+parameter

<span id="page-185-0"></span>**10.2.3 ComMConfigSet**

**Set** d

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = true

ComMGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

AUTOSAR CP R24-11

ComMTMinFullComModeDuration: EcucFloatParamDef

ComMEcuGroupClassification: EcucIntegerParamDef

ComMResetAfterForcingNoComm: EcucBooleanParamDef

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 ComMDirectUserMapping:

+destination

+parameter

upperMultiplicity = 1 ComMSynchronizedPncShutdownEnabled:

+parameter

+parameter

+parameter

ComMPncPrepareSleepTimer: EcucFloatParamDef

EcucBooleanParamDef

EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

channel(s). The channel parameters shall be harmonized within

refer to a user in the system which is designated to request

**Container Name** ComMConfigSet

**Parameter Name** ComMPncEnabled **Parent Container** [ComMConfigSet](#page-186-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-186-1"></span>AUTOSAR ComM module.

[ComMPncEnabled](#page-186-2) 0..1 [\[ECUC\\_ComM\\_00878\]](#page-186-0)

[ComMChannel](#page-189-0) 1..256 This container contains the configuration (parameters) of the bus

[ComMPnc](#page-201-2) 0..504 This container contains the configuration of the partial network

[ComMUser](#page-187-1) 0..65535 This container contains a list of identifiers that are needed to

<span id="page-186-0"></span>**[ECUC\_ComM\_00878] Definition of EcucBooleanParamDef ComMPncEnabled** d

**Description** Defines whether in this configuration set the partial networking is enabled. true: Enabled false: Disabled

**Link time** –

**Link time** –

187 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

dependency: ComMPncSupport

cluster (PNC).

<span id="page-186-2"></span>Communication modes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

the whole communication stack.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [ComM](#page-175-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**[ECUC\_ComM\_00653] Definition of EcucParamConfContainerDef ComMUser** d

**Description** This container contains a list of identifiers that are needed to refer to a user in the

<span id="page-187-3"></span>**[ECUC\_ComM\_00654] Definition of EcucIntegerParamDef ComMUserIdentifier** d

**Description** An identifier that is needed to refer to a user in the system which is designated to

ImplementationType: ComM\_UserHandleType

**Pre-compile time** X All Variants

dependency: EcuMUser: The concept of users is very similar to the concept of requestors in the ECU State Manager specification. These two parameters shall be

<span id="page-187-2"></span>request Communication Modes.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

withAuto = true

harmonized during the configuration process.

188 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Parameter Name Multiplicity ECUC ID**

[ComMUserIdentifier](#page-187-2) 1 [\[ECUC\\_ComM\\_00654\]](#page-187-3) [ComMUserEcucPartitionRef](#page-188-1) 0..1 [\[ECUC\\_ComM\\_00786\]](#page-188-2)

<span id="page-187-1"></span>system which is designated to request Communication modes.

<span id="page-187-0"></span>**10.2.4 ComMUser**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** ComMUser **Parent Container** [ComMConfigSet](#page-186-1)

**Parameter Name** ComMUserIdentifier **Parent Container** [ComMUser](#page-187-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: local

<span id="page-188-2"></span>**[ECUC\_ComM\_00786] Definition of EcucReferenceDef ComMUserEcucPartition**

**Description** Denotes in which "EcucPartition" the requester is executed. When the partition is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

min = 0 max = 65534 withAuto = true symbolicNameValue = true

+reference

+reference

+parameter

+destination

ComMUserIdentifier: EcucIntegerParamDef

ComMUserEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: Configuration ComMUser**

**[ECUC\_ComM\_00565] Definition of EcucParamConfContainerDef ComMChannel**

189 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComMUserChannel: EcucReferenceDef

stay-awake situation of the bus due to a stopped partition.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-188-1"></span>stopped, the communication request shall be cancelled in the ComM to avoid a

**Parameter Name** ComMUserEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [ComMUser](#page-187-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

ComMUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

> ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

<span id="page-188-0"></span>**10.2.5 ComMChannel**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Ref** d

c

d

AUTOSAR CP R24-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Container Name** ComMChannel **Parent Container** [ComMConfigSet](#page-186-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

**Range**

**Description** This container contains the configuration (parameters) of the bus channel(s). The

[ComMNetworkManagement](#page-197-3) 1 This container contains the configuration parameters of the

[ComMUserPerChannel](#page-199-1) 0..255 This container contains a list of identifiers that are needed to

<span id="page-189-2"></span>**[ECUC\_ComM\_00567] Definition of EcucEnumerationParamDef ComMBusType**

<span id="page-189-3"></span>COMM\_BUS\_TYPE\_CAN – COMM\_BUS\_TYPE\_CDD – COMM\_BUS\_TYPE\_ETH – COMM\_BUS\_TYPE\_FR – COMM\_BUS\_TYPE\_INTERNAL –

COMM\_BUS\_TYPE\_LIN –

<span id="page-189-4"></span><span id="page-189-1"></span>5

190 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

networkmanagement.

refer to a user in the system which is linked to a channel.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** ComMBusType **Parent Container** [ComMChannel](#page-189-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Description** Identifies the bus type of the channel.

**Type** EcucEnumerationParamDef

[ComMBusType](#page-189-3) 1 [\[ECUC\\_ComM\\_00567\]](#page-189-2) [ComMCDDBusPrefix](#page-190-0) 0..1 [\[ECUC\\_ComM\\_00888\]](#page-190-1) [ComMChannelId](#page-190-2) 1 [\[ECUC\\_ComM\\_00635\]](#page-190-3) [ComMDynamicPncToChannelMappingEnabled](#page-191-0) 0..1 [\[ECUC\\_ComM\\_00896\]](#page-191-2) [ComMFullCommRequestNotificationEnabled](#page-191-3) 1 [\[ECUC\\_ComM\\_00787\]](#page-191-1) [ComMMainFunctionPeriod](#page-192-2) 1 [\[ECUC\\_ComM\\_00556\]](#page-192-3) [ComMNoCom](#page-192-0) 1 [\[ECUC\\_ComM\\_00571\]](#page-192-1) [ComMNoWakeup](#page-193-2) 1 [\[ECUC\\_ComM\\_00569\]](#page-193-3) [ComMNoWakeUpInhibitionNvmStorage](#page-193-4) 1 [\[ECUC\\_ComM\\_00789\]](#page-193-5) [ComMPncGatewayType](#page-193-0) 0..1 [\[ECUC\\_ComM\\_00842\]](#page-193-1) [ComMWakeupSleepRequestEnabled](#page-194-0) 0..1 [\[ECUC\\_ComM\\_00898\]](#page-194-3) [ComMChannelPartitionRef](#page-195-3) 0..1 [\[ECUC\\_ComM\\_00894\]](#page-195-4) [ComMManageReference](#page-195-0) 0..\* [\[ECUC\\_ComM\\_00893\]](#page-195-2)

<span id="page-189-0"></span>channel parameters shall be harmonized within the whole communication stack.

4

<span id="page-190-1"></span>**[ECUC\_ComM\_00888] Definition of EcucStringParamDef ComMCDDBusPrefix** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-190-2"></span>dependency: Only applicable if ComMBusType equals COMM\_BUS\_TYPE\_CDD.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-190-3"></span>**[ECUC\_ComM\_00635] Definition of EcucIntegerParamDef ComMChannelId** d

**Description** Channel identification number of the corresponding channel.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

191 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Link time** –

<span id="page-190-0"></span>**Post-build time** –

**Value Configuration Class**

c

c

**Scope / Dependency** scope: ECU

**Parameter Name** ComMCDDBusPrefix **Parent Container** [ComMChannel](#page-189-0)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** ComMChannelId **Parent Container** [ComMChannel](#page-189-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Prefix to be used for API calls to CDD.

**Pre-compile time** X All Variants

4

<span id="page-191-2"></span>**[ECUC\_ComM\_00896] Definition of EcucBooleanParamDef ComMDynamicPnc**

**Description** Channel-specific parameter to enable the dynamic PNC-to-channel-mapping feature.

PNC-to-channel-mapping is enabled

**Post-build time** –

**Post-build time** –

<span id="page-191-1"></span>**[ECUC\_ComM\_00787] Definition of EcucBooleanParamDef ComMFullCommRe-**

**Description** Defines if the optional SenderReceiver Port of Interface ComM\_CurrentChannel

**Link time** –

**Post-build time** –

<span id="page-191-3"></span>5

192 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X All Variants

<span id="page-191-0"></span>False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

TRUE and ComMNmVariant is set to FULL for this ComMChannel.

dependency: Shall only be TRUE if ComMDynamicPncToChannelMappingSupport is

Request will be provided for this channel. True means enabled. False means disabled

bus interfaces. withAuto = true

**Parameter Name** ComMDynamicPncToChannelMappingEnabled

**Parameter Name** ComMFullCommRequestNotificationEnabled

dependency: Shall be harmonized with channel IDs of networkmanagement and the

**Scope / Dependency** scope: ECU

**ToChannelMappingEnabled** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**questNotificationEnabled** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Parent Container** [ComMChannel](#page-189-0)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [ComMChannel](#page-189-0)

**Type** EcucBooleanParamDef

c

c

4

<span id="page-192-3"></span>**[ECUC\_ComM\_00556] Definition of EcucFloatParamDef ComMMainFunctionPe-**

**Description** Specifies the period in seconds that the MainFunction has to be triggered with.

**Link time** –

**Post-build time** –

<span id="page-192-1"></span>**[ECUC\_ComM\_00571] Definition of EcucBooleanParamDef ComMNoCom** d

<span id="page-192-0"></span>or COMM\_FULL\_COMMUNICATION.

**Link time** –

**Post-build time** –

dependency: ComMModeLimitationEnabled

193 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ChannelToNoComMode().

**Description** Not allowed to change state of ComM channel to COMM\_SILENT\_COMMUNICATION

Allowed to switch Communication Modes above.

**Pre-compile time** X All Variants

dependency: Shall be stored none volatile (value must be kept during a reset).

<span id="page-192-2"></span>Comment: ComM scheduling shall be at least as fast as the communication stack and

true: Enabled - Not allowed to switch to Communication Modes above. false: Disabled -

Shall be possible to change parameter during runtime with ComM API's. ECU/All channels: ComM\_LimitECUToNoComMode(). Separate channels: ComM\_Limit

a schedule longer than 100ms makes no sense for communication.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** ComMMainFunctionPeriod

**Parent Container** [ComMChannel](#page-189-0)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.02 **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** ComMNoCom **Parent Container** [ComMChannel](#page-189-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**riod** d

<span id="page-193-3"></span>**[ECUC\_ComM\_00569] Definition of EcucBooleanParamDef ComMNoWakeup** d

**Description** Defines if an ECU is not allowed to wake-up the channel. true: Enabled (not allowed to

**Pre-compile time** X All Variants

This is the default/init value of a runtime variable that can be changed during runtime

dependency: Shall be stored none volatile (value must be kept during a reset).

<span id="page-193-4"></span>stored (in some implementation specific way) in the block pointed to by ComMGlobal

dependency: If the parameter is set to true, a valid Nvm block reference must be given in the (existing, i.e. multiplicity 1) ComMGlobalNvmBlockDescriptor pointing to a

<span id="page-193-2"></span>wake-up)) false: Disabled

using ComM\_PreventWakeUp().

**Link time** –

**Post-build time** –

<span id="page-193-5"></span>**[ECUC\_ComM\_00789] Definition of EcucBooleanParamDef ComMNoWakeUpIn-**

**Description** If this parameter is set to "true", the NoWakeUp inhibition state of the channel shall be

**Link time** –

**Post-build time** –

<span id="page-193-1"></span>**[ECUC\_ComM\_00842] Definition of EcucEnumerationParamDef ComMPncGate-**

<span id="page-193-0"></span>5

194 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

sufficiently big Nvm block.

**Description** Identifies the Partial Network Gateway behaviour of a ComMChannel.

**Pre-compile time** X All Variants

**Parameter Name** ComMNoWakeup **Parent Container** [ComMChannel](#page-189-0)

**Type** EcucBooleanParamDef

**Parameter Name** ComMNoWakeUpInhibitionNvmStorage

NvmBlockDescriptor.

**Multiplicity** 1

**Value Configuration Class**

**hibitionNvmStorage** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**wayType** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMChannel](#page-189-0)

**Type** EcucBooleanParamDef

**Parameter Name** ComMPncGatewayType

**Parent Container** [ComMChannel](#page-189-0)

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

dependency: Parameter shall not be used for managed channel (shall neither be set to COMM\_GATEWAY\_TYPE\_ACTIVE nor COMM\_GATEWAY\_TYPE\_PASSIVE).

<span id="page-194-0"></span>and/or sleep request capability on the network, e.g. OA TC10 compatible PHYs for

dependency: Only applicable if ComMBusType equals COMM\_BUS\_TYPE\_ETH and the used Ethernet hardware (e.g. PHY, Ethernet switch) is compatible with the OA

<span id="page-194-1"></span>COMM\_GATEWAY\_TYPE\_

COMM\_GATEWAY\_TYPE\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-194-3"></span>**[ECUC\_ComM\_00898] Definition of EcucBooleanParamDef ComMWakeupSleep**

**Description** Used for communication channels where the corresponding hardware support wake-up

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

195 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

TC10 specification.

ACTIVE **Range** –

<span id="page-194-2"></span>PASSIVE

**Default value** [COMM\\_GATEWAY\\_TYPE\\_ACTIVE](#page-194-1)

**Parameter Name** ComMWakeupSleepRequestEnabled

Ethernet.

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ComMChannel](#page-189-0)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**RequestEnabled** d

c

c

**Type** EcucEnumerationParamDef

<span id="page-195-4"></span>**[ECUC\_ComM\_00894] Definition of EcucReferenceDef ComMChannelPartition**

<span id="page-195-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to EcucPartition, where the according ComMChannel is assigned to.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-195-0"></span>**Post-build time** –

<span id="page-195-2"></span>**[ECUC\_ComM\_00893] Definition of EcucReferenceDef ComMManageReference**

**Description** Represents the reference between a ComMChannel with role managing channel and a ComMChannel with role managed channel.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dConfiguration parameter [ComMNoCom](#page-192-0) (see [\[ECUC\\_ComM\\_00571\]](#page-192-1)) need not to be evaluated in case [ComMModeLimitationEnabled](#page-180-4) = FALSE = Disabled (see [\[ECUC\\_ComM\\_00560\]](#page-180-5)) thus it can be removed in that case to reduce/optimize the

196 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Ref** d

c

d

c

**Parameter Name** ComMChannelPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [ComMChannel](#page-189-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComMManageReference

**Type** Reference to [ComMChannel](#page-189-0)

**Parent Container** [ComMChannel](#page-189-0)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-22-15)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-195-1"></span>**[SWS\_ComM\_00690]**

configuration.c

**Multiplicity Configuration Class**

**Value Configuration Class**

COMM\_BUS\_TYPE\_CAN: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_FR: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_INTERNAL: EcucEnumerationLiteralDef COMM\_BUS\_TYPE\_LIN: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_ETH: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_CDD: EcucEnumerationLiteralDef

ComMCDDBusPrefix: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

COMM\_GATEWAY\_TYPE\_ACTIVE: EcucEnumerationLiteralDef

ComMDynamicPncToChannelMappingEnabled: EcucBooleanParamDef

> COMM\_GATEWAY\_TYPE\_PASSIVE: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

+destination

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComMWakeupSleepRequestEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> ComMNoWakeup: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

+parameter

+reference

+parameter

+parameter

ComMMainFunctionPeriod: EcucFloatParamDef

ComMChannelId: EcucIntegerParamDef

ComMBusType: EcucEnumerationParamDef

+literal

+literal

+literal

+literal

+literal

+literal

max = INF min = 0 defaultValue = 0.020

min = 0 max = 255 withAuto = true symbolicNameValue = true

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

197 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

ComMChannelPartitionRef: EcucReferenceDef

<span id="page-197-0"></span>**10.2.6 ComMNetworkManagement**

**Parent Container** [ComMChannel](#page-189-0)

<span id="page-197-3"></span>**Container Name** ComMNetworkManagement

**Parameter Name** ComMNmLightTimeout **Parent Container** [ComMNetworkManagement](#page-197-3)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 255] **Default value** 10 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Management** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**[ECUC\_ComM\_00607] Definition of EcucParamConfContainerDef ComMNetwork**

**Description** This container contains the configuration parameters of the networkmanagement.

<span id="page-197-2"></span>**[ECUC\_ComM\_00606] Definition of EcucFloatParamDef ComMNmLightTimeout**

**Description** Defines the timeout (in seconds) after COMM\_FULL\_COMMUNICATION sub-state

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

198 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only used if ComMNmVariant is configured as ComMLight

less or equal to 255.0.

<span id="page-197-1"></span>COMM\_FULL\_COM\_READY\_SLEEP is left. The range shall be greater than 0.0 and

**Parameter Name Multiplicity ECUC ID**

[ComMNmLightTimeout](#page-197-1) 0..1 [\[ECUC\\_ComM\\_00606\]](#page-197-2) [ComMNmVariant](#page-198-6) 1 [\[ECUC\\_ComM\\_00568\]](#page-198-3) [ComMPncNmRequest](#page-198-4) 1 [\[ECUC\\_ComM\\_00886\]](#page-198-5)

<span id="page-198-3"></span>**[ECUC\_ComM\_00568] Definition of EcucEnumerationParamDef ComMNmVariant**

<span id="page-198-6"></span>Shall be harmonized with NM configuration.

<span id="page-198-2"></span>NONE No NM available

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

Variant shall be FULL for managing channels.

<span id="page-198-5"></span>**[ECUC\_ComM\_00886] Definition of EcucBooleanParamDef ComMPncNmRe-**

**Description** If this parameter equals true, then Nm shall be requested again by calling Nm\_Network

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

199 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-198-0"></span>FULL AUTOSAR NM is available (default).

<span id="page-198-9"></span><span id="page-198-7"></span>PASSIVE AUTOSAR NM running in passive mode available. SLAVE\_ACTIVE No NM is available. This is used for e.g. LIN slaves.

<span id="page-198-1"></span>LIGHT No AUTOSAR NM is available, but functionality

<span id="page-198-8"></span>SLAVE\_PASSIVE No NM is available. This used for e.g. Ethernet

dependency: ComMNmVariant shall be NONE if ComMBusType = COMM\_BUS\_ TYPE\_INTERNAL. ComMNmVariant shall be LIGHT for managed channels. ComMNm

<span id="page-198-4"></span>Request under either the following conditions: - every time a FULL Communication is requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED -

if a shutdown for a PNC coincides with a PNC request of the same PNC

compliant hardware.

to shut down a channel.

communication channels with OA TC10

d

**Range**

c

**quest** d

**Parameter Name** ComMNmVariant

**Multiplicity** 1

**Default value** [FULL](#page-198-0) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComMPncNmRequest **Parent Container** [ComMNetworkManagement](#page-197-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [ComMNetworkManagement](#page-197-3)

**Type** EcucEnumerationParamDef

**Description** Defines the functionality of the networkmanagement.

NONE: EcucEnumerationLiteralDef

LIGHT: EcucEnumerationLiteralDef

FULL: EcucEnumerationLiteralDef

SLAVE\_ACTIVE: EcucEnumerationLiteralDef

SLAVE\_PASSIVE: EcucEnumerationLiteralDef

PASSIVE: EcucEnumerationLiteralDef

4

ComMNmVariant: EcucEnumerationParamDef defaultValue = FULL

ComMNmLightTimeout: EcucFloatParamDef

<span id="page-199-1"></span>ComMPncNmRequest: EcucBooleanParamDef defaultValue = false

**Figure 10.5: Configuration ComMNetworkManagement**

**[ECUC\_ComM\_00657] Definition of EcucParamConfContainerDef ComMUserPer**

**Description** This container contains a list of identifiers that are needed to refer to a user in the system which is linked to a channel.

200 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

max = 255 min = 0 defaultValue = 10 upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter

+parameter

MNmVariant is FULL.

dependency: It shall only be possible to set ComMPncNmRequest to TRUE, if Com

+literal

+literal

+literal

+literal

+literal

+literal

**Scope / Dependency** scope: local

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

<span id="page-199-0"></span>**10.2.7 ComMUserPerChannel**

**Container Name** ComMUserPerChannel **Parent Container** [ComMChannel](#page-189-0)

**Channel** d

**Configuration Parameters**

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

c

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

ComMUserPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

+reference

+destination

**Included Parameters**

**No Included Containers**

**Parameter Name** ComMUserChannel **Parent Container** [ComMUserPerChannel](#page-199-1)

**Type** Reference to [ComMUser](#page-187-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

lowerMultiplicity = 0 upperMultiplicity = 65535

+destination

ComMUserChannel: EcucReferenceDef

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

+reference

+subContainer

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

c

c

**Parameter Name Multiplicity ECUC ID**

[ComMUserChannel](#page-200-1) 1 [\[ECUC\\_ComM\\_00658\]](#page-200-0)

<span id="page-200-0"></span>**[ECUC\_ComM\_00658] Definition of EcucReferenceDef ComMUserChannel** d

<span id="page-200-1"></span>ImplementationType: COMM\_UserHandleType

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

ComMUser: EcucParamConfContainerDef

ComMChannelPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

+destination +reference

**Figure 10.6: Configuration ComMUserPerChannel and ComUserPerPNC**

201 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Description** Reference to the ComMUser that corresponds to this channel user.

<span id="page-201-4"></span>**[ECUC\_ComM\_00843] Definition of EcucParamConfContainerDef ComMPnc** d

**Description** This container contains the configuration of the partial network cluster (PNC).

[ComMPncId](#page-201-1) 1 [\[ECUC\\_ComM\\_00874\]](#page-201-3) [ComMPncWakeupSleepRequestEnabled](#page-202-2) 0..1 [\[ECUC\\_ComM\\_00899\]](#page-202-3) [ComMChannelPerPnc](#page-202-0) 0..255 [\[ECUC\\_ComM\\_00880\]](#page-202-1) [ComMChannelPerTxOnlyPnc](#page-203-0) 0..255 [\[ECUC\\_ComM\\_00900\]](#page-203-1) [ComMPncEthIfSwitchPortGroupRef](#page-203-2) 0..1 [\[ECUC\\_ComM\\_00891\]](#page-203-3) [ComMUserPerPnc](#page-204-1) 0..255 [\[ECUC\\_ComM\\_00876\]](#page-204-0)

<span id="page-201-3"></span>**[ECUC\_ComM\_00874] Definition of EcucIntegerParamDef ComMPncId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

202 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-201-1"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

<span id="page-201-0"></span>**10.2.8 ComMPnc**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-201-2"></span>**Container Name** ComMPnc **Parent Container** [ComMConfigSet](#page-186-1)

**Parameter Name** ComMPncId **Parent Container** [ComMPnc](#page-201-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** 8 .. 511 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Description** Partial network cluster identification number.

withAuto = true

<span id="page-202-3"></span>**[ECUC\_ComM\_00899] Definition of EcucBooleanParamDef ComMPncWakeup**

**Description** Used for PNCs where a requested PNC shall report an active communication request

used e.g. for Ethernet Switch port group switching.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-202-1"></span>**[ECUC\_ComM\_00880] Definition of EcucReferenceDef ComMChannelPerPnc** d

<span id="page-202-0"></span>ImplementationType: NetworkHandleType

**Link time** –

**Link time** –

203 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the ComMChannel that is required for this PNC.

<span id="page-202-2"></span>towards the BswM. The BswM forward the active communication request to the lower layer communication channels where the used hardware support wake-up and/or sleep request capability on the network, e.g. OA TC10 compatible PHYs for Ethernet. This is

**SleepRequestEnabled** d

**Parent Container** [ComMPnc](#page-201-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComMPnc](#page-201-2)

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ComMChannelPerPnc

**Type** Reference to [ComMChannel](#page-189-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Type** EcucBooleanParamDef

**Parameter Name** ComMPncWakeupSleepRequestEnabled

<span id="page-203-1"></span>**[ECUC\_ComM\_00900] Definition of EcucReferenceDef ComMChannelPerTxOnly**

**Description** Reference to the ComMChannel that is required for this PNC. This PNC is considered

ImplementationType: NetworkHandleType

**Link time** –

**Link time** –

<span id="page-203-3"></span>**[ECUC\_ComM\_00891] Definition of EcucReferenceDef ComMPncEthIfSwitchPort**

**Description** Reference to the PortGroups that correspond to this PNC. Note: This is only for

**Post-build time** –

**Post-build time** –

204 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-203-0"></span>to be only transmitted on this channel as internal PNC request.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Parameter Name** ComMChannelPerTxOnlyPnc

**Type** Reference to [ComMChannel](#page-189-0)

**Parameter Name** ComMPncEthIfSwitchPortGroupRef

<span id="page-203-2"></span>documentation.

**Type** Symbolic name reference to EthIfSwitchPortGroup

**Parent Container** [ComMPnc](#page-201-2)

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComMPnc](#page-201-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pnc** d

c

c

**GroupRef** d

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMPncGatewayType: EcucEnumerationParamDef defaultValue = COMM\_GATEWAY\_TYPE\_ACTIVE

+parameter

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

<span id="page-204-0"></span>**[ECUC\_ComM\_00876] Definition of EcucReferenceDef ComMUserPerPnc** d

<span id="page-204-1"></span>ImplementationType: COMM\_UserHandleType

**Link time** –

**Link time** –

ComMPncId: EcucIntegerParamDef

ComMChannelPerTxOnlyPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

ComMChannelPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

ComMPncEthIfSwitchPortGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

ComMPncWakeupSleepRequestEnabled: EcucBooleanParamDef

**Figure 10.7: Configuration ComMPnc**

205 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

min = 8 max = 511 withAuto = true symbolicNameValue = true

+reference

+reference

+parameter

+parameter

+reference

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to the ComMUsers that correspond to this PNC.

**Parameter Name** ComMUserPerPnc **Parent Container** [ComMPnc](#page-201-2)

**Type** Reference to [ComMUser](#page-187-1)

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-205-0"></span>**10.3 Published Information**

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-22-17)

files with a pre-processor macro).c

dThe version information in the module header and source files shall be validated and consistent (e.g. by comparing the version information in the module header and source

206 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

<span id="page-205-1"></span>**[SWS\_ComM\_00418]**

<span id="page-206-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00344, [SRS\\_BSW\\_-](#page-22-13)

SRS\_ModeMgm\_09281

207 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

dThese requirements are not applicable to this specification.c

[00345,](#page-22-13) SRS\_BSW\_00375, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_- 00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_- 00403, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_- 00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_- 00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00452, SRS\_BSW\_00458, SRS\_BSW\_00461, SRS\_BSW\_- 00466, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00478, SRS\_BSW\_00490, SRS\_- BSW\_00492, SRS\_ModeMgm\_09028, SRS\_ModeMgm\_09106, SRS\_ModeMgm\_09107, SRS\_ModeMgm\_09109, SRS\_ModeMgm\_- 09110, SRS\_ModeMgm\_09112, SRS\_ModeMgm\_09125, SRS\_- ModeMgm\_09143, SRS\_ModeMgm\_09158, SRS\_ModeMgm\_09159, SRS\_ModeMgm\_09160, SRS\_ModeMgm\_09161, SRS\_ModeMgm\_- 09162, SRS\_ModeMgm\_09163, SRS\_ModeMgm\_09169, SRS\_- ModeMgm\_09174, SRS\_ModeMgm\_09175, SRS\_ModeMgm\_09176, SRS\_ModeMgm\_09177, SRS\_ModeMgm\_09178, SRS\_ModeMgm\_- 09179, SRS\_ModeMgm\_09180, SRS\_ModeMgm\_09182, SRS\_- ModeMgm\_09183, SRS\_ModeMgm\_09184, SRS\_ModeMgm\_09220, SRS\_ModeMgm\_09221, SRS\_ModeMgm\_09222, SRS\_ModeMgm\_- 09223, SRS\_ModeMgm\_09225, SRS\_ModeMgm\_09226, SRS\_- ModeMgm\_09228, SRS\_ModeMgm\_09229, SRS\_ModeMgm\_09230, SRS\_ModeMgm\_09231, SRS\_ModeMgm\_09232, SRS\_ModeMgm\_- 09233, SRS\_ModeMgm\_09240, SRS\_ModeMgm\_09241, SRS\_- ModeMgm\_09244, SRS\_ModeMgm\_09253, SRS\_ModeMgm\_09255,

<span id="page-206-1"></span>**[SWS\_ComM\_NA\_00499]**

<span id="page-207-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R22-11**

**TOSAR Release R23-11**

<span id="page-207-3"></span>**B.2.1 Added Specification Items in R23-11**

No change history due to document migration.

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-207-1"></span>**B.1 Traceable item history of this document according to AU-**

<span id="page-207-2"></span>**B.2 Traceable item history of this document according to AU-**

[\[SWS\\_ComM\\_00051\]](#page-62-1) [\[SWS\\_ComM\\_00066\]](#page-86-0) [\[SWS\\_ComM\\_00069\]](#page-73-2) [\[SWS\\_ComM\\_-](#page-72-2) [00071\]](#page-72-2) [\[SWS\\_ComM\\_00073\]](#page-68-1) [\[SWS\\_ComM\\_00079\]](#page-117-1) [\[SWS\\_ComM\\_00083\]](#page-118-1) [\[SWS\\_-](#page-29-2) [ComM\\_00084\]](#page-29-2) [\[SWS\\_ComM\\_00085\]](#page-116-4) [\[SWS\\_ComM\\_00091\]](#page-146-4) [\[SWS\\_ComM\\_00092\]](#page-29-1) [\[SWS\\_ComM\\_00103\]](#page-144-1) [\[SWS\\_ComM\\_00108\]](#page-130-2) [\[SWS\\_ComM\\_00110\]](#page-115-1) [\[SWS\\_ComM\\_-](#page-129-2) [00124\]](#page-129-2) [\[SWS\\_ComM\\_00133\]](#page-78-1) [\[SWS\\_ComM\\_00138\]](#page-91-2) [\[SWS\\_ComM\\_00140\]](#page-91-3) [\[SWS\\_-](#page-91-4) [ComM\\_00141\]](#page-91-4) [\[SWS\\_ComM\\_00142\]](#page-91-5) [\[SWS\\_ComM\\_00143\]](#page-91-6) [\[SWS\\_ComM\\_00146\]](#page-111-2) [\[SWS\\_ComM\\_00147\]](#page-113-1) [\[SWS\\_ComM\\_00151\]](#page-27-3) [\[SWS\\_ComM\\_00156\]](#page-127-2) [\[SWS\\_ComM\\_-](#page-86-1) [00157\]](#page-86-1) [\[SWS\\_ComM\\_00162\]](#page-110-7) [\[SWS\\_ComM\\_00163\]](#page-128-2) [\[SWS\\_ComM\\_00176\]](#page-118-3) [\[SWS\\_-](#page-85-3) [ComM\\_00182\]](#page-85-3) [\[SWS\\_ComM\\_00191\]](#page-66-1) [\[SWS\\_ComM\\_00215\]](#page-88-2) [\[SWS\\_ComM\\_00218\]](#page-85-2) [\[SWS\\_ComM\\_00219\]](#page-86-2) [\[SWS\\_ComM\\_00224\]](#page-130-3) [\[SWS\\_ComM\\_00234\]](#page-92-2) [\[SWS\\_ComM\\_-](#page-114-2) [00242\]](#page-114-2) [\[SWS\\_ComM\\_00261\]](#page-146-3) [\[SWS\\_ComM\\_00266\]](#page-146-6) [\[SWS\\_ComM\\_00275\]](#page-139-4) [\[SWS\\_-](#page-68-3) [ComM\\_00288\]](#page-68-3) [\[SWS\\_ComM\\_00295\]](#page-73-3) [\[SWS\\_ComM\\_00296\]](#page-73-4) [\[SWS\\_ComM\\_00301\]](#page-84-0) [\[SWS\\_ComM\\_00302\]](#page-85-1) [\[SWS\\_ComM\\_00303\]](#page-87-1) [\[SWS\\_ComM\\_00313\]](#page-68-2) [\[SWS\\_ComM\\_-](#page-174-5) [00322\]](#page-174-5) [\[SWS\\_ComM\\_00355\]](#page-87-2) [\[SWS\\_ComM\\_00370\]](#page-132-3) [\[SWS\\_ComM\\_00374\]](#page-116-2) [\[SWS\\_-](#page-133-4) [ComM\\_00383\]](#page-133-4) [\[SWS\\_ComM\\_00390\]](#page-133-3) [\[SWS\\_ComM\\_00391\]](#page-134-3) [\[SWS\\_ComM\\_00392\]](#page-134-2) [\[SWS\\_ComM\\_00402\]](#page-88-1) [\[SWS\\_ComM\\_00418\]](#page-205-1) [\[SWS\\_ComM\\_00419\]](#page-174-4) [\[SWS\\_ComM\\_-](#page-143-3) [00429\]](#page-143-3) [\[SWS\\_ComM\\_00459\]](#page-107-2) [\[SWS\\_ComM\\_00464\]](#page-174-3) [\[SWS\\_ComM\\_00470\]](#page-83-2) [\[SWS\\_-](#page-66-0) [ComM\\_00472\]](#page-66-0) [\[SWS\\_ComM\\_00485\]](#page-65-0) [\[SWS\\_ComM\\_00488\]](#page-84-1) [\[SWS\\_ComM\\_00500\]](#page-28-4) [\[SWS\\_ComM\\_00552\]](#page-131-3) [\[SWS\\_ComM\\_00582\]](#page-88-3) [\[SWS\\_ComM\\_00583\]](#page-90-2) [\[SWS\\_ComM\\_-](#page-89-1) [00599\]](#page-89-1) [\[SWS\\_ComM\\_00602\]](#page-90-3) [\[SWS\\_ComM\\_00610\]](#page-78-2) [\[SWS\\_ComM\\_00612\]](#page-92-3) [\[SWS\\_-](#page-114-4) [ComM\\_00619\]](#page-114-4) [\[SWS\\_ComM\\_00620\]](#page-132-2) [\[SWS\\_ComM\\_00625\]](#page-86-3) [\[SWS\\_ComM\\_00637\]](#page-74-0) [\[SWS\\_ComM\\_00662\]](#page-147-1) [\[SWS\\_ComM\\_00663\]](#page-146-5) [\[SWS\\_ComM\\_00664\]](#page-88-4) [\[SWS\\_ComM\\_-](#page-75-2) [00665\]](#page-75-2) [\[SWS\\_ComM\\_00667\]](#page-90-4) [\[SWS\\_ComM\\_00668\]](#page-109-11) [\[SWS\\_ComM\\_00669\]](#page-158-8) [\[SWS\\_-](#page-159-5) [ComM\\_00670\]](#page-159-5) [\[SWS\\_ComM\\_00671\]](#page-79-0) [\[SWS\\_ComM\\_00672\]](#page-158-9) [\[SWS\\_ComM\\_00673\]](#page-109-12)

208 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[\[SWS\\_ComM\\_00674\]](#page-110-8) [\[SWS\\_ComM\\_00675\]](#page-141-6) [\[SWS\\_ComM\\_00686\]](#page-28-0) [\[SWS\\_ComM\\_-](#page-195-1) [00690\]](#page-195-1) [\[SWS\\_ComM\\_00694\]](#page-70-2) [\[SWS\\_ComM\\_00733\]](#page-99-1) [\[SWS\\_ComM\\_00734\]](#page-100-2) [\[SWS\\_-](#page-100-1) [ComM\\_00736\]](#page-100-1) [\[SWS\\_ComM\\_00740\]](#page-101-2) [\[SWS\\_ComM\\_00741\]](#page-151-4) [\[SWS\\_ComM\\_00742\]](#page-150-4) [\[SWS\\_ComM\\_00743\]](#page-149-10) [\[SWS\\_ComM\\_00744\]](#page-103-0) [\[SWS\\_ComM\\_00745\]](#page-104-2) [\[SWS\\_ComM\\_-](#page-101-3) [00747\]](#page-101-3) [\[SWS\\_ComM\\_00752\]](#page-102-2) [\[SWS\\_ComM\\_00778\]](#page-147-0) [\[SWS\\_ComM\\_00792\]](#page-135-3) [\[SWS\\_-](#page-111-3) [ComM\\_00793\]](#page-111-3) [\[SWS\\_ComM\\_00794\]](#page-113-3) [\[SWS\\_ComM\\_00795\]](#page-115-2) [\[SWS\\_ComM\\_00796\]](#page-116-1) [\[SWS\\_ComM\\_00798\]](#page-118-2) [\[SWS\\_ComM\\_00799\]](#page-127-1) [\[SWS\\_ComM\\_00800\]](#page-128-1) [\[SWS\\_ComM\\_-](#page-129-1) [00801\]](#page-129-1) [\[SWS\\_ComM\\_00802\]](#page-130-4) [\[SWS\\_ComM\\_00803\]](#page-131-1) [\[SWS\\_ComM\\_00818\]](#page-143-4) [\[SWS\\_-](#page-108-4) [ComM\\_00820\]](#page-108-4) [\[SWS\\_ComM\\_00825\]](#page-31-0) [\[SWS\\_ComM\\_00826\]](#page-75-4) [\[SWS\\_ComM\\_00827\]](#page-34-0) [\[SWS\\_ComM\\_00828\]](#page-144-2) [\[SWS\\_ComM\\_00829\]](#page-148-3) [\[SWS\\_ComM\\_00839\]](#page-84-3) [\[SWS\\_ComM\\_-](#page-84-2) [00840\]](#page-84-2) [\[SWS\\_ComM\\_00842\]](#page-87-3) [\[SWS\\_ComM\\_00845\]](#page-28-1) [\[SWS\\_ComM\\_00846\]](#page-28-2) [\[SWS\\_-](#page-99-2) [ComM\\_00847\]](#page-99-2) [\[SWS\\_ComM\\_00848\]](#page-96-1) [\[SWS\\_ComM\\_00858\]](#page-92-4) [\[SWS\\_ComM\\_00861\]](#page-148-2) [\[SWS\\_ComM\\_00863\]](#page-109-3) [\[SWS\\_ComM\\_00864\]](#page-111-4) [\[SWS\\_ComM\\_00865\]](#page-113-2) [\[SWS\\_ComM\\_-](#page-28-3) [00866\]](#page-28-3) [\[SWS\\_ComM\\_00867\]](#page-27-1) [\[SWS\\_ComM\\_00868\]](#page-27-2) [\[SWS\\_ComM\\_00869\]](#page-76-0) [\[SWS\\_-](#page-76-1) [ComM\\_00870\]](#page-76-1) [\[SWS\\_ComM\\_00871\]](#page-141-5) [\[SWS\\_ComM\\_00873\]](#page-138-4) [\[SWS\\_ComM\\_00874\]](#page-139-3) [\[SWS\\_ComM\\_00875\]](#page-69-1) [\[SWS\\_ComM\\_00876\]](#page-69-2) [\[SWS\\_ComM\\_00877\]](#page-72-1) [\[SWS\\_ComM\\_-](#page-72-3) [00878\]](#page-72-3) [\[SWS\\_ComM\\_00879\]](#page-65-1) [\[SWS\\_ComM\\_00880\]](#page-65-2) [\[SWS\\_ComM\\_00881\]](#page-65-3) [\[SWS\\_-](#page-79-1) [ComM\\_00882\]](#page-79-1) [\[SWS\\_ComM\\_00883\]](#page-79-2) [\[SWS\\_ComM\\_00884\]](#page-29-3) [\[SWS\\_ComM\\_00885\]](#page-29-4) [\[SWS\\_ComM\\_00886\]](#page-75-1) [\[SWS\\_ComM\\_00888\]](#page-77-3) [\[SWS\\_ComM\\_00889\]](#page-76-4) [\[SWS\\_ComM\\_-](#page-77-0) [00890\]](#page-77-0) [\[SWS\\_ComM\\_00891\]](#page-78-5) [\[SWS\\_ComM\\_00892\]](#page-79-3) [\[SWS\\_ComM\\_00893\]](#page-70-0) [\[SWS\\_-](#page-70-1) [ComM\\_00894\]](#page-70-1) [\[SWS\\_ComM\\_00895\]](#page-71-3) [\[SWS\\_ComM\\_00896\]](#page-65-4) [\[SWS\\_ComM\\_00897\]](#page-71-1) [\[SWS\\_ComM\\_00898\]](#page-68-4) [\[SWS\\_ComM\\_00899\]](#page-73-1) [\[SWS\\_ComM\\_00902\]](#page-76-2) [\[SWS\\_ComM\\_-](#page-76-3) [00903\]](#page-76-3) [\[SWS\\_ComM\\_00904\]](#page-149-11) [\[SWS\\_ComM\\_00906\]](#page-159-6) [\[SWS\\_ComM\\_00907\]](#page-33-0) [\[SWS\\_-](#page-33-5) [ComM\\_00908\]](#page-33-5) [\[SWS\\_ComM\\_00909\]](#page-33-1) [\[SWS\\_ComM\\_00910\]](#page-30-2) [\[SWS\\_ComM\\_00911\]](#page-30-3) [\[SWS\\_ComM\\_00912\]](#page-81-1) [\[SWS\\_ComM\\_00915\]](#page-77-2) [\[SWS\\_ComM\\_00920\]](#page-33-2) [\[SWS\\_ComM\\_-](#page-33-3) [00924\]](#page-33-3) [\[SWS\\_ComM\\_00926\]](#page-35-1) [\[SWS\\_ComM\\_00929\]](#page-37-2) [\[SWS\\_ComM\\_00932\]](#page-36-0) [\[SWS\\_-](#page-39-2) [ComM\\_00938\]](#page-39-2) [\[SWS\\_ComM\\_00940\]](#page-46-2) [\[SWS\\_ComM\\_00947\]](#page-47-4) [\[SWS\\_ComM\\_00948\]](#page-47-1) [\[SWS\\_ComM\\_00950\]](#page-47-2) [\[SWS\\_ComM\\_00952\]](#page-46-4) [\[SWS\\_ComM\\_00953\]](#page-32-1) [\[SWS\\_ComM\\_-](#page-145-2) [00957\]](#page-145-2) [\[SWS\\_ComM\\_00958\]](#page-145-3) [\[SWS\\_ComM\\_00962\]](#page-145-1) [\[SWS\\_ComM\\_00963\]](#page-145-4) [\[SWS\\_-](#page-34-2) [ComM\\_00972\]](#page-34-2) [\[SWS\\_ComM\\_00976\]](#page-19-4) [\[SWS\\_ComM\\_00978\]](#page-33-4) [\[SWS\\_ComM\\_00979\]](#page-62-2) [\[SWS\\_ComM\\_00980\]](#page-62-3) [\[SWS\\_ComM\\_00982\]](#page-30-4) [\[SWS\\_ComM\\_00987\]](#page-34-1) [\[SWS\\_ComM\\_-](#page-36-2) [00990\]](#page-36-2) [\[SWS\\_ComM\\_00991\]](#page-40-0) [\[SWS\\_ComM\\_00994\]](#page-80-2) [\[SWS\\_ComM\\_00995\]](#page-81-0) [\[SWS\\_-](#page-82-0) [ComM\\_00996\]](#page-82-0) [\[SWS\\_ComM\\_01000\]](#page-152-1) [\[SWS\\_ComM\\_01001\]](#page-157-3) [\[SWS\\_ComM\\_01005\]](#page-160-4) [\[SWS\\_ComM\\_01006\]](#page-160-5) [\[SWS\\_ComM\\_01007\]](#page-161-2) [\[SWS\\_ComM\\_01008\]](#page-161-3) [\[SWS\\_ComM\\_-](#page-162-3) [01009\]](#page-162-3) [\[SWS\\_ComM\\_01010\]](#page-162-4) [\[SWS\\_ComM\\_01011\]](#page-162-5) [\[SWS\\_ComM\\_01012\]](#page-163-8) [\[SWS\\_-](#page-70-3) [ComM\\_01014\]](#page-70-3) [\[SWS\\_ComM\\_01015\]](#page-71-2) [\[SWS\\_ComM\\_01016\]](#page-75-5) [\[SWS\\_ComM\\_01017\]](#page-77-1) [\[SWS\\_ComM\\_01018\]](#page-75-3) [\[SWS\\_ComM\\_01019\]](#page-106-2) [\[SWS\\_ComM\\_01020\]](#page-106-3) [\[SWS\\_ComM\\_-](#page-119-1) [01022\]](#page-119-1) [\[SWS\\_ComM\\_01023\]](#page-119-2) [\[SWS\\_ComM\\_01024\]](#page-120-2) [\[SWS\\_ComM\\_01025\]](#page-120-1) [\[SWS\\_-](#page-56-1) [ComM\\_01026\]](#page-56-1) [\[SWS\\_ComM\\_01028\]](#page-57-0) [\[SWS\\_ComM\\_01029\]](#page-57-2) [\[SWS\\_ComM\\_01034\]](#page-121-0) [\[SWS\\_ComM\\_01035\]](#page-121-1) [\[SWS\\_ComM\\_01036\]](#page-121-2) [\[SWS\\_ComM\\_01037\]](#page-122-1) [\[SWS\\_ComM\\_-](#page-122-2) [01038\]](#page-122-2) [\[SWS\\_ComM\\_01039\]](#page-123-1) [\[SWS\\_ComM\\_01040\]](#page-123-2) [\[SWS\\_ComM\\_01041\]](#page-124-1) [\[SWS\\_-](#page-124-2) [ComM\\_01042\]](#page-124-2) [\[SWS\\_ComM\\_01043\]](#page-124-3) [\[SWS\\_ComM\\_01044\]](#page-125-0) [\[SWS\\_ComM\\_01045\]](#page-125-1) [\[SWS\\_ComM\\_01046\]](#page-125-2) [\[SWS\\_ComM\\_01047\]](#page-126-1) [\[SWS\\_ComM\\_01048\]](#page-126-2) [\[SWS\\_ComM\\_-](#page-126-3) [01049\]](#page-126-3) [\[SWS\\_ComM\\_01056\]](#page-67-1) [\[SWS\\_ComM\\_01057\]](#page-74-1) [\[SWS\\_ComM\\_01058\]](#page-125-3) [\[SWS\\_-](#page-106-4) [ComM\\_01059\]](#page-106-4) [\[SWS\\_ComM\\_01060\]](#page-31-1) [\[SWS\\_ComM\\_01061\]](#page-32-2) [\[SWS\\_ComM\\_01062\]](#page-32-3)

209 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[\[SWS\\_ComM\\_01063\]](#page-36-3) [\[SWS\\_ComM\\_01064\]](#page-36-4) [\[SWS\\_ComM\\_01065\]](#page-36-1) [\[SWS\\_ComM\\_-](#page-37-3) [01066\]](#page-37-3) [\[SWS\\_ComM\\_01067\]](#page-38-3) [\[SWS\\_ComM\\_01068\]](#page-38-2) [\[SWS\\_ComM\\_01069\]](#page-38-1) [\[SWS\\_-](#page-38-4) [ComM\\_01070\]](#page-38-4) [\[SWS\\_ComM\\_01071\]](#page-39-1) [\[SWS\\_ComM\\_01072\]](#page-39-3) [\[SWS\\_ComM\\_01073\]](#page-40-2) [\[SWS\\_ComM\\_01074\]](#page-40-3) [\[SWS\\_ComM\\_01075\]](#page-40-1) [\[SWS\\_ComM\\_01076\]](#page-41-0) [\[SWS\\_ComM\\_-](#page-41-1) [01077\]](#page-41-1) [\[SWS\\_ComM\\_01078\]](#page-41-2) [\[SWS\\_ComM\\_01079\]](#page-42-0) [\[SWS\\_ComM\\_01080\]](#page-42-1) [\[SWS\\_-](#page-42-2) [ComM\\_01081\]](#page-42-2) [\[SWS\\_ComM\\_01082\]](#page-43-0) [\[SWS\\_ComM\\_01083\]](#page-44-0) [\[SWS\\_ComM\\_01084\]](#page-45-4) [\[SWS\\_ComM\\_01085\]](#page-45-3) [\[SWS\\_ComM\\_01086\]](#page-45-2) [\[SWS\\_ComM\\_01087\]](#page-46-1) [\[SWS\\_ComM\\_-](#page-46-3) [01088\]](#page-46-3) [\[SWS\\_ComM\\_01089\]](#page-47-3) [\[SWS\\_ComM\\_01090\]](#page-57-1) [\[SWS\\_ComM\\_01091\]](#page-58-4) [\[SWS\\_-](#page-58-2) [ComM\\_01092\]](#page-58-2) [\[SWS\\_ComM\\_01093\]](#page-58-3) [\[SWS\\_ComM\\_01094\]](#page-81-2) [\[SWS\\_ComM\\_01095\]](#page-78-3) [\[SWS\\_ComM\\_01096\]](#page-78-4) [\[SWS\\_ComM\\_01097\]](#page-44-1) [\[SWS\\_ComM\\_01098\]](#page-112-0) [\[SWS\\_ComM\\_-](#page-112-1) [01099\]](#page-112-1) [\[SWS\\_ComM\\_01100\]](#page-112-2) [\[SWS\\_ComM\\_01101\]](#page-112-3) [\[SWS\\_ComM\\_91000\]](#page-142-2) [\[SWS\\_-](#page-140-1) [ComM\\_91001\]](#page-140-1) [\[SWS\\_ComM\\_91002\]](#page-119-3) [\[SWS\\_ComM\\_91013\]](#page-120-3) [\[SWS\\_ComM\\_91015\]](#page-122-3) [\[SWS\\_ComM\\_91017\]](#page-123-3) [\[SWS\\_ComM\\_91019\]](#page-124-4) [\[SWS\\_ComM\\_91021\]](#page-126-4) [\[SWS\\_ComM\\_-](#page-135-2) [91024\]](#page-135-2) [\[SWS\\_ComM\\_91026\]](#page-136-2) [\[SWS\\_ComM\\_91027\]](#page-108-3) [\[SWS\\_ComM\\_91028\]](#page-137-1) [\[SWS\\_-](#page-138-3) [ComM\\_91029\]](#page-138-3) [\[SWS\\_ComM\\_91030\]](#page-136-3) [\[SWS\\_ComM\\_91102\]](#page-154-1) [\[SWS\\_ComM\\_91107\]](#page-163-5) [\[SWS\\_ComM\\_91108\]](#page-156-5) [\[SWS\\_ComM\\_91109\]](#page-163-9) [\[SWS\\_ComM\\_91110\]](#page-93-6) [\[SWS\\_ComM\\_-](#page-206-1)

5

210 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

[NA\\_00499\]](#page-206-1)

none

none

[\[SWS\\_-](#page-82-1) [ComM\\_-](#page-82-1) [CONSTR\\_-](#page-82-1) [00001\]](#page-82-1) [\[SWS\\_-](#page-82-2) [ComM\\_-](#page-82-2) [CONSTR\\_-](#page-82-2) [00002\]](#page-82-2) [\[SWS\\_-](#page-82-3) [ComM\\_-](#page-82-3) [CONSTR\\_-](#page-82-3) [00003\]](#page-82-3)

<span id="page-209-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-209-1"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-209-2"></span>**B.2.4 Added Constraints in R23-11**

**Number Heading**

4

**Table B.1: Added Constraints in R23-11**

<span id="page-210-2"></span>**B.3 Traceable item history of this document according to AU-**

Definition of EcucParamConfContainerDef ComMPnc

5

211 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

Definition of EcucReferenceDef ComMPncEthIfSwitchPortGroupRef

**Number Heading**

<span id="page-210-0"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-210-1"></span>**B.2.6 Deleted Constraints in R23-11**

**TOSAR Release R24-11**

<span id="page-210-3"></span>**B.3.1 Added Specification Items in R24-11**

<span id="page-210-4"></span>**B.3.2 Changed Specification Items in R24-11**

**Number Heading**

[\[ECUC\\_ComM\\_-](#page-201-4)

[\[ECUC\\_ComM\\_-](#page-203-3)

[00843\]](#page-201-4)

[00891\]](#page-203-3)

[\[SWS\\_-](#page-56-2) [ComM\\_-](#page-56-2) [CONSTR\\_-](#page-56-2) [00004\]](#page-56-2) [\[SWS\\_-](#page-83-3) [ComM\\_-](#page-83-3) [CONSTR\\_-](#page-83-3) [00005\]](#page-83-3) [\[SWS\\_-](#page-83-4) [ComM\\_-](#page-83-4) [CONSTR\\_-](#page-83-4) [00006\]](#page-83-4)

none

none

none

4

[\[SWS\\_ComM\\_00820\]](#page-108-4) Definition of imported datatypes of module ComM

<span id="page-211-0"></span>**B.3.3 Deleted Specification Items in R24-11**

<span id="page-211-1"></span>**B.3.4 Added Constraints in R24-11**

<span id="page-211-2"></span>**B.3.5 Changed Constraints in R24-11**

<span id="page-211-3"></span>**B.3.6 Deleted Constraints in R24-11**

[\[SWS\\_ComM\\_01000\]](#page-152-1) Definition of ClientServerInterface ComM\_UserRequest

[\[SWS\\_ComM\\_91102\]](#page-154-1) Definition of ClientServerInterface ComM\_PncToChannelMapping

[\[SWS\\_ComM\\_91108\]](#page-156-5) Definition of ClientServerInterface ComM\_DynamicPncToChannelMapping **Table B.2: Changed Specification Items in R24-11**

212 of 212 Document ID 79: AUTOSAR\_CP\_SWS\_COMManager

**Number Heading**

[\[SWS\\_ComM\\_01049\]](#page-126-3) [\[SWS\\_ComM\\_01082\]](#page-43-0)

none

none

none

none