• Adding new mode request for SoAd (BswM\_SoAd\_SoConModeChg)

and its configuration to obsolete

BswMNmStateChangeNotification and BswMSwitchAckNotification;

• Added support for Ethernet switch

• Reinstated the EcuM<->BswM APIs: BswM\_EcuM\_CurrentState and BswM\_EcuM\_RequestedState

• Removed support for pretended

BswM\_WdgM\_RequestPartitionReset

**Document Title** Specification of Basic Software

**Document Change History**

• Setting

• Editorial Changes

• Added new notifications

BswMEthIfStartAllPorts

port group switching

networking

1 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

Added new action

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 313

Mode Manager

• Introduced action list priority

• Removal of obsolete APIs:

• Added configuration options for

BswM\_EcuM\_CurrentState and BswM\_EcuM\_RequestedState

• Changed Document Status from

BswMEcuMGoDownHaltPoll)

BswM\_NvM\_CurrentJobMode, BswM\_ModeType, BswM\_UserType

• Reworked handling of EcuM API for

• Removed dependency to EcuM-fixed

• Rework of BswM-Com interaction for Pdu group switching and deadline monitoring control. BswM-internal group vectors no longer used • BswMNmIfCarWakeUpIndication reclassified as event request port • Added new dedicated actions for Rte

• Added some actions/indications to allow for more BswM interaction with following BSW Modules: EthIf, EcuM • Waiting functionality added using the BswMTimer mode request source

• Some mode requests are now

BswMModeRequestPort • Editorial changes, increased

changes to configuration containers/parameters

BswMEventRequestPort, instead of

requirement traceability and minor

enabling/disabling SdServiceGroups

parameter

• Editorial Changes

Final to published

and Det error codes

shutdown (e.g.

• Changes to

Start/Stop • Editorial changes

modeled using

2 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Improved specification of service

BswMPduGroupSwitch action

• New API and configuration

invoking FrSM\_AllSlots

Deadline Monitoring

• Editorial changes

Bswm Actions

• Editorial changes

Request:

3 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

• Additional functional requirements for

BswMNmIfCarWakeUpIndication as a new BswMModeRequestSource • Deprecated some spec. elements (marked with "obsolete"), editorial changes, increased requirement traceability and minor changes to configuration containers/parameters

containers to support EcuM Fixed for

• Addition of new container for defining

BswMCompuScaleModeValue • New Action BswMFrSMAllSlots for

• New requirements for: Action list

(SWS\_BswM\_00224,00225)

• Removal of several unnecessary parameter range checks in APIs • J1939 fix: added missing action, missing included header files • Corrections in Figures 1, 2, 3, 5 and

• Removal of several requirements from Pretended Networking chapter

parameters to several Sd related

• Addition of new configuration

• Addition of new BswM Mode

BswMCanSMIcomIndication • Addition of new BswM Action: BswMRteModeRequest

execution (SWS\_BswM\_00223) and

interfaces

Multi Core

6

mode values:

• Added

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Extended to support Pretended Networking mode handling • Extended to support Heavy Duty

• Support of Mode Machine Instances

• Include of user defined header files • Possibility to provide an initial value for a BswMModeRequestPort

added. This user defined header file contains declarations of the call out

• Requirement that the BswM module shall perform inter module version

configurable action which API to call

BswM\_TriggerSlaveRTEStop and BswM\_TriggerStartUpPhase2 added to control the start and stop of the

• Include file BswMUserCallout.h

• Information added for each

RTE on slave cores

Vehicles and J1939

assigned to the SchM

functions.

• Functions

Administration • Initial release

4 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

checks added

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms and abbreviations](#page-10-1) 11

[3 Related documentation](#page-10-2) 11

[4 Constraints and assumptions](#page-11-1) 12

[5 Dependencies to other modules](#page-11-4) 12

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-18-0) 19

6 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

[7.1 Mode Arbitration](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.1 Arbitration Rules](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.2 Mode Conditions and Logical Expressions.](#page-19-0) . . . . . . . . . . 20 [7.1.3 Requirements of Mode Arbitration](#page-20-0) . . . . . . . . . . . . . . . 21 [7.1.3.1 Immediate and Deferred Operation](#page-21-0) . . . . . . . . . . 22 [7.1.4 Arbitration Behavior after Initialization](#page-23-0) . . . . . . . . . . . . . 24 [7.2 Mode Control](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.1 Mode Processing Cycle](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-10-3) . . . . . . . . . . . . 11 [3.2 Related specification](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 RTE](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2 EcuM - Flex](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 WdgM](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4 ComM](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5 COM](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.6 PduR](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.7 CanSM](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.8 LinSM](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.9 LinTp](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.10 FrSM](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.11 EthSM](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.12 DCM](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.13 J1939Dcm](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.14 J1939Nm](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.15 J1939Rm](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.16 NM Interface](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.17 NvM](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.18 OS](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.19 Sd](#page-14-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.20 File structure](#page-14-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Table of Contents**

[7.2.2 Requirements on Mode Control](#page-26-0) . . . . . . . . . . . . . . . . 27 [7.2.3 Triggered and Conditional action lists](#page-28-0) . . . . . . . . . . . . . 29 [7.2.4 Available Actions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.5 Behavior of Mode Control after Initialization](#page-29-1) . . . . . . . . . . 30 [7.3 Waiting Functionality](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4 Multi Partition Support](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5 Error classification](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.1 Development Errors](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.2 Runtime Errors](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.3 Transient Faults](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.5.4 Production Errors](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.5.5 Extended Production Errors](#page-32-2) . . . . . . . . . . . . . . . . . . . 33 [7.6 BswM Interfaces and Ports](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.6.1 Mode Request Ports](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [7.6.2 Mode Switch Ports](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.6.3 Notifications of Mode Switches](#page-36-1) . . . . . . . . . . . . . . . . . 37 [7.6.4 Component Type and Internal Behavior](#page-37-0) . . . . . . . . . . . . 38 [7.7 Ethernet switch port group switching](#page-38-0) . . . . . . . . . . . . . . . . . . . 39

[8 API specification](#page-38-1) 39

7 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

[8.1 Imported types](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2 Type definitions](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.1 BswM\\_ConfigType](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.2 BswM\\_ModeType](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2.3 BswM\\_UserType](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3 Function definitions](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1 BswM\\_BswMPartitionRestarted](#page-41-1) . . . . . . . . . . . . . . . . 42 [8.3.2 BswM\\_CanSM\\_CurrentState](#page-41-2) . . . . . . . . . . . . . . . . . . 42 [8.3.3 BswM\\_ComM\\_CurrentMode](#page-42-0) . . . . . . . . . . . . . . . . . . 43 [8.3.4 BswM\\_ComM\\_CurrentPNCMode](#page-42-1) . . . . . . . . . . . . . . . 43 [8.3.5 BswM\\_ComM\\_InitiateReset](#page-43-0) . . . . . . . . . . . . . . . . . . 44 [8.3.6 BswM\\_Dcm\\_ApplicationUpdated](#page-44-0) . . . . . . . . . . . . . . . . 45 [8.3.7 BswM\\_Dcm\\_CommunicationMode\\_CurrentState](#page-44-1) . . . . . . . 45 [8.3.8 BswM\\_Deinit](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.9 BswM\\_EcuM\\_CurrentState](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [8.3.10 BswM\\_EcuM\\_CurrentWakeup](#page-46-1) . . . . . . . . . . . . . . . . . 47 [8.3.11 BswM\\_EcuM\\_RequestedState](#page-47-0) . . . . . . . . . . . . . . . . . 48 [8.3.12 BswM\\_EthIf\\_PortGroupLinkStateChg](#page-48-0) . . . . . . . . . . . . . 49 [8.3.13 BswM\\_EthSM\\_CurrentState](#page-49-0) . . . . . . . . . . . . . . . . . . 50 [8.3.14 BswM\\_FrSM\\_CurrentState](#page-49-1) . . . . . . . . . . . . . . . . . . . 50 [8.3.15 BswM\\_GetVersionInfo](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.16 BswM\\_Init](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.17 BswM\\_J1939DcmBroadcastStatus](#page-51-0) . . . . . . . . . . . . . . . 52 [8.3.18 BswM\\_J1939Nm\\_StateChangeNotification](#page-52-0) . . . . . . . . . . 53 [8.3.19 BswM\\_LinSM\\_CurrentSchedule](#page-53-0) . . . . . . . . . . . . . . . . 54 [8.3.20 BswM\\_LinSM\\_CurrentState](#page-53-1) . . . . . . . . . . . . . . . . . . 54

[8.3.21 BswM\\_LinTp\\_RequestMode](#page-54-0) . . . . . . . . . . . . . . . . . . 55 [8.3.22 BswM\\_Nm\\_CarWakeUpIndication](#page-55-0) . . . . . . . . . . . . . . . 56 [8.3.23 BswM\\_Nm\\_StateChangeNotification](#page-55-1) . . . . . . . . . . . . . . 56 [8.3.24 BswM\\_NvM\\_CurrentBlockMode](#page-56-0) . . . . . . . . . . . . . . . . 57 [8.3.25 BswM\\_NvM\\_CurrentJobMode](#page-56-1) . . . . . . . . . . . . . . . . . 57 [8.3.26 BswM\\_RequestMode](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . 58 [8.3.27 BswM\\_Sd\\_ClientServiceCurrentState](#page-58-0) . . . . . . . . . . . . . 59 [8.3.28 BswM\\_Sd\\_ConsumedEventGroupCurrentState](#page-59-0) . . . . . . . . 60 [8.3.29 BswM\\_Sd\\_EventHandlerCurrentState](#page-59-1) . . . . . . . . . . . . . 60 [8.3.30 BswM\\_SoAd\\_SoConModeChg](#page-60-0) . . . . . . . . . . . . . . . . . 61 [8.3.31 BswM\\_WdgM\\_RequestPartitionReset](#page-61-0) . . . . . . . . . . . . . 62 [8.4 Call-back notifications](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.5 Scheduled functions](#page-61-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.5.1 BswM\\_MainFunction](#page-61-3) . . . . . . . . . . . . . . . . . . . . . . 62 [8.6 Expected Interfaces](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.6.1 Mandatory Interfaces](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . 63 [8.6.2 Optional Interfaces](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.7 Service Interfaces](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.7.1 Scope of this Chapter](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . 66 [8.7.2 Ports](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.7.2.1 BswM\\_modeNotificationPort](#page-65-3) . . . . . . . . . . . . . . 66 [8.7.2.2 BswM\\_modeRequestPort](#page-66-0) . . . . . . . . . . . . . . . 67 [8.7.2.3 BswM\\_modeSwitchPort](#page-66-1) . . . . . . . . . . . . . . . . 67

[8.8 API to Request Port Mappings](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . 68

[9.1 Deferred operation of BswM](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . 69 [9.2 Immediate operation of BswM](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . 70

[10.1 How to read this chapter](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.2 Containers and configuration parameters](#page-70-0) . . . . . . . . . . . . . . . . . 71 [10.2.1 BswM](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [10.2.2 BswMConfig](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [10.2.3 BswMArbitration](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2.4 BswMLogicalExpression](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [10.2.5 BswMModeCondition](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . 75 [10.2.6 BswMConditionValue](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . 77 [10.2.7 BswMBswMode](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.2.8 BswMModeDeclaration](#page-77-0) . . . . . . . . . . . . . . . . . . . . . 78 [10.2.9 BswMEventRequestPort](#page-77-1) . . . . . . . . . . . . . . . . . . . . 78 [10.2.10 BswMModeRequestPort](#page-78-0) . . . . . . . . . . . . . . . . . . . . . 79 [10.2.11 BswMModeInitValue](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . 81 [10.2.12 BswMCompuScaleModeValue](#page-80-1) . . . . . . . . . . . . . . . . . 81 [10.2.13 BswMEventRequestSource](#page-81-0) . . . . . . . . . . . . . . . . . . . 82 [10.2.14 BswMModeRequestSource](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [10.2.15 BswMBswModeNotification](#page-84-0) . . . . . . . . . . . . . . . . . . . 85

[9 Sequence diagrams](#page-68-0) 69

[10 Configuration specification](#page-69-1) 70

8 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

[10.2.16 BswMCanSMIndication](#page-84-1) . . . . . . . . . . . . . . . . . . . . . 85 [10.2.17 BswMComMIndication](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . 86 [10.2.18 BswMComMInitiateReset](#page-86-0) . . . . . . . . . . . . . . . . . . . . 87 [10.2.19 BswMComMPncRequest](#page-86-1) . . . . . . . . . . . . . . . . . . . . 87 [10.2.20 BswMDcmApplicationUpdatedIndication](#page-86-2) . . . . . . . . . . . . 87 [10.2.21 BswMDcmComModeRequest](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [10.2.22 BswMEcuMIndication](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . 88 [10.2.23 BswMEcuMRUNRequestIndication](#page-88-0) . . . . . . . . . . . . . . . 89 [10.2.24 BswMEcuMWakeupSource](#page-88-1) . . . . . . . . . . . . . . . . . . . 89 [10.2.25 BswMEthIfPortGroupLinkStateChg](#page-89-0) . . . . . . . . . . . . . . . 90 [10.2.26 BswMEthSMIndication](#page-89-1) . . . . . . . . . . . . . . . . . . . . . 90 [10.2.27 BswMFrSMIndication](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . 91 [10.2.28 BswMGenericRequest](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.29 BswMJ1939DcmBroadcastStatus](#page-91-1) . . . . . . . . . . . . . . . 92 [10.2.30 BswMJ1939NmIndication](#page-92-0) . . . . . . . . . . . . . . . . . . . . 93 [10.2.31 BswMLinSMIndication](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . 94 [10.2.32 BswMLinScheduleIndication](#page-93-1) . . . . . . . . . . . . . . . . . . 94 [10.2.33 BswMLinTpModeRequest](#page-94-0) . . . . . . . . . . . . . . . . . . . . 95 [10.2.34 BswMModeSwitchErrorEvent](#page-95-0) . . . . . . . . . . . . . . . . . . 96 [10.2.35 BswMNmCarWakeUpIndication](#page-96-0) . . . . . . . . . . . . . . . . 97 [10.2.36 BswMNmStateChangeNotification](#page-96-1) . . . . . . . . . . . . . . . 97 [10.2.37 BswMNvMJobModeIndication](#page-97-0) . . . . . . . . . . . . . . . . . 98 [10.2.38 BswMNvMRequest](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . 99 [10.2.39 BswMPartitionRestarted](#page-98-1) . . . . . . . . . . . . . . . . . . . . . 99 [10.2.40 BswMSdClientServiceCurrentState](#page-99-0) . . . . . . . . . . . . . . 100 [10.2.41 BswMSdConsumedEventGroupCurrentState](#page-99-1) . . . . . . . . . 100 [10.2.42 BswMSdEventHandlerCurrentState](#page-100-0) . . . . . . . . . . . . . . 101 [10.2.43 BswMSoAdSoConModeChg](#page-100-1) . . . . . . . . . . . . . . . . . . 101 [10.2.44 BswMSwcModeNotification](#page-101-0) . . . . . . . . . . . . . . . . . . . 102 [10.2.45 BswMSwcModeRequest](#page-102-0) . . . . . . . . . . . . . . . . . . . . 103 [10.2.46 BswMSwitchAckNotification](#page-102-1) . . . . . . . . . . . . . . . . . . . 103 [10.2.47 BswMTimer](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.48 BswMWdgMRequestPartitionReset](#page-104-0) . . . . . . . . . . . . . . 105 [10.2.49 BswMRule](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2.50 BswMDataTypeMappingSets](#page-107-0) . . . . . . . . . . . . . . . . . . 108 [10.2.51 BswMModeControl](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . 108 [10.2.52 BswMAction](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [10.2.53 BswMAvailableActions](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . 110 [10.2.54 BswMClearEventRequest](#page-111-0) . . . . . . . . . . . . . . . . . . . . 112 [10.2.55 BswMComMAllowCom](#page-112-0) . . . . . . . . . . . . . . . . . . . . . 113 [10.2.56 BswMComMModeLimitation](#page-113-0) . . . . . . . . . . . . . . . . . . 114 [10.2.57 BswMComMModeSwitch](#page-114-0) . . . . . . . . . . . . . . . . . . . . 115 [10.2.58 BswMCoreHaltMode](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . 116 [10.2.59 BswMDeadlineMonitoringControl](#page-116-0) . . . . . . . . . . . . . . . . 117 [10.2.60 BswMEcuMDriverInitListBswM](#page-118-0) . . . . . . . . . . . . . . . . . 119 [10.2.61 BswMEcuMGoDownHaltPoll](#page-118-1) . . . . . . . . . . . . . . . . . . 119

9 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

[10.2.62 BswMEcuMSelectShutdownTarget](#page-119-0) . . . . . . . . . . . . . . . 120 [10.2.63 BswMEcuMStateSwitch](#page-121-0) . . . . . . . . . . . . . . . . . . . . . 122 [10.2.64 BswMEthIfStartAllPorts](#page-121-1) . . . . . . . . . . . . . . . . . . . . . 122 [10.2.65 BswMEthIfSwitchPortGroupRequestMode](#page-122-0) . . . . . . . . . . . 123 [10.2.66 BswMFrSMAllSlots](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2.67 BswMJ1939DcmStateSwitch](#page-123-1) . . . . . . . . . . . . . . . . . . 124 [10.2.68 BswMJ1939RmStateSwitch](#page-125-0) . . . . . . . . . . . . . . . . . . . 126 [10.2.69 BswMLinScheduleSwitch](#page-126-0) . . . . . . . . . . . . . . . . . . . . 127 [10.2.70 BswMNMControl](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . 128 [10.2.71 BswMPduGroupSwitch](#page-128-0) . . . . . . . . . . . . . . . . . . . . . 129 [10.2.72 BswMPduRouterControl](#page-130-0) . . . . . . . . . . . . . . . . . . . . . 131 [10.2.73 BswMRteModeRequest](#page-132-0) . . . . . . . . . . . . . . . . . . . . . 133 [10.2.74 BswMRteStart](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [10.2.75 BswMRteStop](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [10.2.76 BswMRteSwitch](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.2.77 BswMSchMSwitch](#page-134-1) . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.2.78 BswMSdClientServiceModeRequest](#page-135-0) . . . . . . . . . . . . . . 136 [10.2.79 BswMSdConsumedEventGroupModeRequest](#page-136-0) . . . . . . . . 137 [10.2.80 BswMSdServerServiceModeRequest](#page-137-0) . . . . . . . . . . . . . 138 [10.2.81 BswMSdServiceGroupSwitch](#page-138-0) . . . . . . . . . . . . . . . . . . 139 [10.2.82 BswMSwitchIPduMode](#page-140-0) . . . . . . . . . . . . . . . . . . . . . 141 [10.2.83 BswMTimerControl](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . 142 [10.2.84 BswMTriggerIPduSend](#page-142-0) . . . . . . . . . . . . . . . . . . . . . 143 [10.2.85 BswMUserCallout](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . 144 [10.2.86 BswMActionList](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . 145 [10.2.87 BswMActionListItem](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . 146 [10.2.88 BswMRteModeRequestPort](#page-147-0) . . . . . . . . . . . . . . . . . . . 148 [10.2.89 BswMSwitchPort](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . . 149 [10.2.90 BswMGeneral](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2.91 BswMUserIncludeFiles](#page-157-0) . . . . . . . . . . . . . . . . . . . . . 158 [10.3 Published Information](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 158

[A Not applicable requirements](#page-158-0) 159

10 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-10-0"></span>**1 Introduction and functional overview**

Basic Software module BSW Mode Manager (BswM).

<span id="page-10-1"></span>**2 Acronyms and abbreviations**

BSWMD Basic Software Module Description

SWCD Software Component Description

<span id="page-10-4"></span>[1] General Specification of Basic Software Modules

AUTOSAR\_EXP\_ModeManagementGuide

<span id="page-10-8"></span>[5] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager

<span id="page-10-6"></span>[3] General Requirements on Basic Software Modules

<span id="page-10-3"></span>**3.1 Input documents & related standards and norms**

Dem Diagnostic Event Manager Det Default Error Tracer ECU Electronic Control Unit RTE Real Time Environment SWC / SW-C Software Component

**Abbreviation / Acronym Description** BSW Basic Software BswM BSW Mode Manager

CDD Complex Driver

<span id="page-10-2"></span>**3 Related documentation**

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-10-9"></span>[6] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-10-7"></span>[4] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement

<span id="page-10-5"></span>[2] Guide to Mode Management

This specification specifies the functionality, API and the configuration of the AUTOSAR

The BSW Mode Manager is the module that implements the part of the Vehicle Mode Management and Application Mode Management concept that resides in the BSW. Its responsibility is to arbitrate mode requests from application layer SW-Cs or other BSW modules based on simple rules, and perform actions based on the arbitration result.

**Table 2.1: Table of acronyms and abbreviations**

11 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

AUTOSAR provides a General Specification on Basic Software modules (see [\[1\]](#page-10-4)),

Thus, the specification [\[1\]](#page-10-4) shall be considered as additional and required specification

Information regarding the configuration and usage of the BSW Mode Manager is found

Maximum one instance of the BSW Mode Manager may be used within a partition.

The BSW Mode Manager has interfaces to many of the BSW Modules in the AUTOSAR architecture. The majority of these interfaces are however optional and are used based

The dependencies listed in this chapter are intended to give an overview of some possible interactions between the BswM and other modules. The interactions and modules

The BswM receives mode requests from the SW-Cs via the RTE. Mode Switch Notifi-

12 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

listed herein should not be considered an exhaustive list of all possibilities.

<span id="page-11-0"></span>**3.2 Related specification**

for BSW Mode Manager.

<span id="page-11-2"></span>**4.1 Limitations**

on the needs of each ECU.

<span id="page-11-5"></span>**5.1 RTE**

which is also valid for BSW Mode Manager.

in the auxillary document: Guide to Mode Management [\[2\]](#page-10-5)

The BSW Mode Manager is applicable to all car domains.

<span id="page-11-4"></span>**5 Dependencies to other modules**

cations are also propagated to the SW-Cs via the RTE.

<span id="page-11-1"></span>**4 Constraints and assumptions**

<span id="page-11-3"></span>**4.2 Applicability to car domains**

EcuM Flex can indicate the state of its wakeup sources to BswM. When ECU Mode Handling is used, BswM can set the state of EcuM - Flex and receives status of certain

The WdgM may request partition reset related actions from the BswM via the [BswM\\_-](#page-61-4) [WdgM\\_RequestPartitionReset](#page-61-4) API. The configuration for the WdgM partition reset request is accomplished via the BswMWdgMRequestPartitionReset mode request

Mode Switch Indications originating from the ComM go through the BswM for further

The BswM can request communication modes at the ComM by means of ComMUsers.

The handling of I-PDU Groups in COM is performed by the BswM. As a part of I-PDU group start/stop, it is possible to have the included signal values reset to their

BswM handles the enabling and disabling of deadline monitoring of signals in COM.

The BswM can enable and disable routing groups of I-PDUs in the PDU router.

Mode Switch Indications originating from the CanSM go through the BswM for further

13 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-12-0"></span>**5.2 EcuM - Flex**

<span id="page-12-1"></span>**5.3 WdgM**

<span id="page-12-2"></span>**5.4 ComM**

<span id="page-12-3"></span>**5.5 COM**

<span id="page-12-4"></span>**5.6 PduR**

<span id="page-12-5"></span>**5.7 CanSM**

propagation to the SW-Cs.

source.

(This chapter is OBSOLETE)

propagation to the SW-Cs.

corresponding initialization values.

BswM can also trigger transmission of an I-PDU.

modes based on the RUN Request Protocol.

BswM coordinates switching of LIN Schedule Tables in the LinSM with starting and

Mode Switch Indications originating from the LinSM go through the BswM for further

The LIN Transport Protocol that is a part of LinIf requests modes from BswM to make

Mode Switch Indications originating from the FrSM go through the BswM for further

The usage of "Single Slot Mode" on FlexRay is controlled by the FrSM by request of BswM. The send capability of the FlexRay stack can be controlled by the BswM via

Mode Switch Indications originating from the EthSM go through the BswM for further

The DCM performs mode requests to the BswM based on the diagnostic requests it

Example: DCM can request "Disable Normal Communication". During this mode BswM

The J1939Dcm reports communication state changes to the BswM for further propagation to the SW-Cs. BswM changes states of J1939Dcm via J1939Dcm\_SetState.

14 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

sure that the correct LIN Schedule Table is active during LinTp operation.

stopping of the corresponding I-PDU groups in COM.

FrSM by calling the API FrSM\_SetEcuPassive.

will turn off the corresponding I-PDU groups and NM PDUs.

<span id="page-13-0"></span>**5.8 LinSM**

<span id="page-13-1"></span>**5.9 LinTp**

<span id="page-13-2"></span>**5.10 FrSM**

<span id="page-13-3"></span>**5.11 EthSM**

<span id="page-13-4"></span>**5.12 DCM**

<span id="page-13-5"></span>**5.13 J1939Dcm**

receives.

propagation to the SW-Cs.

propagation to the SW-Cs.

propagation to the SW-Cs.

The J1939Nm provides a state indication via [BswM\\_J1939Nm\\_StateChangeNoti-](#page-52-1)

BswM will use the Nm\_EnableCommunication and Nm\_DisableCommunication

Example: In "Disable Normal Communication" mode, the BswM needs to disable NM

The NvM module reports the state of its blocks to the BswM via "integration code" registered as NvM callbacks. BswM has actions causing the NvM to read and write all

The BswM receives status indications from Sd via several exported APIs (see chapter [8.3](#page-41-0) for examples). These status indications from Sd can be configured as [BswMMod-](#page-82-1)

The BswM may use interfaces in AUTOSAR BSW modules that are not explicitly de-

15 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

The Nm uses [BswM\\_Nm\\_CarWakeUpIndication](#page-55-2) to indicate a CarWakeup.

The features of OS that are required by BswM, are implementation specific.

BswM changes states of J1939Rm via J1939Rm\_SetState.

to control the NM communication based on the current mode.

communication on the corresponding NM channel.

blocks during startup and shutdown.

<span id="page-14-0"></span>**5.14 J1939Nm**

<span id="page-14-1"></span>**5.15 J1939Rm**

<span id="page-14-2"></span>**5.16 NM Interface**

<span id="page-14-3"></span>**5.17 NvM**

<span id="page-14-4"></span>**5.18 OS**

<span id="page-14-5"></span>**5.19 Sd**

[eRequestSource](#page-82-1)s.

<span id="page-14-6"></span>**5.20 File structure**

fined within this specification.

[fication](#page-52-1).

[\[SWS\\_BswM\\_00002\]](#page-50-3) [\[SWS\\_BswM\\_00043\]](#page-51-1) [\[SWS\\_BswM\\_00044\]](#page-51-2) [\[SWS\\_BswM\\_00261\]](#page-30-1)

[\[SWS\\_BswM\\_00240\]](#page-32-4) [\[SWS\\_BswM\\_00242\]](#page-73-0) [\[SWS\\_BswM\\_00243\]](#page-74-1) [\[SWS\\_BswM\\_00256\]](#page-76-2)

[\[SWS\\_BswM\\_00001\]](#page-38-3) [\[SWS\\_BswM\\_00237\]](#page-38-4)

[\[SWS\\_BswM\\_00045\]](#page-51-3) [\[SWS\\_BswM\\_00089\]](#page-58-1) [\[SWS\\_BswM\\_00090\]](#page-58-2) [\[SWS\\_BswM\\_00091\]](#page-42-2) [\[SWS\\_BswM\\_00093\]](#page-45-1) [\[SWS\\_BswM\\_00095\]](#page-42-3) [\[SWS\\_BswM\\_00097\]](#page-49-2) [\[SWS\\_BswM\\_00099\]](#page-50-4) [\[SWS\\_BswM\\_00101\]](#page-54-1) [\[SWS\\_BswM\\_00103\]](#page-46-2) [\[SWS\\_BswM\\_00110\]](#page-56-2) [\[SWS\\_BswM\\_00113\]](#page-54-2) [\[SWS\\_BswM\\_00133\]](#page-47-1) [\[SWS\\_BswM\\_00150\]](#page-43-1) [\[SWS\\_BswM\\_00154\]](#page-57-1) [\[SWS\\_BswM\\_00206\]](#page-58-3) [\[SWS\\_BswM\\_00209\]](#page-59-2) [\[SWS\\_BswM\\_00212\]](#page-60-1) [\[SWS\\_BswM\\_00228\]](#page-48-1) [\[SWS\\_BswM\\_00229\]](#page-48-2)

[\[SWS\\_BswM\\_00119\]](#page-45-2) [\[SWS\\_BswM\\_00120\]](#page-46-3)

[\[SWS\\_BswM\\_00007\]](#page-62-3) [\[SWS\\_BswM\\_00008\]](#page-62-4)

[\[SWS\\_BswM\\_CONSTR\\_00001\]](#page-28-1) [\[SWS\\_BswM\\_CONSTR\\_00002\]](#page-81-1)

[\[SWS\\_BswM\\_00003\]](#page-50-2)

[\[SWS\\_BswM\\_09999\]](#page-158-1)

[\[SWS\\_BswM\\_00279\]](#page-156-0)

[\[SWS\\_BswM\\_00268\]](#page-48-3)

[\[SWS\\_BswM\\_09999\]](#page-158-1)

[\[SWS\\_BswM\\_09999\]](#page-158-1)

[\[SWS\\_BswM\\_00002\]](#page-50-3)

[\[SWS\\_BswM\\_00002\]](#page-50-3)

[\[SWS\\_BswM\\_09999\]](#page-158-1)

[\[SWS\\_BswM\\_09999\]](#page-158-1)

The following tables reference the requirements specified in [\[3\]](#page-10-6) and [\[4\]](#page-10-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

version and identification information

Modules shall provide configuration rules and constraints to enable

shall provide information about their dependency from faults, signal qualities, driver demands

Modules shall only import the necessary information

<span id="page-15-5"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_BswM\\_00041\]](#page-39-2)

Modules shall check passed API

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

<span id="page-15-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_BswM\\_00230\]](#page-31-4)

multiple sets of parameters after code has been loaded and started

5

16 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

separate segment and shall be loaded after the code

parameters for validity

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-8"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-15-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

plausibility checks

<span id="page-15-1"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-15-12"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-15-4"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-15-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-15-7"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-15-15"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-15-9"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

they require

<span id="page-15-13"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located in a

<span id="page-15-14"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-15-10"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-15-11"></span>**[SRS\_BSW\_00384]** The Basic Software Module

[\[SWS\\_BswM\\_00002\]](#page-50-3) [\[SWS\\_BswM\\_00042\]](#page-40-2)

[\[SWS\\_BswM\\_00002\]](#page-50-3) [\[SWS\\_BswM\\_09999\]](#page-158-1)

[\[SWS\\_BswM\\_00077\]](#page-57-2) [\[SWS\\_BswM\\_00078\]](#page-42-4) [\[SWS\\_BswM\\_00079\]](#page-45-3) [\[SWS\\_BswM\\_00080\]](#page-41-3) [\[SWS\\_BswM\\_00081\]](#page-49-3) [\[SWS\\_BswM\\_00082\]](#page-50-5) [\[SWS\\_BswM\\_00083\]](#page-54-3) [\[SWS\\_BswM\\_00084\]](#page-46-4) [\[SWS\\_BswM\\_00086\]](#page-53-2) [\[SWS\\_BswM\\_00109\]](#page-56-3) [\[SWS\\_BswM\\_00112\]](#page-54-4) [\[SWS\\_BswM\\_00132\]](#page-47-2) [\[SWS\\_BswM\\_00134\]](#page-61-5) [\[SWS\\_BswM\\_00149\]](#page-43-2) [\[SWS\\_BswM\\_00153\]](#page-57-3) [\[SWS\\_BswM\\_00159\]](#page-44-2) [\[SWS\\_BswM\\_00205\]](#page-58-4) [\[SWS\\_BswM\\_00208\]](#page-59-3) [\[SWS\\_BswM\\_00211\]](#page-60-2) [\[SWS\\_BswM\\_00227\]](#page-47-3) [\[SWS\\_BswM\\_00266\]](#page-66-2) [\[SWS\\_BswM\\_00267\]](#page-48-4)

[\[SWS\\_BswM\\_00213\]](#page-39-3)

[\[SWS\\_BswM\\_00003\]](#page-50-2)

[\[SWS\\_BswM\\_09999\]](#page-158-1)

[\[SWS\\_BswM\\_00002\]](#page-50-3)

[\[SWS\\_BswM\\_00053\]](#page-61-6)

[\[SWS\\_BswM\\_00216\]](#page-40-4)

[\[SWS\\_BswM\\_00118\]](#page-51-4)

[\[SWS\\_BswM\\_91004\]](#page-47-4)

[\[SWS\\_BswM\\_00038\]](#page-29-2)

[\[SWS\\_BswM\\_00038\]](#page-29-2)

[\[SWS\\_BswM\\_00213\]](#page-39-3) [\[SWS\\_BswM\\_00214\]](#page-40-3)

[\[SWS\\_BswM\\_00010\]](#page-21-1) [\[SWS\\_BswM\\_00012\]](#page-21-2) [\[SWS\\_BswM\\_00015\]](#page-26-1) [\[SWS\\_BswM\\_00016\]](#page-26-2) [\[SWS\\_BswM\\_00062\]](#page-27-0) [\[SWS\\_BswM\\_00067\]](#page-27-1) [\[SWS\\_BswM\\_00223\]](#page-27-2) [\[SWS\\_BswM\\_00252\]](#page-20-1) [\[SWS\\_BswM\\_00253\]](#page-20-2) [\[SWS\\_BswM\\_00256\]](#page-76-2)

[\[SWS\\_BswM\\_00017\]](#page-27-3) [\[SWS\\_BswM\\_00018\]](#page-27-4) [\[SWS\\_BswM\\_00019\]](#page-27-5) [\[SWS\\_BswM\\_00037\]](#page-27-6) [\[SWS\\_BswM\\_00054\]](#page-29-3) [\[SWS\\_BswM\\_00055\]](#page-29-4) [\[SWS\\_BswM\\_00062\]](#page-27-0) [\[SWS\\_BswM\\_00067\]](#page-27-1) [\[SWS\\_BswM\\_00147\]](#page-21-3) [\[SWS\\_BswM\\_00223\]](#page-27-2) [\[SWS\\_BswM\\_00271\]](#page-133-2) [\[SWS\\_BswM\\_00272\]](#page-133-3)

[\[SWS\\_BswM\\_CONSTR\\_00001\]](#page-28-1)

4

**Requirement Description Satisfied by**

post-build configuration

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

configuration structure as single

template shall provide means to model the defined trigger conditions

<span id="page-16-4"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_BswM\\_00238\]](#page-31-5) [\[SWS\\_BswM\\_00239\]](#page-32-5)

of schedulable objects

called by BswM or EcuM

state shall be provided

A configurable Set of Mode dependent enabled and concomitant disabled IPDU groups shall be

Communication'

supported

configurable

Requesting and releasing the RUN

The BSW Mode Manager [\[5\]](#page-10-8) shall support the 'disable normal

The rules of the mode arbitration shall be pre-compile and post-build

The lists of mode transition specific actions shall be pre-compile and post-build configurable

5

17 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-16-5"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-16-10"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-16-7"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-16-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-16-14"></span>**[SRS\_BSW\_00409]** All production code error ID symbols

<span id="page-16-11"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-16-6"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-16-12"></span>**[SRS\_BSW\_00467]** The init / deinit services shall only be

<span id="page-16-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-16-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-16-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-16-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-16-1"></span>**[SRS\_ModeMgm\_-**

**09116]**

**09174]**

**09175]**

**09177]**

**09178]**

<span id="page-16-13"></span>**[SRS\_BSW\_00425]** The BSW module description

implementation

[\[SWS\\_BswM\\_00046\]](#page-57-4) [\[SWS\\_BswM\\_00064\]](#page-23-2) [\[SWS\\_BswM\\_00201\]](#page-66-3) [\[SWS\\_BswM\\_00203\]](#page-23-3)

[\[SWS\\_BswM\\_00009\]](#page-20-3) [\[SWS\\_BswM\\_00011\]](#page-28-2) [\[SWS\\_BswM\\_00013\]](#page-21-4) [\[SWS\\_BswM\\_00014\]](#page-22-0) [\[SWS\\_BswM\\_00023\]](#page-28-3) [\[SWS\\_BswM\\_00035\]](#page-20-4) [\[SWS\\_BswM\\_00059\]](#page-21-5) [\[SWS\\_BswM\\_00060\]](#page-22-1) [\[SWS\\_BswM\\_00061\]](#page-21-6) [\[SWS\\_BswM\\_00064\]](#page-23-2) [\[SWS\\_BswM\\_00066\]](#page-29-5) [\[SWS\\_BswM\\_00068\]](#page-22-2) [\[SWS\\_BswM\\_00069\]](#page-22-3) [\[SWS\\_BswM\\_00075\]](#page-62-5) [\[SWS\\_BswM\\_00115\]](#page-28-4) [\[SWS\\_BswM\\_00116\]](#page-28-5) [\[SWS\\_BswM\\_00117\]](#page-21-7) [\[SWS\\_BswM\\_00189\]](#page-21-8) [\[SWS\\_BswM\\_00200\]](#page-65-4) [\[SWS\\_BswM\\_00203\]](#page-23-3) [\[SWS\\_BswM\\_00220\]](#page-30-2) [\[SWS\\_BswM\\_00241\]](#page-23-4) [\[SWS\\_BswM\\_00244\]](#page-74-2) [\[SWS\\_BswM\\_00245\]](#page-74-3) [\[SWS\\_BswM\\_00246\]](#page-74-4) [\[SWS\\_BswM\\_00247\]](#page-74-5) [\[SWS\\_BswM\\_00248\]](#page-74-6) [\[SWS\\_BswM\\_00252\]](#page-20-1) [\[SWS\\_BswM\\_00253\]](#page-20-2) [\[SWS\\_BswM\\_00254\]](#page-20-5) [\[SWS\\_BswM\\_00255\]](#page-20-6) [\[SWS\\_BswM\\_00257\]](#page-22-4) [\[SWS\\_BswM\\_00258\]](#page-22-5) [\[SWS\\_BswM\\_00262\]](#page-30-3) [\[SWS\\_BswM\\_00263\]](#page-30-4) [\[SWS\\_BswM\\_00264\]](#page-30-5) [\[SWS\\_BswM\\_00265\]](#page-30-6) [\[SWS\\_BswM\\_00269\]](#page-118-2)

[\[SWS\\_BswM\\_00038\]](#page-29-2) [\[SWS\\_BswM\\_00202\]](#page-66-4)

[\[SWS\\_BswM\\_00046\]](#page-57-4) [\[SWS\\_BswM\\_00047\]](#page-42-5) [\[SWS\\_BswM\\_00048\]](#page-44-3) [\[SWS\\_BswM\\_00049\]](#page-41-4) [\[SWS\\_BswM\\_00050\]](#page-49-4) [\[SWS\\_BswM\\_00051\]](#page-49-5) [\[SWS\\_BswM\\_00052\]](#page-53-3) [\[SWS\\_BswM\\_00058\]](#page-53-4) [\[SWS\\_BswM\\_00064\]](#page-23-2) [\[SWS\\_BswM\\_00104\]](#page-56-4) [\[SWS\\_BswM\\_00131\]](#page-46-5) [\[SWS\\_BswM\\_00148\]](#page-42-6) [\[SWS\\_BswM\\_00152\]](#page-56-5) [\[SWS\\_BswM\\_00156\]](#page-54-5) [\[SWS\\_BswM\\_00157\]](#page-61-7) [\[SWS\\_BswM\\_00158\]](#page-44-4) [\[SWS\\_BswM\\_00165\]](#page-51-5) [\[SWS\\_BswM\\_00193\]](#page-41-5) [\[SWS\\_BswM\\_00194\]](#page-52-2) [\[SWS\\_BswM\\_00203\]](#page-23-3) [\[SWS\\_BswM\\_00204\]](#page-58-5) [\[SWS\\_BswM\\_00207\]](#page-59-4) [\[SWS\\_BswM\\_00210\]](#page-59-5) [\[SWS\\_BswM\\_00214\]](#page-40-3) [\[SWS\\_BswM\\_00216\]](#page-40-4) [\[SWS\\_BswM\\_00217\]](#page-43-3) [\[SWS\\_BswM\\_00235\]](#page-55-3) [\[SWS\\_BswM\\_00249\]](#page-52-3) [\[SWS\\_BswM\\_00250\]](#page-92-1) [\[SWS\\_BswM\\_00283\]](#page-67-1) [\[SWS\\_BswM\\_91001\]](#page-48-5) [\[SWS\\_BswM\\_91003\]](#page-46-6)

[\[SWS\\_BswM\\_00039\]](#page-29-6) [\[SWS\\_BswM\\_00040\]](#page-29-7)

[\[SWS\\_BswM\\_00011\]](#page-28-2) [\[SWS\\_BswM\\_00023\]](#page-28-3) [\[SWS\\_BswM\\_00066\]](#page-29-5) [\[SWS\\_BswM\\_00260\]](#page-28-6)

[\[SWS\\_BswM\\_00259\]](#page-96-2)

[\[SWS\\_BswM\\_00251\]](#page-23-5)

[\[SWS\\_BswM\\_00038\]](#page-29-2)

[\[SWS\\_BswM\\_91004\]](#page-47-4)

[\[SWS\\_BswM\\_00148\]](#page-42-6)

[\[SWS\\_BswM\\_00236\]](#page-102-2)

4

**Requirement Description Satisfied by**

Requests of SW-C's

The BSW Mode Manager [\[5\]](#page-10-8) shall provide an Interface to allow Mode

The BSW Mode Manager [\[5\]](#page-10-8) shall evaluate the current mode requests

The BSW Mode Manager [\[5\]](#page-10-8) shall propagate a performed mode change

The mode manager shall be able to use a COM interface to activate, respectively deactivate, I-PDU groups

The BSW Mode Manager [\[5\]](#page-10-8) shall provide an Interface to allow Mode Requests of BSW Modules

The mode manager shall be able to make generic, configured callouts of void functions to other BSW modules

All actions shall only be performed on

ComM shall notify BswM of any PNC communication state change

**Table 6.1: RequirementsTracing**

18 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

mode change

Configurable Mode Activation initiated Reset of Signals to Initial Values shall be supported

to all local SW-Cs

<span id="page-17-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-17-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-17-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-17-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-17-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-17-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-17-7"></span>**[SRS\_ModeMgm\_-**

<span id="page-17-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-17-8"></span>**[SRS\_ModeMgm\_-**

**09229]**

**09230]**

**09240]**

**09182]**

**09183]**

**09184]**

**09228]**

**09179]**

**09180]**

This chapter specifies the functional behavior of the BSW Mode Manager. The operation of the BSW Mode Manager basic functionality can be described as two different

The Mode Arbitration part initiates mode switches resulting from rule-based arbitration of mode requests and mode indications received from SW-Cs or other BSW modules.

The Mode Control part performs the mode switches by execution of action lists con-

The BswM should be seen as a mode management framework module in which be-

There may be different ways of implementing the BswM, such as generation of the complete BswM based on the configuration, or as a rule interpreter that parses an

However, this specification does not intend to specify any implementation details of the BSW Mode Manager. Hence, any examples stated in this document describing design

The Mode Arbitration performed by the BswM is simple and rule-based. The rules used for mode arbitration are specified in the configuration of the BSW Mode Manager

The rules are composed of trivial Boolean expressions and the mode arbitration is thus

In order to know what action lists to execute, the BswM is required to detect changes in mode arbitration results from previous rule evaluation. How this is done, and the memory needed to store results, is implementation specific and not described in this

A rule is a logical expression that is composed of a set of mode request conditions. The rules are evaluated when the input mode requests and mode indications are changed, or during the execution of the BswM main function. The result of the evaluation (True or False) is used to decide about execution of the corresponding mode control Action

19 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

details should be treated as explanatory text and not as requirements.

<span id="page-18-0"></span>**7 Functional specification**

tasks: Mode Arbitration and Mode Control.

taining mode switch operations of other BSW modules.

havior is completely defined by its configuration.

encoded configuration at run time.

<span id="page-18-1"></span>**7.1 Mode Arbitration**

<span id="page-18-2"></span>**7.1.1 Arbitration Rules**

expected to have a low runtime impact.

module.

document.

List.

<span id="page-19-0"></span>**7.1.2 Mode Conditions and Logical Expressions.**

[10.2.](#page-70-0)

The logical expression that comprises a mode arbitration rule can use different operators such as AND, OR, XOR, NOT and NAND. Each term in the expression corresponds to a mode request condition. If the mode condition references a [BswMModeRequest-](#page-78-1)[Port](#page-78-1), the condition will verify if a requested or indicated mode is EQUAL or NOT\_ EQUAL to a certain mode. If the condition references a [BswMEventRequestPort](#page-78-2), the condition will verify if the request port is SET or CLEAR. [BswMEventRequest-](#page-78-2)[Port](#page-78-2) events requests differ from mode requests in that the requester sends no requested mode/value to the BswM and as such, there is no mode condition for the BswM to evaluate. Rather, there is only the reception of the event for the BswM to evaluate. When the requester sends/calls the event, then the [BswMEventRequestPort](#page-78-2) will be in a SET state. The BswM can then later place the [BswMEventRequestPort](#page-78-2) into a CLEAR state by executing a [BswMClearEventRequest](#page-111-1) action. An example rule with two conditions is shown in Figure [7.1.](#page-19-1) The rules and the set of available logical operations are defined as a part of the ECU configuration described in chapter

<span id="page-19-1"></span>**Figure 7.1: Pseudocode representation of an example rule with two conditions.**

20 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-20-1"></span>**[SWS\_BswM\_00252]** dWhen a [BswMModeCondition](#page-74-7) has [BswMConditionType](#page-75-0) =

• if the [BswMEventRequestPort](#page-78-2) is in a SET state, then the [BswMModeCondi-](#page-74-7)

• if the [BswMEventRequestPort](#page-78-2) is in a CLEAR state, then the [BswMModeCon-](#page-74-7)

<span id="page-20-2"></span>**[SWS\_BswM\_00253]** dWhen a [BswMModeCondition](#page-74-7) has [BswMConditionType](#page-75-0) =

• if the [BswMEventRequestPort](#page-78-2) is in a SET state, then the [BswMModeCondi-](#page-74-7)

• if the [BswMEventRequestPort](#page-78-2) is in a CLEAR state, then the [BswMModeCon-](#page-74-7)

<span id="page-20-5"></span>**[SWS\_BswM\_00254]** dWhen the BswM receives an event on a configured [BswMEven](#page-78-2)[tRequestPort](#page-78-2) (e.g. [BswM\\_ComM\\_InitiateReset](#page-43-4) is called by the ComM), the [BswMEventRequestPort](#page-78-2) shall be placed in a SET state.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

<span id="page-20-6"></span>**[SWS\_BswM\_00255]** dWhen a [BswMClearEventRequest](#page-111-1) action is executed on a [BswMEventRequestPort](#page-78-2), the [BswMEventRequestPort](#page-78-2) shall be placed in a

As mentioned above, the BswM accepts mode requests and mode indications as input for the mode arbitration. Mode requests normally originate from the application SW-Cs but may also originate from other BSW modules such as the DCM. Mode indications are always issued by other BSW modules, such as the different bus specific State Managers, the EcuM and the WdgM. In this document, the generic term mode arbitration

<span id="page-20-3"></span>**[SWS\_BswM\_00009]** dThe BswM shall perform mode arbitration based on incoming

<span id="page-20-4"></span>**[SWS\_BswM\_00035]** dThe BswM shall perform mode arbitration based on incoming

**[SWS\_BswM\_00278]** dThe BswM shall perform mode arbitration based on event re-

Note: All mode arbitration requests (requests and indications) are handled in the same way by the BswM. They are configured by selection of the corresponding mode condi-

21 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

request corresponds either to a mode indication or to a mode request.

tion type in the [BswMModeRequestSource](#page-82-1) configuration container.

BSWM\_EVENT\_IS\_CLEARED and references a [BswMEventRequestPort](#page-78-2):

BSWM\_EVENT\_IS\_SET and references a [BswMEventRequestPort](#page-78-2):

[tion](#page-74-7) shall evaluate to TRUE

[dition](#page-74-7) shall evaluate to FALSE

[tion](#page-74-7) shall evaluate to FALSE

[dition](#page-74-7) shall evaluate to TRUE

CLEAR state.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

<span id="page-20-0"></span>**7.1.3 Requirements of Mode Arbitration**

mode requests.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

mode indications.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

quests as well as the clearing of event requests.c*()*

c*[\(SRS\\_ModeMgm\\_09180,](#page-17-0) [SRS\\_ModeMgm\\_09177\)](#page-16-0)*

c*[\(SRS\\_ModeMgm\\_09180,](#page-17-0) [SRS\\_ModeMgm\\_09177\)](#page-16-0)*

<span id="page-21-1"></span>**[SWS\_BswM\_00010]** dThe BswM shall perform mode arbitration using configured

<span id="page-21-2"></span>**[SWS\_BswM\_00012]** dThe mode arbitration rules shall be configurable using the mod-

<span id="page-21-7"></span>**[SWS\_BswM\_00117]** dBswM is not allowed to use results of previous arbitration rule

Note: Requirement [\[SWS\\_BswM\\_00117\]](#page-21-7) exists to prohibit using the results of rule evaluations as the input to other rule evaluations. It is largely satisfied by the existing structure of the BswM Configuration containers, because the configurable inputs for

<span id="page-21-3"></span>**[SWS\_BswM\_00147]** dThe action(s) invoked as a result of evaluating a BswM arbitration rule may be called only in the context of an action list.c*[\(SRS\\_ModeMgm\\_09178\)](#page-16-1)*

<span id="page-21-8"></span>**[SWS\_BswM\_00189]** dThe BswM shall perform mode arbitration based on incoming

There are two different ways to schedule the processing of the mode arbitration. It is either done immediately within the context of a mode request/indication, or deferred

An 'immediate' request is executed in the context of the caller. It is the responsibility of the system integrator to ensure that execution of the action list does not jeopardize

Especially, if the caller runs (or may run) in interrupt context, the restrictions concerning

The difference between immediate and deferred operation is shown in the sequence

<span id="page-21-6"></span>**[SWS\_BswM\_00061]** dA mode arbitration rule may contain any combination of imme-

<span id="page-21-4"></span>**[SWS\_BswM\_00013]** dIt shall be possible to configure the BswM to execute the mode arbitration immediately upon a mode arbitration request. This is configured by setting the [BswMRequestProcessing](#page-79-0) configuration parameter (within the [BswMMod-](#page-78-1)

<span id="page-21-5"></span>**[SWS\_BswM\_00059]** dOnly the mode arbitration rules that use a specific immediate mode condition shall be evaluated by the BswM within the context of that specific mode

22 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

diate and deferred mode arbitration requests.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

[eRequestPort](#page-78-1) container) to BSWM\_IMMEDIATE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

evaluations as input for the logical expressions.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

logical expressions excludes the results of previous rule evaluations.

rules.c*[\(SRS\\_ModeMgm\\_09177\)](#page-16-0)*

ule configuration parameters.c*[\(SRS\\_ModeMgm\\_09177\)](#page-16-0)*

mode switch notifications.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

<span id="page-21-0"></span>**7.1.3.1 Immediate and Deferred Operation**

(cyclically) to the main function of the BswM.

usage of system functions in interrupt context apply.

request/indication.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

system performance or consistency.

diagrams in section [9.1](#page-68-1) and [9.2.](#page-69-0)

<span id="page-22-0"></span>**[SWS\_BswM\_00014]** dIt shall (also) be possible to defer the mode arbitration until the execution of the main function of the BswM. This is configured by setting the [BswM-](#page-79-0)[RequestProcessing](#page-79-0) configuration parameter (within the [BswMModeRequestPort](#page-78-1)

<span id="page-22-4"></span>**[SWS\_BswM\_00257]** dIt shall be possible to configure the BswM to execute the mode arbitration immediately when an event is set. This is configured by setting the [BswMEventRequestProcessing](#page-78-3) configuration parameter (within the [BswMEven-](#page-78-2)

<span id="page-22-5"></span>**[SWS\_BswM\_00258]** dIt shall (also) be possible to defer the mode arbitration until the execution of the main function of the BswM. This is configured by setting the [BswMEventRequestProcessing](#page-78-3) configuration parameter (within the [BswMEven-](#page-78-2)

<span id="page-22-1"></span>**[SWS\_BswM\_00060]** dAll rules that use at least one deferred mode condition shall be evaluated during every execution of the main function of BswM.c*[\(SRS\\_ModeMgm\\_-](#page-17-0)*

<span id="page-22-2"></span>**[SWS\_BswM\_00068]** dBswM shall postpone mode arbitration requests received during the processing of its main function until it is finished. Any such postponed IM-MEDIATE requests shall be processed directly before the BswM main function exits. Any such postponed DEFERRED requests shall be processed in the next subsequent

<span id="page-22-3"></span>**[SWS\_BswM\_00069]** dBswM shall postpone mode arbitration requests received during the processing of an IMMEDIATE request until it is finished. Any such postponed IMMEDIATE requests shall be processed directly after the processing of the original IMMEDIATE request. Any such postponed DEFERRED requests shall be processed

The BswM implementation can choose to use protection mechanisms (e.g. Exclusive Area) in order to guarantee that the execution of actions or of the BswM main function

Terminology clarification for port "updating": Any mode request port has an associated

**[SWS\_BswM\_00281]** dBswM shall update the value of an IMMEDIATE mode request port directly before the arbitration actually takes place and not when the mode request

**[SWS\_BswM\_00282]** dBswM shall update the value of a DEFERRED mode request

23 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

in the next subsequent BswM main function.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

value\state. Updating a port would mean changing its value\state.

does not get interrupted by any other task (for example a higher-priority task).

[tRequestPort](#page-78-2) container) to BSWM\_IMMEDIATE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

[tRequestPort](#page-78-2) container) to BSWM\_DEFERRED.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

container) to BSWM\_DEFERRED.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

BswM main function.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

port when the mode request port is triggered.c*()*

*[09180\)](#page-17-0)*

port is triggered.c*()*

<span id="page-23-0"></span>**7.1.4 Arbitration Behavior after Initialization**

for each [BswMModeRequestPort](#page-78-1) in the configuration.

by the configuration container [BswMModeInitValue](#page-80-2).

*[ModeMgm\\_09180\)](#page-17-0)*

<span id="page-23-1"></span>**7.2 Mode Control**

[7.2.4.](#page-29-0)

The behavior of the mode arbitration of BswM after initialization is controlled by the configuration container [BswMModeInitValue](#page-80-2). This parameter may be configured once

<span id="page-23-2"></span>**[SWS\_BswM\_00064]** dIf the container [BswMModeInitValue](#page-80-2) does not exist or the ModeRequest does not already have an initial value, the BswM shall treat the corresponding mode condition as undefined and not use it for mode arbitration until the corresponding mode arbitration request has been updated for the first time.c*[\(SRS\\_-](#page-17-1)*

<span id="page-23-4"></span>**[SWS\_BswM\_00241]** dBswM shall only arbitrate rules that do not contain any unde-

The initial value of each [BswMModeRequestPort](#page-78-1) after initialization may be controlled

<span id="page-23-3"></span>**[SWS\_BswM\_00203]** dIn case [BswMModeInitValue](#page-80-2) is defined the BswM shall initialize the corresponding [BswMModeRequestSource](#page-82-1) with either the [BswMBswMod](#page-80-3)[eInitValue](#page-80-3) or the [BswMCompuScaleModeValue](#page-80-4) while the BswM is initialized. The BswM shall reject configurations which contain both a [BswMBswModeInitValue](#page-80-3) and a [BswMCompuScaleModeValue](#page-80-4) for a single [BswMModeInitValue](#page-80-2). This initialization value shall be used for the arbitration rule until the corresponding mode arbitration request has been updated e.g. each call of [BswM\\_RequestMode](#page-57-5) shall update the GenericRequest mode.c*[\(SRS\\_ModeMgm\\_09179,](#page-17-1) [SRS\\_ModeMgm\\_09228,](#page-17-2) [SRS\\_-](#page-17-0)*

Note: the Rte and SchM modes always have an intial value (see [SRS\_Rte\_00116])

shall be initialized to a CLEAR state.c*[\(SRS\\_ModeMgm\\_09183\)](#page-17-3)*

2. Links to other action lists to be included in the execution.

The actions in an Action List can be of three types:

<span id="page-23-5"></span>**[SWS\_BswM\_00251]** dUpon initialization of the BswM, all [BswMEventRequestPort](#page-78-2)s

The Mode Control part of BswM performs all required actions based on the results of the mode arbitration. This is done using Action Lists. An Action List is an ordered list

1. Calls to other BSW modules or the RTE. A set of pre-defined actions are listed in

3. Mode arbitration rules. These rules will be evaluated when the corresponding

24 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

of actions that the BswM executes when triggered by the Mode Arbitration.

action list is executed. In this way, a hierarchy of rules is obtained.

fined mode conditions within its logical expressions.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

*[ModeMgm\\_09179,](#page-17-1) [SRS\\_ModeMgm\\_09228,](#page-17-2) [SRS\\_ModeMgm\\_09180\)](#page-17-0)*

The BswM is not required to store or react on any BSW module specific return values on its performed actions. Due to this, the different state managers in the BSW indicate

However, if an error (E\_NOT\_OK) is returned, the BswM can issue a Det Runtime Error

<span id="page-24-1"></span>**Figure 7.2: Example showing two action lists**

As shown in Figure [7.2,](#page-24-1) the BswM may contain multiple Action Lists, and a single Action List can hold multiple actions. To reduce the overall number of action lists, it shall be possible to cascade them. An element of an action list can either be a concrete action or a reference to another action list, or as stated above, a rule to be executed by the mode arbitration. There shall be a flag connected to every action list entry that states its type (action/reference/rule). There shall be no difference between the way a list with concrete actions and the way a list with references or even a mixed list, is activated.

1. The Mode Requester SW-C requests mode A through its Sender Port. The RTE distributes the request and the BswM receives it through its Receiver Port.

25 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

Figure [7.3](#page-26-3) shows the minimal processing cycle for a Mode Request:

their current state to the BswM to be used as input for the mode arbitration.

and/or cancel the currently executing action list.

<span id="page-24-0"></span>**7.2.1 Mode Processing Cycle**

2. The BswM evaluates its rules either as a result of a received mode arbitration

3. The corresponding Action List is executed according to the selected execution

4. When executing the Action List, the BswM may issue one or several calls to the RTE Switch API [\[6\]](#page-10-9) as actions to inform the affected SW-Cs about the arbitration result. Any SW-C, especially the mode requester can register to receive the mode

Note that the mode requester can only receive the mode switch indications from the local BswM; this is true also for requests that originate from a different ECU

26 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

request, or cyclically during the execution of the BswM main function.

method (see section "Triggered and Conditional action lists").

switch indications.

that is made by a local proxy SW-C.

<span id="page-26-3"></span>**Figure 7.3: Mode Processing Cycle**

<span id="page-26-2"></span>**[SWS\_BswM\_00016]** dThe BswM shall perform mode control by means of action lists that are executed as a result of rule evaluation in the mode arbitration.c*[\(SRS\\_-](#page-16-0)*

<span id="page-26-1"></span>**[SWS\_BswM\_00015]** dFor each rule of the mode arbitration, BswM shall be able to execute different action lists based on if the rule evaluates to True or False.c*[\(SRS\\_-](#page-16-0)*

27 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-26-0"></span>**7.2.2 Requirements on Mode Control**

*[ModeMgm\\_09177\)](#page-16-0)*

*[ModeMgm\\_09177\)](#page-16-0)*

<span id="page-27-3"></span>**[SWS\_BswM\_00017]** dAn action list comprises a set of actions that BswM shall exe-

<span id="page-27-4"></span>**[SWS\_BswM\_00018]** dAn action list may contain links to other action lists that BswM

<span id="page-27-5"></span>**[SWS\_BswM\_00019]** dAn action list may also include links to mode arbitration rules that BswM shall evaluate within the scope of the execution of the current action list.c

<span id="page-27-1"></span>**[SWS\_BswM\_00067]** dIf a rule is included in an action list as specified in [\[SWS\\_BswM\\_00019\]](#page-27-5), any action list execution resulting from that evaluation shall be executed by BswM before it continues to execute the original action list.c*[\(SRS\\_-](#page-16-0)*

<span id="page-27-6"></span>**[SWS\_BswM\_00037]** dIf cascaded action lists are used (i.e. using references to other rules or action lists) the action list structure may contain up to seven (7) hierarchic

Note: The purpose of this limit is to make testing of BswM implementations and generator tools possible. The limit must be checked by the generator tool.c*[\(SRS\\_ModeMgm\\_-](#page-16-1)*

<span id="page-27-0"></span>**[SWS\_BswM\_00062]** dAction lists associated with rules evaluated in the context of the mode arbitration request shall be executed by BswM immediately when triggered

Rationale: This allows very short latencies on mode requests when necessary.c*[\(SRS\\_-](#page-16-0)*

<span id="page-27-2"></span>**[SWS\_BswM\_00223]** dIf a top-level action list is triggered by multiple rules during mode arbitration, this shall result in a single trigger to execute the action list during

A top-level action list is an action list which is directly executed by a top-level rule (i.e. a rule which is not nested within an action list), and which is not nested within another action list. [\[SWS\\_BswM\\_00223\]](#page-27-2) only applies to top-level action lists. [\[SWS\\_BswM\\_00223\]](#page-27-2) does not apply to nested rules and nested action lists, since their

**[SWS\_BswM\_00275]** dIf more than one top-level Action List is to be executed during Mode Control, the order of execution shall start with the highest BswMActionListPriority and continue to the lowest. In cases where [BswMActionListPriority](#page-145-1) are the

**[SWS\_BswM\_00276]** dThe [BswMActionListPriority](#page-145-1) shall be ignored for action

**[SWS\_BswM\_00277]** dAn Action List with no [BswMActionListPriority](#page-145-1) shall be

28 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

by the mode arbitration, and not be deferred to the main function execution.

order within the parent action list is user-defined and should be respected.

interpreted as having a [BswMActionListPriority](#page-145-1) equal to 0.c*()*

mode control.c*[\(SRS\\_ModeMgm\\_09177,](#page-16-0) [SRS\\_ModeMgm\\_09178\)](#page-16-1)*

cute in an ordered manner.c*[\(SRS\\_ModeMgm\\_09178\)](#page-16-1)*

shall include in the execution.c*[\(SRS\\_ModeMgm\\_09178\)](#page-16-1)*

*[ModeMgm\\_09177,](#page-16-0) [SRS\\_ModeMgm\\_09178\)](#page-16-1)*

*[ModeMgm\\_09177,](#page-16-0) [SRS\\_ModeMgm\\_09178\)](#page-16-1)*

same, the order of execution is arbitrary.c*()*

lists which are not top-level action lists.c*()*

*[\(SRS\\_ModeMgm\\_09178\)](#page-16-1)*

levels.

*[09178\)](#page-16-1)*

<span id="page-28-1"></span>**[SWS\_BswM\_CONSTR\_00001]** dThe BswM shall reject configurations where a [BswMActionList](#page-144-1) contains [BswMActionListItem](#page-145-2)s with same-valued [BswMAc-](#page-146-0)

<span id="page-28-6"></span>**[SWS\_BswM\_00260]** dWhen executing a [BswMActionList](#page-144-1): the BswM shall start with the [BswMActionListItem](#page-145-2) that has the lowest-valued [BswMActionListIte](#page-146-0)[mIndex](#page-146-0). Subsequent [BswMActionListItem](#page-145-2)s shall be executed in increasing order

Within an action list, the configured [BswMActionListItemIndex](#page-146-0)es do not necessarily need to be contiguous or zero-based. The BswM will start execution of the action list item with the lowest index, and continue to the one with the highest. If the indexes

Because the action list is an ordered list, it is not allowed to configure [BswMAction-](#page-146-0)

There are two ways that an action list may be executed based on evaluation of rules. Either it is executed every time the rule is evaluated with the corresponding result, or only when the evaluation result has changed from the previous evaluation. The execution method for an action list is configured using the [BswMActionListExecution](#page-144-2)

However, for a nested action list which is not directly referenced by rules, the [BswMAc](#page-144-2)[tionListExecution](#page-144-2) parameter (e.g. BSWM\_CONDITION or BSWM\_TRIGGER) has no meaning, and will have no effect on the way that the nested action list is executed. Such a nested action list (i.e. not directly referenced by rules) is accordingly

<span id="page-28-2"></span>**[SWS\_BswM\_00011]** dIf a True action list is configured for triggered execution, the BswM shall only execute it when the evaluation of the corresponding rule changes

<span id="page-28-3"></span>**[SWS\_BswM\_00023]** dIf a False action list is configured for triggered execution the BswM shall only execute it when the evaluation of the corresponding rule changes

<span id="page-28-4"></span>**[SWS\_BswM\_00115]** dIf a True action list is configured for conditional execution, the BswM shall execute it every time the corresponding rule is evaluated to True.c*[\(SRS\\_-](#page-17-0)*

<span id="page-28-5"></span>**[SWS\_BswM\_00116]** dIf a False action list is configured for conditional execution, the BswM shall execute it every time the corresponding rule is evaluated to False.c*[\(SRS\\_-](#page-17-0)*

29 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

from False to True.c*[\(SRS\\_ModeMgm\\_09180,](#page-17-0) [SRS\\_ModeMgm\\_09230\)](#page-17-4)*

from True to False.c*[\(SRS\\_ModeMgm\\_09180,](#page-17-0) [SRS\\_ModeMgm\\_09230\)](#page-17-4)*

[tionListItemIndex](#page-146-0)es.c*[\(SRS\\_ModeMgm\\_09178,](#page-16-1) [SRS\\_BSW\\_00167\)](#page-15-1)*

of their [BswMActionListItemIndex](#page-146-0).c*[\(SRS\\_ModeMgm\\_09230\)](#page-17-4)*

have "gaps" (i.e. are not contiguous), these gaps will simply be ignored.

[ListItemIndex](#page-146-0)es of the same value within the context of an action list.

<span id="page-28-0"></span>**7.2.3 Triggered and Conditional action lists**

parameter (within the [BswMActionList](#page-144-1) container).

executed whenever its parent action list is executed.

*[ModeMgm\\_09180\)](#page-17-0)*

*[ModeMgm\\_09180\)](#page-17-0)*

<span id="page-29-4"></span>**[SWS\_BswM\_00055]** dThe BswM shall abort the execution of an action list if an action returns E\_NOT\_OK and the corresponding [BswMAbortOnFail](#page-145-3) configuration param-

The set of actions that are available to use in an action list is predefined. The reason for this is to ease ECU configuration and generation of BswM configuration code.

<span id="page-29-2"></span>**[SWS\_BswM\_00038]** dBswM shall be able to execute the predefined actions defined by configuration container [BswMAvailableActions](#page-109-1).c*[\(SRS\\_ModeMgm\\_09175,](#page-16-2)*

<span id="page-29-6"></span>**[SWS\_BswM\_00039]** dThe BswM shall be able to call any function in the AUTOSAR BSW even though it is not among the standardized actions defined in [BswMAvail-](#page-109-1)

<span id="page-29-7"></span>**[SWS\_BswM\_00040]** dThe BswM shall be able to call user defined functions.c*[\(SRS\\_-](#page-17-7)*

<span id="page-29-3"></span>**[SWS\_BswM\_00054]** dThe parameters of the user defined functions, and their values, shall be defined at ECU configuration time using the [BswMUserCallout](#page-143-1) configuration

The behavior of the Mode Control after initialization of the BswM is configured by the [BswMRuleInitState](#page-105-0) parameter (within the [BswMRule](#page-104-2) container). It defines the "previous evaluation result" to be used when deciding on what action list to execute after the first evaluation of a rule after initialization. The configuration parameter [BswMAc](#page-144-2)[tionListExecution](#page-144-2) (within the [BswMActionList](#page-144-1) container) also affects the action

<span id="page-29-5"></span>**[SWS\_BswM\_00066]** dThe BswM shall act according to what is stated in Table [7.1](#page-29-8)

<span id="page-29-8"></span>**BswMRuleInitState BswMActionListExecution Rule evaluated to true Rule evaluated to false** BSWM\_UNDEFINED BSWM\_TRIGGER Execute "true" action list Execute "false" action list BSWM\_TRUE BSWM\_TRIGGER Do nothing Execute "false" action list

**Table 7.1: Usage of the BswMRuleInitState configuration parameter**

Note: The "true" and "false" action lists are optional for each rule.c*[\(SRS\\_ModeMgm\\_-](#page-17-0)*

30 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

BSWM\_FALSE BSWM\_TRIGGER Execute "true" action list Do nothing BSWM\_UNDEFINED BSWM\_CONDITION Execute "true" action list Execute "false" action list BSWM\_TRUE BSWM\_CONDITION Execute "true" action list Execute "false" action list BSWM\_FALSE BSWM\_CONDITION Execute "true" action list Execute "false" action list

*[SRS\\_ModeMgm\\_09174,](#page-16-3) [SRS\\_ModeMgm\\_09182,](#page-17-5) [SRS\\_ModeMgm\\_09184\)](#page-17-6)*

eter is set to "true".c*[\(SRS\\_ModeMgm\\_09178\)](#page-16-1)*

[ableActions](#page-109-1).c*[\(SRS\\_ModeMgm\\_09229\)](#page-17-7)*

container.c*[\(SRS\\_ModeMgm\\_09178\)](#page-16-1)*

list execution after initialization.

*[09180,](#page-17-0) [SRS\\_ModeMgm\\_09230\)](#page-17-4)*

<span id="page-29-1"></span>**7.2.5 Behavior of Mode Control after Initialization**

when a rule is evaluated for the first time after initialization.

<span id="page-29-0"></span>**7.2.4 Available Actions**

*[ModeMgm\\_09229\)](#page-17-7)*

Sometimes it is necessary to delay specific actions or wait for further mode controls.

A Timer consists always of a [BswMTimer](#page-103-1) as [BswMModeRequestSource](#page-82-1) and corresponding actions (see [BswMTimerControl](#page-141-1)) controlling this [BswMTimer](#page-103-1) i.e. the timer can only be controlled in the context of the action [BswMTimerControl](#page-141-1) -> [BswMMod](#page-82-1)[eRequestSource](#page-82-1)/[BswMTimer](#page-103-1). The value of the [BswMTimer](#page-103-1) (e.g. BSWM\_TIMER\_ STOPPED, BSWM\_TIMER\_STARTED, BSWM\_TIMER\_EXPIRED) can be evaluated by other rules configured in the BswM, in order to trigger action lists. There is no

<span id="page-30-1"></span>**[SWS\_BswM\_00261]** dEach [BswMTimer](#page-103-1) shall be stopped (BSWM\_TIMER\_

<span id="page-30-3"></span>**[SWS\_BswM\_00262]** dThe action [BswMTimerAction](#page-141-2) BSWM\_TIMER\_START shall reload the referenced [BswMTimer](#page-103-1) (via [BswMTimerRef](#page-142-1)) with the corresponding timer value (refer BswMTimerValue) and change the mode of the timer to BSWM\_TIMER\_

Note: The timer can only reload by the [BswMTimerAction](#page-141-2) action (no automatic reload

<span id="page-30-4"></span>**[SWS\_BswM\_00263]** dEach [BswMTimer](#page-103-1) in mode BSWM\_TIMER\_STARTED shall decrement the timer during the [BswM\\_MainFunction](#page-61-8) (by the cycle time of the

Note: The [BswMTimer](#page-103-1) resolution is a multiple of the [BswM\\_MainFunction](#page-61-8) cycle. Also, the accuracy of the [BswMTimer](#page-103-1) depends on the accuracy of the [BswM\\_Main-](#page-61-8)

<span id="page-30-5"></span>**[SWS\_BswM\_00264]** dIn case a [BswMTimer](#page-103-1) which is in mode BSWM\_TIMER\_ STARTED expires, its mode shall be changed to BSWM\_TIMER\_EXPIRED, and then the [BswMTimer](#page-103-1) mode shall be arbitrated in the same [BswM\\_MainFunction](#page-61-8) cycle.c

<span id="page-30-6"></span>**[SWS\_BswM\_00265]** dThe action [BswMTimerAction](#page-141-2) BSWM\_TIMER\_STOP shall stop the referenced [BswMTimer](#page-103-1) (via [BswMTimerRef](#page-142-1)) immediately and change its'

<span id="page-30-2"></span>**[SWS\_BswM\_00220]** dThe [BswMRequestProcessing](#page-79-0) (e.g. IMMEDIATE, DE-FERRED) configuration associated with a [BswMTimer](#page-103-1) shall be ignored by the BswM. The BswM shall treat the processing of a [BswMTimer](#page-103-1) always as DEFERRED; the [BswMTimer](#page-103-1) is arbitrated during the BswM main function.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

Note: A [BswMTimer](#page-103-1) in mode BSWM\_TIMER\_EXPIRED will not automatically be set to BSWM\_TIMER\_STOPPED by the BswM. An action will need to be configured by the user in order to transition the [BswMTimer](#page-103-1) from BSWM\_TIMER\_EXPIRED into another mode. If there is no action configured to transition the [BswMTimer](#page-103-1) out of

31 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

mode to BSWM\_TIMER\_STOPPED.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

<span id="page-30-0"></span>**7.3 Waiting Functionality**

For this reason a Timer handling was added to the BswM.

external interface to control or manipulate the timer.

STOPPED) during initialization.c*[\(SRS\\_BSW\\_00101\)](#page-15-2)*

[BswM\\_MainFunction](#page-61-8)).c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

STARTED.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

possible).

[Function](#page-61-8).

*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

mode BSWM\_TIMER\_EXPIRED, then the [BswMTimer](#page-103-1) will continue to be arbitrated

For multiple BswM instances, each BswM instance will generate its own separate service component description based on its own config set. The integrator will need to

BswM is present in each partition with a partition specific configuration (separate instance of [BswMConfig](#page-70-3) per partition). The contained action lists are executed partition

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* A service was called prior to initialization BSWM\_E\_UNINIT 0x01 A null pointer was passed as an argument BSWM\_E\_NULL\_POINTER 0x02 A parameter was invalid (unspecific) BSWM\_E\_PARAM\_INVALID 0x03 A requesting user was out of range BSWM\_E\_REQ\_USER\_OUT\_OF\_RANGE 0x04 A requested mode was out of range BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE 0x05 The provided configuration is inconsistent BSWM\_E\_PARAM\_CONFIG 0x06 A parameter pointer was invalid BSWM\_E\_PARAM\_POINTER 0x07 Invalid configuration set selection BSWM\_E\_INIT\_FAILED 0x08

32 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

as BSWM\_TIMER\_EXPIRED in the following BswM main function cycles.

allocate these separate service components to the corresponding partition.

<span id="page-31-0"></span>**7.4 Multi Partition Support**

<span id="page-31-1"></span>**7.5 Error classification**

the respective subsections below

<span id="page-31-2"></span>**7.5.1 Development Errors**

<span id="page-31-4"></span>**[SWS\_BswM\_00230]** d

c*[\(SRS\\_BSW\\_00385\)](#page-15-3)*

<span id="page-31-3"></span>**7.5.2 Runtime Errors**

<span id="page-31-5"></span>**[SWS\_BswM\_00238]** d

locally.

BSW modules.

*Type of error Related error code Error value* An action returned E\_NOT\_OK BSWM\_E\_ACTION\_FAILED 0x80..0xFF (as

<span id="page-32-5"></span>**[SWS\_BswM\_00239]** dIf [BswMReportFailRuntimeErrorId](#page-146-1) is configured for a [BswMActionListItem](#page-145-2), then the BswM shall report a BSWM\_E\_ACTION\_FAILED Runtime Error to Det if the action returns E\_NOT\_OK. The ErrorId reported in the BSWM\_E\_ACTION\_FAILED Runtime Error is given by the value configured in [BswM-](#page-146-1)

Since the calling context of the action depends on the configuration (e.g. DEFERRED or IMMEDIATE), the ApiId reported in the BSWM\_E\_ACTION\_FAILED Runtime Error

The BSWM\_E\_ACTION\_FAILED Runtime Error represents a range of ErrorId values. The range of values is restricted to the values given in the table for Runtime Error

<span id="page-32-4"></span>**[SWS\_BswM\_00240]** dThe BswM shall reject configurations where a [BswMRe](#page-146-1)[portFailRuntimeErrorId](#page-146-1) does not lie within the range of values given for BSWM\_E\_ACTION\_FAILED in the Runtime Error Types table.c*[\(SRS\\_BSW\\_00167\)](#page-15-1)*

This chapter specifies the AUTOSAR Interfaces and Ports that are provided by the Basic Software Mode Manager. Note that ports on both sides of the RTE are required: The SW-C description of the Basic Software Mode Manager services will define the

33 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

is not defined in this specification and may be implementation specific.

[ReportFailRuntimeErrorId](#page-146-1).c*[\(SRS\\_BSW\\_00452\)](#page-16-4)*

c*[\(SRS\\_BSW\\_00452\)](#page-16-4)*

<span id="page-32-0"></span>**7.5.3 Transient Faults**

There are no transient faults.

<span id="page-32-1"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-32-2"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

<span id="page-32-3"></span>**7.6 BswM Interfaces and Ports**

Types.

AUTOSAR CP R21-11

configured in BswMReportFail RuntimeErrorId)

ports below the RTE. Each AUTOSAR SW-C, which uses the services, must contain service ports in its own SW-C description. These ports are typed with the same interfaces and have to be connected to the ports of the Basic Software Mode Manager, so

SW-Cs request modes from the BSW Mode Manager. To that end, they provide a Sender Port that has a special Sender/Receiver Interface (Mode Request Interface) with one data element. The corresponding Receiver Port at the BSW Mode Manager is described in Chapter [7.6.1.](#page-35-0) The data element's type has the same values as the Mode Declarations in the Mode Declaration Group of the corresponding mode (since the ImplementationDataType of the data element is mapped to the ModeDeclaration

The same SW-C that requests a mode may also be a mode user because it may also need to know the arbitration result of the BSW Mode Manager. The SW-C has a Mode Switch Port, which is a R-Port with a Mode Switch Interface with one data element. This data element's type is then the Mode Declaration Group itself. In addition, other SW-Cs that do not request modes, but depend on them, have such a Mode Switch Port. See Chapter [7.6.3](#page-36-1) for a detailed description of the interface to mode users. Note that the BSW Mode Manager also needs a Mode Switch R-Port if it needs to know the

Mode Notifications are dispatched by the RTE when a Mode Manager switches the corresponding mode. To do that, the BSW Mode Manager has a Provided type Mode Switch Port that the SW-Cs can connect to. See Chapter [7.6.2](#page-36-0) for a detailed description

In the context of the requesting SW-C, a Mode Request Port (Sender/Receiver) is defined. The configuration of BSW Mode Manager references this port definition. Let us assume that the SW-C defines an Application Mode AppModeType, a corresponding AppModeRequestType and an AppModeTypeMap that maps the two types to each

that the RTE can generate the appropriate IDs and the required symbols.

current mode in addition to the requested one in its decisions.

{ APP\_MODE\_A, APP\_MODE\_B, APP\_MODE\_C }

ImplementationDataType AppModeRequestType {

implementationDataType = AppModeRequestType;

34 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

ModeDeclarationGroup AppModeType {

ModeRequestTypeMap AppModeTypeMap {

modeGroup = AppModeType;

initialMode = APP\_MODE\_A;

lowerLimit = 0; upperLimit = 2;

Group).

of Mode Switch Ports.

other:

};

};

In the context of the SW-C, two Interfaces are defined: the AppModeRequestInterface of Sender/Receiver type where the SW-C is sender, and the AppModeInterface of Mode Switch type where the SW-C can have P-Ports and R-Ports depending

Figure [7.4](#page-34-0) shows how the ports of the application SW-Cs connect to the service ports of the BSW Mode Manager. The Application Mode Manager SW-C has a Mode Request Port and a Mode Switch R-port (named modeNotificationPort to distinguish it from the Mode Switch P-ports). The first port is to request changes in its application mode, the latter to receive notifications when the BswM has performed the mode change. The Mode Request Port of the Application Mode Manager (modeRequest Port0) connects to the corresponding Mode Request Port of the BSW Mode Manager. Since this is normal Sender/Receiver communication, the Application Mode Manager

<span id="page-34-0"></span>**Figure 7.4: Connections between Application Mode Manager, Application Parts and the**

In order to switch the application mode, the BSW Mode Manager has a Mode Switch

When the RTE performs the mode switch, it informs all connected entities (BSW Modules or SW-Cs) that are connected via Mode Switch R-Ports to the providing port. The following example presents the Application Mode Manager, the other mode-dependent Application Part and the BSW Mode Manager itself (Note that it's named modeNotificationPort\_{Name} but the port type is Mode Switch Port). All of these connec-

35 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

Port (modeSwitchPort\_{Name}) that is implemented by the local RTE.

may connect to multiple BSW Mode Managers even on remote ECUs.

};

upon the usage:

**BSW Mode Manager**

tions are also local.

<span id="page-35-1"></span>**Figure 7.5: Connections between SW-C based Application Mode Manager, Application**

Figure [7.5](#page-35-1) shows that SW-C based Application Mode Managers (as used in AUTOSAR R3.1 and earlier) switch the application mode directly and do not request it from the BSW Mode Manager. Therefore, they directly connect a Mode Switch Port to the local RTE. This implies that the application mode needs to be local to that ECU and that no arbitration in the BSW Mode Manager is possible. Nevertheless, the BSW Mode Manager may use the current application mode as an input for its rules because it can have a Mode Switch R-Port (named modeNotificationPort0 in the figure) for this

Note: To configure the BswM, knowledge of what mode request ports and ECU resources are needed/available for a specific ECU is needed. Therefore, the SW-C de-

Note that the pseudocode presented in this chapter is not exact, but provides a hint of

The BSW Mode Manager must declare a Receiver Port with the interface defined in

To read the currently requested mode, the BSW Mode Manager implementation must

36 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

scription of the BswM can only be completed during ECU configuration time.

From now on, all following interface definitions are interpreted to be in:

ARPackage AUTOSAR\_BswM/BswModuleDescription

how the corresponding model elements need to be defined.

RequirePort AppModeRequestInterface modeRequest-

**Parts and the BSW Mode Manager**

application mode.

<span id="page-35-0"></span>**7.6.1 Mode Request Ports**

Port\_{ArbName}\_{ReqName};

the context of the SW-C:

call:

Rte\_Read\_modeRequestPort\_{ArbName}\_{ReqName}\_requestedMode( &

As with Mode Requests, the BSW Mode Manager only references the mode switch interfaces defined in the context of the corresponding SW-C Description in its Provide Ports for mode switches. For the above example the declaration for a mode switch is:

The configuration parameter [BswMModeSwitchInterfaceRef](#page-149-1) references this Mode

To switch the currently active mode, the BSW Mode Manager implementation must

Rte\_Switch\_modeSwitchPort\_{ModConName}\_{SwitchName}\_currentMode

In addition to mode requests, the currently active modes can also be used as inputs to mode arbitration. For Application and Vehicle Modes, the BSW Mode Manager needs to register as a mode user. It then receives notifications about changed modes via a Mode Switch Port. For the above example the declaration for a mode notification is:

Note: In order to make it easier to distinguish between a RequirePort and ProvidePort of the ModeSwitchPort type, the RequirePorts are named mode notification port for the

To read the currently active mode, the BSW Mode Manager implementation must call

Rte\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode(

SchM\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode

In case the enhanced Rte\_Mode or SchM\_Mode is configured, the BSW Mode Man-

37 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

RequirePort AppModeInterface modeNotificationPort\_{Arb

ager implementation must call one of the following functions:

SchM\_Switch\_modeSwitchPort\_{ModConName}\_{SwitchName}\_current

ProvidePort AppModeInterface modeSwitchPort\_{ModConName}

insert one of the following calls into its actions list:

<span id="page-36-1"></span>**7.6.3 Notifications of Mode Switches**

<variable> );

\_{SwitchName};

Switch interface.

( <new\_mode> );

following example.

&<variable> );

( &<variable> );

Name}\_{ModeName};

one of the following functions:

Mode( <new\_mode> );

<span id="page-36-0"></span>**7.6.2 Mode Switch Ports**

Rte\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode(

SchM\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode

The BSW Mode Manager is a Service Component that serves Mode Requests local to the ECU. The ServiceComponentType for the BSW Mode Manager declares all of the

The internal behavior depends on the parameter [BswMRequestProcessing](#page-79-0) for the corresponding Mode Request Port. For BSWM\_DEFERRED, the RTE must not perform any special actions, as the BSWM Mode Manager reads the request cyclically in its [BswM\\_MainFunction](#page-61-8). By contrast, for BSWM\_IMMEDIATE the RTE must trigger mode arbitration immediately. Therefore, the BSW Mode Manager needs to register a trigger function that triggers mode arbitration. For the above example, an immediate processing of the mode request would need the following declaration in the Internal

Note: To deal with Mode Requests that originate from other ECUs, another kind of service component is needed. On the VFB level it looks like one global Service Component, but actually it is instantiated as one Service Component that resides above the RTE for each ECU. To support that, the SW-C Template offers the ServiceProxy

38 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

&<variable>, &<previousmode>, &<nextmode> );

( &<variable>, &<previosmode>, &<nextmode> );

<span id="page-37-0"></span>**7.6.4 Component Type and Internal Behavior**

above-mentioned ports, and some Internal Behavior.

ServiceComponentType BswM {

Behavior of the BSW Mode Manager:

RunnableEntity ModeArbitrationRunnable { symbol = <mode\_arbitration\_function>;

canBeInvokedConcurrently = TRUE;

DataReceiveEvent AppModeRequestEvent {

startOnEvent = ModeArbitrationRunnable;

ComponentType instead of the normal ServiceComponentType.

port = modeRequestPort0;

dataElement = requestedMode;

InternalBehavior {

...

};

};

};

};

...

The specification of the Mode Management Service Proxy Component is not described

The current version of the SWS BswM supports Ethernet switch port group switching. Based on the current requested PNC, BswM maps the PNC request to a configured Eth IfSwitchPortGroup and calls EthIf\_SwitchPortGroupRequestMode.The BswM is indicated by the EthIf, if the accumulated link state has changed. The accumulated link state could be used to inform an application. This could be used to cover error scenarios where the requested and the current accumulated link state of EthIfSwitch

The AUTOSAR\_EXP\_ModemanagementGuide document contains guidelines for the

<span id="page-38-4"></span>**[SWS\_BswM\_00237]** dThe BSW Mode Manager shall use only the imported types

PortGroups are contradicting and error handling needs to be initiated.

BswM configuration regarding Ethernet switch port group switching.

which are listed in SWS\_BswM\_00001.c*[\(SRS\\_BSW\\_00301\)](#page-15-4)*

CanSM CanSM.h CanSM\_BswMCurrentStateType

ComM.h ComM\_InitStatusType ComM.h ComM\_PncModeType Rte\_ComM\_Type.h ComM\_InhibitionStatusType

Rte\_ComM\_Type.h ComM\_ModeType

ComStack\_Types.h PduIdType

Dcm Dcm.h Dcm\_CommunicationModeType

Rte\_ComM\_Type.h ComM\_UserHandleType ComStack\_Types.h NetworkHandleType ComStack\_Types.h PNCHandleType

EcuM.h EcuM\_RunStatusType EcuM.h EcuM\_StateType

Rte\_EcuM\_Type.h EcuM\_UserType

EcuM.h EcuM\_WakeupSourceType EcuM.h EcuM\_WakeupStatusType

5

39 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

Com Com.h Com\_IpduGroupIdType

*Module Header File Imported Type*

within this document since it is user specific.

<span id="page-38-1"></span>**8 API specification**

<span id="page-38-2"></span>**8.1 Imported types**

<span id="page-38-3"></span>**[SWS\_BswM\_00001]** d

ComM

EcuM

ComStack\_Types

<span id="page-38-0"></span>**7.7 Ethernet switch port group switching**

4

*Module Header File Imported Type* Eth Eth\_GeneralTypes.h Eth\_ModeType (draft)

EthIf EthIf.h EthIf\_SwitchPortGroupIdxType EthSM EthSM.h EthSM\_NetworkModeStateType

LinIf.h LinTp\_Mode

NvM.h NvM\_MultiBlockRequestType

Sd.h Sd\_ClientServiceCurrentStateType

Sd.h Sd\_EventHandlerCurrentStateType

<span id="page-39-2"></span>**[SWS\_BswM\_00041]** dThe following Data Types shall be used for the functions de-

40 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

Sd.h Sd\_ConsumedEventGroupCurrentStateType

Rte\_NvM\_Type.h NvM\_RequestResultType

Sd.h Sd\_ServiceGroupIdType

SoAd.h SoAd\_SoConModeType

Std\_Types.h Std\_VersionInfoType

Rte\_NvM\_Type.h NvM\_BlockIdType

Os.h ApplicationType Os.h IdleModeType

Os.h StatusType

EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType FrSm FrSm.h FrSM\_BswM\_StateType IdsM IdsM\_Filters\_Types.h IdsM\_Filters\_BlockStateType J1939Dcm J1939Dcm.h J1939Dcm\_StateType J1939Rm J1939Rm.h J1939Rm\_StateType LinIf LinIf.h LinIf\_SchHandleType

LinSM LinSM.h LinSM\_ModeType McOs Os.h CoreIdType Nm NmStack\_types.h Nm\_StateType

SoAd SoAd.h SoAd\_SoConIdType

Std Std\_Types.h Std\_ReturnType

fined in this specification.c*[\(SRS\\_BSW\\_00305\)](#page-15-5)*

NvM

Os

Sd

c*[\(SRS\\_BSW\\_00301\)](#page-15-4)*

<span id="page-39-0"></span>**8.2 Type definitions**

<span id="page-39-1"></span>**8.2.1 BswM\_ConfigType**

<span id="page-39-3"></span>**[SWS\_BswM\_00213]** d

*Comment* The contents of this structure depends on the configuration variant.

pointer to this structure is passed to the BSW Mode Manager initialization function for

*Description* This structure contains all post-build configurable parameters of the BSW Mode Manager. A

<span id="page-40-2"></span>**[SWS\_BswM\_00042]** dThe structure [BswM\\_ConfigType](#page-40-5) shall contain all post-build configurable parameters of the BSW Mode Manager. The exact content of this struc-

ture depends on the selected configuration variantc*[\(SRS\\_BSW\\_00404\)](#page-16-5)*

*Range* 0-65535 – – *Description* This type identifies the modes that can be requested by BswM Users.

*Range* 0-65535 – –

*Description* This type identifies a BswM User that makes mode requests to the BswM.

41 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

c*[\(SRS\\_ModeMgm\\_09228,](#page-17-2) [SRS\\_BSW\\_00441\)](#page-16-6)*

c*[\(SRS\\_ModeMgm\\_09228,](#page-17-2) [SRS\\_BSW\\_00441\)](#page-16-6)*

*Name* BswM\_ConfigType

<span id="page-40-5"></span>-

c*[\(SRS\\_BSW\\_00404,](#page-16-5) [SRS\\_BSW\\_00441\)](#page-16-6)*

configuration.

*Type* –

*Kind* Structure

*Available via* BswM.h

<span id="page-40-0"></span>**8.2.2 BswM\_ModeType**

*Name* BswM\_ModeType

<span id="page-40-3"></span>**[SWS\_BswM\_00214]** d

*Kind* Type *Derived from* uint16

*Available via* BswM.h

<span id="page-40-1"></span>**8.2.3 BswM\_UserType**

<span id="page-40-4"></span>**[SWS\_BswM\_00216]** d

*Kind* Type *Derived from* uint16

*Available via* BswM.h

*Name* BswM\_UserType

*Elements*

<span id="page-41-0"></span>**8.3 Function definitions**

<span id="page-41-5"></span>**[SWS\_BswM\_00193]** d

*Service ID [hex]* 0x1e

*Available via* BswM.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-41-4"></span>**[SWS\_BswM\_00049]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_CanSM.h

<span id="page-41-2"></span>**8.3.2 BswM\_CanSM\_CurrentState**

*Service Name* BswM\_CanSM\_CurrentState

**)**

*Syntax* void BswM\_CanSM\_CurrentState **(**

*Description* Function called by CanSM to indicate its current state.

NetworkHandleType Network,

CanSM\_BswMCurrentStateType CurrentState

*Parameters (in)* Network The CAN channel that the indicated state corresponds to.

CurrentState The current state of the CAN channel.

<span id="page-41-3"></span>**[SWS\_BswM\_00080]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall

42 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-41-1"></span>**8.3.1 BswM\_BswMPartitionRestarted**

*Service Name* BswM\_BswMPartitionRestarted

*Syntax* void BswM\_BswMPartitionRestarted **(** void **)**

*Description* Function called by Restart Task if the partition containing the BswM has been restarted.

ignore the state indication and report the error to the Default Error Tracer with the error

<span id="page-42-3"></span>**[SWS\_BswM\_00095]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer

Network The ComM communication channel that the indicated state

RequestedMode The current state of the ComM communication channel

corresponds to.

*Description* Function called by ComM to indicate the current communication mode of a ComM channel.

<span id="page-42-4"></span>**[SWS\_BswM\_00078]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-42-2"></span>**[SWS\_BswM\_00091]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter RequestedMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

43 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

NetworkHandleType Network, ComM\_ModeType RequestedMode

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-42-0"></span>**8.3.3 BswM\_ComM\_CurrentMode**

*Service Name* BswM\_ComM\_CurrentMode

**)**

*Syntax* void BswM\_ComM\_CurrentMode **(**

<span id="page-42-5"></span>**[SWS\_BswM\_00047]** d

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-42-6"></span>**[SWS\_BswM\_00148]** d

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_ComM.h

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-42-1"></span>**8.3.4 BswM\_ComM\_CurrentPNCMode**

*Service Name* BswM\_ComM\_CurrentPNCMode

**)**

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_ComM.h

*Syntax* void BswM\_ComM\_CurrentPNCMode **(**

c*[\(SRS\\_ModeMgm\\_09228,](#page-17-2) [SRS\\_ModeMgm\\_09240\)](#page-17-8)*

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-43-0"></span>**8.3.5 BswM\_ComM\_InitiateReset**

<span id="page-43-4"></span>*Service Name* BswM\_ComM\_InitiateReset

*Syntax* void BswM\_ComM\_InitiateReset **(** void **)**

*Description* Function is called by ComM to signal a shutdown.

<span id="page-43-3"></span>**[SWS\_BswM\_00217]** d

*Service ID [hex]* 0x22

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BswM\_ComM.h

PNCHandleType PNC,

ComM\_PncModeType CurrentPncMode

*Description* Function is called by ComM to indicate the current mode of the PNC.

*Parameters (in)* PNC The handle of the PNC for which the current state is reported. CurrentPncMode The current mode of the PNC.

<span id="page-43-2"></span>**[SWS\_BswM\_00149]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-43-1"></span>**[SWS\_BswM\_00150]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter CurrentPncMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

44 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-44-4"></span>**[SWS\_BswM\_00158]** d

*Service ID [hex]* 0x14

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Dcm.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-44-3"></span>**[SWS\_BswM\_00048]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-44-0"></span>**8.3.6 BswM\_Dcm\_ApplicationUpdated**

*Service Name* BswM\_Dcm\_ApplicationUpdated

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

**)**

<span id="page-44-1"></span>**8.3.7 BswM\_Dcm\_CommunicationMode\_CurrentState**

*Syntax* void BswM\_Dcm\_CommunicationMode\_CurrentState **(** NetworkHandleType Network,

*Service Name* BswM\_Dcm\_CommunicationMode\_CurrentState

*Syntax* void BswM\_Dcm\_ApplicationUpdated **(** void **)**

*Description* This function is called by the DCM in order to report an updated application.

<span id="page-44-2"></span>**[SWS\_BswM\_00159]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

Dcm\_CommunicationModeType RequestedMode

Network The communication channel that the diagnostic mode corresponds to.

RequestedMode The requested diagnostic communication mode.

5

45 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

4

*Description* Function called by DCM to inform the BswM about the current state of the communication

The behavior of this function shall be configured using the configuration container [BswMDcmComModeRequest](#page-87-2), wherein the configuration parameter [BswMDcmComM-](#page-87-3)

<span id="page-45-3"></span>**[SWS\_BswM\_00079]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-45-1"></span>**[SWS\_BswM\_00093]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter RequestedMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

CDD Implementation Hint: All AUTOSAR BSW modules that may trigger transmission of PDUs provide an API to enable/disable it. To e.g. disable the whole communication in a corresponding diagnostic request, it makes sense if CDD modules (which use communication protocols) provides such an API as well. These functions may be called

46 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

[ChannelRef](#page-87-3) correlates to the argument Network of this function.

*Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-45-0"></span>**8.3.8 BswM\_Deinit**

<span id="page-45-2"></span>**[SWS\_BswM\_00119]** d

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM.h

c*[\(SRS\\_BSW\\_00336\)](#page-15-7)*

*Service Name* BswM\_Deinit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void BswM\_Deinit **(**

<span id="page-45-4"></span>void **)**

*Description* Deinitializes the BSW Mode Manager.

*Available via* BswM\_Dcm.h

mode.

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

in the configured action list which is linked to this function.

<span id="page-46-3"></span>**[SWS\_BswM\_00120]** dAfter a call of [BswM\\_Deinit](#page-45-4) no mode processing shall be performed by BswM even if any mode requests are made or the BswM main function is

called.c*[\(SRS\\_BSW\\_00336\)](#page-15-7)*

<span id="page-46-6"></span>**[SWS\_BswM\_91003]** d

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-46-5"></span>**[SWS\_BswM\_00131]** d

*Service ID [hex]* 0x10

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EcuM.h

<span id="page-46-0"></span>**8.3.9 BswM\_EcuM\_CurrentState**

*Service Name* BswM\_EcuM\_CurrentState

**)**

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-46-1"></span>**8.3.10 BswM\_EcuM\_CurrentWakeup**

*Service Name* BswM\_EcuM\_CurrentWakeup

**)**

*Syntax* void BswM\_EcuM\_CurrentWakeup **(**

*Syntax* void BswM\_EcuM\_CurrentState **(**

EcuM\_StateType CurrentState

*Parameters (in)* CurrentState The requested ECU Operation Mode

*Description* Function called EcuM to indicate the current ECU Operation Mode.

<span id="page-46-4"></span>**[SWS\_BswM\_00084]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-46-2"></span>**[SWS\_BswM\_00103]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

5

47 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

EcuM\_WakeupSourceType source, EcuM\_WakeupStatusType state

4

state The new state of the wakeup source(s)

<span id="page-47-2"></span>**[SWS\_BswM\_00132]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-47-1"></span>**[SWS\_BswM\_00133]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter state shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the

*Parameters (in)* source Wakeup source(s) that changed state.

*Description* Function called by EcuM to indicate the current state of a wakeup source.

value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EcuM.h

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-47-0"></span>**8.3.11 BswM\_EcuM\_RequestedState**

*Service Name* BswM\_EcuM\_RequestedState

**)**

*Syntax* void BswM\_EcuM\_RequestedState **(**

c*[\(SRS\\_ModeMgm\\_09116,](#page-16-8) [SRS\\_ModeMgm\\_09228\)](#page-17-2)*

EcuM\_StateType State,

*Parameters (in)* State The requested state by EcuM

EcuM\_RunStatusType CurrentState

*Description* Function called by EcuM notify about current Status of the Run Request Protocol.

CurrentState Result of the Run Request Protocol

<span id="page-47-3"></span>**[SWS\_BswM\_00227]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall

48 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-47-4"></span>**[SWS\_BswM\_91004]** d

*Service ID [hex]* 0x29

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EcuM.h

ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-48-1"></span>**[SWS\_BswM\_00228]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter State shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the

<span id="page-48-2"></span>**[SWS\_BswM\_00229]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter CurrentStatus shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

<span id="page-48-6"></span>EthIf\_SwitchPortGroupIdxType PortGroupIdx, EthTrcv\_LinkStateType PortGroupState

*Parameters (in)* PortGroupIdx The port group index in the context of the Ethernet Interface

*Description* Function called by EthIf to indicate the link state change of a certain Ethernet switch port group.

<span id="page-48-4"></span>**[SWS\_BswM\_00267]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the [BswM\\_-](#page-48-6) [EthIf\\_PortGroupLinkStateChg](#page-48-6) routine shall check if the BSW Mode Manager is initialized. In case the BswM is not initialized, the BswM shall ignore the mode request and report to the Default Error Tracer with the error code BSWM\_E\_UNINIT.c*[\(SRS\\_-](#page-16-7)*

<span id="page-48-3"></span>**[SWS\_BswM\_00268]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the [BswM\\_-](#page-48-6) [EthIf\\_PortGroupLinkStateChg](#page-48-6) parameters shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

49 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

PortGroupState The state of the port group. State is derived from the physical link

Port group has link up.

of the Ethernet Transceiver: ETHTRCV\_LINK\_STATE\_DOWN == Port group has link down. ETHTRCV\_LINK\_STATE\_ACTIVE ==

value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-48-0"></span>**8.3.12 BswM\_EthIf\_PortGroupLinkStateChg**

*Service Name* BswM\_EthIf\_PortGroupLinkStateChg

**)**

*Syntax* void BswM\_EthIf\_PortGroupLinkStateChg **(**

<span id="page-48-5"></span>**[SWS\_BswM\_91001]** d

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*[BSW\\_00406\)](#page-16-7)*

*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

*Available via* BswM\_EthIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-49-0"></span>**8.3.13 BswM\_EthSM\_CurrentState**

*Service Name* BswM\_EthSM\_CurrentState

**)**

*Syntax* void BswM\_EthSM\_CurrentState **(**

*Description* Function called by EthSM to indicate its current state.

NetworkHandleType Network,

EthSM\_NetworkModeStateType CurrentState

*Parameters (in)* Network The Ethernet channel that the indicated state corresponds to.

<span id="page-49-3"></span>**[SWS\_BswM\_00081]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error

<span id="page-49-2"></span>**[SWS\_BswM\_00097]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

*Parameters (in)* Network The FlexRay cluster that the indicated state corresponds to.

CurrentState The corrent state of the FlexRay cluster. 5

50 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

NetworkHandleType Network, FrSM\_BswM\_StateType CurrentState

CurrentState The current state of the Ethernet channel.

<span id="page-49-4"></span>**[SWS\_BswM\_00050]** d

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EthSM.h

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-49-1"></span>**8.3.14 BswM\_FrSM\_CurrentState**

*Service Name* BswM\_FrSM\_CurrentState

**)**

*Syntax* void BswM\_FrSM\_CurrentState **(**

<span id="page-49-5"></span>**[SWS\_BswM\_00051]** d

*Service ID [hex]* 0x0c

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

<span id="page-50-5"></span>**[SWS\_BswM\_00082]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error

<span id="page-50-4"></span>**[SWS\_BswM\_00099]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

Std\_VersionInfoType**\*** VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of the module.

51 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Description* Function called by FrSM to indicate its current state.

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*Available via* BswM\_FrSM.h

<span id="page-50-0"></span>**8.3.15 BswM\_GetVersionInfo**

*Service Name* BswM\_GetVersionInfo

*Syntax* void BswM\_GetVersionInfo **(**

*Description* Returns the version information of this module.

**)**

c*[\(SRS\\_BSW\\_00407,](#page-16-9) [SRS\\_BSW\\_00003\)](#page-15-8)*

<span id="page-50-2"></span>**[SWS\_BswM\_00003]** d

*Service ID [hex]* 0x01

*Return value* None

*Available via* BswM.h

<span id="page-50-1"></span>**8.3.16 BswM\_Init**

<span id="page-50-3"></span>**[SWS\_BswM\_00002]** d

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* BswM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM.h

*[\(SRS\\_BSW\\_00101\)](#page-15-2)*

<span id="page-51-5"></span>**[SWS\_BswM\_00165]** d

*Sync/Async* Synchronous

*Syntax* void BswM\_Init **(**

*Reentrancy* Conditionally Reentrant

*[SRS\\_BSW\\_00358,](#page-15-10) [SRS\\_BSW\\_00414\)](#page-16-11)*

BSW Mode Manager.c*[\(SRS\\_BSW\\_00101\)](#page-15-2)*

ized before it can be called.c*[\(SRS\\_BSW\\_00467\)](#page-16-12)*

BSWM\_E\_PARAM\_CONFIG.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

<span id="page-51-0"></span>**8.3.17 BswM\_J1939DcmBroadcastStatus**

*Service Name* BswM\_J1939DcmBroadcastStatus

**)**

*Syntax* void BswM\_J1939DcmBroadcastStatus **(**

uint16 NetworkMask

**)**

*Description* Initializes the BSW Mode Manager.

<span id="page-51-6"></span>const BswM\_ConfigType **\*** ConfigPtr

c*[\(SRS\\_BSW\\_00344,](#page-15-9) [SRS\\_BSW\\_00404,](#page-16-5) [SRS\\_BSW\\_00405,](#page-16-10) [SRS\\_BSW\\_00101,](#page-15-2)*

The Reentrancy for the [BswM\\_Init](#page-51-6) API is set to "Conditionally reentrant" for support of implementations where the BswM is instantiated in multiple partitions (e.g. in single

<span id="page-51-1"></span>**[SWS\_BswM\_00043]** dThis routine initializes the BSW Mode Manager. After execution of this routine the BSW Mode Manager is ready to arbitrate incoming mode requests.c

<span id="page-51-2"></span>**[SWS\_BswM\_00044]** dThis routine shall initialize all module global variables of the

<span id="page-51-4"></span>**[SWS\_BswM\_00118]** dBswM\_Init shall only require the OS and the SchM to be initial-

<span id="page-51-3"></span>**[SWS\_BswM\_00045]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the contents of the given configuration set shall be checked for being within the allowed boundaries. If an error is detected the initialization of the BSW Mode Manager shall not be executed and the error shall be reported to the Default Error Tracer with the value

<span id="page-51-7"></span>5

52 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Parameters (in)* ConfigPtr Pointer to post-build configuration data

core systems using multiple BSW partitions OR in multi-core systems.

position within this mask corresponds to the ComMChannel.Com MChannelId for the communication channel (so ComMChannelID 0 is represented by bit 0). The meaning for each bit is: 1: Network enabled, 0: Network disabled. Note: only the first 16 communication channel IDs can be supported by this API.

4

*Description* This API tells the BswM the desired communication status of the available networks. The status will typically be activated via COM I-PDU group switches.

<span id="page-52-3"></span>**[SWS\_BswM\_00249]** dThe [BswM\\_J1939DcmBroadcastStatus](#page-51-7) parameter NetworkMask is a bitmask where the bit position corresponds to the ComMChannel. ComMChannelId which is referenced by the [BswMJ1939DcmBroadcastStatus](#page-91-2)[.](#page-92-2) [BswMJ1939DcmChannelRef](#page-92-2) parameter. For rule processing, the BswM shall use the value in NetworkMask of the bit (0 or 1) which lies in the position configured by the

referenced ComMChannel.ComMChannelId.c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-52-0"></span>**8.3.18 BswM\_J1939Nm\_StateChangeNotification**

*Service Name* BswM\_J1939Nm\_StateChangeNotification

**)**

*Syntax* void BswM\_J1939Nm\_StateChangeNotification **(**

*Description* Notification of current J1939Nm state after state changes.

Nm\_StateType NmState

uint8 Node,

<span id="page-52-1"></span>NetworkHandleType Network,

Network Identification of the J1939 channel Node Identification of the J1939 node

NmState Current (new) state of the J1939 node

53 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Parameters (in)* NetworkMask Mask containing one bit for each available network. The bit

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-52-2"></span>**[SWS\_BswM\_00194]** d

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_J1939Nm.h

*Available via* BswM\_J1939Dcm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-53-0"></span>**8.3.19 BswM\_LinSM\_CurrentSchedule**

*Service Name* BswM\_LinSM\_CurrentSchedule

**)**

channel.

error code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-53-1"></span>**8.3.20 BswM\_LinSM\_CurrentState**

*Service Name* BswM\_LinSM\_CurrentState

**)**

*Syntax* void BswM\_LinSM\_CurrentState **(**

*Description* Function called by LinSM to indicate its current state.

NetworkHandleType Network, LinSM\_ModeType CurrentState

*Parameters (in)* Network The LIN channel that the indicated state corresponds to.

CurrentState The current state of the LIN channel.

5

54 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Syntax* void BswM\_LinSM\_CurrentSchedule **(**

NetworkHandleType Network,

LinIf\_SchHandleType CurrentSchedule

*Parameters (in)* Network The LIN channel that the schedule table switch have occurred on.

*Description* Function called by LinSM to indicate the currently active schedule table for a specific LIN

<span id="page-53-2"></span>**[SWS\_BswM\_00086]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error the BswM shall ignore the schedule indication and report the error to the Default Error Tracer with the

CurrentSchedule The currently active schedule table of the LIN channel.

<span id="page-53-4"></span>**[SWS\_BswM\_00058]** d

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-53-3"></span>**[SWS\_BswM\_00052]** d

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_LinSM.h

4

<span id="page-54-3"></span>**[SWS\_BswM\_00083]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error

<span id="page-54-1"></span>**[SWS\_BswM\_00101]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

*Parameters (in)* Network The LIN channel that the LinTp mode request relates to. LinTpRequestedMode The requested LIN TP mode.

*Description* Function called by LinTP to request a mode for the corresponding LIN channel. The LinTp\_ Mode correlates to the LIN schedule table that should be used.

<span id="page-54-4"></span>**[SWS\_BswM\_00112]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-54-2"></span>**[SWS\_BswM\_00113]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter LinTpRequestedMode shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default

55 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

NetworkHandleType Network, LinTp\_Mode LinTpRequestedMode

*Available via* BswM\_LinSM.h

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-54-0"></span>**8.3.21 BswM\_LinTp\_RequestMode**

*Service Name* BswM\_LinTp\_RequestMode

**)**

*Syntax* void BswM\_LinTp\_RequestMode **(**

<span id="page-54-5"></span>**[SWS\_BswM\_00156]** d

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_LinTp.h

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_-](#page-15-6)*

*[00323\)](#page-15-6)*

<span id="page-55-3"></span>**[SWS\_BswM\_00235]** d

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_Nm.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

**[SWS\_BswM\_91002]** d

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_Nm.h

<span id="page-55-0"></span>**8.3.22 BswM\_Nm\_CarWakeUpIndication**

*Service Name* BswM\_Nm\_CarWakeUpIndication

**)**

*Syntax* void BswM\_Nm\_CarWakeUpIndication **(**

*Description* Function called by Nm to indicate a CarWakeup.

<span id="page-55-1"></span>**8.3.23 BswM\_Nm\_StateChangeNotification**

*Service Name* BswM\_Nm\_StateChangeNotification

**)**

*Syntax* void BswM\_Nm\_StateChangeNotification **(**

NetworkHandleType Network, Nm\_StateType currentState

currentState Current (new) state of the Nm-channel

56 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Parameters (in)* Network Identification of the Nm-channel

*Description* Notification of current Nm state after state changes.

<span id="page-55-2"></span>NetworkHandleType Network

*Parameters (in)* Network Identification of the Nm-Channel

<span id="page-56-0"></span>**8.3.24 BswM\_NvM\_CurrentBlockMode**

*Service Name* BswM\_NvM\_CurrentBlockMode

**)**

*Syntax* void BswM\_NvM\_CurrentBlockMode **(**

the error code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-56-1"></span>**8.3.25 BswM\_NvM\_CurrentJobMode**

*Service Name* BswM\_NvM\_CurrentJobMode

**)**

*Syntax* void BswM\_NvM\_CurrentJobMode **(**

<span id="page-56-5"></span>**[SWS\_BswM\_00152]** d

*Service ID [hex]* 0x17

*Sync/Async* Synchronous *Reentrancy* Reentrant

NvM\_BlockIdType Block,

NvM\_RequestResultType CurrentBlockMode

*Parameters (in)* Block The Block that the new NvM Mode corresponds to.

*Description* Function called by NvM to indicate the current block mode of an NvM block.

CurrentBlockMode The current block mode of the NvM block.

<span id="page-56-3"></span>**[SWS\_BswM\_00109]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the block mode indication and report the error to the Default Error Tracer with

<span id="page-56-2"></span>**[SWS\_BswM\_00110]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter CurrentBlockMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the block mode indication and report the error to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_-](#page-15-6)*

NvM\_MultiBlockRequestType MultiBlockRequest,

NvM\_RequestResultType CurrentJobMode

*Parameters (in)* MultiBlockRequest Indicates which multi block service this callback refers to. 5

57 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-56-4"></span>**[SWS\_BswM\_00104]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*[00323\)](#page-15-6)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_NvM.h

4

*Description* Function called by NvM to inform the BswM about the current state of a multi block job.

<span id="page-57-3"></span>**[SWS\_BswM\_00153]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the job mode indication and report the error to the Default Error Tracer with the

<span id="page-57-1"></span>**[SWS\_BswM\_00154]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter MultiBlockRequest shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the job mode indication and report the error to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_-](#page-15-6)*

> <span id="page-57-5"></span>BswM\_UserType requesting\_user, BswM\_ModeType requested\_mode

requested\_mode The requested mode.

that does not have a specific mode request interface.

*Description* Generic function call to request modes. This function shall only be used by other BSW modules

<span id="page-57-2"></span>**[SWS\_BswM\_00077]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall

58 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Parameters (in)* requesting\_user The user that requests the mode

c*[\(SRS\\_ModeMgm\\_09179,](#page-17-1) [SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*[00323\)](#page-15-6)*

*Available via* BswM\_NvM.h

<span id="page-57-0"></span>**8.3.26 BswM\_RequestMode**

*Service Name* BswM\_RequestMode

*Syntax* void BswM\_RequestMode **(**

**)**

<span id="page-57-4"></span>**[SWS\_BswM\_00046]** d

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

error code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

BlockRequest

CurrentJobMode Current state of the multi block job indicated by parameter Multi

ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-58-1"></span>**[SWS\_BswM\_00089]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter requested\_mode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

<span id="page-58-2"></span>**[SWS\_BswM\_00090]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter requesting\_user shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

with the value BSWM\_E\_REQ\_USER\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

uint16 SdClientServiceHandleId,

*Parameters (in)* SdClientServiceHandleId HandleId to identify the ClientService

Sd\_ClientServiceCurrentStateType CurrentClientState

CurrentClientState Current state of the ClientService

*Description* Function called by Service Discovery to indicate current state of the Client Service (available/

<span id="page-58-4"></span>**[SWS\_BswM\_00205]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-58-3"></span>**[SWS\_BswM\_00206]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter CurrentClientState shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer

59 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-58-0"></span>**8.3.27 BswM\_Sd\_ClientServiceCurrentState**

*Service Name* BswM\_Sd\_ClientServiceCurrentState

**)**

down).

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

*Syntax* void BswM\_Sd\_ClientServiceCurrentState **(**

<span id="page-58-5"></span>**[SWS\_BswM\_00204]** d

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Sd.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-59-0"></span>**8.3.28 BswM\_Sd\_ConsumedEventGroupCurrentState**

*Syntax* void BswM\_Sd\_ConsumedEventGroupCurrentState **(**

SdConsumedEventGroup

ConsumedEventGroup

(available/down).

uint16 SdConsumedEventGroupHandleId,

*Parameters (in)* HandleId to identify the Consumed Eventgroup

*Description* Function called by Service Discovery to indicate current status of the Consumed Eventgroup

<span id="page-59-3"></span>**[SWS\_BswM\_00208]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-59-2"></span>**[SWS\_BswM\_00209]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter ConsumedEventGroupState shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_-](#page-15-6)*

Sd\_ConsumedEventGroupCurrentStateType ConsumedEventGroupState

Status of the Consumed Eventgroup

*Service Name* BswM\_Sd\_ConsumedEventGroupCurrentState

**)**

HandleId

State

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-59-1"></span>**8.3.29 BswM\_Sd\_EventHandlerCurrentState**

*Service Name* BswM\_Sd\_EventHandlerCurrentState

**)**

*Syntax* void BswM\_Sd\_EventHandlerCurrentState **(**

uint16 SdEventHandlerHandleId,

Sd\_EventHandlerCurrentStateType EventHandlerStatus

5

60 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-59-4"></span>**[SWS\_BswM\_00207]** d

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Sd.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-59-5"></span>**[SWS\_BswM\_00210]** d

*Service ID [hex]* 0x20

*Sync/Async* Synchronous

*[00323\)](#page-15-6)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

*Description* Function called by Service Discovery to indicate current status of the EventHandler (requested/

<span id="page-60-2"></span>**[SWS\_BswM\_00211]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-60-1"></span>**[SWS\_BswM\_00212]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the parameter EventHandlerStatus shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-15-6)*

EventHandlerStatus Status of the EventHandler

*Parameters (in)* SdEventHandlerHandleId HandleId to identify the EventHandler

released).

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-60-0"></span>**8.3.30 BswM\_SoAd\_SoConModeChg**

*Service Name* BswM\_SoAd\_SoConModeChg

**)**

*Syntax* void BswM\_SoAd\_SoConModeChg **(**

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType State

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Description* Function called by SoAd to notify state changes of a socket connection.

State The state of the SoAd socket connection.

61 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Parameters (in)* SoConId The socket connection index.

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Sd.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

**[SWS\_BswM\_91005]** d

*Service ID [hex]* 0x2a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Sync/Async* Synchronous

*Available via* BswM\_SoAd.h

<span id="page-61-0"></span>**8.3.31 BswM\_WdgM\_RequestPartitionReset**

*Service Name* BswM\_WdgM\_RequestPartitionReset (obsolete) *Syntax* void BswM\_WdgM\_RequestPartitionReset **(**

<span id="page-61-4"></span>ApplicationType Application

*Parameters (in)* Application The identifier of an OS-Application

<span id="page-61-5"></span>**[SWS\_BswM\_00134]**{OBSOLETE} dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-reentrant.

<span id="page-61-8"></span>5

62 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

*Description* Function called by WdgM to request a partition reset. **Tags:** atp.Status=obsolete

with the error code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

<span id="page-61-7"></span>**[SWS\_BswM\_00157]**{OBSOLETE} d

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_WdgM.h

<span id="page-61-1"></span>**8.4 Call-back notifications**

<span id="page-61-2"></span>**8.5 Scheduled functions**

<span id="page-61-3"></span>**8.5.1 BswM\_MainFunction**

*Service Name* BswM\_MainFunction

<span id="page-61-6"></span>**[SWS\_BswM\_00053]** d

There are no call-back notifications in the BswM.

**)**

4

<span id="page-62-5"></span>**[SWS\_BswM\_00075]** dThe [BswM\\_MainFunction](#page-61-8) shall perform evaluation of all rules that uses at least one mode request with configuration parameter [BswMRequestPro-](#page-79-0)

This chapter defines all interfaces that are required to fulfill the core functionality of the

According to [\[SWS\\_BswM\\_00039\]](#page-29-6), the BswM can call any function in the AUTOSAR BSW. The following table contains a list of specific functions which may be useful in

Com\_DisableReceptionDM Com.h Disables the reception deadline monitoring for the

5

63 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

I-PDUs within the given I-PDU group.

[cessing](#page-79-0) set to BSWM\_DEFERRED as input.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

In this chapter all external interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

*Syntax* void BswM\_MainFunction **(** void **)**

*Description* Main function of the BswM

*Available via* SchM\_BswM.h

<span id="page-62-0"></span>**8.6 Expected Interfaces**

<span id="page-62-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-62-3"></span>**[SWS\_BswM\_00007]** d

There are no mandatory interfaces.

<span id="page-62-2"></span>**8.6.2 Optional Interfaces**

<span id="page-62-4"></span>**[SWS\_BswM\_00008]** d

implementing BswM functionality.

c*[\(SRS\\_BSW\\_00384\)](#page-15-11)*

module.

*Service ID [hex]* 0x03

c*[\(SRS\\_BSW\\_00425\)](#page-16-13)*

I-PDUs within the given I-PDU group.

signal groups have to be (re-)initialized.

I-PDU, the call will have no effect.

Bus State Managers to get the current

IpduGroupStop().

Mode(...))

module

all channels)

Note:

cyclic I-PDUs will be sent out cyclically after the call of Com\_IpduGroupStart(). If Initialize is true all I-PDUs of the I-PDU group shall be (re-)initialized before the I-PDU group is started. That is they shall behave like after a start-up of COM, for example the old\_value of the filter objects and shadow buffers of

cyclic I-PDUs will be stopped after the call of Com\_

transmission mode of the I-PDU referenced by Pdu Id to Mode. In case the transmission mode changes, the new mode shall immediately be effective (see SWS\_Com\_00239). In case the requested transmission mode was already active for this

ComM shall use the corresponding interfaces of the

Communication Mode of the network. (Call to Bus State Manager API: XXXSM \_GetCurrentCom

Communication Mode of the corresponding user.

Communication Mode of the corresponding user.

Communication Manager. After a call to ComM\_De Init() ComM should have status COMM\_UNINIT, and a new call to ComM\_Init needed to make sure Com M restart internal state machines to defailt values.

changing from COMM\_NO\_COMMUNICATION to a higher Communication Mode. (See also ComM\_ LimitECUToNoComMode, same functionality but for

channels) for changing from COMM\_NO\_ COMMUNICATION to a higher Communication Mode. (See also ComM\_LimitChannelToNoCom Mode, same functionality but for a specific channels)

COMM\_FULL\_COMMUNICATION user requests.

The following modes are no vaild user requests, since they are used as internal modes:

5

for the corresponding channel.

4

Com\_EnableReceptionDM Com.h Enables the reception deadline monitoring for the

Com\_IpduGroupStart Com.h Starts a preconfigured I-PDU group. For example,

Com\_IpduGroupStop Com.h Stops a preconfigured I-PDU group. For example,

Com\_SwitchIpduTxMode Com.h The service Com\_SwitchIpduTxMode sets the

ComM\_GetCurrentComMode ComM.h Function to query the current Communication Mode.

ComM\_GetInhibitionStatus ComM.h Returns the inhibition status of a ComM channel.

ComM\_GetStatus ComM.h Returns the initialization status of the AUTOSAR

ComM\_GetVersionInfo ComM.h This function returns the version information of this

ComM\_LimitChannelToNoComMode ComM.h Changes the inhibition status for the channel for

ComM\_LimitECUToNoComMode ComM.h Changes the inhibition status for the ECU (=all

ComM\_ReadInhibitCounter ComM.h This function returns the amount of rejected

ComM\_RequestComMode ComM.h Requesting of a Communication Mode by a user.

5

64 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

ComM\_PreventWakeUp ComM.h Changes the inhibition status COMM\_NO\_WAKEUP

ComM\_GetMaxComMode ComM.h Function to query the maximum allowed

ComM\_GetRequestedComMode ComM.h Function to query the currently requested

*API Function Header File Description*

used for synchronization at shutdown) - COMM\_FULL\_COMMUNICATION\_WITH\_ WAKEUP\_REQUEST (this mode is used internally within the ComM channel statemachine to trigger the lower layers to request a wakeup on the network if the used hardware support such a feature. (e.g. Ethernet hardware which is compatible with OA

The following modes are valid user requests:

action which is performed during idle time of the OS (e.g. if no Task/ISR is active). It can be used to implement energy savings. The real idle modes are hardware dependent and not standardized. The default idle mode on each core is IDLE\_NO\_HALT.

initializations to be called by the BSW Mode

a sleep mode, Reset or OFF depending on the

shall be forwarded to EthSwt by calling EthSwt\_Set SwitchPortMode for all EthSwtPorts referenced by

clusters of the ECU to a receive only mode.

offline (only Request for AC supported) or online.

previously selected shutdown target.

Ports to ETH\_MODE\_ACTIVE

indicate ECU state changes.

changed on one LIN network.

- COMM\_NO\_COMMUNICATION - COMM\_FULL\_COMMUNICATION. The communication request could also be released due

to a ComM communication inhibition

COMMUNICATION request Counter.

TC10).

chapter 10.2.2)

Manager.

Switch.

the port group.

offline or online.

OnlyMode.

4 - COMM\_SILENT\_COMMUNICATION (this mode is

4

ComM\_ResetInhibitCounter ComM.h This function resets the Inhibited COMM\_FULL\_

ComM\_SetECUGroupClassification ComM.h Changes the ECU Group Classification status (see

ControlIdle Os.h This API allows the caller to select the idle mode

EcuM\_GoDownHaltPoll EcuM.h Instructs the ECU State Manager module to go into

EcuM\_SetState EcuM.h Function called by BswM to notify about State

EthIf\_StartAllPorts EthIf.h Request to set all configured and affected EthSwt

EthIf\_SwitchPortGroupRequestMode EthIf.h Request a mode for the EthIfSwtPortGroup. The call

FrSm\_AllSlots FrSm.h This API function can be used to leave the KeySlot

FrSm\_SetEcuPassive FrSm.h This API function can be used to set all FlexRay

IdsM\_BswM\_StateChanged IdsM\_Cbk.h This callback function is invoked by the BswM to

J1939Dcm\_SetState J1939Dcm.h Changes the communication state of J1939Dcm to

J1939Rm\_SetState J1939Rm.h Changes the communication state of J1939Rm to

LinSM\_ScheduleRequest LinSM.h The upper layer requests a schedule table to be

5

65 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

Det\_ReportError Det.h Service to report development errors. EcuM\_AL\_DriverInitBswM\_<x> EcuM.h This callback shall provide BSW module

*API Function Header File Description*

configured as CAN).

configured as CAN).

requested yet.

purpose <BusNm>\_DisableCommunication shall be called in case NmBusType is not set to NM\_ BUSNM\_LOCALNM (e.g. CanNm\_Disable Communication function is called if channel is

purpose <BusNm>\_EnableCommunication shall be called in case NmBusType is not set to NM\_ BUSNM\_LOCALNM. (e.g. CanNm\_Enable Communication function is called if channel is

example, OfferService entries will be sent out after the call of Sd\_ServiceGroupStart() for all Server Servives of a SdServiceGroup, which are not

example, StopOfferService entries will be sent out after the call of Sd\_ServiceGroupStop() for all ServerServices of a SdServiceGroup, which are not

requested by another SdServiceGroup.

4

Nm\_DisableCommunication Nm.h Disables the NM PDU transmission ability. For that

Nm\_EnableCommunication Nm.h Enables the NM PDU transmission ability. For that

Sd\_ServiceGroupStart Sd.h Starts a preconfigured SdServiceGroup. For

Sd\_ServiceGroupStop Sd.h Stops a preconfigured SdServiceGroup. For

This chapter defines the AUTOSAR Interfaces of the Basic Software Mode Manager Service (BswM). The definitions in this section are interpreted to be in ARPackage

*Interface-Ref* {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/BswMModeRequestSource/

5

66 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

BswMSwcModeNotification.BswMSwcModeNotificationModeDeclarationGroupPrototype

*API Function Header File Description*

c*[\(SRS\\_BSW\\_00384\)](#page-15-11)*

<span id="page-65-0"></span>**8.7 Service Interfaces**

<span id="page-65-1"></span>**8.7.1 Scope of this Chapter**

AUTOSAR/Services/BswM.

<span id="page-65-4"></span>**[SWS\_BswM\_00200]** d

*Description* –

*Kind* RequiredPort

<span id="page-65-3"></span>**8.7.2.1 BswM\_modeNotificationPort**

*Name* modeNotificationPort\_{ArbName}\_{ModeName}

Ref)}.parent

<span id="page-65-2"></span>**8.7.2 Ports**

4

<span id="page-66-2"></span>**[SWS\_BswM\_00266]** dIf the [BswMDevErrorDetect](#page-151-0) switch is enabled, BswM\_modeNotificationPort shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the notification and report the error to the

RequestSource/BswMSwcModeNotification.SHORT-NAME)}

Default Error Tracer with the error code BSWM\_E\_UNINITc*[\(SRS\\_BSW\\_00406\)](#page-16-7)*

*Interface-Ref* {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort.BswMModeRequest

*Interface-Ref* {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.BswMModeSwitchInterfaceRef)}

*Variation* {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.BswMModeSwitchInterfaceRef} !=

67 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

ModConName = {ecuc(BswM/BswMConfig/BswMModeControl.SHORT-NAME)}

SwitchName = {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.SHORT-NAME)}

*Variation* ArbName = {ecuc(BswM/BswMConfig/BswMArbitration.SHORT-NAME)}

ModeName = {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/BswMMode

Source.BswMSwcModeRequest.BswMSwcModeRequestVariableDataPrototypeRef)}.parent

ReqName = {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort.SHORT-NAME)}

*Variation* ArbName = {ecuc(BswM/BswMConfig/BswMArbitration.SHORT-NAME)}

c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

<span id="page-66-3"></span>**[SWS\_BswM\_00201]** d

*Description* –

*Kind* RequiredPort

c*[\(SRS\\_ModeMgm\\_09179\)](#page-17-1)*

<span id="page-66-4"></span>**[SWS\_BswM\_00202]** d

*Description* –

*Kind* ProvidedPort

c*[\(SRS\\_ModeMgm\\_09182\)](#page-17-5)*

<span id="page-66-1"></span>**8.7.2.3 BswM\_modeSwitchPort**

NULL

<span id="page-66-0"></span>**8.7.2.2 BswM\_modeRequestPort**

*Name* modeRequestPort\_{ArbName}\_{ReqName}

*Name* modeSwitchPort\_{ModConName}\_{SwitchName}

nelRef

ChannelRef

ProtocolPort

SwitchPortGroupRef

DcmChannelRef

State / BswMEcuMRUNRequest

PortGroupIdx / BswMEthIf

NetworkMask / BswMJ1939

Network / BswMJ1939NmChannelRef, Node / BswMJ1939Nm

SdClientServiceHandleId / BswMSdClientMethodsRef

SdConsumedEventGroupHandleId / BswMSdConsumedEvent

cRef

Ref

Ref

NodeRef

Ref

Ref

Ref

Service

RequesterId

GroupRef

tion Network / BswMNmChannelRef

Ref

<span id="page-67-0"></span>**8.8 API to Request Port Mappings**

BswM\_BswMPartitionRestarted BswMPartitionRestarted -

BswM\_ComM\_InitiateReset BswMComMInitiateReset - BswM\_Dcm\_ApplicationUpdated BswMDcmApplicationUpdated

BswM\_EcuM\_CurrentState BswMEcuMIndication -

Chg

Status

tion BswMNmCarWakeUpIndication -

State

CurrentState

Notification BswMJ1939NmIndication

BswM\_EcuM\_RequestedState BswMEcuMRUNRequestIndication

correspond to which API parameter(s)

BswM\_Dcm\_Communication-

BswM\_EthIf\_PortGroupLink

BswM\_J1939DcmBroadcast

BswM\_J1939Nm\_StateChange

BswM\_Nm\_CarWakeUpIndica-

BswM\_Nm\_StateChangeNotifi-

BswM\_Sd\_ClientServiceCur-

BswM\_Sd\_ConsumedEvent

GroupCurrentState

StateChg

Status

cation

rentState

<span id="page-67-1"></span>**[SWS\_BswM\_00283]** dThe following table describes which request port shall be triggered when an API is called. In addition, it describes which configuration parameter(s)

**API Request Port API / Config-parameter pairs**

BswM\_CanSM\_CurrentState BswMCanSMIndication Network / BswMCanSMChan-

BswM\_ComM\_CurrentMode BswMComMIndication Network / BswMComMChannel-

Indication -

Mode\_CurrentState BswMDcmComModeRequest Network / BswMDcmComM

BswM\_EcuM\_CurrentWakeup BswMEcuMWakeupSource source / BswMEcuMWakeupSr-

BswMEthIfPortGroupLinkState-

BswM\_EthSM\_CurrentState BswMEthSMIndication Network / BswMEthSMChannel-

BswM\_FrSM\_CurrentState BswMFrSMIndication Network / BswMFrSMChannel-

BswM\_LinSM\_CurrentSchedule BswMLinScheduleIndication Network / BswMLinSMChannel

BswM\_LinSM\_CurrentState BswMLinSMIndication Network / BswMLinSMChannel

BswM\_LinTp\_RequestMode BswMLinTpModeRequest Network / BswMLinTpChannel

BswMNmStateChangeNotifica-

BswM\_RequestMode BswMGenericRequest requesting\_user / BswMMode

BswMSdClientServiceCurrent

BswMSdConsumedEventGroup

68 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

BswM\_NvM\_CurrentBlockMode BswMNvMRequest Block / BswMNvMBlockRef BswM\_NvM\_CurrentJobMode BswMNvMJobModeIndication MultiBlockRequest / BswMNvm

BswMJ1939DcmBroadcast

BswM\_ComM\_CurrentPNCMode BswMComMPncRequest PNC / BswMComMPncRef

«module» BswM

> ModeArbitration() BswActions()

**API Request Port API / Config-parameter pairs**

BswMSdEventHandlerCurrent

BswMWdgMRequestPartition Reset -

**Table 8.1: API to Request Port Mappings**

BSW Task (OS task or cyclic call)

Rte\_Read\_<p>\_<o>(Rte\_Instance, void) :Std\_ReturnType

**Figure 9.1: Deferred operation of BswM**

69 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

Rte\_Switch\_<p>\_<o>(Std\_ReturnType, Rte\_Instance,

BswM\_MainFunction()

State

BswM\_Sd\_EventHandlerCur-

c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

<span id="page-68-0"></span>**9 Sequence diagrams**

Rte\_Write\_<p>\_<o>(Std\_ReturnType, Rte\_Instance, void)

Rte\_Feedback\_<p>\_<o>()

<span id="page-68-1"></span>**9.1 Deferred operation of BswM**

«module» Rte

loop cyclic task of BswM

Rte\_ModeType\_<M>)

BswM\_WdgM\_RequestPartition

rentState

«SW-C» SWC

Reset

AUTOSAR CP R21-11

SdEventHandlerHandleId / BswMSdEventHandlerRef

> «module» BSW Modules

ModeArbitration()

BSW\_Actions()

«module» BswM

During immediate operation the request from the SWC (data receive event) triggers the mode arbitration

runnable in the BswM.

**Figure 9.2: Immediate operation of BswM**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-69-2) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-70-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

70 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

Chapter [10.3](#page-157-1) specifies published information of the module BSW Mode Manager.

intend to leave Chapter [10.1](#page-69-2) in the specification to guarantee comprehension.

ModeArbitrationRunnable()

Rte\_Switch\_<p>\_<o>(Std\_ReturnType, Rte\_Instance,

<span id="page-69-0"></span>**9.2 Immediate operation of BswM**

«module» Rte

Rte\_ModeType\_<M>)

<span id="page-69-1"></span>**10 Configuration specification**

«SW-C» SWC

Rte\_Instance, void)

Rte\_Write\_<p>\_<o>(Std\_ReturnType,

BSW Mode Manager.

SWS\_BSWGeneral.

<span id="page-69-2"></span>**10.1 How to read this chapter**

AUTOSAR CP R21-11

«module» BSW Modules

<span id="page-70-0"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-18-0) and Chapter [8.](#page-38-1)

**Module SWS Item** ECUC\_BswM\_01063

**SWS Item** [ECUC\_BswM\_00895]

**Container Name** BswMConfig **Parent Container** [BswM](#page-70-4)

**Parent Container** [BswMConfig](#page-70-3)

**Type** Reference to EcucPartition

false

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

<span id="page-70-4"></span>true

COMPILE

**Container Name Multiplicity Scope / Dependency**

per partition.

**Name** BswMPartitionRef [ECUC\_BswM\_00984]

**Module Name** BswM

respective type.

<span id="page-70-1"></span>**10.2.1 BswM**

**Post-Build Variant**

**Supported Config**

**Included Containers**

<span id="page-70-2"></span>**10.2.2 BswMConfig**

**Configuration Parameters**

**Support**

**Variants**

The following chapters summarize all configuration parameters. The detailed meanings

Note for implementers: For some [BswMModeRequestSource](#page-82-1)s and [BswMAvail](#page-109-1)[ableActions](#page-109-1), a naming convention is used to map certain configuration parameter enumeration values with the underlying function parameter value used in the implementation. In this naming convention, the configuration parameter enumeration label is the same as the mapped function parameter enumeration label, but prefixed with "BSWM\_". For example: the [BswMEthIfSwitchPortGroupRequestMode](#page-122-1) value BSWM\_ETH\_MODE\_ACTIVE corresponds to the value of ETH\_MODE\_ACTIVE of the

**Module Description** Configuration of the BswM (Basic SW Mode Manager) module.

[BswMConfig](#page-70-3) 1..\* This container contains the configuration parameters

[BswMGeneral](#page-149-2) 1 General configuration parameters of the Basic SW

**Description** This container contains the configuration parameters and sub

**Description** This references the partition the BswM shall run inside.

71 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-70-3"></span>Mode Manager.

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container exists once per partition.

containers of the AUTOSAR BswM module. This container exists once

and sub containers of the AUTOSAR BswM module.

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[BswMDataTypeMapping](#page-107-2)

<span id="page-71-0"></span>**10.2.3 BswMArbitration**

**Configuration Parameters**

**Included Containers**

**SWS Item** [ECUC\_BswM\_00801] **Container Name** BswMArbitration **Parent Container** [BswMConfig](#page-70-3)

**Container Name Multiplicity Scope / Dependency**

**Scope / Dependency** scope: local

false

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

[BswMArbitration](#page-71-1) 1 This container includes all configuration sub-containers

[BswMModeControl](#page-107-3) 1 This container includes all configuration sub-containers

<span id="page-71-1"></span>of the BswM.

**Description** This container includes all configuration sub-containers and

[BswMEventRequestPort](#page-78-2) 0..\* Each instance of this container defines an event which

[BswMLogicalExpression](#page-72-1) 0..\* This container describes the logical expressions that

[BswMModeCondition](#page-74-7) 0..\* This container describes the BswM mode conditions that

72 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

a logical expression.

functionality of the BswM.

and parameters related to the mode arbitration

and parameters related to the mode control functionality

can be sent to the BswM. Basic Software Modules may

can be used either by itself to form a rule or as a part of

send these events to the BswM by calling the corresponding BswM C-API (for example:

can be used for the mode arbitration. The logical expressions are built of a set of arguments and a logical operator. Each argument can either be a mode condition or a sub-expression to allow definition of more complex logical expressions. There may be an unlimited number of arguments in each logical expression. Note that the order of evaluation of the expressions is not defined.

BswM\_ComM\_InitiateReset()).

0..1 Collection of references to DataTypeMappingSet.

parameters related to the mode arbitration functionality of the BswM.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Value**

**Class**

[Sets](#page-107-2)

**Multiplicity**

interface that is used to requests or indicate modes from/to the BswM. These interfaces are implemented as ports or as ordinary C-functions based upon if the request is made by an SW-C or a BSW module. There are different types of mode requests: 1. Mode requests from the SW-C:s 2. Mode Requests from other BSW modules such as the DCM. 3. State/mode indications from the RTE or other BSW modules such as the bus

Note that the BswM treats all request and indications in

<span id="page-72-1"></span>arbitration rule. The rule either consists of a simple mode condition or a more complex logical expression. This container also references the action lists that shall be invoked when the rule is evaluated to True or False.

[BswMModeRequestPort](#page-78-1) 0..\* Each instance of this container defines a mode request

specific State Managers.

the exact same way.

[BswMRule](#page-104-2) 0..\* Each instance of this container describes a BswM

**Description** This container describes the logical expressions that can be used for

expressions is not defined.

**Link time** – **Post-build time** –

**Description** This parameter specifies the logical operator to be used in the logical

then this parameter will have no effect.

73 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMLogicalOperator [ECUC\_BswM\_00814]

BSWM\_NAND

the mode arbitration. The logical expressions are built of a set of arguments and a logical operator. Each argument can either be a mode condition or a sub-expression to allow definition of more complex logical expressions. There may be an unlimited number of arguments in each logical expression. Note that the order of evaluation of the

**Pre-compile time** X VARIANT-PRE-COMPILE,

expression. If the logical operator is set to something other than BSWM\_NOT, and the expression only consists of a single condition,

<span id="page-72-2"></span>VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-72-0"></span>**10.2.4 BswMLogicalExpression**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** BSWM\_AND

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_BswM\_00808] **Container Name** BswMLogicalExpression

false

**Parent Container** [BswMLogicalExpression](#page-72-1)

**Type** EcucEnumerationParamDef

**Parent Container** [BswMArbitration](#page-71-1)

VARIANT-POST-BUILD

<span id="page-73-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

In case the BswMLogicalExpression.BswMLogicalOperator equals BSWM\_NAND only two operands are supported. In case the

BswMLogicalExpression.BswMLogicalOperator equals BSWM\_NOT

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Description** This is a choice reference either to a mode condition or a

only one operand is supported.

**Post-build time** –

**Post-build time** –

<span id="page-73-0"></span>**[SWS\_BswM\_00242]** dThe BswM shall reject configurations where a [BswMLogical-](#page-72-1)[Expression](#page-72-1) has a [BswMLogicalOperator](#page-72-2) equal to BSWM\_NAND and its number

74 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Type** Choice reference to [BswMLogicalExpression, BswMModeCondition]

**Name** BswMArgumentRef [ECUC\_BswM\_00820]

sub-expression.

false

false

of [BswMArgumentRef](#page-73-1)s is not two.c*[\(SRS\\_BSW\\_00167\)](#page-15-1)*

BSWM\_NOT BSWM\_OR BSWM\_XOR

false

false

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [BswMLogicalExpression](#page-72-1)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

<span id="page-74-1"></span>**[SWS\_BswM\_00243]** dThe BswM shall reject configurations where a [BswMLogical-](#page-72-1)[Expression](#page-72-1) has a [BswMLogicalOperator](#page-72-2) equal to BSWM\_NOT and its number of

<span id="page-74-2"></span>**[SWS\_BswM\_00244]** dThe BswM shall implement BSWM\_XOR to evaluate to TRUE if an odd number of its arguments is TRUE, and evaluate to FALSE if an even number

<span id="page-74-3"></span>**[SWS\_BswM\_00245]** dThe BswM shall implement BSWM\_AND to evaluate to TRUE if all of its arguments are TRUE, and evaluate to FALSE if at least one of its arguments

<span id="page-74-4"></span>**[SWS\_BswM\_00246]** dThe BswM shall implement BSWM\_NAND to evaluate to FALSE if all of its arguments are TRUE, and evaluate to TRUE if at least one of its

<span id="page-74-5"></span>**[SWS\_BswM\_00247]** dThe BswM shall implement BSWM\_OR to evaluate to FALSE if all of its arguments are FALSE, and evaluate to TRUE if at least one of its arguments

<span id="page-74-6"></span>**[SWS\_BswM\_00248]** dThe BswM shall implement BSWM\_NOT to evaluate to FALSE if its argument is TRUE, and evaluate to TRUE if its argument is FALSE.c*[\(SRS\\_-](#page-17-0)*

**Description** This container describes the BswM mode conditions that can be used

75 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** – **Post-build time** –

<span id="page-74-7"></span>either by itself to form a rule or as a part of a logical expression.

**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-LINK-TIME, VARIANT-POST-BUILD

[BswMArgumentRef](#page-73-1)s is not one.c*[\(SRS\\_BSW\\_00167\)](#page-15-1)*

of its arguments is TRUE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

arguments is FALSE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

**SWS Item** [ECUC\_BswM\_00807] **Container Name** BswMModeCondition **Parent Container** [BswMArbitration](#page-71-1)

false

is FALSE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

is TRUE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-17-0)*

<span id="page-74-0"></span>**10.2.5 BswMModeCondition**

*[ModeMgm\\_09180\)](#page-17-0)*

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Name** BswMConditionType [ECUC\_BswM\_00815]

**Description** This parameter specifies what kind of comparison that is made for the

checked for being set or cleared (not-set).

For BSWM\_EQUALS and BSWM\_EQUALS\_NOT, the

BswMModeRequestPort port referenced by BswMConditionMode is compared with the value configured in BswMConditionValue for

For BSWM\_EVENT\_IS\_SET and BSWM\_EVENT\_IS\_CLEARED, the BswMEventRequestPort port referenced by BswMConditionMode is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

the mode request is compared to.

**Link time** X VARIANT-LINK-TIME,

<span id="page-75-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

necessary to identify the mode type and the value that

**Link time** X VARIANT-LINK-TIME,

<span id="page-75-0"></span>evaluation of the mode condition.

equality or not-equality.

BSWM\_EQUALS\_NOT BSWM\_EVENT\_IS\_CLEA

BSWM\_EVENT\_IS\_SET

**Post-build time** –

**Description** This parameter references either a mode request port or an event

**Name** BswMConditionMode [ECUC\_BswM\_00821]

request port.

false

**Container Name Multiplicity Scope / Dependency**

**Type** Choice reference to [BswMEventRequestPort,

BswMModeRequestPort]

**Post-build time** –

[BswMConditionValue](#page-76-3) 0..1 This container holds the parameters and references

76 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Parent Container** [BswMModeCondition](#page-74-7)

**Type** EcucEnumerationParamDef

RED

false

**Range** BSWM\_EQUALS

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

**Parent Container** [BswMModeCondition](#page-74-7)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

<span id="page-76-2"></span>**[SWS\_BswM\_00256] Configuration constraint for mode request comparisons and event request checking** dThe BswM shall reject configurations where [BswM-](#page-75-0)[ConditionType](#page-75-0) BSWM\_EQUALS or BSWM\_EQUALS\_NOT are configured in conjunction with a [BswMEventRequestPort](#page-78-2) port referenced by the [BswMCondi](#page-75-1)[tionMode](#page-75-1). The BswM shall reject configurations where [BswMConditionType](#page-75-0) BSWM\_EVENT\_IS\_SET or BSWM\_EVENT\_IS\_CLEARED are configured in conjunction with a [BswMModeRequestPort](#page-78-1) port referenced by the [BswMConditionMode](#page-75-1).c

**Description** This container holds the parameters and references necessary to

[BswMBswMode](#page-76-4) 0..1 This container defines the value of a mode in the BSW.

mode value. [BswMModeDeclaration](#page-77-2) 0..1 When the mode corresponds to a mode request or

**Description** This container defines the value of a mode in the BSW.

**Description** This parameter contains the symbolic name (as a string) of a certain

77 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMBswRequestedMode [ECUC\_BswM\_00866]

<span id="page-76-3"></span>identify the mode type and the value that the mode request is

0..1 This container contains parameters used to define a

<span id="page-76-4"></span>corresponding Mode Declaration is used.

mode/state that can be requested/indicated by the BSW modules.

mode indication interface the mode is defined by a mode declaration. The mode declarations are defined in the SW-C Template and hence a foreign reference to the

*[\(SRS\\_BSW\\_00167,](#page-15-1) [SRS\\_ModeMgm\\_09177\)](#page-16-0)*

**SWS Item** [ECUC\_BswM\_00816] **Container Name** BswMConditionValue **Parent Container** [BswMModeCondition](#page-74-7)

**SWS Item** [ECUC\_BswM\_00869] **Container Name** BswMBswMode **Parent Container** [BswMConditionValue](#page-76-3)

**Parent Container** [BswMBswMode](#page-76-4)

**Type** EcucStringParamDef

compared to.

**Container Name Multiplicity Scope / Dependency**

<span id="page-76-0"></span>**10.2.6 BswMConditionValue**

**Configuration Parameters**

**Container Choices**

[Value](#page-80-4)

[BswMCompuScaleMode](#page-80-4)

<span id="page-76-1"></span>**10.2.7 BswMBswMode**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Regular Expression**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-77-1"></span>**10.2.9 BswMEventRequestPort**

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Scope / Dependency** scope: local

<span id="page-77-0"></span>**10.2.8 BswMModeDeclaration**

**SWS Item** [ECUC\_BswM\_00868] **Container Name** BswMModeDeclaration **Parent Container** [BswMConditionValue](#page-76-3)

**Parent Container** [BswMModeDeclaration](#page-77-2)

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** When the mode corresponds to a mode request or mode indication

**Description** This is a foreign reference to the Mode Declaration used for the mode requests corresponding to this condition.

**Post-build time** –

78 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMModeValueRef [ECUC\_BswM\_00864]

**Type** Foreign reference to MODE-DECLARATION

false

<span id="page-77-2"></span>interface the mode is defined by a mode declaration. The mode declarations are defined in the SW-C Template and hence a foreign

reference to the corresponding Mode Declaration is used.

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Multiplicity**

**Multiplicity**

**Value**

**Class**

<span id="page-78-3"></span>VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item** [ECUC\_BswM\_01052] **Container Name** BswMEventRequestPort

false

**Parent Container** [BswMEventRequestPort](#page-78-2)

**Type** EcucEnumerationParamDef

false

**Container Name Multiplicity Scope / Dependency**

**Range** BSWM\_DEFERRED

**Scope / Dependency** scope: local

<span id="page-78-0"></span>**10.2.10 BswMModeRequestPort**

**SWS Item** [ECUC\_BswM\_00805] **Container Name** BswMModeRequestPort

**Parent Container** [BswMArbitration](#page-71-1)

**Description** Each instance of this container defines an event which can be sent to

BswM\_ComM\_InitiateReset()).

**Link time** – **Post-build time** –

**Name** BswMEventRequestProcessing [ECUC\_BswM\_01056]

BSWM\_IMMEDIATE

**Post-build time** –

**Description** This parameter defines if the processing of the mode arbitration shall

<span id="page-78-2"></span>the BswM. Basic Software Modules may send these events to the BswM by calling the corresponding BswM C-API (for example:

**Pre-compile time** X VARIANT-PRE-COMPILE,

be done immediately when an event request is received or if it shall be

1 This choice container specifies the source of the event

request. The sender of the event can be another BSW

deferred to the processing of the main function of BswM.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

<span id="page-78-1"></span>Module, such as ComM.

79 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Parent Container** [BswMArbitration](#page-71-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[BswMEventRequest](#page-81-2)

**Value**

**Class**

[Source](#page-81-2)

**Multiplicity**

**Multiplicity**

<span id="page-79-0"></span>VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-POST-BUILD

by BswM for the corresponding mode request after initialization. The initial mode value is defined by configuring either BswMBswModeInitValue or BswMCompuScaleModeValue. This container is

1 This choice container specifies the source of the mode request or state/mode indication. The requester of a mode can be both SW-C:s and other BSW Modules,

such as the bus specific State Managers.

**Description** Each instance of this container defines a mode request interface that is

the bus specific State Managers.

**Link time** – **Post-build time** –

**Description** This parameter defines if the processing of the mode arbitration shall

**Name** BswMRequestProcessing [ECUC\_BswM\_00822]

BSWM\_IMMEDIATE

**Post-build time** –

[BswMModeInitValue](#page-80-2) 0..1 This container defines the initial mode value that is used

optional.

80 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

way.

false

**Parent Container** [BswMModeRequestPort](#page-78-1)

**Type** EcucEnumerationParamDef

false

**Container Name Multiplicity Scope / Dependency**

**Range** BSWM\_DEFERRED

**Scope / Dependency** scope: local

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[BswMModeRequest](#page-82-1)

[Source](#page-82-1)

**Value**

**Class**

**Multiplicity**

**Multiplicity**

used to requests or indicate modes from/to the BswM. These

Mode Requests from other BSW modules such as the DCM. 3. State/mode indications from the RTE or other BSW modules such as

**Pre-compile time** X VARIANT-PRE-COMPILE,

interfaces are implemented as ports or as ordinary C-functions based upon if the request is made by an SW-C or a BSW module. There are different types of mode requests: 1. Mode requests from the SW-C:s 2.

Note that the BswM treats all request and indications in the exact same

be done immediately when a mode request is received or if it shall be

deferred to the processing of the main function of BswM.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

<span id="page-80-0"></span>**10.2.11 BswMModeInitValue**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

[Value](#page-80-4)

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[BswMCompuScaleMode](#page-80-4)

**Configuration Parameters**

**Scope / Dependency** scope: local

<span id="page-80-1"></span>**10.2.12 BswMCompuScaleModeValue**

**SWS Item** [ECUC\_BswM\_01039]

**Container Name** BswMCompuScaleModeValue

**Parent Container** [BswMConditionValue,](#page-76-3) [BswMModeInitValue](#page-80-2)

**SWS Item** [ECUC\_BswM\_00928] **Container Name** BswMModeInitValue **Parent Container** [BswMModeRequestPort](#page-78-1)

**Parent Container** [BswMModeInitValue](#page-80-2)

**Type** EcucStringParamDef

false

false

**Container Name Multiplicity Scope / Dependency**

**Description** This container defines the initial mode value that is used by BswM for

**Description** This parameter defines the initial mode value that is used by BswM for

<span id="page-80-3"></span>the corresponding mode request after initialization.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-80-4"></span>mode value.

**Description** This container contains parameters used to define a mode value.

81 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

0..1 This container contains parameters used to define a

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** BswMBswModeInitValue [ECUC\_BswM\_00932]

<span id="page-80-2"></span>the corresponding mode request after initialization. The initial mode value is defined by configuring either BswMBswModeInitValue or BswMCompuScaleModeValue. This container is optional.

**Name** BswMCompuConstText [ECUC\_BswM\_01041]

**Description** The value of this parameter shall match the VT member of a

**Link time** – **Post-build time** –

**Description** This is a foreign reference to the CompuMethod used for mode

**Link time** – **Post-build time** –

**Name** BswMCompuMethodRef [ECUC\_BswM\_01040]

CompuConst defined within the referenced CompuMethod

CompuScale shall be used as the mode request value.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-81-1"></span>**[SWS\_BswM\_CONSTR\_00002]** dThe value of CompuMethod.category referenced by the foreign reference of [BswMCompuMethodRef](#page-81-3) shall be TEXTTABLE.c*[\(SRS\\_BSW\\_-](#page-15-1)*

**Description** This choice container specifies the source of the event request. The

82 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-81-2"></span>sender of the event can be another BSW Module, such as ComM.

(BswMCompuMethodRef). The interval value of the corresponding

**Parent Container** [BswMCompuScaleModeValue](#page-80-4)

false

**Parent Container** [BswMCompuScaleModeValue](#page-80-4)

<span id="page-81-3"></span>requests.

**Type** Foreign reference to COMPU-METHOD

false

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-81-0"></span>**10.2.13 BswMEventRequestSource**

**SWS Item** [ECUC\_BswM\_01053] **Container Name** BswMEventRequestSource **Parent Container** [BswMEventRequestPort](#page-78-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

*[00167\)](#page-15-1)*

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

0..1 This is a request to update application data from the

0..1 This is a notification that an error occurred because the

informed about the loss of this partition.

0..1 This is an indication of a CarWakeup from the Nm.

Task of the particular partition.

0..1 This is a notification that a mode transition has been

0..1 This is a Partition Reset request from from the WdgM. This port corresponds to a call of the BswM\_WdgM\_RequestPartitionReset API.

state/mode indication. The requester of a mode can be both SW-C:s and other BSW Modules, such as the bus specific State Managers.

0..1 This is a mode request source emanating from another

of a channel in the Communication Manager.

DCM. This container does not contain any parameters since there are no further configuration needed for this

partition containing mode users of the referenced PPort was restarted by the RTE. Because the Mode Machine Instance holding the current mode can reside on that terminated partition, the Mode Manager has to be

partition containing the BswM was restarted by the RTE.

The Mode Users may lie in another (still running) partition. So the BswM has to be informed that the start of its partition is no normal startup but a restart of a single partition. This information can be used inside the Rules. This notification has to be used by the Restart

**Container Choices**

[BswMDcmApplication](#page-86-4) [UpdatedIndication](#page-86-4)

[BswMModeSwitchError](#page-95-1)

[BswMNmCarWakeUp](#page-96-3)

[BswMSwitchAck](#page-102-3) [Notification](#page-102-3)

[BswMWdgMRequest](#page-104-3) [PartitionReset](#page-104-3)

<span id="page-82-0"></span>**10.2.14 BswMModeRequestSource**

**Configuration Parameters**

**Container Choices**

[BswMBswMode](#page-84-2) [Notification](#page-84-2)

**SWS Item** [ECUC\_BswM\_00856] **Container Name** BswMModeRequestSource **Parent Container** [BswMModeRequestPort](#page-78-1)

**Container Name Multiplicity Scope / Dependency**

[Event](#page-95-1)

[Indication](#page-96-3)

**Container Name Multiplicity Scope / Dependency**

[BswMComMInitiateReset](#page-86-3) 0..1 This is an indication from the ComM to signal a shutdown.

type of request.

[BswMPartitionRestarted](#page-98-2) 0..1 This is a notification that an error occured because the

completed.

**Tags:**

**Description** This choice container specifies the source of the mode request or

BSW Module. [BswMCanSMIndication](#page-85-1) 0..1 This is an indication of the current state of the CAN

State Manager. [BswMComMIndication](#page-85-2) 0..1 This is an indication of the current communication mode

83 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-82-1"></span>atp.Status=obsolete

a Partial Network Cluster in the Communication

ECU State Manager. This container does not contain any parameters since there are no further configuration

not among the list of standardized mode requesters (i.e.

corresponds to a call of the BswM\_LinTp\_RequestMode

is identified via BswMNvmService. Possible values for

current status of the specified block. Possible Values are: NvM\_RequestResultType NVM\_REQ\_OK NVM\_REQ\_NOT\_OK NVM\_REQ\_PENDING

0..1 The source of the mode request is the Diagnostic

0..1 This is an indication of the current State of the RUN

0..1 This is a notification of the current state of an ECU State

0..1 This is an indication from the EthIf if the link state of a Ethernet interface switch port group has changed.

0..1 This is a notification of the desired broadcast status per

0..1 This is an indication of the currently active LIN Schedule

0..1 This is a LinTp mode request from the LinIf. This port

0..1 This is a notification from the Nm module that its state

this indication are the possible values of

NvM\_RequestResultType.

NVM\_REQ\_INTEGRITY\_FAILED NVM\_REQ\_BLOCK\_SKIPPED NVM\_REQ\_NV\_INVALIDATED NVM\_REQ\_CANCELED

NVM\_REQ\_REDUNDANCY\_FAILED NVM\_REQ\_RESTORED\_FROM\_ROM

0..1 Used by Service Discovery module to indicate current state of the Client Service (available/down).

0..1 Indicates the current status of the multiblock job. The job

Communication Manager.

Manager wakeup source.

needed for this type of request.

the different resource managers).

network, triggered via DM13.

network management module.

Table for a specific LIN Interface.

[BswMComMPncRequest](#page-86-5) 0..1 This is a request of the current communication mode of

[BswMEcuMIndication](#page-87-4) 0..1 This is a notification of the current operation mode of the

Request Protocol.

[BswMEthSMIndication](#page-90-1) 0..1 This is an indication of the current state of the Ethernet State Manager. [BswMFrSMIndication](#page-90-2) 0..1 This is an indication of the current state of the FlexRay State Manager. [BswMGenericRequest](#page-91-3) 0..1 This mode request originates from a requester that is

[BswMJ1939NmIndication](#page-92-3) 0..1 This is an indication of the current state of the J1939

API.

[BswMLinSMIndication](#page-93-2) 0..1 This is an indication of the current state of the LIN State Manager.

has changed.

[BswMNvMRequest](#page-98-3) 0..1 Via this Mode Request Source the NvM indicates the

84 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

Manager.

[BswMDcmComMode](#page-87-2)

[BswMEcuMRUNRequest](#page-88-2)

[BswMEthIfPortGroupLink](#page-89-2)

[BswMEcuMWakeup](#page-88-3)

[BswMJ1939Dcm](#page-91-2) [BroadcastStatus](#page-91-2)

[BswMLinSchedule](#page-93-3)

[BswMLinTpMode](#page-94-1)

[BswMNmStateChange](#page-96-4)

[BswMNvMJobMode](#page-97-1)

[BswMSdClientService](#page-99-2)

[CurrentState](#page-99-2)

[Indication](#page-93-3)

[Request](#page-94-1)

[Notification](#page-96-4)

[Indication](#page-97-1)

[Request](#page-87-2)

[Indication](#page-88-2)

[Source](#page-88-3)

[StateChg](#page-89-2)

0..1 Used by Service Discovery to indicate current status of the EventHandler (requested/released).

0..1 Used by Service Discovery to indicate current status of the EventHandler (requested/released).

0..1 This is a mode switch notification associated with a RTE

modes (depending on the state of the timer):

been stopped by an action)

started by an action)

<span id="page-84-2"></span>expired)

**Description** This is a mode request source emanating from another BSW Module.

**Name** BswMBswModeDeclarationGroupPrototypeRef [ECUC\_BswM\_00927]

**Description** This is a foreign reference to the Mode Declaration Group Prototype.

**Type** Foreign reference to MODE-DECLARATION-GROUP-PROTOTYPE

**Post-build time** –

85 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

rules. This mode request port can be in one of three

• BSWM\_TIMER\_EXPIRED (The timer has

• BSWM\_TIMER\_STOPPED (intial) (The timer has

• BSWM\_TIMER\_STARTED (The timer has been

0..1 This is an indication of the current state of the SoAd.

switch interface. [BswMSwcModeRequest](#page-102-4) 0..1 The source of the mode request is a SW Component. [BswMTimer](#page-103-1) 0..1 This is a timer which can be used for time dependent

[BswMSdConsumedEvent](#page-99-3) [GroupCurrentState](#page-99-3)

[BswMSdEventHandler](#page-100-2)

[BswMSoAdSoConMode](#page-101-1)

<span id="page-84-0"></span>**10.2.15 BswMBswModeNotification**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-84-1"></span>**10.2.16 BswMCanSMIndication**

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**SWS Item** [ECUC\_BswM\_00926] **Container Name** BswMBswModeNotification **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMBswModeNotification](#page-84-2)

false

[CurrentState](#page-100-2)

[BswMSwcMode](#page-101-2) [Notification](#page-101-2)

[Chg](#page-101-1)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item** [ECUC\_BswM\_00857] **Container Name** BswMCanSMIndication **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMCanSMIndication](#page-85-1)

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-85-0"></span>**10.2.17 BswMComMIndication**

**SWS Item** [ECUC\_BswM\_00880] **Container Name** BswMComMIndication **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMComMIndication](#page-85-2)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

**Description** This is an indication of the current state of the CAN State Manager.

**Description** This is a reference to the CAN channel handle that the mode request

**Post-build time** –

**Description** This is an indication of the current communication mode of a channel in

**Description** This is a reference to the Communication Manager channel handle that

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

<span id="page-85-2"></span>the Communication Manager.

the indication corresponds to.

**Post-build time** –

86 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMComMChannelRef [ECUC\_BswM\_00883]

**Type** Symbolic name reference to ComMChannel

false

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Name** BswMCanSMChannelRef [ECUC\_BswM\_00870]

<span id="page-85-1"></span>corresponds to.

**Type** Symbolic name reference to ComMChannel

false

**Scope / Dependency** scope: local

<span id="page-86-0"></span>**10.2.18 BswMComMInitiateReset**

<span id="page-86-1"></span>**10.2.19 BswMComMPncRequest**

**SWS Item** [ECUC\_BswM\_00922] **Container Name** BswMComMPncRequest **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMComMPncRequest](#page-86-5)

<span id="page-86-3"></span>**SWS Item** [ECUC\_BswM\_01014] **Container Name** BswMComMInitiateReset **Parent Container** [BswMEventRequestSource](#page-81-2)

**Description** This is an indication from the ComM to signal a shutdown.

**Description** This is a request of the current communication mode of a Partial

**Description** This is a reference to the Communication Manager PNC handle of the

**Post-build time** –

87 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMComMPncRef [ECUC\_BswM\_00924]

**Type** Symbolic name reference to ComMPnc

false

<span id="page-86-2"></span>**10.2.20 BswMDcmApplicationUpdatedIndication**

**SWS Item** [ECUC\_BswM\_00925]

<span id="page-86-5"></span>Network Cluster in the Communication Manager.

Partial Network Cluster that the request corresponds to.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-86-4"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**No Included Containers**

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**No Included Containers**

container does not contain any parameters since there are no further

**Container Name** BswMDcmApplicationUpdatedIndication

**Description** This is a request to update application data from the DCM. This

**Description** The source of the mode request is the Diagnostic Communication

**Description** This is a reference from DcmModeRequest to the ComM channel that

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-87-4"></span>Manager. This container does not contain any parameters since there

are no further configuration needed for this type of request.

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Name** BswMDcmComMChannelRef [ECUC\_BswM\_00969]

**Type** Symbolic name reference to ComMChannel

the indication corresponds to.

**Post-build time** –

**Description** This is a notification of the current operation mode of the ECU State

88 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

configuration needed for this type of request.

**Parent Container** [BswMEventRequestSource](#page-81-2)

<span id="page-87-0"></span>**10.2.21 BswMDcmComModeRequest**

**SWS Item** [ECUC\_BswM\_00863]

**Container Name** BswMDcmComModeRequest **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMDcmComModeRequest](#page-87-2)

false

<span id="page-87-3"></span><span id="page-87-2"></span>Manager.

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-87-1"></span>**10.2.22 BswMEcuMIndication**

**SWS Item** [ECUC\_BswM\_01085] **Container Name** BswMEcuMIndication **Parent Container** [BswMModeRequestSource](#page-82-1)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**No Included Containers**

<span id="page-88-2"></span>Port for POST\_RUN State of EcuM.

VARIANT-POST-BUILD

Port for RUN State of EcuM.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Scope / Dependency** scope: local

<span id="page-88-1"></span>**10.2.24 BswMEcuMWakeupSource**

**SWS Item** [ECUC\_BswM\_00904] **Container Name** BswMEcuMWakeupSource **Parent Container** [BswMModeRequestSource](#page-82-1)

**Value**

**Class**

<span id="page-88-0"></span>**10.2.23 BswMEcuMRUNRequestIndication**

**SWS Item** [ECUC\_BswM\_01086]

**Parent Container** [BswMModeRequestSource](#page-82-1)

**Container Name** BswMEcuMRUNRequestIndication

**Parent Container** [BswMEcuMRUNRequestIndication](#page-88-2)

OST\_RUN

**Type** EcucEnumerationParamDef **Range** BSWM\_ECUM\_STATE\_P

UN

false

**Description** This is an indication of the current State of the RUN Request Protocol.

**Name** BswMEcuMRUNRequestProtocolPort [ECUC\_BswM\_01087]

**Description** Identifies the EcuM State which is related to the mode request.

BSWM\_ECUM\_STATE\_R

**Post-build time** –

**Description** This is a notification of the current state of an ECU State Manager

89 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-88-3"></span>wakeup source.

<span id="page-89-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Name** BswMEcuMWakeupSrcRef [ECUC\_BswM\_00905]

**Type** Symbolic name reference to EcuMWakeupSource

indication corresponds to.

**Post-build time** –

**Description** This is an indication from the EthIf if the link state of a Ethernet interface switch port group has changed.

**Description** This is a reference to the Ethernet Interface Switch Port Group that the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Name** BswMEthIfSwitchPortGroupRef [ECUC\_BswM\_01067]

indication corresponds to.

**Post-build time** –

90 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Type** Symbolic name reference to EthIfSwitchPortGroup

**Description** This is a reference to the ECU State Manager Wakeup Source that the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMEcuMWakeupSource](#page-88-3)

false

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-89-0"></span>**10.2.25 BswMEthIfPortGroupLinkStateChg**

**SWS Item** [ECUC\_BswM\_01066]

**Parent Container** [BswMModeRequestSource](#page-82-1)

**Container Name** BswMEthIfPortGroupLinkStateChg

**Parent Container** [BswMEthIfPortGroupLinkStateChg](#page-89-2)

true

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-89-1"></span>**10.2.26 BswMEthSMIndication**

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Value**

**Class**

<span id="page-90-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item** [ECUC\_BswM\_00860] **Container Name** BswMEthSMIndication **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMEthSMIndication](#page-90-1)

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-90-0"></span>**10.2.27 BswMFrSMIndication**

**SWS Item** [ECUC\_BswM\_00858] **Container Name** BswMFrSMIndication **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMFrSMIndication](#page-90-2)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

**Description** This is an indication of the current state of the Ethernet State Manager.

**Description** This is a reference to the Ethernet channel handle that the mode

**Post-build time** –

**Description** This is an indication of the current state of the FlexRay State Manager.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Description** This is a reference to the FlexRay Cluster handle that the mode

**Post-build time** –

91 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMFrSMChannelRef [ECUC\_BswM\_00872]

**Type** Symbolic name reference to ComMChannel

false

request corresponds to.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Name** BswMEthSMChannelRef [ECUC\_BswM\_00873]

**Type** Symbolic name reference to ComMChannel

false

<span id="page-90-1"></span>request corresponds to.

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-91-1"></span>**10.2.29 BswMJ1939DcmBroadcastStatus**

**SWS Item** [ECUC\_BswM\_00985]

**Container Name** BswMJ1939DcmBroadcastStatus **Parent Container** [BswMModeRequestSource](#page-82-1)

<span id="page-91-0"></span>**10.2.28 BswMGenericRequest**

**SWS Item** [ECUC\_BswM\_00861] **Container Name** BswMGenericRequest **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMGenericRequest](#page-91-3)

managers).

**Name** BswMModeRequesterId [ECUC\_BswM\_00874]

request interface.

false

**Description** This mode request originates from a requester that is not among the

**Description** This parameters identifies the different users of the generic mode

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This is a notification of the desired broadcast status per network,

92 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-91-2"></span>triggered via DM13.

<span id="page-91-3"></span>list of standardized mode requesters (i.e. the different resource

VARIANT-POST-BUILD

**Name** BswMJ1939DcmChannelRef [ECUC\_BswM\_00988]

**Description** Reference to the communication channel which is affected by this

**Post-build time** –

**Description** This is an indication of the current state of the J1939 network

**Description** This is a reference to the J1939Nm channel handle that the mode

**Post-build time** –

93 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

<span id="page-92-3"></span>management module.

**Name** BswMJ1939NmChannelRef [ECUC\_BswM\_00967]

request corresponds to.

**Type** Symbolic name reference to ComMChannel

false

<span id="page-92-1"></span>**[SWS\_BswM\_00250]** dSince NetworkMask (in the [BswM\\_-](#page-51-7) [J1939DcmBroadcastStatus](#page-51-7) API) is 16 bits wide, the BswM shall reject configurations where the ComMChannel.ComMChannelId referenced by a [BswMJ1939DcmBroadcastStatus](#page-91-2).[BswMJ1939DcmChannelRef](#page-92-2) parameter is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMJ1939DcmBroadcastStatus](#page-91-2)

false

**Multiplicity** 1

**Scope / Dependency** scope: local

greater than 15.c*[\(SRS\\_ModeMgm\\_09228\)](#page-17-2)*

**SWS Item** [ECUC\_BswM\_00966] **Container Name** BswMJ1939NmIndication **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMJ1939NmIndication](#page-92-3)

<span id="page-92-0"></span>**10.2.30 BswMJ1939NmIndication**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

<span id="page-92-2"></span>mode request.

**Type** Symbolic name reference to ComMChannel

<span id="page-93-2"></span>VARIANT-POST-BUILD

<span id="page-93-3"></span>VARIANT-POST-BUILD

**Name** BswMJ1939NmNodeRef [ECUC\_BswM\_00997]

**Type** Symbolic name reference to J1939NmNode

false

**Description** This is a reference to the node that the mode request corresponds to.

**Post-build time** –

**Description** This is an indication of the current state of the LIN State Manager.

**Description** This is a reference to the LIN channel handle that the mode request

**Post-build time** –

94 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Name** BswMLinSMChannelRef [ECUC\_BswM\_00871]

corresponds to.

**Type** Symbolic name reference to ComMChannel

false

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMJ1939NmIndication](#page-92-3)

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-93-0"></span>**10.2.31 BswMLinSMIndication**

**SWS Item** [ECUC\_BswM\_00859] **Container Name** BswMLinSMIndication **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMLinSMIndication](#page-93-2)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-93-1"></span>**10.2.32 BswMLinScheduleIndication**

**SWS Item** [ECUC\_BswM\_00885]

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Value**

**Class**

**Container Name** BswMLinScheduleIndication **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMLinScheduleIndication](#page-93-3)

true

**Parent Container** [BswMLinScheduleIndication](#page-93-3)

true

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-94-0"></span>**10.2.33 BswMLinTpModeRequest**

**SWS Item** [ECUC\_BswM\_00914] **Container Name** BswMLinTpModeRequest **Parent Container** [BswMModeRequestSource](#page-82-1)

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Description** This is an indication of the currently active LIN Schedule Table for a

**Description** This is a reference to the LIN Schedule Table handle that the mode

**Description** This is a reference to the LIN channel handle that the mode request

**Description** This is a LinTp mode request from the LinIf. This port corresponds to a call of the BswM\_LinTp\_RequestMode API.

95 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-94-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

specific LIN Interface.

request corresponds to.

**Name** BswMLinScheduleRef [ECUC\_BswM\_00886]

**Type** Symbolic name reference to LinSMSchedule

**Name** BswMLinSMChannelRef [ECUC\_BswM\_01028]

corresponds to.

**Type** Symbolic name reference to ComMChannel

VARIANT-POST-BUILD

**Name** BswMLinTpChannelRef [ECUC\_BswM\_00915]

corresponds to.

**Type** Symbolic name reference to ComMChannel

false

**Description** This is a reference to the LIN Interface Channel that the mode request

**Post-build time** –

**Description** This is a notification that an error occurred because the partition

<span id="page-95-2"></span>informed about the loss of this partition.

**Post-build time** –

96 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMRteSwitchPortRef [ECUC\_BswM\_01030]

**Description** This is a reference to the BswMSwitchPort.

**Parent Container** [BswMModeSwitchErrorEvent](#page-95-1)

**Type** Reference to BswMSwitchPort

false

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-95-1"></span>containing mode users of the referenced PPort was restarted by the RTE. Because the Mode Machine Instance holding the current mode can reside on that terminated partition, the Mode Manager has to be

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMLinTpModeRequest](#page-94-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-95-0"></span>**10.2.34 BswMModeSwitchErrorEvent**

**SWS Item** [ECUC\_BswM\_00990] **Container Name** BswMModeSwitchErrorEvent **Parent Container** [BswMEventRequestSource](#page-81-2)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Value**

**Class**

<span id="page-96-2"></span>**[SWS\_BswM\_00259]** d[BswMModeSwitchErrorEvent](#page-95-1) specifies a SwcMode-ManagerErrorEvent, which the BswM shall create in its SWCD. The ModeDeclarationGroupPrototype which is referenced by the SwcModeManager-ErrorEvent.modeGroup shall correspond to the one used by the ModeSwitchInterface which is referenced by the [BswMSwitchPort](#page-148-1) that is configured by the [BswMRteSwitchPortRef](#page-95-2) in [BswMModeSwitchErrorEvent](#page-95-1). The BswM shall create an associated runnable which will arbitrate the SwcModeManagerErrorEvent.c

*[\(SRS\\_ModeMgm\\_09182\)](#page-17-5)*

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-96-1"></span>**10.2.36 BswMNmStateChangeNotification**

**SWS Item** [ECUC\_BswM\_01081]

**Parent Container** [BswMModeRequestSource](#page-82-1)

**Container Name** BswMNmStateChangeNotification

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

<span id="page-96-0"></span>**10.2.35 BswMNmCarWakeUpIndication**

**SWS Item** [ECUC\_BswM\_01075]

**Container Name** BswMNmCarWakeUpIndication **Parent Container** [BswMEventRequestSource](#page-81-2)

**Parent Container** [BswMNmCarWakeUpIndication](#page-96-3)

false

**Description** This is an indication of a CarWakeup from the Nm.

**Description** This is a reference to the channel handle that the indication

**Post-build time** –

**Description** This is a notification from the Nm module that its state has changed.

97 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-96-4"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Name** BswMNmChannelRef [ECUC\_BswM\_01049]

<span id="page-96-3"></span>corresponds to.

**Type** Symbolic name reference to ComMChannel

VARIANT-POST-BUILD

**Name** BswMNmChannelRef [ECUC\_BswM\_01082]

corresponds to.

**Type** Symbolic name reference to ComMChannel

**Description** This is a reference to the channel handle that this notification

**Post-build time** –

**Description** Indicates the current status of the multiblock job. The job is identified

**Description** Identifies the Nvm job which is related to the mode request.

**Range** NvmCancelWriteAll corresponds to multi block service

98 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

possible values of NvM\_RequestResultType.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-97-1"></span>via BswMNvmService. Possible values for this indication are the

NvmFirstInitAll corresponds to multi block service

NvmReadAll corresponds to multi block service

NvmValidateAll corresponds to multi block service

NvmWriteAll corresponds to multi block service

NvM\_CancelWriteAll

NvM\_FirstInitAll

NvM\_ReadAll

NvM\_WriteAll

NvM\_ValidateAll

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMNmStateChangeNotification](#page-96-4)

false

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-97-0"></span>**10.2.37 BswMNvMJobModeIndication**

**SWS Item** [ECUC\_BswM\_00956]

**Container Name** BswMNvMJobModeIndication **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMNvMJobModeIndication](#page-97-1)

**Type** EcucEnumerationParamDef

false

**Name** BswMNvmService [ECUC\_BswM\_00957]

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Value**

**Class**

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-98-3"></span>the specified block. Possible Values are: NvM\_RequestResultType NVM\_REQ\_OK NVM\_REQ\_NOT\_OK NVM\_REQ\_PENDING NVM\_REQ\_INTEGRITY\_FAILED NVM\_REQ\_BLOCK\_SKIPPED

NVM\_REQ\_NV\_INVALIDATED NVM\_REQ\_CANCELED

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-98-2"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** Via this Mode Request Source the NvM indicates the current status of

NVM\_REQ\_REDUNDANCY\_FAILED NVM\_REQ\_RESTORED\_FROM\_ROM

**Description** This is a reference to the NvM Block Descriptor that the request

**Post-build time** –

99 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Value Configuration**

**No Included Containers**

<span id="page-98-0"></span>**10.2.38 BswMNvMRequest**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_00890] **Container Name** BswMNvMRequest

**Parent Container** [BswMNvMRequest](#page-98-3)

**Scope / Dependency** scope: local

<span id="page-98-1"></span>**10.2.39 BswMPartitionRestarted**

**SWS Item** [ECUC\_BswM\_00989] **Container Name** BswMPartitionRestarted **Parent Container** [BswMEventRequestSource](#page-81-2)

**Parent Container** [BswMModeRequestSource](#page-82-1)

**Name** BswMNvMBlockRef [ECUC\_BswM\_00891]

corresponds to.

false

**Type** Symbolic name reference to NvMBlockDescriptor

**Class**

containing the BswM was restarted by the RTE. The Mode Users may lie in another (still running) partition. So the BswM has to be informed that the start of its partition is no normal startup but a restart of a single

partition. This information can be used inside the Rules. This notification has to be used by the Restart Task of the particular

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-99-3"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Description** This is a notification that an error occured because the partition

**Description** Used by Service Discovery module to indicate current state of the Client Service (available/down).

**Name** BswMSdClientMethodsRef [ECUC\_BswM\_01009]

**Type** Symbolic name reference to SdClientService

**Description** This is a reference to a client service in the Sd module.

**Post-build time** –

**Description** Used by Service Discovery to indicate current status of the EventHandler (requested/released).

100 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-99-2"></span>partition.

<span id="page-99-0"></span>**10.2.40 BswMSdClientServiceCurrentState**

**SWS Item** [ECUC\_BswM\_01011]

**Parent Container** [BswMModeRequestSource](#page-82-1)

**Container Name** BswMSdClientServiceCurrentState

**Parent Container** [BswMSdClientServiceCurrentState](#page-99-2)

false

<span id="page-99-1"></span>**10.2.41 BswMSdConsumedEventGroupCurrentState**

**Container Name** BswMSdConsumedEventGroupCurrentState

**SWS Item** [ECUC\_BswM\_01012]

**Parent Container** [BswMModeRequestSource](#page-82-1)

**Configuration Parameters**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**No Included Containers**

<span id="page-100-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Name** BswMSdConsumedEventGroupRef [ECUC\_BswM\_01010]

service in the Sd module.

**Type** Symbolic name reference to SdConsumedEventGroup

**Post-build time** –

**Description** Used by Service Discovery to indicate current status of the EventHandler (requested/released).

**Description** This is a reference to an event handler that is defined within a server

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Name** BswMSdEventHandlerRef [ECUC\_BswM\_01008]

**Type** Symbolic name reference to SdEventHandler

service in the Sd module.

**Post-build time** –

101 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Description** This is a reference to an eventGroup that is defined within a client

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMSdConsumedEventGroupCurrentState](#page-99-3)

false

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-100-0"></span>**10.2.42 BswMSdEventHandlerCurrentState**

**SWS Item** [ECUC\_BswM\_01013]

**Parent Container** [BswMModeRequestSource](#page-82-1)

**Container Name** BswMSdEventHandlerCurrentState

**Parent Container** [BswMSdEventHandlerCurrentState](#page-100-2)

false

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-100-1"></span>**10.2.43 BswMSoAdSoConModeChg**

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Value**

**Class**

VARIANT-POST-BUILD

**SWS Item** [ECUC\_BswM\_01091] **Container Name** BswMSoAdSoConModeChg **Parent Container** [BswMModeRequestSource](#page-82-1)

<span id="page-101-1"></span>false

**Parent Container** [BswMSoAdSoConModeChg](#page-101-1)

false

**Post-Build Variant**

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Value**

**Class**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-101-0"></span>**10.2.44 BswMSwcModeNotification**

**SWS Item** [ECUC\_BswM\_00892] **Container Name** BswMSwcModeNotification **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMSwcModeNotification](#page-101-2)

false

<span id="page-101-2"></span>interface.

**Multiplicity**

**Description** This is an indication of the current state of the SoAd.

**Name** BswMSoAdSocketIdRef [ECUC\_BswM\_01092]

corresponds to.

**Type** Symbolic name reference to SoAdSocketConnection

**Post-build time** –

**Description** This is a mode switch notification associated with a RTE switch

**Name** BswMSwcModeNotificationModeDeclarationGroupPrototypeRef

**Description** This is a foreign reference to the ModeDeclarationGroupPrototype.

**Type** Foreign reference to MODE-DECLARATION-GROUP-PROTOTYPE

102 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

[ECUC\_BswM\_00893]

**Description** This is a reference to the SoAd socket ID handle that the mode request

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

<span id="page-102-4"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-102-3"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-102-2"></span>**[SWS\_BswM\_00236]** dThe BswM shall only accept configurations where the VariableDataPrototype, which is referenced by a [BswMSwcModeRequest](#page-102-4), belongs to a

**Description** This is a notification that a mode transition has been completed.

103 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** The source of the mode request is a SW Component.

**Name** BswMSwcModeRequestVariableDataPrototypeRef [ECUC\_BswM\_01046]

**Description** This is a reference to the VariableDataPrototype.

**Type** Foreign reference to VARIABLE-DATA-PROTOTYPE

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-102-1"></span>**10.2.46 BswMSwitchAckNotification**

**SWS Item** [ECUC\_BswM\_01083] **Container Name** BswMSwitchAckNotification **Parent Container** [BswMEventRequestSource](#page-81-2)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Scope / Dependency** scope: local

<span id="page-102-0"></span>**10.2.45 BswMSwcModeRequest**

**SWS Item** [ECUC\_BswM\_00862] **Container Name** BswMSwcModeRequest **Parent Container** [BswMModeRequestSource](#page-82-1)

**Parent Container** [BswMSwcModeRequest](#page-102-4)

true

SenderReceiverInterface.c*[\(SRS\\_ModeMgm\\_09179\)](#page-17-1)*

**Class**

VARIANT-POST-BUILD

**Name** BswMSwitchPortRef [ECUC\_BswM\_01084]

**Description** References the switch port which will receive the notification.

**Post-build time** –

**[SWS\_BswM\_00284]** dFor [BswMSwitchAckNotification](#page-102-3), if the referenced [BswM-](#page-148-1)[SwitchPort](#page-148-1) is configured with [BswMModeSwitchInterfaceRef](#page-149-1) without a [BswM-](#page-149-3)[SchMModeDeclarationGroupRef](#page-149-3): This specifies a ModeSwitchedAckEvent, which the BswM shall create in its SWCD. The BswM shall create an associated runnable; the C definition of this runnable/schedulable entity shall arbitrate the ModeSwitchedAck-

**[SWS\_BswM\_00285]** dFor [BswMSwitchAckNotification](#page-102-3), if the referenced [BswM-](#page-148-1)[SwitchPort](#page-148-1) is configured with [BswMSchMModeDeclarationGroupRef](#page-149-3): This specifies a BswModeSwitchedAckEvent, which the BswM shall create in its BSWMD. The BswM shall create an associated runnable; the C definition of this runnable/schedula-

**Description** This is a timer which can be used for time dependent rules. This mode

104 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-103-1"></span>request port can be in one of three modes (depending on the state of

• BSWM\_TIMER\_STOPPED (intial) (The timer has been stopped

• BSWM\_TIMER\_STARTED (The timer has been started by an

• BSWM\_TIMER\_EXPIRED (The timer has expired)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMSwitchAckNotification](#page-102-3)

**Type** Reference to BswMSwitchPort

false

ble entity shall arbitrate the BswModeSwitchedAckEvent.c*()*

the timer):

by an action)

action)

**SWS Item** [ECUC\_BswM\_01058]

**Parent Container** [BswMModeRequestSource](#page-82-1)

**Container Name** BswMTimer

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-103-0"></span>**10.2.47 BswMTimer**

**Configuration Parameters**

**No Included Containers**

**Value**

**Class**

Event.c*()*

<span id="page-104-3"></span>corresponds to a call of the BswM\_WdgM\_RequestPartitionReset API.

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

<span id="page-104-0"></span>**10.2.48 BswMWdgMRequestPartitionReset**

**Parent Container** [BswMEventRequestSource](#page-81-2)

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Container Name** BswMRule **Parent Container** [BswMArbitration](#page-71-1)

**SWS Item** [ECUC\_BswM\_00806]

true

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-104-1"></span>**10.2.49 BswMRule**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**SWS Item** [ECUC\_BswM\_00916] (Obsolete) **Container Name** BswMWdgMRequestPartitionReset

**Tags:**

(Obsolete) **Parent Container** [BswMWdgMRequestPartitionReset](#page-104-3)

**Tags:**

false

**Type** Reference to EcucPartition

atp.Status=obsolete

**Description** This is a reference to the partition that shall be reset.

atp.Status=obsolete

**Description** This is a Partition Reset request from from the WdgM. This port

**Name** BswMWdgMRequestPartitionResetRef [ECUC\_BswM\_00917]

**Post-build time** –

**Description** Each instance of this container describes a BswM arbitration rule. The

105 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-104-2"></span>rule either consists of a simple mode condition or a more complex logical expression. This container also references the action lists that

shall be invoked when the rule is evaluated to True or False.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-105-0"></span>VARIANT-POST-BUILD

**Name** BswMNestedExecutionOnly [ECUC\_BswM\_00935]

**Description** This parameter defines for its related Rule if the Rule is an

Independent rule or a Subordinate rule;

and when referenced by another Rule).

referenced in one or more Action Lists.

**Post-build time** –

**Description** This parameter is a part of the reset/initialization behavior of BswM.

as changed if the rule is evaluated to false.

treated as changed if the rule is evaluated to true.

false: an Independent rule, i.e. to be evaluated each time applicable (both as standalone Rule driven by its own BswMModeRequestSource

true: a Subordinated rule, to be evaluated ONLY as a result of being

**Pre-compile time** X VARIANT-PRE-COMPILE

Action lists are executed when the result of a rule evaluation have changed since the last evaluation. This parameter defines the

"previous evaluation result" of a rule to be used after initialization of the

If this parameter is set to BSWM\_UNDEFINED, the evaluation result is always treated as changed at the first evaluation of the rule after

If this parameter is set to BSWM\_TRUE, the evaluation result is treated

If this parameter is set to BSWM\_FALSE, the evaluation result is

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMRule](#page-104-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-104-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Type** EcucBooleanParamDef

false

**Name** BswMRuleInitState [ECUC\_BswM\_00888]

BswM.

**Type** EcucEnumerationParamDef

false

**Range** BSWM\_FALSE

initialization.

BSWM\_TRUE

BSWM\_UNDEFINED

**Post-build time** –

106 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-104-2)

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-104-2)

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-104-2)

**Type** Reference to BswMActionList

true

true

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** BswMRuleExpressionRef [ECUC\_BswM\_00819]

rule.

false

**Type** Reference to BswMActionList

true

true

**Type** Reference to BswMLogicalExpression

**Description** This is a reference to the logical expression that is evaluated for each

**Post-build time** –

**Description** This is a reference to the action list that shall be executed when the

**Name** BswMRuleFalseActionList [ECUC\_BswM\_00818]

**Name** BswMRuleTrueActionList [ECUC\_BswM\_00817]

rule is evaluated to True

**Description** This is a reference to the action list that shall be executed when the

107 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

rule is evaluated to False

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

<span id="page-107-3"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-107-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

<span id="page-107-1"></span>**10.2.51 BswMModeControl**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_00802]

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Scope / Dependency** scope: local

<span id="page-107-0"></span>**10.2.50 BswMDataTypeMappingSets**

**Parent Container** [BswMConfig](#page-70-3)

**SWS Item** [ECUC\_BswM\_00936] **Container Name** BswMDataTypeMappingSets

**Parent Container** [BswMDataTypeMappingSets](#page-107-2)

**Description** Reference to DataTypeMappingSet.

false

false

**Description** Collection of references to DataTypeMappingSet.

**Name** BswMDataTypeMappingSetRef [ECUC\_BswM\_00937]

**Type** Foreign reference to DATA-TYPE-MAPPING-SET

**Post-build time** –

**Post-build time** –

108 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

parameters related to the mode control functionality of the BswM.

actions can be part of one or several action lists.

0..\* This container defines a mode request port which the

is invoked based on the BswM Rules. An action list contains a list of numbered action items to be

processed. An action list can also include other action

BswM may utilize to send a mode request to a SW-C which is acting as a mode-manager. If this container is referenced by a BswMRteModeRequest, the BswM shall create a corresponding PPort in its service description.

by the BswM. If BswMModeSwitchInterfaceRef is configured then a PPortPrototype is generated in the SWCD. If BswMSchMModeDeclarationGroupRef is configured then a ModeDeclarationGroupPrototype is generated in the ProvidedModeGroups of the BSWMD.

BswMSchMModeDeclarationGroupRef are configured then an SwcBswSynchronizedModeGroupPrototype is also generated in the BSWMD (see Chapter 6.11 of the BSW Module Description Template SWS and EXP

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

If both BswMModeSwitchInterfaceRef and

<span id="page-108-1"></span>ModemanagementGuide)..

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Container Name** BswMModeControl **Parent Container** [BswMConfig](#page-70-3)

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**Included Containers**

[BswMRteModeRequest](#page-147-1)

<span id="page-108-0"></span>**10.2.52 BswMAction**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_BswM\_00810]

false

**Parent Container** [BswMModeControl](#page-107-3)

**Container Name** BswMAction

[Port](#page-147-1)

**Description** This container includes all configuration sub-containers and

[BswMAction](#page-108-1) 0..\* Each container of this type defines an action. These

lists.

[BswMActionList](#page-144-1) 0..\* Each instance of this container defines an action list that

[BswMSwitchPort](#page-148-1) 0..\* Represents an output mode-switch port to be generated

**Description** Each container of this type defines an action. These actions can be part of one or several action lists.

> **Link time** – **Post-build time** –

109 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

BswMEventRequestPort which will be cleared (i.e. set to

allow or to block communication for a ComM Channel. ComM\_CommunicationAllowed is called when this

limitation of communication mode for a ComM Channel. ComM\_LimitChannelToNoComMode is called when this

enabling and disabling of deadline monitoring for one or

EthIf\_StartAllPorts from BswM and thus to start all

switch of communication mode for a ComM User. ComM\_RequestComMode is called when this action is

CLEAR state) when this action is executed.

0..1 This container includes all parameters related to a

switch of the activation state of core Halt.

0..1 This container defines the action to trigger an EcuM

0..1 This container includes all parameters related to

0..1 This container defines the action to trigger the EcuM\_GoDownHaltPoll from BswM.

0..1 This container defines the shutdown target.

**Included Containers**

<span id="page-109-0"></span>**10.2.53 BswMAvailableActions**

**Parent Container** [BswMAction](#page-108-1)

**Configuration Parameters**

**Container Choices**

[BswMComMMode](#page-113-1)

[BswMDeadlineMonitoring](#page-116-1)

[BswMEcuMDriverInitList](#page-118-3)

[BswMEcuMGoDownHalt](#page-118-4)

[BswMEcuMSelect](#page-119-1) [ShutdownTarget](#page-119-1)

[Limitation](#page-113-1)

[Control](#page-116-1)

[BswM](#page-118-3)

[Poll](#page-118-4)

**SWS Item** [ECUC\_BswM\_00826] **Container Name** BswMAvailableActions

**Container Name Multiplicity Scope / Dependency**

action lists.

**Container Name Multiplicity Scope / Dependency**

[BswMAvailableActions](#page-109-1) 1 Choice container including the available actions to be

**Description** Choice container including the available actions to be used in the

[BswMComMAllowCom](#page-112-1) 0..1 This container includes all parameters for the action to

[BswMComMModeSwitch](#page-114-1) 0..1 This container includes all parameters related to a

configured. [BswMCoreHaltMode](#page-115-1) 0..1 This container includes all parameters related to a

action is configured.

action is configured.

several PDUs in COM.

driver initialization list.

ECU State Manager.

affected EthSwtPorts.

[BswMEcuMStateSwitch](#page-121-2) 0..1 This container defines the action to switch a State of the

110 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

[BswMEthIfStartAllPorts](#page-121-3) 0..1 This container defines the action to call

[BswMClearEventRequest](#page-111-1) 0..1 This container contains a reference to a

<span id="page-109-1"></span>used in the action lists.

0..1 This container includes all parameters related to

when this action is executed.

[BswMFrSMAllSlots](#page-123-2) 0..1 This container includes all parameter(s) for the action to

of the IdsM.

atp.Status=draft

action is configured.

accessed via the reference

BswMLinScheduleRef.

**Tags:**

[BswMLinScheduleSwitch](#page-126-1) 0..1 This container includes all parameters related to a

[BswMNMControl](#page-127-1) 0..1 This container includes all parameters related to

[BswMPduRouterControl](#page-130-1) 0..1 This container includes all parameters related to

configured. [BswMPduGroupSwitch](#page-128-1) 0..1 This container includes references to the PDU groups

configured. [BswMRteModeRequest](#page-132-1) 0..1 This container defines a mode request that the BswM

configured. [BswMRteStart](#page-133-4) 0..1 This container defines the action to start the Rte from BswM. [BswMRteStop](#page-133-5) 0..1 This container defines the action to stop the Rte from BswM

111 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

requesting a mode for the EthIfSwtPortGroup.

request an exit from Flexray KeySlotOnlyMode. FrSM\_AllSlots is called when this action is executed.

0..1 This container defines the action to switch a BlockState

0..1 This container includes all parameters related to a switch of the J1939 Diagnostic Communication Managers network state for a J1939 node. J1939Dcm\_SetState is

> switch of the J1939 Request Managers network state for a J1939 node. J1939Rm\_SetState is called when this

switch of LIN schedule table. LinSM\_ScheduleRequest

The configuration for the "network" parameter can be

enabling and disabling of Network Management

enabling and disabling of routing of Routing Path Groups in the PDU Router. PduR\_EnableRouting or PduR\_DisableRouting is called when this action is

mode-manager. RTE\_Write is called when this action is

may send to a SW-C which is acting as a

that shall be enabled and disabled.

LinSMComMNetworkHandleRef contained in the parent container LinSMChannel of the container referenced by

communication. Disabling of NM communication can be requested by DCM. Nm\_EnableCommunication or Nm\_DisableCommunication is called when this action is

called when this action is configured.

0..1 This container includes all parameters related to a

is called when this action is configured.

The EthIf\_SwitchPortGroupRequestMode API is called

[BswMEthIfSwitchPort](#page-122-1) [GroupRequestMode](#page-122-1)

BswMIdsMBlockState ChangeRequest

[BswMJ1939DcmState](#page-123-3)

[BswMJ1939RmState](#page-125-1)

[Switch](#page-123-3)

[Switch](#page-125-1)

BswM provides to the SW-C that need to be notified about the mode switch. RTE\_Switch is called when this

BswM provides to the SW-C that need to be notified about the mode switch. SchM\_Switch is called when

Sd\_ClientServiceSetState is called when this action is

Sd\_ConsumedEventGroupSetState is called when this

Sd\_ServerServiceSetState is called when this action is

SdServiceGroups that shall be enabled and disabled.

selection of the transmission mode an I-PDU to be sent by COM. Com\_SwitchIpduTxMode is called when this

0..1 This container includes all parameters related to the selection of an client service of Sd.

0..1 This container includes all parameters related to the selection of a consumed EventGroup of Sd.

0..1 This container includes all parameters related to the selection of a server service of Sd.

triggering of an I-PDU to be sent by COM.

will be cleared (i.e. set to CLEAR state) when this action is executed.

Com\_TriggerIPDUSend is called when this action is

0..1 This container includes references to the

[BswMRteSwitch](#page-134-2) 0..1 This container defines a mode switch indication that the

[BswMSchMSwitch](#page-134-3) 0..1 This container defines a mode switch indication that the

configured.

configured.

[BswMSwitchIPduMode](#page-140-1) 0..1 This container includes all parameters related to the

[BswMTimerControl](#page-141-1) 0..1 This container includes all parameters for the action to

configured. [BswMUserCallout](#page-143-1) 0..1 This container includes all details needed for a user

**Description** This container contains a reference to a BswMEventRequestPort which

112 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

[BswMTriggerIPduSend](#page-142-2) 0..1 This container includes all parameters related to the

[BswMSdClientService](#page-135-1)

[BswMSdConsumedEvent](#page-136-1) [GroupModeRequest](#page-136-1)

[BswMSdServerService](#page-137-1)

[BswMSdServiceGroup](#page-138-1)

<span id="page-111-0"></span>**10.2.54 BswMClearEventRequest**

**Configuration Parameters**

**SWS Item** [ECUC\_BswM\_01054] **Container Name** BswMClearEventRequest **Parent Container** [BswMAvailableActions](#page-109-1)

[ModeRequest](#page-135-1)

[ModeRequest](#page-137-1)

[Switch](#page-138-1)

action is configured.

this action is configured.

action is configured.

action is configured.

start or to stop a timer.

<span id="page-111-1"></span>defined function call.

VARIANT-POST-BUILD

**Name** BswMClearEventRequestPortRef [ECUC\_BswM\_01055]

**Post-build time** –

**Description** This container includes all parameters for the action to allow or to block

is called when this action is configured.

**Description** The parameter BswMComMAllowChannelRef refers to a channel

ComM\_CommunicationAllowed().

ComM\_CommunicationAllowed().

**Post-build time** –

113 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-112-1"></span>communication for a ComM Channel. ComM\_CommunicationAllowed

This parameter corresponds to the parameter "Allowed" of the function

VARIANT-POST-BUILD

which will allow or block communication using the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Description** This parameter references the BswMEventRequestPort which will be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMClearEventRequest](#page-111-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-112-0"></span>**10.2.55 BswMComMAllowCom**

**SWS Item** [ECUC\_BswM\_00909] **Container Name** BswMComMAllowCom **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMComMAllowCom](#page-112-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

false

**Name** BswMComAllowed [ECUC\_BswM\_00918]

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

cleared.

**Type** Reference to BswMEventRequestPort

false

VARIANT-POST-BUILD

This reference corresponds to the parameter "Channel" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Name** BswMComMAllowChannelRef [ECUC\_BswM\_00912]

shall be allowed or blocked.

**Type** Symbolic name reference to ComMChannel

false

**Description** This is a reference to the ComM Channel for which communication

ComM\_CommunicationAllowed().

**Post-build time** –

**Description** This container includes all parameters related to a limitation of

**Description** The function ComM\_LimitChannelToNoComMode() takes in this

ComM\_LimitChannelToNoComMode.

**Post-build time** –

114 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-113-1"></span>communication mode for a ComM Channel.

ComM\_LimitChannelToNoComMode is called when this action is

boolean parameter to limit the channel's com mode to no-com mode.

This parameter corresponds to the parameter "Status" of the function

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMComMAllowCom](#page-112-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-113-0"></span>**10.2.56 BswMComMModeLimitation**

**SWS Item** [ECUC\_BswM\_00908] **Container Name** BswMComMModeLimitation **Parent Container** [BswMAvailableActions](#page-109-1)

configured.

**Parent Container** [BswMComMModeLimitation](#page-113-1)

**Type** EcucBooleanParamDef

false

**Name** BswMComMLimitMode [ECUC\_BswM\_00910]

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-114-0"></span>**10.2.57 BswMComMModeSwitch**

**SWS Item** [ECUC\_BswM\_00831] **Container Name** BswMComMModeSwitch **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMComMModeSwitch](#page-114-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_COMM\_FULL\_CO

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Value**

**Class**

**Parent Container** [BswMComMModeLimitation](#page-113-1)

**Name** BswMComMLimitChannelRef [ECUC\_BswM\_00911]

mode should be limited.

**Type** Symbolic name reference to ComMChannel

false

**Description** This is a reference to the ComM channel for which the communication

ComM\_LimitChannelToNoComMode.

**Post-build time** –

**Description** This container includes all parameters related to a switch of

**Name** BswMComMRequestedMode [ECUC\_BswM\_00840]

MMUNICATION

MUNICATION

false

BSWM\_COMM\_NO\_COM

called when this action is configured.

**Description** This parameter specifies if the requested communication mode.

function ComM\_RequestComMode.

115 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

This reference corresponds to the parameter "Channel" of the function

<span id="page-114-1"></span>communication mode for a ComM User. ComM\_RequestComMode is

This parameter corresponds to the parameter "ComMode" of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-115-1"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

Communication channel for which the communication mode should be

This reference corresponds to the parameter "User" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** This is a reference to the ComM User that is associated to the

ComM\_RequestComMode.

**Post-build time** –

**Description** This container includes all parameters related to a switch of the activation state of core Halt.

**Description** Different possibilities are offered depending on the OS implementation

116 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

and the CPU HW. The HALT modes addressed by this parameter are defined as names (strings) in the OS implementation. Different implementation may implement different HALT modes and

**Name** BswMCoreHaltActivationState [ECUC\_BswM\_00972]

subsequently different names.

**Name** BswMComMUserRef [ECUC\_BswM\_00841]

requested.

**Type** Symbolic name reference to ComMUser

false

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-115-0"></span>**10.2.58 BswMCoreHaltMode**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**SWS Item** [ECUC\_BswM\_00970] **Container Name** BswMCoreHaltMode **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMCoreHaltMode](#page-115-1)

**Type** EcucStringParamDef

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Parent Container** [BswMComMModeSwitch](#page-114-1)

**Class**

VARIANT-POST-BUILD

**Regular Expression Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-116-0"></span>**10.2.59 BswMDeadlineMonitoringControl**

**SWS Item** [ECUC\_BswM\_00830]

**Parent Container** [BswMAvailableActions](#page-109-1)

**Container Name** BswMDeadlineMonitoringControl

**Parent Container** [BswMDeadlineMonitoringControl](#page-116-1)

true

true

**Type** Symbolic name reference to ComIPduGroup

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

**Value**

**Class**

**Parent Container** [BswMCoreHaltMode](#page-115-1)

false

**Name** BswMTargetCoreRef [ECUC\_BswM\_00971]

influenced.

**Type** Reference to EcucCoreDefinition

false

**Pre-compile time** X All Variants

**Description** This is a reference to the core on which the Core Halt process must be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** – **Post-build time** –

**Post-build time** –

**Description** This container includes all parameters related to enabling and disabling

**Description** This is a reference to a PDU Group for which the Deadline Monitoring

117 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMDisabledDMPduGroupRef [ECUC\_BswM\_00852]

<span id="page-116-2"></span><span id="page-116-1"></span>of deadline monitoring for one or several PDUs in COM.

should be disabled. This reference corresponds to the parameter

"IpduGroupId" of the function Com\_DisableReceptionDM.

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-117-0"></span>should be enabled. This reference corresponds to the parameter

"IpduGroupId" of the function Com\_EnableReceptionDM.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**[SWS\_BswM\_CONSTR\_00003]** dThe BswM shall reject configurations where a [BswMDeadlineMonitoringControl](#page-116-1) container has a [BswMDisabledDMP](#page-116-2)[duGroupRef](#page-116-2) and a [BswMEnabledDMPduGroupRef](#page-117-0) which reference the same PDU

**[SWS\_BswM\_00274]** dWhen a [BswMDeadlineMonitoringControl](#page-116-1) action is executed, the BswM shall call Com\_EnableReceptionDM for each [BswMEnabledDMP](#page-117-0)[duGroupRef](#page-117-0), and call Com\_DisableReceptionDM for each [BswMDisabledDMP-](#page-116-2)

Note: If a strict ordering of the calls to Com\_EnableReceptionDM, or Com\_- DisableReceptionDM is required, then this can be achieved by configuring individual actions ([BswMDeadlineMonitoringControl](#page-116-1), each with just a single

118 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

[duGroupRef](#page-116-2). The ordering of these calls to Com is undefined.c*()*

BswM\*PduGroupRef) within an ordered action list.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** BswMEnabledDMPduGroupRef [ECUC\_BswM\_00851]

**Description** This is a reference to a PDU Group for which the Deadline Monitoring

**Parent Container** [BswMDeadlineMonitoringControl](#page-116-1)

true

true

**Type** Symbolic name reference to ComIPduGroup

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

Group.c*()*

VARIANT-POST-BUILD

<span id="page-118-0"></span>**10.2.60 BswMEcuMDriverInitListBswM**

**SWS Item** [ECUC\_BswM\_01064]

**Parent Container** [BswMAvailableActions](#page-109-1)

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

swM) which may then be called by the BswM.

<span id="page-118-1"></span>**10.2.61 BswMEcuMGoDownHaltPoll**

**SWS Item** [ECUC\_BswM\_00963] **Container Name** BswMEcuMGoDownHaltPoll **Parent Container** [BswMAvailableActions](#page-109-1)

<span id="page-118-4"></span>from BswM.

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

*[ModeMgm\\_09180\)](#page-17-0)*

**Configuration Parameters**

**Value**

**Class**

**Container Name** BswMEcuMDriverInitListBswM

<span id="page-118-3"></span>list.

**Parent Container** [BswMEcuMDriverInitListBswM](#page-118-3)

**Type** Reference to EcuMDriverInitListBswM

false

**Description** This container defines the action to trigger an EcuM driver initialization

**Name** BswMEcuMDriverInitListBswMRef [ECUC\_BswM\_01065]

**Post-build time** –

The EcuM (flex) can be configured with driver initialization lists (EcuMDriverInitListB-

<span id="page-118-2"></span>**[SWS\_BswM\_00269]** dWhen a [BswMEcuMDriverInitListBswM](#page-118-3) action is executed, the BswM shall call the EcuM\_AL\_DriverInitBswM\_<EcuMDriverInitListBswM.shortName>(void) function which is provided by the EcuM.c*[\(SRS\\_-](#page-17-0)*

**Description** This container defines the action to trigger the EcuM\_GoDownHaltPoll

119 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Description** This is a reference to the EcuM EcuMDriverInitListBswM container

which represents the driver init list to be triggered.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

<span id="page-119-1"></span>VARIANT-POST-BUILD

In case the configuration parameter BswMEcuMShutdownTarget is set to

BswMEcuMResetModeRef shall exist and contain a valid reference to a

In case the configuration parameter BswMEcuMShutdownTarget is set to

BswMEcuMSleepModeRef shall exist and contain a valid reference to a

the configuration parameter

the configuration parameter

EcuM reset mode.

EcuM sleep mode.

BSWM\_ECUM\_SHUTDOWN\_TARGET\_RESET

BSWM\_ECUM\_SHUTDOWN\_TARGET\_SLEEP

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Name** BswMEcuMUserIdRef [ECUC\_BswM\_00964]

**Type** Symbolic name reference to EcuMFlexUserConfig

**Post-build time** –

**Parent Container** [BswMEcuMGoDownHaltPoll](#page-118-4)

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-119-0"></span>**10.2.62 BswMEcuMSelectShutdownTarget**

**SWS Item** [ECUC\_BswM\_00961]

**Parent Container** [BswMAvailableActions](#page-109-1)

**Container Name** BswMEcuMSelectShutdownTarget

**Parent Container** [BswMEcuMSelectShutdownTarget](#page-119-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_ECUM\_SHUTDO

false

the EcuM.

**Description** This container defines the shutdown target.

**Name** BswMEcuMShutdownTarget [ECUC\_BswM\_00993]

WN\_TARGET\_OFF BSWM\_ECUM\_SHUTDO WN\_TARGET\_RESET

BSWM\_ECUM\_SHUTDO WN\_TARGET\_SLEEP

**Description** This parameter contains the shutdown target that the BswM selects at

120 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Value**

**Class**

**Description** This is a reference to a EcuM UserId.

false

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

121 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMEcuMSleepModeRef [ECUC\_BswM\_00962]

**Type** Symbolic name reference to EcuMSleepMode

**Parent Container** [BswMEcuMSelectShutdownTarget](#page-119-1) **Description** This is a reference to a sleep mode.

false

false

**Name** BswMEcuMResetModeRef [ECUC\_BswM\_00994]

**Type** Symbolic name reference to EcuMResetMode

**Parent Container** [BswMEcuMSelectShutdownTarget](#page-119-1) **Description** This is a reference to a reset mode.

false

false

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Scope / Dependency** scope: local

<span id="page-121-1"></span>**10.2.64 BswMEthIfStartAllPorts**

**SWS Item** [ECUC\_BswM\_01088] **Container Name** BswMEthIfStartAllPorts **Parent Container** [BswMAvailableActions](#page-109-1)

**Value**

**Class**

<span id="page-121-0"></span>**10.2.63 BswMEcuMStateSwitch**

**SWS Item** [ECUC\_BswM\_01045] **Container Name** BswMEcuMStateSwitch **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMEcuMStateSwitch](#page-121-2)

**Type** EcucEnumerationParamDef **Range** BSWM\_ECUM\_STATE\_P

UN

LEEP

false

TARTUP

<span id="page-121-2"></span>Manager.

**Name** BswMEcuMState [ECUC\_BswM\_01044]

OST\_RUN

HUTDOWN

EcuM\_ SetState ().

BSWM\_ECUM\_STATE\_R

BSWM\_ECUM\_STATE\_S

BSWM\_ECUM\_STATE\_S

BSWM\_ECUM\_STATE\_S

**Post-build time** –

**Description** This container defines the action to call EthIf\_StartAllPorts from BswM and thus to start all affected EthSwtPorts.

122 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-121-3"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Description** This container defines the action to switch a State of the ECU State

**Description** This parameter corresponds to the parameter "State" of the function

**[SWS\_BswM\_00286]** dIf the action [BswMEthIfStartAllPorts](#page-121-3) is configured, the function EthIf\_StartAllPorts(void) shall be called by the BswM when the ac-

**Description** This container includes all parameters related to requesting a mode for

The EthIf\_SwitchPortGroupRequestMode API is called when this

enable the port group

disable the port group

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

Enable the port group and request to trigger a wake-up on the network.

VARIANT-POST-BUILD

<span id="page-122-0"></span>**10.2.65 BswMEthIfSwitchPortGroupRequestMode**

**Container Name** BswMEthIfSwitchPortGroupRequestMode

<span id="page-122-1"></span>the EthIfSwtPortGroup.

**Description** This parameter contains the mode which will be requested.

BSWM\_ETH\_MODE\_ACT IVE\_WITH\_WAKEUP\_RE

BSWM\_ETH\_MODE\_DO

**Post-build time** –

**Description** This is a reference to the Ethernet Interface Switch Port Group which

123 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMEthIfSwitchPortGroupRef [ECUC\_BswM\_01069]

will receive the request.

**Type** Symbolic name reference to EthIfSwitchPortGroup

**Parent Container** [BswMEthIfSwitchPortGroupRequestMode](#page-122-1)

true

action is executed.

**Name** BswMEthTrcvMode [ECUC\_BswM\_01070] **Parent Container** [BswMEthIfSwitchPortGroupRequestMode](#page-122-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_ETH\_MODE\_ACT IVE

QUEST

WN

true

**SWS Item** [ECUC\_BswM\_01068]

**Parent Container** [BswMAvailableActions](#page-109-1)

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Value**

**Class**

tion is executed.c*()*

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** This container includes all parameter(s) for the action to request an exit

**Description** This references the FlexRay cluster. The reference corresponds to the

**Name** BswMFrSMAllSlotsNetworkHandleRef [ECUC\_BswM\_01038]

**Post-build time** –

**Description** This container includes all parameters related to a switch of the J1939

124 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-123-3"></span>Diagnostic Communication Managers network state for a J1939 node.

J1939Dcm\_SetState is called when this action is configured.

action is executed.

**Type** Symbolic name reference to ComMChannel

false

<span id="page-123-2"></span>from Flexray KeySlotOnlyMode. FrSM\_AllSlots is called when this

parameter "NetworkHandle" of the function FrSM\_AllSlots.

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Value Configuration**

**No Included Containers**

<span id="page-123-0"></span>**10.2.66 BswMFrSMAllSlots**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_01037] **Container Name** BswMFrSMAllSlots **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMFrSMAllSlots](#page-123-2)

**Scope / Dependency** scope: local

<span id="page-123-1"></span>**10.2.67 BswMJ1939DcmStateSwitch**

**SWS Item** [ECUC\_BswM\_01032] **Container Name** BswMJ1939DcmStateSwitch **Parent Container** [BswMAvailableActions](#page-109-1)

**Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Diagnostic Communication Manager and corresponds to the parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

ComMChannel and provides access to the unique channel index value

This reference corresponds to the parameter "channel" of the function

unique J1939NmNodeId.This reference corresponds to the parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Name** BswMJ1939DcmRequestedState [ECUC\_BswM\_01035]

BSWM\_J1939DCM\_STAT

**Post-build time** –

**Name** BswMJ1939DcmChannelRef [ECUC\_BswM\_01033]

in ComMChannelId.

J1939Dcm\_SetState.

**Type** Symbolic name reference to ComMChannel

false

**Parent Container** [BswMJ1939DcmStateSwitch](#page-123-3)

false

**Description** This reference points to the unique channel defined by the

**Post-build time** –

**Description** This reference points to a J1939NmNode and provides access to the

"node" of the function J1939Dcm\_SetState.

125 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMJ1939DcmNodeRef [ECUC\_BswM\_01034]

**Type** Symbolic name reference to J1939NmNode

**Description** This parameter describes the communication state of the J1939

"newState" of the function J1939Dcm\_SetState.

**Parent Container** [BswMJ1939DcmStateSwitch](#page-123-3)

**Type** EcucEnumerationParamDef **Range** BSWM\_J1939DCM\_STAT

E\_OFFLINE

E\_ONLINE

false

**Parent Container** [BswMJ1939DcmStateSwitch](#page-123-3)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** This container includes all parameters related to a switch of the J1939

**Name** BswMJ1939RmRequestedState [ECUC\_BswM\_01002]

function J1939Rm\_SetState.

BSWM\_J1939RM\_STATE

**Post-build time** –

126 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Description** This parameter describes the communication state of the J1939

<span id="page-125-1"></span>Request Managers network state for a J1939 node.

J1939Rm\_SetState is called when this action is configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

Request Manager and corresponds to the parameter "new state" of the

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Value**

**Class**

**Scope / Dependency** scope: local

<span id="page-125-0"></span>**10.2.68 BswMJ1939RmStateSwitch**

**SWS Item** [ECUC\_BswM\_00998] **Container Name** BswMJ1939RmStateSwitch **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMJ1939RmStateSwitch](#page-125-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_J1939RM\_STATE

\_OFFLINE

\_ONLINE

false

**Class**

VARIANT-POST-BUILD

<span id="page-126-1"></span>VARIANT-POST-BUILD

ComMChannel and provides access to the unique channel index value

This reference corresponds to the parameter "channel" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

This reference corresponds to the parameter "node" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Name** BswMJ1939RmChannelRef [ECUC\_BswM\_01000]

in ComMChannelId.

J1939Rm\_SetState.

**Type** Symbolic name reference to ComMChannel

false

**Parent Container** [BswMJ1939RmStateSwitch](#page-125-1)

**Description** This reference points to the unique channel defined by the

**Post-build time** –

**Description** This reference points to a J1939NmNode and provides access to the

**Name** BswMJ1939RmNodeRef [ECUC\_BswM\_01001]

J1939Rm\_SetState.

**Type** Symbolic name reference to J1939NmNode

false

unique J1939NmNodeId.

**Post-build time** –

127 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Parent Container** [BswMJ1939RmStateSwitch](#page-125-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-126-0"></span>**10.2.69 BswMLinScheduleSwitch**

**SWS Item** [ECUC\_BswM\_00827] **Container Name** BswMLinScheduleSwitch **Parent Container** [BswMAvailableActions](#page-109-1)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

schedule table. LinSM\_ScheduleRequest is called when this action is

The configuration for the "network" parameter can be accessed via the reference LinSMComMNetworkHandleRef contained in the parent

This reference corresponds to the parameter "schedule" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** This container includes all parameters related to enabling and disabling

**Description** This parameter specifies if the communication of the corresponding NM channel should be enabled or disabled.

128 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-127-1"></span>of Network Management communication. Disabling of NM

communication can be requested by DCM. Nm\_EnableCommunication or Nm\_DisableCommunication is called when this action is configured.

container LinSMChannel of the container referenced by

**Description** This container includes all parameters related to a switch of LIN

**Description** This is a reference to the LIN schedule table that the LIN SM shall

configured.

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_00837] **Container Name** BswMNMControl **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMNMControl](#page-127-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_NM\_DISABLE

**Name** BswMNMAction [ECUC\_BswM\_00838]

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-127-0"></span>**10.2.70 BswMNMControl**

**Configuration Parameters**

**Multiplicity** 1

**Value**

**Class**

BswMLinScheduleRef.

LinSM\_ScheduleRequest.

**Name** BswMLinScheduleRef [ECUC\_BswM\_00842]

**Type** Symbolic name reference to LinSMSchedule

true

change to.

**Parent Container** [BswMLinScheduleSwitch](#page-126-1)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

ComMChannel and provides access to the unique channel index value

This reference corresponds to the parameter "NetworkHandle" of the function Nm\_EnableCommunication and Nm\_DisableCommunication.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

BSWM\_NM\_ENABLE

**Post-build time** –

**Name** BswMComMNetworkHandleRef [ECUC\_BswM\_00999]

in ComMChannelId.

**Type** Symbolic name reference to ComMChannel

false

**Description** This reference points to the unique channel defined by the

**Post-build time** –

**Description** This container includes references to the PDU groups that shall be

129 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-128-1"></span>enabled and disabled.

false

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-128-0"></span>**10.2.71 BswMPduGroupSwitch**

**SWS Item** [ECUC\_BswM\_00828] **Container Name** BswMPduGroupSwitch **Parent Container** [BswMAvailableActions](#page-109-1)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Parent Container** [BswMNMControl](#page-127-1)

**Value**

**Class**

**Name** BswMPduGroupSwitchReinit [ECUC\_BswM\_00913]

**Name** BswMDisabledPduGroupRef [ECUC\_BswM\_00850]

Com\_IpduGroupStop.

**Type** Symbolic name reference to ComIPduGroup

true

true

**Description** This is a reference to a PDU Group that should be disabled. This

function Com\_IpduGroupStart.

**Description** This parameter defines if the data of the I-PDU, the shadow buffers of

included signal groups, etc. are reinitialized when a PDU Group is started. This parameter corresponds to the parameter "initialize" of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-129-0"></span>reference corresponds to the parameter "IpduGroupId" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

130 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [BswMPduGroupSwitch](#page-128-1)

**Type** EcucBooleanParamDef

true

true

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [BswMPduGroupSwitch](#page-128-1)

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

<span id="page-130-2"></span>reference corresponds to the parameter "IpduGroupId" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**[SWS\_BswM\_CONSTR\_00004]** dThe BswM shall reject configurations where a [BswMPduGroupSwitch](#page-128-1) container has a [BswMDisabledPduGroupRef](#page-129-0) and a

**[SWS\_BswM\_00273]** dWhen a [BswMPduGroupSwitch](#page-128-1) action is executed, the BswM shall call Com\_IpduGroupStart for each [BswMEnabledPduGroupRef](#page-130-2), and call Com\_IpduGroupStop for each [BswMDisabledPduGroupRef](#page-129-0). The ordering of these

Note: If a strict ordering of the calls to Com\_IpduGroupStart, or Com\_IpduGroup-Stop is required, then this can be achieved by configuring individual actions ([BswM-](#page-128-1)[PduGroupSwitch](#page-128-1), each with just a single BswM\*PduGroupRef) within an ordered

**Description** This container includes all parameters related to enabling and disabling

131 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

action is configured.

<span id="page-130-1"></span>of routing of Routing Path Groups in the PDU Router.

PduR\_EnableRouting or PduR\_DisableRouting is called when this

[BswMEnabledPduGroupRef](#page-130-2) which reference the same PDU Group.c*()*

**Name** BswMEnabledPduGroupRef [ECUC\_BswM\_00849]

Com\_IpduGroupStart.

**Type** Symbolic name reference to ComIPduGroup

true

true

**Description** This is a reference to a PDU Group that should be enabled. This

**Parent Container** [BswMPduGroupSwitch](#page-128-1)

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

calls to Com is undefined.c*()*

<span id="page-130-0"></span>**10.2.72 BswMPduRouterControl**

**Configuration Parameters**

**SWS Item** [ECUC\_BswM\_00853] **Container Name** BswMPduRouterControl **Parent Container** [BswMAvailableActions](#page-109-1)

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

action list.

**Name** BswMPduRouterAction [ECUC\_BswM\_00854]

BSWM\_PDUR\_ENABLE

**Name** BswMPduRouterDisableInitBuffer [ECUC\_BswM\_01036]

**Name** BswMPduRoutingPathGroupRef [ECUC\_BswM\_00855]

**Type** Symbolic name reference to PduRRoutingPathGroup

**Description** This is a reference to the PDU Routing Path Group for which the

**Description** When BswPduRouterAction is set to BSWM\_PDUR\_DISABLE and this

**Description** This parameter specifies if the routing of the corresponding PDU should be enabled or disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

parameter is set to true, then the call to PduR\_DisableRouting will be

invoked with parameter "initialize" set to true, otherwise false.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

routing in the PDU Router should be enabled or disabled.

PduR\_EnableRouting and PduR\_DisableRouting.

132 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

This reference corresponds to the parameter "id" of the function

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [BswMPduRouterControl](#page-130-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_PDUR\_DISABLE

true

**Multiplicity** 1

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant**

**Multiplicity**

**Parent Container** [BswMPduRouterControl](#page-130-1)

true

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [BswMPduRouterControl](#page-130-1)

**Type** EcucBooleanParamDef

true

true

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-132-1"></span>SW-C which is acting as a mode-manager. RTE\_Write is called when

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** This container defines a mode request that the BswM may send to a

**Description** This is a foreign reference to the Mode Declaration used for the mode

**Post-build time** –

133 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

this action is configured.

**Name** BswMRequestedModeRef [ECUC\_BswM\_01024]

**Type** Foreign reference to MODE-DECLARATION

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Scope / Dependency** scope: local

<span id="page-132-0"></span>**10.2.73 BswMRteModeRequest**

**SWS Item** [ECUC\_BswM\_01021] **Container Name** BswMRteModeRequest **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMRteModeRequest](#page-132-1)

request

false

true

**Value**

**Class**

**Multiplicity**

<span id="page-133-4"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Name** BswMRteModeRequestPortRef [ECUC\_BswM\_01023]

**Description** This is a reference to a BswMRteModeRequestPort.

**Post-build time** –

**Description** This container defines the action to start the Rte from BswM.

**Description** This container defines the action to stop the Rte from BswM

<span id="page-133-3"></span>**[SWS\_BswM\_00272]** dIf the action [BswMRteStop](#page-133-5) is configured, the function Rte\_- Stop(void) shall be called by the BswM when the action is executed.c*[\(SRS\\_-](#page-16-1)*

134 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-133-2"></span>**[SWS\_BswM\_00271]** dIf the action [BswMRteStart](#page-133-4) is configured, the function Rte\_- Start(void) shall be called by the BswM when the action is executed.c*[\(SRS\\_-](#page-16-1)*

**Type** Reference to BswMRteModeRequestPort

false

**Parent Container** [BswMRteModeRequest](#page-132-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_01073]

**Parent Container** [BswMAvailableActions](#page-109-1)

<span id="page-133-5"></span>**SWS Item** [ECUC\_BswM\_01074]

**Parent Container** [BswMAvailableActions](#page-109-1)

**Container Name** BswMRteStop

**Container Name** BswMRteStart

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-133-0"></span>**10.2.74 BswMRteStart**

**Configuration Parameters**

**No Included Containers**

<span id="page-133-1"></span>**10.2.75 BswMRteStop**

**Configuration Parameters**

**No Included Containers**

*[ModeMgm\\_09178\)](#page-16-1)*

*[ModeMgm\\_09178\)](#page-16-1)*

**Value**

**Class**

VARIANT-POST-BUILD

<span id="page-134-3"></span>VARIANT-POST-BUILD

<span id="page-134-2"></span>provides to the SW-C that need to be notified about the mode switch.

RTE\_Switch is called when this action is configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

<span id="page-134-0"></span>**10.2.76 BswMRteSwitch**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**SWS Item** [ECUC\_BswM\_00803] **Container Name** BswMRteSwitch **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMRteSwitch](#page-134-2)

**Scope / Dependency** scope: local

**Parent Container** [BswMRteSwitch](#page-134-2)

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_00899] **Container Name** BswMSchMSwitch **Parent Container** [BswMAvailableActions](#page-109-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-134-1"></span>**10.2.77 BswMSchMSwitch**

**Value**

**Class**

**Description** This container defines a mode switch indication that the BswM

**Post-build time** –

**Post-build time** –

135 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Description** This parameter contains the integer value that corresponds to a certain mode in a Mode Declaration Group.

**Name** BswMRteSwitchPortRef [ECUC\_BswM\_00952]

**Description** This is a reference to the BswMSwitchPort.

**Name** BswMSwitchedMode [ECUC\_BswM\_00896]

**Type** Foreign reference to MODE-DECLARATION

false

**Type** Reference to BswMSwitchPort

false

VARIANT-POST-BUILD

VARIANT-POST-BUILD

provides to the SW-C that need to be notified about the mode switch.

SchM\_Switch is called when this action is configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-135-1"></span>client service of Sd. Sd\_ClientServiceSetState is called when this

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Description** This container defines a mode switch indication that the BswM

**Description** This parameter contains the integer value that corresponds to a certain mode in a Mode Declaration Group.

**Post-build time** –

**Post-build time** –

**Description** This container includes all parameters related to the selection of an

136 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMSchMSwitchPortRef [ECUC\_BswM\_01080]

**Description** This is a reference to the BswMSwitchPort.

**Type** Reference to BswMSwitchPort

false

**Name** BswMSchMSwitchedMode [ECUC\_BswM\_00901]

**Type** Foreign reference to MODE-DECLARATION

false

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [BswMSchMSwitch](#page-134-3)

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-135-0"></span>**10.2.78 BswMSdClientServiceModeRequest**

**Container Name** BswMSdClientServiceModeRequest

action is configured.

**SWS Item** [ECUC\_BswM\_00974]

**Parent Container** [BswMAvailableActions](#page-109-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Parent Container** [BswMSchMSwitch](#page-134-3)

Client service shall be released

Client service shall be requested

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Name** BswMSdClientServiceState [ECUC\_BswM\_01016]

released or requested.

VICE\_RELEASED

BSWM\_SD\_CLIENT\_SER VICE\_REQUESTED

**Post-build time** –

**Name** BswMSdClientMethodsRef [ECUC\_BswM\_01009]

**Type** Symbolic name reference to SdClientService

**Description** This is a reference to a client service in the Sd module.

**Post-build time** –

**Description** This container includes all parameters related to the selection of a

called when this action is configured.

137 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Parent Container** [BswMSdClientServiceModeRequest](#page-135-1)

false

<span id="page-136-0"></span>**10.2.79 BswMSdConsumedEventGroupModeRequest**

**Container Name** BswMSdConsumedEventGroupModeRequest

**SWS Item** [ECUC\_BswM\_01004]

**Parent Container** [BswMAvailableActions](#page-109-1)

**Description** This parameter specifies if the corresponding client service shall be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-136-1"></span>consumed EventGroup of Sd. Sd\_ConsumedEventGroupSetState is

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMSdClientServiceModeRequest](#page-135-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_SD\_CLIENT\_SER

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Value**

**Class**

Event group shall be released.

Event group shall be requested.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Name** BswMSdConsumedEventGroupState [ECUC\_BswM\_01017]

shall be released or requested.

\_EVENTGROUP\_RELEA

BSWM\_SD\_CONSUMED \_EVENTGROUP\_REQUE

**Post-build time** –

**Name** BswMSdConsumedEventGroupRef [ECUC\_BswM\_01010]

service in the Sd module.

**Type** Symbolic name reference to SdConsumedEventGroup

**Post-build time** –

**Description** This container includes all parameters related to the selection of a

138 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Description** This is a reference to an eventGroup that is defined within a client

**Parent Container** [BswMSdConsumedEventGroupModeRequest](#page-136-1)

false

**Description** This parameter specifies if the corresponding consumed event group

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-137-1"></span>server service of Sd. Sd\_ServerServiceSetState is called when this

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMSdConsumedEventGroupModeRequest](#page-136-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_SD\_CONSUMED

SED

STED

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-137-0"></span>**10.2.80 BswMSdServerServiceModeRequest**

**Container Name** BswMSdServerServiceModeRequest

action is configured.

**SWS Item** [ECUC\_BswM\_01005]

**Parent Container** [BswMAvailableActions](#page-109-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Value**

**Class**

Server service shall be available.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Server service shall be down.

**Name** BswMSdServerServiceState [ECUC\_BswM\_01015]

down or available.

RVICE\_AVAILABLE

RVICE\_DOWN

BSWM\_SD\_SERVER\_SE

**Post-build time** –

**Name** BswMSdServerMethodsRef [ECUC\_BswM\_01007]

**Type** Symbolic name reference to SdServerService

**Description** This is a reference to a server service in the Sd module.

**Post-build time** –

**Description** This container includes references to the SdServiceGroups that shall

139 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-138-1"></span>be enabled and disabled.

**Parent Container** [BswMSdServerServiceModeRequest](#page-137-1)

false

**Description** This parameter specifies if the corresponding server service shall be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMSdServerServiceModeRequest](#page-137-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_SD\_SERVER\_SE

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-138-0"></span>**10.2.81 BswMSdServiceGroupSwitch**

**SWS Item** [ECUC\_BswM\_01077]

**Parent Container** [BswMAvailableActions](#page-109-1)

**Container Name** BswMSdServiceGroupSwitch

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Value**

**Class**

**Name** BswMDisabledSdServiceGroupRef [ECUC\_BswM\_01078]

function Sd\_ServiceGroupStop.

**Name** BswMEnabledSdServiceGroupRef [ECUC\_BswM\_01079]

function Sd\_ServiceGroupStart.

**Type** Symbolic name reference to SdServiceGroup

**Description** This is a reference to a SdServiceGroup that should be enabled. This

**Type** Symbolic name reference to SdServiceGroup

**Description** This is a reference to a SdServiceGroup that should be disabled. This

<span id="page-139-0"></span>reference corresponds to the parameter "ServiceGroupId" of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-139-1"></span>reference corresponds to the parameter "ServiceGroupId" of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**[SWS\_BswM\_CONSTR\_00005]** dThe BswM shall reject configurations where a [BswMSdServiceGroupSwitch](#page-138-1) container has a [BswMDisabledSdService-](#page-139-0)[GroupRef](#page-139-0) and a [BswMEnabledSdServiceGroupRef](#page-139-1) which reference the same Sd-

140 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [BswMSdServiceGroupSwitch](#page-138-1)

true

true

**Parent Container** [BswMSdServiceGroupSwitch](#page-138-1)

true

true

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

ServiceGroup.c*()*

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**[SWS\_BswM\_00280]** dWhen a [BswMSdServiceGroupSwitch](#page-138-1) action is executed, the BswM shall call Sd\_ServiceGroupStart for each [BswMEnabledSdService-](#page-139-1)[GroupRef](#page-139-1), and call Sd\_ServiceGroupStop for each [BswMDisabledSdService-](#page-139-0)

Note: If a strict ordering of the calls to Sd\_ServiceGroupStart or Sd\_Service-GroupStop is required, then this can be achieved by configuring individual actions ([BswMSdServiceGroupSwitch](#page-138-1), each with just a single BswM\*ServiceGroupRef)

**Description** This container includes all parameters related to the selection of the

**Description** This parameter defines which transmission mode shall be selected

**Name** BswMSwitchIPduModeValue [ECUC\_BswM\_00960]

Com\_SwitchIpduTxMode.

during this call.

<span id="page-140-1"></span>transmission mode an I-PDU to be sent by COM.

Com\_SwitchIpduTxMode is called when this action is configured.

This parameter corresponds to the parameter "Mode" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

141 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

[GroupRef](#page-139-0). The ordering of these calls to Sd is undefined.

within an ordered action list.c*()*

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

<span id="page-140-0"></span>**10.2.82 BswMSwitchIPduMode**

**SWS Item** [ECUC\_BswM\_00958] **Container Name** BswMSwitchIPduMode **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMSwitchIPduMode](#page-140-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

true

**Name** BswMSwitchIPduModeRef [ECUC\_BswM\_00959]

Com\_SwitchIpduTxMode.

**Description** This is a reference to an I-PDU for which the transmission mode shall

This reference corresponds to the parameter "PduId" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** This container includes all parameters for the action to start or to stop a

**Description** Specify the action for the timer. The timer can be started or stopped.

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMSwitchIPduMode](#page-140-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_01059] **Container Name** BswMTimerControl **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMTimerControl](#page-141-1)

**Type** EcucEnumerationParamDef **Range** BSWM\_TIMER\_START

false

**Default Value** [BSWM\\_TIMER\\_START](#page-141-3)

**Scope / Dependency** scope: local

<span id="page-141-2"></span><span id="page-141-1"></span>timer.

**Name** BswMTimerAction [ECUC\_BswM\_01060]

<span id="page-141-3"></span>BSWM\_TIMER\_STOP

**Post-build time** –

142 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-141-0"></span>**10.2.83 BswMTimerControl**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

be set.

**Type** Symbolic name reference to ComIPdu

true

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Name** BswMTimerValue [ECUC\_BswM\_01061]

started.

false

**Name** BswMTimerRef [ECUC\_BswM\_01062]

**Description** Specify the timer value (in seconds) that is used when the timer is

<span id="page-142-1"></span>**Post-build time** –

**Description** Specify the Timer for which the timer action shall be executed.

**Post-build time** –

**Description** This container includes all parameters related to the triggering of an

143 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

action is configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-142-2"></span>I-PDU to be sent by COM. Com\_TriggerIPDUSend is called when this

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMTimerControl](#page-141-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** ]0 .. INF[

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-142-0"></span>**10.2.84 BswMTriggerIPduSend**

**SWS Item** [ECUC\_BswM\_00906] **Container Name** BswMTriggerIPduSend **Parent Container** [BswMAvailableActions](#page-109-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Value**

**Class**

**Parent Container** [BswMTimerControl](#page-141-1)

**Type** Reference to BswMTimer

false

This reference corresponds to the parameter "PduId" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** This container includes all details needed for a user defined function

**Description** This parameter specifies the complete function call including all

parameters. The parameters are specified during configuration time, and cannot be changed during run time. Any return values passed by

Example usage can be: Actions to initialize other BSW modules Action

to call NvM\_ReadAll() Action to call NvM\_WriteAll()

144 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMTriggeredIPduRef [ECUC\_BswM\_00907]

transmission.

**Type** Symbolic name reference to ComIPdu

true

true

**Description** This is a reference to an I-PDU that should be triggered for

Com\_TriggerIPDUSend.

**Parent Container** [BswMTriggerIPduSend](#page-142-2)

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

<span id="page-143-0"></span>**10.2.85 BswMUserCallout**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Regular Expression Post-Build Variant**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_00834] **Container Name** BswMUserCallout **Parent Container** [BswMAvailableActions](#page-109-1)

**Parent Container** [BswMUserCallout](#page-143-1)

**Type** EcucStringParamDef

false

<span id="page-143-1"></span>call.

**Name** BswMUserCalloutFunction [ECUC\_BswM\_00843]

the callout will be ignored.

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Each instance of this container defines an action list that is invoked

<span id="page-144-1"></span>based on the BswM Rules. An action list contains a list of numbered action items to be processed. An action list can also include other

executed every time the rule is evaluated or only when the result of the evaluation changes. This parameter does not have an effect when this

BSWM\_TRIGGER Action list shall be executed every time

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

<span id="page-144-2"></span>the rule is evaluated.

the result of the evaluation changes.

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

<span id="page-144-0"></span>**10.2.86 BswMActionList**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_00809]

action lists.

**Name** BswMActionListExecution [ECUC\_BswM\_00894]

**Description** This parameter controls if the corresponding action list shall be

action list is executed within another action list.

**Range** BSWM\_CONDITION Action list shall be executed every time

**Post-build time** –

145 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

true

**Container Name** BswMActionList **Parent Container** [BswMModeControl](#page-107-3)

**Parent Container** [BswMActionList](#page-144-1)

**Scope / Dependency** scope: local

**Type** EcucEnumerationParamDef

false

**Class**

VARIANT-POST-BUILD

<span id="page-145-1"></span>lists are executed during a single mode control cycle. Highest priority action list will be executed first. Zero (0) is lowest priority, and 255 is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-145-3"></span>aborted if this specific action returns E\_NOT\_OK. Note that this is only applicable for actions that have E\_NOT\_OK as a possible return value.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Name** BswMActionListPriority [ECUC\_BswM\_01076]

highest priority.

**Description** This controls the order of execution, in the case when multiple action

**Post-build time** –

[BswMActionListItem](#page-145-2) 1..\* This container defines an item in an action list.

**Parent Container** [BswMActionList](#page-144-1)

**Type** EcucIntegerParamDef

false

**Container Name Multiplicity Scope / Dependency**

**Description** This container defines an item in an action list.

**Name** BswMAbortOnFail [ECUC\_BswM\_00902]

**Description** This parameter defines if the execution of the action list shall be

146 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Multiplicity** 0..1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Default Value** false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 255 **Default Value** 0

**Scope / Dependency** scope: local

<span id="page-145-0"></span>**10.2.87 BswMActionListItem**

**SWS Item** [ECUC\_BswM\_00823] **Container Name** BswMActionListItem **Parent Container** [BswMActionList](#page-144-1)

**Parent Container** [BswMActionListItem](#page-145-2)

**Type** EcucBooleanParamDef

true

<span id="page-145-2"></span>true

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-146-0"></span>used define in which order the actions shall be performed.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-146-1"></span>E\_NOT\_OK, the BswM will report a Det Runtime Error. The ErrorId reported in the Runtime Error is given by the value configured in this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

147 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 128 .. 255 **Default Value** 128

**Scope / Dependency** scope: local

**Parent Container** [BswMActionListItem](#page-145-2)

**Type** EcucIntegerParamDef

**Parent Container** [BswMActionListItem](#page-145-2)

**Type** EcucIntegerParamDef

true

**Name** BswMActionListItemIndex [ECUC\_BswM\_00824]

**Name** BswMReportFailRuntimeErrorId [ECUC\_BswM\_01050]

parameter.

true

true

**Description** If this parameter is configured, and this specific action returns

**Description** This parameter defines the index of the action in the action list. It is

**Class**

**Name** BswMActionListItemRef [ECUC\_BswM\_00825]

another action list or rule.

**Description** The action item can either be an atomic action or a reference to

**Type** Choice reference to [BswMAction, BswMActionList, BswMRule]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** This container defines a mode request port which the BswM may utilize

**Link time** – **Post-build time** –

**Name** BswMRteModeRequestPortInterfaceRef [ECUC\_BswM\_01025]

**Description** This is an instance reference to the variable data prototype used for the

**Type** Instance reference to VARIABLE-DATA-PROTOTYPE context: SW-C

OMPONENT-PROTOTYPE\*PORT-PROTOTYPE

**Pre-compile time** X All Variants

148 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** – **Post-build time** –

<span id="page-147-1"></span>to send a mode request to a SW-C which is acting as a mode-manager. If this container is referenced by a BswMRteModeRequest, the BswM

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

shall create a corresponding PPort in its service description.

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Parent Container** [BswMActionListItem](#page-145-2)

true

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-147-0"></span>**10.2.88 BswMRteModeRequestPort**

**SWS Item** [ECUC\_BswM\_01022] **Container Name** BswMRteModeRequestPort

false

**Parent Container** [BswMRteModeRequestPort](#page-147-1)

false

mode request.

**Parent Container** [BswMModeControl](#page-107-3)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

dependency: BswMRteModeRequestVariableDataPrototypeSRRef ==

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_00950] **Container Name** BswMSwitchPort **Parent Container** [BswMModeControl](#page-107-3)

false

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

<span id="page-148-0"></span>**10.2.89 BswMSwitchPort**

**Value**

**Class**

NULL

**Parent Container** [BswMRteModeRequestPort](#page-147-1)

false

**Name** BswMRteModeRequestVariableDataPrototypeSRRef [ECUC\_BswM\_01057]

**Type** Foreign reference to VARIABLE-DATA-PROTOTYPE

**Link time** – **Post-build time** –

mode request.

**Description** This is a foreign reference to a VariableDataPrototype used for the

**Pre-compile time** X All Variants

**Description** Represents an output mode-switch port to be generated by the BswM.

ProvidedModeGroups of the BSWMD. If both

SWS and EXP ModemanagementGuide)..

149 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

BswMModeSwitchInterfaceRef and

**Link time** – **Post-build time** –

dependency: BswMRteModeRequestPortInterfaceRef == NULL

<span id="page-148-1"></span>If BswMModeSwitchInterfaceRef is configured then a PPortPrototype is generated in the SWCD. If BswMSchMModeDeclarationGroupRef is configured then a ModeDeclarationGroupPrototype is generated in the

BswMSchMModeDeclarationGroupRef are configured then an SwcBswSynchronizedModeGroupPrototype is also generated in the BSWMD (see Chapter 6.11 of the BSW Module Description Template

**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-149-3"></span>VARIANT-POST-BUILD

<span id="page-149-2"></span>VARIANT-POST-BUILD

**Name** BswMModeSwitchInterfaceRef [ECUC\_BswM\_00951]

<span id="page-149-1"></span>generate a PPortPrototype.

**Post-build time** –

**Name** BswMSchMModeDeclarationGroupRef [ECUC\_BswM\_01031]

**Type** Foreign reference to MODE-DECLARATION-GROUP

**Post-build time** –

ured. At least one of the contained references shall be configured.c*()*

**[SWS\_BswM\_CONSTR\_00006]** dIf the [BswMSwitchPort](#page-148-1) is referred by any [BswM-](#page-134-2)[RteSwitch](#page-134-2) actions or [BswMModeSwitchErrorEvent](#page-95-1)s then [BswMModeSwitchIn](#page-149-1)[terfaceRef](#page-149-1) shall be configured. If the [BswMSwitchPort](#page-148-1) is referred by any [BswM-](#page-134-3)[SchMSwitch](#page-134-3) actions then [BswMSchMModeDeclarationGroupRef](#page-149-3) shall be config-

**Description** General configuration parameters of the Basic SW Mode Manager.

150 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Description** Reference to the ModeDeclarationGroup from which the BswM will generate a ModeDeclarationGroupPrototype.

**Type** Foreign reference to MODE-SWITCH-INTERFACE

false

false

**Description** Reference to the ModeSwitchInterface from which the BswM will

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [BswMSwitchPort](#page-148-1)

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_BswM\_00800]

**Container Name** BswMGeneral

**Parent Container** [BswM](#page-70-4)

**Multiplicity** 0..1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-149-0"></span>**10.2.90 BswMGeneral**

**Configuration Parameters**

**Value**

**Class**

**Parent Container** [BswMSwitchPort](#page-148-1)

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** BswMCanSMEnabled [ECUC\_BswM\_00938]

**Name** BswMComMEnabled [ECUC\_BswM\_00939]

Disabled

false

**Name** BswMDcmEnabled [ECUC\_BswM\_00940]

Disabled

false

Disabled

false

**Description** enable/disable CanSM module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

**Description** enable/disable ComM module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** enable/disable Dcm module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

151 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Name** BswMDevErrorDetect [ECUC\_BswM\_00811]

**Description** Switches the development error detection and notification on or off.

<span id="page-151-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** enable/disable EcuM module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** enable/disable EthIf module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

152 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** – **Post-build time** –

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

false

**Name** BswMEcuMEnabled [ECUC\_BswM\_00941]

Disabled

false

**Name** BswMEthIfEnabled [ECUC\_BswM\_01072]

Disabled

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Name** BswMEthSMEnabled [ECUC\_BswM\_00942]

Disabled

false

**Name** BswMFrSMEnabled [ECUC\_BswM\_00943]

Disabled

false

**Description** enable/disable EthSM module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** enable/disable FrSM module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** enable/disable Generic Request related BswM API: true: Enabled

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

153 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMGenericRequestEnabled [ECUC\_BswM\_00949]

false: Disabled

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Name** BswMJ1939DcmEnabled [ECUC\_BswM\_00987]

false: Disabled

**Description** Enable/disable J1939Dcm module related BswM API: true: Enabled

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Enable/disable J1939Nm module related BswM API. true: Enabled

**Pre-compile time** X All Variants

**Description** enable/disable LinSM module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

154 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** BswMJ1939NmEnabled [ECUC\_BswM\_00965]

false: Disabled

**Name** BswMLinSMEnabled [ECUC\_BswM\_00944]

Disabled

false

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Name** BswMLinTPEnabled [ECUC\_BswM\_00945]

Disabled

false

**Description** enable/disable LinTP module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** – **Post-build time** –

**Description** The cycle time of the periodic main function of BswM. Defined in

**Post-build time** –

**Post-build time** –

**Description** enable/disable Nm module related BswM API: true: Enabled false:

155 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMNmEnabled [ECUC\_BswM\_01071]

Disabled

false

**Name** BswMMainFunctionPeriod [ECUC\_BswM\_00813]

seconds .

false

false

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** ]0 .. INF[

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Default Value** false

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** enable/disable NvM module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** enable/disable SchM module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** enable/disable Sd module related BswM API. true: Enabled false:

156 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Name** BswMNvMEnabled [ECUC\_BswM\_00946]

**Name** BswMSchMEnabled [ECUC\_BswM\_00947]

Disabled

false

**Name** BswMSdEnabled [ECUC\_BswM\_01047]

Disabled

false

Disabled

false

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Default Value** false

**Class**

**Pre-compile time** X All Variants

**Description** Switches the possibility to read the version information with the service

**Pre-compile time** X All Variants

**Description** enable/disable WdgM module related BswM API: true: Enabled false:

**Pre-compile time** X All Variants

[BswMUserIncludeFiles](#page-157-2) 0..1 Collection of header file names which shall be included by the BswM.

<span id="page-156-0"></span>**[SWS\_BswM\_00279]** dThe availability of private header files (e.g. BswM\_ComM.h) between the BswM and other basic software modules depend on the configuration parameters (BswM<BSWModule>Enabled). If the configuration parameter is set to

157 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** BswMWdgMEnabled [ECUC\_BswM\_00948] (Obsolete)

atp.Status=obsolete

BswM\_GetVersionInfo(). true: Enabled false: Disabled

**Link time** – **Post-build time** –

**Name** BswMVersionInfoApi [ECUC\_BswM\_00812]

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Type** EcucBooleanParamDef

false

Disabled

**Tags:**

false

**Container Name Multiplicity Scope / Dependency**

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-149-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Class**

false, then no private header shall be provided by BswM for that BSWModule.c*[\(SRS\\_-](#page-15-4)*

**Description** Collection of header file names which shall be included by the BswM.

**Description** Header file name which shall be included by the BswM. The value of

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

158 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager

<span id="page-157-2"></span>this parameter shall be used as h-char-sequence or q-char-sequence according to ISO C99. The parameter value shall not represent a path.

**Name** BswMUserIncludeFile [ECUC\_BswM\_00955]

*[BSW\\_00301\)](#page-15-4)*

<span id="page-157-0"></span>**10.2.91 BswMUserIncludeFiles**

**Parent Container** [BswMGeneral](#page-149-2)

**Configuration Parameters**

**Multiplicity** 1..\*

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-157-1"></span>**10.3 Published Information**

**SWS Item** [ECUC\_BswM\_00954] **Container Name** BswMUserIncludeFiles

**Parent Container** [BswMUserIncludeFiles](#page-157-2)

**Type** EcucStringParamDef

false

false

<span id="page-158-0"></span>**A Not applicable requirements**

*[SRS\\_BSW\\_00336,](#page-15-7) [SRS\\_BSW\\_00339,](#page-15-15) [SRS\\_BSW\\_00409\)](#page-16-14)*

<span id="page-158-1"></span>**[SWS\_BswM\_09999]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00405,](#page-16-10) [SRS\\_BSW\\_00170,](#page-15-12) [SRS\\_BSW\\_00399,](#page-15-13) [SRS\\_BSW\\_00400,](#page-15-14)*

159 of 159 Document ID 313: AUTOSAR\_SWS\_BSWModeManager